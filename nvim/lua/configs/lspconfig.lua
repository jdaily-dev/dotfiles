require("nvchad.configs.lspconfig").defaults()

-- Get the default capabilities and add folding support for native LSP folding
local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities.textDocument.foldingRange = {
  dynamicRegistration = false,
  lineFoldingOnly = true
}

-- Your original servers
local servers = { "html", "cssls" }

vim.lsp.enable(servers)

-- Note: roslyn is handled by seblyng/roslyn.nvim plugin, no manual config needed
-- The plugin automatically sets up roslyn with proper capabilities

-- read :h vim.lsp.config for changing options of lsp servers
