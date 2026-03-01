local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()

-- إنشاء النافذة الرئيسية (يمكنك تغيير الألوان هنا)
local Window = Library.CreateLib("Fahd Hub | War Tycoon 🎖️", "Ocean")

-- إنشاء الأقسام (Tabs)
local MainTab = Window:NewTab("الرئيسية")
local CombatTab = Window:NewTab("القتال")
local SettingsTab = Window:NewTab("الإعدادات")

-- القسم الأول: التجميع التلقائي (Auto Farm)
local MainSection = MainTab:NewSection("تجميع الأموال تلقائياً")

MainSection:NewToggle("Auto Collect Money", "يجمع الفلوس من الماكينة تلقائياً", function(state)
    _G.AutoCollect = state
    while _G.AutoCollect do
        wait(1)
        -- كود البحث عن زر الجمع في التايكون الخاص بك
        pcall(function()
            local tycoon = game:GetService("Workspace").Tycoons:FindFirstChild(game.Players.LocalPlayer.Team.Name)
            if tycoon and tycoon:FindFirstChild("Essentials") and tycoon.Essentials:FindFirstChild("Collector") then
                firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, tycoon.Essentials.Collector.Handle, 0)
                firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, tycoon.Essentials.Collector.Handle, 1)
            end
        end)
    end
end)

-- القسم الثاني: القتال (Combat)
local CombatSection = CombatTab:NewSection("ميزات القتال")

CombatSection:NewSlider("السرعة (WalkSpeed)", "تغيير سرعة اللاعب", 250, 16, function(s)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = s
end)

CombatSection:NewButton("Infinite Ammo (رصاص لا نهائي)", function()
    -- ملاحظة: هذا الكود يعمل على أغلب أسلحة الماب البرمجية
    for i,v in pairs(game:GetService("Players").LocalPlayer.Character:GetChildren()) do
        if v:IsA("Tool") and v:FindFirstChild("Ammo") then
            v.Ammo.Value = 999
        end
    end
end)

-- القسم الثالث: الحقوق والإعدادات
local CreditsSection = SettingsTab:NewSection("الحقوق")

CreditsSection:NewLabel("تم البرمجة بواسطة: فهد (Fahd)")

SettingsTab:NewKeybind("إخفاء/إظهار القائمة", "اضغط الزر لإخفاء الواجهة", Enum.KeyCode.RightControl, function()
	Library:ToggleUI()
end)

-- ميزة التصغير موجودة تلقائياً في هذه المكتبة (زر التصغير بجانب العنوان)
