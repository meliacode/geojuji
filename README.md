# Geojuji

Geojuji is a personal macOS development setup. It keeps Bash and Git configuration, terminal themes, editor defaults and maintenance scripts together so the setup can be repeated on another machine.

## Repository installation

:warning: Before cloning, follow the command-line tools installation step in the [shell guide](docs/1-shell.md#2-apple-command-line-tools).

Clone your copy of the repository, replacing `YOUR_ACCOUNT` with the account hosting it:

```bash
git clone https://github.com/YOUR_ACCOUNT/geojuji.git "$HOME/geojuji"
```

You can use an SSH URL after configuring an SSH key. If the repository is private, authenticate with your Git provider when cloning.

## Step-by-step setup

Follow the guides in order. Commands in the guides assume the checkout is at `~/geojuji`. Replace that path if you cloned it elsewhere.

1. [Shell and Git](docs/1-shell.md)
2. [Package managers](docs/2-packages-manager.md)
3. [Applications](docs/3-applications.md)
4. [PHP environment](docs/4-php-environment.md) (optional)
5. [AI agents](docs/5-ai-agents.md) (optional)
