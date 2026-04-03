return {
  "echasnovski/mini.animate",
  version = false,
  event = "VeryLazy",
  opts = function()
    -- Only enable non-conflicting animations (Snacks handles scroll/indent)
    local animate = require("mini.animate")
    return {
      -- Cursor path animation
      cursor = {
        enable = true,
        timing = animate.gen_timing.linear({ duration = 150, unit = "total" }),
      },
      -- Disable scroll (Snacks handles this)
      scroll = {
        enable = false,
      },
      -- Window resize animation
      resize = {
        enable = true,
        timing = animate.gen_timing.linear({ duration = 100, unit = "total" }),
      },
      -- Window open/close animation
      open = {
        enable = true,
        timing = animate.gen_timing.linear({ duration = 150, unit = "total" }),
      },
      -- Window close animation
      close = {
        enable = true,
        timing = animate.gen_timing.linear({ duration = 150, unit = "total" }),
      },
    }
  end,
}
