return {
	{
		"mrcjkb/rustaceanvim",
		version = "^9",
		lazy = false, -- Plugin ini sudah melakukan lazy-loading secara internal
		ft = { "rust" },
		config = function()
			vim.g.rustaceanvim = {
				server = {
					on_attach = function(_, bufnr)
						-- Contoh keymap khusus Rust saat membukan file .rs
						vim.keymap.set("n", "<leader>ca", function()
							vim.cmd.RustLsp("codeAction")
						end, { silent = true, buffer = bufnr, desc = "Rust Code Action" })

						vim.keymap.set("n", "<leader>dr", function()
							vim.cmd.RustLsp("debuggables")
						end, { silent = true, buffer = bufnr, desc = "Rust Debuggables" })
					end,
					default_settings = {
						["rust-analyzer"] = {
							cargo = {
								allFeatures = true,
							},
							checkOnSave = true,
							check = {
								command = "clippy",
							},
						},
					},
				},
			}
		end,
	},
}
