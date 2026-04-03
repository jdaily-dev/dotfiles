return {
  "kristijanhusak/vim-dadbod-ui",
  dependencies = {
    { "tpope/vim-dadbod", lazy = true },
    { "kristijanhusak/vim-dadbod-completion", ft = { "sql", "mysql", "plsql" }, lazy = true },
  },
  cmd = { "DBUI", "DBUIToggle", "DBUIAddConnection", "DBUIFindBuffer" },
  keys = {
    { "<leader>Du", "<cmd>DBUIToggle<cr>", desc = "DB: Toggle UI" },
    { "<leader>Da", "<cmd>DBUIAddConnection<cr>", desc = "DB: Add connection" },
    { "<leader>Df", "<cmd>DBUIFindBuffer<cr>", desc = "DB: Find buffer" },
  },
  init = function()
    vim.g.db_ui_use_nerd_fonts = 1

    -- Dynamically load connections from env vars matching DB_URL_*
    -- Set these in your shell profile (~/.zshrc):
    --   export DB_URL_DEV="postgresql://user:pass@dev-host:5432/dbname"
    --   export DB_URL_STAGE="postgresql://user:pass@stage-host:5432/dbname"
    --   export DB_URL_PROD_RO="postgresql://readonly:pass@prod-host:5432/dbname"
    -- The name after DB_URL_ becomes the display name (lowercased, underscores kept)
    local dbs = {}
    for key, val in pairs(vim.fn.environ()) do
      local name = key:match("^DB_URL_(.+)$")
      if name then
        table.insert(dbs, { name = name:lower(), url = val })
      end
    end
    table.sort(dbs, function(a, b) return a.name < b.name end)
    vim.g.dbs = dbs
  end,
}
