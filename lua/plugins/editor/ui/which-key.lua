---@module "lazy"
---@type LazySpec
return {
  {
    "folke/which-key.nvim",
    opts = {
      preset = "classic",
      delay = 1000,
      spec = {
        { "<leader>z", group = "sundries" },
      },
      plugins = {
        -- don't proxy 'z='
        spelling = { enabled = false },
      },
      replace = {
        key = {},
        -- desc = {},
      },
      icons = {
        -- disable icons
        mappings = false,
        rules = false,
      },
    },
  },
}
