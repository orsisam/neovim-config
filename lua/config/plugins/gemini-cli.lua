return {
	"marcinjahn/gemini-cli.nvim",
	cmd = "Gemini",
	dependencies = {
		"folke/snacks.nvim",
	},
	keys = {
		{ "<leader>gc", "<cmd>Gemini toggle<cr>", desc = "Toggle Gemini CLI", mode = { "n", "t" } },
		{ "<leader>ga", "<cmd>Gemini ask<cr>", desc = "Ask Gemini", mode = { "n", "v" } },
		{ "<leader>gf", "<cmd>Gemini add_file<cr>", desc = "Add current file to Gemini" },
	},
	opts = {
		gemini_cmd = "gemini",
		args = {},
		auto_reload = true, -- Otomatis memuat ulang buffer saat file berubah
		win = {
			position = "right",
			width = 0.4,
		},
	},
}
