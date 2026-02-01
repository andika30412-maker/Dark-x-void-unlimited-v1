-- ############################################
-- ⚡ DARK X BUILDER v1.0 - SCRIPT TEMPLATE
-- 🛠️ BUAT SCRIPT SENDIRI | UPDATE REAL-TIME
-- 🔑 KEY SYSTEM: CUSTOMIZABLE
-- ############################################

if not game:IsLoaded() then game.Loaded:Wait() end

-- ========================
-- 1. LOAD UI LIBRARY (PILIH SALAH SATU)
-- ========================
local UI_Library
local success, err = pcall(function()
    -- OPTION A: OCEAN (Modern)
    UI_Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/ElPumpo/Ocean-Library/main/Source.lua"))()
    
    -- OPTION B: KAVO (Stable)
    -- UI_Library = loadstring(game:HttpGet("https://pastebin.com/raw/vff1bQ9F"))()
    
    -- OPTION C: RAYFIELD (Premium Look)
    -- UI_Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/shlexware/Rayfield/main/source.lua"))()
end)

if not success then
    warn("[DARK X] UI Error: "..err)
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "DARK X BUILDER",
        Text = "UI Library Failed - Using Fallback",
        Duration = 5
    })
    -- Fallback ke notification system
    return
end

-- ========================
-- 2. BUAT WINDOW UTAMA
-- ========================
local Window = UI_Library:CreateWindow({
    Name = "⚡ DARK X BUILDER v1.0",
    Theme = "Dark",
    Size = UDim2.new(0, 500, 0, 450),
    Position = UDim2.new(0.5, -250, 0.5, -225)
})

-- ========================
-- 3. GUI CONTROL SYSTEM
-- ========================
local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 30)
TopBar.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
TopBar.BorderSizePixel = 0
TopBar.Parent = Window.Main

-- DRAG FUNCTION
local dragging, dragInput, dragStart, startPos
TopBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Window.Main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        Window.Main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

-- CONTROL BUTTONS
local function CreateControlBtn(text, position, color, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 30, 0, 30)
    btn.Position = position
    btn.Text = text
    btn.TextColor3 = color
    btn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    btn.BorderSizePixel = 0
    btn.Parent = TopBar
    btn.MouseButton1Click:Connect(callback)
    return btn
end

CreateControlBtn("X", UDim2.new(1, -30, 0, 0), Color3.fromRGB(255, 60, 60), function()
    Window.Main.Visible = false
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "DARK X",
        Text = "GUI Hidden | Press [F4] to show",
        Duration = 3
    })
end)

CreateControlBtn("-", UDim2.new(1, -60, 0, 0), Color3.fromRGB(255, 255, 100), function()
    Window.Main.Size = UDim2.new(0, 500, 0, 30) -- Minimize
end)

CreateControlBtn("□", UDim2.new(1, -90, 0, 0), Color3.fromRGB(100, 255, 100), function()
    Window.Main.Size = UDim2.new(0, 500, 0, 450) -- Restore
end)

-- TOGGLE KEY: F4
game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.F4 then
        Window.Main.Visible = not Window.Main.Visible
    end
end)

-- ========================
-- 4. KEY SYSTEM (CUSTOMIZABLE)
-- ========================
local KeyTab = Window:CreateTab({Name = "🔐 KEY SYSTEM"})
local KeySection = KeyTab:CreateSection({Name = "CUSTOM KEY SETUP", Side = "Left"})

-- GANTI KEY DI SINI
local ValidKeys = {
    ["DARKX-2026"] = {Access = "FULL", Features = "ALL"},
    ["TRIAL-24H"] = {Access = "TRIAL", Features = "BASIC"},
    -- TAMBAH KEY SENDIRI:
    -- ["KEY-KAMU"] = {Access = "FULL", Features = "ALL"},
}

local KeyBox = KeySection:CreateInput({
    Name = "ENTER KEY",
    Placeholder = "Contoh: DARKX-2026",
    Callback = function(input)
        if ValidKeys[input] then
            getgenv().AccessLevel = ValidKeys[input].Access
            UI_Library:Notify("SUCCESS", "Key Valid - Features Unlocked", 5)
            
            -- UNLOCK FITUR SETELAH KEY VALID
            for _, tab in pairs(Window.Tabs) do
                if tab.Name ~= "🔐 KEY SYSTEM" then
                    tab.Visible = true
                end
            end
        else
            game.Players.LocalPlayer:Kick("❌ INVALID KEY | Buat Key Sendiri di Script")
        end
    end
})

-- ========================
-- 5. ARSENAL MODULE (CUSTOMIZABLE)
-- ========================
local ArsenalTab = Window:CreateTab({Name = "🔫 ARSENAL"})
ArsenalTab.Visible = false -- Disembunyiin sampai key valid

local AimSection = ArsenalTab:CreateSection({Name = "AIMBOT SETTINGS", Side = "Left"})

-- AIMBOT TOGGLE
AimSection:CreateToggle({
    Name = "🎯 AIMBOT",
    Callback = function(state)
        getgenv().Aimbot = state
        if state then
            -- TAMBAH KODE AIMBOT MU DI SINI
            print("Aimbot Activated - Add your code here")
        end
    end
})

-- AIMBOT SETTINGS
AimSection:CreateSlider({
    Name = "FOV SIZE",
    Min = 30,
    Max = 300,
    Default = 120,
    Callback = function(value)
        getgenv().AimbotFOV = value
    end
})

-- FLY SYSTEM
local FlySection = ArsenalTab:CreateSection({Name = "FLY SYSTEM", Side = "Right"})

FlySection:CreateToggle({
    Name = "🚀 FLY MODE",
    Callback = function(state)
        getgenv().Flying = state
        if state then
            -- TAMBAH KODE FLY MU DI SINI
            print("Fly Activated - Add movement code here")
        end
    end
})

FlySection:CreateSlider({
    Name = "FLY SPEED",
    Min = 50,
    Max = 300,
    Default = 100,
    Callback = function(value)
        getgenv().FlySpeed = value
    end
})

-- ========================
-- 6. BLOX FRUITS MODULE
-- ========================
local BloxTab = Window:CreateTab({Name = "🍊 BLOX FRUITS"})
BloxTab.Visible = false

local FarmSection = BloxTab:CreateSection({Name = "AUTO FARM", Side = "Left"})

FarmSection:CreateToggle({
    Name = "🤖 AUTO FARM",
    Callback = function(state)
        getgenv().AutoFarm = state
        while getgenv().AutoFarm do
            -- TAMBAH KODE AUTO FARM MU DI SINI
            task.wait(1)
            print("Auto Farming... - Add your farm code")
        end
    end
})

-- ========================
-- 7. UTILITIES
-- ========================
local UtilTab = Window:CreateTab({Name = "⚙️ UTILITIES"})
UtilTab.Visible = false

local VisualSection = UtilTab:CreateSection({Name = "VISUAL", Side = "Left"})

VisualSection:CreateToggle({
    Name = "👁️ ESP",
    Callback = function(state)
        getgenv().ESP = state
        if state then
            -- TAMBAH KODE ESP MU DI SINI
            print("ESP Activated - Add drawing code")
        end
    end
})

-- ========================
-- 8. SCRIPT BUILDER TOOLS
-- ========================
local BuildTab = Window:CreateTab({Name = "🛠️ SCRIPT BUILDER"})
local CodeSection = BuildTab:CreateSection({Name = "CODE GENERATOR", Side = "Left"})

-- GENERATE BASIC SCRIPT
CodeSection:CreateButton({
    Name = "🔄 GENERATE BLANK SCRIPT",
    Callback = function()
        local blankScript = [[
-- Script Generated by DARK X BUILDER
print("Hello from your custom script!")
        
-- Add your features below:
        
]]
        setclipboard(blankScript)
        UI_Library:Notify("COPIED", "Blank script copied to clipboard", 4)
    end
})

-- EXPORT CURRENT SETTINGS
CodeSection:CreateButton({
    Name = "📋 EXPORT CONFIG",
    Callback = function()
        local config = {
            Aimbot = getgenv().Aimbot or false,
            AimbotFOV = getgenv().AimbotFOV or 120,
            Flying = getgenv().Flying or false,
            FlySpeed = getgenv().FlySpeed or 100,
            AutoFarm = getgenv().AutoFarm or false,
            ESP = getgenv().ESP or false
        }
        
        setclipboard(game:GetService("HttpService"):JSONEncode(config))
        UI_Library:Notify("EXPORTED", "Config copied to clipboard", 4)
    end
})

-- ========================
-- 9. LOAD SCRIPT
-- ========================
UI_Library:Notify("DARK X BUILDER LOADED", "Customize this template and add your own features", 8)

print([[
===========================================
   DARK X BUILDER v1.0 ACTIVATED
   Template Ready for Customization
   How to Customize:
   1. Edit ValidKeys in KEY SYSTEM
   2. Add your code in feature callbacks
   3. Modify UI settings as needed
===========================================
]])
