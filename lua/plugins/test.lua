return {
  {
    "nvim-neotest/neotest",
    dependencies = {
      "nvim-neotest/nvim-nio",
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
      -- Python test adapter
      "nvim-neotest/neotest-python",
    },
    keys = {
      { "<leader>tt", function() require("neotest").run.run() end, desc = "Run nearest test" },
      { "<leader>tf", function() require("neotest").run.run(vim.fn.expand("%")) end, desc = "Run file tests" },
      { "<leader>ta", function() require("neotest").run.run(vim.fn.getcwd()) end, desc = "Run all tests" },
      { "<leader>ts", function() require("neotest").summary.toggle() end, desc = "Toggle test summary" },
      { "<leader>to", function() require("neotest").output.open({ enter = true, auto_close = true }) end, desc = "Show test output" },
      { "<leader>tO", function() require("neotest").output_panel.toggle() end, desc = "Toggle output panel" },
      { "<leader>tS", function() require("neotest").run.stop() end, desc = "Stop test" },
      { "<leader>tw", function() require("neotest").watch.toggle(vim.fn.expand("%")) end, desc = "Watch file tests" },
      -- Debug tests
      { "<leader>td", function() require("neotest").run.run({strategy = "dap"}) end, desc = "Debug nearest test" },
      -- Jump between tests
      { "[t", function() require("neotest").jump.prev({ status = "failed" }) end, desc = "Previous failed test" },
      { "]t", function() require("neotest").jump.next({ status = "failed" }) end, desc = "Next failed test" },
    },
    config = function()
      require("neotest").setup({
        adapters = {
          require("neotest-python")({
            dap = { justMyCode = false },
            runner = "pytest",
            python = ".venv/bin/python",  -- Will use virtualenv python
            args = { "--verbose", "-vv" },
            -- Automatically detect pytest.ini or pyproject.toml settings
            pytest_discover_instances = true,
          }),
        },
        -- UI settings
        icons = {
          expanded = "",
          child_prefix = "├",
          child_indent = "│",
          final_child_prefix = "└",
          non_collapsible = "─",
          passed = "✓",
          running = "⟳",
          failed = "✗",
          unknown = "?",
          skipped = "↓",
        },
        floating = {
          border = "rounded",
          max_height = 0.8,
          max_width = 0.8,
        },
        summary = {
          mappings = {
            expand = { "<CR>", "<2-LeftMouse>" },
            expand_all = "e",
            jumpto = "i",
            output = "o",
            run = "r",
            short = "O",
            stop = "u",
          },
        },
      })
      
      -- Add signs in the gutter
      vim.fn.sign_define("neotest_passed", { text = "✓", texthl = "NeotestPassed" })
      vim.fn.sign_define("neotest_running", { text = "⟳", texthl = "NeotestRunning" })
      vim.fn.sign_define("neotest_failed", { text = "✗", texthl = "NeotestFailed" })
      vim.fn.sign_define("neotest_skipped", { text = "↓", texthl = "NeotestSkipped" })
    end,
  },
}
