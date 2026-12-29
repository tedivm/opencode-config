#!/usr/bin/env python3
"""Launch a local documentation preview on an available loopback port.

Detects Astro/Starlight (preferred) or MkDocs projects, or runs an explicit
command. By default it starts the server in the background, waits for HTTP
readiness, and prints the URL, PID, and log path. Omit --port to let the
script choose a free port so multiple projects can run at once.
"""

from __future__ import annotations

import argparse
import json
import os
import re
import shlex
import shutil
import signal
import socket
import subprocess
import sys
import tempfile
import time
import urllib.error
import urllib.request
import webbrowser
from dataclasses import dataclass
from pathlib import Path
from typing import Any


DEFAULT_HOST = "127.0.0.1"


@dataclass
class Target:
    framework: str
    root: Path
    command: list[str]


def fail(message: str, code: int = 2) -> None:
    print(f"preview_docs: {message}", file=sys.stderr)
    raise SystemExit(code)


def load_package_json(path: Path) -> dict[str, Any] | None:
    try:
        data = json.loads(path.read_text())
    except (OSError, json.JSONDecodeError):
        return None
    return data if isinstance(data, dict) else None


def find_astro_project(start: Path) -> tuple[Path, dict[str, Any], str] | None:
    for candidate in [start, *start.parents]:
        pkg_path = candidate / "package.json"
        if not pkg_path.is_file():
            continue
        pkg = load_package_json(pkg_path)
        if not pkg:
            continue
        deps = {**pkg.get("dependencies", {}), **pkg.get("devDependencies", {})}
        if "astro" not in deps and "@astrojs/starlight" not in deps:
            continue
        scripts = pkg.get("scripts") or {}
        for script in ("dev", "docs:dev", "start", "docs"):
            if script in scripts:
                return candidate, pkg, script
        fail(
            f"Astro project at {candidate} has no dev script (expected dev, docs:dev, start, or docs)"
        )
    return None


def find_mkdocs_project(start: Path) -> Path | None:
    for candidate in [start, *start.parents]:
        if (candidate / "mkdocs.yml").is_file() or (
            candidate / "mkdocs.yaml"
        ).is_file():
            return candidate
    return None


def package_manager(root: Path) -> str:
    for lockfile, manager in (
        ("pnpm-lock.yaml", "pnpm"),
        ("yarn.lock", "yarn"),
        ("bun.lock", "bun"),
        ("bun.lockb", "bun"),
    ):
        if (root / lockfile).is_file():
            return manager
    return "npm"


def require_binary(name: str, hint: str) -> str:
    binary = shutil.which(name)
    if not binary:
        fail(f"{name} is not installed or not on PATH. {hint}")
    return binary


def astro_target(start: Path, host: str, port: int) -> Target:
    found = find_astro_project(start)
    if not found:
        fail(
            "No Astro/Starlight project found. Pass the Astro site root with --project, or use --command."
        )
    root, pkg, script = found
    manager = package_manager(root)
    require_binary(
        manager,
        f"Install {manager} or run the dev server manually from {root}.",
    )
    if not (root / "node_modules").exists():
        fail(
            f"node_modules not found in {root}. Run `{manager} install` first (with approval)."
        )
    command = [
        manager,
        "run",
        script,
        "--",
        "--host",
        host,
        "--port",
        str(port),
    ]
    return Target("astro", root, command)


def mkdocs_target(start: Path, host: str, port: int) -> Target:
    root = find_mkdocs_project(start)
    if not root:
        fail(
            "No mkdocs.yml found. Pass the docs project root with --project, or use --command."
        )
    binary = require_binary("mkdocs", "Install MkDocs or use --command.")
    return Target("mkdocs", root, [binary, "serve", "--dev-addr", f"{host}:{port}"])


def command_target(start: Path, template: str, host: str, port: int) -> Target:
    url = f"http://{host}:{port}/"
    try:
        rendered = template.format(host=host, port=port, url=url)
    except KeyError as exc:
        fail(f"Unknown placeholder {exc} in --command; use {host}, {port}, and url.")
    command = shlex.split(rendered)
    if not command:
        fail("--command is empty")
    return Target("command", start, command)


def port_is_free(host: str, port: int) -> bool:
    family = socket.AF_INET6 if ":" in host else socket.AF_INET
    with socket.socket(family, socket.SOCK_STREAM) as sock:
        sock.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        try:
            sock.bind((host, port))
        except OSError:
            return False
    return True


def choose_port(host: str, requested: int | None) -> int:
    if requested is not None:
        if not (1 <= requested <= 65535):
            fail("--port must be between 1 and 65535")
        if not port_is_free(host, requested):
            fail(
                f"Port {requested} on {host} is already in use; omit --port to pick a free port automatically."
            )
        return requested

    family = socket.AF_INET6 if ":" in host else socket.AF_INET
    for _ in range(5):
        with socket.socket(family, socket.SOCK_STREAM) as sock:
            sock.bind((host, 0))
            port = sock.getsockname()[1]
        if port_is_free(host, port):
            return port
    fail(f"Could not find a free port on {host}")


def public_host(host: str) -> str:
    if host in ("0.0.0.0", ""):
        return "127.0.0.1"
    if host == "::":
        return "::1"
    return host


def url_host(host: str) -> str:
    return f"[{host}]" if ":" in host and not host.startswith("[") else host


def probe(url: str) -> bool:
    try:
        with urllib.request.urlopen(url, timeout=1.5) as response:
            return response.status < 500
    except urllib.error.HTTPError as exc:
        # A project mounted at a path may return 404 at /; the server is still up.
        return exc.code < 500
    except Exception:
        return False


def tail(path: Path, limit: int = 30) -> str:
    try:
        lines = path.read_text(errors="replace").splitlines()
    except OSError:
        return "(log unavailable)"
    return "\n".join(lines[-limit:]) or "(log empty)"


def stop_process(pid: int, grace: float = 5.0) -> None:
    if pid <= 1 or pid == os.getpid():
        fail(f"Refusing to stop unsafe PID {pid}")
    try:
        os.kill(pid, 0)
    except ProcessLookupError:
        fail(f"Process {pid} is not running")
    except PermissionError:
        fail(f"Not permitted to inspect process {pid}")

    # The launcher starts the server in its own session, so the PID is also
    # the process-group ID. Fall back to the single PID if no group exists.
    try:
        os.killpg(pid, signal.SIGTERM)
    except (ProcessLookupError, PermissionError):
        try:
            os.kill(pid, signal.SIGTERM)
        except ProcessLookupError:
            return

    deadline = time.monotonic() + grace
    while time.monotonic() < deadline:
        try:
            os.kill(pid, 0)
        except ProcessLookupError:
            print(f"Stopped process {pid}")
            return
        time.sleep(0.2)

    try:
        os.killpg(pid, signal.SIGKILL)
    except (ProcessLookupError, PermissionError):
        try:
            os.kill(pid, signal.SIGKILL)
        except ProcessLookupError:
            pass
    print(f"Force-stopped process {pid}")


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Launch a local documentation preview on an available loopback port."
    )
    parser.add_argument(
        "--project", default=".", help="Docs project root (default: current directory)"
    )
    parser.add_argument(
        "--framework",
        choices=("auto", "astro", "mkdocs", "command"),
        default="auto",
        help="Framework to use; auto prefers Astro/Starlight, then MkDocs",
    )
    parser.add_argument(
        "--command",
        help="Explicit shell command with {host}, {port}, and/or {url} placeholders",
    )
    parser.add_argument(
        "--host", default=DEFAULT_HOST, help="Bind host (default: 127.0.0.1)"
    )
    parser.add_argument(
        "--port",
        type=int,
        default=None,
        help="Bind port; omit to choose a free port automatically",
    )
    parser.add_argument(
        "--foreground",
        action="store_true",
        help="Keep the server attached to the terminal instead of backgrounding it",
    )
    parser.add_argument(
        "--open", action="store_true", help="Open the preview URL in the browser"
    )
    parser.add_argument(
        "--timeout", type=float, default=60.0, help="Seconds to wait for HTTP readiness"
    )
    parser.add_argument(
        "--log-file", help="Write server output to this file instead of a temp log"
    )
    parser.add_argument(
        "--json", action="store_true", help="Print machine-readable JSON"
    )
    parser.add_argument(
        "--stop",
        type=int,
        metavar="PID",
        help="Stop a preview server by its tracked PID",
    )
    return parser.parse_args()


def main() -> None:
    args = parse_args()

    if args.stop is not None:
        stop_process(args.stop)
        return

    project = Path(args.project).expanduser().resolve()
    if not project.is_dir():
        fail(f"Project directory does not exist: {project}")

    port = choose_port(args.host, args.port)

    framework = args.framework
    if args.command:
        framework = "command"
    if framework == "command" and not args.command:
        fail("--framework command requires --command")

    if framework == "auto":
        target = (
            astro_target(project, args.host, port)
            if find_astro_project(project)
            else None
        )
        if target is None and find_mkdocs_project(project):
            target = mkdocs_target(project, args.host, port)
        if target is None:
            fail(
                "No Astro/Starlight or MkDocs project found. Pass --project or --command."
            )
    elif framework == "astro":
        target = astro_target(project, args.host, port)
    elif framework == "mkdocs":
        target = mkdocs_target(project, args.host, port)
    else:
        target = command_target(project, args.command, args.host, port)  # type: ignore[arg-type]

    if args.log_file:
        log_path = Path(args.log_file).expanduser().resolve()
        log_path.parent.mkdir(parents=True, exist_ok=True)
        log_handle = open(log_path, "wb")
    else:
        log_handle = tempfile.NamedTemporaryFile(
            prefix=f"docs-preview-{target.root.name}-{port}-",
            suffix=".log",
            delete=False,
        )
        log_path = Path(log_handle.name)

    url = f"http://{url_host(public_host(args.host))}:{port}/"
    try:
        process = subprocess.Popen(
            target.command,
            cwd=target.root,
            stdin=subprocess.DEVNULL,
            stdout=log_handle,
            stderr=subprocess.STDOUT,
            start_new_session=True,
        )
    except OSError as exc:
        log_handle.close()
        fail(f"Failed to start {target.command[0]}: {exc}")
    finally:
        log_handle.close()

    deadline = time.monotonic() + max(args.timeout, 1.0)
    ready = False
    background_pid: int | None = None
    while time.monotonic() < deadline:
        # Some dev servers (notably Astro 7) detach and let the wrapper process
        # exit with status 0 after announcing a background PID. Probe first so
        # that behavior is recognized instead of treated as a crash.
        if probe(url):
            ready = True
            break
        exit_code = process.poll()
        if exit_code is not None:
            log_text = log_path.read_text(errors="replace")
            match = re.search(r"\(pid\s+(\d+)\)", log_text)
            if match:
                background_pid = int(match.group(1))
            if exit_code != 0 and background_pid is None:
                fail(
                    f"Preview server exited with code {exit_code}.\n"
                    f"Log: {log_path}\n{tail(log_path)}",
                    code=1,
                )
            if (
                exit_code == 0
                and background_pid is None
                and target.framework != "astro"
            ):
                fail(
                    f"Preview server exited before becoming ready.\n"
                    f"Log: {log_path}\n{tail(log_path)}",
                    code=1,
                )
        time.sleep(0.25)

    if not ready:
        try:
            os.killpg(process.pid, signal.SIGTERM)
        except ProcessLookupError:
            pass
        fail(
            f"Preview server did not respond within {args.timeout:g}s.\n"
            f"Log: {log_path}\n{tail(log_path)}",
            code=1,
        )

    if background_pid is None and process.poll() is not None:
        match = re.search(r"\(pid\s+(\d+)\)", log_path.read_text(errors="replace"))
        if match:
            background_pid = int(match.group(1))
    server_pid = background_pid or process.pid

    info = {
        "framework": target.framework,
        "project": str(target.root),
        "url": url,
        "host": args.host,
        "port": port,
        "pid": server_pid,
        "log": str(log_path),
        "command": target.command,
    }

    if args.open:
        webbrowser.open(url)

    if args.json:
        print(json.dumps(info, indent=2))
    else:
        print("Docs preview is running.")
        print(f"  Framework: {target.framework}")
        print(f"  Project:   {target.root}")
        print(f"  URL:       {url}")
        print(f"  PID:       {server_pid}")
        print(f"  Log:       {log_path}")
        print(f"  Stop:      python3 {Path(__file__).resolve()} --stop {server_pid}")

    if not args.foreground:
        return

    try:
        process.wait()
    except KeyboardInterrupt:
        stop_process(server_pid)


if __name__ == "__main__":
    main()
