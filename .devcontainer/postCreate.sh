#!/usr/bin/env bash
set -euo pipefail

echo "Running devcontainer postCreate tasks..."

WORKSPACE_DIR="/workspaces/${LOCAL_WORKSPACE_FOLDER:-$(basename "$PWD") }"
echo "Workspace dir: $WORKSPACE_DIR"

# Install Node dependencies if package.json exists
if [ -f "$WORKSPACE_DIR/javascript/package.json" ]; then
  echo "Installing Node dependencies in javascript/..."
  cd "$WORKSPACE_DIR/javascript"
  if [ -f package-lock.json ]; then
    npm ci
  elif [ -f yarn.lock ]; then
    if command -v yarn >/dev/null 2>&1; then
      yarn install --frozen-lockfile
    else
      npm install
    fi
  else
    npm install
  fi
  cd - >/dev/null || true
else
  echo "No javascript/package.json found — skipping Node install"
fi

# Install Python dependencies if requirements.txt or pyproject.toml exists
if [ -f "$WORKSPACE_DIR/requirements.txt" ] || [ -f "$WORKSPACE_DIR/pyproject.toml" ]; then
  echo "Setting up Python venv and installing dependencies..."
  PYTHON_BIN=$(which python3 || which python)
  if [ -z "$PYTHON_BIN" ]; then
    echo "Python not found in PATH; skipping Python deps install"
  else
    VENV_DIR="$HOME/.venvs/leetcode-practice"
    mkdir -p "$(dirname "$VENV_DIR")"
    if [ ! -d "$VENV_DIR" ]; then
      "$PYTHON_BIN" -m venv "$VENV_DIR"
    fi
    # shellcheck disable=SC1090
    source "$VENV_DIR/bin/activate"
    if [ -f "$WORKSPACE_DIR/requirements.txt" ]; then
      pip install --upgrade pip
      pip install -r "$WORKSPACE_DIR/requirements.txt"
    fi
    if [ -f "$WORKSPACE_DIR/pyproject.toml" ]; then
      # Prefer poetry if present
      if command -v poetry >/dev/null 2>&1; then
        cd "$WORKSPACE_DIR"
        poetry install
        cd - >/dev/null || true
      else
        # Try to install build-system dependencies via pip
        pip install --upgrade pip build
      fi
    fi
    deactivate || true
  fi
else
  echo "No Python requirements found — skipping Python install"
fi

echo "postCreate tasks completed."
