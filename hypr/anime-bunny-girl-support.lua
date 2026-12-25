local state_path = os.getenv("HOME") .. "/.local/state/omarchy/current/theme.name"
local state_file = io.open(state_path, "r")
local theme_name = state_file and state_file:read("*l")
if state_file then
  state_file:close()
end

if theme_name == "anime-bunny-girl" then
  require("hypr.floating-buttons")
  require("hypr.startup-cover")
else
  package.preload["default.hypr.workspace-modes"] = nil
  package.preload["default.hypr.autostart"] = nil
end
