return {
	formatters_by_ft = {
		lua = { "stylua" },
		-- go = { "goimports", "gofmt" },
		java = { "google-java-format" },
		-- scala = { "scalafmt" },
		cpp = { "clang_format" },
		c = { "clang_format" },
		haskell = { "fourmolu" },
		-- kotlin = { "ktlint" },
		nix = { "nixpkgs_fmt" },
    ocaml = {"ocamlformat"},
		rust = { "rustfmt" },
	},

	formatters = {
		-- ["google-java-format"] = {
		-- 	args = { "--aosp", "-" },
		-- },

		clang_format = {
			prepend_args = {
				"--style=file",
				"--fallback-style=Google",
			},
		},
	},

	-- format_on_save = {
	-- 	timeout_ms = 250,
	-- 	lsp_fallback = false,
	-- 	quiet = true,
	-- },

	format_on_save = false,
}
