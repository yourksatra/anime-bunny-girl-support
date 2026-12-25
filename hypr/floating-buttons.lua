local module = "default.hypr.workspace-modes"
local omarchy = os.getenv("OMARCHY_PATH") or "/usr/share/omarchy"

package.preload[module] = function()
  local path = omarchy .. "/default/hypr/workspace-modes.lua"
  local file = assert(io.open(path, "r"))
  local source = file:read("*a")
  file:close()

  local function replace_once(before, after)
    local first, last = source:find(before, 1, true)
    if not first or source:find(before, last + 1, true) then
      return false
    end
    source = source:sub(1, first - 1) .. after .. source:sub(last + 1)
    return true
  end

  local buttons = [[
      bg_color = ({
        close = "rgba(ff5f57ff)",
        tile = "rgba(409cffff)",
        maximize = "rgba(28c840ff)",
        minimize = "rgba(febc2eff)",
      })[button.shape] or "rgba(00000000)",
      fg_color = "rgba(00000000)",
      size = 14,
      icon = "",
      shape = "",
]]
  if not replace_once("button_rounding = 0,", "button_rounding = -1,")
    or not replace_once([[
      bg_color = "rgba(00000000)",
      fg_color = colors.foreground,
      size = 20,
      icon = button.icon,
      shape = button.shape,
]], buttons) then
    return assert(loadfile(path))()
  end

  return assert(load(source, "@" .. path, "t"))()
end
