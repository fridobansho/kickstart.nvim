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

## Commonly chosen additions in forks (general community knowledge, not a live survey)
These are well-known and widely used. Check each project's README before adding. Put them in `lua/custom/plugins/`.
| Choice | Effect |
|---|---|
| `vim.o.relativenumber = true` | Relative line numbers for fast `Nj`/`Nk` jumps. |
| `vim.o.tabstop/shiftwidth/expandtab` | Your indent style. |
| `vim.o.wrap = false` | Don't wrap long lines. |
| `vim.o.termguicolors` | True colour (default on in recent Neovim). |
| Keymaps `<C-d>zz` / `<C-u>zz` | Keep cursor centred when paging. |
| Visual `J`/`K` move lines | `:m '>+1<CR>gv=gv` moves the selected lines. |
| Visual `<` / `>` that keep selection | Re-select after indenting. |
| oil.nvim | Edit the filesystem like a buffer. |
| harpoon (v2) | Pin and jump between a few key files. |
| flash.nvim | Jump anywhere on screen in 2–3 keys. |
| lazygit.nvim / neogit / vim-fugitive | Full Git UI inside Neovim. |
| trouble.nvim | Nicer diagnostics/quickfix list. |
| nvim-ufo | Better code folding. |
| undotree | Browse undo history as a tree. |
| nvim-treesitter-context | Sticky function/class header on top. |
| lualine / bufferline | Fancier statusline / tabs. |
| snacks.nvim / fzf-lua | Alternative picker and utilities. |
| vim-sleuth / vim-tmux-navigator | Indent detection / seamless tmux and Neovim navigation. |
| Catppuccin / gruvbox / rose-pine | Other colour schemes. |
