local plugin_dir = {}

local function remove_plugin(url)
	for i = #plugin_dir, 1, -1 do
		if plugin_dir[i] == url then
			table.remove(plugin_dir, i)
		end
	end
end

local function add_plugin(url)
	table.insert(plugin_dir, url)
end


add_plugin("https://github.com/saghen/blink.lib")
add_plugin("https://github.com/saghen/blink.cmp")
add_plugin("https://github.com/nvim-mini/mini.files")
add_plugin("https://github.com/nvim-mini/mini.icons")
add_plugin("https://github.com/nvim-lualine/lualine.nvim")
add_plugin("https://github.com/neovim/nvim-lspconfig")
add_plugin("https://github.com/stevearc/conform.nvim")
add_plugin("https://github.com/folke/flash.nvim")
add_plugin("https://github.com/nvim-mini/mini.pairs")
add_plugin("https://github.com/nvim-treesitter/nvim-treesitter")
add_plugin("https://github.com/nvim-treesitter/nvim-treesitter-context")
add_plugin("https://github.com/MeanderingProgrammer/render-markdown.nvim")
add_plugin("https://github.com/lewis6991/gitsigns.nvim")
add_plugin("https://github.com/coderx-8b/pack_handle")
add_plugin("https://codeberg.org/mfussenegger/nvim-lint.git")
add_plugin("https://github.com/coderx-8b/find_in")
add_plugin("https://github.com/coderx-8b/bot_calc")
add_plugin("https://github.com/coderx-8b/zoom_in")

add_plugin("https://github.com/folke/tokyonight.nvim")
vim.pack.add(plugin_dir)

require("plugins.lualine")
require("plugins.mini")
require("plugins.conform")
require("plugins.flash")
require("plugins.lsp")
require("plugins.nvim_treesitter")
require("plugins.blink")
require("plugins.nvim_lint")
require("plugins.pack_handle")

vim.cmd([[colorscheme tokyonight]])
