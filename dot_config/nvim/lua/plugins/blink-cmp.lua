vim.pack.add({ gh("saghen/blink.lib"), gh("saghen/blink.cmp") })

local cmp = require("blink.cmp")

cmp.build():pwait()

cmp.setup({
	keymap = { preset = "enter" },
})
