return {
  "coder/claudecode.nvim",
  dependencies = {
    "folke/snacks.nvim", -- Optional for enhanced terminal
  },
  opts = {
    env = {
      -- Disable fullscreen (alternate screen) rendering so Claude's output
      -- goes to the terminal buffer's scrollback, browsable in normal mode
      CLAUDE_CODE_DISABLE_ALTERNATE_SCREEN = "1",
    },
    diff_opts = {
      vertical_split = false,
    },
    terminal = {
      provider = "snacks",
      auto_insert = false, -- stay in normal mode when entering the Claude window
      snacks_win_opts = {
        keys = {
          term_normal = {
            "<c-q>",
            function()
              vim.cmd.stopinsert()
            end,
            mode = "t",
            desc = "Enter normal mode",
          },
          q = false, -- disable `q` to hide
          claude_left = {
            "<c-h>",
            function()
              require("smart-splits").move_cursor_left()
            end,
            mode = "t",
            desc = "Go left pane",
          },
        },
      },
    },
  },
  keys = {
    { "<leader>a", "", desc = "+ai", mode = { "n", "v" } },
    {
      "<leader>ac",
      "<cmd>ClaudeCode<cr>",
      desc = "Toggle Claude",
    },
    { "<leader>af", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus Claude" },
    { "<leader>ar", "<cmd>ClaudeCode --resume<cr>", desc = "Resume Claude" },
    {
      "<leader>aC",
      "<cmd>ClaudeCode --continue<cr>",
      desc = "Continue Claude",
    },
    { "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add current buffer" },
    {
      "<leader>as",
      "<cmd>ClaudeCodeSend<cr>",
      mode = "v",
      desc = "Send to Claude",
    },
    {
      "<leader>as",
      "<cmd>ClaudeCodeTreeAdd<cr>",
      desc = "Add file",
      ft = { "NvimTree", "neo-tree", "oil" },
    },
    -- Diff management
    { "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept diff" },
    { "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Deny diff" },
  },
}
