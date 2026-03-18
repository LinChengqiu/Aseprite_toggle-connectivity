-- Toggle Pixel Connectivity
-- 在 4 邻法 / 8 邻法之间切换
-- 快捷键不写死，交给 Aseprite 里自行绑定

local function toggleConnectivity()
  if not app.activeSprite then
    app.alert("请先打开一个 sprite。")
    return
  end

  if not app.tool then
    app.alert("当前没有可用工具。")
    return
  end

  local toolPrefs = app.preferences.tool(app.tool)
  if not toolPrefs or not toolPrefs.floodfill then
    app.alert("当前工具不支持像素连接切换。\n请先切到油漆桶或魔棒再试。")
    return
  end

  local current = toolPrefs.floodfill.pixel_connectivity
  if current == nil then
    current = 0
  end

  local nextValue
  local label

  if current == 0 then
    nextValue = 1
    label = "8 邻法"
  else
    nextValue = 0
    label = "4 邻法"
  end

  toolPrefs.floodfill.pixel_connectivity = nextValue

  if app.tip then
    app.tip("Pixel Connectivity: " .. label, 1.2)
  else
    app.alert("Pixel Connectivity: " .. label)
  end
end

function init(plugin)
  plugin:newCommand{
    id = "togglePixelConnectivity",
    title = "Toggle Pixel Connectivity",
    group = "view_controls",
    onclick = toggleConnectivity,
    onenabled = function()
      return app.activeSprite ~= nil
    end
  }
end