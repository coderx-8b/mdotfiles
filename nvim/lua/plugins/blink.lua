local cmp = require("blink.cmp")
cmp.build():pwait()


cmp.setup({

    enabled = function() return not vim.tbl_contains({ "c", "cpp" }, vim.bo.filetype) end,
	keymap = {

		preset = "none",
		["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
		["<C-e>"] = { "hide", "fallback" },
		["<CR>"] = { "select_and_accept", "fallback" },

		["<Up>"] = { "select_prev", "fallback" },
		["<Down>"] = { "select_next", "fallback" },
		["<C-p>"] = { "select_prev", "fallback_to_mappings" },
		["<C-n>"] = { "select_next", "fallback_to_mappings" },

		["<C-b>"] = { "scroll_documentation_up", "fallback" },
		["<C-f>"] = { "scroll_documentation_down", "fallback" },

		["<Tab>"] = { "snippet_forward", "fallback" },
		["<S-Tab>"] = { "snippet_backward", "fallback" },

		-- ["<C-k>"] = { "show_signature", "hide_signature", "fallback" },
	},

	cmdline = {

		keymap = {
			-- optionally, inherit the mappings from the top level `keymap`
			-- instead of using the neovim defaults
			-- preset = 'inherit',

			["<CR>"] = { "select_and_accept", "fallback" },
		},
	},

    completion = {

        documentation = {auto_show = false}

    }

})

