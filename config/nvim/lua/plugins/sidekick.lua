return {
  "folke/sidekick.nvim",
  enabled = false,
  cmd = "Sidekick",
  opts = {
    nes = { enabled = false }, -- requires the Copilot LSP
    cli = {
      win = {
        keys = {
          hide_ctrl_q = false, -- avoid hiding when pressing <c-q> twice
          -- stopinsert = {
          --   "<esc>",
          --   "stopinsert",
          --   mode = "t",
          --   desc = "enter normal mode",
          -- },
        },
      },
      picker = "fzf-lua",
    },
  },
  keys = {
    { "<leader>a", "", desc = "+ai", mode = { "n", "v" } },
    {
      "<leader>ac",
      function()
        require("sidekick.cli").toggle({ name = "claude", focus = true })
      end,
      desc = "Toggle Claude",
    },
    {
      "<leader>aa",
      function()
        require("sidekick.cli").select({ filter = { installed = true } })
      end,
      desc = "Select AI CLI",
    },
    {
      "<leader>ad",
      function()
        require("sidekick.cli").close()
      end,
      desc = "Detach AI CLI session",
    },
    {
      "<leader>as",
      function()
        require("sidekick.cli").send({ msg = "{this}" })
      end,
      mode = { "n", "x" },
      desc = "Send this",
    },
    {
      "<leader>ab",
      function()
        require("sidekick.cli").send({ msg = "{file}" })
      end,
      desc = "Send file",
    },
    {
      "<leader>ap",
      function()
        require("sidekick.cli").prompt()
      end,
      mode = { "n", "x" },
      desc = "Select AI prompt",
    },
  },
}
