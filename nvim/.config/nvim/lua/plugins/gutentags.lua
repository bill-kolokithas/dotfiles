return {
  "ludovicchabant/vim-gutentags",
  init = function()
    vim.g.gutentags_cache_dir = '~/.tags'

    -- Neovim blocks on child jobs at exit, so an expensive on-write ctags run gets
    -- billed at :q. Tag only git-tracked files: unscoped, a monolith like yogurt
    -- indexes node_modules and generated assets (2.4M tags, 412MB tags file).
    -- Note: gutentags_ctags_exclude would be useless here -- ctags only honours
    -- --exclude while recursing, and a file list means it never recurses.
    vim.g.gutentags_file_list_command = {
      markers = {
        ['.git'] = 'git ls-files',
      },
    }
  end
}
