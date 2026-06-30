return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    -- Configuration of treesitter features in Neovim
    treesitter = {
      ensure_installed = { "lua", "vim", "vimdoc" },
      auto_install = false,
    },
  },
}
