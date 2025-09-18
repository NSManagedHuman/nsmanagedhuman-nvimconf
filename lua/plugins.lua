-- This file can be loaded by calling `lua require('plugins')` from your init.vim

-- Only required if you have packer configured as `opt`
vim.cmd [[packadd packer.nvim]]

return require('packer').startup(function(use)
  -- Packer can manage itself
  use 'wbthomason/packer.nvim'
  use {
	  'nvim-telescope/telescope.nvim', tag = '0.1.8',
	  -- or                            , branch = '0.1.x',
	  requires = { {'nvim-lua/plenary.nvim'} }
  }
  
  use {
	  'neovim/nvim-lspconfig',
	  requires = {
		  'hrsh7th/cmp-nvim-lsp',
		  'antosha417/nvim-lsp-file-operations',
	  },
	  config = function()
		  require('lsp')
	  end,
  }

  use {
	  'hrsh7th/nvim-cmp',
	  requires = {
		  'hrsh7th/cmp-buffer',
		  'hrsh7th/cmp-path',
		  'L3MON4D3/LuaSnip',
		  'saadparwaiz1/cmp_luasnip',
		  'rafamadriz/friendly-snippets',
		  'onsails/lspkind.nvim',
	  },
	  config = function()
		  require('completion')
	  end,
  }

  use {
	  'mfussenegger/nvim-lint',
	  ft = { 'swift' }, -- Only load for Swift files
	  config = function()
		  require('linting')
	  end,
  }

  use {
	  'stevearc/conform.nvim',
	  ft = { 'swift' }, -- Only load for Swift files
	  config = function()
		  require('formatting')
	  end,
  }
  
  use {
	  "wojciech-kulik/xcodebuild.nvim",
	  requires = {
		  "nvim-telescope/telescope.nvim",
		  "MunifTanjim/nui.nvim",
	  },
	  config = function()
		  require("xcodebuild").setup({
			  code_coverage = {
				  enabled = true,
			  },
		  })

		  vim.keymap.set("n", "<leader>xl", "<cmd>XcodebuildToggleLogs<cr>", { desc = "Toggle Xcodebuild Logs" })
		  vim.keymap.set("n", "<leader>xb", "<cmd>XcodebuildBuild<cr>", { desc = "Build Project" })
		  vim.keymap.set("n", "<leader>xr", "<cmd>XcodebuildBuildRun<cr>", { desc = "Build & Run Project" })
		  vim.keymap.set("n", "<leader>xt", "<cmd>XcodebuildTest<cr>", { desc = "Run Tests" })
		  vim.keymap.set("n", "<leader>xT", "<cmd>XcodebuildTestClass<cr>", { desc = "Run This Test Class" })
		  vim.keymap.set("n", "<leader>X", "<cmd>XcodebuildPicker<cr>", { desc = "Show All Xcodebuild Actions" })
		  vim.keymap.set("n", "<leader>xd", "<cmd>XcodebuildSelectDevice<cr>", { desc = "Select Device" })
		  vim.keymap.set("n", "<leader>xp", "<cmd>XcodebuildSelectTestPlan<cr>", { desc = "Select Test Plan" })
		  vim.keymap.set("n", "<leader>xc", "<cmd>XcodebuildToggleCodeCoverage<cr>", { desc = "Toggle Code Coverage" })
		  vim.keymap.set("n", "<leader>xC", "<cmd>XcodebuildShowCodeCoverageReport<cr>", { desc = "Show Code Coverage Report" })
		  vim.keymap.set("n", "<leader>xq", "<cmd>Telescope quickfix<cr>", { desc = "Show QuickFix List" })
	  end,
  }

  use {
	  'nvim-lualine/lualine.nvim',
	  requires = { 'nvim-tree/nvim-web-devicons', opt = true }
  }
end)
