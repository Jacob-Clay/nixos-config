local flake = '(builtins.getFlake "' .. (vim.env.NH_FLAKE or vim.fn.expand("~/nixos-config")) .. '")'
local host = flake .. ".nixosConfigurations." .. vim.fn.hostname()

return {
	"neovim/nvim-lspconfig",
	opts = {
		servers = {
			nil_ls = { enabled = false },
			nixd = {
				settings = {
					nixd = {
						nixpkgs = { expr = "import " .. flake .. ".inputs.nixpkgs { }" },
						options = {
							nixos = { expr = host .. ".options" },
							home_manager = { expr = host .. ".options.home-manager.users.type.getSubOptions []" },
							flake_parts = { expr = flake .. ".debug.options" },
						},
						diagnostic = {
							suppress = { "sema-unused-def-lambda-noarg-formal" },
						},
					},
				},
			},
		},
	},
}
