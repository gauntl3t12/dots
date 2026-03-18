return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false,
  build = ":TSUpdate",
  config = function ()
    local treesitter = require("nvim-treesitter")
    treesitter.setup()

	treesitter.install = { "bash", "c", "cpp", "go", "java", "json", "lua", "markdown", "markdown_inline", "python", "rust" },

    vim.api.nvim_create_autocmd('FileType', {
      pattern = { "bash", "c", "cpp", "go", "java", "json", "lua", "markdown", "markdown_inline", "python", "rust" },

      callback = function()
        vim.treesitter.start()
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end,
    })
  end
 }
