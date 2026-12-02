# Personal configurations

## Git setup order

On a new machine, copy `.gitconfig` to your home directory **before** setting up
GitHub CLI authentication:

```bash
cp .gitconfig ~/.gitconfig
gh auth login
gh auth setup-git
```

This installs your commit identity and preferences first, then adds GitHub CLI's
credential settings. Copying `.gitconfig` afterward would overwrite those settings.

## Install Vim

Requires Bash, Git, Vim with native package support, and network access to clone
missing plugins. Run as your own user:

```bash
./install-vim.sh
```

Copies the repository's `.vimrc` to `~/.vimrc` if the source file exists, without
changing its contents. If `~/.vimrc` already exists, the script halts before
installing anything. To overwrite it:

```bash
./install-vim.sh --force-vimrc
```

Clones the plugins listed in `vim-plugins.txt` into
`~/.vim/pack/myconfigs/opt/`. Existing plugin directories are skipped.
The list contains NERDTree, Fugitive, vim-scrollstatus, and vim-code-dark.
