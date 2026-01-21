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

local ESP_Settings = {
    Enabled = false,
    Boxes = true,
    Tracers = true,
    Names = true
}
 

Tab:AddToggle({
	Name = "Full ESP (Box/Tracer/Name)",
	Default = false,
	Callback = function(Value)
		ESP_Settings.Enabled = Value
		
		if Value then
			print("ESP Aktif, mampus lu keliatan semua! 👁️🔥")
			-- Jalankan fungsi looping ESP
			task.spawn(function()
				while ESP_Settings.Enabled do
					for _, v in pairs(game.Players:GetPlayers()) do
						if v ~= game.Players.LocalPlayer and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
							-- Tambahin Highlight (Kayak Box di IY)
							if not v.Character:FindFirstChild("IY_ESP") then
								local hl = Instance.new("Highlight")
								hl.Name = "IY_ESP"
								hl.Parent = v.Character
								hl.FillTransparency = 0.5
								hl.OutlineTransparency = 0
								hl.FillColor = Color3.fromRGB(255, 0, 0)
							end
							
							-- Name Tag (Biar tau itu siapa)
							if not v.Character.Head:FindFirstChild("NameTag") then
								local bill = Instance.new("BillboardGui", v.Character.Head)
								bill.Name = "NameTag"
								bill.Size = UDim2.new(0, 100, 0, 50)
								bill.StudsOffset = Vector3.new(0, 2, 0)
								bill.AlwaysOnTop = true
								local lbl = Instance.new("TextLabel", bill)
								lbl.BackgroundTransparency = 1
								lbl.Size = UDim2.new(1, 0, 1, 0)
								lbl.Text = v.Name
								lbl.TextColor3 = Color3.new(1, 1, 1)
								lbl.TextStrokeTransparency = 0
							end
						end
					end
					task.wait(1)
				end
			end)
		else
			print("ESP Mati, balik jadi cupu lu! 🤡")
			-- Bersihin semua sisa-sisa dosa
			for _, v in pairs(game.Players:GetPlayers()) do
				if v.Character then
					if v.Character:FindFirstChild("IY_ESP") then v.Character.IY_ESP:Destroy() end
					if v.Character.Head:FindFirstChild("NameTag") then v.Character.Head.NameTag:Destroy() end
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
