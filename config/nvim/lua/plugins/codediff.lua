return {
  "esmuellert/codediff.nvim",
  cmd = "CodeDiff",
  keys = {
    {
      "<leader>de",
      ":CodeDiff<CR>",
      desc = "Diff Explorer",
      silent = true,
    },
    {
      "<leader>dh",
      ":CodeDiff history %<CR>",
      desc = "Diff History",
      silent = true,
    },
    {
      "<leader>df",
      function()
        local current = vim.api.nvim_buf_get_name(0)
        if current == "" then
          vim.notify("Current buffer has no file", vim.log.levels.WARN)
          return
        end
        local fzf = require("fzf-lua")
        fzf.files({
          prompt = "Diff against> ",
          actions = {
            ["default"] = function(selected, opts)
              if not selected or #selected == 0 then
                return
              end
              local other = fzf.path.entry_to_file(selected[1], opts).path
              other = vim.fn.fnamemodify(other, ":p")
              vim.cmd(
                "CodeDiff file "
                  .. vim.fn.fnameescape(current)
                  .. " "
                  .. vim.fn.fnameescape(other)
              )
            end,
          },
        })
      end,
      desc = "Diff File Against...",
    },
  },
  opts = {
    explorer = {
      view_mode = "tree",
    },
  },
}
