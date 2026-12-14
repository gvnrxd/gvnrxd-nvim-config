local lint = require("lint")

local function available(name)
    return vim.fn.executable(name) == 1 and { name } or {}
end

lint.linters_by_ft = {
    lua = available("selene"),
    javascript = available("eslint_d"),
    javascriptreact = available("eslint_d"),
    typescript = available("eslint_d"),
    typescriptreact = available("eslint_d"),
    python = available("ruff"),
    html = available("htmlhint"),
    css = available("stylelint"),
    sh = available("shellcheck"),
    json = available("jsonlint"),
    markdown = available("markdownlint"),
}

vim.api.nvim_create_autocmd({
    "BufEnter",
    "BufWritePost",
    "InsertLeave",
}, {
    group = vim.api.nvim_create_augroup("lint", {
        clear = true,
    }),
    callback = function()
        lint.try_lint()
    end,
})
