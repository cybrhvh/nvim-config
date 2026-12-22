return {
  -- Type ( and get (), type " and get "", and so on
  {
    'windwp/nvim-autopairs',
    event = 'InsertEnter',
    opts = {},
  },

  -- Type <div> and get </div> automatically (HTML, JSX, TSX, XML)
  {
    'windwp/nvim-ts-autotag',
    opts = {},
  },
}
