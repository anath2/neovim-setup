return {
  {
    "nvim-telescope/telescope.nvim",
    branch = "0.1.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      -- Fuzzy finder algorithm (requires local compilation)
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    config = function()
      local telescope = require("telescope")
      local actions = require("telescope.actions")
      
      telescope.setup({
        defaults = {
          mappings = {
            i = {
              ["<C-j>"] = actions.move_selection_next,
              ["<C-k>"] = actions.move_selection_previous,
              ["<C-q>"] = actions.send_selected_to_qflist + actions.open_qflist,
              ["<esc>"] = actions.close,
            },
          },
        },
      })
      
      -- Load fzf extension for better performance
      telescope.load_extension("fzf")
      
      -- Keymaps
      local keymap = vim.keymap
      local builtin = require("telescope.builtin")
      
      -- File pickers
      keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Find files" })
      keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Live grep" })
      keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Find buffers" })
      keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Help tags" })
      keymap.set("n", "<leader>fr", builtin.oldfiles, { desc = "Recent files" })
      
      -- Git pickers
      keymap.set("n", "<leader>gc", builtin.git_commits, { desc = "Git commits" })
      keymap.set("n", "<leader>gb", builtin.git_branches, { desc = "Git branches" })
      keymap.set("n", "<leader>gs", builtin.git_status, { desc = "Git status" })
      
      -- LSP pickers (will work once LSP is set up)
      keymap.set("n", "<leader>lr", builtin.lsp_references, { desc = "LSP references" })
      keymap.set("n", "<leader>ls", builtin.lsp_document_symbols, { desc = "Document symbols" })
      keymap.set("n", "<leader>lS", builtin.lsp_workspace_symbols, { desc = "Workspace symbols" })
    end,
  },
}
