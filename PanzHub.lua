local player = game.Players.LocalPlayer
local OrionLib = loadstring(game:HttpGet('https://raw.githubusercontent.com/jensonhirst/Orion/main/source'))()

local Window = OrionLib:MakeWindow({
    Name = "PanzHub v3.0", 
    HidePremium = false, 
    SaveConfig = true,
    ConfigFolder = "PanzConfig"
})

-- ========== ESP MODULE (INFINITE YIELD STYLE) ==========
local ESPModule = {
    Enabled = false,
    Boxes = true,
    Tracers = true,
    Names = true,
    Health = true,
    Distance = true,
    TeamCheck = false,
    TeamColor = false,
    BoxColor = Color3.fromRGB(255, 0, 0),
    TracerColor = Color3.fromRGB(255, 0, 0),
    TextColor = Color3.fromRGB(255, 255, 255),
    TextSize = 14
}

local ESPObjects = {}
local ESP_Tab = Window:MakeTab({
    Name = "ESP Features",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

-- Drawing Library Check
local function InitDrawing()
    if not Drawing then
        OrionLib:MakeNotification({
            Name = "WARNING",
            Content = "Your exploit might not support Drawing!",
            Image = "rbxassetid://4483345998",
            Time = 5
        })
        return false
    end
    return true
end

-- Create ESP (Infinite Yield Style)
function CreateESP(player)
    if ESPObjects[player] then return ESPObjects[player] end
    
    local drawings = {}
    
    drawings.BoxOutline = Drawing.new("Square")
    drawings.BoxOutline.Visible = false
    drawings.BoxOutline.Color = Color3.new(0, 0, 0)
    drawings.BoxOutline.Thickness = 3
    drawings.BoxOutline.Filled = false
    
    drawings.Box = Drawing.new("Square")
    drawings.Box.Visible = false
    drawings.Box.Color = ESPModule.BoxColor
    drawings.Box.Thickness = 1
    drawings.Box.Filled = false
    
    drawings.Tracer = Drawing.new("Line")
    drawings.Tracer.Visible = false
    drawings.Tracer.Color = ESPModule.TracerColor
    drawings.Tracer.Thickness = 2
    
    drawings.Name = Drawing.new("Text")
    drawings.Name.Visible = false
    drawings.Name.Color = ESPModule.TextColor
    drawings.Name.Size = ESPModule.TextSize
    drawings.Name.Center = true
    drawings.Name.Outline = true
    drawings.Name.Font = 2
    
    drawings.Health = Drawing.new("Text")
    drawings.Health.Visible = false
    drawings.Health.Color = Color3.fromRGB(0, 255, 0)
    drawings.Health.Size = ESPModule.TextSize
    drawings.Health.Center = true
    drawings.Health.Outline = true
    drawings.Health.Font = 2
    
    drawings.Distance = Drawing.new("Text")
    drawings.Distance.Visible = false
    drawings.Distance.Color = ESPModule.TextColor
    drawings.Distance.Size = ESPModule.TextSize
    drawings.Distance.Center = true
    drawings.Distance.Outline = true
    drawings.Distance.Font = 2
    
    ESPObjects[player] = drawings
    return drawings
end

-- Update ESP (Infinite Yield Algorithm)
function UpdateESP(player)
    if not ESPModule.Enabled then return end
    if not player or not player.Character then return end
    if not player.Character:FindFirstChild("HumanoidRootPart") then return end
    if not player.Character:FindFirstChild("Head") then return end
    
    local character = player.Character
    local rootPart = character.HumanoidRootPart
    local head = character.Head
    local camera = workspace.CurrentCamera
    
    local pos, onScreen = camera:WorldToViewportPoint(rootPart.Position)
    
    if not onScreen then
        local drawings = ESPObjects[player]
        if drawings then
            for _, obj in pairs(drawings) do
                obj.Visible = false
            end
        end
        return
    end
    
    local drawings = ESPObjects[player]
    if not drawings then
        drawings = CreateESP(player)
    end
    
    -- Box calculations (Infinite Yield method)
    local scaleFactor = 1000 / pos.Z
    local width, height = 5 * scaleFactor, 8 * scaleFactor
    local x, y = pos.X, pos.Y
    
    -- Box ESP
    if ESPModule.Boxes then
        drawings.BoxOutline.Visible = true
        drawings.BoxOutline.Position = Vector2.new(x - width/2, y - height/2)
        drawings.BoxOutline.Size = Vector2.new(width, height)
        
        drawings.Box.Visible = true
        drawings.Box.Position = Vector2.new(x - width/2, y - height/2)
        drawings.Box.Size = Vector2.new(width, height)
        
        if ESPModule.TeamColor then
            drawings.Box.Color = player.TeamColor.Color
        else
            drawings.Box.Color = ESPModule.BoxColor
        end
    else
        drawings.BoxOutline.Visible = false
        drawings.Box.Visible = false
    end
    
    -- Tracer ESP
    if ESPModule.Tracers then
        drawings.Tracer.Visible = true
        drawings.Tracer.From = Vector2.new(camera.ViewportSize.X/2, camera.ViewportSize.Y)
        drawings.Tracer.To = Vector2.new(x, y + height/2)
        
        if ESPModule.TeamColor then
            drawings.Tracer.Color = player.TeamColor.Color
        else
            drawings.Tracer.Color = ESPModule.TracerColor
        end
    else
        drawings.Tracer.Visible = false
    end
    
    -- Name ESP
    if ESPModule.Names then
        drawings.Name.Visible = true
        drawings.Name.Position = Vector2.new(x, y - height/2 - 20)
        drawings.Name.Text = player.Name
    else
        drawings.Name.Visible = false
    end
    
    -- Health ESP
    if ESPModule.Health and character:FindFirstChild("Humanoid") then
        local humanoid = character.Humanoid
        local health = math.floor(humanoid.Health)
        local maxHealth = humanoid.MaxHealth
        
        drawings.Health.Visible = true
        drawings.Health.Position = Vector2.new(x, y + height/2 + 5)
        drawings.Health.Text = "HP: " .. health .. "/" .. maxHealth
        
        -- Health color gradient
        local healthPercent = health / maxHealth
        if healthPercent > 0.5 then
            drawings.Health.Color = Color3.fromRGB(0, 255, 0)
        elseif healthPercent > 0.25 then
            drawings.Health.Color = Color3.fromRGB(255, 255, 0)
        else
            drawings.Health.Color = Color3.fromRGB(255, 0, 0)
        end
    else
        drawings.Health.Visible = false
    end
    
    -- Distance ESP
    if ESPModule.Distance then
        if player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character:FindFirstChild("HumanoidRootPart") then
            local dist = math.floor((player.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude)
            drawings.Distance.Visible = true
            drawings.Distance.Position = Vector2.new(x, y + height/2 + 25)
            drawings.Distance.Text = dist .. " studs"
        end
    else
        drawings.Distance.Visible = false
    end
end

-- Clear ESP
function ClearESP()
    for player, drawings in pairs(ESPObjects) do
        for _, obj in pairs(drawings) do
            pcall(function()
                obj:Remove()
            end)
        end
    end
    ESPObjects = {}
end

-- ESP Toggle
ESP_Tab:AddToggle({
    Name = "Toggle ESP",
    Default = false,
    Callback = function(state)
        ESPModule.Enabled = state
        
        if state then
            if not InitDrawing() then
                OrionLib:MakeNotification({
                    Name = "ERROR",
                    Content = "Drawing not supported!",
                    Image = "rbxassetid://4483345998",
                    Time = 5
                })
                return
            end
            
            -- Create ESP for existing players
            for _, plr in pairs(game.Players:GetPlayers()) do
                if plr ~= player then
                    CreateESP(plr)
                end
            end
            
            -- Update loop
            game:GetService("RunService").RenderStepped:Connect(function()
                if not ESPModule.Enabled then return end
                for plr, _ in pairs(ESPObjects) do
                    pcall(function()
                        UpdateESP(plr)
                    end)
                end
            end)
            
            -- Player events
            game.Players.PlayerAdded:Connect(function(plr)
                if ESPModule.Enabled then
                    CreateESP(plr)
                end
            end)
            
            game.Players.PlayerRemoving:Connect(function(plr)
                if ESPObjects[plr] then
                    for _, obj in pairs(ESPObjects[plr]) do
                        pcall(function()
                            obj:Remove()
                        end)
                    end
                    ESPObjects[plr] = nil
                end
            end)
            
            OrionLib:MakeNotification({
                Name = "ESP Activated",
                Content = "Infinite Yield ESP is now active!",
                Image = "rbxassetid://4483345998",
                Time = 5
            })
        else
            ClearESP()
        end
    end
})

-- ESP Features Toggles
ESP_Tab:AddToggle({
    Name = "Box ESP",
    Default = true,
    Callback = function(state)
        ESPModule.Boxes = state
    end
})

ESP_Tab:AddToggle({
    Name = "Tracer Lines",
    Default = true,
    Callback = function(state)
        ESPModule.Tracers = state
    end
})

ESP_Tab:AddToggle({
    Name = "Player Names",
    Default = true,
    Callback = function(state)
        ESPModule.Names = state
    end
})

ESP_Tab:AddToggle({
    Name = "Health Display",
    Default = true,
    Callback = function(state)
        ESPModule.Health = state
    end
})

ESP_Tab:AddToggle({
    Name = "Distance",
    Default = true,
    Callback = function(state)
        ESPModule.Distance = state
    end
})

ESP_Tab:AddColorpicker({
    Name = "ESP Color",
    Default = Color3.fromRGB(255, 0, 0),
    Callback = function(color)
        ESPModule.BoxColor = color
        ESPModule.TracerColor = color
    end
})

-- ========== KILLER DETECTOR (YOUR ORIGINAL) ==========
local MainTab = Window:MakeTab({
    Name = "Main Features",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

local ESP_Active = false

MainTab:AddToggle({
    Name = "Killer Detector + Silent Aim",
    Default = false,
    Callback = function(Value)
        ESP_Active = Value
        
        if ESP_Active then
            task.spawn(function()
                while ESP_Active do
                    for _, v in pairs(game.Players:GetPlayers()) do
                        if v ~= game.Players.LocalPlayer and v.Character then
                            local char = v.Character
                            
                            local isKiller = false
                            if v.Backpack:FindFirstChild("Knife") or char:FindFirstChild("Knife") or v.Backpack:FindFirstChild("Axe") or char:FindFirstChild("Axe") then
                                isKiller = true
                            end

                            local hl = char:FindFirstChild("PanzChams") or Instance.new("Highlight", char)
                            hl.Name = "PanzChams"
                            hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                            hl.FillTransparency = 0.5
                            
                            if isKiller then
                                hl.FillColor = Color3.fromRGB(255, 0, 0)
                                hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                            else
                                hl.FillColor = Color3.fromRGB(0, 100, 255)
                            end

                            local hrp = char:FindFirstChild("HumanoidRootPart")
                            if hrp then
                                local container = hrp:FindFirstChild("PanzInfo") or Instance.new("BillboardGui", hrp)
                                container.Name = "PanzInfo"
                                container.AlwaysOnTop = true
                                container.Size = UDim2.new(0, 200, 0, 50)
                                container.ExtentsOffset = Vector3.new(0, 3, 0)
                                
                                local lbl = container:FindFirstChild("TextLabel") or Instance.new("TextLabel", container)
                                lbl.BackgroundTransparency = 1
                                lbl.Size = UDim2.new(1, 0, 1, 0)
                                lbl.Font = Enum.Font.SourceSansBold
                                lbl.TextSize = 14
                                lbl.TextColor3 = isKiller and Color3.new(1, 0, 0) or Color3.new(1, 1, 1)
                                
                                local dist = math.floor((game.Players.LocalPlayer.Character.HumanoidRootPart.Position - hrp.Position).magnitude)
                                local role = isKiller and "[ KILLER ]" or "[ SURVIVOR ]"
                                lbl.Text = string.format("%s\nName: %s\nDist: %d", role, v.Name, dist)
                            end
                        end
                    end
                    task.wait(0.3)
                end
            end)
        else
            for _, v in pairs(game.Players:GetPlayers()) do
                if v.Character then
                    if v.Character:FindFirstChild("PanzChams") then v.Character.PanzChams:Destroy() end
                    if v.Character:FindFirstChild("HumanoidRootPart") and v.Character.HumanoidRootPart:FindFirstChild("PanzInfo") then
                        v.Character.HumanoidRootPart.PanzInfo:Destroy()
                    end
                end
            end
        end
    end    
})

-- ========== LAG REDUCTION ==========
local LagTab = Window:MakeTab({
    Name = "Performance",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

LagTab:AddButton({
    Name = "Boost FPS / Low Graphics",
    Callback = function()
        local Lighting = game:GetService("Lighting")
        local Terrain = game:GetService("Workspace"):FindFirstChildOfClass('Terrain')
        
        Terrain.WaterWaveSize = 0
        Terrain.WaterWaveSpeed = 0
        Terrain.WaterReflectance = 0
        Terrain.WaterTransparency = 0
        
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 9e9
        Lighting.Brightness = 1
        
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
        
        for _, v in pairs(game:GetDescendants()) do
            if v:IsA("Part") or v:IsA("UnionOperation") or v:IsA("MeshPart") or v:IsA("CornerWedgePart") or v:IsA("TrussPart") then
                v.Material = Enum.Material.Plastic
                v.Reflectance = 0
            elseif v:IsA("Decal") or v:IsA("Texture") then
                v.Transparency = 1
            elseif v:IsA("ParticleEmitter") or v:IsA("Trail") then
                v.Enabled = false
            elseif v:IsA("Explosion") then
                v.Visible = false
            end
        end
        
        OrionLib:MakeNotification({
            Name = "FPS Boosted!",
            Content = "Graphics optimized for maximum FPS! 🔥",
            Image = "rbxassetid://4483345998",
            Time = 5
        })
    end    
})

-- ========== INITIALIZE ==========
OrionLib:MakeNotification({
    Name = "PanzHub v3.0",
    Content = "Infinite Yield ESP Integrated!",
    Image = "rbxassetid://4483345998",
    Time = 5
})

OrionLib:Init()
