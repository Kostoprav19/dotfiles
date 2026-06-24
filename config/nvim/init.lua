vim.g.omni_sql_no_default_maps = 1 -- Disable annoying default mappings for sql files

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Misc
vim.opt.autowrite = true
vim.opt.autoread = true
vim.opt.autowriteall = true
vim.opt.swapfile = false
vim.opt.undofile = true
vim.opt.exrc = true

vim.opt.encoding = "utf-8"
vim.opt.fileformat = "unix"
vim.opt.hidden = true

-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.incsearch = true
vim.opt.hlsearch = false

vim.opt.wildignore = { "__pycache__", "*.o", "*~", "*.pyc" }

-- Scrolling
vim.opt.scrolloff = 10
vim.opt.sidescrolloff = 10

-- UI
vim.opt.updatetime = 250
vim.opt.laststatus = 3
vim.opt.cursorline = false
vim.opt.signcolumn = "yes"
vim.opt.colorcolumn = "120"
vim.opt.guicursor = "a:block" -- Cursor styling
vim.opt.pumheight = 10
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.completeopt = { "menu", "menuone", "noselect" }
vim.opt.termguicolors = true -- Enable 24-bit RGB colors
vim.opt.shortmess:append("I") -- Disable intro message
vim.opt.cmdheight = 1
vim.opt.showmode = false
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.virtualedit = "block"
vim.opt.list = true
vim.opt.listchars = { tab = "  ", trail = "·", nbsp = "␣" }
vim.opt.winborder = "rounded"

-- Tabs
vim.opt.autoindent = true
vim.opt.cindent = false

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.shiftround = true
vim.opt.expandtab = true
vim.opt.backspace = "2"
vim.opt.joinspaces = false

vim.opt.wrap = false
vim.opt.breakindent = true
vim.opt.showbreak = string.rep(" ", 3)
vim.opt.linebreak = true

vim.cmd.cnoreabbrev('W w')
vim.cmd.cnoreabbrev('WQ wq')
vim.cmd.cnoreabbrev('Wq wq')
vim.cmd.cnoreabbrev('Q q')
vim.cmd.cnoreabbrev('Qa qa')
vim.cmd.cnoreabbrev('QA qa')

-- Keybindings
vim.keymap.set('n', '<leader>lf', vim.lsp.buf.format)
vim.keymap.set('n', '<leader>f', ':Pick files<CR>')
vim.keymap.set('n', '<leader>e', ':Oil<CR>')
vim.keymap.set('n', '<leader>w', ':write<CR>')
vim.keymap.set('n', '<leader>x', ':quit<CR>')
vim.keymap.set({'n', 'v', 'x'}, '<leader>y', '"+y<CR>')
vim.keymap.set({'n', 'v', 'x'}, '<leader>d', '"+y<CR>')

-- LSP
vim.lsp.enable({
	"lua_ls","rust_analyzer", "clangd", "ruff", "pyright"
})

-- Colorscheme
vim.pack.add({
	{
		src = "https://github.com/rose-pine/neovim",
		name = "rose-pine",
	},
})
require("rose-pine").setup()
vim.cmd("colorscheme rose-pine")

-- Pckages
vim.pack.add({
	{ src = "https://github.com/folke/which-key.nvim" },
	{ src = "https://github.com/rrethy/vim-illuminate"},
    { src = "https://github.com/nvim-tree/nvim-web-devicons" }, 
    { src = "https://github.com/nvim-lualine/lualine.nvim"},
    { src = "https://github.com/stevearc/oil.nvim"},
    { src = "https://github.com/nvim-mini/mini.pick"},
    { src = "https://github.com/neovim/nvim-lspconfig" },
})

require("which-key").setup({})
require('lualine').setup({})
require('mini.pick').setup()
require("oil").setup({
	lsp_file_methods = {
		enabled = true,
		timeout_ms = 1000,
		autosave_changes = true,
	},
	columns = {
		"icon",
	},
	float = {
		max_width = 0.3,
		max_height = 0.6,
		border = "rounded",
	},
})
