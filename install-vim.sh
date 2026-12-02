#!/usr/bin/env bash
set -euo pipefail

repo_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
force_vimrc=false
if [[ $# == 1 && $1 == --force-vimrc ]]; then
    force_vimrc=true
elif (( $# )); then
    echo "Usage: $0 [--force-vimrc]" >&2
    exit 1
fi

if [[ -f "$repo_dir/.vimrc" ]]; then
    if [[ -e "$HOME/.vimrc" && $force_vimrc != true ]]; then
        echo '~/.vimrc already exists. Use --force-vimrc to overwrite it.' >&2
        exit 1
    fi
    cp -T -- "$repo_dir/.vimrc" "$HOME/.vimrc"
fi

package_root="$HOME/.vim/pack/myconfigs/opt"
mkdir -p -- "$package_root"
while read -r name url; do
    [[ -n $name && $name != \#* ]] || continue
    if [[ -d "$package_root/$name" ]]; then
        echo "Already installed: $name"
    else
        git clone -- "$url" "$package_root/$name"
    fi
done < "$repo_dir/vim-plugins.txt"
