# setup (dotfiles)

Personal configuration files for a consistent dev environment across Linux, WSL, and Windows.

## Structure

Each top-level folder is a [GNU Stow](https://www.gnu.org/software/stow/) package mirroring `~`:

```text
setup/
├── git/
│   ├── .gitconfig
│   └── .gitignore_global
└── vim/
    └── .vimrc
```

## Install on Linux / WSL

### Option 1: GNU Stow (recommended)

```bash
git clone https://github.com/Dux02/setup.git ~/setup
cd ~/setup
stow git vim
```

To remove symlinks later:

```bash
stow -D git vim
```

### Option 2: No Stow required

```bash
git clone https://github.com/Dux02/setup.git ~/setup
cd ~/setup
./install.sh
```

## Machine-specific overrides

Never commit secrets or work-specific credentials here (this repo is public). Put machine-specific Git settings (such as a work email or a different editor on Windows) in `~/.gitconfig.local`—it is automatically included by `.gitconfig`:

```ini
# ~/.gitconfig.local (not tracked in git)
[user]
	email = your.work@example.com
```
