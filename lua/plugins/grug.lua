return {
  "MagicDuck/grug-far.nvim",
  keys = {
    {
      "<leader>sf",
      function()
        local grug = require("grug-far")
        local ext = vim.bo.buftype == "" and vim.fn.expand("%:e")
        local filename = vim.fn.expand("%:t")
        grug.open({
          transient = true,
          prefills = {
            filesFilter = filename or nil,
          },
        })
      end,
      mode = { "n", "v" },
      desc = "Search and replace current File",
    },
  },
}
