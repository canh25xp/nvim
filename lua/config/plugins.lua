local specs = vim.tbl_map(dofile, vim.fn.glob(vim.fn.stdpath("config") .. "/lua/plugins/*.lua", false, true))
vim.pack.add(specs, { confirm = false })
for _, spec in ipairs(specs) do
  if spec.data and spec.data.setup then
    spec.data.setup()
  end
end
