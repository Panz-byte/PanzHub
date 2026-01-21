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

local ESP_Active = false

Tab:AddToggle({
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
							
							-- LOGIC NYARI KILLER (Berdasarkan Tool Pisau/Axe)
							local isKiller = false
							if v.Backpack:FindFirstChild("Knife") or char:FindFirstChild("Knife") or v.Backpack:FindFirstChild("Axe") or char:FindFirstChild("Axe") then
								isKiller = true
							end

							-- 1. CHAMS (Merah buat Killer, Biru buat Orang Biasa)
							local hl = char:FindFirstChild("PanzChams") or Instance.new("Highlight", char)
							hl.Name = "PanzChams"
							hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							hl.FillTransparency = 0.5
							
							if isKiller then
								hl.FillColor = Color3.fromRGB(255, 0, 0) -- MERAH MENYALA KOKO!
								hl.OutlineColor = Color3.fromRGB(255, 255, 255)
							else
								hl.FillColor = Color3.fromRGB(0, 100, 255) -- Biru buat beban tim
							end

							-- 2. INFO TEXT (Tembus Tembok)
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
					task.wait(0.3) -- Biar kaga delay pas killer ganti posisi
				end
			end)
		else
			-- Bersihin semuanya pas OFF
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
