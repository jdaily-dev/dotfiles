local actions = require "telescope.actions"
local action_state = require "telescope.actions.state"

-- Custom delete buffer action
local delete_buffer = function(prompt_bufnr)
  local current_picker = action_state.get_current_picker(prompt_bufnr)
  current_picker:delete_selection(function(selection)
    vim.api.nvim_buf_delete(selection.bufnr, { force = false })
  end)
end

-- Custom delete mark action (for marks picker)
local delete_mark = function(prompt_bufnr)
  local selection = action_state.get_selected_entry()
  -- Debug: print selection to see its structure
  vim.print(selection)
end

return {
  defaults = {
    vimgrep_arguments = {
      "rg",
      "--color=never",
      "--no-heading",
      "--with-filename",
      "--line-number",
      "--column",
      "--smart-case",
    },
    mappings = {
      i = {
        -- Override <C-d> to delete buffer in buffer picker
        ["<C-d>"] = delete_buffer,
      },
      n = {
        ["<C-d>"] = delete_buffer,
      },
    },
  },
  pickers = {
    marks = {
      mappings = {
        n = {
          ["d"] = delete_mark,
          ["<C-d>"] = delete_mark,
        },
        i = {
          ["<C-d>"] = delete_mark,
        },
      },
    },
  },
}
