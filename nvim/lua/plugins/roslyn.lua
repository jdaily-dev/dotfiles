return {
  "seblyng/roslyn.nvim",
  ft = { "cs", "razor" },
  opts = {
    config = {
      capabilities = (function()
        local capabilities = vim.lsp.protocol.make_client_capabilities()
        capabilities.textDocument.foldingRange = {
          dynamicRegistration = false,
          lineFoldingOnly = true
        }
        return capabilities
      end)(),
    },
  },
}
