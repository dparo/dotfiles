-- Disable netrw. We hijack netrw using nvim-tree plugin
-- vim.g.loaded_netrw = 1
-- vim.g.loaded_netrwPlugin = 1

vim.g.netrw_banner = 0
vim.g.netrw_browse_split = 0
vim.g.netrw_altv = 1
-- vim.g.netrw_liststyle = 3

-- Spell checking
vim.o.encoding = "utf-8"
vim.o.fileformats = "unix,dos"
vim.o.spelllang = "en"
vim.o.title = true
vim.o.ignorecase = true
vim.o.lazyredraw = false
vim.o.history = 4096

vim.o.selection = "exclusive"

vim.o.background = "dark"
vim.o.guifont = "JetBrains Mono NL:h9.0"

vim.o.list = true
vim.o.listchars = "tab:→ ,trail:·,extends:↷,precedes:↶" -- eol:↵,

vim.o.statusline = "%f %h%w%m%r%=%y %{&fileformat} %{&fileencoding?&fileencoding:&encoding}    %-14.(%l,%c%V%) %P"

vim.o.follow = true -- Enableds multicursor follow-mode: cursor relative motions performed by the primary cursor, cascade to all cursors.

vim.o.swapfile = false
vim.o.backup = false
vim.o.undofile = true
vim.o.undolevels = 100 -- Default: 1000. Limit it to avoid explosion of ~/.cache/nvim/nvim/undo/
vim.o.undoreload = 1000 -- Default: 10000. Limit it to avoid explosion of ~/.cache/nvim/nvim/undo/
vim.o.writebackup = false

vim.o.number = true
vim.o.relativenumber = false -- Relative line numbers

vim.o.wrap = false
vim.o.showbreak = "↳"

vim.o.signcolumn = "auto:3"

vim.o.showmode = false
vim.o.cursorline = true
-- Highlight the screen column of the cursor
vim.o.cursorcolumn = false
vim.o.scrolloff = 4
vim.o.sidescroll = 1
vim.o.sidescrolloff = 8
vim.o.hlsearch = true
vim.o.ruler = true
vim.o.autoindent = true
vim.o.backspace = "indent,eol,start"
vim.o.incsearch = true
-- Append g flag by default to substitution commands %s/foo/bar/g
vim.o.gdefault = true
vim.o.showcmd = true
vim.o.cmdheight = 1 -- Number of screen lines to use for the command-line.  Helps avoiding |hit-enter| prompts if raised.
vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.expandtab = true
vim.o.shiftwidth = 4
vim.o.smarttab = true
vim.o.smartindent = true
vim.o.smartcase = true
vim.o.cindent = true
vim.o.breakindent = true
-- Show live results of search and replace.
vim.o.inccommand = "nosplit"

vim.o.hidden = true
vim.o.wildmode = "longest,list,full"
vim.o.wildmenu = true
vim.o.wildignore = ".git,.hg,.svn,*~,*.png,*.jpg,*.gif,*.settings,Thumbs.db,*.min.js,*.swp,publish/*,intermediate/*,*.o,*.hi,Zend,vendor"

vim.o.completeopt = "menuone,noinsert,noselect"
-- Avoid showing message extra message when using completion
vim.o.shortmess = vim.o.shortmess .. "c"
vim.o.shortmess = vim.o.shortmess .. "I"       -- Avoid intro message (splash message)
vim.o.pumheight = 16

vim.o.mouse = "a"
vim.o.errorbells = false
vim.o.conceallevel = 0 -- Set to >= 1 for obsidian.nvim
vim.o.whichwrap = "b,s,<,>,[,]"
vim.o.clipboard = "unnamedplus"


vim.o.belloff = "all"

vim.o.splitbelow = true
vim.o.splitright = true

-- Automatically updates the file on external changes
vim.o.autoread = true

-- Remove the `c` from formatoptions to avoid continuing
-- comments when creating a newline
vim.o.formatoptions = "tqj"

-- Timeout used to resolve ambiguity about key sequence presses
-- That is if `<C-x><C-s>` and `<C-x>` alone are both mapped to
-- 2 different commands, nvim waits timeoutlen (if timeout is set)
-- for a following keystroke before determining that the user really
-- wanted to type <C-x> alone
vim.o.timeout = true
vim.o.timeoutlen = 1000

-- Same concept of timeout above, but for terminal escape sequences. Due to
-- latency when VIM finds an escape key it needs to wait a little bit to
-- determine if the user really typed <Escape>, or a keychord combination.
-- The higher, the less false positives but less usable when using escape.
-- If too low and the connection is slow (example SSH or even TMUX since it
-- adds latency), keychords combination may be incorrectly classified as
-- <Escape> keys
vim.o.ttimeout = true
vim.o.ttimeoutlen = 20

-- Number of milliseconds before triggering a cursorhold autocommand
vim.o.updatetime = 250

vim.o.foldenable = false

-- Winbar support nvim version 0.8 and above
if vim.fn.has "nvim-0.8" == 1 then
    vim.o.winbar = "=%=%m %f"

    vim.o.laststatus = 3

    vim.o.cmdheight = 1

    vim.o.spell = false
end

vim.o.makeprg = ""

if vim.fn.executable "rg" then
    vim.o.grepprg = "rg --smart-case --follow --hidden --vimgrep --glob=!.git/ $*"
    vim.o.grepformat = "%f:%l:%c:%m"
elseif vim.fn.executable "ag" then
    vim.o.grepprg = "ag --smart-case --follow --hidden --vimgrep --ignore .git/ $*"
    vim.o.grepformat = "%f:%l:%c:%m"
end

vim.g.termdebug_wide = 1
vim.g.tex_flavor = "latex" -- Sometimes .tex files are opened in vim as ft=plaintex. This defaults to open all .tex files with ft=tex

-- Load native gdb plugin bundled with neovim, use TermdebugCommand to start debugging with GDB
-- vim.cmd [[ packadd termdebug ]]
