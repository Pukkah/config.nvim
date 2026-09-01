-- Restores nvim-highlight-colors swatches on Tailwind 4.3 neutrals.
--
-- Tailwind 4.3 writes the achromatic palette as `oklch(L C none)`. The language server's
-- color scanner rejects `none` as a channel, so those ranges never appear in
-- `textDocument/documentColor` and the overlays vanish -- on `bg-neutral-500` and friends,
-- and on any theme variable aliasing them (`text-primary`, `border-primary`). Chromatic
-- colors like `bg-red-600` are unaffected, which is why only *some* swatches break.
--
-- Usage: drop in `lua/plugins/` and restart. Patches the Mason-installed binary on startup
-- before the server spawns; idempotent, and re-applied after Mason updates.
--
-- Back out: delete this file and run `:MasonInstall tailwindcss-language-server`.
--
-- Remove once upstream (tailwindlabs/tailwindcss-intellisense) ships a fix.

local NEEDLE = [[(?:-?[\d.]+(?:%|deg|g?rad|turn)?|var\([^)]+\))]]
local REPL = [[(?:-?[\d.]+(?:%|deg|g?rad|turn)?|var\([^)]+\)|none)]]

local server = vim.fs.joinpath(
  vim.fn.stdpath "data",
  "mason/packages/tailwindcss-language-server/node_modules/@tailwindcss/language-server/bin/tailwindcss-language-server"
)
local marker = vim.fs.joinpath(vim.fn.stdpath "state", "tailwindcss-oklch-none-patch")

local function stamp(st) return string.format("%d:%d", st.size, st.mtime.sec) end

local function patch()
  local st = vim.uv.fs_stat(server)
  if not st then return end

  -- cheap path: the binary is unchanged since we last looked at it
  local ok, cached = pcall(vim.fn.readfile, marker)
  if ok and cached[1] == stamp(st) then return end

  local fd = io.open(server, "rb")
  if not fd then return end
  local src = fd:read "*a"
  fd:close()

  local parts = vim.split(src, NEEDLE, { plain = true })
  if #parts - 1 ~= 2 then -- upstream fixed it, or the bundle changed shape
    vim.fn.writefile({ stamp(st) }, marker)
    return
  end

  local tmp = server .. ".patch-tmp"
  local w = io.open(tmp, "wb")
  if not w then return end
  w:write(table.concat(parts, REPL))
  w:close()
  vim.uv.fs_chmod(tmp, st.mode)
  if not vim.uv.fs_rename(tmp, server) then
    vim.uv.fs_unlink(tmp)
    return
  end

  vim.fn.writefile({ stamp(assert(vim.uv.fs_stat(server))) }, marker)
  vim.notify("Patched tailwindcss-language-server for oklch(L C none)", vim.log.levels.INFO)
end

---@type LazySpec
return {
  "AstroNvim/astrocore",
  init = function() patch() end,
  opts = {
    autocmds = {
      tailwindcss_oklch_none = {
        {
          event = "User",
          pattern = "MasonToolsUpdateCompleted",
          desc = "Re-apply the oklch(none) patch after Mason updates the server",
          callback = function() vim.schedule(patch) end,
        },
      },
    },
  },
}
