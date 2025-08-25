return {
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      -- Better LSP UI
      { "j-hui/fidget.nvim", opts = {} },
    },
    config = function()
      local lspconfig = require("lspconfig")
      local util = require("lspconfig.util")
    
      local capabilities = vim.lsp.protocol.make_client_capabilities()
      local has_cmp, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
      
      if has_cmp then
        capabilities = cmp_nvim_lsp.default_capabilities(capabilities)
      end
      
      -- Shared on_attach function
      local on_attach = function(client, bufnr)
        local opts = { buffer = bufnr, remap = false }
        
        -- Keymaps
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
        vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
        vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
        vim.keymap.set("n", "<leader>f", vim.lsp.buf.format, opts)
        vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)
        vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)
        vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, opts)
      end
      
      -- Python: Pyright with auto venv detection
      lspconfig.pyright.setup({
        capabilities = capabilities,
        on_attach = on_attach,
        root_dir = function(fname)
          return util.root_pattern('pyproject.toml', 'setup.py', '.git')(fname) or
                 util.path.dirname(fname)
        end,
        on_init = function(client)
          -- Detect virtualenv
          local path = client.workspace_folders[1].name
          
          -- Check common venv locations (uv uses .venv by default)
          local venv_paths = {
            path .. '/.venv',
            path .. '/venv',
            path .. '/env',
          }
          
          for _, venv in ipairs(venv_paths) do
            if vim.fn.isdirectory(venv) == 1 then
              client.config.settings = vim.tbl_deep_extend('force', client.config.settings or {}, {
                python = {
                  venvPath = path,
                  venv = vim.fn.fnamemodify(venv, ':t'),
                  pythonPath = venv .. '/bin/python'
                }
              })
              -- Notify which venv was found
              vim.notify("Using venv: " .. venv, vim.log.levels.INFO)
              break
            end
          end
        end,
        settings = {
          python = {
            analysis = {
              autoSearchPaths = true,
              useLibraryCodeForTypes = true,
              diagnosticMode = "workspace",
            }
          }
        }
      })
      
      -- Python: Ruff LSP for linting/formatting
      lspconfig.ruff.setup({
        capabilities = capabilities,
        on_attach = function(client, bufnr)
          -- Disable hover in favor of Pyright
          client.server_capabilities.hoverProvider = false
          on_attach(client, bufnr)
        end,
        init_options = {
          settings = {
            args = {},
          }
        }
      })
      
      -- Diagnostic settings
      vim.diagnostic.config({
        virtual_text = true,
        signs = true,
        update_in_insert = false,
        underline = true,
        severity_sort = true,
        float = {
          border = "rounded",
          source = "always",
        },
      })
      
      -- Show line diagnostics automatically in hover window
      vim.api.nvim_create_autocmd("CursorHold", {
        callback = function()
          vim.diagnostic.open_float(nil, { focus = false, scope = "cursor" })
        end
      })
    end,
  },
}
