return {
	-- Make sure nvim-dap is installed
	{ "mfussenegger/nvim-dap" },

	-- Install plugin nvim-dap-docker
	{
		"docker/nvim-dap-docker",
		enabled = false,
		dependencies = { "mfussenegger/nvim-dap" },
		config = function()
			-- Panggil fungsi setup untuk meregistrasi perintah debug Docker
			require("dap-docker").setup({
				dap_configurations = {
					{
						-- Must be "dockerfile" or it will be ignored by the plugins
						type = "dockerfile",
						name = "Build (Cache-Only)",
						request = "request",
						args = { "-o", "type=cacheonly" },
					},
				},
				-- docker configurations
				docker = {
					-- the path to the executable docker which will be uses for debugging
					-- by default, this is the "docker" executable on your path
					path = "docker",
					builder = nil,
					standalone = false,
				},
			})
		end,
	},
}
