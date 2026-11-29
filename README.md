# Dotfiles

Personal dotfiles managed with [chezmoi](https://chezmoi.io) and [age](https://age-encryption.org) encryption.

Includes dev tools, macOS setup via Homebrew, weird DWM config for Linux, and more! Secrets are age-encrypted with `~/.age/key.txt`. The public key is embedded in `.chezmoi.toml.tmpl`.

## Setup

1) Install Homebrew (macOS only)
2) Install chezmoi (via brew or from [chezmoi.io/](https://www.chezmoi.io/)).
3) Get the age private key (Password Safe) and install it:
   ```sh
   mkdir ~/.age && chmod 700 ~/.age
   # Paste key into:
   vim ~/.age/key.txt
   chmod 600 ~/.age/key.txt
   ```

4) Bootstrap, cloning repo to `~/.local/share/chezmoi`:
   ```sh
   chezmoi init github.com/cdw/dotfiles
   chezmoi apply
   ```

   `init` generates `~/.config/chezmoi/chezmoi.toml` from the template and prompts for:

   - Email address — used in `.gitconfig` (asked once, cached)
   - Minimal install? — Linux only; `true` for servers/NAS/SSH/devcontainers, `false` for full installs
   - Hobby Linux desktop? — Linux non-minimal only; `true` for DWM machines

   `work_machine` is not asked: it is detected from MDM enrollment (macOS). Re-run
   `chezmoi init` after a machine enrolls in or leaves MDM.

5) Switch the repo to SSH (the SSH keys are in place now):
   `chezmoi git -- remote set-url origin git@github.com:cdw/dotfiles.git`
6) Open a new terminal (so `~/.zprofile` puts Homebrew on PATH), then install packages (macOS): `brew bundle --global`
7) Install vim plugins:
   ```sh
   curl -fLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
   vim +PlugInstall +qall
   ```
8) Install tmux plugins (TPM):
   ```sh
   git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
   ~/.tmux/plugins/tpm/bin/install_plugins
   ```

## Ongoing

- Encrypt a new secret and add it to chezmoi: `chezmoi add --encrypt ~/.secrets/my_token`
- To stop managing a file:
    ```sh
    chezmoi forget ~/.secrets/my_token
    git add -A && git commit -m "Remove my_token from chezmoi"
    ```
- Apply changes from the repo: `chezmoi update`
- Edit a managed file:
    ```sh
    chezmoi edit ~/.zshrc
    chezmoi apply ~/.zshrc
    ```
- Add a new file: `chezmoi add ~/.config/something`
- Check what would change: ` chezmoi diff `
- Update Brewfile template after installing new packages:
    ```sh
    chezmoi edit ~/.Brewfile
    chezmoi apply ~/.Brewfile
    brew bundle check --global --verbose
    ```

## Local overrides

Machine-specific configs that shouldn't be committed live in unmanaged local files sourced at the end of each config:

- `~/.profile_local`
- `~/.zsh_local`
- `~/.bash_local`
- `~/.vimrc.local`
- `~/.tmux.conf.local`
