return {
  "nvim-neotest/neotest",
  dependencies = {
    "Nsidorenco/neotest-vstest", -- Modern VSTest adapter for C# (faster than easy-dotnet test debugging)
    "nvim-neotest/nvim-nio",
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter"
  },
  ft = { "cs" }, -- Load on C# files
  config = function()
    require("neotest").setup({
      adapters = {
        require("neotest-vstest")({
          -- DAP configuration for debugging tests
          dap_settings = {
            type = "coreclr", -- Use the coreclr adapter we configured in dap.lua
            justMyCode = false, -- Allow debugging with fewer symbols, prevents "release build" warnings
          },
        }),
      },
      -- Add some safety to prevent temp file issues
      output = {
        enabled = true,
        open_on_run = false, -- Don't auto-open output (can cause race conditions)
      },
      quickfix = {
        enabled = false,
      },
      -- Configure summary window layout
      summary = {
        open = "botright vsplit | vertical resize 150", -- Open as vertical split on right, 150 columns wide
      },
    })

    local neotest = require("neotest")

    -- Test keybindings (all using <leader>t prefix)
    vim.keymap.set("n", "<leader>tr", function()
      neotest.summary.toggle()
    end, { desc = "Test: Toggle test Runner/explorer" })

    vim.keymap.set("n", "<leader>tn", function()
      neotest.run.run()
    end, { desc = "Test: Run Nearest test" })

    vim.keymap.set("n", "<leader>tf", function()
      neotest.run.run(vim.fn.expand("%"))
    end, { desc = "Test: Run File tests" })

    vim.keymap.set("n", "<leader>td", function()
      neotest.run.run({ strategy = "dap" })
    end, { desc = "Test: Debug nearest test" })

    vim.keymap.set("n", "<leader>to", function()
      neotest.output.open({ enter = true })
    end, { desc = "Test: Show Output" })

    vim.keymap.set("n", "<leader>ta", function()
      neotest.run.run(vim.fn.getcwd())
    end, { desc = "Test: Run All tests" })

    vim.keymap.set("n", "<leader>tx", function()
      -- Kill any dotnet test processes
      vim.fn.jobstart("pkill -9 -f 'dotnet.*test'", {
        on_exit = function(_, exit_code)
          if exit_code == 0 then
            vim.notify("Killed dotnet test processes. Close/reopen test runner (<leader>tr) to refresh UI.", vim.log.levels.WARN)
          else
            vim.notify("No running dotnet test processes found", vim.log.levels.INFO)
          end
        end
      })

      -- Try to stop neotest gracefully (may not update UI)
      neotest.run.stop()
    end, { desc = "Test: Stop/eXit running tests (force kill)" })

  end,
}
