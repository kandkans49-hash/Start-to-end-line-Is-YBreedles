--[[ made by your professional script maker, jalani
]]
local camera = game.Workspace.CurrentCamera
local ps = game:GetService("Players")
local RunService = game:GetService("RunService")

local ScreenGui = Instance.new("ScreenGui", ps.LocalPlayer.PlayerGui)
ScreenGui.Name = "Screen"
ScreenGui.ResetOnSpawn = false

local storage = {}



for _, Player in ipairs(ps:GetPlayers()) do
  if ps.LocalPlayer == player then continue end
  local frame = Instance.new("Frame", ScreenGui)
  frame.Name = Player.Name
  frame.BackgroundColor3 = Color3.fromRGB(math.random(0, 255), math.random(0, 255), math.random(0, 255))
  frame.BackgroundTransparency = 0
  frame.Size = UDim2.new(0, 0, 0, 2)
  frame.AnchorPoint = Vector2.new(0.5, 0.5)
  frame.BorderSizePixel = 0
  storage[Player] = frame
end

ps.PlayerAdded:Connect(function(Player)
  if ps.LocalPlayer == Player then return end
  local frame = Instance.new("Frame", ScreenGui)
  frame.Name = Player.Name
  frame.BorderSizePixel = 0
  frame.BackgroundColor3 = Color3.fromRGB(math.random(0, 255), math.random(0, 255), math.random(0, 255))
  frame.BackgroundTransparency = 0
  frame.Size = UDim2.new(0, 0, 0, 2)
  frame.AnchorPoint = Vector2.new(0.5, 0.5)
  storage[Player] = frame
end)

ps.PlayerRemoving:Connect(function(Player)
  local table = storage[Player]
  if table then
    table:Destroy()
    storage[Player] = nil
  end
end)

RunService.RenderStepped:Connect(function()
  local localChar = ps.LocalPlayer.Character
  local localH = localChar:FindFirstChild("HumanoidRootPart")
  
  if not localChar then
    warn("You dont have a character." .. ps.LocalPlayer.UserId)
    return
  end
  
  if not localH then
    warn("You dont have a RootPart." .. ps.LocalPlayer.UserId)
    return
  end
  
  for player, frame in pairs(storage) do
    local SubChar = player.Character
    local SubH = SubChar:FindFirstChild("HumanoidRootPart")
    
    if not SubChar then
      warn(player.UserId .. player.Name .. " doesnt have a character.")
      continue
    end
    
    if not SubH then
      warn(player.UserId .. player.Name .. " doesnt have a RootPart")
      continue
    end
    
    local localObj, booleanA = camera:WorldToScreenPoint(localH.Position)
    local subObj, booleanB = camera:WorldToScreenPoint(SubH.Position)
    
    if not (booleanA and booleanB) then
      frame.Visible = false
    else
      frame.Visible = true
    end
    
    local x1, y1 = localObj.X, localObj.Y
    local x2, y2 = subObj.X, subObj.Y

    local midX = (x1 + x2) / 2
    local midY = (y1 + y2) / 2
    local dx = x2 - x1
    local dy = y2 - y1
    local dist = math.sqrt(dx * dx + dy * dy)

    midX = math.floor(midX + 0.5)
    midY = math.floor(midY + 0.5)
    dist = math.floor(dist + 0.5)

    local angle = math.deg(math.atan2(dy, dx))
    
    frame.Position = UDim2.new(0, midX, 0, midY)
    frame.Size = UDim2.new(0, dist, 0, 2)
    frame.Rotation = angle
  end
end)
