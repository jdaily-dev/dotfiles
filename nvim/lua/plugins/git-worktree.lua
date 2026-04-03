return {
  "ThePrimeagen/git-worktree.nvim",
  dependencies = {
    "nvim-telescope/telescope.nvim",
  },
  config = function()
    local worktree = require("git-worktree")

    worktree.setup({
      change_directory_command = "cd",  -- Change directory globally
      update_on_change = true,           -- Auto-update buffers when switching
      update_on_change_command = "e .",  -- Open root if current file doesn't exist
      clearjumps_on_change = true,       -- Clear jumps to avoid wrong files
      autopush = false,                  -- Don't auto-push (do it manually)
    })

    -- Load telescope extension
    require("telescope").load_extension("git_worktree")

    -- Hook to auto-refresh after operations
    worktree.on_tree_change(function(op, metadata)
      if op == worktree.Operations.Switch then
        vim.notify("Switched to worktree: " .. metadata.path, vim.log.levels.INFO)
      elseif op == worktree.Operations.Create then
        vim.notify("Created worktree: " .. metadata.path, vim.log.levels.INFO)
        -- Auto-switch to new worktree after creation
        vim.defer_fn(function()
          worktree.switch_worktree(metadata.path)
        end, 100)
      elseif op == worktree.Operations.Delete then
        vim.notify("Deleted worktree", vim.log.levels.INFO)
      end
    end)
  end,
}
