-- ============ Bootstrap lazy.nvim ============
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

-- ============ Keybinds & Options ============
vim.g.mapleader = " "
vim.keymap.set("n", "Q", "Q*q=", { desc = "Normal Mode" })
vim.keymap.set("i", "jk", "<Esc>", { desc = "Normal Mode" })
vim.keymap.set("n", "<leader>w", ":w<cr>", { desc = "Save file" })
vim.keymap.set("n", "<leader>q", ":q<cr>", { desc = "Quit" })
vim.keymap.set("n", "<leader>nh", ":nohl<cr>", { desc = "No highlight" })
vim.keymap.set("n", "<leader>b", ":bd<cr>", { desc = "Close Buffer" })

local opt = vim.opt
opt.number = true
opt.relativenumber = true
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.autoindent = true
opt.smartindent = true
opt.wrap = false
opt.cursorline = true
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = false
opt.incsearch = true
opt.termguicolors = true
opt.signcolumn = "yes"
opt.showmode = false
opt.splitright = true
opt.splitbelow = true
opt.clipboard = "unnamedplus"
opt.iskeyword:append("-")
opt.swapfile = false
opt.backup = false
opt.undofile = true
opt.updatetime = 250
opt.timeoutlen = 300

-- ============ Oil Dired Header Helper ============
local uv = vim.uv or vim.loop
local is_win = vim.fn.has("win32") == 1
local units = { "B", "K", "M", "G", "T", "P" }

local function format_bytes(bytes)
	local i = 1
	while bytes >= 1024 and i < #units do
		bytes = bytes / 1024
		i = i + 1
	end
	return i == 1 and string.format("%d%s", bytes, units[i]) or string.format("%.1f%s", bytes, units[i])
end

local header_cache = { dir = nil, text = "" }

_G.oil_dired_header = function()
	local dir = require("oil").get_current_dir()
	if not dir then
		return ""
	end

	-- Return cached string immediately if still in the same directory
	if header_cache.dir == dir then
		return header_cache.text
	end

	local clean_dir = is_win and dir:gsub("^oil:///(%a)/", "%1:/"):gsub("^oil://", "") or dir:gsub("^oil://", "")
	local disk_info = ""

	-- Skip disk check on remote SSH paths
	if not dir:match("^oil%-ssh://") then
		local stat = uv.fs_statfs(clean_dir)
		if stat then
			local total = stat.blocks * stat.bsize
			local avail = stat.bavail * stat.bsize
			local used = total - avail
			disk_info = string.format("  used %s available %s", format_bytes(used), format_bytes(avail))
		end
	end

	local result = "  " .. vim.fn.fnamemodify(clean_dir, ":~") .. ":" .. disk_info
	header_cache.dir = dir
	header_cache.text = result
	return result
end
-- ============ Plugins (lazy.nvim) ============
require("lazy").setup({
	-- Blink Pairs
	{
		"saghen/blink.pairs",
		event = "InsertEnter",
		dependencies = { "saghen/blink.lib" },
		version = "*",
		build = function()
			require("blink.pairs").download():pwait(60000)
		end,
		opts = {},
	},

	-- Blink Cmp (v1)
	{
		"saghen/blink.cmp",
		event = "InsertEnter",
		version = "1.*",
		opts = {
			keymap = { preset = "default" },
			appearance = {
				nerd_font_variant = "mono",
			},
			completion = {
				documentation = { auto_show = true, auto_show_delay_ms = 200 },
				menu = {
					border = "rounded",
					draw = {
						columns = {
							{ "label", "label_description", gap = 1 },
							{ "kind_icon", "kind", gap = 1 },
							{ "source_name" },
						},
						components = {
							source_name = {
								text = function(ctx)
									local names = {
										LSP = "[LSP]",
										Buffer = "[Buffer]",
										Path = "[Path]",
										Snippets = "[Snippet]",
									}
									return names[ctx.source_name] or ("[" .. ctx.source_name .. "]")
								end,
								highlight = "BlinkCmpSource",
							},
						},
					},
				},
			},
			sources = {
				default = { "lsp", "path", "snippets", "buffer" },
			},
			fuzzy = { implementation = "prefer_rust_with_warning" },
		},
	},

	-- Oil
	{
		"stevearc/oil.nvim",
		lazy = false,
		keys = {
			{ "-", "<CMD>Oil<CR>", desc = "Open parent directory" },
			{ "<leader>e", "<CMD>Oil<CR>", desc = "Open parent directory" },
		},
		opts = {
			default_file_explorer = true,
			delete_to_trash = true,
			columns = {
				"permissions",
				"size",
				"mtime",
				"icon",
			},
			win_options = {
				winbar = "%!v:lua.oil_dired_header()",
			},
			view_options = {
				show_hidden = true,
			},
		},
	},

	-- Snacks (Lazy-loaded via picker keys)
	{
		"folke/snacks.nvim",
		keys = {
			{
				"<leader>ff",
				function()
					Snacks.picker.files()
				end,
				desc = "Find Files",
			},
			{
				"<leader>/",
				function()
					Snacks.picker.grep()
				end,
				desc = "Grep",
			},
		},
		opts = {
			dashboard = { enabled = false },
			explorer = { enabled = false },
			picker = { enabled = true },
		},
	},

	-- Fidget
	{
		"j-hui/fidget.nvim",
		event = "VeryLazy",
		opts = {
			progress = {
				display = {
					render_limit = 5,
					done_ttl = 3,
					done_icon = "✔",
				},
			},
			notification = {
				override_vim_notify = true,
				window = {
					winblend = 0,
					border = "rounded",
				},
			},
		},
	},

	-- Tiny Inline Diagnostic
	{
		"rachartier/tiny-inline-diagnostic.nvim",
		event = "LspAttach",
		config = function()
			require("tiny-inline-diagnostic").setup()
			vim.diagnostic.config({ virtual_text = false })
		end,
	},

	-- LSP Config
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPost", "BufNewFile" },
		dependencies = { "saghen/blink.cmp" },
		config = function()
			vim.lsp.config("*", {
				capabilities = require("blink.cmp").get_lsp_capabilities(),
			})

			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						runtime = { version = "LuaJIT" },
						diagnostics = {
							globals = { "vim" },
						},
						workspace = {
							checkThirdParty = false,
							library = {
								vim.env.VIMRUNTIME,
							},
						},
						telemetry = { enable = false },
					},
				},
			})

			vim.lsp.config("nixd", {
				cmd = { "nixd" },
				filetypes = { "nix" },
				root_markers = { "flake.nix", ".git" },
				settings = {
					nixd = {
						nixpkgs = {
							expr = "import (builtins.getFlake(toString ./.)).inputs.nixpkgs { }",
						},
						formatting = {
							command = { "nixfmt" },
						},
						options = {
							nixos = {
								expr = 'let flake = builtins.getFlake(toString ./.); in flake.nixosConfigurations."YOUR_HOSTNAME".options',
							},
						},
					},
				},
			})

			vim.lsp.enable({
				"lua_ls",
				"clangd",
				"vtsls",
				"html",
				"cssls",
				"jsonls",
				"tailwindcss",
				"emmet_language_server",
				"biome",
				"nixd",
				"zls",
			})

			vim.api.nvim_create_autocmd("LspAttach", {
				callback = function(ev)
					local opts = { buffer = ev.buf }
					vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
					vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
					vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
					vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
					vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
					vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)
				end,
			})
		end,
	},

	-- Conform
	{
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		cmd = { "ConformInfo" },
		opts = {
			formatters_by_ft = {
				lua = { "stylua" },
				sh = { "shfmt" },
				bash = { "shfmt" },
			},
			format_on_save = {
				timeout_ms = 500,
				lsp_format = "fallback",
			},
		},
	},

	-- Flash (Lazy-loaded via keys)
	{
		"folke/flash.nvim",
		opts = {},
		keys = {
			{
				"s",
				mode = { "n", "x", "o" },
				function()
					require("flash").jump()
				end,
				desc = "Flash",
			},
		},
	},

	-- Rustaceanvim
	{
		"mrcjkb/rustaceanvim",
		version = "^6",
		lazy = false,
	},
})
