return {
  {
    "AstroNvim/astrocore",
    opts = {
      mappings = {
        n = {
          ["<leader>uL"] = {
            function() vim.opt.list = not vim.opt.list:get() end,
            desc = "Toggle list chars",
          },
        },
      },
    },
  },
}
