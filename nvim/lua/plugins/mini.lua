local miniFiles = require("mini.files")
miniFiles.setup()
local minifiles_toggle = function()
	if not miniFiles.close() then
		miniFiles.open()
	end
end
vim.keymap.set("n", "<C-n>", minifiles_toggle, {})

require("mini.pairs").setup()
require("mini.icons").setup()

-- local miniPick = require("mini.pick")
-- miniPick.setup()

-- vim.keymap.set("n", "<leader><leader>", function()
--     miniPick.builtin.files({tool = 'rg'})
-- end, {})

-- vim.keymap.set("n", "<leader>pc", function()
--
--     miniPick.builtin.files({tool = 'rg'}, {source = {cwd = '~/.config'}})

-- end, {desc="Pick files inside .config directory"})
-- vim.keymap.set("n", "<leader>pg", miniPick.builtin.grep, {})
-- vim.keymap.set("n", "<leader>pl", miniPick.builtin.grep_live, {})
-- vim.keymap.set("n", "<leader>b", miniPick.builtin.buffers, {})
-- vim.keymap.set("n", "<leader>h", miniPick.builtin.help, {})

-- local miniMisc = require("mini.misc")
-- miniMisc.setup()
-- vim.keymap.set("n", "<C-z>", miniMisc.zoom, {})
