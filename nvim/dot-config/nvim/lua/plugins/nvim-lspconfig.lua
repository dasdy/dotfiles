return {
  -- add pyright to lspconfig
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- pyright will be automatically installed with mason and loaded with lspconfig
        pyright = {},
        templ = {},
        ruff_lsp = {},

        -- htmx-lsp attaches to ~40 filetypes by default (markdown, mdx, php,
        -- every JS flavour). It also fails to handle the LSP `shutdown` request
        -- and then panics inside its own panic hook when stderr closes, so each
        -- nvim exit with a matching buffer open ends in a SIGABRT core dump.
        -- Narrow it to the filetypes where htmx attributes actually appear.
        htmx = {
          filetypes = { "html", "htmldjango", "templ" },
        },

        -- ols reads its config from init_options; a project ols.json overrides it.
        -- Compiler errors come from `odin check` on save (live checking needs
        -- `-overlay`, which the installed odin lacks); parser errors are live.
        ols = {
          init_options = {
            checker_args = "-vet -strict-style",
            enable_semantic_tokens = true,
            enable_inlay_hints_params = true,
            enable_inlay_hints_implicit_return = true,
            enable_inlay_hints_optional_result = true,
          },
        },
      },

      jsonls = {
        -- lazy-load schemastore when needed
        on_new_config = function(new_config)
          new_config.settings.json.schemas = new_config.settings.json.schemas or {}
          vim.list_extend(new_config.settings.json.schemas, require("schemastore").json.schemas())
        end,
        settings = {
          json = {
            format = {
              enable = true,
            },
            validate = { enable = true },
            allowTrailingCommas = true,
            schema = { allowTrailingCommas = true },
          },
        },
      },
    },
  },
}
