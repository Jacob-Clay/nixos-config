return {
  "akinsho/git-conflict.nvim",
  version = "*", -- use tagged releases, not every commit
  opts = {
    default_mappings = {
      ours = "<leader> gxo",
      theirs = "<leader>gxt",
      both = "<leader>gxb",
      none = "<leader>gx0",
      next = "]x",
      prev = "[x",
    },
  },
}
