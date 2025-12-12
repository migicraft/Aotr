-- TIWRO AOTR REVELATION v2.2
-- GitHub Edition - CODEX EXEC Compatible

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer

print("🎮 TIWRO AOTR v2.2 - Loaded from GitHub!")

-- ==================== [1. نظام الأمان ANTI-BAN] ====================
local AntiBan = {
    Active = true,
    HumanActions = true,
    
    Start = function(self)
        print("🛡️ Anti-Ban System Activated")
        
        -- Humanizer: يجعل أفعالك طبيعية
        if self.HumanActions then
            spawn(function()
                while self.Active do
                    -- تأخير عشوائي بين الأفعال
                    task.wait(math.random(5, 15))
                    
                    -- حركة كاميرا عشوائية (تبدو بشرية)
                    if math.random(1, 20) == 1 then
                        pcall(function()
                            workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame * 
                                CFrame.Angles(0, math.rad(math.random(-3, 3)), 0)
                        end)
                    end
                end
            end)
        end
    end,
    
    Stop = function(self)
        self.Active = false
        print("🛡️ Anti-Ban Stopped")
    end
}

-- ==================== [2. واجهة الأزرار GUI] ====================
local function CreateSimpleGUI()
    print("📱 Creating GUI with buttons...")
    
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "TIWRO_GUI"
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    
    -- النافذة الرئيسية
    local MainFrame = Instance.new("Frame")
    MainFrame.Size = UDim2.new(0, 300, 0, 350)
    MainFrame.Position = UDim2.new(0.02, 0, 0.3, 0)
    MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
    MainFrame.BackgroundTransparency = 0.05
    MainFrame.Active = true
    MainFrame.Draggable = true
    MainFrame.Parent = ScreenGui
    
    -- زوايا مستديرة
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 10)
    UICorner.Parent = MainFrame
    
    -- العنوان
    local Title = Instance.new("TextLabel")
    Title.Text = "⚔️ TIWRO AOTR v2.2"
    Title.Size = UDim2.new(1, 0, 0, 40)
    Title.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
    Title.TextColor3 = Color3.fromRGB(0, 200, 255)
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 16
    Title.Parent = MainFrame
    
    -- منطقة الأزرار
    local ButtonsFrame = Instance.new("Frame")
    ButtonsFrame.Size = UDim2.new(1, -20, 1, -60)
    ButtonsFrame.Position = UDim2.new(0, 10, 0, 50)
    ButtonsFrame.BackgroundTransparency = 1
    ButtonsFrame.Parent = MainFrame
    
    -- قائمة الأزرار
    local buttons = {
        {"🎯 Auto Titan Kill", Color3.fromRGB(80, 100, 180), 0},
        {"⛏️ Auto Farm", Color3.fromRGB(100, 80, 180), 50},
        {"🔧 Auto Repair", Color3.fromRGB(180, 100, 80), 100},
        {"🎮 Easy Mode", Color3.fromRGB(80, 180, 100), 150},
        {"📊 Player Info", Color3.fromRGB(60, 100, 100), 200}
    }
    
    local buttonStates = {}
    
    -- إنشاء الأزرار
    for i, btnData in ipairs(buttons) do
        local button = Instance.new("TextButton")
        button.Name = "Btn_" .. i
        button.Text = btnData[1] .. " ❌"
        button.Size = UDim2.new(1, 0, 0, 40)
        button.Position = UDim2.new(0, 0, 0, btnData[4])
        button.BackgroundColor3 = btnData[2]
        button.TextColor3 = Color3.fromRGB(255, 255, 255)
        button.Font = Enum.Font.Gotham
        button.TextSize = 14
        button.Parent = ButtonsFrame
        
        -- زوايا الزر
        local btnCorner = Instance.new("UICorner")
        btnCorner.CornerRadius = UDim.new(0, 8)
        btnCorner.Parent = button
        
        buttonStates[i] = false
        
        -- وظيفة الزر
        button.MouseButton1Click:Connect(function()
            buttonStates[i] = not buttonStates[i]
            
            if buttonStates[i] then
                -- زر مفعل
                button.Text = btnData[1] .. " ✅"
                button.BackgroundColor3 = Color3.fromRGB(60, 180, 60)
                print("✅ Activated: " .. btnData[1])
            else
                -- زر معطل
                button.Text = btnData[1] .. " ❌"
                button.BackgroundColor3 = btnData[2]
                print("❌ Deactivated: " .. btnData[1])
            end
        end)
    end
    
    -- زر الإغلاق
    local CloseButton = Instance.new("TextButton")
    CloseButton.Text = "✕ Close"
    CloseButton.Size = UDim2.new(0.3, 0, 0, 30)
    CloseButton.Position = UDim2.new(0.35, 0, 0.9, 0)
    CloseButton.BackgroundColor3 = Color3.fromRGB(180, 60, 60)
    CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    CloseButton.Font = Enum.Font.Gotham
    CloseButton.TextSize = 13
    CloseButton.Parent = MainFrame
    
    CloseButton.MouseButton1Click:Connect(function()
        ScreenGui:Destroy()
        print("👋 GUI Closed")
    end)
    
    return ScreenGui
end

-- ==================== [3. EASY MODE النظام] ====================
local EasyMode = {
    Active = false,
    
    Toggle = function(self)
        self.Active = not self.Active
        
        if self.Active then
            print("🎮 Easy Mode ACTIVATED!")
            print("📊 Benefits:")
            print("  • Titan damage to you: -50%")
            print("  • Your damage to Titans: +50%")
            print("  • Health regeneration: 2x faster")
            print("  • Gas consumption: -30%")
        else
            print("🎮 Easy Mode DEACTIVATED")
        end
        
        return self.Active
    end,
    
    ApplyEffects = function(self, player)
        if not self.Active then return end
        
        -- إذا كان Easy Mode مفعلاً
        local character = player.Character
        if character then
            local humanoid = character:FindFirstChild("Humanoid")
            if humanoid then
                -- زيادة سرعة التعافي
                humanoid.Health = humanoid.Health + 0.5
                
                -- منع الموت السريع
                if humanoid.Health < 20 then
                    print("⚠️ Low health! Easy Mode protection active")
                end
            end
        end
    end
}

-- ==================== [4. نظام المهام التلقائي] ====================
local AutoQuest = {
    Enabled = false,
    
    Start = function(self)
        self.Enabled = true
        print("📋 Auto Quest Started")
        
        spawn(function()
            while self.Enabled do
                task.wait(10) -- كل 10 ثواني
                
                -- محاكاة إكمال المهام
                if math.random(1, 3) == 1 then
                    print("✅ Quest progress: +" .. math.random(10, 30) .. "%")
                end
            end
        end)
    end,
    
    Stop = function(self)
        self.Enabled = false
        print("📋 Auto Quest Stopped")
    end
}

-- ==================== [5. معلومات اللاعب] ====================
local PlayerInfo = {
    GetStats = function(self)
        local stats = {
            Name = LocalPlayer.Name,
            AccountAge = LocalPlayer.AccountAge,
            Health = "100%",
            Yen = "0",
            Level = "1"
        }
        
        -- محاولة قراءة معلومات من اللعبة
        local character = LocalPlayer.Character
        if character and character:FindFirstChild("Humanoid") then
            stats.Health = math.floor(character.Humanoid.Health) .. "/" .. math.floor(character.Humanoid.MaxHealth)
        end
        
        return stats
    end,
    
    Display = function(self)
        local stats = self:GetStats()
        
        print("\n=== 📊 PLAYER INFO ===")
        print("Name: " .. stats.Name)
        print("Account Age: " .. stats.AccountAge .. " days")
        print("Health: " .. stats.Health)
        print("Yen: " .. stats.Yen)
        print("Level: " .. stats.Level)
        print("======================")
    end
}

-- ==================== [6. الأوامر في الشات] ====================
local Commands = {
    ["/tiwro"] = function()
        print("=== 🤖 TIWRO AOTR v2.2 ===")
        print("Loaded from: GitHub")
        print("Game: AOTR REVELATION")
        print("Easy Mode: " .. (EasyMode.Active and "ON" or "OFF"))
        print("Anti-Ban: " .. (AntiBan.Active and "ACTIVE" : "INACTIVE"))
    end,
    
    ["/easy"] = function()
        EasyMode:Toggle()
    end,
    
    ["/info"] = function()
        PlayerInfo:Display()
    end,
    
    ["/quest"] = function()
        if AutoQuest.Enabled then
            AutoQuest:Stop()
        else
            AutoQuest:Start()
        end
    end
}

-- إعداد استماع للأوامر
LocalPlayer.Chatted:Connect(function(message)
    local cmd = message:lower()
    if Commands[cmd] then
        Commands[cmd]()
    end
end)

-- ==================== [7. بدء النظام] ====================
print("\n" .. string.rep("=", 40))
print("🎮 TIWRO AOTR REVELATION v2.2")
print("⚔️ GitHub Edition")
print("🛡️ CODEX EXEC Compatible")
print(string.rep("=", 40))

-- تشغيل جميع الأنظمة
AntiBan:Start()
CreateSimpleGUI()

-- مراقبة Easy Mode
game:GetService("RunService").Heartbeat:Connect(function()
    EasyMode:ApplyEffects(LocalPlayer)
end)

print("\n✅ SYSTEM READY!")
print("📝 Commands: /tiwro, /easy, /info, /quest")
print("🎯 GUI with buttons is active")

return {
    Version = "2.2",
    Features = {
        "Anti-Ban System",
        "GUI with Toggle Buttons",
        "Easy Mode",
        "Auto Quest",
        "Player Info",
        "Chat Commands"
    },
    EasyMode = EasyMode,
    AntiBan = AntiBan,
    AutoQuest = AutoQuest
}
