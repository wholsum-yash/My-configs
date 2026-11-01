-- Path of this file: ~/.config/nvim/lua/plugins/colorscheme.lua
-- for gruvbox : ellisonleao/gruvbox.nvim and gruvbox
-- for onedark : navarasu/onedark.nvim and onedark 
return {
  {
    "ellisonleao/gruvbox.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("gruvbox").setup({ style = "dark" })
      require("gruvbox").load()
      
    end,
  },
}

