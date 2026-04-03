-- Simple treesitter-based folding for C# files
-- Only folds methods (not classes, properties, or other members)

return {
  {
    "nvim-treesitter/nvim-treesitter",
    ft = "cs",
    config = function()
      -- Only configure once per session
      if vim.g.cs_folding_configured then
        return
      end
      vim.g.cs_folding_configured = true

      -- Setup C# folding autocmd
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("cs_method_folding", { clear = true }),
        pattern = "cs",
        callback = function()
          local bufnr = vim.api.nvim_get_current_buf()

          -- Basic fold settings
          -- Note: foldcolumn is handled by Snacks statuscolumn
          vim.opt_local.foldenable = true
          vim.opt_local.foldlevel = 99  -- Don't auto-fold anything
          vim.opt_local.foldlevelstart = 99
          vim.opt_local.fillchars = 'fold: '

          -- Use manual folding (we'll create method folds explicitly)
          vim.opt_local.foldmethod = 'manual'

          -- Custom foldtext to show method signatures cleanly
          _G.cs_foldtext = function()
            local line = vim.fn.getline(vim.v.foldstart)
            local line_count = vim.v.foldend - vim.v.foldstart + 1

            -- Preserve indentation, remove trailing brace
            local indent = line:match('^%s*') or ''
            local content = line:gsub('^%s+', ''):gsub('%s*{%s*$', '')

            return indent .. content .. ' { ... } ' .. line_count .. ' lines'
          end
          vim.opt_local.foldtext = 'v:lua.cs_foldtext()'

          -- Helper: Get all method nodes in buffer
          local function get_method_nodes()
            local ok, parser = pcall(vim.treesitter.get_parser, bufnr, 'c_sharp')
            if not ok or not parser then return {} end

            local ok_parse, trees = pcall(function() return parser:parse() end)
            if not ok_parse or not trees or #trees == 0 then return {} end

            local tree = trees[1]
            local root = tree:root()
            local methods = {}

            -- Query for method declarations only (not properties, constructors, etc.)
            local ok_query, query = pcall(vim.treesitter.query.parse, 'c_sharp', [[
              (method_declaration) @method
            ]])
            if not ok_query or not query then return {} end

            for id, node in query:iter_captures(root, bufnr, 0, -1) do
              if query.captures[id] == 'method' then
                table.insert(methods, node)
              end
            end

            return methods
          end

          -- Helper: Create manual folds for all methods
          local function create_method_folds()
            -- Clear existing folds
            pcall(vim.cmd, 'normal! zE')

            local methods = get_method_nodes()
            if #methods == 0 then return end

            local ok, cursor_pos = pcall(vim.fn.getcurpos)
            if not ok then return end

            for _, method in ipairs(methods) do
              local start_row = method:start() + 1  -- Convert to 1-indexed
              local end_row = method:end_() + 1

              -- Create fold for this method
              pcall(vim.cmd, start_row .. ',' .. end_row .. 'fold')
            end

            pcall(vim.fn.setpos, '.', cursor_pos)
          end

          -- Create initial method folds once after buffer is fully loaded
          -- Only happens on file open, all other folding is manual
          vim.fn.timer_start(200, function()
            if vim.api.nvim_buf_is_valid(bufnr) then
              pcall(create_method_folds)
            end
          end)

          -- Helper: Find parent method node at cursor
          local function get_current_method()
            local cursor = vim.api.nvim_win_get_cursor(0)
            local row = cursor[1] - 1  -- Convert to 0-indexed

            local node = vim.treesitter.get_node({ bufnr = bufnr, pos = { row, 0 } })
            if not node then return nil end

            -- Walk up the tree to find method_declaration
            while node do
              if node:type() == 'method_declaration' then
                return node
              end
              node = node:parent()
            end

            return nil
          end

          -- zm: Fold all methods in the buffer
          -- Shows only method signatures, leaves classes unfolded
          vim.keymap.set('n', 'zm', function()
            -- Recreate folds first (in case buffer changed)
            create_method_folds()

            local cursor_pos = vim.fn.getcurpos()
            local line_count = vim.api.nvim_buf_line_count(bufnr)

            -- Close all folds (which are only methods now)
            for lnum = 1, line_count do
              if vim.fn.foldclosed(lnum) == -1 and vim.fn.foldlevel(lnum) > 0 then
                vim.fn.cursor(lnum, 1)
                vim.cmd('normal! zc')
              end
            end

            vim.fn.setpos('.', cursor_pos)
          end, { desc = 'Fold all methods', buffer = bufnr })

          -- zo: Toggle current method fold recursively
          -- If folded: unfold everything inside
          -- If unfolded: fold the method
          vim.keymap.set('n', 'zo', function()
            local current_line = vim.fn.line('.')
            local cursor_pos = vim.fn.getcurpos()

            -- First check if we're on a line that has a fold
            local fold_level = vim.fn.foldlevel(current_line)
            local fold_closed = vim.fn.foldclosed(current_line)

            if fold_level > 0 then
              -- We're on a line with a fold, toggle it directly
              if fold_closed ~= -1 then
                -- Fold is closed, open it
                vim.cmd('normal! zo')
              else
                -- Fold is open, close it
                vim.cmd('normal! zc')
              end
              return
            end

            -- Not on a fold line, try to find parent method
            local method = get_current_method()
            if not method then
              vim.notify('Not inside a method', vim.log.levels.INFO)
              return
            end

            local start_row = method:start() + 1  -- Convert to 1-indexed

            -- Move cursor to method start to operate on the fold
            vim.fn.cursor(start_row, 1)

            -- Check if this line has a fold and if it's closed
            local fold_start = vim.fn.foldclosed(start_row)

            if fold_start ~= -1 then
              -- Fold is closed, open it
              vim.cmd('normal! zo')
            else
              -- Fold is open (or doesn't exist), close it
              if vim.fn.foldlevel(start_row) > 0 then
                vim.cmd('normal! zc')
              else
                -- No fold exists, create it
                create_method_folds()
                vim.cmd('normal! zc')
              end
            end

            -- Restore cursor position
            vim.fn.setpos('.', cursor_pos)
          end, { desc = 'Toggle current method fold', buffer = bufnr })

          -- zO: Unfold everything in buffer
          vim.keymap.set('n', 'zO', function()
            vim.cmd('normal! zR')
          end, { desc = 'Unfold everything', buffer = bufnr })
        end,
      })
    end,
  },
}
