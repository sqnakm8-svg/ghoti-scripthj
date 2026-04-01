--[[
    Script: Qouti Premium Hub
    Description: Special for Timebomb Map
    Created by: Qouti (قوطي)
]]

-- تحميل مكتبة الواجهات (تأكد أن الإنترنت شغال في الهاك)
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/bloodball/-back-ups-for-libs/main/wall%20v3"))()

-- إنشاء النافذة الرئيسية
local Window = Library:CreateWindow("قوطي هاب | Timebomb")

-- قسم التحكم باللاعبين
local Folder = Window:CreateFolder("التحكم بالناس")

local selectedPlayer = ""

Folder:Box("اسم اللاعب","string",function(value)
    selectedPlayer = value
end)

Folder:Button("قتل اللاعب",function()
    local p = game.Players:FindFirstChild(selectedPlayer)
    if p and p.Character then
        p.Character:BreakJoints()
    end
end)

Folder:Button("تجميد اللاعب",function()
    local p = game.Players:FindFirstChild(selectedPlayer)
    if p and p.Character then
        p.Character.HumanoidRootPart.Anchored = true
    end
end)

Folder:Button("طرد (Kick)",function()
    local p = game.Players:FindFirstChild(selectedPlayer)
    if p then
        p:Kick("تم الطرد بواسطة قوطي")
    end
end)

-- قسم ميزات خاصة بـ Timebomb
local Extra = Window:CreateFolder("ميزات الماب")

Extra:Button("طيران (Fly)",function()
    -- تفعيل ميزة الطيران
    loadstring(game:HttpGet("https://raw.githubusercontent.com/XNEOFF/FlyGuiV3/main/FlyGuiV3.lua"))()
end)

Extra:Button("سرعة خيالية",function()
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 100
end)

-- قسم الحقوق
local Credits = Window:CreateFolder("الحقوق")
Credits:Label("السكربت مجاني لعيون قوطي", {
    TextSize = 15,
    TextColor = Color3.fromRGB(255, 255, 0),
    BgColor = Color3.fromRGB(0, 0, 0)
})

print("تم تشغيل سكربت قوطي بنجاح!")
