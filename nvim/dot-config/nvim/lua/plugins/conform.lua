return {
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      local ft = opts.formatters_by_ft

      ft.templ = { "templ" } -- html formatter conflicts with templ
      ft.python = { "ruff_format" }
      ft.odin = { "odinfmt" }
      ft.css = { "oxfmt" }
      ft.yaml = { "oxfmt" }

      -- lazy.nvim appends list values when merging, so the markdown extra's
      -- { "prettier", ... } must be overwritten here, not merged.
      ft.markdown = { "oxfmt", "markdownlint-cli2", "markdown-toc" }
      ft["markdown.mdx"] = { "oxfmt", "markdownlint-cli2", "markdown-toc" }

      opts.default_format_opts = vim.tbl_extend("force", opts.default_format_opts or {}, {
        timeout_ms = 10000,
        lsp_fallback = true,
      })
    end,
  },
}
