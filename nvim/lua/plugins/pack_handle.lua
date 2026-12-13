require("pack_handle").setup({
    config_file = vim.fn.stdpath("config") .. "/lua/plugins/init.lua"
})

vim.keymap.set("n", "<leader>p", ":MyPack<cr>", {silent=true})

require("zoom_in").setup({ keymap = false })
vim.keymap.set("n", "<C-z>", require("zoom_in").toggle)



