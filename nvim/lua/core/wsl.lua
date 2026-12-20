if vim.fn.has("wsl") == 0 then
  return
end

if vim.fn.executable("win32yank.exe") == 1 then
  vim.g.clipboard = {
    name = "win32yank",
    copy = { ["+"] = "win32yank.exe -i --crlf", ["*"] = "win32yank.exe -i --crlf" },
    paste = { ["+"] = "win32yank.exe -o --lf", ["*"] = "win32yank.exe -o --lf" },
    cache_enabled = 0,
  }
elseif vim.fn.executable("clip.exe") == 1 then
  local paste = {
    "powershell.exe",
    "-NoLogo",
    "-NoProfile",
    "-c",
    '[Console]::Out.Write($(Get-Clipboard -Raw).tostring().replace("`r", ""))',
  }
  vim.g.clipboard = {
    name = "wsl-clip",
    copy = { ["+"] = "clip.exe", ["*"] = "clip.exe" },
    paste = { ["+"] = paste, ["*"] = paste },
    cache_enabled = 0,
  }
end
