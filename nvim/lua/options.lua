-- Sync system clipboard seamlessly
vim.opt.clipboard = "unnamedplus"

-- Line numbers with relative numbers for quick vertical jumps
vim.opt.number = true
vim.opt.relativenumber = true

-- Keep the cursor padded 8 lines away from window edges while scrolling
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8

-- Keep sign column on to prevent annoying visual shifts during linting/LSP checks
vim.opt.signcolumn = "yes"

-- Enable persistent undo history across buffer/editor restarts
vim.opt.undofile = true
-- Number of spaces that a <Tab> counts for
vim.opt.tabstop = 4
vim.opt.softtabstop = 4

-- Number of spaces used for each step of (auto)indent
vim.opt.shiftwidth = 4

-- Convert tabs to actual spaces
vim.opt.expandtab = true

-- Copy indent structure from previous line on newlines
vim.opt.smartindent = true
-- Ignore case patterns in search queries
vim.opt.ignorecase = true

-- Override ignorecase if search pattern contains uppercase characters
vim.opt.smartcase = true

-- Highlight all matching target patterns concurrently
vim.opt.hlsearch = true

-- Activate native 0.12 insert-mode auto-completion engine
-- vim.o.autocomplete = false
-- vim.o.complete = "o,.,w,b"
-- vim.opt.completeopt = { "menu", "menuone", "noinsert", "preinsert", "fuzzy", "popup" }

-- Enforce borders on the completion popups for immediate UI legibility
vim.o.pumborder = "single"

-- Restrict massive completion dropdown footprints
vim.o.pummaxwidth = 20
vim.o.background = "dark"

-- Enable native inline diff rendering to compare blocks cleanly
-- vim.o.diffopt = "internal,filler,closeoff,inline"
