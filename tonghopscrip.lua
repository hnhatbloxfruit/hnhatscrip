-- HNMOD MENU - LOCAL SCRIPT

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")
local TweenService = game:GetService("TweenService")
local MarketplaceService = game:GetService("MarketplaceService")
local TeleportService = game:GetService("TeleportService")

local player = Players.LocalPlayer

-- XÓA GUI CŨ
local old = player.PlayerGui:FindFirstChild("AnimeMenu")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "AnimeMenu"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local avatarId = "rbxassetid://124124322045606"

local colors = {
    Color3.fromRGB(255, 0, 80),
    Color3.fromRGB(255, 130, 0),
    Color3.fromRGB(255, 230, 0),
    Color3.fromRGB(0, 255, 100),
    Color3.fromRGB(0, 180, 255),
    Color3.fromRGB(100, 0, 255),
    Color3.fromRGB(255, 0, 220)
}

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

local function clampText(obj, maxSize)
    local c = Instance.new("UITextSizeConstraint")
    c.MaxTextSize = maxSize
    c.MinTextSize = 9
    c.Parent = obj
end

-- HIỆU ỨNG SÁNG (VIỀN HỒNG NHẤP NHÁY)
local function addGlow(obj)
    local st = Instance.new("UIStroke")
    st.Thickness = 2
    st.Color = Color3.fromRGB(255, 0, 140)
    st.Transparency = 0.2
    st.Parent = obj
    TweenService:Create(st,
        TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
        {Transparency = 0.8}):Play()
    return st
end

-- AVATAR FLOATING
local avatar = Instance.new("ImageButton")
avatar.Size = UDim2.fromOffset(58, 58)
avatar.Position = UDim2.new(0, 25, 0.4, 0)
avatar.BackgroundColor3 = Color3.fromRGB(12, 12, 14)
avatar.BackgroundTransparency = 0.35
avatar.Image = avatarId
avatar.AutoButtonColor = false
avatar.Parent = gui
corner(avatar, 12)

local avatarStroke = Instance.new("UIStroke")
avatarStroke.Thickness = 2
avatarStroke.Parent = avatar

-- MAIN MENU
local menu = Instance.new("Frame")
menu.Size = UDim2.fromOffset(540, 350)
menu.Position = UDim2.new(0.5, -270, 0.5, -175)
menu.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
menu.ClipsDescendants = true
menu.Visible = false
menu.Parent = gui
corner(menu, 12)

local menuStroke = Instance.new("UIStroke")
menuStroke.Thickness = 2
menuStroke.Parent = menu

-- NỀN VŨ TRỤ (XANH - ĐEN)
local menuGradient = Instance.new("UIGradient")
menuGradient.Rotation = 60
menuGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(28, 6, 48)),
    ColorSequenceKeypoint.new(0.6, Color3.fromRGB(10, 4, 22)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(4, 2, 10))
})
menuGradient.Parent = menu

-- NỀN VŨ TRỤ ĐỘNG
local BG_IMAGE_ID = ""
local BG_VIDEO_ID = ""

local bgLayer = Instance.new("Frame")
bgLayer.Name = "BG"
bgLayer.Size = UDim2.fromScale(1, 1)
bgLayer.BackgroundTransparency = 1
bgLayer.BorderSizePixel = 0
bgLayer.ClipsDescendants = true
bgLayer.ZIndex = 0
bgLayer.Parent = menu
corner(bgLayer, 12)

if BG_VIDEO_ID ~= "" or BG_IMAGE_ID ~= "" then
    if BG_VIDEO_ID ~= "" then
        local v = Instance.new("VideoFrame")
        v.Size = UDim2.fromScale(1, 1)
        v.BackgroundTransparency = 1
        v.Video = "rbxassetid://" .. BG_VIDEO_ID
        v.Looped = true
        v.Volume = 0
        v.Parent = bgLayer
        v:Play()
    else
        local img = Instance.new("ImageLabel")
        img.Size = UDim2.fromScale(1, 1)
        img.BackgroundTransparency = 1
        img.Image = "rbxassetid://" .. BG_IMAGE_ID
        img.ScaleType = Enum.ScaleType.Crop
        img.Parent = bgLayer
    end

    local shade = Instance.new("Frame")
    shade.Size = UDim2.fromScale(1, 1)
    shade.BackgroundColor3 = Color3.new(0, 0, 0)
    shade.BackgroundTransparency = 0.45
    shade.BorderSizePixel = 0
    shade.Parent = bgLayer
else
    local function nebula(color, size, x1, y1, x2, y2, time)
        local n = Instance.new("Frame")
        n.AnchorPoint = Vector2.new(0.5, 0.5)
        n.Size = UDim2.fromOffset(size, size)
        n.Position = UDim2.fromScale(x1, y1)
        n.BackgroundTransparency = 1
        n.Parent = bgLayer

        for _, r in ipairs({1, 0.75, 0.5, 0.28}) do
            local c = Instance.new("Frame")
            c.AnchorPoint = Vector2.new(0.5, 0.5)
            c.Position = UDim2.fromScale(0.5, 0.5)
            c.Size = UDim2.fromScale(r, r)
            c.BackgroundColor3 = color
            c.BackgroundTransparency = 0.93
            c.BorderSizePixel = 0
            c.Parent = n
            local cc = Instance.new("UICorner")
            cc.CornerRadius = UDim.new(1, 0)
            cc.Parent = c
        end

        TweenService:Create(n,
            TweenInfo.new(time, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
            {Position = UDim2.fromScale(x2, y2)}):Play()
    end

    nebula(Color3.fromRGB(255, 0, 130), 320, 0.2, 0.3, 0.45, 0.6, 9)
    nebula(Color3.fromRGB(150, 0, 255), 280, 0.8, 0.7, 0.55, 0.35, 11)
    nebula(Color3.fromRGB(0, 200, 255), 220, 0.6, 0.15, 0.3, 0.8, 13)

    local stars = {}
    for i = 1, 70 do
        local layer = (i % 3) + 1
        local f = Instance.new("Frame")
        f.Size = UDim2.fromOffset(layer, layer)
        f.BackgroundColor3 = Color3.fromRGB(220, 230, 255)
        f.BorderSizePixel = 0
        f.Parent = bgLayer

        stars[i] = {
            f = f,
            x = math.random(),
            y = math.random(),
            speed = layer * 0.02,
            base = 0.75 - layer * 0.15,
            phase = math.random() * 6
        }
    end

    task.spawn(function()
        while gui.Parent do
            local dt = task.wait()
            local now = os.clock()

            for _, st in ipairs(stars) do
                st.x -= st.speed * dt
                if st.x < 0 then
                    st.x += 1
                    st.y = math.random()
                end

                st.f.Position = UDim2.fromScale(st.x, st.y)
                st.f.BackgroundTransparency = math.clamp(
                    st.base + 0.25 * math.sin(now * 2 + st.phase), 0, 1)
            end
        end
    end)

    task.spawn(function()
        while gui.Parent do
            task.wait(math.random(3, 7))

            if menu.Visible then
                local x = math.random() * 0.5 + 0.5
                local y = math.random() * 0.3

                local m = Instance.new("Frame")
                m.AnchorPoint = Vector2.new(0.5, 0.5)
                m.Size = UDim2.fromOffset(50, 2)
                m.Rotation = 150
                m.Position = UDim2.fromScale(x, y)
                m.BackgroundColor3 = Color3.new(1, 1, 1)
                m.BorderSizePixel = 0
                m.Parent = bgLayer

                local g = Instance.new("UIGradient")
                g.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(1, 0)
                })
                g.Parent = m

                local tw = TweenService:Create(m,
                    TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
                    {Position = UDim2.fromScale(x - 0.5, y + 0.4)})
                tw:Play()
                tw.Completed:Connect(function() m:Destroy() end)
            end
        end
    end)
end

-- HEADER
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 58)
header.BackgroundColor3 = Color3.fromRGB(12, 12, 14)
header.BackgroundTransparency = 0.35
header.ClipsDescendants = true
header.Parent = menu
corner(header, 12)

local headerAvatar = Instance.new("ImageLabel")
headerAvatar.Size = UDim2.fromOffset(40, 40)
headerAvatar.Position = UDim2.fromOffset(10, 9)
headerAvatar.BackgroundTransparency = 1
headerAvatar.Image = avatarId
headerAvatar.Parent = header
corner(headerAvatar, 9)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -200, 1, 0)
title.Position = UDim2.fromOffset(60, 0)
title.BackgroundTransparency = 1
title.Text = "hnmod"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 19
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header
clampText(title, 19)

-- BADGE ADMIN TRÊN HEADER
local adminHeader = Instance.new("Frame")
adminHeader.Size = UDim2.fromOffset(120, 24)
adminHeader.Position = UDim2.new(1, -178, 0, 17)
adminHeader.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
adminHeader.BorderSizePixel = 0
adminHeader.Parent = header
corner(adminHeader, 6)

local adminHeaderGrad = Instance.new("UIGradient")
adminHeaderGrad.Rotation = 90
adminHeaderGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 230, 80)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 160, 0))
})
adminHeaderGrad.Parent = adminHeader

local adminHeaderText = Instance.new("TextLabel")
adminHeaderText.Size = UDim2.fromScale(1, 1)
adminHeaderText.BackgroundTransparency = 1
adminHeaderText.Text = "⚡ ADMIN: hnhat"
adminHeaderText.TextColor3 = Color3.fromRGB(30, 20, 0)
adminHeaderText.TextSize = 11
adminHeaderText.Font = Enum.Font.GothamBold
adminHeaderText.TextXAlignment = Enum.TextXAlignment.Center
adminHeaderText.TextYAlignment = Enum.TextYAlignment.Center
adminHeaderText.Parent = adminHeader
clampText(adminHeaderText, 11)

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(38, 38)
close.Position = UDim2.new(1, -48, 0, 10)
close.BackgroundColor3 = Color3.fromRGB(36, 18, 56)
close.BackgroundTransparency = 0.35
close.Text = "×"
close.TextColor3 = Color3.new(1, 1, 1)
close.TextSize = 25
close.Parent = header
corner(close, 8)

-- SIDEBAR
local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 150, 1, -68)
sidebar.Position = UDim2.fromOffset(8, 64)
sidebar.BackgroundTransparency = 1
sidebar.ClipsDescendants = true
sidebar.Parent = menu

local function makeButton(text, icon, y)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 52)
    b.Position = UDim2.fromOffset(0, y)
    b.BackgroundColor3 = Color3.fromRGB(12, 12, 14)
    b.BackgroundTransparency = 0.35
    b.Text = icon .. "   " .. text
    b.TextColor3 = Color3.fromRGB(225, 225, 230)
    b.TextSize = 14
    b.Font = Enum.Font.GothamMedium
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.ClipsDescendants = true
    b.Parent = sidebar
    corner(b, 8)
    clampText(b, 14)

    local p = Instance.new("UIPadding")
    p.PaddingLeft = UDim.new(0, 14)
    p.Parent = b

    local stroke = Instance.new("UIStroke")
    stroke.Thickness = 1
    stroke.Color = Color3.fromRGB(70, 70, 85)
    stroke.Transparency = 0.4
    stroke.Parent = b

    local grad = Instance.new("UIGradient")
    grad.Rotation = 0
    grad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(70, 55, 110)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(45, 35, 75))
    })
    grad.Parent = b

    local accent = Instance.new("Frame")
    accent.Name = "Accent"
    accent.Size = UDim2.fromOffset(3, 26)
    accent.Position = UDim2.fromOffset(0, 13)
    accent.BackgroundColor3 = Color3.fromRGB(255, 0, 140)
    accent.BorderSizePixel = 0
    accent.Visible = false
    accent.Parent = b
    corner(accent, 2)
    addGlow(b)

    return b
end

local homeButton = makeButton("Home", "⌂", 5)
local aboutButton = makeButton("Về Hub", "ⓘ", 65)
local fruitButton = makeButton("Blox Fruit", "■", 125)
local otherButton = makeButton("Khác", "✦", 185)

local function setNavActive(b, on)
    b.BackgroundColor3 = on and Color3.fromRGB(130, 50, 200) or Color3.fromRGB(60, 48, 95)
    b.BackgroundTransparency = on and 0 or 0.1
    b.TextColor3 = Color3.new(1, 1, 1)
    local grad = b:FindFirstChildOfClass("UIGradient")
    if grad then grad.Enabled = not on end
    local accent = b:FindFirstChild("Accent")
    if accent then accent.Visible = false end
end

-- CONTENT
local content = Instance.new("Frame")
content.Size = UDim2.new(1, -170, 1, -72)
content.Position = UDim2.fromOffset(162, 64)
content.BackgroundTransparency = 1
content.ClipsDescendants = true
content.Parent = menu

-- ============================================================
-- HOME: THÔNG TIN NHÂN VẬT
-- ============================================================
local homePage = Instance.new("ScrollingFrame")
homePage.Name = "HomePage"
homePage.Size = UDim2.fromScale(1, 1)
homePage.BackgroundTransparency = 1
homePage.BorderSizePixel = 0
homePage.ScrollBarThickness = 4
homePage.ScrollBarImageColor3 = Color3.fromRGB(130, 130, 140)
homePage.CanvasSize = UDim2.fromOffset(0, 560)
homePage.ClipsDescendants = true
homePage.Parent = content

local function homeCard(parent, x, y, w, h)
    local c = Instance.new("Frame")
    c.Position = UDim2.new(x, 0, 0, y)
    c.Size = UDim2.new(w, -6, 0, h)
    c.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
    c.BackgroundTransparency = 0.35
    c.BorderSizePixel = 0
    c.ClipsDescendants = true
    c.Parent = parent
    corner(c, 12)
    return c
end

local function homeSection(parent, text, y)
    local l = Instance.new("TextLabel")
    l.Position = UDim2.fromOffset(14, y)
    l.Size = UDim2.new(1, -28, 0, 18)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = Color3.fromRGB(150, 150, 155)
    l.TextSize = 10
    l.Font = Enum.Font.GothamBold
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextYAlignment = Enum.TextYAlignment.Center
    l.TextTruncate = Enum.TextTruncate.AtEnd
    l.Parent = parent
    clampText(l, 10)
    return l
end

local function makeField(parent, x, y, w, labelText)
    local holder = Instance.new("Frame")
    holder.Position = UDim2.new(x, 0, 0, y)
    holder.Size = UDim2.new(w, -20, 0, 44)
    holder.BackgroundTransparency = 1
    holder.Parent = parent

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 0, 14)
    lbl.Position = UDim2.fromOffset(0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelText
    lbl.TextColor3 = Color3.fromRGB(150, 150, 160)
    lbl.TextSize = 10
    lbl.Font = Enum.Font.Gotham
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextYAlignment = Enum.TextYAlignment.Top
    lbl.TextTruncate = Enum.TextTruncate.AtEnd
    lbl.Parent = holder
    clampText(lbl, 10)

    local val = Instance.new("TextLabel")
    val.Size = UDim2.new(1, 0, 0, 26)
    val.Position = UDim2.fromOffset(0, 16)
    val.BackgroundTransparency = 1
    val.Text = "--"
    val.TextColor3 = Color3.new(1, 1, 1)
    val.TextSize = 16
    val.Font = Enum.Font.GothamBold
    val.TextXAlignment = Enum.TextXAlignment.Left
    val.TextYAlignment = Enum.TextYAlignment.Top
    val.TextTruncate = Enum.TextTruncate.AtEnd
    val.Parent = holder
    clampText(val, 16)

    return val
end

-- CARD 1: THÔNG TIN TÀI KHOẢN
local accCard = homeCard(homePage, 0, 0, 1, 140)

homeSection(accCard, "THÔNG TIN TÀI KHOẢN", 10)

local accAvatar = Instance.new("ImageLabel")
accAvatar.Size = UDim2.fromOffset(84, 84)
accAvatar.Position = UDim2.new(1, -98, 0, 34)
accAvatar.BackgroundTransparency = 1
accAvatar.Parent = accCard
corner(accAvatar, 10)

accAvatar.Image = "rbxthumb://type=AvatarBust&id=" .. player.UserId .. "&w=420&h=420"

local adminBadge = Instance.new("Frame")
adminBadge.Size = UDim2.fromOffset(96, 20)
adminBadge.Position = UDim2.fromOffset(14, 34)
adminBadge.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
adminBadge.BorderSizePixel = 0
adminBadge.Parent = accCard
corner(adminBadge, 6)

local adminGrad = Instance.new("UIGradient")
adminGrad.Rotation = 90
adminGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 230, 80)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 160, 0))
})
adminGrad.Parent = adminBadge

local adminText = Instance.new("TextLabel")
adminText.Size = UDim2.fromScale(1, 1)
adminText.BackgroundTransparency = 1
adminText.Text = "⚡ ADMIN: hnhat"
adminText.TextColor3 = Color3.fromRGB(30, 20, 0)
adminText.TextSize = 10
adminText.Font = Enum.Font.GothamBold
adminText.TextXAlignment = Enum.TextXAlignment.Center
adminText.TextYAlignment = Enum.TextYAlignment.Center
adminText.Parent = adminBadge
clampText(adminText, 10)

local accName = Instance.new("TextLabel")
accName.Position = UDim2.fromOffset(14, 60)
accName.Size = UDim2.new(1, -120, 0, 26)
accName.BackgroundTransparency = 1
accName.Text = player.DisplayName
accName.TextColor3 = Color3.new(1, 1, 1)
accName.TextSize = 18
accName.Font = Enum.Font.GothamBold
accName.TextXAlignment = Enum.TextXAlignment.Left
accName.TextTruncate = Enum.TextTruncate.AtEnd
accName.Parent = accCard
clampText(accName, 18)

local accUser = Instance.new("TextLabel")
accUser.Position = UDim2.fromOffset(14, 86)
accUser.Size = UDim2.new(1, -120, 0, 18)
accUser.BackgroundTransparency = 1
accUser.Text = "@" .. player.Name
accUser.TextColor3 = Color3.fromRGB(160, 160, 170)
accUser.TextSize = 12
accUser.Font = Enum.Font.Gotham
accUser.TextXAlignment = Enum.TextXAlignment.Left
accUser.TextTruncate = Enum.TextTruncate.AtEnd
accUser.Parent = accCard
clampText(accUser, 12)

local accId = Instance.new("TextLabel")
accId.Position = UDim2.fromOffset(14, 108)
accId.Size = UDim2.new(1, -120, 0, 18)
accId.BackgroundTransparency = 1
accId.Text = "UserID: " .. player.UserId
accId.TextColor3 = Color3.fromRGB(140, 140, 150)
accId.TextSize = 11
accId.Font = Enum.Font.Gotham
accId.TextXAlignment = Enum.TextXAlignment.Left
accId.TextTruncate = Enum.TextTruncate.AtEnd
accId.Parent = accCard
clampText(accId, 11)

-- CARD 2: THÔNG TIN NHÂN VẬT (CHARACTER)
local charCard = homeCard(homePage, 0, 150, 1, 190)

homeSection(charCard, "THÔNG TIN NHÂN VẬT", 10)

local charFields = {}

local function charRow(key, labelText, x, y)
    charFields[key] = makeField(charCard, x, y, 0.5, labelText)
end

charRow("health", "Máu", 0.04, 38)
charRow("maxHealth", "Máu tối đa", 0.55, 38)
charRow("walkspeed", "Tốc độ chạy", 0.04, 88)
charRow("jumppower", "Lực nhảy", 0.55, 88)
charRow("state", "Trạng thái", 0.04, 138)
charRow("team", "Team", 0.55, 138)

-- CARD 3: VỊ TRÍ & MÔI TRƯỜNG
local worldCard = homeCard(homePage, 0, 350, 1, 190)

homeSection(worldCard, "VỊ TRÍ & MÔI TRƯỜNG", 10)

local worldFields = {}
local function worldRow(key, labelText, x, y)
    worldFields[key] = makeField(worldCard, x, y, 0.5, labelText)
end

worldRow("pos", "Tọa độ (X,Y,Z)", 0.04, 38)
worldRow("inventory", "Số item", 0.55, 38)
worldRow("facing", "Hướng nhìn", 0.04, 88)
worldRow("camdist", "Khoảng cách camera", 0.55, 88)
worldRow("posY", "Vị trí Y", 0.04, 138)
worldRow("spawn", "Đã spawn", 0.55, 138)

-- CẬP NHẬT THÔNG TIN NHÂN VẬT
task.spawn(function()
    while homePage.Parent and gui.Parent do
        local char = player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local root = char and char:FindFirstChild("HumanoidRootPart")

        if hum then
            charFields.health.Text = string.format("%d / %d",
                math.floor(hum.Health), math.floor(hum.MaxHealth))
            charFields.maxHealth.Text = tostring(math.floor(hum.MaxHealth))
            charFields.walkspeed.Text = string.format("%.0f", hum.WalkSpeed)
            charFields.jumppower.Text = hum.UseJumpPower
                and string.format("%.0f", hum.JumpPower)
                or string.format("%.0f", hum.JumpHeight)
            charFields.state.Text = hum:GetState().Name
            charFields.team.Text = (player.Team and player.Team.Name) or "Không có"
        else
            charFields.health.Text = "--"
            charFields.maxHealth.Text = "--"
            charFields.walkspeed.Text = "--"
            charFields.jumppower.Text = "--"
            charFields.state.Text = "Chưa spawn"
            charFields.team.Text = (player.Team and player.Team.Name) or "Không có"
        end

        if root then
            local p = root.Position
            worldFields.pos.Text = string.format("%.0f, %.0f, %.0f", p.X, p.Y, p.Z)
            worldFields.posY.Text = string.format("%.0f", p.Y)
            worldFields.spawn.Text = "Có"
            local look = root.CFrame.LookVector
            worldFields.facing.Text = string.format("%.0f, %.0f, %.0f",
                look.X, look.Y, look.Z)
        else
            worldFields.pos.Text = "--"
            worldFields.posY.Text = "--"
            worldFields.spawn.Text = "Không"
            worldFields.facing.Text = "--"
        end

        local inv = char and char:FindFirstChildOfClass("Backpack")
        local tools = 0
        if inv then
            for _, t in ipairs(inv:GetChildren()) do
                if t:IsA("Tool") then tools += 1 end
            end
        end
        if char then
            for _, t in ipairs(char:GetChildren()) do
                if t:IsA("Tool") then tools += 1 end
            end
        end
        worldFields.inventory.Text = tostring(tools)

        local cam = workspace.CurrentCamera
        if cam and root then
            worldFields.camdist.Text = string.format("%.0f",
                (cam.CFrame.Position - root.Position).Magnitude)
        else
            worldFields.camdist.Text = "--"
        end

        task.wait(0.2)
    end
end)

-- LIVE STATS (FPS / PING / PLAYERS / SESSION)
local fpsValue = Instance.new("TextLabel")
local pingValue = Instance.new("TextLabel")
local playerValue = Instance.new("TextLabel")
local sessionValue = Instance.new("TextLabel")

local frames = 0
local lastFPS = os.clock()
local startTime = os.clock()

RunService.RenderStepped:Connect(function()
    frames += 1
    if os.clock() - lastFPS >= 1 then
        fpsValue.Text = frames .. " fps"
        frames = 0
        lastFPS = os.clock()
    end
end)

task.spawn(function()
    while gui.Parent do
        local ping = "--"
        pcall(function()
            ping = math.floor(
                Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
            )
        end)
        pingValue.Text = ping .. " ms"
        playerValue.Text = #Players:GetPlayers() .. "/" .. Players.MaxPlayers
        local elapsed = math.floor(os.clock() - startTime)
        sessionValue.Text = elapsed .. "s"
        task.wait(1)
    end
end)

-- QUÉT THÔNG TIN GAME & SERVER HIỆN TẠI
local cachedGameName

local function getGameName()
    if cachedGameName then return cachedGameName end
    local name = "Unknown Game"
    pcall(function()
        local info = MarketplaceService:GetProductInfo(game.PlaceId)
        if info and info.Name and info.Name ~= "" then
            name = info.Name
        end
    end)
    cachedGameName = name
    return name
end

local function getExecutorName()
    local execName = "Unknown"
    pcall(function()
        if identifyexecutor then
            local n, v = identifyexecutor()
            if n and n ~= "" then
                execName = v and v ~= "" and (tostring(n) .. " " .. tostring(v)) or tostring(n)
            end
        elseif getexecutorname then
            local n = getexecutorname()
            if n and n ~= "" then
                execName = tostring(n)
            end
        end
    end)
    return execName
end

local function getPingText()
    local ping = "--"
    pcall(function()
        ping = tostring(math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())) .. " ms"
    end)
    return ping
end

local function scanCurrentServer()
    local gameName = getGameName()
    local placeId = game.PlaceId
    local universeId = game.GameId
    local jobId = game.JobId ~= "" and tostring(game.JobId) or "Local / Studio"
    local playerCount = #Players:GetPlayers() .. "/" .. Players.MaxPlayers
    local pingText = getPingText()
    local fpsText = (fpsValue.Text ~= "" and fpsValue.Text ~= "--") and fpsValue.Text or "Scanning..."
    local execText = getExecutorName()

    local seaTag = ""
    if string.find(string.lower(gameName), "blox fruit") then
        if placeId == 2753915549 or placeId == 4442272183 or placeId == 7449423635 then
            seaTag = placeId == 2753915549 and " | Sea 1"
                or (placeId == 4442272183 and " | Sea 2" or " | Sea 3")
        end
    end

    return {
        gameDisplay = "Game: " .. gameName .. seaTag,
        placeText = "PlaceID: " .. tostring(placeId),
        universeText = "UniverseID: " .. tostring(universeId),
        jobText = "JobID: " .. jobId,
        playersText = "Players: " .. playerCount,
        perfText = "Ping: " .. pingText .. " | FPS: " .. fpsText,
        execText = "Executor: " .. execText,
        rawSummary = string.format(
            "Game: %s%s\nPlaceID: %s\nUniverseID: %s\nJobID: %s\nPlayers: %s\nPing: %s | FPS: %s\nExecutor: %s",
            gameName, seaTag, tostring(placeId), tostring(universeId), jobId, playerCount, pingText, fpsText, execText
        )
    }
end

-- PAGE SWITCHING + VỀ HUB

local function makeHubCard(name, parent, x, y, w, h)
    local card = Instance.new("Frame")
    card.Name = name
    card.Position = UDim2.new(x, 0, 0, y)
    card.Size = UDim2.new(w, -6, 0, h)
    card.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
    card.BackgroundTransparency = 0.35
    card.BorderSizePixel = 0
    card.ClipsDescendants = true
    card.Parent = parent
    corner(card, 10)
    return card
end

local function makeHubText(parent, text, x, y, w, h, size, color, bold)
    local t = Instance.new("TextLabel")
    t.Position = UDim2.fromOffset(x, y)
    t.Size = UDim2.new(w, -20, 0, h)
    t.BackgroundTransparency = 1
    t.Text = text
    t.TextColor3 = color or Color3.new(1, 1, 1)
    t.TextSize = size
    t.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.TextYAlignment = Enum.TextYAlignment.Top
    t.TextWrapped = true
    t.ClipsDescendants = true
    t.Parent = parent
    clampText(t, size)
    return t
end

local function openExternalLink(labelName, url, statusLabel)
    local opened = false
    local copied = false

    pcall(function()
        if setclipboard then
            setclipboard(url)
            copied = true
        end
    end)

    pcall(function()
        local opener = openUrl or open_url or (syn and syn.open_url)
        if opener then
            opener(url)
            opened = true
        end
    end)

    if statusLabel then
        if opened then
            statusLabel.Text = labelName .. ": Đã mở " .. url
        elseif copied then
            statusLabel.Text = labelName .. ": Đã copy link " .. url
        else
            statusLabel.Text = labelName .. ": " .. url
        end
    end
end

local function createVeHubPage()
    local page = Instance.new("ScrollingFrame")
    page.Name = "OtherPage"
    page.Size = UDim2.fromScale(1, 1)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 4
    page.ScrollBarImageColor3 = Color3.fromRGB(130, 130, 140)
    page.CanvasSize = UDim2.fromOffset(0, 595)
    page.ClipsDescendants = true
    page.Parent = content

    local welcome = makeHubCard("Welcome", page, 0, 0, 0.5, 270)

    makeHubText(welcome, "Chào mừng", 14, 12, 1, 25, 15,
        Color3.new(1, 1, 1), true)

    makeHubText(welcome, "ℹ️", 14, 50, 1, 20, 12)

    makeHubText(welcome, "Chào buổi tối, " .. player.DisplayName,
        14, 80, 1, 30, 11, Color3.fromRGB(180, 180, 190))

    makeHubText(welcome, "ℹ️", 14, 115, 1, 20, 12)

    makeHubText(welcome, "H — script gọn, chạy mượt",
        14, 145, 1, 25, 11, Color3.fromRGB(190, 190, 200))

    makeHubText(welcome, "CÓ GÌ TRONG H?",
        14, 180, 1, 20, 10, Color3.fromRGB(190, 190, 200), true)

    makeHubText(
        welcome,
        "• Script riêng cho từng game\n" ..
        "• Trình phát nhạc + HUD kéo thả\n" ..
        "• Kho script và công cụ hỗ trợ\n" ..
        "• Tối ưu giao diện, dễ sử dụng",
        14, 205, 1, 90, 10, Color3.fromRGB(180, 180, 190)
    )

    local community = makeHubCard("Community", page, 0, 280, 0.5, 135)

    makeHubText(community, "Cộng đồng",
        14, 12, 1, 25, 14, Color3.new(1, 1, 1), true)

    local linkStatus = makeHubText(community, "",
        14, 112, 1, 20, 9, Color3.fromRGB(0, 255, 100))

    local function communityButton(text, y)
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(1, -20, 0, 30)
        b.Position = UDim2.fromOffset(10, y)
        b.BackgroundColor3 = Color3.fromRGB(36, 18, 56)
        b.BackgroundTransparency = 0.35
        b.Text = text
        b.TextColor3 = Color3.new(1, 1, 1)
        b.TextSize = 11
        b.Font = Enum.Font.GothamMedium
        b.ClipsDescendants = true
        b.Parent = community
        corner(b, 7)
        clampText(b, 11)
        return b
    end

    local teleBtn = communityButton("Tele", 42)
    local tiktokBtn = communityButton("TikTok", 77)

    teleBtn.MouseButton1Click:Connect(function()
        openExternalLink("Tele", "https://t.me/nhatnopro091", linkStatus)
    end)

    tiktokBtn.MouseButton1Click:Connect(function()
        openExternalLink("TikTok", "https://www.tiktok.com/@hnhat999", linkStatus)
    end)

    local gameCard = makeHubCard("Game", page, 0.5, 0, 0.5, 490)

    makeHubText(gameCard, "Server Scan",
        14, 10, 1, 22, 14, Color3.new(1, 1, 1), true)

    local lGame = makeHubText(gameCard, "Game: Đang quét...",
        14, 38, 1, 32, 10, Color3.fromRGB(190, 220, 255))

    local lPlace = makeHubText(gameCard, "PlaceID: ...",
        14, 74, 1, 22, 10, Color3.fromRGB(180, 180, 190))

    local lUniverse = makeHubText(gameCard, "UniverseID: ...",
        14, 100, 1, 22, 10, Color3.fromRGB(180, 180, 190))

    local lJob = makeHubText(gameCard, "JobID: ...",
        14, 126, 1, 44, 9, Color3.fromRGB(180, 180, 190))

    local lPlayers = makeHubText(gameCard, "Players: ...",
        14, 174, 1, 22, 10, Color3.fromRGB(180, 180, 190))

    local lPerf = makeHubText(gameCard, "Ping: ... | FPS: ...",
        14, 200, 1, 24, 10, Color3.fromRGB(180, 180, 190))

    local lExec = makeHubText(gameCard, "Executor: ...",
        14, 228, 1, 24, 10, Color3.fromRGB(180, 180, 190))

    local copyBtn = Instance.new("TextButton")
    copyBtn.Size = UDim2.new(1, -24, 0, 28)
    copyBtn.Position = UDim2.fromOffset(12, 260)
    copyBtn.BackgroundColor3 = Color3.fromRGB(36, 18, 56)
    copyBtn.BackgroundTransparency = 0.35
    copyBtn.Text = "Copy Server Info"
    copyBtn.TextColor3 = Color3.new(1, 1, 1)
    copyBtn.TextSize = 10
    copyBtn.Font = Enum.Font.GothamMedium
    copyBtn.ClipsDescendants = true
    copyBtn.Parent = gameCard
    corner(copyBtn, 7)
    clampText(copyBtn, 10)

    local rejoinBtn = Instance.new("TextButton")
    rejoinBtn.Size = UDim2.new(1, -24, 0, 28)
    rejoinBtn.Position = UDim2.fromOffset(12, 294)
    rejoinBtn.BackgroundColor3 = Color3.fromRGB(36, 18, 56)
    rejoinBtn.BackgroundTransparency = 0.35
    rejoinBtn.Text = "Rejoin Server"
    rejoinBtn.TextColor3 = Color3.new(1, 1, 1)
    rejoinBtn.TextSize = 10
    rejoinBtn.Font = Enum.Font.GothamMedium
    rejoinBtn.ClipsDescendants = true
    rejoinBtn.Parent = gameCard
    corner(rejoinBtn, 7)
    clampText(rejoinBtn, 10)

    local latestInfo = scanCurrentServer()

    local function refreshGameCard()
        latestInfo = scanCurrentServer()
        lGame.Text = latestInfo.gameDisplay
        lPlace.Text = latestInfo.placeText
        lUniverse.Text = latestInfo.universeText
        lJob.Text = latestInfo.jobText
        lPlayers.Text = latestInfo.playersText
        lPerf.Text = latestInfo.perfText
        lExec.Text = latestInfo.execText
    end

    copyBtn.MouseButton1Click:Connect(function()
        refreshGameCard()
        local ok = pcall(function()
            if setclipboard then
                setclipboard(latestInfo.rawSummary)
            end
        end)
        copyBtn.Text = ok and "Đã copy Server Info!" or "Không hỗ trợ clipboard"
        task.delay(1.5, function()
            if copyBtn and copyBtn.Parent then
                copyBtn.Text = "Copy Server Info"
            end
        end)
    end)

    rejoinBtn.MouseButton1Click:Connect(function()
        rejoinBtn.Text = "Đang rejoin..."
        local ok, err = pcall(function()
            if game.JobId and game.JobId ~= "" then
                TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, player)
            else
                TeleportService:Teleport(game.PlaceId, player)
            end
        end)
        if not ok then
            rejoinBtn.Text = "Rejoin lỗi: " .. tostring(err)
            task.delay(2, function()
                if rejoinBtn and rejoinBtn.Parent then
                    rejoinBtn.Text = "Rejoin Server"
                end
            end)
        end
    end)

    task.spawn(function()
        while page.Parent and gui.Parent do
            refreshGameCard()
            task.wait(2)
        end
    end)

    local update = makeHubCard("Update", page, 0.5, 500, 0.5, 80)

    makeHubText(update, "Nhật ký cập nhật",
        14, 12, 1, 25, 13, Color3.new(1, 1, 1), true)

    makeHubText(update, "V1.45 - Home đầy đủ thông tin + badge Admin",
        14, 42, 1, 25, 10, Color3.fromRGB(180, 180, 190))
end

-- TRANG BLOX FRUIT
local rememberLaunch = function() end

local function createFruitPage()
    local page = Instance.new("ScrollingFrame")
    page.Name = "OtherPage"
    page.Size = UDim2.fromScale(1, 1)
    page.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
    page.BackgroundTransparency = 0.35
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.ScrollBarImageColor3 = Color3.fromRGB(130, 130, 140)
    page.CanvasSize = UDim2.fromOffset(0, 565)
    page.ClipsDescendants = true
    page.Parent = content
    corner(page, 12)

    local heading = Instance.new("TextLabel")
    heading.Size = UDim2.new(1, -28, 0, 35)
    heading.Position = UDim2.fromOffset(14, 12)
    heading.BackgroundTransparency = 1
    heading.Text = "Blox Fruit"
    heading.TextColor3 = Color3.new(1, 1, 1)
    heading.TextSize = 19
    heading.Font = Enum.Font.GothamBold
    heading.TextXAlignment = Enum.TextXAlignment.Left
    heading.ClipsDescendants = true
    heading.Parent = page
    clampText(heading, 19)

    local function makeFruitBox(text, y)
        local b = Instance.new("TextButton")
        b.Name = text
        b.Size = UDim2.new(1, -28, 0, 32)
        b.Position = UDim2.fromOffset(14, y)
        b.BackgroundColor3 = Color3.fromRGB(36, 18, 56)
        b.BackgroundTransparency = 0.35
        b.BorderSizePixel = 0
        b.Text = text
        b.TextColor3 = Color3.new(1, 1, 1)
        b.TextSize = 12
        b.Font = Enum.Font.GothamMedium
        b.AutoButtonColor = true
        b.ClipsDescendants = true
        b.Parent = page
        corner(b, 7)
        clampText(b, 12)
        addGlow(b)
        return b
    end

    local status = Instance.new("TextLabel")
    status.Size = UDim2.new(1, -28, 0, 36)
    status.Position = UDim2.fromOffset(14, 458)
    status.BackgroundTransparency = 1
    status.Text = ""
    status.TextColor3 = Color3.fromRGB(180, 180, 190)
    status.TextSize = 11
    status.Font = Enum.Font.Gotham
    status.TextWrapped = true
    status.TextXAlignment = Enum.TextXAlignment.Left
    status.TextYAlignment = Enum.TextYAlignment.Top
    status.ClipsDescendants = true
    status.Parent = page
    clampText(status, 11)

    local noticeFrame = Instance.new("Frame")
    noticeFrame.Size = UDim2.new(1, -28, 0, 56)
    noticeFrame.Position = UDim2.fromOffset(14, 500)
    noticeFrame.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
    noticeFrame.BackgroundTransparency = 0.2
    noticeFrame.BorderSizePixel = 0
    noticeFrame.Parent = page
    corner(noticeFrame, 7)

    local notice = Instance.new("TextLabel")
    notice.Size = UDim2.new(1, -16, 1, -8)
    notice.Position = UDim2.fromOffset(8, 4)
    notice.BackgroundTransparency = 1
    notice.Text = "⚠ LƯU Ý: Không thể chạy nhiều script cùng lúc. Muốn dùng cái nào thì bấm cái đó, vì xung đột giữa các script sẽ gây lỗi và làm script không hoạt động."
    notice.TextColor3 = Color3.fromRGB(255, 255, 255)
    notice.TextSize = 12
    notice.Font = Enum.Font.GothamBold
    notice.TextWrapped = true
    notice.TextXAlignment = Enum.TextXAlignment.Left
    notice.TextYAlignment = Enum.TextYAlignment.Center
    notice.Parent = noticeFrame
    clampText(notice, 12)

    local function setStatus(text, color)
        status.Text = text
        status.TextColor3 = color or Color3.fromRGB(180, 180, 190)
    end

    local YELLOW = Color3.fromRGB(255, 230, 0)
    local GREEN = Color3.fromRGB(0, 255, 100)
    local RED = Color3.fromRGB(255, 80, 80)

    local function runTask(name, fn)
        setStatus("Đang chạy " .. name .. "...", YELLOW)
        rememberLaunch(name)
        task.spawn(function()
            local ok, err = pcall(fn)
            if ok then
                setStatus("Đã gọi " .. name .. ".", GREEN)
                menu.Visible = false
            else
                setStatus("Lỗi " .. name .. ": " .. tostring(err), RED)
                warn("[HNMOD] Lỗi " .. name .. ": " .. tostring(err))
            end
        end)
    end

    local function runString(code)
        local f, e = loadstring(code)
        if not f then error("loadstring lỗi: " .. tostring(e)) end
        f()
    end

    local function getRequest()
        return http_request or request
            or (syn and syn.request)
            or (fluxus and fluxus.request)
    end

    local backButton = makeFruitBox("Back Hub", 58)
    local pvpButton = makeFruitBox("PVP (Key)", 98)
    local bananaButton = makeFruitBox("Banana Hub", 138)
    local redzButton = makeFruitBox("Redz Hub", 178)
    local mainZButton = makeFruitBox("Main Z Series", 218)
    local nightHopButton = makeFruitBox("Night Hub Hop", 258)
    local quantomButton = makeFruitBox("QuantomOnyx", 298)
    local realkidButton = makeFruitBox("Realkid (key : REALKIDHEHEFREE)", 338)
    local framBotyButton = makeFruitBox("Fram bouty", 378)
    local copyKeyButton = makeFruitBox("Copy key", 338)
    local kaitunButton = makeFruitBox("Kaitun hub", 418)
    realkidButton.Size = UDim2.new(0.7, -18, 0, 32)
    copyKeyButton.Position = UDim2.new(0.7, 4, 0, 338)
    copyKeyButton.Size = UDim2.new(0.3, -18, 0, 32)

    backButton.MouseButton1Click:Connect(function()
        runTask("Back Hub", function()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/kazzzmo/Bloxfruitsnokey/refs/heads/main/backhubkid.lua"))()
        end)
    end)

    pvpButton.MouseButton1Click:Connect(function()
        runTask("PVP", function()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/hermanos-dev/hermanos-hub/refs/heads/main/Loader.lua"))()
        end)
    end)

    bananaButton.MouseButton1Click:Connect(function()
        runTask("Banana Hub", function()
            getgenv().Key = 'bananahubcrackedbyx2rune';
            getgenv().__BANANA_SCRIPT_ROUTE = "mainbf";
            loadstring(http_request({Url="https://api.luaw.dev/files/v2/loaders/2fjgshkp97ydh9x546qfax2ytxywuvqx.lua",Method="GET"}).Body)();
        end)
    end)

    redzButton.MouseButton1Click:Connect(function()
        runTask("Redz Hub", function()
            local Settings = {
                JoinTeam = "Pirates", -- Pirates/Marines
                Translator = true -- true/false
            }
            loadstring(game:HttpGet("https://raw.githubusercontent.com/newredzv3/Scripts/refs/heads/main/main.luau"))(Settings)
        end)
    end)

    mainZButton.MouseButton1Click:Connect(function()
        runTask("Main Z Series", function()
            loadstring(game:HttpGet("https://nighthub.site/loader.lua"))()
        end)
    end)

    nightHopButton.MouseButton1Click:Connect(function()
        runTask("Night Hub Hop", function()
            loadstring(game:HttpGet("https://nighthub.site/HopScript.lua"))()
        end)
    end)

    quantomButton.MouseButton1Click:Connect(function()
        runTask("QuantomOnyx", function()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/flazhy/QuantumOnyx/refs/heads/main/QuantumOnyx.lua"))()
        end)
    end)

    realkidButton.MouseButton1Click:Connect(function()
        runTask("realkid", function()
            getgenv().Key = ""
            loadstring(game:HttpGet("https://raw.githubusercontent.com/realkidhub/realkid/refs/heads/main/main.lua"))()
        end)
    end)

    framBotyButton.MouseButton1Click:Connect(function()
        runTask("Fram bouty", function()
            loadstring(game:HttpGet("https://id.tomroblox.com/raw/kairoblox/centu-hub-auto-bounty"))()
        end)
    end)

    copyKeyButton.MouseButton1Click:Connect(function()
        local ok = pcall(function()
            if setclipboard then
                setclipboard("REALKIDHEHEFREE")
            else
                error("executor không hỗ trợ setclipboard")
            end
        end)
        if ok then
            setStatus("Đã copy key: REALKIDHEHEFREE", GREEN)
        else
            setStatus("Không copy được key (executor không hỗ trợ clipboard)", RED)
        end
    end)

    kaitunButton.MouseButton1Click:Connect(function()
        runTask("Kaitun hub", function()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/ninhcac/luaskid/refs/heads/main/skidkaitun.lua"))()
        end)
    end)
end

-- FLY
local flying = false
local flySpeed = 50
local flyConn, flyBV, flyBG
local flyButtonRef

local function refreshFlyButton()
    if flyButtonRef and flyButtonRef.Parent then
        flyButtonRef.Text = flying and "Fly: BẬT" or "Fly: TẮT"
        flyButtonRef.BackgroundColor3 = flying
            and Color3.fromRGB(0, 120, 70)
            or Color3.fromRGB(36, 18, 56)
    end
end

local flyHealthConn
local hitUntil = 0

local BLOCKED_STATES = {
    Enum.HumanoidStateType.Ragdoll,
    Enum.HumanoidStateType.FallingDown
}

local function setBlockedStates(hum, enabled)
    for _, st in ipairs(BLOCKED_STATES) do
        pcall(function() hum:SetStateEnabled(st, enabled) end)
    end
end

local function stopFly()
    flying = false

    if flyConn then flyConn:Disconnect() flyConn = nil end
    if flyHealthConn then flyHealthConn:Disconnect() flyHealthConn = nil end
    if flyBV then flyBV:Destroy() flyBV = nil end
    if flyBG then flyBG:Destroy() flyBG = nil end

    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.PlatformStand = false
        setBlockedStates(hum, true)
    end

    refreshFlyButton()
end

local function makeFlyMovers(root)
    if flyBV then flyBV:Destroy() end
    if flyBG then flyBG:Destroy() end

    flyBV = Instance.new("BodyVelocity")
    flyBV.MaxForce = Vector3.new(1e9, 1e9, 1e9)
    flyBV.Velocity = Vector3.zero
    flyBV.Parent = root

    flyBG = Instance.new("BodyGyro")
    flyBG.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
    flyBG.P = 10000
    flyBG.CFrame = root.CFrame
    flyBG.Parent = root
end

local function startFly()
    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not hum or not root then return end

    flying = true
    hum.PlatformStand = true
    setBlockedStates(hum, false)
    makeFlyMovers(root)

    local lastHealth = hum.Health
    flyHealthConn = hum.HealthChanged:Connect(function(h)
        if h < lastHealth then
            hitUntil = os.clock() + 0.6
        end
        lastHealth = h
    end)

    flyConn = RunService.RenderStepped:Connect(function()
        local cam = workspace.CurrentCamera
        if not cam or not root.Parent or not gui.Parent then
            stopFly()
            return
        end

        hum.PlatformStand = true
        root.AssemblyAngularVelocity = Vector3.zero

        if not flyBV or flyBV.Parent ~= root or not flyBG or flyBG.Parent ~= root then
            makeFlyMovers(root)
        end

        if os.clock() < hitUntil then
            for _, c in ipairs(root:GetChildren()) do
                if c ~= flyBV and c ~= flyBG and (
                    c:IsA("BodyVelocity") or c:IsA("BodyPosition")
                    or c:IsA("BodyForce") or c:IsA("BodyThrust")
                    or c:IsA("BodyAngularVelocity") or c:IsA("LinearVelocity")
                    or c:IsA("VectorForce")
                ) then
                    c:Destroy()
                end
            end
        end

        local rel = cam.CFrame:VectorToObjectSpace(hum.MoveDirection)
        local dir = cam.CFrame.LookVector * (-rel.Z) + cam.CFrame.RightVector * rel.X
        local vel = dir * flySpeed

        flyBV.Velocity = vel
        root.AssemblyLinearVelocity = vel
        flyBG.CFrame = cam.CFrame
    end)

    refreshFlyButton()
end

player.CharacterAdded:Connect(function()
    if flying then stopFly() end
end)

-- STYLE TOGGLE
local function styleToggle(btn, name, on)
    if btn and btn.Parent then
        btn.Text = name .. (on and ": BẬT" or ": TẮT")
        btn.BackgroundColor3 = on
            and Color3.fromRGB(0, 120, 70)
            or Color3.fromRGB(36, 18, 56)
    end
end

-- NOCLIP
local noclip = false
local noclipConn
local noclipButtonRef

local function setNoclip(on)
    noclip = on

    if noclipConn then
        noclipConn:Disconnect()
        noclipConn = nil
    end

    if on then
        noclipConn = RunService.Stepped:Connect(function()
            if not gui.Parent then
                setNoclip(false)
                return
            end

            local char = player.Character
            if char then
                for _, part in ipairs(char:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
    end

    styleToggle(noclipButtonRef, "Noclip", on)
end

-- TỰ ĐỘNG BẬT SCRIPT KHI MỞ MENU
local AUTO_FILE = "hnmod_auto.txt"
local autoScriptName = ""

local autoEnabled = true

local function loadAutoScript()
    local raw = ""
    -- Ưu tiên giá trị mới nhất trong phiên (getgenv), sau đó mới đọc file
    pcall(function()
        if getgenv and getgenv().HNMOD_AUTO then
            raw = tostring(getgenv().HNMOD_AUTO)
        end
    end)
    if raw == "" then
        pcall(function()
            if isfile and readfile and isfile(AUTO_FILE) then
                raw = tostring(readfile(AUTO_FILE))
            end
        end)
    end
    local name, flag = string.match(raw, "^(.-)|([01])$")
    if name then
        return name, flag == "1"
    end
    return raw, false
end

local function saveAutoScript(name, enabled)
    autoScriptName = name
    autoEnabled = enabled
    local raw = name .. "|" .. (enabled and "1" or "0")
    pcall(function() getgenv().HNMOD_AUTO = raw end)
    if not writefile then
        warn("[HNMOD] Executor không có writefile, tự bật chỉ nhớ trong phiên này")
        return
    end
    local ok, err = pcall(writefile, AUTO_FILE, raw)
    if not ok then
        warn("[HNMOD] Không lưu được tự bật: " .. tostring(err))
    else
        warn("[HNMOD] Đã lưu tự bật: " .. name)
    end
end

autoScriptName, autoEnabled = loadAutoScript()
warn("[HNMOD] Tự bật đang lưu: [" .. autoScriptName .. "] trạng thái: " .. (autoEnabled and "ON" or "OFF"))

rememberLaunch = function(name)
    saveAutoScript(name, autoEnabled)
end

-- Bấm nút bằng cách mô phỏng click, thử lần lượt các cách executor hỗ trợ
local function clickButton(btn)
    if firesignal then
        return pcall(firesignal, btn.MouseButton1Click)
    end
    if getconnections then
        for _, c in ipairs(getconnections(btn.MouseButton1Click)) do
            if c.Function then
                return pcall(c.Function)
            end
        end
    end
    return false, "executor không hỗ trợ firesignal/getconnections"
end

local autoMsg = ""
local showPage

local function runAutoScript()
    if autoScriptName == "" or not autoEnabled then
        autoMsg = ""
        return
    end
    local key = string.lower(autoScriptName)
    autoMsg = "Đang tự bật: " .. autoScriptName

    -- Mở trang Blox Fruit ở chế độ ẩn để tìm nút, rồi quay về Home
    showPage("Blox Fruit")

    local btn
    for _, d in ipairs(content:GetDescendants()) do
        if d:IsA("TextButton") and string.find(string.lower(d.Text), key, 1, true) then
            btn = d
            break
        end
    end

    if not btn then
        autoMsg = "Không tìm thấy nút: " .. autoScriptName
        warn("[HNMOD] Tự bật: không tìm thấy nút '" .. autoScriptName .. "'")
        showPage("Home")
        return
    end

    local ok, err = clickButton(btn)
    if ok then
        autoMsg = "Đã tự bật: " .. autoScriptName
    else
        autoMsg = "Lỗi tự bật: " .. tostring(err)
        warn("[HNMOD] Tự bật lỗi: " .. tostring(err))
    end

    showPage("Home")
end

-- TRANG KHÁC
local function createOtherPage()
    local page = Instance.new("ScrollingFrame")
    page.Name = "OtherPage"
    page.Size = UDim2.fromScale(1, 1)
    page.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
    page.BackgroundTransparency = 0.35
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 4
    page.ScrollBarImageColor3 = Color3.fromRGB(130, 130, 140)
    page.CanvasSize = UDim2.fromOffset(0, 345)
    page.ScrollingEnabled = true
    page.ClipsDescendants = true
    page.Parent = content
    corner(page, 12)

    local heading = Instance.new("TextLabel")
    heading.Size = UDim2.new(1, -28, 0, 35)
    heading.Position = UDim2.fromOffset(14, 12)
    heading.BackgroundTransparency = 1
    heading.Text = "Khác"
    heading.TextColor3 = Color3.new(1, 1, 1)
    heading.TextSize = 19
    heading.Font = Enum.Font.GothamBold
    heading.TextXAlignment = Enum.TextXAlignment.Left
    heading.ClipsDescendants = true
    heading.Parent = page
    clampText(heading, 19)

    local function makeBox(text, y)
        local b = Instance.new("TextButton")
        b.Name = text
        b.Size = UDim2.new(1, -28, 0, 32)
        b.Position = UDim2.fromOffset(14, y)
        b.BackgroundColor3 = Color3.fromRGB(36, 18, 56)
        b.BackgroundTransparency = 0.35
        b.BorderSizePixel = 0
        b.Text = text
        b.TextColor3 = Color3.new(1, 1, 1)
        b.TextSize = 12
        b.Font = Enum.Font.GothamMedium
        b.AutoButtonColor = true
        b.ClipsDescendants = true
        b.Parent = page
        corner(b, 7)
        clampText(b, 12)
        return b
    end

    local function makeSlider(y, text, minV, maxV, get, set)
        local sLabel = Instance.new("TextLabel")
        sLabel.Size = UDim2.new(1, -28, 0, 18)
        sLabel.Position = UDim2.fromOffset(14, y)
        sLabel.BackgroundTransparency = 1
        sLabel.TextColor3 = Color3.fromRGB(200, 200, 210)
        sLabel.TextSize = 12
        sLabel.Font = Enum.Font.GothamMedium
        sLabel.TextXAlignment = Enum.TextXAlignment.Left
        sLabel.Active = false
        sLabel.ClipsDescendants = true
        sLabel.Parent = page
        clampText(sLabel, 12)

        local area = Instance.new("Frame")
        area.Size = UDim2.new(1, -28, 0, 26)
        area.Position = UDim2.fromOffset(14, y + 22)
        area.BackgroundTransparency = 1
        area.Parent = page

        local bar = Instance.new("Frame")
        bar.Size = UDim2.new(1, 0, 0, 6)
        bar.Position = UDim2.new(0, 0, 0.5, -3)
        bar.BackgroundColor3 = Color3.fromRGB(45, 45, 52)
        bar.BorderSizePixel = 0
        bar.Parent = area
        corner(bar, 3)

        local fill = Instance.new("Frame")
        fill.BackgroundColor3 = Color3.fromRGB(0, 180, 255)
        fill.BorderSizePixel = 0
        fill.Parent = bar
        corner(fill, 3)

        local knob = Instance.new("Frame")
        knob.AnchorPoint = Vector2.new(0.5, 0.5)
        knob.Size = UDim2.fromOffset(16, 16)
        knob.BackgroundColor3 = Color3.new(1, 1, 1)
        knob.BorderSizePixel = 0
        knob.ZIndex = 2
        knob.Parent = area
        corner(knob, 8)

        local function refresh()
            local v = get()
            local frac = (v - minV) / (maxV - minV)
            fill.Size = UDim2.new(frac, 0, 1, 0)
            knob.Position = UDim2.new(frac, 0, 0.5, 0)
            sLabel.Text = text .. ": " .. v
        end
        refresh()

        local function fromX(x)
            local frac = math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
            set(math.floor(minV + (maxV - minV) * frac + 0.5))
            refresh()
        end

        local dragging = false

        area.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                page.ScrollingEnabled = false
                fromX(input.Position.X)
            end
        end)

        local c1 = UIS.InputChanged:Connect(function(input)
            if dragging and (
                input.UserInputType == Enum.UserInputType.MouseMovement
                or input.UserInputType == Enum.UserInputType.Touch
            ) then
                fromX(input.Position.X)
            end
        end)

        local c2 = UIS.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
                if dragging then
                    dragging = false
                    page.ScrollingEnabled = true
                end
            end
        end)

        page.Destroying:Connect(function()
            c1:Disconnect()
            c2:Disconnect()
        end)
    end

    local flyButton = makeBox("Fly", 58)
    flyButtonRef = flyButton
    refreshFlyButton()

    flyButton.MouseButton1Click:Connect(function()
        if flying then
            stopFly()
        else
            startFly()
        end
        refreshFlyButton()
    end)

    makeSlider(98, "Tốc độ bay", 10, 200,
        function() return flySpeed end,
        function(v) flySpeed = v end)

    local noclipButton = makeBox("Noclip", 154)
    noclipButtonRef = noclipButton
    styleToggle(noclipButton, "Noclip", noclip)

    noclipButton.MouseButton1Click:Connect(function()
        setNoclip(not noclip)
    end)

    makeHubText(page, "⚡ TỰ ĐỘNG BẬT SCRIPT", 14, 200, 1, 22, 13,
        Color3.fromRGB(255, 80, 160), true)

    local autoBox = Instance.new("TextBox")
    autoBox.Size = UDim2.new(1, -28, 0, 34)
    autoBox.Position = UDim2.fromOffset(14, 226)
    autoBox.BackgroundColor3 = Color3.fromRGB(60, 20, 90)
    autoBox.BackgroundTransparency = 0
    autoBox.BorderSizePixel = 0
    autoBox.PlaceholderText = "ví dụ: redz"
    autoBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 160)
    autoBox.Text = ""
    autoBox.TextColor3 = Color3.new(1, 1, 1)
    autoBox.TextSize = 13
    autoBox.Font = Enum.Font.GothamBold
    autoBox.ClearTextOnFocus = false
    autoBox.Parent = page
    corner(autoBox, 7)
    clampText(autoBox, 13)
    local boxStroke = Instance.new("UIStroke")
    boxStroke.Thickness = 2
    boxStroke.Color = Color3.fromRGB(255, 0, 140)
    boxStroke.Parent = autoBox

    local toggleBtn = makeBox("", 270)

    local function refreshToggle()
        toggleBtn.Text = autoEnabled and "Tự bật: ON" or "Tự bật: OFF"
        toggleBtn.BackgroundColor3 = autoEnabled and Color3.fromRGB(0, 120, 70) or Color3.fromRGB(36, 18, 56)
    end
    refreshToggle()

    local autoStatus = makeHubText(page, "", 14, 310, 1, 20, 11, Color3.fromRGB(255, 230, 0))

    local function refreshStatus()
        if autoScriptName == "" then
            autoStatus.Text = "Nhập tên script, bấm ra ngoài ô để lưu."
        else
            autoStatus.Text = "Đã lưu: " .. autoScriptName .. " (" .. (autoEnabled and "ON" or "OFF") .. ")"
        end
    end
    refreshStatus()
    if autoMsg ~= "" then
        autoStatus.Text = autoMsg
    end

    -- Khi đang gõ: báo cho người dùng biết cần xác nhận
    autoBox.Focused:Connect(function()
        autoStatus.Text = "Gõ xong bấm Enter hoặc bấm ra ngoài để lưu."
    end)

    -- Lưu khi bấm Enter hoặc rời khỏi ô nhập, và báo rõ đã lưu gì
    local function doSave()
        local name = (string.gsub(autoBox.Text, "^%s*(.-)%s*$", "%1"))
        if name == "" then
            autoStatus.Text = autoScriptName ~= ""
                and ("Đã lưu: " .. autoScriptName .. " (" .. (autoEnabled and "ON" or "OFF") .. ")")
                or "Nhập tên script."
            return
        end
        saveAutoScript(name, autoEnabled)
        autoStatus.Text = "Đã lưu: " .. name .. " (" .. (autoEnabled and "ON" or "OFF") .. ")"
    end

    autoBox:GetPropertyChangedSignal("Text"):Connect(doSave)
    autoBox.FocusLost:Connect(doSave)

    toggleBtn.MouseButton1Click:Connect(function()
        local name = (string.gsub(autoBox.Text, "^%s*(.-)%s*$", "%1"))
        if name == "" then name = autoScriptName end
        if name == "" then
            autoStatus.Text = "Hãy nhập tên script trước."
        else
            saveAutoScript(name, not autoEnabled)
            refreshToggle()
            refreshStatus()
        end
    end)
end

local currentPage = "Home"

-- HIỆU ỨNG KHI CHUYỂN TRANG: trượt nhẹ vào + phóng to từ nhỏ
local function playPageIn(obj)
    if not obj then return end
    local startPos = obj.Position
    obj.Position = startPos + UDim2.fromOffset(40, 0)

    local sc = Instance.new("UIScale")
    sc.Scale = 0.92
    sc.Parent = obj

    TweenService:Create(obj,
        TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
        {Position = startPos}):Play()
    TweenService:Create(sc,
        TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
        {Scale = 1}):Play()

    task.delay(0.5, function()
        if sc and sc.Parent then sc:Destroy() end
    end)
end

showPage = function(page)
    currentPage = page
    for _, b in ipairs({homeButton, aboutButton, fruitButton, otherButton}) do
        setNavActive(b, false)
    end

    local oldPage = content:FindFirstChild("OtherPage")
    if oldPage then oldPage:Destroy() end

    if page == "Home" then
        setNavActive(homeButton, true)
        homePage.Visible = true
    else
        homePage.Visible = false

        if page == "Về Hub" then
            setNavActive(aboutButton, true)
            createVeHubPage()
        elseif page == "Khác" then
            setNavActive(otherButton, true)
            createOtherPage()
        else
            setNavActive(fruitButton, true)
            createFruitPage()
        end
    end
    local target = (page == "Home") and homePage or content:FindFirstChild("OtherPage")
    playPageIn(target)
end

homeButton.MouseButton1Click:Connect(function() showPage("Home") end)
aboutButton.MouseButton1Click:Connect(function() showPage("Về Hub") end)
fruitButton.MouseButton1Click:Connect(function() showPage("Blox Fruit") end)
otherButton.MouseButton1Click:Connect(function() showPage("Khác") end)

showPage("Home")

-- HIỆU ỨNG MỞ MENU
local menuScale = Instance.new("UIScale")
menuScale.Parent = menu

local fx = Instance.new("Frame")
fx.Name = "FX"
fx.Size = UDim2.fromScale(1, 1)
fx.BackgroundTransparency = 1
fx.BorderSizePixel = 0
fx.ZIndex = 50
fx.Parent = gui

local particleColors = colors

local opening = false
local played = false

local function openMenu()
    if opening or menu.Visible then return end

    if played then
        menu.Visible = true
        return
    end
    played = true
    opening = true

    local mpos = menu.AbsolutePosition - fx.AbsolutePosition
    local msize = menu.AbsoluteSize
    local center = Vector2.new(mpos.X + msize.X / 2, mpos.Y + msize.Y / 2)

    local particles = {}
    for i = 1, 130 do
        local size = math.random(2, 5)
        local dot = Instance.new("Frame")
        dot.Size = UDim2.fromOffset(size, size)
        dot.AnchorPoint = Vector2.new(0.5, 0.5)
        dot.BackgroundColor3 = particleColors[math.random(#particleColors)]
        dot.BackgroundTransparency = 1
        dot.BorderSizePixel = 0
        dot.ZIndex = 51
        dot.Parent = fx

        local dc = Instance.new("UICorner")
        dc.CornerRadius = UDim.new(1, 0)
        dc.Parent = dot

        local a0 = math.random() * math.pi * 2
        local r0 = math.random(220, 520)
        local tx = (math.random() - 0.5) * msize.X
        local ty = (math.random() - 0.5) * msize.Y
        local tr = math.sqrt(tx * tx + ty * ty)
        local ta = math.atan2(ty, tx)
        local delta = ((ta - a0 + math.pi) % (math.pi * 2)) - math.pi

        particles[i] = {
            dot = dot,
            a0 = a0,
            r0 = r0,
            tr = tr,
            delta = delta + math.pi * 4,
            delay = math.random() * 0.8
        }
    end

    local DURATION = 1.8
    local t0 = os.clock()
    local conn

    conn = RunService.RenderStepped:Connect(function()
        local now = os.clock() - t0

        for _, p in ipairs(particles) do
            local t = math.clamp((now - p.delay) / DURATION, 0, 1)
            local e = 1 - (1 - t) ^ 3
            local r = p.r0 + (p.tr - p.r0) * e
            local a = p.a0 + p.delta * e

            p.dot.Position = UDim2.fromOffset(
                center.X + math.cos(a) * r,
                center.Y + math.sin(a) * r
            )
            p.dot.BackgroundTransparency = 1 - math.min(t * 5, 1)
        end

        if now >= DURATION + 0.8 then
            conn:Disconnect()

            local seq = {header, homeButton, aboutButton, fruitButton, otherButton, content}
            local resizeBtn = menu:FindFirstChild("Resize")
            if resizeBtn then table.insert(seq, resizeBtn) end

            for _, obj in ipairs(seq) do
                obj.Visible = false
            end

            menuScale.Scale = 0.88
            menu.Visible = true
            TweenService:Create(menuScale,
                TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
                {Scale = 1}):Play()

            menuStroke.Thickness = 7
            TweenService:Create(menuStroke, TweenInfo.new(0.6), {Thickness = 2}):Play()

            local ring = Instance.new("Frame")
            ring.AnchorPoint = Vector2.new(0.5, 0.5)
            ring.Position = UDim2.fromOffset(center.X, center.Y)
            ring.Size = UDim2.fromOffset(40, 40)
            ring.BackgroundTransparency = 1
            ring.ZIndex = 52
            ring.Parent = fx

            local rc = Instance.new("UICorner")
            rc.CornerRadius = UDim.new(1, 0)
            rc.Parent = ring

            local rs = Instance.new("UIStroke")
            rs.Thickness = 3
            rs.Color = Color3.fromRGB(255, 255, 255)
            rs.Parent = ring

            local big = math.max(msize.X, msize.Y) * 1.5
            TweenService:Create(ring, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                {Size = UDim2.fromOffset(big, big)}):Play()
            TweenService:Create(rs, TweenInfo.new(0.7), {Transparency = 1}):Play()
            task.delay(0.8, function() ring:Destroy() end)

            for _, p in ipairs(particles) do
                TweenService:Create(p.dot, TweenInfo.new(0.35), {BackgroundTransparency = 1}):Play()
                task.delay(0.4, function() p.dot:Destroy() end)
            end

            task.spawn(function()
                task.wait(0.3)
                for _, obj in ipairs(seq) do
                    local sc = Instance.new("UIScale")
                    sc.Scale = 0.5
                    sc.Parent = obj
                    obj.Visible = true

                    TweenService:Create(sc,
                        TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
                        {Scale = 1}):Play()
                    task.delay(0.5, function() sc:Destroy() end)

                    task.wait(0.22)
                end
                opening = false
            end)
        end
    end)
end

close.MouseButton1Click:Connect(function()
    menu.Visible = false
end)

-- AVATAR DRAG + CLICK
local avatarInput
local avatarStart
local avatarDragStart
local avatarMoved = false

avatar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        avatarInput = input
        avatarStart = avatar.Position
        avatarDragStart = input.Position
        avatarMoved = false
    end
end)

UIS.InputChanged:Connect(function(input)
    if avatarInput and (
        input == avatarInput
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position - avatarDragStart

        if math.abs(delta.X) > 5 or math.abs(delta.Y) > 5 then
            avatarMoved = true
        end

        avatar.Position = UDim2.new(
            avatarStart.X.Scale,
            avatarStart.X.Offset + delta.X,
            avatarStart.Y.Scale,
            avatarStart.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if avatarInput and (
        input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        if not avatarMoved then
            if menu.Visible then
                menu.Visible = false
            else
                openMenu()
            end
        end
        avatarInput = nil
    end
end)

-- MENU DRAG BY HEADER
local menuInput
local menuStart
local menuDragStart

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        menuInput = input
        menuStart = menu.Position
        menuDragStart = input.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if menuInput and (
        input == menuInput
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position - menuDragStart

        menu.Position = UDim2.new(
            menuStart.X.Scale,
            menuStart.X.Offset + delta.X,
            menuStart.Y.Scale,
            menuStart.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if menuInput then
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            menuInput = nil
        end
    end
end)

-- RESIZE
local resize = Instance.new("TextButton")
resize.Size = UDim2.fromOffset(28, 28)
resize.Position = UDim2.new(1, -30, 1, -30)
resize.BackgroundColor3 = Color3.fromRGB(36, 18, 56)
resize.BackgroundTransparency = 0.35
resize.Text = "↘"
resize.TextColor3 = Color3.new(1, 1, 1)
resize.TextSize = 18
resize.Name = "Resize"
resize.Parent = menu
corner(resize, 6)

local resizeInput
local resizeStart
local originalSize

resize.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        resizeInput = input
        resizeStart = input.Position
        originalSize = menu.Size
    end
end)

UIS.InputChanged:Connect(function(input)
    if resizeInput and (
        input == resizeInput
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position - resizeStart

        menu.Size = UDim2.fromOffset(
            math.clamp(originalSize.X.Offset + delta.X, 350, 750),
            math.clamp(originalSize.Y.Offset + delta.Y, 250, 600)
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if resizeInput then
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            resizeInput = nil
        end
    end
end)

-- RGB EFFECT
task.spawn(function()
    local i = 1
    while gui.Parent do
        i = i % #colors + 1

        TweenService:Create(menuStroke, TweenInfo.new(0.5), {
            Color = colors[i]
        }):Play()

        TweenService:Create(avatarStroke, TweenInfo.new(0.5), {
            Color = colors[i]
        }):Play()

        task.wait(0.5)
    end
end)

-- MỞ MENU KHI KHỞI ĐỘNG
task.delay(0.3, openMenu)
task.delay(0.3, function()
    local ok, err = pcall(runAutoScript)
    if not ok then
        autoMsg = "Lỗi tự bật: " .. tostring(err)
        warn("[HNMOD] " .. autoMsg)
    end
end)
