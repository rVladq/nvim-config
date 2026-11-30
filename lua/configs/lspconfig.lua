require("nvchad.configs.lspconfig").defaults()

local servers = {
	"html",
	"cssls",
	"csharp_ls",
	"clangd",
	"arduino_language_server",
	"ts_ls",
	"rust_analyzer",
}

-- Diagnostic highlights
vim.api.nvim_set_hl(0, "DiagnosticUnnecessary", {
	fg = "#a29bfe",
	italic = true,
})

-- Diagnostic configuration
vim.diagnostic.config({
	virtual_text = {
		format = function(diag)
			if diag.severity == vim.diagnostic.severity.WARN then
				return nil
			end

			return diag.message
		end,
	},
	update_in_insert = true,
})

-- Keybindings
vim.keymap.set("n", "<leader>R", vim.lsp.buf.rename, {
	desc = "LSP Rename",
})

-- Rounded floating window borders
vim.opt.winborder = "rounded"

vim.lsp.config("csharp_ls", {
	on_init = function() end,
})

vim.lsp.enable(servers)
-- Enable language servers
vim.lsp.enable(servers)
