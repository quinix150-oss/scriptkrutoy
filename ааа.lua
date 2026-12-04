-- 😂 Безопасный прикол: имитация зависания Roblox на 10 секунд
local sg = Instance.new("ScreenGui", game:GetService("CoreGui"))
sg.Name = "FakeHang"
sg.DisplayOrder = 999
sg.IgnoreGuiInset = true

local f = Instance.new("Frame", sg)
f.Size = UDim2.new(1, 0, 1, 0)
f.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
f.BackgroundTransparency = 0
f.BorderSizePixel = 0

-- Лёгкая тряска «зависшего» окна
local shake = Instance.new("Frame", f)
shake.Size = UDim2.new(0, 380, 0, 160)
shake.Position = UDim2.new(0.5, -190, 0.5, -80)
shake.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
shake.BorderSizePixel = 0
Instance.new("UICorner", shake).CornerRadius = UDim.new(0, 8)
local stroke = Instance.new("UIStroke", shake)
stroke.Color = Color3.fromRGB(60, 60, 60)
stroke.Thickness = 1

local title = Instance.new("TextLabel", shake)
title.Size = UDim2.new(1, -20, 0, 28)
title.Position = UDim2.new(0, 10, 0, 10)
title.BackgroundTransparency = 1
title.Text = "Roblox"
title.TextColor3 = Color3.fromRGB(200, 200, 200)
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = shake

local msg = Instance.new("TextLabel", shake)
msg.Size = UDim2.new(1, -20, 0, 40)
msg.Position = UDim2.new(0, 10, 0, 50)
msg.BackgroundTransparency = 1
msg.Text = "Программа не отвечает..."
msg.TextColor3 = Color3.fromRGB(230, 230, 230)
msg.Font = Enum.Font.GothamMedium
msg.TextSize = 14
msg.TextXAlignment = Enum.TextXAlignment.Left
msg.Parent = shake

-- Кнопки как в винде
local function makeBtn(text, x)
    local b = Instance.new("TextButton", shake)
    b.Size = UDim2.new(0, 100, 0, 30)
    b.Position = UDim2.new(0, x, 1, -45)
    b.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
    b.BorderSizePixel = 0
    b.Text = text
    b.TextColor3 = Color3.fromRGB(220, 220, 220)
    b.Font = Enum.Font.Gotham
    b.TextSize = 13
    b.AutoButtonColor = false
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 4)
    return b
end
makeBtn("Закрыть программу", 150)
makeBtn("Подождать", 260)

-- Спиннер загрузки
local spin = Instance.new("TextLabel", shake)
spin.Size = UDim2.new(0, 30, 0, 30)
spin.Position = UDim2.new(1, -40, 0, 10)
spin.BackgroundTransparency = 1
spin.Text = "◌"
spin.TextColor3 = Color3.fromRGB(150, 150, 150)
spin.Font = Enum.Font.GothamBold
spin.TextSize = 22
spin.Parent = shake

task.spawn(function()
    local frames = {"◌", "◍", "◎", "●", "◎", "◍"}
    local i = 1
    while sg.Parent do
        spin.Text = frames[i]
        i = i % #frames + 1
        task.wait(0.15)
    end
end)

-- Лёгкая тряска (без резких движений)
task.spawn(function()
    local basePos = shake.Position
    while sg.Parent do
        shake.Position = basePos + UDim2.new(0, math.random(-2, 2), 0, math.random(-2, 2))
        task.wait(0.08)
    end
end)

-- Курсор «занят» — меняем иконку мыши (если поддерживается)
pcall(function()
    local UIS = game:GetService("UserInputService")
    UIS.MouseIconEnabled = true
end)

-- Через 10 секунд всё исчезает
task.spawn(function()
    task.wait(10)
    sg:Destroy()
end)
