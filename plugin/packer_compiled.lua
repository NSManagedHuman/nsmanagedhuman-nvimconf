-- Automatically generated packer.nvim plugin loader code

if vim.api.nvim_call_function('has', {'nvim-0.5'}) ~= 1 then
  vim.api.nvim_command('echohl WarningMsg | echom "Invalid Neovim version for packer.nvim! | echohl None"')
  return
end

vim.api.nvim_command('packadd packer.nvim')

local no_errors, error_msg = pcall(function()

_G._packer = _G._packer or {}
_G._packer.inside_compile = true

local time
local profile_info
local should_profile = false
if should_profile then
  local hrtime = vim.loop.hrtime
  profile_info = {}
  time = function(chunk, start)
    if start then
      profile_info[chunk] = hrtime()
    else
      profile_info[chunk] = (hrtime() - profile_info[chunk]) / 1e6
    end
  end
else
  time = function(chunk, start) end
end

local function save_profiles(threshold)
  local sorted_times = {}
  for chunk_name, time_taken in pairs(profile_info) do
    sorted_times[#sorted_times + 1] = {chunk_name, time_taken}
  end
  table.sort(sorted_times, function(a, b) return a[2] > b[2] end)
  local results = {}
  for i, elem in ipairs(sorted_times) do
    if not threshold or threshold and elem[2] > threshold then
      results[i] = elem[1] .. ' took ' .. elem[2] .. 'ms'
    end
  end
  if threshold then
    table.insert(results, '(Only showing plugins that took longer than ' .. threshold .. ' ms ' .. 'to load)')
  end

  _G._packer.profile_output = results
end

time([[Luarocks path setup]], true)
local package_path_str = "/Users/danielcarrilloharris/.cache/nvim/packer_hererocks/2.1.1753364724/share/lua/5.1/?.lua;/Users/danielcarrilloharris/.cache/nvim/packer_hererocks/2.1.1753364724/share/lua/5.1/?/init.lua;/Users/danielcarrilloharris/.cache/nvim/packer_hererocks/2.1.1753364724/lib/luarocks/rocks-5.1/?.lua;/Users/danielcarrilloharris/.cache/nvim/packer_hererocks/2.1.1753364724/lib/luarocks/rocks-5.1/?/init.lua"
local install_cpath_pattern = "/Users/danielcarrilloharris/.cache/nvim/packer_hererocks/2.1.1753364724/lib/lua/5.1/?.so"
if not string.find(package.path, package_path_str, 1, true) then
  package.path = package.path .. ';' .. package_path_str
end

if not string.find(package.cpath, install_cpath_pattern, 1, true) then
  package.cpath = package.cpath .. ';' .. install_cpath_pattern
end

time([[Luarocks path setup]], false)
time([[try_loadstring definition]], true)
local function try_loadstring(s, component, name)
  local success, result = pcall(loadstring(s), name, _G.packer_plugins[name])
  if not success then
    vim.schedule(function()
      vim.api.nvim_notify('packer.nvim: Error running ' .. component .. ' for ' .. name .. ': ' .. result, vim.log.levels.ERROR, {})
    end)
  end
  return result
end

time([[try_loadstring definition]], false)
time([[Defining packer_plugins]], true)
_G.packer_plugins = {
  LuaSnip = {
    loaded = true,
    path = "/Users/danielcarrilloharris/.local/share/nvim/site/pack/packer/start/LuaSnip",
    url = "https://github.com/L3MON4D3/LuaSnip"
  },
  ["cmp-buffer"] = {
    loaded = true,
    path = "/Users/danielcarrilloharris/.local/share/nvim/site/pack/packer/start/cmp-buffer",
    url = "https://github.com/hrsh7th/cmp-buffer"
  },
  ["cmp-nvim-lsp"] = {
    loaded = true,
    path = "/Users/danielcarrilloharris/.local/share/nvim/site/pack/packer/start/cmp-nvim-lsp",
    url = "https://github.com/hrsh7th/cmp-nvim-lsp"
  },
  ["cmp-path"] = {
    loaded = true,
    path = "/Users/danielcarrilloharris/.local/share/nvim/site/pack/packer/start/cmp-path",
    url = "https://github.com/hrsh7th/cmp-path"
  },
  cmp_luasnip = {
    loaded = true,
    path = "/Users/danielcarrilloharris/.local/share/nvim/site/pack/packer/start/cmp_luasnip",
    url = "https://github.com/saadparwaiz1/cmp_luasnip"
  },
  ["conform.nvim"] = {
    config = { "\27LJ\2\n*\0\0\3\0\2\0\0046\0\0\0'\2\1\0B\0\2\1K\0\1\0\15formatting\frequire\0" },
    loaded = false,
    needs_bufread = false,
    only_cond = false,
    path = "/Users/danielcarrilloharris/.local/share/nvim/site/pack/packer/opt/conform.nvim",
    url = "https://github.com/stevearc/conform.nvim"
  },
  ["friendly-snippets"] = {
    loaded = true,
    path = "/Users/danielcarrilloharris/.local/share/nvim/site/pack/packer/start/friendly-snippets",
    url = "https://github.com/rafamadriz/friendly-snippets"
  },
  ["lspkind.nvim"] = {
    loaded = true,
    path = "/Users/danielcarrilloharris/.local/share/nvim/site/pack/packer/start/lspkind.nvim",
    url = "https://github.com/onsails/lspkind.nvim"
  },
  ["nui.nvim"] = {
    loaded = true,
    path = "/Users/danielcarrilloharris/.local/share/nvim/site/pack/packer/start/nui.nvim",
    url = "https://github.com/MunifTanjim/nui.nvim"
  },
  ["nvim-cmp"] = {
    config = { "\27LJ\2\n*\0\0\3\0\2\0\0046\0\0\0'\2\1\0B\0\2\1K\0\1\0\15completion\frequire\0" },
    loaded = true,
    path = "/Users/danielcarrilloharris/.local/share/nvim/site/pack/packer/start/nvim-cmp",
    url = "https://github.com/hrsh7th/nvim-cmp"
  },
  ["nvim-lint"] = {
    config = { "\27LJ\2\n'\0\0\3\0\2\0\0046\0\0\0'\2\1\0B\0\2\1K\0\1\0\flinting\frequire\0" },
    loaded = false,
    needs_bufread = false,
    only_cond = false,
    path = "/Users/danielcarrilloharris/.local/share/nvim/site/pack/packer/opt/nvim-lint",
    url = "https://github.com/mfussenegger/nvim-lint"
  },
  ["nvim-lsp-file-operations"] = {
    loaded = true,
    path = "/Users/danielcarrilloharris/.local/share/nvim/site/pack/packer/start/nvim-lsp-file-operations",
    url = "https://github.com/antosha417/nvim-lsp-file-operations"
  },
  ["nvim-lspconfig"] = {
    config = { "\27LJ\2\n#\0\0\3\0\2\0\0046\0\0\0'\2\1\0B\0\2\1K\0\1\0\blsp\frequire\0" },
    loaded = true,
    path = "/Users/danielcarrilloharris/.local/share/nvim/site/pack/packer/start/nvim-lspconfig",
    url = "https://github.com/neovim/nvim-lspconfig"
  },
  ["packer.nvim"] = {
    loaded = true,
    path = "/Users/danielcarrilloharris/.local/share/nvim/site/pack/packer/start/packer.nvim",
    url = "https://github.com/wbthomason/packer.nvim"
  },
  ["plenary.nvim"] = {
    loaded = true,
    path = "/Users/danielcarrilloharris/.local/share/nvim/site/pack/packer/start/plenary.nvim",
    url = "https://github.com/nvim-lua/plenary.nvim"
  },
  ["telescope.nvim"] = {
    loaded = true,
    path = "/Users/danielcarrilloharris/.local/share/nvim/site/pack/packer/start/telescope.nvim",
    url = "https://github.com/nvim-telescope/telescope.nvim"
  },
  ["xcodebuild.nvim"] = {
    config = { "\27LJ\2\n’\t\0\0\6\0+\0a6\0\0\0'\2\1\0B\0\2\0029\0\2\0005\2\4\0005\3\3\0=\3\5\2B\0\2\0016\0\6\0009\0\a\0009\0\b\0'\2\t\0'\3\n\0'\4\v\0005\5\f\0B\0\5\0016\0\6\0009\0\a\0009\0\b\0'\2\t\0'\3\r\0'\4\14\0005\5\15\0B\0\5\0016\0\6\0009\0\a\0009\0\b\0'\2\t\0'\3\16\0'\4\17\0005\5\18\0B\0\5\0016\0\6\0009\0\a\0009\0\b\0'\2\t\0'\3\19\0'\4\20\0005\5\21\0B\0\5\0016\0\6\0009\0\a\0009\0\b\0'\2\t\0'\3\22\0'\4\23\0005\5\24\0B\0\5\0016\0\6\0009\0\a\0009\0\b\0'\2\t\0'\3\25\0'\4\26\0005\5\27\0B\0\5\0016\0\6\0009\0\a\0009\0\b\0'\2\t\0'\3\28\0'\4\29\0005\5\30\0B\0\5\0016\0\6\0009\0\a\0009\0\b\0'\2\t\0'\3\31\0'\4 \0005\5!\0B\0\5\0016\0\6\0009\0\a\0009\0\b\0'\2\t\0'\3\"\0'\4#\0005\5$\0B\0\5\0016\0\6\0009\0\a\0009\0\b\0'\2\t\0'\3%\0'\4&\0005\5'\0B\0\5\0016\0\6\0009\0\a\0009\0\b\0'\2\t\0'\3(\0'\4)\0005\5*\0B\0\5\1K\0\1\0\1\0\1\tdesc\23Show QuickFix List <cmd>Telescope quickfix<cr>\15<leader>xq\1\0\1\tdesc\30Show Code Coverage Report.<cmd>XcodebuildShowCodeCoverageReport<cr>\15<leader>xC\1\0\1\tdesc\25Toggle Code Coverage*<cmd>XcodebuildToggleCodeCoverage<cr>\15<leader>xc\1\0\1\tdesc\21Select Test Plan&<cmd>XcodebuildSelectTestPlan<cr>\15<leader>xp\1\0\1\tdesc\18Select Device$<cmd>XcodebuildSelectDevice<cr>\15<leader>xd\1\0\1\tdesc Show All Xcodebuild Actions\30<cmd>XcodebuildPicker<cr>\14<leader>X\1\0\1\tdesc\24Run This Test Class!<cmd>XcodebuildTestClass<cr>\15<leader>xT\1\0\1\tdesc\14Run Tests\28<cmd>XcodebuildTest<cr>\15<leader>xt\1\0\1\tdesc\24Build & Run Project <cmd>XcodebuildBuildRun<cr>\15<leader>xr\1\0\1\tdesc\18Build Project\29<cmd>XcodebuildBuild<cr>\15<leader>xb\1\0\1\tdesc\27Toggle Xcodebuild Logs\"<cmd>XcodebuildToggleLogs<cr>\15<leader>xl\6n\bset\vkeymap\bvim\18code_coverage\1\0\1\18code_coverage\0\1\0\1\fenabled\2\nsetup\15xcodebuild\frequire\0" },
    loaded = true,
    path = "/Users/danielcarrilloharris/.local/share/nvim/site/pack/packer/start/xcodebuild.nvim",
    url = "https://github.com/wojciech-kulik/xcodebuild.nvim"
  }
}

time([[Defining packer_plugins]], false)
-- Config for: xcodebuild.nvim
time([[Config for xcodebuild.nvim]], true)
try_loadstring("\27LJ\2\n’\t\0\0\6\0+\0a6\0\0\0'\2\1\0B\0\2\0029\0\2\0005\2\4\0005\3\3\0=\3\5\2B\0\2\0016\0\6\0009\0\a\0009\0\b\0'\2\t\0'\3\n\0'\4\v\0005\5\f\0B\0\5\0016\0\6\0009\0\a\0009\0\b\0'\2\t\0'\3\r\0'\4\14\0005\5\15\0B\0\5\0016\0\6\0009\0\a\0009\0\b\0'\2\t\0'\3\16\0'\4\17\0005\5\18\0B\0\5\0016\0\6\0009\0\a\0009\0\b\0'\2\t\0'\3\19\0'\4\20\0005\5\21\0B\0\5\0016\0\6\0009\0\a\0009\0\b\0'\2\t\0'\3\22\0'\4\23\0005\5\24\0B\0\5\0016\0\6\0009\0\a\0009\0\b\0'\2\t\0'\3\25\0'\4\26\0005\5\27\0B\0\5\0016\0\6\0009\0\a\0009\0\b\0'\2\t\0'\3\28\0'\4\29\0005\5\30\0B\0\5\0016\0\6\0009\0\a\0009\0\b\0'\2\t\0'\3\31\0'\4 \0005\5!\0B\0\5\0016\0\6\0009\0\a\0009\0\b\0'\2\t\0'\3\"\0'\4#\0005\5$\0B\0\5\0016\0\6\0009\0\a\0009\0\b\0'\2\t\0'\3%\0'\4&\0005\5'\0B\0\5\0016\0\6\0009\0\a\0009\0\b\0'\2\t\0'\3(\0'\4)\0005\5*\0B\0\5\1K\0\1\0\1\0\1\tdesc\23Show QuickFix List <cmd>Telescope quickfix<cr>\15<leader>xq\1\0\1\tdesc\30Show Code Coverage Report.<cmd>XcodebuildShowCodeCoverageReport<cr>\15<leader>xC\1\0\1\tdesc\25Toggle Code Coverage*<cmd>XcodebuildToggleCodeCoverage<cr>\15<leader>xc\1\0\1\tdesc\21Select Test Plan&<cmd>XcodebuildSelectTestPlan<cr>\15<leader>xp\1\0\1\tdesc\18Select Device$<cmd>XcodebuildSelectDevice<cr>\15<leader>xd\1\0\1\tdesc Show All Xcodebuild Actions\30<cmd>XcodebuildPicker<cr>\14<leader>X\1\0\1\tdesc\24Run This Test Class!<cmd>XcodebuildTestClass<cr>\15<leader>xT\1\0\1\tdesc\14Run Tests\28<cmd>XcodebuildTest<cr>\15<leader>xt\1\0\1\tdesc\24Build & Run Project <cmd>XcodebuildBuildRun<cr>\15<leader>xr\1\0\1\tdesc\18Build Project\29<cmd>XcodebuildBuild<cr>\15<leader>xb\1\0\1\tdesc\27Toggle Xcodebuild Logs\"<cmd>XcodebuildToggleLogs<cr>\15<leader>xl\6n\bset\vkeymap\bvim\18code_coverage\1\0\1\18code_coverage\0\1\0\1\fenabled\2\nsetup\15xcodebuild\frequire\0", "config", "xcodebuild.nvim")
time([[Config for xcodebuild.nvim]], false)
-- Config for: nvim-cmp
time([[Config for nvim-cmp]], true)
try_loadstring("\27LJ\2\n*\0\0\3\0\2\0\0046\0\0\0'\2\1\0B\0\2\1K\0\1\0\15completion\frequire\0", "config", "nvim-cmp")
time([[Config for nvim-cmp]], false)
-- Config for: nvim-lspconfig
time([[Config for nvim-lspconfig]], true)
try_loadstring("\27LJ\2\n#\0\0\3\0\2\0\0046\0\0\0'\2\1\0B\0\2\1K\0\1\0\blsp\frequire\0", "config", "nvim-lspconfig")
time([[Config for nvim-lspconfig]], false)
vim.cmd [[augroup packer_load_aucmds]]
vim.cmd [[au!]]
  -- Filetype lazy-loads
time([[Defining lazy-load filetype autocommands]], true)
vim.cmd [[au FileType swift ++once lua require("packer.load")({'nvim-lint', 'conform.nvim'}, { ft = "swift" }, _G.packer_plugins)]]
time([[Defining lazy-load filetype autocommands]], false)
vim.cmd("augroup END")

_G._packer.inside_compile = false
if _G._packer.needs_bufread == true then
  vim.cmd("doautocmd BufRead")
end
_G._packer.needs_bufread = false

if should_profile then save_profiles() end

end)

if not no_errors then
  error_msg = error_msg:gsub('"', '\\"')
  vim.api.nvim_command('echohl ErrorMsg | echom "Error in packer_compiled: '..error_msg..'" | echom "Please check your config for correctness" | echohl None')
end
