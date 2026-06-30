return {
  "mistricky/codesnap.nvim",
  tag = "v2.0.0",
  init = function()
    local wk = require "which-key"
    wk.add {
      { "<leader>sc", ":CodeSnap<CR>", desc = "Snapshot Code", mode = "v" },
    }
  end,
  config = function(_, opts)
    require("codesnap").setup(opts)
    -- merge_config skips empty-array defaults so themes_folders never gets set
    require("codesnap.static").config.snapshot_config.themes_folders = opts.snapshot_config.themes_folders
  end,
  -- opts = {
  --   theme = "candy",
  --   watermark = "@itsmenewbie03",
  --   has_line_number = true,
  --   has_breadcrumbs = true,
  -- },
  opts = {
    snapshot_config = {
      themes_folders = {
        vim.fn.expand "~" .. "/.config/codesnap/themes",
      },
      theme = "catppuccin-mocha",
      window = {
        mac_window_bar = true,
        shadow = {
          radius = 20,
          color = "#00000040",
        },
        margin = {
          x = 82,
          y = 82,
        },
        border = {
          width = 1,
          color = "#ffffff30",
        },
        title_config = {
          color = "#ffffff",
          font_family = "Pacifico",
          content = "urmmom",
        },
      },
      code_config = {
        font_family = "CaskaydiaCove Nerd Font",
        breadcrumbs = {
          enable = false,
          separator = "/",
          color = "#80848b",
          font_family = "CaskaydiaCove Nerd Font",
        },
      },
      watermark = {
        content = "@itsmenewbie03",
        font_family = "Pacifico",
        color = "#ffffff",
      },
      -- background = {
      --   start = {
      --     x = 0,
      --     y = 0,
      --   },
      --   ["end"] = {
      --     x = "max",
      --     y = "max",
      --   },
      --   stops = {
      --     {
      --       position = 0,
      --       color = "#EBECB2",
      --     },
      --     {
      --       position = 0.28,
      --       color = "#F3B0F7",
      --     },
      --     {
      --       position = 0.73,
      --       color = "#92B5F0",
      --     },
      --     {
      --       position = 0.94,
      --       color = "#AEF0F8",
      --     },
      --   },
      -- },
      background = {
        start = {
          x = 0,
          y = 0,
        },
        ["end"] = {
          x = "max",
          y = "max",
        },
        stops = {
          {
            position = 0,
            color = "#f5e0dc", -- base
          },
          {
            position = 0.3,
            color = "#f5c2e7", -- blue
          },
          {
            position = 0.6,
            color = "#f2cdcd", -- mauve
          },
          {
            position = 1,
            color = "#f38ba8", -- pink
          },
        },
      },
      line_number_color = "#6c7086",
    },
  },
}
