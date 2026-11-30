vim.api.nvim_create_autocmd("FileType", {
	pattern = {
		"astro",
		"css",
		"html",
		"graphql",
		"javascript",
		"javascriptreact",
		"json",
		"jsonc",
		"lua",
		"prisma",
		"markdown",
		"svelte",
		"toml",
		"typescript",
		"typescriptreact",
		"yaml",
	},

	callback = function()
		vim.bo.tabstop = 2
		vim.bo.shiftwidth = 2
	end,
})
