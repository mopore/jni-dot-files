```
████████▄   ▄██████▄      ███             ▄████████  ▄█   ▄█          ▄████████    ▄████████ 
███   ▀███ ███    ███ ▀█████████▄        ███    ███ ███  ███         ███    ███   ███    ███ 
███    ███ ███    ███    ▀███▀▀██        ███    █▀  ███▌ ███         ███    █▀    ███    █▀  
███    ███ ███    ███     ███   ▀       ▄███▄▄▄     ███▌ ███        ▄███▄▄▄       ███        
███    ███ ███    ███     ███          ▀▀███▀▀▀     ███▌ ███       ▀▀███▀▀▀     ▀███████████ 
███    ███ ███    ███     ███            ███        ███  ███         ███    █▄           ███ 
███   ▄███ ███    ███     ███            ███        ███  ███▌    ▄   ███    ███    ▄█    ███ 
████████▀   ▀██████▀     ▄████▀          ███        █▀   █████▄▄██   ██████████  ▄████████▀  
                                                         ▀                                                                                          
```

Source for ASCII-fonts: https://www.coolgenerator.com/ascii-text-generator
(Font: Delta Corps Priest 1)

# What is this?
This repository holds my personal dot config files to configure and/or install my favorite apps.
It also includes a script to setup my shell environment with ZSH, Oh my ZSH! and PowerLevel10k.

Supported configurations:
* Shell setup with ZSH, Oh my ZSH!, PowerLevel10k [README](./jni-shell/README.md)
* Neovim [README](./nvim/README.md)
* kitty [README](./kitty/README.md)
* TMUX [README](./tmux/README.md)
* GTile Gnome Extension [README](./gtile/README.md)
* Vim [README](./vim/README.md)
* alacritty [README](./alacritty/README.md)
* WezTerm [README](./wezterm/README.md)
* Git [configuration](./gitconfig/gitconfig)
* Lazygit [configuration](./lazygit/config.yml)
* OpenCode [configuration, instructions, and custom skills](./opencode/)
* Ollama [model configuration notes](./ollama_model_configs/)
* Obsidian Helper (local Neovim plugin) [source](./nvim/src/lua/obsidian-helper.nvim/)

The [example environment](./example-env/README.md) includes a Docker-based
Neovim test setup.


# Motivation
The aim is to get a system quicker configured and gain general productivity.


# Shortcuts and Command Overview

## Neovim Shortcuts

`Space` is the leader key. Shortcuts below are for Normal mode unless a
different mode or plugin window is specified.

### Search / Views
| Shortcut                | Description                        |  
| ----------------------- | ---                                |
| `Space` + `Space`       | Show open buffers (\* snipe)       |
| `Ctrl` & `f`            | Search text in current file/buffer |
| `Space` + `s` + `h`     | Search help                        |
| `Space` + `s` + `Space` | Search files (\*\* smart)          |
| `Space` + `s` + `g`     | Grep tracked and unignored untracked Git files |
| `Space` + `s` + `f`     | Search files (by name)             |
| `Space` + `g` + `f`     | Search files (same as `Space s f`) |
| `Space` + `?`           | Show recently opened files/buffers |

\* snipe (plugin) config is described below.
\*\* smart search: At startup, the current directory determines whether
`Space s Space` uses Git file search or general file search. `Space s g`
builds its search list using Git commands; use it inside a Git repository.


### Snipe (Buffer/File Switcher)

| Shortcut                | Description                        |  
| ----------------------- | ---                                |
| `k`                     | Select buffer up                   |
| `j`                     | Select buffer down                 |
| `q`                     | Close under cursor                 |
| `\|`                    | Split vertically w/ under cursor   |
| `-`                     | Split horizontally w/ under cursor |


### Exiting

| Shortcut                | Description                        |
| ----------------------- | ---                                |
| `Z` + `Z`               | :wa :qa Save all & exit            |
| `Z` + `W`               | :wa Save all                       |
| `Z` + `Q`               | :qa exit only when nothing to save |


### Navigation / Leap / Movement

| Shortcut                | Description                        |
| ----------------------- | ---                                |
| `Space` + `k` + 2 chars | Leap backward                     |
| `Space` + `j` + 2 chars | Leap forward                      |

Select the displayed target label when Leap needs to disambiguate matches.

### GitHub Copilot

Automatic inline suggestions are off by default. `Space c c` toggles
automatic triggering in Normal mode; the suggestion shortcuts below apply
in Insert mode.

| Shortcut                | Description                               |
| ----------------------- | ---                                       |
| `Space` + `c` + `c`     | Toggle automatic suggestions (default: off) |
| `Shift` & `Tab`         | Accept current suggestion                 |
| `Alt` + `]`             | Next suggestion                           |
| `Alt` + `[`             | Previous suggestion                       |
| `Ctrl` & `[`            | Dismiss                                   |

#### GitHub Enterprise authentication

For a GitHub Enterprise Cloud instance (`*.ghe.com`), set the Copilot auth
provider URL in the environment before starting Neovim. For example, add this
to your shell configuration (e.g. `~/.zshrc`):

```sh
export COPILOT_AUTH_PROVIDER_URL="https://company.ghe.com"
```

Replace `company.ghe.com` with your enterprise hostname. The Neovim config
adds a trailing slash if needed. Leave this variable unset to use public
GitHub (`github.com`).

After installing the updated Neovim config, restart Neovim so it picks up the
environment variable, then re-authenticate:

1. Run `:Copilot auth signout` to sign out of the previous account.
2. Run `:Copilot auth` (or `:Copilot auth signin`) and complete the device
   flow at the URL shown in Neovim. For an enterprise instance, this should
   use `https://company.ghe.com/login/device`.
3. Run `:Copilot auth info` to check the authenticated account.

The Copilot language server stores credentials in
`~/.config/github-copilot/auth.db` (or under `$XDG_CONFIG_HOME`). If
re-authentication still uses the wrong account, sign out and retry after
confirming the environment variable is present in Neovim's process.

### Windows

| Shortcut                     | Description                           |
| ---------------------------- | ---                                   |
| `Ctrl` & `w` + `v`          | Create a vertical split               |
| `Ctrl` & `w` + `q`          | Close current window                  |
| `Ctrl` & `w` + h,j,k,l       | Move between windows                  |
| `Ctrl` & `w` + `Ctrl` & `w`  | Move to next window                   |
| `Ctrl` & `w` + `w`          | Rotate window positions (custom mapping) |
| `Ctrl` & h,j,k,l             | Navigate Neovim windows and tmux panes |


### Tabs

| Shortcut               | Description                           |
| ---------------------- | ---                                   |
| `Ctrl` & `w` + `g` + `f` | Open file under cursor in a new tab  |
| `g` + `t`              | Next tab                              |
| `g` + `T`              | Previous tab                          |


### Folding

| Shortcut               | Description                        |
| ---------------------- | ---                                |
| `z` + `f`              | Create new folding zone            |
| `z` + `a`              | Toggle folding zone                |
| `z` + `d`              | Delete folding zone                |


### LSP Diagnostics

| Shortcut              | Description |
| --------------------- | --- |
| `Space` + `c` + `a`   | "[C]ode [A]ction" - Perform action for issue |
| `Space` + `s` + `s`   | Search symbols (e.g., props or methods) |
| `]` + `d`             | Next diagnostics |
| `[` + `d`             | Prev diagnostics |
| `Space` + `r` + `n`   | [R]e[n]ame all references of symbol under cursor |


### LSP Navigation

| Shortcut              | Description |
| --------------------- | --- |
| `g` + `d`             | Go to definition |
| `g` + `r`             | Find references |
| `g` + `I`             | Go to implementation(s) |
| `Alt` & `k`           | Show hover documentation under cursor |

### Completion (Blink, Insert mode)

| Shortcut              | Description |
| --------------------- | --- |
| `Ctrl` & `Space`      | Open completion menu, or documentation if already open |
| `Ctrl` & `n` / `p`    | Select next / previous completion |
| `Enter` or `Right`    | Accept completion, otherwise use the normal key behavior |
| `Ctrl` & `e`          | Hide completion menu |


### Debugging (DAP + Go)
You will need to have `Delve` installed to debug Go code.

| Shortcut                | Description |
| ----------------------- | --- |
| `Space` + `d` + `b`     | Set a breakpoint |
| `Space` + `d` + `Space` | Start session / Continue |
| `Space` + `d` + `l`     | Step over/next |
| `Space` + `d` + `j`     | Step into |
| `Space` + `d` + `k`     | Step out |
| `Space` + `d` + `x`     | Close session |
| `Space` + `d` + `r`     | Restart session |
| `Space` + `d` + `?`     | Inspect variable under cursor |


### Diff this
When two windows are open (side by side) `Space` + `d` + `t` will diff the
currently opened windows.


### Misc
`:Format` formats the current buffer with an attached language server.
The command is created when an LSP attaches.

Use `:Telescope keymaps` to show shortcuts / key bindings.
`:Telescope help_tags` offers a fuzzy find over all help files.

Type `:Lazy` to open the plugin manager.
Use `u` to update and `i` to install plugins.
`q` to close the plugin manager.

Type `:Mason` to manage language servers and other development tools.
Use `i` to install and `u` to uninstall.
`q` to close Mason.


### Comments

| Shortcut              | Description |
| --------------------- | --- |
| `g` + `c` + `c`   | Toggle comment of current line |
| `g` + `c`         | Toggle comment of selection |


### Surround-Plugin 

| Shortcut                    | Description |
| --------------------------- | --- |
| Visual mode + `S` + character | Add surrounding of "character" |
| `c` + `s` + character       | Change surrounding of "character" |
| `d` + `s` + character       | Delete surrounding of "character" |


### Undotree
Use `Space` + `u` to open the undotree.


### Obsidian Helper

| Shortcut              | Description |
| --------------------- | --- |
| `Space` + `o`          | Create a new note in your Obsidian vault |

Configure vault path with `:ObsidianHelper`.


### nvim-tree
https://github.com/nvim-tree/nvim-tree.lua
Besides browsing, it offers options to manipulate files and folders.
Except for `Space e`, these shortcuts apply inside the explorer window.

| Shortcut              | Description |
| --------------------- | --- |
| `Space` + `e`         | Toggle nvim-tree window |
| `g` + `?`             | Show Keymappings |
| `Ctrl` & `t`          | Open in new tab  |
| `Ctrl` & `v`          | Open in left & right split - vertical split  |
| `Ctrl` & `x`          | Open in up & down split - horizontal split |
| `Enter`               | Enters file |
| `a`                   | Add file or directory (with trailing `/`) |


### Quickfix List
Grep search with `Space` + `s` + `g` and hit `Ctrl` & `q` to create quickfix list from it.

| Shortcut     | Description |
| -------------| --- |
| `]` + `q`    | Next Quickfix |
| `[` + `q`    | Prev Quickfix |


### Fugitive (Git Plugin)
https://github.com/tpope/vim-fugitive

Use `:G` to show Git status, or `:G <command>` to run a Git command.
Do not forget to SAVE the file before trying to add it to the staging area.
To stage a file `:G add -A`.
For committing use `:G commit`.
To push use `:G push`.


## TMUX

| Shortcut                  | Description |
| ------------------------- | --- |
| `Ctrl` & `a` + `-`        | Split up & down |
| `Ctrl` & `a` + `\|`       | Split left & right |
| `Ctrl` & `a` + `x`        | Close current pane |
| `Ctrl` & `a` + `z`        | Toggle current pane is 100% |
| `Ctrl` & `a` + h,j,k,l    | Move to pane in direction |
| `Ctrl` & `a` + H,J,K,L    | Resize pane in direction (use shift) |
| `Ctrl` & `a` + `Space`    | Toggle layouts |
| `Ctrl` & `a` + `c`        | Create a new window |
| `Alt` & `h` or `l`        | Move to window to the left or right |
| `Ctrl` & `a` + `s`        | Open the session chooser |
| `Ctrl` & `a` + `r`        | Reload `~/.tmux.conf` |

Install tmux plugins with `Ctrl a` then `Shift i` after TPM is installed.


# Setup
Each tool has its own subfolder, so configurations can be installed independently.
Review the configuration and script before running an installer.

**Back up existing settings first.** Several scripts overwrite or remove
configuration directories, and backup behavior differs between installers.
Some scripts also install packages, download files from GitHub, or change
the default shell. These are personal setup scripts, not a universal
cross-platform installer.

## Install Scripts

For local installation, clone the repository and change into the directory
shown below before running its command. Most scripts need neighboring files
and must not be run directly from the repository root.

```sh
git clone https://github.com/mopore/jni-dot-files.git
cd jni-dot-files
```

| Tool | Directory | Command | Notes |
| --- | --- | --- | --- |
| JNI Shell | `jni-shell/` | `bash install_jni-shell.sh` | Installs and configures Zsh, Oh My Zsh, and Powerlevel10k; automatic package installation uses apt or pacman. |
| Neovim | `nvim/` | `bash install.sh` | Backs up the existing config, prompts to deploy, and installs plugins and parsers. See [prerequisites and restore instructions](./nvim/README.md). |
| tmux | `tmux/` | `bash install_tmux_config.sh` | Installs the config and TPM; automatic package installation uses apt or pacman. |
| Vim | `vim/` | `bash install_vim_config.sh` | See the [Vim README](./vim/README.md) for requirements. |
| Kitty | `kitty/` | `bash install_kitty_config.sh` | Requires Kitty. |
| Alacritty | `alacritty/` | `bash install_alacritty_config.sh` | Requires Alacritty; the supplied configuration uses the legacy YAML format. |
| WezTerm | `wezterm/` | `bash install_config.sh` | Requires WezTerm; backs up an existing `wezterm.lua` next to the installed config. |
| GTile | `gtile/` | `bash install_gtile_config.sh` | Requires GNOME, the GTile extension, and `dconf`. |
| Git | `gitconfig/` | `bash install.sh` | Copies the config to `~/.gitconfig`, prompting before overwriting. Review personal settings first. |
| Lazygit (macOS) | `lazygit/` | `bash install_macos.sh` | Requires `delta`; removes `~/.config/lazygit/` and installs into `~/Library/Application Support/lazygit/`. |
| Lazygit (Linux) | `lazygit/` | `bash install_linux.sh` | Requires `delta` and an existing `~/.config/lazygit/` directory. |
| OpenCode | `opencode/` | `bash install.sh` | Requires `fzf`; selects a profile and replaces global configuration, instructions, and skills in `~/.config/opencode/`. |

The Ollama directory contains model setup notes rather than an installer.
Install the OpenCode application separately using its [official instructions](https://opencode.ai/docs/).
The OpenCode installer copies `cli.json`, but not the separate `tui.json`
or example agent.

The following remote commands are also available for the shell, tmux, and Vim.
Review the downloaded scripts before executing them. These installers fetch
configuration from GitHub's `main` branch, including when run from a local clone.

## JNI Shell (ZSH, Oh my ZSH!, PowerLevel10k)
To install and configure the shell:
```
curl -sSL https://raw.githubusercontent.com/mopore/jni-dot-files/main/jni-shell/install_jni-shell.sh | /bin/bash
```

## Tmux
To install and configure Tmux:
```
curl -sSL https://raw.githubusercontent.com/mopore/jni-dot-files/main/tmux/install_tmux_config.sh  | /bin/bash
```

## Vim
To install and configure vim with my settings:
```
curl -sSL https://raw.githubusercontent.com/mopore/jni-dot-files/main/vim/install_vim_config.sh | /bin/bash
```

## Optional
Some installers use `mdr` to display their README when available, falling
back to `less`. On Arch-based distributions:
```
pacman -S mdr
```


# Release History

These entries describe historical changes, not the full current feature set.

## v1.0.0 (Untagged)
- Leap jumping w/ leap.nvim
- Integration of Debugging with DAP for Go
- Better exit commands
- Custom functions (smart search and highlighting, etc.)
- Lua call examples
- Better documentation

## v0.2.0
- Add Neovim config.
- Add configuration for kitty.
- Remove neovim from vim configuration.
- Update readme files.

## v0.1.0
- Vim configuration added.
- GTile Gnome extension added.
- Tmux configuration added.
- Alacritty terminal added.
