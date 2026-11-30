vim.pack.add({ gh("neovim/nvim-lspconfig") })

local lsp = vim.lsp
local capabilities = require("blink.cmp").get_lsp_capabilities()

-- @astrojs/language-server: npm
lsp.config("astro", { capabilities = capabilities })
lsp.enable("astro")

-- @biomejs/biome
lsp.config("biome", { capabilities = capabilities })
lsp.enable("biome")

-- clangd: xcode
lsp.config("clangd", { capabilities = capabilities })
lsp.enable("clangd")

-- github.com/docker/docker-language-server: mise
lsp.config("docker_language_server", { capabilities = capabilities })
lsp.enable("docker_language_server")

-- gopls: mise
lsp.config("gopls", { capabilities = capabilities })
lsp.enable("gopls")

-- lua-language-server: brew
lsp.config("lua_ls", { capabilities = capabilities })
lsp.enable("lua_ls")

-- @prisma/language-server: npm
lsp.config("prismals", { capabilities = capabilities })
lsp.enable("prismals")

-- svelte-language-server: npm
lsp.config("svelte", { capabilities = capabilities })
lsp.enable("svelte")

-- @tailwindcss/language-server: npm
lsp.config("tailwindcss", { capabilities = capabilities })
lsp.enable("tailwindcss")

-- typescript@7: mise
lsp.config("tsgo", { capabilities = capabilities, cmd = { "tsc", "--lsp", "--stdio" } })
lsp.enable("tsgo")

-- yaml-language-server: npm
lsp.config("yamlls", { capabilities = capabilities })
lsp.enable("yamlls")

local map = vim.keymap.set

local diagnostic = vim.diagnostic

diagnostic.config({
	float = { source = true },
})

map("n", "<leader>d", diagnostic.open_float)

map("n", "[d", function() diagnostic.jump({ count = -1, float = true }) end)
map("n", "]d", function() diagnostic.jump({ count = 1, float = true }) end)

local api = vim.api

api.nvim_create_autocmd("LspAttach", {
	group = api.nvim_create_augroup("UserLspConfig", {}),
	callback = function(ev)
		local opts = { buffer = ev.buf }
		local buf = vim.lsp.buf

		map("n", "gD", buf.declaration, opts)
		map("n", "gd", "<cmd>FzfLua lsp_definitions<CR>", opts)
		map("n", "K", buf.hover, opts)
		map("n", "gi", buf.implementation, opts)
		map("n", "gI", "<cmd>FzfLua lsp_implementations<CR>", opts)
		map("n", "<C-k>", buf.signature_help, opts)
		map("n", "gt", buf.type_definition, opts)
		map("n", "gT", "<cmd>FzfLua lsp_typedefs<CR>", opts)
		map("n", "<leader>rn", buf.rename, opts)
		map({ "n", "v" }, "<leader>ca", buf.code_action, opts)
		-- map("n", "gr", buf.references, opts)
		map("n", "gr", "<cmd>FzfLua lsp_references<CR>", opts)
	end,
})
