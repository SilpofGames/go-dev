# go-dev.nvim

A Neovim plugin for Go development. Run, test, format and initialize Go projects from inside Neovim.

## Install with silzy.nvim

```lua
use { "SilpofGames/go-dev.nvim", config = function() require("go-dev").setup() end }
use { "neovim/nvim-lspconfig", config = function() require("lspconfig").gopls.setup({}) end }
```

## Commands

| Command | Description |
|---------|-------------|
| `:GoInitProject` | Initialize a new Go module with `main.go` |
| `:GoRun` | Run the current project with `go run .` |
| `:GoTest` | Run all tests with `go test ./...` |
| `:GoFormat` | Format the project with `go fmt ./...` |

## Requirements

- Go installed and in PATH
- `gopls` LSP (`go install golang.org/x/tools/gopls@latest`)
