local conform = require("conform")

conform.setup({
    formatters = {
        prettier = {
            prepend_args = {
                "--ignore-path",
                vim.fn.has("win32") == 1 and "NUL" or "/dev/null",
            },
        },
    },
    formatters_by_ft = {
        -- Lua / Roblox Luau
        lua = { "stylua" },
        luau = { "stylua" },

        -- JavaScript / TypeScript
        javascript = { "prettier" },
        javascriptreact = { "prettier" },
        typescript = { "prettier" },
        typescriptreact = { "prettier" },

        -- Web development
        html = { "prettier" },
        css = { "prettier" },
        scss = { "prettier" },
        json = { "prettier" },

        -- Python
        python = { "ruff_format" },

        -- C / C++
        c = { "clang_format" },
        cpp = { "clang_format" },
    },

    format_on_save = {
        timeout_ms = 5000,
        lsp_format = "fallback",
    },
})
