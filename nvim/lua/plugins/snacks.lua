return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  ---@type snacks.Config
  opts = {
    -- Core replacements
    notifier = {
      enabled = true,
      timeout = 3000,
    },
    lazygit = {
      enabled = true,
      configure = true, -- auto-configure colorscheme
    },

    -- Performance enhancements
    bigfile = {
      enabled = true,
      size = 1.5 * 1024 * 1024, -- 1.5MB
    },
    quickfile = {
      enabled = true,
    },

    -- Buffer management
    bufdelete = {
      enabled = true,
    },

    -- Visual enhancements
    indent = {
      enabled = true,
      animate = {
        enabled = true,
      },
    },
    words = {
      enabled = true,
      debounce = 100,
    },
    statuscolumn = {
      enabled = true,
      left = { "mark", "sign" },
      right = { "fold", "git" },
      folds = {
        open = true,
        git_hl = true,
      },
      git = {
        patterns = { "GitSign" },
      },
    },

    -- Focus & productivity
    zen = {
      enabled = true,
      toggles = {
        dim = true,
        git_signs = false,
        diagnostics = false,
      },
      zoom = {
        width = 0.8,
        height = 0.9,
      },
    },
    scroll = {
      enabled = true,
      animate = {
        duration = { step = 15, total = 250 },
        easing = "linear",
      },
    },
    terminal = {
      enabled = true,
      win = {
        position = "float",
        border = "rounded",
        width = 0.8,
        height = 0.8,
      },
    },

    -- Startup
    dashboard = {
      enabled = true,
      preset = {
        keys = {
          { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
          { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
          { icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
          { icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
          { icon = " ", key = "c", desc = "Config", action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
          { icon = " ", key = "s", desc = "Restore Session", section = "session" },
          { icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy", enabled = package.loaded.lazy ~= nil },
          { icon = " ", key = "q", desc = "Quit", action = ":qa" },
        },
        -- Header is defined dynamically in sections below
      },
      sections = {
        -- Custom dynamic header with ASCII art
        {
          text = {
            { "     _                 _       _       __        __            _        _                  ", hl = "WorkshopTitle" },
          },
          align = "center",
        },
        {
          text = {
            { "    | | __ _  ___ ___ | |__   ( )___  \\ \\      / /__  _ __ | | _____| |__   ___  _ __   ", hl = "WorkshopTitle" },
          },
          align = "center",
        },
        {
          text = {
            { " _  | |/ _` |/ __/ _ \\| '_ \\  |// __|  \\ \\ /\\ / / _ \\| '__| |/ / __| '_ \\ / _ \\| '_ \\  ", hl = "WorkshopTitle" },
          },
          align = "center",
        },
        {
          text = {
            { "| |_| | (_| | (_| (_) | |_) |  \\__ \\   \\ V  V / (_) | |  |   <\\__ \\ | | | (_) | |_) | ", hl = "WorkshopTitle" },
          },
          align = "center",
        },
        {
          text = {
            { " \\___/ \\__,_|\\___\\___/|_.__/   |___/    \\_/\\_/ \\___/|_|  |_|\\_\\___/_| |_|\\___/| .__/  ", hl = "WorkshopTitle" },
          },
          align = "center",
        },
        {
          text = {
            { "                                                                                 |_|     ", hl = "WorkshopTitle" },
          },
          align = "center",
          padding = 0,  -- Reduced spacing after header
        },
        {
          text = (function()
            local hour = tonumber(vim.fn.strftime("%H"))
            if hour >= 5 and hour < 12 then
              -- Morning: Coffee
              return {
                { "☕ Where ", hl = "WorkshopSubtitle" },
                { "coffee", hl = "CoffeeWord" },
                { " becomes reality ☕", hl = "WorkshopSubtitle" },
              }
            elseif hour >= 12 and hour < 18 then
              -- Afternoon: Naps
              return {
                { "💤  Where ", hl = "WorkshopSubtitle" },
                { "naps", hl = "NapWord" },
                { " become reality 💤", hl = "WorkshopSubtitle" },
              }
            else
              -- Evening: Life
              return {
                { "🌙 Where ", hl = "WorkshopSubtitle" },
                { "life", hl = "LifeWord" },
                { " becomes reality 🌙", hl = "WorkshopSubtitle" },
              }
            end
          end)(),
          align = "center",
          padding = 2,  -- Increased spacing after tagline
        },
        {
          pane = 1,
          section = "keys",
          gap = 1,
          padding = 1,
        },
        {
          pane = 1,
          section = "startup",
        },
        (function()
          local hour = tonumber(vim.fn.strftime("%H"))
          local image, width, height

          if hour >= 5 and hour < 12 then
            -- Morning settings
            image = "coffee2.png"
            options = "-C -b -d 52,23"
          elseif hour >= 12 and hour < 18 then
            -- Afternoon settings
            image = "nap.png"
            options = "-C -b --dimensions 55,30"
          else
            -- Evening settings
            image = "gaming.png"
            options = "-C -b -d 55,30"
          end

          return {
            pane = 2,
            section = "terminal",
            cmd = string.format("%s/.local/bin/ascii-image-converter '%s/.config/nvim/dash/%s' %s; sleep .1", vim.env.HOME, vim.env.HOME, image, options),
            height = 30,
            padding = 1,
            indent = 2,
          }
        end)(),
      },
    },

    -- Development & productivity
    scratch = {
      enabled = true,
      win = {
        border = "rounded",
        width = 100,
        height = 30,
      },
      autowrite = true, -- auto-save scratch buffer
    },
    dim = {
      enabled = true,
      scope = {
        min_size = 5,
        max_size = nil,
      },
    },
    input = {
      enabled = true,
    },
    rename = {
      enabled = true,
    },
    profiler = {
      enabled = true,
    },
    debug = {
      enabled = true,
    },

    -- Styles
    styles = {
      notification = {
        border = "rounded",
        zindex = 100,
        ft = "markdown",
        wo = {
          winblend = 5,
          wrap = true,
        },
      },
    },
  },
  keys = {
    -- LazyGit
    {
      "<leader>gg",
      function()
        Snacks.lazygit()
      end,
      desc = "LazyGit",
    },
    {
      "<leader>gf",
      function()
        Snacks.lazygit.log_file()
      end,
      desc = "LazyGit Current File History",
    },
    {
      "<leader>gl",
      function()
        Snacks.lazygit.log()
      end,
      desc = "LazyGit Log",
    },

    -- Buffer management
    {
      "<leader>bd",
      function()
        Snacks.bufdelete()
      end,
      desc = "Delete Buffer",
    },
    {
      "<leader>bo",
      function()
        Snacks.bufdelete.other()
      end,
      desc = "Delete Other Buffers",
    },

    -- Zen mode
    {
      "<leader>z",
      function()
        Snacks.zen()
      end,
      desc = "Toggle Zen Mode",
    },
    {
      "<leader>Z",
      function()
        Snacks.zen.zoom()
      end,
      desc = "Toggle Zoom",
    },

    -- Terminal
    {
      "<leader>tt",
      function()
        Snacks.terminal()
      end,
      desc = "Toggle Terminal",
      mode = { "n", "t" },
    },

    -- Notifications
    {
      "<leader>un",
      function()
        Snacks.notifier.hide()
      end,
      desc = "Dismiss All Notifications",
    },
    {
      "<leader>nh",
      function()
        Snacks.notifier.show_history()
      end,
      desc = "Notification History",
    },

    -- Git
    {
      "<leader>gb",
      function()
        require("gitsigns").toggle_current_line_blame()
      end,
      desc = "Toggle Git Blame (Inline)",
    },

    -- Scratch buffers
    {
      "<leader>.",
      function()
        Snacks.scratch()
      end,
      desc = "Toggle Scratch Buffer",
    },
    {
      "<leader>S",
      function()
        Snacks.scratch.select()
      end,
      desc = "Select Scratch Buffer",
    },

    -- Profiler
    {
      "<leader>pp",
      function()
        Snacks.profiler.toggle()
      end,
      desc = "Toggle Profiler",
    },
    {
      "<leader>ph",
      function()
        Snacks.profiler.highlight()
      end,
      desc = "Profiler Highlights",
    },
  },
  init = function()
    -- Define custom colors for workshop header
    vim.api.nvim_set_hl(0, 'WorkshopTitle', { fg = '#89b4fa', bold = true })
    vim.api.nvim_set_hl(0, 'WorkshopSubtitle', { fg = '#94e2d5', italic = true })
    -- Statusline custom module highlights
    vim.api.nvim_set_hl(0, 'StMacro', { fg = '#1e1e2e', bg = '#f38ba8', bold = true })
    vim.api.nvim_set_hl(0, 'StSearch', { fg = '#1e1e2e', bg = '#f9e2af', bold = true })
    vim.api.nvim_set_hl(0, 'StHarpoon', { fg = '#1e1e2e', bg = '#89b4fa', bold = true })
    -- Time-specific word colors
    vim.api.nvim_set_hl(0, 'CoffeeWord', { fg = '#A0522D', bold = true })  -- Brown
    vim.api.nvim_set_hl(0, 'NapWord', { fg = '#87CEEB', bold = true })     -- Light blue
    vim.api.nvim_set_hl(0, 'LifeWord', { fg = '#FFD700', bold = true })    -- Yellow blue

    vim.api.nvim_create_autocmd("User", {
      pattern = "VeryLazy",
      callback = function()
        -- Setup some globals for easier access
        _G.dd = function(...)
          Snacks.debug.inspect(...)
        end
        _G.bt = function()
          Snacks.debug.backtrace()
        end
        vim.print = _G.dd

        -- Use Snacks for vim.ui
        vim.ui.input = Snacks.input.input
        vim.ui.select = Snacks.picker.select

        -- Create some toggle maps
        Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
        Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
        Snacks.toggle.option("relativenumber", { name = "Relative Number" }):map("<leader>uL")
        Snacks.toggle.diagnostics():map("<leader>ud")
        Snacks.toggle.line_number():map("<leader>ul")
        Snacks.toggle
          .option("conceallevel", { off = 0, on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2 })
          :map("<leader>uc")
        Snacks.toggle.treesitter():map("<leader>uT")
        Snacks.toggle.option("background", { off = "light", on = "dark", name = "Dark Background" }):map("<leader>ub")
        Snacks.toggle.inlay_hints():map("<leader>uh")
        Snacks.toggle.dim():map("<leader>uD")
      end,
    })

    -- Show dashboard when all buffers are closed
    vim.api.nvim_create_autocmd("BufDelete", {
      group = vim.api.nvim_create_augroup("snacks_dashboard_auto", { clear = true }),
      callback = function(event)
        -- Small delay to ensure buffer is actually deleted
        vim.schedule(function()
          local bufs = vim.fn.getbufinfo({ buflisted = 1 })
          -- Check if there are any real buffers left (not empty, not special)
          local has_real_buffer = false
          for _, buf in ipairs(bufs) do
            if buf.name ~= "" and vim.bo[buf.bufnr].buftype == "" then
              has_real_buffer = true
              break
            end
          end

          -- If no real buffers left, show dashboard
          if not has_real_buffer then
            -- Only show if we're in a normal buffer (not terminal, etc.)
            if vim.bo.buftype == "" then
              Snacks.dashboard.open()
            end
          end
        end)
      end,
    })
  end,
}
