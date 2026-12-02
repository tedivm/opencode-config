# Installation Guide

Provide these instructions to the user. Do not run them yourself.

## Install uv (required)

**macOS/Linux (recommended):**

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
```

**Using pip:**

```bash
pip install uv
```

**Using pipx:**

```bash
pipx install uv
```

**Using Homebrew (macOS):**

```bash
brew install uv
```

After installing uv, the user may need to restart their terminal or run:

```bash
export PATH="$HOME/.local/bin:$PATH"
```

## Install Go (required)

**Using Homebrew (macOS):**

```bash
brew install go
```

**macOS/Linux (official installer):**

Download from https://go.dev/dl/ and run the installer, or:

```bash
wget https://go.dev/dl/go1.24.linux-amd64.tar.gz
sudo tar -C /usr/local -xzf go1.24.linux-amd64.tar.gz
```

Add Go to your PATH if not already set:

```bash
export PATH="$PATH:/usr/local/go/bin"
```

## Verify installation

```bash
which uv
go version
```

No need to install cookiecutter separately — `uvx cookiecutter` handles it automatically.
