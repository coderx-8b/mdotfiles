local botfns = require("botfns")

function DeleteSwapFile(all)
	-- TODO: implement for deleting all swap files when all is true
	-- TODO: still incomplete and have errors
	if all == "false" or nil then
		all = false
	else
		all = true
	end

	-- for now assume all is always false
	local status = vim.fn.delete(vim.fn.swapname(vim.api.nvim_get_current_buf()))
	print(status)
end

function DeleteInactivePlugins(isNotify)
	if isNotify == "false" or nil then
		isNotify = false
	else
		isNotify = true
	end
	local plugins = vim.pack.get()
	local pluginsToDelete = {} -- [] inactive plugins
	local index = 1
	for _, plugin in ipairs(plugins) do
		if plugin.active == false then
			pluginsToDelete[index] = plugin.spec.name
			index = index + 1
		end
	end
	-- if no plugins to delete just return
	if #pluginsToDelete == 0 then
		return
	end
	vim.pack.del(pluginsToDelete)
	local msg = #pluginsToDelete .. " Plugins Deleted Successfully!"

	-- assuming no provider is provided
	if isNotify == false then
		vim.notify(msg, vim.log.levels.INFO, {
			title = "Bot",
			timeout = 2000,
		})
	else
		print(msg)
	end

	local cmdMsg = botfns.getCmdlineMsg()

	if not isNotify and cmdMsg == msg then
		vim.defer_fn(function()
			print("")
		end, 2000)
	end
end

vim.api.nvim_create_user_command("DeleteInactivePlugins", function(opts)
	DeleteInactivePlugins(opts.fargs[1])
end, { desc = "Delete all inactive plugins.", nargs = "?" })

vim.keymap.set("n", "<leader><leader>", ":FindIn<cr>", {silent=true})

vim.keymap.set("n", "<leader>b", ":FindIn buffer<cr>", {silent=true})
vim.keymap.set("n", "<leader>h", ":FindInHelp<cr>", {silent=true})

