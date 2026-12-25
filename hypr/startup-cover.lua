local module = "default.hypr.autostart"
local base = os.getenv("OMARCHY_PATH") or "/usr/share/omarchy"

package.preload[module] = function()
  local path = base .. "/default/hypr/autostart.lua"
  local file = assert(io.open(path, "r"))
  local source = file:read("*a")
  file:close()

  local stock = 'hl.exec_cmd("omarchy-launch-shell")'
  local first, last = source:find(stock, 1, true)
  if not first or source:find(stock, last + 1, true) then
    return assert(loadfile(path))()
  end

  local custom = [=[hl.exec_cmd([["$HOME/.config/hypr/personal-startup-cover/launch"]])]=]
  source = source:sub(1, first - 1) .. custom .. source:sub(last + 1)
  return assert(load(source, "@" .. path, "t"))()
end
