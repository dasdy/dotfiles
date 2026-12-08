return {
  -- add any tools you want to have installed below
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "ruff",
        -- "codelldb",
        -- "debugpy",
        -- "delve",
        "docker-compose-language-service",
        "dockerfile-language-server",
        "html-lsp",
        -- "htmx-lsp",
        "json-lsp",
        "ols", -- odin LSP, also provides odinfmt
        "oxlint",
        "pyrefly",
        "shellcheck",
        "shfmt",
        "stylua",
        "tailwindcss-language-server",
        "yaml-language-server",
      },
    },
  },
}
