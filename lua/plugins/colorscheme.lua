return {
  -- Dracula
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
        require("catppuccin").setup({
            flavour = "mocha"
        }) 
        vim.cmd([[colorscheme dracula]])
    end,
  },
  
  -- Uncomment these to install (but only one config = function() should set the colorscheme)
  { "Mofiqul/dracula.nvim" },
  -- { "folke/tokyonight.nvim" },
  -- { "rebelot/kanagawa.nvim" },
}
