-- # Comment
vim.keymap.set("n", "<C-_>", "gcc", { remap = true })
vim.keymap.set("v", "<C-_>", "gc", { remap = true })

-- Window Management
vim.keymap.set(
  "n",
  "<leader>ss",
  ":vsplit<CR>",
  { silent = true, desc = "Split Vertical" }
)
vim.keymap.set(
  "n",
  "<leader>sh",
  ":split<CR>",
  { silent = true, desc = "Split Horizontal" }
)

-- # Quickfix (default mappings as of v0.11.0)
-- vim.keymap.set("n", "]q", "<cmd>cnext<CR>", { desc = "Next quickfix" })
-- vim.keymap.set("n", "[q", "<cmd>cprev<CR>", { desc = "Prev quickfix" })

-- Indenting
vim.keymap.set("v", "<", "<gv", { desc = "Outdent" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent" })

-- # Unmap keys
-- unmap default vim.lsp keys. these cause `gr` to have delays.
vim.keymap.del("n", "grn")
vim.keymap.del("n", "gra")
vim.keymap.del("n", "grr")
vim.keymap.del("n", "gri")
vim.keymap.del("n", "grt")
vim.keymap.del("n", "grx")
vim.keymap.del("x", "gra")

-- Move selected lines with shift+j or shift+k
vim.keymap.set(
  "v",
  "J",
  ":m '>+1<CR>gv=gv",
  { silent = true, desc = "move selected lines down" }
)
vim.keymap.set(
  "v",
  "K",
  ":m '<-2<CR>gv=gv",
  { silent = true, desc = "move selected lines up" }
)

-- Yank to system clipboard
vim.keymap.set(
  { "n", "v" },
  "<leader>y",
  [["+y]],
  { desc = "Yank motion to system clipboard" }
)
vim.keymap.set(
  "n",
  "<leader>Y",
  [["+Y]],
  { desc = "Yank line to system clipboard" }
)

-- Paste from system clipboard
-- vim.keymap.set(
--   { "n", "v" },
--   "<leader>p",
--   [["+p]],
--   { desc = "Paste from system clipboard to after cursor" }
-- )
-- vim.keymap.set(
--   "n",
--   "<leader>P",
--   [["+P]],
--   { desc = "Yank line to system clipboard to before cursor" }
-- )

-- Keep cursor centred while scrolling up and down
-- ! commented out because it interferes with which-key's scrolling
-- vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Page down" })
-- vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Page up" })

-- Keep cursor centred while searching
vim.keymap.set("n", "n", "nzz", { desc = "Next search result" })
vim.keymap.set("n", "N", "Nzz", { desc = "Prev search result" })

-- Joins next line without moving cursor
vim.keymap.set("n", "J", "mzJ`z", { desc = "Joins the line below" })

-- Tabs
vim.keymap.set("n", "]t", "<cmd>tabnext<CR>", { desc = "Next tab" })
vim.keymap.set("n", "[t", "<cmd>tabprevious<CR>", { desc = "Prev tab" })

-- diagnostics
vim.keymap.set(
  "n",
  "D",
  vim.diagnostic.open_float,
  { desc = "Line Diagnostics" }
)

-- Multicursor (native, see `:h multicursor`)
-- <C-l> clears cursors by default, but smart-splits.nvim uses that key
vim.keymap.set("n", "<Esc>", function()
  local ns = vim.api.nvim_create_namespace("nvim.multicursor")
  vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
end, { desc = "Clear multicursors" })

vim.keymap.set(
  "n",
  "<leader>A",
  "zq*",
  { desc = "Multicursor match all current word" }
)
-- remap is needed for the default visual `*` mapping
vim.keymap.set(
  "x",
  "<leader>A",
  "*Nzqn",
  { remap = true, desc = "Multicursor match all selection" }
)
-- Visual `Q` places a cursor on each selected line, then `gI` inserts at
-- column 0 and `A` appends at the end of the line
-- In blockwise mode, use `zqj` then `i` to insert at the block's left column
vim.keymap.set(
  "x",
  "I",
  "QgI",
  { desc = "Insert cursor for each line of visual selection" }
)
vim.keymap.set(
  "x",
  "A",
  "QA",
  { desc = "Append cursor for each line of visual selection" }
)
-- `g<C-a>` by default, but <C-a> is the tmux prefix
-- Takes a count as the first number, e.g. `5<leader>.` inserts 5, 6, 7, ...
vim.keymap.set(
  "n",
  "<leader>in",
  "g<C-a>",
  { desc = "Multicursor insert ascending numbers" }
)

-- Trust project-local .lazy.lua and restart nvim
vim.keymap.set("n", "<leader>tr", function()
  local path = vim.fn.getcwd() .. "/.lazy.lua"
  if vim.fn.filereadable(path) == 0 then
    vim.notify("No .lazy.lua in " .. vim.fn.getcwd(), vim.log.levels.WARN)
    return
  end
  local ok, err = vim.secure.trust({ action = "allow", path = path })
  if not ok then
    vim.notify("Failed to trust .lazy.lua: " .. err, vim.log.levels.ERROR)
    return
  end
  -- close no-neck-pain's side buffers so they aren't saved into the session.
  -- disable() is debounced, so give it a moment before restarting.
  local delay = 0
  if
    package.loaded["no-neck-pain"] and require("no-neck-pain.state").enabled
  then
    require("no-neck-pain").disable()
    delay = 50
  end

  vim.defer_fn(function()
    vim.cmd("wa") -- save modified buffers so the restart isn't blocked
    vim.cmd("restart")
  end, delay)
end, { desc = "Trust .lazy.lua & restart" })
