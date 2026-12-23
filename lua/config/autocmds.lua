-- Automatically populate new HTML files
vim.api.nvim_create_autocmd("BufNewFile", {
	pattern = "*.html",
	command = "0r " .. vim.fn.stdpath("config") .. "/templates/skeleton.html",
})
