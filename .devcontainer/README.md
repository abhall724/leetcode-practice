This devcontainer sets up a development environment with both Node.js (LTS) and Python (3.11).

What it provides
- Node.js LTS via devcontainer feature
- Python 3.11 via devcontainer feature
- VS Code recommended extensions: Python, ESLint, Prettier, TypeScript Next
- postCreate script that installs Node and Python dependencies if present in the workspace

How to use
1. Open this repository in VS Code.
2. Reopen in Container (Command Palette > Remote-Containers: Reopen in Container).
3. The container build will install Node and Python and run the post-create tasks.

Notes
- The `postCreate.sh` script looks for `javascript/package.json` and `requirements.txt` or `pyproject.toml` in the repo root. Adjust paths if your project layout differs.
- To change Python or Node versions, edit `devcontainer.json` feature versions.
