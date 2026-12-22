# Package Managers

## 1. Homebrew

1. Install [Homebrew](https://brew.sh/) using the current instructions on its website. Follow the installer's instructions for your machine.
2. Open a new Bash login shell and check the installation.

    ```bash
    command -v brew
    brew --version
    ```

    Geojuji's Bash profile adds the standard Apple Silicon or Intel Homebrew paths.

3. Search for and install a formula when needed.

    ```bash
    brew search <package-name>
    brew info <package-name>
    brew install <package-name>
    ```

### Optional Bash completion

Homebrew's `bash-completion` formula supports the system Bash included with macOS. Install it if you want command completion:

```bash
brew install bash-completion
```

:memo: Geojuji's Bash profile checks for `/opt/homebrew/etc/bash_completion` or `/usr/local/etc/bash_completion`.
If your installation provides `$(brew --prefix)/etc/profile.d/bash_completion.sh` instead, follow [Homebrew's Bash completion instructions](https://docs.brew.sh/Shell-Completion) to load that file in your profile. Open a new Bash session, and avoid sourcing both completion files in the same session.

## 2. Ruby

macOS includes Ruby. Check the active executable, version and RubyGems environment:

```bash
command -v ruby
ruby --version
gem --version
gem environment
gem list --local
```

:memo: Geojuji uses Ruby for inventory. Its `envmanager` commands do not update Ruby or gems.

## 3. Node.js and npm

1. Install Node.js with Homebrew if needed.

    ```bash
    brew install node
    node --version
    npm --version
    ```

2. Install a global command-line package when needed.

    ```bash
    npm install --global <package-name>
    ```

    Use each project's documented package manager and Node.js version for its local dependencies.

## 4. Personal script: EnvManager

`envmanager` helps inspect and maintain installed packages without remembering each manager's commands.

```bash
envmanager doctor
envmanager outdated
envmanager update
envmanager upgrade
envmanager all
```

Use `envmanager --help` for available package selectors and command details.
