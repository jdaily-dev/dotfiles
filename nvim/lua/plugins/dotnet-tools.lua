return {
  "tuliopaim/dotnet-tools.nvim",
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "nvim-lua/plenary.nvim",
    "mfussenegger/nvim-dap",
  },
  ft = { "cs", "csproj", "sln" },
  config = function()
    require("dotnet-tools").setup({
      auto_build = true,
      launch_settings_path = "Properties/launchSettings.json",
      dll_search_paths = { "bin/Debug", "bin/Release" },
      test_runner_preference = nil,
    })
  end,
}
