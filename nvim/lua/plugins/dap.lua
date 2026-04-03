return {
  {
    "mfussenegger/nvim-dap",
    event = "VeryLazy",
  },
  {
    "rcarriga/nvim-dap-ui",
    dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
    event = "VeryLazy",
    config = function()
      local dap, dapui = require("dap"), require("dapui")
      dapui.setup({
        expand_lines = true,
        controls = { enabled = false },
        floating = { border = "rounded" },
        render = {
          max_type_length = 70,
          max_value_lines = 200,
        },
        layouts = {
          {
            elements = {
              { id = "repl", size = 1.0 },
            },
            size = 15,
            position = "bottom",
          },
          {
            elements = {
              { id = "scopes", size = 1.0 },
            },
            size = 70,
            position = "right",
          },
        },
      })

      -- Custom debug signs with Nerd Font icons and colors
      vim.fn.sign_define("DapBreakpoint", { text = "\u{f28d}", texthl = "DapBreakpoint", linehl = "", numhl = "" })
      vim.fn.sign_define("DapBreakpointCondition", { text = "\u{f059}", texthl = "DapBreakpointCondition", linehl = "", numhl = "" })
      vim.fn.sign_define("DapBreakpointRejected", { text = "\u{f28e}", texthl = "DapBreakpointRejected", linehl = "", numhl = "" })
      vim.fn.sign_define("DapLogPoint", { text = "\u{f02d}", texthl = "DapLogPoint", linehl = "", numhl = "" })
      vim.fn.sign_define("DapStopped", { text = "\u{f061}", texthl = "DapStopped", linehl = "DapStoppedLine", numhl = "" })

      -- Highlight colors for debug signs
      vim.api.nvim_set_hl(0, "DapBreakpoint", { fg = "#e51400" })           -- Red for breakpoints
      vim.api.nvim_set_hl(0, "DapBreakpointCondition", { fg = "#f0a000" })  -- Orange for conditional
      vim.api.nvim_set_hl(0, "DapBreakpointRejected", { fg = "#6c6c6c" })   -- Gray for rejected
      vim.api.nvim_set_hl(0, "DapLogPoint", { fg = "#61afef" })             -- Blue for log points
      vim.api.nvim_set_hl(0, "DapStopped", { fg = "#98c379" })              -- Green for current line
      vim.api.nvim_set_hl(0, "DapStoppedLine", { bg = "#2e4d3d" })          -- Subtle green bg for stopped line

      -- Manual coreclr adapter for direct launch (fallback when not using dotnet-tools)
      local netcoredbg_path = vim.fn.expand("~/.local/share/nvim/mason/bin/netcoredbg")

      dap.adapters.coreclr = {
        type = 'executable',
        command = netcoredbg_path,
        args = {'--interpreter=vscode'}
      }

      -- Auto-open/close dap-ui
      -- dap.listeners.after.event_initialized["dapui_config"] = function()
      --   dapui.open()
      -- end
      -- dap.listeners.before.event_terminated["dapui_config"] = function()
      --   dapui.close()
      -- end
      -- dap.listeners.before.event_exited["dapui_config"] = function()
      --   dapui.close()
      -- end
    end,
  },
}
