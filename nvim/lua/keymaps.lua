-- plugins keymaps are in their specific plugin config
vim.keymap.set("i", "jk", "<ESC>", {})
vim.keymap.set("n", "<leader>q", function()
	local qf_exists = false
	for _, win in pairs(vim.fn.getwininfo()) do
		if win.quickfix == 1 then
			qf_exists = true
		end
	end
	if qf_exists then
		vim.cmd("cclose")
	else
		vim.diagnostic.setqflist()
	end
end, { desc = "Toggle diagnostic quickfix list" })

vim.keymap.set("n", "<leader>l", function()
	-- Populate the location list with buffer diagnostics without jumping to them immediately
	vim.diagnostic.setloclist({ open = false })
	-- Toggle the list window: if entries exist, open and focus; otherwise close
	local ok, _ = pcall(vim.cmd.lwindow)
	if not ok then
		print("No diagnostics found!")
	end
end, { desc = "Toggle diagnostics location list" })
