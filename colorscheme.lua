-- Path of this file: ~/.config/nvim/lua/plugins/colorscheme.lua
-- for gruvbox do : ellisonleao/gruvbox.nvim and gruvbox
return {
  {
    "navarasu/onedark.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("onedark").setup({ style = "dark" })
      require("onedark").load()
      
    end,
  },
}

