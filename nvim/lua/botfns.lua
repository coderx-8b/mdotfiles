local botfns = {}

botfns.getCmdlineMsg = function()
	local row = vim.o.lines - vim.o.cmdheight + 1
	local chars = {}
	for col = 1, vim.o.columns do
		table.insert(chars, vim.fn.screenstring(row, col))
	end
	return table.concat(chars):match("^(.-)%s*$") or ""
end

-- botfns.echoCmdline = function()
-- end

return botfns
