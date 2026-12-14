local parsers = {
	"vimdoc",
	"javascript",
	"typescript",
	"c",
	"lua",
	"rust",
	"jsdoc",
	"bash",
	"go",
	"templ",
	"tsx",
	"json",
	"yaml",
	"toml",
	"luadoc",
	"vim",
	"query",
	"markdown",
	"markdown_inline",
	"c_sharp",
	"php",
	"html",
	"css",
	"sql",
	"dockerfile",
	"gitcommit",
	"diff",
	"regex",
}

local max_highlight_filesize = 100 * 1024 -- 100 KB
local no_highlight = { html = true }
local regex_highlight_too = { markdown = true }

-- Whether treesitter highlighting should be skipped for this buffer.
local function highlight_disabled(lang, buf)
	if no_highlight[lang] then
		print("disabled")
		return true
	end

	local stats = vim.uv.fs_stat(vim.api.nvim_buf_get_name(buf))
	if stats and stats.size > max_highlight_filesize then
		vim.notify(
			"File larger than 100KB treesitter disabled for performance",
			vim.log.levels.WARN,
			{ title = "Treesitter" }
		)
		return true
	end
	return false
end

-- Start highlighting and indentation for a buffer whose parser is installed.
local function attach(buf, lang)
	if not highlight_disabled(lang, buf) then
		vim.treesitter.start(buf, lang)
		if regex_highlight_too[lang] then
			vim.bo[buf].syntax = "ON"
		end
	end
	vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
end

-- Attach to a buffer, installing its parser first when nvim-treesitter knows it.
local function on_filetype(ev)
	local lang = vim.treesitter.language.get_lang(ev.match)
	if not lang then
		return
	end
	if vim.treesitter.language.add(lang) then
		attach(ev.buf, lang)
		return
	end

	local ts = require("nvim-treesitter")
	if not vim.list_contains(ts.get_available(), lang) then
		return
	end
	ts.install(lang):await(function()
		if vim.api.nvim_buf_is_valid(ev.buf) and vim.treesitter.language.add(lang) then
			attach(ev.buf, lang)
		end
	end)
end

return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			require("nvim-treesitter").setup({})
			require("nvim-treesitter").install(parsers)

			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("theprimeagen-treesitter", { clear = true }),
				callback = on_filetype,
			})
		end,
	},

	{
		"nvim-treesitter/nvim-treesitter-textobjects",
		branch = "main",
		dependencies = { "nvim-treesitter/nvim-treesitter" },
	},

	{
		"nvim-treesitter/nvim-treesitter-context",
		after = "nvim-treesitter",
		config = function()
			require("treesitter-context").setup({
				enable = true, -- Enable this plugin (Can be enabled/disabled later via commands)
				multiwindow = false, -- Enable multiwindow support.
				max_lines = 0, -- How many lines the window should span. Values <= 0 mean no limit.
				min_window_height = 0, -- Minimum editor window height to enable context. Values <= 0 mean no limit.
				line_numbers = true,
				multiline_threshold = 20, -- Maximum number of lines to show for a single context
				trim_scope = "outer", -- Which context lines to discard if `max_lines` is exceeded. Choices: 'inner', 'outer'
				mode = "cursor", -- Line used to calculate context. Choices: 'cursor', 'topline'
				-- Separator between context and content. Should be a single character string, like '-'.
				-- When separator is set, the context will only show up when there are at least 2 lines above cursorline.
				separator = nil,
				zindex = 20, -- The Z-index of the context window
				on_attach = nil, -- (fun(buf: integer): boolean) return false to disable attaching
			})
		end,
	},
}
