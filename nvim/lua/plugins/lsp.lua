return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = { enabled = false },
      servers = {
        -- Harper grammar checker from brew, not mason. Prose only, same filetypes as .vimrc.
        harper_ls = {
          mason = false,
          cmd = { "/opt/homebrew/bin/harper-ls", "--stdio" },
          filetypes = { "markdown", "text", "rst", "gitcommit", "mail" },
        },
        -- Bump tsserver heap: the wistia monorepo OOMs at vtsls's default
        -- 3072 MB, and V8's heap-limit abort() shows up as repeated SIGABRT
        -- crashes ("JS/TS language service crashed 5 times").
        vtsls = {
          settings = {
            typescript = {
              tsserver = {
                maxTsServerMemory = 8192,
              },
            },
          },
        },
        gopls = {
          on_init = function(client)
            vim.lsp.semantic_tokens.enable(false, { client_id = client.id })
          end,
          root_dir = function(bufnr, on_dir)
            local name = vim.api.nvim_buf_get_name(bufnr)
            if name:match("^%w[%w+.-]*://") then
              return
            end

            local root = vim.fs.root(bufnr, "go.work")
              or vim.fs.root(bufnr, "go.mod")
              or vim.fs.root(bufnr, ".git")
            if root then
              on_dir(root)
            end
          end,
          settings = {
            gopls = {
              semanticTokens = false,
            },
          },
        },
      },
    },
  },
}
