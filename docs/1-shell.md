# Shell Configurations

:memo: The examples assume Geojuji is cloned at `~/geojuji`. Replace this path with your checkout if needed.

## 1. SSH key

An SSH key can authenticate to GitHub and sign Git commits. Reuse an appropriate existing key or create a new one.

1. Check for existing keys.

    ```bash
    ls -al ~/.ssh
    ```

2. If you need a new key, generate one. Choose a filename and passphrase when prompted.

    ```bash
    ssh-keygen -t ed25519 -C "you@example.com"
    ```

    The remaining examples assume `~/.ssh/id_ed25519`. Substitute the filename you chose.

3. Add an entry to `~/.ssh/config`, creating the file if needed. Preserve existing entries.

    ```text
    Host github.com
      HostName github.com
      AddKeysToAgent yes
      UseKeychain yes
      IdentityFile ~/.ssh/id_ed25519
    ```

    `UseKeychain` is for a key with a passphrase. Omit it if your key has no passphrase. [GitHub SSH setup](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent)

4. Start the agent if needed, add the private key and copy the public key.

    ```bash
    eval "$(ssh-agent -s)"
    /usr/bin/ssh-add --apple-use-keychain ~/.ssh/id_ed25519
    pbcopy < ~/.ssh/id_ed25519.pub
    ```

    If the key has no passphrase, use `/usr/bin/ssh-add ~/.ssh/id_ed25519`.

5. Add the copied public key to your Git provider as an authentication key and, when signing commits with it, as a signing key. Test the GitHub connection.

    ```bash
    ssh -T git@github.com
    ```

## 2. Apple command-line tools

1. Start the installer and follow the prompts.

    ```bash
    xcode-select --install
    ```

2. Check the selected command-line tools.

    ```bash
    xcode-select -p
    ```

    The selected directory is usually `/Library/Developer/CommandLineTools`.

## 3. Bash

1. Check the default shell.

    ```bash
    echo "$SHELL"
    ```

2. To use Bash as the default for new terminal sessions, run `chsh -s /bin/bash` and open a new terminal.

3. Inspect existing `~/.bash_profile` and `~/.bash_aliases`. Back them up or merge your settings before linking the Geojuji files. Create the links:

    ```bash
    ln -s "$HOME/geojuji/shell/bash/bash_profile" "$HOME/.bash_profile"
    ln -s "$HOME/geojuji/shell/bash/bash_aliases" "$HOME/.bash_aliases"
    ```

4. Start a new login shell.

    ```bash
    exec /bin/bash -l
    ```

    The prompt displays the time, user, current path and, inside a Git worktree, the current branch or detached commit.

### Personal scripts

The Bash profile adds `shell/bash/bin` to `PATH`. Two shared files, `utils-functions.sh` and `utils-ui.sh`, provide functions and terminal styling for the scripts.

Check that the scripts are available:

```bash
command -v envcleaner
```

Give new executable scripts permission with `chmod 755 path/to/script`.

| Script           | Purpose                                                |
| ---------------- | ------------------------------------------------------ |
| `envcleaner`     | Clean generated files and folders from the workspace.  |
| `envmanager`     | Inspect and update the machine's packages.             |
| `gitapply`       | Run a Git command across repositories under `~/Sites`. |
| `gitbranchclean` | List or remove merged local and remote branches.       |

## 4. Git configuration

1. Copy the personal identity template without overwriting an existing file.

    ```bash
    cp -n "$HOME/geojuji/shell/git/gituser.example" "$HOME/geojuji/shell/git/gituser"
    nano "$HOME/geojuji/shell/git/gituser"
    ```

    :memo: Set your commit name, email, account handle and SSH public signing key. `shell/git/gituser` is ignored by this repository; the example stays versioned.

2. Inspect existing `~/.gituser`, `~/.gitconfig`, `~/.gitignore` and `~/.gitaliases`. Back up or merge them before creating links.

    ```bash
    ln -s "$HOME/geojuji/shell/git/gituser" "$HOME/.gituser"
    ln -s "$HOME/geojuji/shell/git/gitconfig" "$HOME/.gitconfig"
    ln -s "$HOME/geojuji/shell/git/gitignore" "$HOME/.gitignore"
    ln -s "$HOME/geojuji/shell/git/gitaliases" "$HOME/.gitaliases"
    ```

3. Verify the effective configuration.

    ```bash
    git iuser
    ```

    Review [gitconfig](../shell/git/gitconfig), [gitaliases](../shell/git/gitaliases) and the [global gitignore](../shell/git/gitignore) to understand the settings linked above.

4. Optionally install Git completion. The Bash profile loads it when the file exists.

    ```bash
    curl -fsSL https://raw.githubusercontent.com/git/git/master/contrib/completion/git-completion.bash -o ~/.git-completion.bash
    ```

    Open a new Bash session after downloading it.
