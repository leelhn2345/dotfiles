vim.filetype.add({
  -- detect and assign filetype based on extension
  extension = {
    log = "log",
    conf = "conf",
    env = "dotenv",
    http = "http",
    mdx = "mdx",
  },
  -- detect and assign filetypes based on entire filename
  filename = {
    [".env"] = "dotenv",
    [".envrc"] = "sh",
    [".sqruff"] = "ini",
  },
  -- detect and assign filetypes based on certain patterns
  pattern = {
    ["%.env%.[%w_.-]+"] = "dotenv",
    ["%.envrc%.[%w_.-]+"] = "sh",
    ["%.gitconfig-[%w_.-]+"] = "gitconfig",
    ["%.gitconfig%.[%w_.-]+"] = "gitconfig",
    [".+%.yml%-template"] = "yaml",
    [".+%.yml[%.%-]tmpl"] = "yaml",
  },
})
