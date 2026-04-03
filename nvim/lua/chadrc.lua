-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

M.base46 = {
	theme = "aquarium",

	hl_override = {
		TelescopeSelection = { bg = "#264f78", bold = true },
		LineNr = { fg = "#8a9a7b" },
		CursorLineNr = { fg = "#e0af68", bold = true },
		DiagnosticVirtualTextError = { fg = "#db4b4b", bg = "NONE", italic = true },
		DiagnosticVirtualTextWarn = { fg = "#e0af68", bg = "NONE", italic = true },
		DiagnosticVirtualTextInfo = { fg = "#0db9d7", bg = "NONE", italic = true },
		DiagnosticVirtualTextHint = { fg = "#1abc9c", bg = "NONE", italic = true },
		DiagnosticUnnecessary = { fg = "#6a7066", italic = true },
	},
}

M.ui = {
	statusline = {
		order = { "mode", "file", "context", "git", "%=", "harpoon", "dap", "macro", "lsp_msg", "%=", "search", "diagnostics", "lsp", "cursor", "cwd" },
		modules = {
			dap = function()
				local ok, dap = pcall(require, "dap")
				if ok and dap.session() then
					return "%#DapBreakpoint# \u{f188} DEBUG "
				end
				return ""
			end,
			macro = function()
				local reg = vim.fn.reg_recording()
				if reg ~= "" then
					return "%#StMacro# \u{f111} REC @" .. reg .. " "
				end
				return ""
			end,
			search = function()
				if vim.v.hlsearch == 1 then
					local ok, result = pcall(vim.fn.searchcount, { maxcount = 999 })
					if ok and result.total > 0 then
						return "%#StSearch# " .. result.current .. "/" .. result.total .. " "
					end
				end
				return ""
			end,
			context = function()
				local ok, ts = pcall(vim.treesitter.get_node)
				if not ok or not ts then return "" end
				local node = ts
				while node do
					local type = node:type()
					if type == "function_declaration" or type == "method_declaration"
						or type == "function_definition" or type == "method_definition"
						or type == "class_declaration" or type == "class_definition"
						or type == "function_item" or type == "impl_item" then
						local name_node = node:field("name")[1]
						if name_node then
							local name = vim.treesitter.get_node_text(name_node, 0)
							return "%#St_lspInfo# 󰊕 " .. name .. " "
						end
					end
					node = node:parent()
				end
				return ""
			end,
			harpoon = function()
				local ok, harpoon = pcall(require, "harpoon")
				if not ok then return "" end
				local list = harpoon:list()
				local current = vim.fn.expand("%:p:.")
				for i = 1, list:length() do
					local item = list:get(i)
					if item and item.value == current then
						return " \u{f024} " .. i
					end
				end
				return ""
			end,
		},
	},
	tabufline = {
		enabled = true,
		bufwidth = 30, -- default is 21
	},
}

-- M.nvdash = { load_on_startup = true }

return M
