return {
  "vim-test/vim-test",
  config = function()
    vim.g["test#strategy"] = "neovim_sticky"
    vim.g["test#neovim#term_position"] = "vert"

    vim.keymap.set("n", "<leader>tt", "<cmd>TestNearest<CR>", { desc = "Test Nearest" })
    vim.keymap.set("n", "<leader>tf", "<cmd>TestFile<CR>", { desc = "Test File" })
    vim.keymap.set("n", "<leader>tl", "<cmd>TestLast<CR>", { desc = "Test Last" })
  end
}
