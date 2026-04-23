return {
  'Bekaboo/dropbar.nvim',
  opts = {
    sources = {
      path = {
        relative_to = function(buf, _)
        local path = vim.api.nvim_buf_get_name(buf)
        if path == "" then return "" end
        path = vim.fn.fnamemodify(path, ":h")

        local git_dir = vim.fn.finddir(".git", path .. ";")
        if git_dir ~= "" then
          return vim.fn.fnamemodify(git_dir, ":h")
        end

        return path
      end
      }
    },
    bar = {
      sources = function()
        local sources = require('dropbar.sources')
        local utils = require('dropbar.utils')
        return {
          utils.source.fallback({
            sources.lsp,
            sources.path
          })
        }
      end
    }
  }
}
