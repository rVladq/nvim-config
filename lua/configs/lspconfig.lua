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

-- Enable language servers
vim.lsp.enable(servers)

-- if lsp == "arduino_language_server" then
-- 	capabilities.textDocument = capabilities.textDocument or {}
-- 	capabilities.workspace = capabilities.workspace or {}
--
-- 	-- Prevent Arduino LS from crashing when clangd requests a semantic-token refresh.
-- 	capabilities.textDocument.semanticTokens = vim.NIL
-- 	capabilities.workspace.semanticTokens = vim.NIL
-- end
