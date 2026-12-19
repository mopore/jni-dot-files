 ```
._   _                 _             _  ___      _        _             _   
| \ | | ___  _____   _(_)_ __ ___   | |/ (_) ___| | _____| |_ __ _ _ __| |_ 
|  \| |/ _ \/ _ \ \ / / | '_ ` _ \  | ' /| |/ __| |/ / __| __/ _` | '__| __|
| |\  |  __/ (_) \ V /| | | | | | | | . \| | (__|   <\__ \ || (_| | |  | |_ 
|_| \_|\___|\___/ \_/ |_|_| |_| |_| |_|\_\_|\___|_|\_\___/\__\__,_|_|   \__|
                                                                            
```

A Neovim configuration based on [TJ DeVries's](https://github.com/tjdevries) video on 
[Effective Neovim: Instant IDE](https://www.youtube.com/watch?v=stqUbv-5u2s) and the corresponding
[kickstart.nvim script](https://github.com/nvim-lua/kickstart.nvim).
It incorporates personal Vim settings and ideas from
[ThePrimeagen's Neovim config](https://github.com/ThePrimeagen/init.lua).

The current setup includes Lazy for plugins, Mason and native LSP configuration,
Blink completion, Telescope search, Treesitter, Git integration, Go debugging,
Copilot, and a local Obsidian helper. See the
[shortcut reference](../README.md#neovim-shortcuts) in the main README.

## Prerequisites

- Install Neovim separately. The configuration uses Neovim 0.11+ APIs,
  including `vim.lsp.config` and `winborder`, and includes a Treesitter path
  for 0.12. Older Neovim versions are not supported by this configuration.
- Have Bash, Git, `zip`, and network access available. The installer downloads
  plugins and compiles Treesitter parsers.
- The installer supports Homebrew, pacman, or apt and ensures a C compiler
  and `tree-sitter` CLI are available. It may invoke `sudo` on Linux or
  start installation of Apple's command-line tools on macOS.
- Install `make` to enable Telescope's native fzf extension, and `ripgrep`
  for text search. For example:

  ```sh
  # macOS
  brew install ripgrep

  # Debian / Ubuntu
  sudo apt-get install ripgrep

  # Arch / Manjaro
  sudo pacman -S ripgrep
  ```

- Install the runtimes needed by your language servers, such as Go,
  Node.js/npm, and Python. Mason is configured to install `gopls`, `ts_ls`,
  `lua_ls`, `pylsp`, `bashls`, and `eslint`.
- For Go debugging, install Delve and ensure `dlv` is on your `PATH`:

  ```sh
  go install github.com/go-delve/delve/cmd/dlv@latest
  ```

- Clipboard integration uses OSC 52; use a terminal that supports it.

## Install

Run from this repository's `nvim/` directory:

```sh
bash install.sh
```

The script backs up a nonempty `~/.config/nvim/` to a timestamped ZIP in
`~/.config/nvim_backup/`, ensures build dependencies, and asks whether to
deploy this configuration.

**Deployment replaces `~/.config/nvim/`.** It copies `src/`, clears selected
Treesitter caches and the installed `lazy-lock.json`, synchronizes plugins
headlessly, and compiles parsers for Bash, TypeScript, TSX, Go, Python, Rust,
and C++. Back up any local customizations before proceeding.

To skip confirmation prompts while retaining the backup step:

```sh
bash install.sh --noconfirm
```

This flag does not bypass operating-system authentication or package-manager
requirements. The installer does not install Neovim itself.

After installation, use `:Lazy` to manage plugins and `:Mason` to manage
language servers and tools. Authenticate Copilot separately; see
[Copilot settings and authentication](../README.md#github-copilot).

## Restore from backup

Run the [restore script](./restore_from_backup.zsh) from this directory:

```sh
zsh restore_from_backup.zsh
```

It requires Zsh, `fzf`, and `unzip`. It selects a ZIP from
`~/.config/nvim_backup/` (using `fzf` when there are multiple backups) and
asks before replacing a nonempty current configuration. Restoration does
not back up the configuration being replaced or restore plugin caches.

## Configuration layout

- [`src/init.lua`](./src/init.lua): sets `Space` as leader and loads the configuration.
- [`src/lua/config/`](./src/lua/config/): plugin bootstrap, settings, keymaps, and plugin definitions.
- [`src/lua/custom/jni_additions/`](./src/lua/custom/jni_additions/): personal commands, search helpers, and debugging mappings.
- [`src/lua/obsidian-helper.nvim/`](./src/lua/obsidian-helper.nvim/): local plugin for creating notes in an Obsidian vault.
- [`src/lua/lunajson.lua`](./src/lua/lunajson.lua) and [`src/lua/lunajson/`](./src/lua/lunajson/): bundled JSON library.
- [`helloWorld/`](./helloWorld/): Go example for calling an external program.

The separate [Vim configuration](../vim/README.md) remains in `vim/` at
the repository root.

## Custom local commands

The `custom.jni_additions` module provides two demonstration commands:

- `:TestMe` displays a notification; it does not invoke an external program.
- `:ReadWriteExternal` invokes `helloworld`, passing JSON as an argument and
  parsing JSON from standard output with the bundled `lunajson` library.

To build the optional example, run from `nvim/`:

```sh
mkdir -p "$HOME/.local/bin"
go build -C helloWorld -o "$HOME/.local/bin/helloworld" .
```

Ensure `~/.local/bin/` is on Neovim's `PATH`.
The example is not built by `install.sh`.
