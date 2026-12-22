# Applications

## 1. iTerm2 and Terminal

1. Install and open [iTerm2](https://iterm2.com/).
2. Open **iTerm2 → Settings → Profiles** and create or select a profile.
3. Under **Colors**, choose **Color Presets → Import**, select [geojuji.itermcolors](../app/iterm/geojuji.itermcolors), then select the imported preset.
4. Optionally, set a custom preferences folder under **Settings → General → Preferences**.

For macOS Terminal, open **Terminal → Settings → Profiles**, import [geojuji.terminal](../app/terminal/geojuji.terminal) from the profiles menu, and select it as the default profile if desired.

## 2. Visual Studio Code

### Install and sync

1. Download and install [Visual Studio Code](https://code.visualstudio.com/docs/setup/mac), then open it.
2. To restore settings, keybindings and extensions from another machine, turn on **Settings Sync** and sign in.
3. Open the Command Palette with **Shift–Command–P** and run **Shell Command: Install 'code' command in PATH**. Open a new terminal and check:

    ```bash
    code --version
    ```

    :memo: Geojuji's Git configuration uses `code` for the diff and merge tools.

### Extensions

Install the extensions useful for your projects:

```bash
code --install-extension dbaeumer.vscode-eslint
code --install-extension esbenp.prettier-vscode
code --install-extension IronGeek.vscode-env
code --install-extension stylelint.vscode-stylelint
```

List your installed extensions with `code --list-extensions`.
