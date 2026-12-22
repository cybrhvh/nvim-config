return {
  'saghen/blink.cmp',
  version = '1.*',                               -- downloads a prebuilt version, no compiling
  dependencies = { 'rafamadriz/friendly-snippets' }, -- ready-made snippets for many languages
  opts = {
    -- Which keys accept a suggestion (see the table below)
    keymap = { preset = 'super-tab' },

    completion = {
      documentation = { auto_show = true },      -- show docs next to the menu
    },

    -- Where suggestions come from
    sources = {
      default = { 'lsp', 'path', 'snippets', 'buffer' },
    },

    -- Show function parameters while you type a call
    signature = { enabled = true },
  },
}
