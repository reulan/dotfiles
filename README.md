# dotfiles

The following utlities are used.

## Shell
I use the `zsh` shell which is further enhanced using [oh-my-zsh](https://github.com/robbyrussell/oh-my-zsh).

## Terminal
- [kitty](https://github.com/kovidgoyal/kitty) | terminal emulator

## Text Editor
- [neovim](https://www.vim.org/) | command line text editor

I use vim day-to-day for most of my file editing, bascially anything that's not monolith or microservice with many many moving parts.

Within the .vimrc, I support:
* PEP 8 Python syntax configuration
* nvim
* color schemes (jellybeans, preferred)
* plugin installation via `vim-plug`
* remove noob mode (arrow keys + mouse)
* disable terminal bell
* custom keybindings (for plugins, leader and vim functions)

#### Plugin management via `vim-plug`:
* fzf (ctrl+r, never felt so good)
* vim-terraform - Terraform syntax highlighting and auto formatting

See `.vimrc` / `init.vim` for the source of truth for the plugins.
```
:source %
:PlugInstall
:PlugClean
```

## Window Manager
- [i3](https://i3wm.org/) | tiling window manager


## Installation
The setup script is intended to be used when a new system is being installed.

The script will detect your `$OSTYPE`, and then install specific dotfiles depending on the OS.
```
> clone this repo to $HOME
cd ~/dotfiles
bash setup.sh
```

## Other
### Keybindings
Generally designed around vim style keybindings.
h = left (previous window/desktop)
j = down
k = up
l = right (next window/desktop)

I do believe modifiers should be unique to the application, as this has bit me in the past.

* vim (leader, and vim specifics)
* kitty (ctrl+shift)
* yabai (ctrl+!shift, cmd+)
* skhd (alt+)

### colorschemes
Kitty themes are located in: `./shared/kitty/colorscheme.conf`
Vim themes are located in `/.vim/colors`
