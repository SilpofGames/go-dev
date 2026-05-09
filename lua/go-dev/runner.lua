local M = {}
function M.init_project()
  local dir = vim.fn.getcwd()
  local module = vim.fn.fnamemodify(dir, ":t")
  vim.fn.system("go mod init " .. module)
  
  local main_go = dir .. "/main.go"
  if vim.fn.filereadable(main_go) == 0 then
    vim.fn.writefile({
      "package main",
      "",
      "import \"fmt\"",
      "",
      "func main() {",
      "\tfmt.Println(\"Hello from Go!\")",
      "}"
    }, main_go)
  end
  vim.notify("Go module initialized!", vim.log.levels.INFO)
end

function M.run()
  vim.cmd("split | terminal go run .")
  vim.cmd("startinsert")
end

function M.test()
  vim.cmd("split | terminal go test ./...")
end

function M.format()
  vim.fn.system("go fmt ./...")
  vim.cmd("edit!")
  vim.notify("Go code formatted!", vim.log.levels.INFO)
end
return M
