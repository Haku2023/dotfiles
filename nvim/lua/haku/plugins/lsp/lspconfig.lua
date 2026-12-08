return {
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    "hrsh7th/cmp-nvim-lsp",
    { "antosha417/nvim-lsp-file-operations", config = true },
    -- 2) Use the PR branch from the fork, but keep the same name so configs keep working
    -- {
    --   "DrKJeff16/nvim-lsp-file-operations",
    --   name = "nvim-lsp-file-operations",
    --   branch = "fix/deprecations",
    --   -- keep your existing opts/config here if you had any
    -- },
    -- { "folke/neodev.nvim", opts = {} },
  },
  config = function()
    -- import cmp-nvim-lsp plugin
    local cmp_nvim_lsp = require("cmp_nvim_lsp")

    local keymap = vim.keymap -- for conciseness
    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("UserLspConfig", {}),
      callback = function(ev)
        -- Buffer local mappings.
        -- See `:help vim.lsp.*` for documentation on any of the below functions
        local opts = { buffer = ev.buf, silent = true }

        -- set keybinds
        opts.desc = "Show LSP references"
        keymap.set("n", "gR", "<cmd>Telescope lsp_references<CR>", opts) -- show definition, references

        opts.desc = "Go to declaration"
        keymap.set("n", "gD", vim.lsp.buf.declaration, opts) -- go to declaration

        opts.desc = "Show LSP definitions"
        keymap.set("n", "gd", "<cmd>Telescope lsp_definitions<CR>", opts) -- show lsp definitions

        opts.desc = "Show LSP implementations"
        keymap.set("n", "gi", "<cmd>Telescope lsp_implementations<CR>", opts) -- show lsp implementations

        opts.desc = "Show LSP type definitions"
        keymap.set("n", "gt", "<cmd>Telescope lsp_type_definitions<CR>", opts) -- show lsp type definitions

        opts.desc = "See available code actions"
        keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts) -- see available code actions, in visual mode will apply to selection

        opts.desc = "Smart rename"
        keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts) -- smart rename

        opts.desc = "Show buffer diagnostics"
        keymap.set("n", "<leader>D", "<cmd>Telescope diagnostics bufnr=0<CR>", opts) -- show  diagnostics for file

        opts.desc = "Show line diagnostics"
        keymap.set("n", "<leader>dd", vim.diagnostic.open_float, opts) -- show diagnostics for line

        keymap.set("n", "[d", function()
          vim.diagnostic.jump({ count = -1 })
        end, opts)

        keymap.set("n", "]d", function()
          vim.diagnostic.jump({ count = 1 })
        end, opts)

        opts.desc = "Show documentation for what is under cursor"
        keymap.set("n", "K", vim.lsp.buf.hover, opts) -- show documentation for what is under cursor

        opts.desc = "Restart LSP"
        keymap.set("n", "<leader>rs", ":LspRestart<CR>", opts) -- mapping to restart lsp if necessary
      end,
    })

    -- used to enable autocompletion (assign to every lsp server config)
    local capabilities = cmp_nvim_lsp.default_capabilities()

    vim.diagnostic.config({
      virtual_text = {
        prefix = "■", -- could be "●", "▎", or any symbol
        spacing = 2,
      },
      signs = {
        text = {
          [vim.diagnostic.severity.ERROR] = " ",
          [vim.diagnostic.severity.WARN] = " ",
          [vim.diagnostic.severity.HINT] = "󰠠 ",
          [vim.diagnostic.severity.INFO] = " ",
        },
      },
    })

    vim.lsp.config("*", {
      capabilities = capabilities,
    })

    vim.lsp.config("svelte", {
      on_attach = function(client, bufnr)
        vim.api.nvim_create_autocmd("BufWritePost", {
          pattern = { "*.js", "*.ts" },
          callback = function(ctx)
            -- Here use ctx.match instead of ctx.file
            client.notify("$/onDidChangeTsOrJsFile", { uri = ctx.match })
          end,
        })
      end,
    })

    vim.lsp.config("fortls", {
      cmd = { "fortls" },
      filetypes = { "fortran" },
      root_markers = { ".fortls", ".git" },
    })
    vim.lsp.enable("fortls")

    vim.lsp.config("graphql", {
      filetypes = { "graphql", "gql", "svelte", "typescriptreact", "javascriptreact" },
    })

    vim.lsp.config("emmet_ls", {
      filetypes = { "html", "typescriptreact", "javascriptreact", "css", "sass", "scss", "less", "svelte" },
    })

    vim.lsp.config("eslint", {
      filetypes = { "html", "typescriptreact", "javascriptreact", "css", "sass", "scss", "less", "svelte" },
    })

    vim.lsp.config("lua_ls", {
      settings = {
        Lua = {

          workspace = {
            library = { vim.env.VIMRUNTIME .. "/lua" },
          },
          -- make the language server recognize "vim" global
          -- diagnostics = {
          --   globals = { "vim" },
          -- },
          completion = {
            callSnippet = "Replace",
          },
        },
      },
    })

    vim.lsp.config("jsonls", {
      settings = {
        json = {
          schemas = require("schemastore").json.schemas(), -- use schemastore for auto schemas
          validate = { enable = true },
        },
      },
    })

    -- hide progress messages from lsp servers "✓pyright"
    vim.lsp.handlers["$/progress"] = function() end

    -- vim.lsp.config("clangd", {
    --   on_attach = function(client, bufnr)
    --     client.server_capabilities.signatureHelpProvider = false
    --     on_attach(client, bufnr)
    --       end,
    --     })
    --   end,
    -- })
    -- require("lspconfig").clangd.setup({
    --   on_attach = function(client, bufnr)
    --     on_attach(client, bufnr)
    --   end,
    --   capabilities = capabilities,
    -- })
    -- require("lspconfig").fortls.setup({
    --   cmd = { "fortls", "--debug_log" },
    --   root_dir = require("lspconfig.util").root_pattern(".fortls", ".fortlsrc", ".fortls.json", ".git"),
    --   -- If you keep the config file elsewhere, point fortls to it:
    --   -- cmd = { "fortls", "--config", "/path/to/my/.fortlsrc" },
    -- })
    --
    --
    --
    vim.lsp.config("texlab", {
      settings = {
        texlab = {
          build = {
            onSave = false,
            forwardSearchAfter = false,
            useFileList = true,
          },
          diagnostics = {
            ignoredPatterns = { "^Underfull", "^Overfull" },
          },
          chktex = {
            onEdit = false,
            onOpenAndSave = false,
          },
        },
      },
    })
    vim.lsp.config("vtsls", {

      settings = {
        vtsls = {
          -- automatically use the **TypeScript installed in the project** when it starts.
          -- `Tsdk` means TypeScript SDK. In your project, that’s `node_modules/typescript`.
          autoUseWorkspaceTsdk = true,
        },
        typescript = {
          tsserver = {
            experimental = {
              enableProjectDiagnostics = true,
            },
          },
        },
      },
      -- settings = {
      --   typescript = {
      --     tsserver = {
      --       experimental = {
      --         enableProjectDiagnostics = true,
      --       },
      --     },
      --   },
      -- },
    })

    --- https://github.com/microsoft/pyright
    ---
    --- `pyright`, a static type checker and language server for python

    local function set_python_path(command)
      local path = command.args
      local clients = vim.lsp.get_clients({
        bufnr = vim.api.nvim_get_current_buf(),
        name = "pyright",
      })
      for _, client in ipairs(clients) do
        if client.settings then
          client.settings.python =
            vim.tbl_deep_extend("force", client.settings.python --[[@as table]], { pythonPath = path })
        else
          client.config.settings =
            vim.tbl_deep_extend("force", client.config.settings, { python = { pythonPath = path } })
        end
        client:notify("workspace/didChangeConfiguration", { settings = nil })
      end
    end

    local function get_python_path()
      local conda_root = vim.env.HOME .. "/Tools/miniconda3"
      local conda = os.getenv("CONDA_PREFIX")
      if conda and vim.fn.executable(conda .. "/bin/python") == 1 then
        return conda .. "/bin/python"
      end
      local conda_env = os.getenv("CONDA_DEFAULT_ENV")
      if conda_env and conda_env ~= "base" then
        local env_python = conda_root .. "/envs/" .. conda_env .. "/bin/python"
        if vim.fn.executable(env_python) == 1 then
          return env_python
        end
      end
      local venv = os.getenv("VIRTUAL_ENV")
      if venv and vim.fn.executable(venv .. "/bin/python") == 1 then
        return venv .. "/bin/python"
      end
      return vim.fn.exepath("python3") or vim.fn.exepath("python") or "python"
    end

    ---@type vim.lsp.Config
    vim.lsp.config("pyright", {
      cmd = { "pyright-langserver", "--stdio" },
      filetypes = { "python" },
      before_init = function(_, config)
        config.settings.python.pythonPath = get_python_path()
      end,
      root_markers = {
        "pyrightconfig.json",
        "pyproject.toml",
        "setup.py",
        "setup.cfg",
        "requirements.txt",
        "Pipfile",
        ".git",
      },
      settings = {
        python = {
          analysis = {
            autoSearchPaths = true,
            useLibraryCodeForTypes = true,
            -- diagnosticMode = "openFilesOnly",
            diagnosticMode = "workspace",
          },
        },
      },
      on_attach = function(client, bufnr)
        vim.api.nvim_buf_create_user_command(bufnr, "LspPyrightOrganizeImports", function()
          local params = {
            command = "pyright.organizeimports",
            arguments = { vim.uri_from_bufnr(bufnr) },
          }

          -- Using client.request() directly because "pyright.organizeimports" is private
          -- (not advertised via capabilities), which client:exec_cmd() refuses to call.
          -- https://github.com/neovim/neovim/blob/c333d64663d3b6e0dd9aa440e433d346af4a3d81/runtime/lua/vim/lsp/client.lua#L1024-L1030
          ---@diagnostic disable-next-line: param-type-mismatch
          client.request("workspace/executeCommand", params, nil, bufnr)
        end, {
          desc = "Organize Imports",
        })
        vim.api.nvim_buf_create_user_command(bufnr, "LspPyrightSetPythonPath", set_python_path, {
          desc = "Reconfigure pyright with the provided python path",
          nargs = 1,
          complete = "file",
        })
      end,
    })

    vim.lsp.config("fortitude", {
      cmd = { "fortitude", "server" },
      filetypes = { "fortran" },
      root_markers = { "fpm.toml", "fortitude.toml", ".fortitude.toml", ".git" },
      single_file_support = true,
      init_options = {
        settings = {
          -- Fortitude language server settings go here
          check = {
            ignore = { "E001", "S241" },
          },
        },
      },
    })

    vim.lsp.enable("fortitude")
  end,
}
