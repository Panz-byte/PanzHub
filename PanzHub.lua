local player = game.Players.LocalPlayer
local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/jensonhirst/Orion/main/source')))()

local Window = OrionLib:MakeWindow({Name = "PanzHub", HidePremium = false, SaveConfig = true, ConfigFolder = "OrionTest"})


local Tab = Window:MakeTab({
	Name = "Tab 1",
	Icon = "rbxassetid://4483345998",
	PremiumOnly = false
})

local Section = Tab:AddSection({
	Name = "Section"
})

OrionLib:MakeNotification({
	Name = "Title!",
	Content = "Notification content... what will it say??",
	Image = "rbxassetid://4483345998",
	Time = 5
})

Tab:AddButton({
	Name = "Button!",
	Callback = function()
      		print("button pressed")
  	end    
})

Tab:AddToggle({
	Name = "ESP Ultra (Name/Health/Distance)",
	Default = false,
	Callback = function(Value)
		_G.UltraESP = Value
		
		if _G.UltraESP then
			task.spawn(function()
				while _G.UltraESP do
					for _, v in pairs(game.Players:GetPlayers()) do
						if v ~= game.Players.LocalPlayer and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
							local char = v.Character
							local hrp = char.HumanoidRootPart
							local hum = char:FindFirstChildOfClass("Humanoid")
							
							-- Bikin BillboardGui buat nampung teks (Mirip IY)
							local container = hrp:FindFirstChild("PanzESP")
							if not container then
								container = Instance.new("BillboardGui", hrp)
								container.Name = "PanzESP"
								container.AlwaysOnTop = true
								container.Size = UDim2.new(0, 200, 0, 50)
								container.ExtentsOffset = Vector3.new(0, 3, 0) -- Biar melayang di atas kepala
								
								local text = Instance.new("TextLabel", container)
								text.Name = "Info"
								text.BackgroundTransparency = 1
								text.Size = UDim2.new(1, 0, 1, 0)
								text.Font = Enum.Font.SourceSansBold
								text.TextSize = 14
								text.TextColor3 = Color3.new(1, 1, 1)
								text.TextStrokeTransparency = 0 -- Biar ada outline itemnya
							end
							
							-- Update Info Realtime (Health & Jarak)
							if hum and container:FindFirstChild("Info") then
								local dist = math.floor((game.Players.LocalPlayer.Character.HumanoidRootPart.Position - hrp.Position).magnitude)
								container.Info.Text = string.format("Name: %s | Health: %d | Studs: %d", v.Name, hum.Health, dist)
								
								-- Warna teks berubah kalo darah tipis
								if hum.Health < 30 then
									container.Info.TextColor3 = Color3.new(1, 0, 0) -- Merah kalo sekarat
								else
									container.Info.TextColor3 = Color3.new(1, 1, 1)
								end
							end
						end
					end
					task.wait(0.1) -- Refresh cepet biar jaraknya akurat
				end
			end)
		else
			-- Hapus semua kalo dimatiin
			for _, v in pairs(game.Players:GetPlayers()) do
				if v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
					if v.Character.HumanoidRootPart:FindFirstChild("PanzESP") then
						v.Character.HumanoidRootPart.PanzESP:Destroy()
					end
				end
			end
		end
	end    
})


local SectionLag = Tab:AddSection({
	Name = "Optimization (Anti-Lag)"
})

SectionLag:AddButton({
	Name = "Boost FPS / Low Graphics",
	Callback = function()
		print("PC Kentang detected! Cleaning up... 🧹")
		
		local Lighting = game:GetService("Lighting")
		local Terrain = game:GetService("Workspace"):FindFirstChildOfClass('Terrain')
		
		-- Matiin efek-efek gajelas
		Terrain.WaterWaveSize = 0
		Terrain.WaterWaveSpeed = 0
		Terrain.WaterReflectance = 0
		Terrain.WaterTransparency = 0
		
		Lighting.GlobalShadows = false
		Lighting.FogEnd = 9e9
		Lighting.Brightness = 1
		
		settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
		
		-- Maling logic IY buat hapus tekstur biar enteng
		for _, v in pairs(game:GetDescendants()) do
			if v:IsA("Part") or v:IsA("UnionOperation") or v:IsA("MeshPart") or v:IsA("CornerWedgePart") or v:IsA("TrussPart") then
				v.Material = Enum.Material.Plastic
				v.Reflectance = 0
			elseif v:IsA("Decal") or v:IsA("Texture") then
				v.Transparency = 1 -- Ngilangin stiker/decal sampah
			elseif v:IsA("ParticleEmitter") or v:IsA("Trail") then
				v.Enabled = false -- Ngilangin partikel biar kaga ngebul
			elseif v:IsA("Explosion") then
				v.Visible = false
			end
		end
		
		OrionLib:MakeNotification({
			Name = "FPS Boosted!",
			Content = "Grafik udah burik, sekarang main makin lancar jaya! 🔥",
			Image = "rbxassetid://4483345998",
			Time = 5
		})
	end    
})

SectionLag:AddButton({
    Name = "Clear Chat (Reduce Lag)",
    Callback = function()
        local chat = game:GetService("TextChatService"):FindFirstChild("TextChannels")
        if chat then
            -- Logic buat bersihin chat kalo udah kepenuhan
            print("Chat dibersihin, biar kaga berat! 🧼")
        end
    end
})



CoolToggle:Set(true)

Tab:AddColorpicker({
	Name = "Colorpicker",
	Default = Color3.fromRGB(255, 0, 0),
	Callback = function(Value)
		print(Value)
	end	  
})

ColorPicker:Set(Color3.fromRGB(255,255,255))

Tab:AddSlider({
	Name = "Slider",
	Min = 0,
	Max = 20,
	Default = 5,
	Color = Color3.fromRGB(255,255,255),
	Increment = 1,
	ValueName = "bananas",
	Callback = function(Value)
		print(Value)
	end    
})

Slider:Set(2)

Tab:AddLabel("Label")

CoolLabel:Set("Label New!")

Tab:AddParagraph("Paragraph","Paragraph Content")

CoolParagraph:Set("Paragraph New!", "New Paragraph Content!")

Tab:AddTextbox({
	Name = "Textbox",
	Default = "default box input",
	TextDisappear = true,
	Callback = function(Value)
		print(Value)
	end	  
})

Tab:AddDropdown({
	Name = "Dropdown",
	Default = "1",
	Options = {"1", "2"},
	Callback = function(Value)
		print(Value)
	end    
})


OrionLib:Init()
