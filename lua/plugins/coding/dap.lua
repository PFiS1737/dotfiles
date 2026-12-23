---@module "lazy"
---@module "dap"
---@module "dap-view"
---@type LazySpec
return {
  { import = "lazyvim.plugins.extras.dap.core" },
  { "rcarriga/nvim-dap-ui", enabled = false },
  { "theHamsta/nvim-dap-virtual-text", enabled = false },

  -- Debug Neovim Lua plugin.
  { import = "lazyvim.plugins.extras.dap.nlua" },
  {
    "jbyuki/one-small-step-for-vimkind",
    keys = {
      {
        "<leader>dn",
        function()
          require("osv").launch({ port = 8086 })
        end,
        desc = "Start OSV Server",
      },
    },
  },

  -- Modern alternative to nvim-dap-ui.
  {
    "igorlfs/nvim-dap-view",
    lazy = false,
    opts_extend = { "winbar.sections" },
    keys = {
      {
        "<leader>du",
        function()
          require("dap-view").toggle()
        end,
        desc = "Toggle Dap UI",
      },
    },
    ---@type dapview.Config
    opts = {
      auto_toggle = "keep_terminal",
      switchbuf = "usetab,uselast",
      winbar = {
        show = true,
        default_section = "scopes",
        sections = { "scopes", "watches", "threads", "breakpoints", "repl", "exceptions" },
        show_keymap_hints = false,
        separators = { "|" },
        controls = { enabled = true },
      },
      windows = {
        size = 0.4,
        terminal = { size = 0.25, position = "right" },
        -- You can use something like:
        --
        -- require("dap").run({
        --   name = "RISC-V Kernel",
        --   type = "codelldb",
        --   request = "attach",
        --   relativePathBase = LazyVim.root(),
        --   -- https://github.com/vadimcn/codelldb/blob/master/MANUAL.md#attach-sequence
        --   -- https://github.com/vadimcn/codelldb/blob/master/MANUAL.md#connecting-to-a-gdbserver-style-agent
        --   program = "path/to/kernel",
        --   processCreateCommands = { "gdb-remote 1234" },
        --   postRunCommands = { "continue" }, -- QEMU will stop at 0x1000, we need to continue to let it run.
        --   sourceLanguages = { "rust" },
        -- }, {
        --   new = true,
        --   before = function(config)
        --     local terminal = Snacks.terminal.get({
        --       "qemu-system-riscv64",
        --       "-machine",   "virt",
        --       "-cpu",       "rv64",
        --       "-m",         "128M",
        --       "-smp",       "1",
        --       "-bios",      "none",
        --       "-kernel",    "path/to/kernel",
        --       "-nographic",
        --       "-serial",    "mon:stdio",
        --       "-S",
        --       "-gdb",       "tcp::1234",
        --     }, {
        --       cwd = LazyVim.root(),
        --       auto_close = true,
        --       interactive = false,
        --       win = { position = "bottom", enter = false },
        --     })
        --     if terminal then
        --       terminal.meta.dapview_anchor = true -- NOTE:
        --     end
        --     return config
        --   end,
        -- })
        --
        -- to open a terminal before attaching to a remote debug server.
        anchor = function()
          local terms = Snacks.terminal.list()
          for _, term in ipairs(terms) do
            if term.closed ~= true and term.meta.dapview_anchor == true then
              return term.win
            end
          end
        end,
      },
      virtual_text = {
        enabled = true,
        format = function(variable)
          return " = " .. variable.value
        end,
      },
    },
  },
}
