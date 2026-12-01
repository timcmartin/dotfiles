# LazyVim Setup

```
# required
mv ~/.config/nvim{,.bak}

# optional but recommended
mv ~/.local/share/nvim{,.bak}
mv ~/.local/state/nvim{,.bak}
mv ~/.cache/nvim{,.bak}
```

## Setup

- [Install LazyVim](https://www.lazyvim.org/installation)

To install your Neovim Lua configuration on a new machine:

```sh
cd ~/.dotfiles  # or wherever your dotfiles repo is
stow -t ~ nvim-lua --adopt
git reset --hard
stow -t ~ nvim-lua
```

This will symlink all managed files into `~/.config/nvim/lua/` without touching your `init.lua` or other Neovim files.
**NOTE** The `--adopt reset and stow again` flow is required as LazyVim writes these files by default.

## Copying Sessions

To restore your Neovim sessions:

```sh
cp -a ~/.local/share/nvim.bak/sessions ~/.local/share/nvim/sessions
```

## Notes

- Do **not** symlink or version-control Neovim’s data or cache directories.
- Only the files in `config/`, `plugins/`, and `user/` are managed by this package.

## locations

- Neovim Config: `$HOME/.config/`

- Cache: `$HOME/.cache`

- Tmuxinator: `$HOME/.config/tmuxinator`

- Neovim Sessions: `$HOME/.local/share/nvim/sessions`

## Lazy Extras

Extras are imported in `lua/config/lazy.lua`, not `lazyvim.json` (which is not version-controlled):

- `lang.typescript`
- `linting.eslint`
- `formatting.prettier`
