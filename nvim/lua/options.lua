require "nvchad.options"

vim.opt.relativenumber = true
vim.opt.number = true

-- Keep cursor centered vertically (works with Snacks.scroll)
vim.opt.scrolloff = 999

-- Ensure relative numbers stay enabled
vim.api.nvim_create_autocmd({ "BufEnter", "FocusGained", "InsertLeave", "CmdlineLeave", "WinEnter" }, {
  pattern = "*",
  group = vim.api.nvim_create_augroup("RelativeNumberOn", { clear = true }),
  callback = function()
    if vim.o.number and vim.api.nvim_get_mode().mode ~= "i" then
      vim.opt.relativenumber = true
    end
  end,
})

-- Disable key display in bottom right
vim.opt.showcmd = false

-- Remove underlines from info/hint diagnostics (applied late via LspAttach to ensure it sticks)
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("DiagnosticUnderlineOff", { clear = true }),
  once = true,
  callback = function()
    vim.api.nvim_set_hl(0, "DiagnosticUnderlineInfo", {})
    vim.api.nvim_set_hl(0, "DiagnosticUnderlineHint", {})
  end,
})


-- Start neovim server with project-specific socket for lazygit integration
local function setup_project_socket()
  local git_root = vim.fn.systemlist("git rev-parse --show-toplevel")[1]
  if vim.v.shell_error == 0 and git_root then
    -- Create a unique socket name based on the git root path
    local hash = vim.fn.sha256(git_root):sub(1, 8)
    local socket_path = string.format("/tmp/nvimsocket-%s", hash)

    -- Try to start the server, ignore if socket already exists
    local ok = pcall(vim.fn.serverstart, socket_path)
    if ok then
      vim.g.project_socket = socket_path
    end
  end
end

-- Setup socket when nvim starts
setup_project_socket()
