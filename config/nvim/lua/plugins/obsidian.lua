local vaults = vim.fn.expand("~/vaults")

return {
  "obsidian-nvim/obsidian.nvim",
  version = "*", -- use latest release, remove to use latest commit
  dependencies = {
    "ibhagwan/fzf-lua",
    "snapwich/obsidian-tasks.nvim",
  },
  event = {
    "BufReadPre " .. vaults .. "/**.md",
    "BufNewFile " .. vaults .. "/**.md",
  },
  keys = {
    { "<leader>o", "", desc = "+obsidian", mode = { "n", "v" } },
    { "<leader>oa", "<CMD>Obsidian<CR>", desc = "Obsidian commands" },
    { "<leader>ot", "<CMD>Obsidian tags<CR>", desc = "Obsidian tags" },
    {
      "<leader>of",
      "<CMD>Obsidian quick_switch<CR>",
      desc = "Obsidian find files",
    },
    { "<leader>og", "<CMD>Obsidian search<CR>", desc = "Obsidian grep" },
    {
      "<leader>ow",
      "<CMD>Obsidian workspace<CR>",
      desc = "Obsidian workspace",
    },
    { "<leader>on", "<CMD>Obsidian new<CR>", desc = "Obsidian new note" },
    { "<leader>od", "<CMD>Obsidian dailies<CR>", desc = "Obsidian dailies" },
    {
      "<leader>ob",
      "<CMD>Obsidian backlinks<CR>",
      desc = "Obsidian backlinks",
    },
    {
      "<leader>on",
      ":Obsidian extract_note<CR>",
      desc = "Obsidian extract note",
      mode = { "x" },
      silent = true,
    },
    {
      "<CR>",
      ":Obsidian toggle_checkbox<CR>gv",
      desc = "Obsidian toggle checkbox",
      mode = { "x" },
      ft = "markdown",
      silent = true,
    },
    {
      "<leader>oq",
      "<CMD>edit " .. vaults .. "/notes/todo\\ list.md<CR>",
      desc = "Obsidian todolist",
    },
  },
  opts = function()
    return {
      legacy_commands = false, -- this will be removed in 4.0.0
      note_id_func = require("obsidian.builtin").title_id,
      workspaces = {
        {
          -- docs: https://obsidian.md/help/sync/headless
          -- run till `ob sync`
          name = "notes",
          path = vaults .. "/notes",
        },
        -- {
        --   name = "local",
        --   path = "~/vaults/local",
        -- },
      },
      ui = { enable = false },
      picker = {
        name = "fzf-lua",
      },
      daily_notes = {
        folder = "calendar",
        workdays_only = false,
      },
      templates = {
        folder = "templates",
      },
      sync = {
        enabled = true,
      },
      -- footer = { enabled = false }, -- reduce rg calls, which are slow for large vaults
      -- search = { sort = false }, -- avoid rg sorting, which is slow for large vaults
      checkbox = {
        order = { "", " ", "/", "x" },
      },
      frontmatter = {
        func = function(note)
          local out = {
            aliases = note.aliases,
            tags = note.tags,
          }

          if note.metadata ~= nil and not vim.tbl_isempty(note.metadata) then
            for k, v in pairs(note.metadata) do
              out[k] = v
            end
          end

          return out
        end,
        sort = { "aliases", "tags" },
      },
    }
  end,
  config = function(_, opts)
    require("obsidian").setup(opts)

    -- Move obsidian.nvim's key hints out of the fzf prompt and into a
    -- single-line --header, leaving the prompt as just the title.
    -- Scoped to obsidian's fzf picker: fzf-lua's fzf_exec is hooked only for
    -- obsidian's own select() call, so other pickers are untouched.
    -- Must run before the first picker use: obsidian copies picker.fzf.select
    -- into obsidian.picker lazily on first call.

    -- prompt looks like "Title | <CR> confirm | <C-x> new ... ❯ "
    ---@param o table fzf_exec opts, modified in place
    local function to_header(o)
      local i = type(o.prompt) == "string"
        and o.prompt:find(" | <CR> confirm", 1, true)
      if not i then
        return
      end
      local hints = (o.prompt:sub(i + 3):gsub("%s*❯%s*$", ""))
      o.prompt = o.prompt:sub(1, i - 1) .. " ❯ "
      o.fzf_opts = o.fzf_opts or {}
      o.fzf_opts["--header"] = (hints:gsub(" | ", "   "))
    end

    local obs_fzf = require("obsidian.picker.fzf")
    local orig_select = obs_fzf.select
    obs_fzf.select = function(...)
      local fzf = require("fzf-lua")
      local orig_exec = fzf.fzf_exec
      -- one-shot hook: restores itself on first call, so even if select()
      -- errors before reaching it, the next fzf_exec call un-hooks it
      fzf.fzf_exec = function(contents, o)
        fzf.fzf_exec = orig_exec
        if o then
          to_header(o)
        end
        return orig_exec(contents, o)
      end
      orig_select(...)
    end
  end,
}
