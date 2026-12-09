# Environment Setup

## Nerd Fornt

You can install font from [Nerd Fonts](https://www.nerdfonts.com/) to show icons on terminal.

## System Packages

| Package  | Optional                    |
| -------- | --------------------------- |
| bash     |                             |
| gcc      |                             |
| make     |                             |
| git      |                             |
| lazygit  |                             |
| rp       |                             |
| shfmt    |                             |
| node     |                             |
| java     |                             |
| maven    |                             |
| python   |                             |
| jdtls    |                             |
| tsserver | `npm install -g typescript` |

# Git

## LazyGit

Set `$HOME/.config/lazygit/config.yml` as following for return and quit command from Lazygit.

```yaml
keybinding:
  universal:
    quit: "<c-q>"
    return: "<c-r>"
```

# Search (grep)

## Live Grep

Telescope will search binary for live grep in the following order.

1. rg (ripgrep)
2. git grep (git)
3. grep

# LSP

| Language   | Tool               | Installation                                                                                                                                                           |
| ---------- | ------------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| TypeScript | typescript-tools   | No separate TS LSP needed. The tool directly uses the tsserver. But you should have a tsserver installed in your local project or global(`npm install -g typescript`). |
| Java       | jdtls              | [Installation guide](https://github.com/eclipse-jdtls/eclipse.jdt.ls#installation)                                                                                     |
| Java DAP   | java-debug-adapter | `:MasonInstall java-debug-adapter`                                                                                                                                     |
| Python     | basedpyright       | Mason Managed - Easy Installation. `:MasonInstall basedpyright` or `uv tool install basedpyright`                                                                      |
| Python     | ty                 | Compiled Standalone Binary. [Installation guide](https://docs.astral.sh/ty/installation/)                                                                              |

# Formatter

| Language   | Formatter | Installation                                       |
| ---------- | --------- | -------------------------------------------------- |
| TypeScript | prettier  | Optional global install: `npm install -g prettier` |
| Shell      | shfmt     | `:MasonInstall shfmt`                              |
| Lua        | stylua    | `:MasonInstall stylua`                             |
| Python     | ruff      | `:MasonInstall ruff`                               |
