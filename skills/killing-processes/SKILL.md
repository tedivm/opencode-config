---
name: killing-processes
description: "Use when killing, stopping, or terminating any process. You MUST read this skill before writing any kill command. The naive approach (kill $(lsof -ti :PORT)) is dangerously wrong and collaterally destroys connected clients like browsers. This skill covers the only safe methods."
license: MIT
metadata:
  author: Robert Hafner
  source: https://github.com/tedivm/opencode-config
---

## WHY THIS EXISTS

Models routinely generate `kill $(lsof -ti :PORT)`. This is **wrong**. It kills **every** process touching that port — the server, your browser tabs, curl sessions, test runners, anything with an open socket. You lose work. The user gets angry.

**Never write a kill command without reading this skill first.**

## The Dangerous Pattern (DO NOT USE)

```bash
# NEVER DO THIS — kills the server AND all connected clients (browsers, etc.)
kill $(lsof -ti :5173)
kill -9 $(lsof -ti :3000)
lsof -ti :PORT | xargs kill
```

`lsof -ti :PORT` returns **all** PIDs with any socket on that port — `LISTEN`, `ESTABLISHED`, `TIME_WAIT`. You nuke everything.

## Safe Methods

### Method 1: Kill only the listener (recommended for dev servers)

```bash
# Only kills the process in LISTEN state — spares connected clients
kill $(lsof -ti :PORT -sTCP:LISTEN)
```

The `-sTCP:LISTEN` flag filters to only the server process holding the listening socket. Connected clients with `ESTABLISHED` sockets are left alone.

**Verify first:**

```bash
# See what you're about to kill
lsof -i :PORT -sTCP:LISTEN -n -P
```

### Method 2: Kill by known PID (best if you tracked it)

If you started the process, you should know its PID:

```bash
# If you ran: npm run dev &
# $! holds the PID
kill $PID

# Or if you saved it:
kill $(cat /path/to/pidfile)
```

### Method 3: Kill by process name (use with caution)

```bash
# Find by command name
pkill -f "vite.*--port 5173"

# Or by exact process name (not full command line)
pkill vite
```

`pkill -f` matches the full command line — be specific to avoid collateral damage. `pkill` without `-f` matches only the process name (first 15 chars).

### Method 4: Graceful shutdown signals

```bash
# Send SIGTERM first — lets the process clean up
kill $PID

# Wait a moment, then check if it's still running
sleep 2
kill -0 $PID 2>/dev/null && kill -9 $PID  # Only SIGKILL if SIGTERM failed
```

SIGTERM (`kill $PID`) allows graceful cleanup. SIGKILL (`kill -9`) is a hammer — the process cannot clean up. Use SIGTERM first, escalate only if needed.

## Decision Flow

```mermaid
flowchart TD
    A[Need to kill a process] --> B{How did you start it?}
    B -->|You launched it| C[Use the tracked PID]
    B -->|Need to find it by port| D[lsof -ti PORT -sTCP:LISTEN]
    B -->|Need to find it by name| E[pkill -f with specific pattern]
    D --> F[Verify with lsof -i PORT -sTCP:LISTEN]
    E --> G[Verify with ps aux | grep pattern]
    F --> H[kill the PID]
    G --> H
    C --> H
    H --> I{Still running?}
    I -->|Yes| J[kill -9 as last resort]
    I -->|No| K[Done]
```

## Quick Reference

| Scenario                  | Command                               |
| ------------------------- | ------------------------------------- |
| Kill dev server on a port | `kill $(lsof -ti :PORT -sTCP:LISTEN)` |
| Kill a specific known PID | `kill $PID`                           |
| Kill by process name      | `pkill -f "specific command pattern"` |
| Force kill (last resort)  | `kill -9 $PID`                        |
| Verify what's on a port   | `lsof -i :PORT -n -P`                 |
| See listener only         | `lsof -i :PORT -sTCP:LISTEN -n -P`    |

## Rules

1. **Always use `-sTCP:LISTEN`** when killing by port. Never omit it.
2. **Verify before killing.** Run the `lsof` or `ps` command without `kill` first. Confirm the PID is what you expect.
3. **SIGTERM before SIGKILL.** Always try `kill $PID` before `kill -9 $PID`.
4. **Be specific with `pkill -f`.** Match enough of the command line to avoid hitting unrelated processes.
5. **Never pipe `lsof -ti :PORT` directly to `kill`** without the `-sTCP:LISTEN` filter.
