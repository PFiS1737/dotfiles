require("lazy").setup({
  spec = {
    { "LazyVim/LazyVim", import = "lazyvim.plugins" },
    { import = "plugins" },
  },
  defaults = {
    lazy = true,
    version = false,
  },
  install = { colorscheme = { "tokyonight" } },
  checker = { enabled = false },
  git = { timeout = 600 },
  performance = {
    rtp = {
      disabled_plugins = {
        -- ============================================
        -- Plugins Under /usr/share/nvim/runtime/plugin
        -- ============================================
        -- "autoread", -- Reload file after it is changed at other position.
        "dir", -- Tree-view when :edit a directory, new version for netrwPlugin.
        -- "editorconfig", -- Load .editorconfig file.
        "gzip", -- Read and write compressed files.
        "man", -- View manpages.
        "matchit", -- Extended '%' matching.
        "matchparen", -- Highlight pairs.
        "net", -- :edit remote files.
        "netrwPlugin", -- Old tree-view plugin for directory.
        "osc52", -- Enable OSC 52 clipboard provider.
        "rplugin", -- Enable remote plugins (plugins written by python etc.).
        "shada", -- Allow editing binary ShaDa files
        "spellfile", -- Install spellfile if missing.
        "tarPlugin", -- Browse Tar files.
        "tutor", -- Interactive tutorial for nvim.
        "zip", -- Browse zip archive files.
      },
    },
  },
})
