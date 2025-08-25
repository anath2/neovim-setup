return {
  "nvim-treesitter/nvim-treesitter",
  cmd = { "TSInstall", "TSUpdate", "TSUpdateSync" },
  event = "VeryLazy",
  build = ":TSUpdate",
  init = function()
    -- This runs before the plugin loads
  end,
  opts = {
    ensure_installed = { "lua", "python", "vim", "vimdoc" },
    auto_install = true,
    highlight = {
      enable = true,
    },
  },
  config = function(_, opts)
    require("nvim-treesitter.configs").setup(opts)
  end,
}
