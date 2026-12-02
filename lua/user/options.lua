-- ~/.config/nvim/lua/user/options.lua
local opt = vim.opt

-- ── UI ───────────────────────────────────────────────────
opt.number         = true           -- Show line numbers
opt.relativenumber = true           -- Relative numbers (essential for fast jumps like 5j, 12k)
opt.signcolumn     = "yes"          -- Always show sign column (git signs, diagnostics)
opt.cursorline     = true           -- Highlight current line
opt.termguicolors  = true           -- 24-bit RGB colors
opt.colorcolumn    = "80"           -- Ruler at column 80
opt.showmode       = false          -- Lualine already shows the mode

-- ── Indentation ──────────────────────────────────────────
opt.expandtab   = true              -- Use spaces instead of tabs
opt.shiftwidth  = 2                 -- Indent by 2 spaces
opt.tabstop     = 2                 -- Tab equals 2 spaces
opt.smartindent = true              -- Smart auto-indentation
opt.breakindent = true              -- Preserve indentation on wrapped lines

-- ── Search ───────────────────────────────────────────────
opt.ignorecase = true               -- Case-insensitive search
opt.smartcase  = true               -- Case-sensitive when uppercase is used
opt.hlsearch   = true               -- Highlight search results
opt.incsearch  = true               -- Incremental search (show matches while typing)

-- ── Navigation & scroll ─────────────────────────────────
opt.scrolloff     = 8               -- Keep 8 lines visible above/below cursor
opt.sidescrolloff = 8               -- Keep 8 columns visible on sides
opt.wrap          = false           -- Don't wrap long lines

-- ── Files & backup ──────────────────────────────────────
opt.swapfile = false                -- No swap files
opt.backup   = false                -- No backup files
opt.undofile = true                 -- Persistent undo (works with undotree!)
opt.undodir  = vim.fn.stdpath("data") .. "/undodir"

-- ── Splits ───────────────────────────────────────────────
opt.splitbelow = true               -- Horizontal splits open below
opt.splitright = true               -- Vertical splits open to the right

-- ── Clipboard ────────────────────────────────────────────
-- Works on WSL2 (clip.exe), Wayland (wl-copy), X11 (xclip)
opt.clipboard = "unnamedplus"

-- ── Performance ──────────────────────────────────────────
opt.updatetime = 250                -- Faster CursorHold events (default is 4000ms)
opt.timeoutlen = 800                -- Leave time to read which-key and finish a sequence

-- ── Misc ─────────────────────────────────────────────────
opt.mouse       = "a"              -- Enable mouse (useful for pane resizing)
opt.completeopt = "menuone,noselect"
opt.isfname:append("@-@")

-- Disable netrw (nvim-tree replaces it)
vim.g.loaded_netrw       = 1
vim.g.loaded_netrwPlugin = 1


-- Disables the file watcher (doesn't work well on MSYS2/Windows)
vim.opt.fsync = false
vim.g.nvim_tree_fs_event = 0

-- ── Shader files → glsl (OpenGL + Vulkan) ────────────────
-- Ensures .vert/.frag/etc. get the glsl filetype so Treesitter highlighting
-- and glsl_analyzer LSP kick in. Covers OpenGL, Vulkan ray-tracing and mesh shaders.
vim.filetype.add({
  extension = {
    vert = "glsl", frag = "glsl", geom = "glsl",
    tesc = "glsl", tese = "glsl", comp = "glsl", glsl = "glsl",
    rgen = "glsl", rchit = "glsl", rahit = "glsl",
    rmiss = "glsl", rint = "glsl", rcall = "glsl",
    mesh = "glsl", task = "glsl",
  },
})

-- ── Learn-a-little-every-session nudge ───────────────────
-- Show one rotating pro tip on startup (skip git commit/rebase editors).
-- On demand: :Tip  ·  full guide: <Space>?
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    local ft = vim.bo.filetype
    if ft == "gitcommit" or ft == "gitrebase" then return end
    vim.defer_fn(function()
      pcall(function() require("user.tips").show() end)
    end, 150)
  end,
})
