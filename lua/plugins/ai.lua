return {
  -- Option 1: Supermaven (Fast, accurate completions)
  {
    "supermaven-inc/supermaven-nvim",
    event = "InsertEnter",
    config = function()
      require("supermaven-nvim").setup({
        keymaps = {
          accept_suggestion = "<C-g>",
          clear_suggestion = "<C-]>",
          accept_word = "<C-j>",
        },
        log_level = "off", -- Less noisy
        disable_inline_completion = false,
      })
    end,
  },
}

