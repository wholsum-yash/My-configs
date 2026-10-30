-- Path of this file: ~/.config/nvim/lua/plugins/colorscheme.lua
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
