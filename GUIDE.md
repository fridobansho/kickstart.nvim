# Kickstart.nvim practical guide

Companion to `init.lua`. Plugins are managed by Neovim's built-in `vim.pack` (`:help vim.pack`).
Update plugins with `:lua vim.pack.update()`.

## Workflow
- `master` mirrors upstream. Keep your own config on `my-config` (or put plugins in `lua/custom/plugins/`, which upstream promises not to touch, so there are no conflicts).
- Run `scripts/sync-check.sh` to see new upstream commits, highlighted plugin/option/keymap changes, and a conflict dry-run.
- Apply: `git merge upstream/master` on your branch.

## Options (`vim.o.*`) set by default
| Option | Effect |
|---|---|
| `number` | Show line numbers (add `relativenumber` for relative jumps like `5j`). |
| `mouse = 'a'` | Mouse works in all modes. |
| `showmode = false` | Hide `-- INSERT --` (statusline shows it). |
| `clipboard = 'unnamedplus'` | Yank/paste uses the system clipboard (set after startup to keep it fast). |
| `breakindent` | Wrapped lines keep their indentation. |
| `undofile` | Undo history persists across sessions. |
| `ignorecase` + `smartcase` | Case-insensitive search unless you type a capital. |
| `signcolumn = 'yes'` | Always reserve the sign column, so text doesn't jump when diagnostics appear. |
| `updatetime = 250` | Faster CursorHold, swap writes and gitsigns refresh. |
| `timeoutlen = 300` | How long to wait for a mapped key sequence (and when which-key pops up). |
| `splitright` / `splitbelow` | New splits open right/below. |
| `list` + `listchars` | Show tabs, trailing spaces and nbsp. |
| `inccommand = 'split'` | Live preview of `:s` substitutions. |
| `cursorline` | Highlight current line. |
| `scrolloff = 10` | Keep 10 lines of context above/below the cursor. |
| `confirm` | Ask to save instead of failing on `:q` with unsaved changes. |
| `vim.g.have_nerd_font` | Set `true` if your terminal uses a Nerd Font, for nicer icons. |

## Keymaps (leader = Space)
| Keys | Effect |
|---|---|
| `<Esc>` | Clear search highlight. |
| `<Esc><Esc>` (terminal) | Leave terminal mode. |
| `<C-h/j/k/l>` | Move between windows. |
| `<leader>q` | Diagnostics to location list. |
| `<leader>f` | Format buffer (conform). |
| `<leader>sh` / `sk` | Search help / keymaps. |
| `<leader>sf` / `sg` / `sw` | Search files / live grep / word under cursor. |
| `<leader>sd` / `sr` / `s.` | Diagnostics / resume last search / recent files. |
| `<leader>sn` | Search your Neovim config files. |
| `<leader><leader>` | Switch buffers. |
| `<leader>/` | Fuzzy search in the current buffer. |
| `grr` `gri` `grd` `grt` | LSP references / implementation / definition / type definition. |
| `gra` `grn` | LSP code action / rename (Neovim defaults). |
| `gO` / `gW` | Document / workspace symbols. |
| `]c` `[c` | Next / previous git hunk. |
| `<leader>hs` `hr` `hp` `hb` `hd` | Git stage / reset / preview / blame / diff hunk. |
| `<leader>tb` / `tw` | Toggle line blame / word diff. |

Press `<leader>` and wait: which-key shows what is available. `<leader>sk` searches every keymap.

## Plugins
| Plugin | What it does |
|---|---|
| guess-indent.nvim | Auto-detects tabs vs spaces per file. |
| gitsigns.nvim | Git changes in the gutter, hunk actions, blame. |
| which-key.nvim | Popup of available keybindings. |
| tokyonight.nvim | Colour scheme. |
| todo-comments.nvim | Highlights `TODO`, `FIXME`, `NOTE`. |
| mini.nvim | Collection: `mini.ai` (better text objects), `mini.surround` (`saiw)` add, `sd'` delete, `sr)'` replace), `mini.statusline`. |
| telescope.nvim | Fuzzy finder for files, grep, help and more. |
| nvim-lspconfig + mason | Language servers: install and configure. |
| fidget.nvim | LSP progress notifications. |
| conform.nvim | Format on save / on demand. |
| blink.cmp + LuaSnip | Autocompletion and snippets. |
| nvim-treesitter | Better syntax highlighting, indent and folds. |

### Optional modules (`lua/kickstart/plugins/`, enable at the bottom of `init.lua`)
`debug` (DAP debugger), `indent_line` (indent guides), `lint` (nvim-lint linters), `autopairs` (auto-close brackets), `neo-tree` (file tree, `\`).

## What real forks do (sourced from GitHub)
Gathered on 2026-12-04 from the most-starred forks of `nvim-lua/kickstart.nvim` (`gh api repos/nvim-lua/kickstart.nvim/forks?sort=stargazers`) by reading their config files.

> [!NOTE]
> Most forks were created when kickstart used **lazy.nvim**. Their plugin specs (`return { 'author/plugin', ... }`) are lazy.nvim format. Current upstream uses built-in `vim.pack`, so translate them to `vim.pack.add { 'https://github.com/author/plugin' }` plus a `require('plugin').setup {}` call, in a file under `lua/custom/plugins/`. Check each plugin's README.

### Forks worth reading
| Fork | Notes |
|---|---|
| [dam9000/kickstart-modular.nvim](https://github.com/dam9000/kickstart-modular.nvim) | ~1000 stars, the most popular fork. Splits the single `init.lua` into modules. Useful if you want a multi-file layout. |
| [joaobibiano/kickstart.nvim](https://github.com/joaobibiano/kickstart.nvim) | Keeps its own config in `lua/custom/core/` (options, keymaps, commands) and one file per plugin in `lua/custom/plugins/`. |
| [developedbyed/kickstart.nvim](https://github.com/developedbyed/kickstart.nvim) | Visual/UI-heavy: dashboard, noice, smooth scrolling, lazygit, trouble. |
| [nickjvandyke/nvim](https://github.com/nickjvandyke/nvim) | Modern full config with its own namespace (`lua/nvandyke/`), flash, auto-save, AI plugins, stylua CI. |
| [nvim-java/starter-kickstart](https://github.com/nvim-java/starter-kickstart) | Kickstart preconfigured for Java. |
| [jmbuhr/kickstart.nvim-quarto-example](https://github.com/jmbuhr/kickstart.nvim-quarto-example) | Kickstart set up for Quarto / data-science notebooks. |
| [tragdate/soyvim](https://github.com/tragdate/soyvim) | Uses `vim.pack.add` (matching current upstream) in `lua/custom/plugins/myplugins.lua`, plus `cmdheight = 0` and Rust build helpers. |

### Adding a plugin with `vim.pack.add` (from `tragdate/soyvim`)
Create a file such as `lua/custom/plugins/myplugins.lua` and call `vim.pack.add` followed by `setup()`:
```lua
local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add {
  gh 'kdheepak/lazygit.nvim',
  gh 'sainnhe/sonokai',
}

pcall(vim.cmd.colorscheme, 'sonokai')
```

### Options and keymaps seen in joaobibiano's fork
| Setting | Effect |
|---|---|
| `relativenumber = true` | Relative line numbers, so `5j` / `5k` are easy to count. |
| `tabstop = 2`, `shiftwidth = 2`, `expandtab = true`, `autoindent = true` | 2-space indentation, tabs become spaces. |
| `wrap = false` | Long lines scroll sideways instead of wrapping. |
| Visual `J` / `K` -> `:m '>+1<CR>gv=gv` / `:m '<-2<CR>gv=gv` | Move the selected lines down/up and re-indent. |
| Normal `<C-d>` / `<C-u>` -> `<C-d>zz` / `<C-u>zz` | Half-page scroll that keeps the cursor centred. |
| Normal `n` / `N` -> `nzzzv` / `Nzzzv` | Next/previous search result, centred, folds opened. |
| Normal `J` -> `mzJ`z` | Join lines without moving the cursor. |
| Visual `<leader>D` -> `"_d` | Delete without overwriting the clipboard/register. |
| `<leader>rw` -> `:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>` | Start a file-wide replace of the word under the cursor. |
| `<leader>ee` / `ef` / `ec` / `er` | Toggle / reveal current file / collapse / refresh the nvim-tree file explorer. |

### Plugins seen in forks and what they do
| Plugin | Seen in | Effect |
|---|---|---|
| [ThePrimeagen/harpoon](https://github.com/ThePrimeagen/harpoon) (`harpoon2`) | joaobibiano | Pin a few files (`<leader>a`) and jump to them (`<leader>h1`..`h4`, `<C-e>` menu). |
| [christoomey/vim-tmux-navigator](https://github.com/christoomey/vim-tmux-navigator) | joaobibiano | Use `<C-h/j/k/l>` across both tmux panes and Neovim splits. |
| [tpope/vim-surround](https://github.com/tpope/vim-surround) | joaobibiano | Add, change or delete surrounding quotes/brackets (mini.surround already covers this in kickstart). |
| [nvim-treesitter-context](https://github.com/nvim-treesitter/nvim-treesitter-context) | joaobibiano | Pins the current function/class header at the top (`max_lines = 5`). |
| [f-person/git-blame.nvim](https://github.com/f-person/git-blame.nvim) | joaobibiano | Inline blame text with a relative date, and a key to open the commit URL. |
| [github/copilot.vim](https://github.com/github/copilot.vim) | joaobibiano | AI completion, with accept remapped off `<Tab>`. |
| [vim-test](https://github.com/vim-test/vim-test) + [vimux](https://github.com/preservim/vimux) | joaobibiano | Run the nearest test / test file (`<leader>T`, `<leader>t`) in a tmux pane. |
| [johmsalas/text-case.nvim](https://github.com/johmsalas/text-case.nvim) | joaobibiano | Convert between camelCase, snake_case and so on, with a Telescope picker. |
| [nvim-tree.lua](https://github.com/nvim-tree/nvim-tree.lua) | joaobibiano | Sidebar file explorer (kickstart's optional `neo-tree` is the equivalent). |
| [folke/trouble.nvim](https://github.com/folke/trouble.nvim) | developedbyed | Diagnostics list (`<leader>xx`, buffer-only `<leader>xd`). |
| [kdheepak/lazygit.nvim](https://github.com/kdheepak/lazygit.nvim) | developedbyed, soyvim | Full lazygit UI in a floating window (`:LazyGit`). |
| [sindrets/diffview.nvim](https://github.com/sindrets/diffview.nvim) | developedbyed | Side-by-side diffs and file history. |
| [folke/noice.nvim](https://github.com/folke/noice.nvim) | developedbyed | Replaces the cmdline, messages and popups with nicer UI. |
| [rachartier/tiny-inline-diagnostic.nvim](https://github.com/rachartier/tiny-inline-diagnostic.nvim) | developedbyed | Compact inline diagnostics (turns off default virtual text). |
| [windwp/nvim-ts-autotag](https://github.com/windwp/nvim-ts-autotag) | developedbyed | Auto-close and auto-rename HTML/JSX tags. |
| [nvim-lualine/lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) | developedbyed | Configurable statusline with themes (replaces `mini.statusline`). |
| [karb94/neoscroll.nvim](https://github.com/karb94/neoscroll.nvim) | developedbyed | Smooth scrolling animations. |
| [folke/flash.nvim](https://github.com/folke/flash.nvim) | nickjvandyke | Jump to any visible location in a few keystrokes. |
| [quarto-dev/quarto-nvim](https://github.com/quarto-dev/quarto-nvim) + [jmbuhr/otter.nvim](https://github.com/jmbuhr/otter.nvim) | jmbuhr, joenyr | LSP, completion and code execution inside Quarto/Markdown code blocks. |
