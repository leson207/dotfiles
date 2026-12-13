return {
	"neovim/nvim-lspconfig",
	opts = {
		servers = {
			clangd = {
				cmd = {
					"clangd",
					-- "-j=8",
                    "--query-driver=/usr/bin/gcc,/usr/bin/g++,/usr/bin/*-linux-gnu-gcc,/usr/bin/*-linux-gnu-g++",

					-- "--pch-storage=memory",
					"--background-index-priority=background",

					"--clang-tidy",
					"--completion-style=bundled",
					"--function-arg-placeholders=0",

					"--fallback-style=gnu",
				},
				init_options = {
					clangdFileStatus = true,
				},
			},
		},
	},
}
