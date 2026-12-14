local local_plugins = {
	{
		"ThePrimeagen/99",
		config = function()
			local _99 = require("99")
			_99.setup({
				md_files = {
					"AGENTS.md",
				},
				completion = {
					source = "cmp",
				},
			})
			vim.keymap.set("n", "<leader>9s", function()
				_99.search()
			end)
			vim.keymap.set("v", "<leader>9vv", function()
				_99.visual()
			end)
			vim.keymap.set("v", "<leader>9vp", function()
				_99.visual_prompt()
			end)
			vim.keymap.set("n", "<leader>9x", function()
				_99.stop_all_requests()
			end)
			vim.keymap.set("n", "<leader>9i", function()
				_99.info()
			end)
			vim.keymap.set("n", "<leader>9l", function()
				_99.view_logs()
			end)
			vim.keymap.set("n", "<leader>9n", function()
				_99.next_request_logs()
			end)
			vim.keymap.set("n", "<leader>9p", function()
				_99.prev_request_logs()
			end)
		end,
	},

	{
		"ThePrimeagen/harpoon",
		branch = "harpoon2",
		dependencies = { "nvim-lua/plenary.nvim" },
		config = function()
			local harpoon = require("harpoon")

			harpoon:setup()

			vim.keymap.set("n", "<leader>A", function()
				harpoon:list():prepend()
			end)
			vim.keymap.set("n", "<leader>a", function()
				harpoon:list():add()
			end)
			vim.keymap.set("n", "<C-e>", function()
				harpoon.ui:toggle_quick_menu(harpoon:list())
			end)

			vim.keymap.set("n", "<M-1>", function()
				harpoon:list():select(1)
			end)
			vim.keymap.set("n", "<M-2>", function()
				harpoon:list():select(2)
			end)
			vim.keymap.set("n", "<M-3>", function()
				harpoon:list():select(3)
			end)
			vim.keymap.set("n", "<M-4>", function()
				harpoon:list():select(4)
			end)
		end,
	},
}

return local_plugins
