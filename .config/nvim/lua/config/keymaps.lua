
local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<CR>")
map("n", "<leader>w", "<cmd>write<CR>", { desc = "Save file" })
map("n", "<leader>q", "<cmd>quit<CR>", { desc = "Quit" })

-- Navigate between splits.
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")

-- Move selected lines.
map("v", "J", ":m '>+1<CR>gv=gv")
map("v", "K", ":m '<-2<CR>gv=gv")

-- Buffer tabs (Barbar).
map("n", "<leader>tl", "<cmd>BufferNext<CR>", { desc = "Next buffer" })
map("n", "<leader>th", "<cmd>BufferPrevious<CR>", { desc = "Previous buffer" })
map("n", "<leader>bd", "<cmd>BufferClose<CR>", { desc = "Close buffer" })
map("n", "<leader>1", "<cmd>BufferGoto 1<CR>")
map("n", "<leader>2", "<cmd>BufferGoto 2<CR>")
map("n", "<leader>3", "<cmd>BufferGoto 3<CR>")

-- File explorer.
map("n", "<leader>e", "<cmd>NvimTreeToggle<CR>",
  { desc = "Toggle file explorer" })

-- Integrated terminal.
map("n", "<Tab>", "<cmd>ToggleTerm<CR>",
  { desc = "Toggle terminal" })
map("n", "<leader>tt", "<cmd>ToggleTerm<CR>",
  { desc = "Toggle terminal" })
map("n", "<leader>tf", "<cmd>ToggleTerm direction=float<CR>",
  { desc = "Floating terminal" })
map("t", "<Esc><Esc>", [[<C-\><C-n>]],
  { desc = "Exit terminal mode" })

-- Java debugging.
map("n", "<leader>db", function()
  require("dap").toggle_breakpoint()
end, { desc = "Toggle breakpoint" })

map("n", "<leader>dc", function()
  require("dap").continue()
end, { desc = "Start/continue debugging" })

map("n", "<leader>dn", function()
  require("dap").step_over()
end, { desc = "Step over" })

map("n", "<leader>di", function()
  require("dap").step_into()
end, { desc = "Step into" })

map("n", "<leader>do", function()
  require("dap").step_out()
end, { desc = "Step out" })

map("n", "<leader>du", function()
  require("dapui").toggle()
end, { desc = "Toggle debug UI" })

map("n", "<leader>dr", function()
  require("dap").repl.toggle()
end, { desc = "Toggle debug REPL" })

