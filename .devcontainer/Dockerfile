FROM mcr.microsoft.com/devcontainers/base:ubuntu

# Install git and curl (common utilities). Additional packages can be added here.
RUN apt-get update \
    && apt-get install -y --no-install-recommends git curl \
    && rm -rf /var/lib/apt/lists/*

# [Optional] If you need additional OS packages, add them above.
