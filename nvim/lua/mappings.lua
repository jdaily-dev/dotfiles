require "nvchad.mappings"

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- Tmux navigation (must be after nvchad.mappings to override <C-h/j/k/l>)
map("n", "<C-h>", "<cmd>TmuxNavigateLeft<CR>", { desc = "Navigate left (tmux/vim)" })
map("n", "<C-l>", "<cmd>TmuxNavigateRight<CR>", { desc = "Navigate right (tmux/vim)" })
map("n", "<C-j>", "<cmd>TmuxNavigateDown<CR>", { desc = "Navigate down (tmux/vim)" })
map("n", "<C-k>", "<cmd>TmuxNavigateUp<CR>", { desc = "Navigate up (tmux/vim)" })

-- My Mappings
map("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "LSP code action" })
map("n", "gl", vim.diagnostic.open_float, { desc = "Show line diagnostics" })
map("n", "<leader>dd", ":Telescope diagnostics<CR>", { desc = "Show all diagnostics" })
map("n", "gI", vim.lsp.buf.implementation, { desc = "LSP go to implementation" })

-- Git blame is now handled by Snacks.nvim (<leader>gb)

-- Git worktree mappings (using <leader>gw prefix for git worktree)
map("n", "<leader>gw", function()
  require('telescope').extensions.git_worktree.git_worktrees()
end, { desc = "Git: List worktrees" })

map("n", "<leader>gW", function()
  require('telescope').extensions.git_worktree.create_git_worktree()
end, { desc = "Git: Create worktree" })

-- Alternative jump forward mapping (since <C-i> conflicts with <Tab>)
map('n', '<C-p>', '<C-i>', { desc = 'Jump forward in jump list' })

-- Harpoon mappings
local harpoon = require("harpoon")
map("n", "<leader>a", function() harpoon:list():add() end, { desc = "Harpoon add file" })
map("n", "<C-e>", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, { desc = "Harpoon menu" })
map("n", "<leader>1", function() harpoon:list():select(1) end, { desc = "Harpoon file 1" })
map("n", "<leader>2", function() harpoon:list():select(2) end, { desc = "Harpoon file 2" })
map("n", "<leader>3", function() harpoon:list():select(3) end, { desc = "Harpoon file 3" })
map("n", "<leader>4", function() harpoon:list():select(4) end, { desc = "Harpoon file 4" })
map("n", "<leader>?h", function()
  local help = {
    "── HARPOON CHEATSHEET ──",
    "",
    "ADD / MANAGE:",
    "  <leader>a     Add current file to list",
    "  <C-e>         Open quick menu (reorder/remove)",
    "",
    "JUMP TO FILES:",
    "  <leader>1     Jump to file 1",
    "  <leader>2     Jump to file 2",
    "  <leader>3     Jump to file 3",
    "  <leader>4     Jump to file 4",
    "",
    "QUICK MENU:",
    "  Edit lines to reorder files",
    "  Delete a line to remove a file",
    "  <CR> to jump to file under cursor",
    "  <Esc> / q to close",
    "",
    "STATUSLINE:",
    "  Blue flag icon shows current harpoon slot",
  }
  vim.api.nvim_echo({{table.concat(help, "\n"), "Normal"}}, false, {})
end, { desc = "Help: Harpoon cheatsheet" })

-- .NET / Dotnet commands (using <leader>n prefix for .NET)
-- dotnet-tools.nvim commands
map("n", "<leader>nd", ":DotnetDebug<CR>", { desc = ".NET: Debug with launch profile" })
map("n", "<leader>ns", ":UserSecrets<CR>", { desc = ".NET: User secrets" })
map("n", "<leader>nt", ":DotnetTest<CR>", { desc = ".NET: Run test at cursor" })
map("n", "<leader>nT", ":DotnetTestClass<CR>", { desc = ".NET: Run all tests in class" })
-- Basic dotnet shell commands
map("n", "<leader>nr", ":!dotnet run<CR>", { desc = ".NET: Run project" })
map("n", "<leader>nb", ":!dotnet build<CR>", { desc = ".NET: Build" })
map("n", "<leader>nc", ":!dotnet clean<CR>", { desc = ".NET: Clean" })
map("n", "<leader>nR", ":!dotnet restore<CR>", { desc = ".NET: Restore" })

-- Test commands (using <leader>t prefix for tests)
-- Note: <leader>tt is used for Terminal (see snacks.lua)
-- All test mappings are defined in lua/plugins/neotest.lua

-- Telescope grep with test file filtering
map("n", "<leader>fW", function()
  require("telescope.builtin").live_grep({
    glob_pattern = { "!*Test.cs", "!*Tests.cs" },
  })
end, { desc = "Telescope: Grep (exclude tests)" })

-- Telescope grep for visual selection
map("v", "<leader>fw", function()
  local saved_reg = vim.fn.getreg("v")
  vim.cmd([[noautocmd sil norm "vy]])
  local selection = vim.fn.getreg("v")
  vim.fn.setreg("v", saved_reg)
  require("telescope.builtin").grep_string({ search = selection })
end, { desc = "Telescope: Grep selection" })

-- Window resize mappings
map("n", "<M-Up>", ":resize +2<CR>", { desc = "Increase window height" })
map("n", "<M-Down>", ":resize -2<CR>", { desc = "Decrease window height" })
map("n", "<M-Left>", ":vertical resize -2<CR>", { desc = "Decrease window width" })
map("n", "<M-Right>", ":vertical resize +2<CR>", { desc = "Increase window width" })
map("n", "<M-=>", "<C-w>=", { desc = "Equalize window sizes" })

-- DAP (Debugger) mappings - using <leader>d prefix for debug
map("n", "<leader>dc", function() require("dap").continue() end, { desc = "Debug: Continue/Start" })
map("n", "<leader>do", function() require("dap").step_over() end, { desc = "Debug: Step Over" })
map("n", "<leader>di", function() require("dap").step_into() end, { desc = "Debug: Step Into" })
map("n", "<leader>ds", function() require("dap").step_out() end, { desc = "Debug: Step Out" })
map("n", "<leader>db", function() require("dap").toggle_breakpoint() end, { desc = "Debug: Toggle Breakpoint" })
map("n", "<leader>dB", function() require("dap").set_breakpoint(vim.fn.input('Breakpoint condition: ')) end, { desc = "Debug: Conditional Breakpoint" })
map("n", "<leader>du", function()
  local view = vim.fn.winsaveview()
  require("dapui").toggle()
  vim.defer_fn(function()
    vim.fn.winrestview(view)
  end, 50)
end, { desc = "Debug: Toggle UI" })
map("n", "<leader>dl", function() require("dap").run_last() end, { desc = "Debug: Run Last" })
map("n", "<leader>dx", function() require("dap").terminate() end, { desc = "Debug: Exit/Terminate" })

-- Smart K: Use dap-ui eval during debug sessions, LSP hover otherwise
map({ "n", "v" }, "K", function()
  local dap = require("dap")
  if dap.session() then
    require("dapui").eval()
  else
    vim.lsp.buf.hover()
  end
end, { desc = "Hover: Debug eval or LSP hover" })

-- Marks
map("n", "<leader>fm", ":Telescope marks<CR>", { desc = "Telescope: Marks" })
map("n", "<leader>?m", function()
  local help = {
    "── MARKS CHEATSHEET ──",
    "",
    "SET MARKS:",
    "  m{a-z}    Set local mark (buffer only)",
    "  m{A-Z}    Set global mark (across files)",
    "",
    "JUMP TO MARKS:",
    "  '{a-zA-Z} Jump to line of mark",
    "  `{a-zA-Z} Jump to exact position",
    "  ''        Jump to last jump position",
    "  '.        Jump to last edit position",
    "  '^        Jump to last insert position",
    "",
    "SPECIAL MARKS:",
    "  '<  '>    Start/end of last visual selection",
    "  '[  ']    Start/end of last yank/change",
    "",
    "DELETE MARKS:",
    "  :delm {x} Delete mark x",
    "  :delm!    Delete all lowercase marks",
    "",
    "TELESCOPE (<leader>fm):",
    "  d / <C-d> Delete mark under cursor",
  }
  vim.api.nvim_echo({{table.concat(help, "\n"), "Normal"}}, false, {})
end, { desc = "Help: Marks cheatsheet" })

map("n", "<leader>?D", function()
  local help = {
    "── DADBOD (DATABASE) CHEATSHEET ──",
    "",
    "OPEN / MANAGE:",
    "  <leader>Du    Toggle DB UI panel",
    "  <leader>Da    Add a new connection",
    "  <leader>Df    Find DB buffer",
    "",
    "DB UI PANEL:",
    "  <CR>          Expand/collapse or select",
    "  r / R         Refresh schema / all schemas",
    "  d             Delete saved query",
    "  A             Add saved query or connection",
    "",
    "QUERY BUFFER:",
    "  <leader>S     Execute query (normal: whole buffer)",
    "  <leader>S     Execute query (visual: selection only)",
    "  <leader>W     Save query",
    "",
    "ENV VAR SETUP (~/.zshrc):",
    "  export DB_URL_DEV=\"postgresql://...\"",
    "  export DB_URL_STAGE=\"postgresql://...\"",
    "  export DB_URL_PROD_RO=\"postgresql://...\"",
    "  Name after DB_URL_ becomes the display name",
    "",
    "MCP SERVERS (Claude Code):",
    "  Same env vars used by postgres MCP servers",
    "  claude mcp add <name> --scope user \\",
    "    -- npx -y @anthropic/mcp-postgres ${DB_URL_NAME}",
  }
  vim.api.nvim_echo({{table.concat(help, "\n"), "Normal"}}, false, {})
end, { desc = "Help: Dadbod cheatsheet" })

map("n", "<leader>?d", function()
  local help = {
    "── DIFFVIEW CHEATSHEET ──",
    "",
    "OPEN/CLOSE:",
    "  <leader>gD    Open diff view (working changes)",
    "  <leader>gh    File history (current file)",
    "  <leader>gH    Branch history (all commits)",
    "  <leader>gq    Close diff view (closes the tab)",
    "",
    "FILE PANEL (left side):",
    "  j / k         Navigate files",
    "  <CR>          Open file diff",
    "  s             Stage/unstage file",
    "  S             Stage all",
    "  U             Unstage all",
    "  X             Restore file (discard changes)",
    "  L             Open commit log",
    "  <Tab>         Toggle file panel",
    "",
    "DIFF NAVIGATION:",
    "  ]c            Next hunk",
    "  [c            Previous hunk",
    "  ]x            Next conflict",
    "  [x            Previous conflict",
    "",
    "MERGE CONFLICTS:",
    "  co            Choose OURS",
    "  ct            Choose THEIRS",
    "  cb            Choose BASE",
    "  ca            Choose ALL",
    "  dx            Delete conflict region",
  }
  vim.api.nvim_echo({{table.concat(help, "\n"), "Normal"}}, false, {})
end, { desc = "Help: Diffview cheatsheet" })
