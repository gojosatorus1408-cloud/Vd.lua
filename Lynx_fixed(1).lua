-- Recovered Luau source by ZeroVector
local Players, RunService, Workspace, Lighting, ReplicatedStorage, UserInputService, localPlayer, lib, fn, v

do
    repeat
        task.wait()
    until game:IsLoaded()

    Players = game:GetService("Players")
    RunService = game:GetService("RunService")
    Workspace = game:GetService("Workspace")
    Lighting = game:GetService("Lighting")
    ReplicatedStorage = game:GetService("ReplicatedStorage")
    UserInputService = game:GetService("UserInputService")
    localPlayer = Players.LocalPlayer
    lib = loadstring(game:HttpGet("https://raw.githubusercontent.com/habibrodriguez7-art/MainLib/refs/heads/main/vd.lua"))()

    local function fn2()
        local character = localPlayer.Character
        local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
        return humanoidRootPart
    end

    fn = function(arg, arg2)
        lib:MakeNotify({Title = arg, Description = arg2, Delay = 3})
    end

    local function fn3()
        local tbl = {}
        local map = workspace:FindFirstChild("Map")

        if map then
            table.insert(tbl, map)
        end

        return tbl
    end

    local tbl = {Refs = {}}

    tbl.UpdateVisibility = function()
        local team = localPlayer.Team
        local name = team and localPlayer.Team.Name or ""
        local v2 = string.lower(name)
        local visible = v2 == "survivor" or v2 == "survivors"
        local visible2 = v2 == "killer"

        for i = #tbl.Refs, 1, -1 do
            local v3 = tbl.Refs[i]

            if v3.ref and v3.ref.container and v3.ref.container.Parent then
                if v3.team == "Survivor" then
                    v3.ref.container.Visible = visible
                elseif v3.team == "Killer" then
                    v3.ref.container.Visible = visible2
                elseif v3.team == "Both" then
                    v3.ref.container.Visible = true
                else
                    v3.ref.container.Visible = true
                end
            else
                table.remove(tbl.Refs, i)
            end
        end
    end

    tbl.Register = function(arg, arg2)
        if arg then
            table.insert(tbl.Refs, {ref = arg, team = arg2})
            tbl.UpdateVisibility()
        end
    end

    if _G.HUDTeamConn then
        _G.HUDTeamConn:Disconnect()
    end

    _G.HUDTeamConn = localPlayer:GetPropertyChangedSignal("Team"):Connect(tbl.UpdateVisibility)
    v = lib:Window({Title = "Lynx", Footer = "Violence District - Premium"})
    task.wait()
    local v2 = v:AddTab({Name = "Survivor", Icon = "user"})

    local tbl2 = {
        DEFAULT_SPEED = 16,
        BOOSTED_SPEED = 48,
        INVISIBILITY_POSITION = Vector3.new(-25.95, 84, 3537.55),
        HOTKEY = Enum.KeyCode.X,
        HOTKEY_STR = "X",
    }

    local tbl3 = {
        isInvisible = false,
        isSpeedBoosted = false,
        originalSpeed = tbl2.DEFAULT_SPEED,
        originalTransparency = {},
        originalHRPAnchored = nil,
        storedHRP = nil,
    }

    local v3 = v2:AddSection("Feature Invisible")
    local Invisible = nil
    local flag = false
    local v4 = nil

    v3:AddToggle({
        Title = "Enable Invisible Shortcut",
        Default = false,
        Callback = function(arg)
            flag = arg

            if arg then
                if not Invisible then
                    Invisible = lib.FeatureHUDManager:AddButton("Invisible", function()
                        if v4 then
                            local v5 = v4
                            local setValue = v5.SetValue
                            local flag2

                            if tbl3.isInvisible then
                                flag2 = false
                            else
                                flag2 = true
                            end

                            setValue(v5, flag2)
                        end
                    end, tbl2.HOTKEY_STR)

                    tbl.Register(Invisible, "Both")
                end
            elseif Invisible then
                lib.FeatureHUDManager:RemoveButton(Invisible)
                Invisible = nil
            end
        end,
    })

    v4 = v3:AddToggle({
        Title = "Invisible",
        Default = false,
        Callback = function(isInvisible)
            tbl3.isInvisible = isInvisible

            task.spawn(function()
                local character = game.Players.LocalPlayer.Character
                if not character then
                    return
                end

                if tbl3.isInvisible then
                    lib:MakeNotify({
                        Title = "Invisible ON",
                        Description = "Hotkey: " .. tbl2.HOTKEY.Name .. " to toggle",
                        Delay = 2,
                    })

                    local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
                    local rootJoint = humanoidRootPart and humanoidRootPart:FindFirstChild("RootJoint")

                    if humanoidRootPart and rootJoint then
                        local cFrame = humanoidRootPart.CFrame
                        character:MoveTo(tbl2.INVISIBILITY_POSITION)
                        task.wait(0.15)
                        tbl3.originalHRPAnchored = humanoidRootPart.Anchored
                        humanoidRootPart.Name = "Real_HRP"
                        humanoidRootPart.Anchored = true
                        local clone = humanoidRootPart:Clone()
                        clone.Name = "HumanoidRootPart"
                        clone.Anchored = false
                        clone.Parent = character
                        rootJoint.Part0 = clone
                        clone.CFrame = cFrame
                        workspace.CurrentCamera.CameraSubject = character:FindFirstChildOfClass("Humanoid")
                        tbl3.originalHRP = humanoidRootPart
                        tbl3.cloneHRP = clone
                        tbl3.rootJoint = rootJoint

                        for i, v5 in ipairs({
                            "Torso",
                            "Head",
                            "Left Arm",
                            "Right Arm",
                            "Left Leg",
                            "Right Leg",
                        }) do
                            local v6 = character:FindFirstChild(v5)

                            if v6 then
                                if tbl3.originalTransparency[v6] == nil then
                                    tbl3.originalTransparency[v6] = v6.Transparency
                                end
                                v6.Transparency = 1
                            end
                        end

                        for i, child in ipairs(character:GetChildren()) do
                            if child:IsA("Accessory") then
                                local handle = child:FindFirstChild("Handle")

                                if handle then
                                    if not tbl3.originalTransparency[handle] then
                                        tbl3.originalTransparency[handle] = handle.Transparency
                                    end

                                    handle.Transparency = 1
                                end
                            end
                        end

                        if character:FindFirstChild("Head") and character.Head:FindFirstChild("face") then
                            if not tbl3.originalTransparency[character.Head.face] then
                                tbl3.originalTransparency[character.Head.face] = character.Head.face.Transparency
                            end

                            character.Head.face.Transparency = 1
                        end
                    end
                else
                    if tbl3.originalHRP and tbl3.cloneHRP and tbl3.rootJoint then
                        local cFrame = tbl3.cloneHRP.CFrame
                        tbl3.originalHRP.Name = "HumanoidRootPart"
                        tbl3.originalHRP.Anchored = tbl3.originalHRPAnchored == true
                        tbl3.originalHRP.CFrame = cFrame
                        tbl3.rootJoint.Part0 = tbl3.originalHRP
                        tbl3.cloneHRP:Destroy()
                        workspace.CurrentCamera.CameraSubject = character:FindFirstChildOfClass("Humanoid")
                        tbl3.originalHRP = nil
                        tbl3.cloneHRP = nil
                        tbl3.rootJoint = nil
                    end

                    lib:MakeNotify({
                        Title = "Invisible OFF",
                        Description = "Karakter aslimu berhasil dipulihkan secara normal!",
                        Delay = 3,
                    })

                    for instance, transparency in pairs(tbl3.originalTransparency) do
                        if instance and instance.Parent then
                            pcall(function()
                                instance.Transparency = transparency
                            end)
                        end
                    end

                    tbl3.originalTransparency = {}
                end
            end)
        end,
    })

    local connection = nil

    v3:AddInput({
        Title = "Speed Boost Value",
        Default = tostring(tbl2.BOOSTED_SPEED),
        Callback = function(arg)
            local boostedSpeed = tonumber(arg)

            if boostedSpeed then
                tbl2.BOOSTED_SPEED = boostedSpeed
            end
        end,
    })

    local v5 = nil
    local flag2 = false
    local z = Enum.KeyCode.Z
    local str = "Z"

    v3:AddToggle({
        Title = "Enable Speed Boost Shortcut",
        Default = false,
        Callback = function(arg)
            flag2 = arg

            if arg then
                if not v5 then
                    v5 = lib.FeatureHUDManager:AddButton("Speed Boost", function()
                        if spdToggleRef then
                            local v6 = spdToggleRef
                            local setValue = v6.SetValue
                            local flag3

                            if tbl3.isSpeedBoosted then
                                flag3 = false
                            else
                                flag3 = true
                            end

                            setValue(v6, flag3)
                        end
                    end, str)

                    tbl.Register(v5, "Both")
                end
            elseif v5 then
                lib.FeatureHUDManager:RemoveButton(v5)
                v5 = nil
            end
        end,
    })

    local v6 = v3:AddToggle({
        Title = "Speed Boost",
        Default = false,
        Callback = function(isSpeedBoosted)
            tbl3.isSpeedBoosted = isSpeedBoosted

            if connection then
                connection:Disconnect()
                connection = nil
            end

            if isSpeedBoosted then
                connection = RunService.RenderStepped:Connect(function()
                    local character = localPlayer.Character

                    if character then
                        local humanoid = character:FindFirstChildOfClass("Humanoid")

                        if humanoid and humanoid.WalkSpeed < tbl2.BOOSTED_SPEED then
                            humanoid.WalkSpeed = tbl2.BOOSTED_SPEED
                        end
                    end
                end)
            else
                local character = localPlayer.Character

                if character then
                    local humanoid = character:FindFirstChildOfClass("Humanoid")

                    if humanoid then
                        humanoid.WalkSpeed = tbl2.DEFAULT_SPEED
                    end
                end
            end
        end,
    })

    spdToggleRef = v6

    v3:AddHotkey({
        Title = "Speed Boost Hotkey",
        Default = "Z",
        Callback = function(arg, speedBoostKey)
            z = arg
            str = speedBoostKey

            if v5 then
                v5:UpdateHotkey(speedBoostKey)
            end

            lib:MakeNotify({
                Title = "Hotkey diperbarui",
                Description = "Speed Boost Key: " .. speedBoostKey,
                Delay = 2,
            })
        end,
    })

    v3:AddHotkey({
        Title = "Hotkey Invisible (PC)",
        Default = "X",
        Callback = function(hotkey, key)
            tbl2.HOTKEY = hotkey
            tbl2.HOTKEY_STR = key

            if Invisible then
                Invisible:UpdateHotkey(key)
            end

            lib:MakeNotify({
                Title = "Hotkey diperbarui",
                Description = "Key: " .. key,
                Delay = 2,
            })
        end,
    })

    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then
            return
        end

        if flag and input.KeyCode == tbl2.HOTKEY and v4 then
            local v7 = v4
            local setValue = v7.SetValue
            local flag3

            if tbl3.isInvisible then
                flag3 = false
            else
                flag3 = true
            end

            setValue(v7, flag3)
        end

        if flag2 and input.KeyCode == z and spdToggleRef then
            local v7 = spdToggleRef
            local setValue = v7.SetValue
            local flag3

            if tbl3.isSpeedBoosted then
                flag3 = false
            else
                flag3 = true
            end

            setValue(v7, flag3)
        end
    end)

    local flag3 = false
    local n = 20
    local flag4 = false
    local color = Color3.fromRGB(255, 50, 50)
    local tbl4 = {}
    local tbl5 = {}
    game:GetService("CollectionService")
    game:GetService("TweenService")
    local part = Instance.new("Part")
    part.Name = "LynxParryRing"
    part.Anchored = true
    part.CanCollide = false
    part.CanQuery = false
    part.CastShadow = false
    part.Transparency = 1
    part.Size = Vector3.new(40, 0.1, 40)
    part.Parent = workspace
    local surfaceGui = Instance.new("SurfaceGui")
    surfaceGui.Name = "RingGui"
    surfaceGui.Face = Enum.NormalId.Top
    surfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
    surfaceGui.PixelsPerStud = 20
    surfaceGui.Parent = part
    local frame = Instance.new("Frame")
    frame.Size = UDim2.fromScale(1, 1)
    frame.BackgroundTransparency = 1
    frame.Parent = surfaceGui
    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(0.5, 0)
    uiCorner.Parent = frame
    local uiStroke = Instance.new("UIStroke")
    uiStroke.Color = color
    uiStroke.Thickness = 6
    uiStroke.Transparency = 1
    uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    uiStroke.Parent = frame
    local connection2 = nil
    local v7 = nil

    local function fn4()
        if v7 then
            return v7
        end

        for k, v8 in pairs(getgc(true)) do
            if type(v8) == "table" and rawget(v8, "parryEvent") and rawget(v8, "cooldownToken") ~= nil then
                v7 = v8
                return v8
            end
        end

        return nil
    end

    local v8 = v2:AddSection("Auto Parry [BETA]")

    local function fn5()
        if not connection2 then
            connection2 = RunService.RenderStepped:Connect(function()
                if flag3 and flag4 then
                    local team = localPlayer.Team

                    if team and team.Name:lower():find("survivor") then
                        local flag5 = localPlayer:GetAttribute("EquippedItem") == "Parrying Dagger"
                        if not flag5 then
                            uiStroke.Transparency = 1
                            return
                        end
                        local character = localPlayer.Character
                        local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

                        if humanoidRootPart then
                            part.Size = Vector3.new(n * 2, 0.1, n * 2)
                            part.CFrame = CFrame.new(humanoidRootPart.Position - Vector3.new(0, 3, 0))
                            uiStroke.Transparency = 0.15
                        else
                            uiStroke.Transparency = 1
                        end

                        return
                    end

                    uiStroke.Transparency = 1
                    return
                end

                uiStroke.Transparency = 1
            end)
        end
    end

    v8:AddToggle({
        Title = "Enable Auto Parry",
        Default = false,
        Callback = function(arg)
            flag3 = arg
            local v9, v10, v11 = pairs(tbl4)
            local v12 = v11
            local v13 = v9
            local v14 = v10

            while true do
                local v15, v16 = v13(v14, v12)
                if v15 == nil then
                    break
                end

                for i, v17 in ipairs(v16) do
                    pcall(function()
                        v17:Disconnect()
                    end)
                end

                v12 = v15
            end

            tbl4 = {}

            for i, v15 in ipairs(tbl5) do
                pcall(function()
                    v15:Disconnect()
                end)
            end

            tbl5 = {}
            if not arg then
                uiStroke.Transparency = 1
                return
            end
            fn5()
            fn5()

            local tbl6 = {
                ["rbxassetid://110355011987939"] = true,
                ["rbxassetid://105374834496520"] = true,
                ["rbxassetid://113255068724446"] = true,
                ["rbxassetid://117042998468241"] = true,
                ["rbxassetid://122812055447896"] = true,
                ["rbxassetid://118907603246885"] = true,
                ["rbxassetid://129784271201071"] = true,
                ["rbxassetid://92362656727126"] = true,
                ["rbxassetid://109402730355822"] = true,
                ["rbxassetid://79935565590141"] = true,
                ["rbxassetid://117187218825161"] = true,
                ["rbxassetid://121216847022485"] = true,
                ["rbxassetid://138720291317243"] = true,
                ["rbxassetid://115244153053858"] = true,
                ["rbxassetid://117070354890871"] = true,
                ["rbxassetid://73426590603915"] = true,
                ["rbxassetid://111471189402744"] = true,
                ["rbxassetid://135002183282873"] = true,
                ["rbxassetid://113499071528107"] = true,
                ["rbxassetid://138606330835999"] = true,
                ["rbxassetid://129918027564423"] = true,
                ["rbxassetid://111920872708571"] = true,
                ["rbxassetid://130593238885843"] = true,
                ["rbxassetid://106871536134254"] = true,
                ["rbxassetid://74968262036854"] = true,
                ["rbxassetid://82666958311998"] = true,
                ["rbxassetid://73681849513551"] = true,
                ["rbxassetid://98163597193511"] = true,
                ["rbxassetid://114699370608778"] = true,
            }

            local tbl7 = {
                ["rbxassetid://106871536134254"] = 0,
                ["rbxassetid://138720291317243"] = 0,
            }

            local tbl8 = {
                ["rbxassetid://98163597193511"] = 0.5,
                ["rbxassetid://114699370608778"] = 0.5,
                ["rbxassetid://73681849513551"] = 0.5,
            }

            local function fn6(arg2, arg3, arg4)
                if not flag3 then
                    return
                end
                local v15 = fn4()
                if not v15 then
                    return
                end

                if v15.isParryOnCooldown or v15.isParryResolving then
                    return
                end
                local character = localPlayer.Character
                local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
                if not character or not humanoidRootPart then
                    return
                end

                if arg2 then
                    local humanoidRootPart2 = arg2:FindFirstChild("HumanoidRootPart")
                    if not humanoidRootPart2 then
                        return
                    end
                    local n2 = 0

                    pcall(function()
                        n2 = localPlayer:GetNetworkPing()
                    end)

                    n2 = math.clamp(n2, 0, 0.3)
                    local v16 = tbl8[arg3]
                    local n3 = v16

                    if arg4 == "WipeMachete" and not v16 then
                        n3 = 0.75
                    end

                    if n3 then
                        local n4 = math.max(0, n3 - n2)

                        if n4 > 0 then
                            task.wait(n4)
                        end
                    end

                    local v17 = arg3 and tbl7[arg3]

                    if not v17 and not n3 then
                        if n + 12 < (humanoidRootPart2.Position + humanoidRootPart2.AssemblyLinearVelocity * n2 - humanoidRootPart.Position).Magnitude then
                            return
                        end
                    else
                        local now = tick()
                        local n4 = n3 and n + 70

                        if not n4 then
                            local v18 = n
                            local n5 = type(v17) == "number" and v17 or 25
                            n4 = v18 + n5
                        end

                        local flag5 = false

                        while tick() - now < 1.5 do
                            if not humanoidRootPart2 or not humanoidRootPart2.Parent then
                                return
                            end

                            if not humanoidRootPart or not humanoidRootPart.Parent then
                                return
                            end

                            pcall(function()
                                n2 = math.clamp(localPlayer:GetNetworkPing(), 0, 0.3)
                            end)

                            local n5 = humanoidRootPart2.Position + humanoidRootPart2.AssemblyLinearVelocity * n2

                            if (n5 - humanoidRootPart.Position).Magnitude <= n4 then
                                local flag6 = true

                                if n3 and humanoidRootPart2.CFrame.LookVector:Dot((humanoidRootPart.Position - n5).Unit) < 0.4 then
                                    flag6 = false
                                end

                                if flag6 then
                                    flag5 = true
                                    break
                                end
                            end

                            game:GetService("RunService").Heartbeat:Wait()
                        end

                        if not flag5 then
                            return
                        end
                    end
                end

                if arg2 then
                    local humanoidRootPart2 = arg2:FindFirstChild("HumanoidRootPart")

                    if humanoidRootPart2 then
                        local vector = Vector3.new(humanoidRootPart2.Position.X - humanoidRootPart.Position.X, 0, humanoidRootPart2.Position.Z - humanoidRootPart.Position.Z)

                        if vector.Magnitude > 0 then
                            humanoidRootPart.CFrame = CFrame.new(humanoidRootPart.Position, humanoidRootPart.Position + vector.Unit)
                        end
                    end
                end

                pcall(function()
                    v15.isParryResolving = true
                    v15.parryEvent:FireServer()

                    if v15.parryTrack then
                        v15.parryTrack:Play()
                    end

                    game:GetService("CollectionService"):AddTag(humanoidRootPart, "doing action")
                    v15.slow:Fire(0, 1, 0)

                    task.spawn(function()
                        if v15.parryTrack then
                            v15.parryTrack.Stopped:Wait()
                        end

                        if humanoidRootPart and humanoidRootPart.Parent then
                            game:GetService("CollectionService"):RemoveTag(humanoidRootPart, "doing action")
                        end
                    end)
                end)
            end

            local function fn7(arg2)
                if tbl4[arg2] then
                    for i, v15 in ipairs(tbl4[arg2]) do
                        pcall(function()
                            v15:Disconnect()
                        end)
                    end

                    tbl4[arg2] = nil
                end
            end

            local function fn8(arg2)
                if not flag3 then
                    return
                end

                if arg2 == localPlayer then
                    return
                end
                fn7(arg2)
                local character = arg2.Character
                if not character then
                    return
                end
                local humanoid = character:FindFirstChildOfClass("Humanoid")
                if not humanoid then
                    return
                end
                local animator = humanoid:FindFirstChildOfClass("Animator")
                if not animator then
                    return
                end
                local tbl9 = {}

                table.insert(tbl9, animator.AnimationPlayed:Connect(function(arg3)
                    local animation = arg3.Animation
                    local animationId = animation and arg3.Animation.AnimationId or ""
                    local animation2 = arg3.Animation
                    local name = animation2 and arg3.Animation.Name or arg3.Name or ""
                    local v15 = tbl6[animationId]
                    local flag5 = name == "WipeMachete"
                    if not v15 and not flag5 then
                        return
                    end

                    if not flag3 then
                        return
                    end

                    task.spawn(function()
                        fn6(character, animationId, name)
                    end)
                end))

                tbl4[arg2] = tbl9
            end

            for i, player in ipairs(Players:GetPlayers()) do
                if player ~= localPlayer then
                    task.spawn(fn8, player)

                    table.insert(tbl5, player.CharacterAdded:Connect(function(character)
                        task.wait(1)
                        fn8(player)
                    end))
                end
            end

            table.insert(tbl5, Players.PlayerAdded:Connect(function(player)
                table.insert(tbl5, player.CharacterAdded:Connect(function()
                    task.wait(1)
                    fn8(player)
                end))
            end))

            table.insert(tbl5, Players.PlayerRemoving:Connect(function(player)
                fn7(player)
            end))

            table.insert(tbl5, localPlayer.CharacterAdded:Connect(function()
                v7 = nil
            end))
        end,
    })

    v8:AddInput({
        Title = "Parry Range (studs)",
        Default = "20",
        Callback = function(arg)
            local num = tonumber(arg)

            if num then
                n = math.max(1, num)
            end
        end,
    })

    v8:AddToggle({
        Title = "Show Visual Range (Ring)",
        Default = false,
        Callback = function(arg)
            flag4 = arg
            fn5()
        end,
    })

    v8:AddDropdown({
        Title = "Ring Color",
        Options = {
            "Red",
            "White",
            "Green",
            "Blue",
            "Yellow",
            "Purple",
            "Cyan",
            "Pink",
        },
        Default = "Red",
        Callback = function(arg)
            if arg == "Red" then
                color = Color3.fromRGB(255, 50, 50)
            elseif arg == "White" then
                color = Color3.fromRGB(255, 255, 255)
            elseif arg == "Green" then
                color = Color3.fromRGB(50, 255, 50)
            elseif arg == "Blue" then
                color = Color3.fromRGB(50, 100, 255)
            elseif arg == "Yellow" then
                color = Color3.fromRGB(255, 255, 50)
            elseif arg == "Purple" then
                color = Color3.fromRGB(150, 50, 255)
            elseif arg == "Cyan" then
                color = Color3.fromRGB(50, 255, 255)
            elseif arg == "Pink" then
                color = Color3.fromRGB(255, 100, 200)
            end

            uiStroke.Color = color
        end,
    })

    local flag5 = false
    local x = Enum.KeyCode.X
    local flag6 = false
    local RunService2 = game:GetService("RunService")
    local v9 = v2:AddSection("Moonwalk Mode")

    local function fn6()
        if flag6 then
            return
        end
        flag6 = true
        local n2 = 0
        local flag7 = true
        local controls = nil

        pcall(function()
            controls = require(localPlayer.PlayerScripts:WaitForChild("PlayerModule")):GetControls()
        end)

        local character = localPlayer.Character
        local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
        local lookVector = humanoidRootPart and humanoidRootPart.CFrame.LookVector or Vector3.new(0, 0, -1)
        local unit = Vector3.new(lookVector.X, 0, lookVector.Z).Unit
        local vector = Vector3.new(unit.Z, 0, -unit.X)
        local cframe = CFrame.lookAt(Vector3.zero, unit)

        RunService2:BindToRenderStep("MoonwalkMacroLoop", Enum.RenderPriority.Character.Value + 5, function(arg)
            local character2 = localPlayer.Character
            local humanoid = character2 and character2:FindFirstChildOfClass("Humanoid")
            local humanoidRootPart2 = character2 and character2:FindFirstChild("HumanoidRootPart")
            if not humanoid or not humanoidRootPart2 then
                return
            end
            humanoid.AutoRotate = false
            n2 = n2 + arg

            if n2 >= 0.07 then
                n2 = 0
                local flag8

                if flag7 then
                    flag8 = false
                else
                    flag8 = true
                end

                flag7 = flag8
            end

            local v10 = flag7
            local n3 = v10 and -1 or 1
            local n4 = vector * n3 + -unit
            local unit2 = n4

            if n4.Magnitude > 1 then
                unit2 = n4.Unit
            end

            humanoid:Move(unit2, false)
            local v11 = flag7
            local n5 = v11 and 75 or -75
            local lookVector2 = (cframe * CFrame.Angles(0, math.rad(n5), 0)).LookVector
            local cframe2 = CFrame.lookAt(Vector3.zero, Vector3.new(lookVector2.X, 0, lookVector2.Z))
            local n6 = humanoidRootPart2.CFrame - humanoidRootPart2.Position
            humanoidRootPart2.CFrame = CFrame.new(humanoidRootPart2.Position) * n6:Lerp(cframe2, 15 * arg)
        end)
    end

    local function fn7()
        if not flag6 then
            return
        end
        flag6 = false
        RunService2:UnbindFromRenderStep("MoonwalkMacroLoop")

        pcall(function()
            local character = localPlayer.Character
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
            local controls = require(localPlayer.PlayerScripts:WaitForChild("PlayerModule")):GetControls()

            if humanoid then
                humanoid.AutoRotate = true

                if controls then
                    humanoid:Move(controls:GetMoveVector(), true)
                end
            end
        end)
    end

    local clone = nil

    local function fn8(visible)
        local playerGui = localPlayer:FindFirstChild("PlayerGui")
        if not playerGui then
            return
        end
        local survivorMob = playerGui:FindFirstChild("Survivor-mob")
        local spectator = survivorMob or playerGui:FindFirstChild("Spectator")
        if not spectator then
            return
        end
        local controls = spectator:FindFirstChild("Controls")
        if not controls then
            return
        end
        local sprint = controls:FindFirstChild("sprint")
        if not sprint then
            return
        end

        if not clone or not clone.Parent or clone.Parent ~= controls then
            if clone then
                clone:Destroy()
            end

            clone = sprint:Clone()
            clone.Name = "MoonwalkBtn"

            for i, descendant in ipairs(clone:GetDescendants()) do
                if descendant:IsA("LocalScript") or descendant:IsA("Script") then
                    descendant:Destroy()
                end
            end

            clone.Parent = controls
            local y = sprint.AbsoluteSize.Y
            local offset = y

            if y == 0 then
                if sprint.Size.Y.Offset > 0 then
                    offset = sprint.Size.Y.Offset
                else
                    offset = 60
                end
            end

            local x2 = sprint.AbsoluteSize.X
            local offset2 = x2

            if x2 == 0 then
                if sprint.Size.X.Offset > 0 then
                    offset2 = sprint.Size.X.Offset
                else
                    offset2 = 60
                end
            end

            local udim2 = UDim2.new(sprint.Position.X.Scale, sprint.Position.X.Offset + offset2 * 1.6, sprint.Position.Y.Scale, sprint.Position.Y.Offset - offset * 1.9)
            clone.Position = udim2
            local icon = clone:FindFirstChild("Icon")
            local imageLabel = icon or clone:FindFirstChildWhichIsA("ImageLabel")

            if imageLabel then
                imageLabel.Visible = false
            end

            local textLabel = Instance.new("TextLabel")
            textLabel.Name = "MWText"
            textLabel.Size = UDim2.new(0.55, 0, 0.55, 0)
            textLabel.Position = UDim2.new(0.225, 0, 0.225, 0)
            textLabel.BackgroundTransparency = 1
            textLabel.Text = "MW"
            textLabel.TextColor3 = Color3.new(1, 1, 1)
            textLabel.TextScaled = true
            textLabel.Font = Enum.Font.GothamBold
            textLabel.Parent = clone

            if clone:IsA("GuiButton") then
                clone.Active = false
            end

            local v10 = nil

            clone.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
                    if v10 then
                        return
                    end
                    v10 = input
                    fn6()
                    local connection3 = nil

                    connection3 = input.Changed:Connect(function()
                        if input.UserInputState == Enum.UserInputState.End then
                            v10 = nil
                            fn7()

                            if connection3 then
                                connection3:Disconnect()
                                connection3 = nil
                            end
                        end
                    end)
                end
            end)
        end

        clone.Visible = visible
    end

    localPlayer:WaitForChild("PlayerGui").ChildAdded:Connect(function(child)
        if (child.Name == "Survivor-mob" or child.Name == "Spectator") and flag5 then
            task.delay(1, function()
                fn8(flag5)
            end)
        end
    end)

    local Moonwalk = nil
    local str2 = "X"

    v9:AddToggle({
        Title = "Enable Moonwalk (Hold Hotkey/Button)",
        Default = false,
        Callback = function(arg)
            flag5 = arg

            pcall(function()
                fn8(arg)
            end)

            local touchEnabled = game:GetService("UserInputService").TouchEnabled
            local flag7 = touchEnabled

            if touchEnabled then
                if game:GetService("UserInputService").MouseEnabled then
                    flag7 = false
                else
                    flag7 = true
                end
            end

            if not flag7 then
                if arg then
                    if not Moonwalk then
                        Moonwalk = lib.FeatureHUDManager:AddPCIndicator("Moonwalk", str2)
                        tbl.Register(Moonwalk, "Survivor")
                    end
                elseif Moonwalk then
                    lib.FeatureHUDManager:RemoveButton(Moonwalk)
                    Moonwalk = nil
                end
            end

            if not arg then
                fn7()
            end
        end,
    })

    v9:AddHotkey({
        Title = "Moonwalk Hotkey",
        Default = "X",
        Callback = function(arg, moonwalkHotkeySetTo)
            x = arg
            str2 = moonwalkHotkeySetTo

            if Moonwalk then
                Moonwalk:UpdateHotkey(moonwalkHotkeySetTo)
            end

            fn("Hotkey", "Moonwalk Hotkey set to: " .. moonwalkHotkeySetTo)
        end,
    })

    game:GetService("UserInputService").InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then
            return
        end

        if input.KeyCode == x and flag5 then
            fn6()
        end
    end)

    game:GetService("UserInputService").InputEnded:Connect(function(input, gameProcessed)
        if input.KeyCode == x then
            fn7()
        end
    end)

    local flag7 = false
    local n2 = 40
    local n3 = 0
    local v10 = v2:AddSection("Survival Utility")
    local flag8 = false

    v10:AddToggle({
        Title = "No Fall Damage",
        Default = false,
        Callback = function(arg)
            flag8 = arg

            if arg then
                local fall = ReplicatedStorage.Remotes.Mechanics:FindFirstChild("Fall")

                if fall then
                    pcall(function()
                        fall:FireServer(-100)
                    end)
                end
            end
        end,
    })

    v10:AddToggle({
        Title = "Flee Killer (Auto TP Menjauh)",
        Default = false,
        Callback = function(arg)
            flag7 = arg

            if arg then
                task.spawn(function()
                    while flag7 do
                        local v11 = fn2()
                        local character = localPlayer.Character

                        if v11 and tick() - n3 >= 3 and character and not character:GetAttribute("IsCarried") and not character:GetAttribute("IsHooked") then
                            local huge = math.huge
                            local position = nil

                            for i, player in ipairs(Players:GetPlayers()) do
                                if player ~= localPlayer and player.Character and player.Team then
                                    local v12 = string.lower(player.Team.Name)

                                    if string.find(v12, "killer") or string.find(v12, "murderer") then
                                        local humanoidRootPart = player.Character:FindFirstChild("HumanoidRootPart")

                                        if humanoidRootPart then
                                            local magnitude = (humanoidRootPart.Position - v11.Position).Magnitude

                                            if magnitude < huge then
                                                huge = magnitude
                                                position = humanoidRootPart.Position
                                            end
                                        end
                                    end
                                end
                            end

                            if position and huge <= n2 then
                                n3 = tick()
                                local n4 = v11.Position - position
                                local vector = Vector3.new(n4.X, 0, n4.Z)
                                local vector2 = vector

                                if vector.Magnitude < 0.1 then
                                    vector2 = Vector3.new(1, 0, 0)
                                end

                                local n5 = v11.Position + vector2.Unit * n2

                                pcall(function()
                                    v11.CFrame = CFrame.new(n5 + Vector3.new(0, 3, 0))
                                end)
                            end
                        end

                        task.wait(1)
                    end
                end)
            end
        end,
    })

    v10:AddInput({
        Title = "Flee Distance (studs)",
        Default = "40",
        Callback = function(arg)
            local num = tonumber(arg)

            if num then
                n2 = num
            end
        end,
    })

    local flag9 = false
    local thread = nil
    local flag10 = false
    local v11 = nil
    local g = Enum.KeyCode.G
    local str3 = "G"

    local function fn9(arg)
        flag9 = arg

        if thread then
            pcall(task.cancel, thread)
            thread = nil
        end

        if arg then
            fn("God Mode", "God Mode Activated")

            thread = task.spawn(function()
                while flag9 do
                    local character = localPlayer.Character

                    if character then
                        local humanoid = character:FindFirstChildOfClass("Humanoid")
                        local attribute = character:GetAttribute("IsCarried")

                        if humanoid and not attribute and humanoid.Health < humanoid.MaxHealth then
                            humanoid.Health = humanoid.MaxHealth
                        end
                    end

                    task.wait(0.5)
                end
            end)
        else
            fn("God Mode", "God Mode Deactivated")
        end
    end

    v10:AddToggle({
        Title = "Enable God Mode Shortcut",
        Default = false,
        Callback = function(arg)
            flag10 = arg

            if arg then
                if not v11 then
                    v11 = lib.FeatureHUDManager:AddButton("God Mode", function()
                        local flag11

                        if flag9 then
                            flag11 = false
                        else
                            flag11 = true
                        end

                        fn9(flag11)
                    end, str3)

                    if tbl and tbl.Register then
                        tbl.Register(v11, "Survivor")
                        tbl.Register(v11, "Killer")
                    end
                end
            elseif v11 then
                lib.FeatureHUDManager:RemoveButton(v11)
                v11 = nil
            end
        end,
    })

    v10:AddHotkey({
        Title = "God Mode Hotkey",
        Default = "G",
        Callback = function(arg, godModeHotkeySetTo)
            g = arg
            str3 = godModeHotkeySetTo

            if v11 and v11.UpdateHotkey then
                v11:UpdateHotkey(godModeHotkeySetTo)
            end

            fn("Hotkey", "God Mode Hotkey set to: " .. godModeHotkeySetTo)
        end,
    })

    local UserInputService2 = game:GetService("UserInputService")

    UserInputService2.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then
            return
        end

        if flag10 and input.KeyCode == g then
            local flag11

            if flag9 then
                flag11 = false
            else
                flag11 = true
            end

            fn9(flag11)
        end
    end)

    local flag11 = false
    local thread2 = nil

    v10:AddToggle({
        Title = "Auto Crouch Abysswalker Slash",
        Default = false,
        Callback = function(arg)
            flag11 = arg

            if thread2 then
                pcall(task.cancel, thread2)
                thread2 = nil
            end

            if arg then
                thread2 = task.spawn(function()
                    local flag12 = false
                    local n4 = 0

                    local function fn10(arg2)
                        if UserInputService2.TouchEnabled then
                            local playerGui = localPlayer:FindFirstChild("PlayerGui")
                            local survivorMob = playerGui and playerGui:FindFirstChild("Survivor-mob")
                            local controls = survivorMob and survivorMob:FindFirstChild("Controls")
                            local crouch = controls and controls:FindFirstChild("crouch")

                            if crouch then
                                local flag13 = false

                                if type(getconnections) == "function" then
                                    local v12 = getconnections(crouch.MouseButton1Click)
                                    local v13 = v12 or getconnections(crouch.MouseButton1Down)

                                    if v13 and #v13 > 0 then
                                        for i, v14 in ipairs(v13) do
                                            pcall(function()
                                                v14:Function()
                                            end)
                                        end

                                        flag13 = true
                                    end
                                end

                                if not flag13 then
                                    pcall(function()
                                        local VirtualInputManager = game:GetService("VirtualInputManager")
                                        local n5 = crouch.AbsolutePosition.X + crouch.AbsoluteSize.X / 2
                                        local n6 = crouch.AbsolutePosition.Y + crouch.AbsoluteSize.Y / 2
                                        VirtualInputManager:SendMouseButtonEvent(n5, n6, 0, true, game, 1)
                                        task.wait(0.02)
                                        VirtualInputManager:SendMouseButtonEvent(n5, n6, 0, false, game, 1)
                                    end)
                                end

                                return
                            end
                        end

                        pcall(function()
                            local VirtualInputManager = game:GetService("VirtualInputManager")
                            local flag13 = localPlayer:GetAttribute("crouchtoggle") == true

                            if arg2 then
                                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.C, false, game)

                                if flag13 then
                                    task.wait(0.05)
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.C, false, game)
                                end
                            elseif flag13 then
                                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.C, false, game)
                                task.wait(0.05)
                                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.C, false, game)
                            else
                                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.C, false, game)
                            end
                        end)
                    end

                    while flag11 do
                        local character = localPlayer.Character
                        local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

                        if character and humanoidRootPart then
                            local v12 = nil
                            local humanoidRootPart2 = nil

                            for i, player in ipairs(Players:GetPlayers()) do
                                if player ~= localPlayer and player.Character and player.Team then
                                    local v13 = string.lower(player.Team.Name)

                                    if string.find(v13, "killer") or string.find(v13, "murderer") then
                                        local character2 = player.Character
                                        v12 = character2
                                        humanoidRootPart2 = character2:FindFirstChild("HumanoidRootPart")
                                        break
                                    end

                                    continue
                                end
                            end

                            local flag13 = false
                            local huge = math.huge

                            if v12 and humanoidRootPart2 then
                                local humanoid = v12:FindFirstChildOfClass("Humanoid")

                                if humanoid then
                                    huge = (humanoidRootPart.Position - humanoidRootPart2.Position).Magnitude

                                    for i, v13 in ipairs(humanoid:GetPlayingAnimationTracks()) do
                                        if v13.Animation and v13.Animation.AnimationId:match("80411309607666") then
                                            flag13 = true
                                            break
                                        end
                                    end
                                end
                            end

                            if flag13 then
                                n4 = tick()
                            end

                            local flag14 = tick() - n4 < 1.2

                            if flag14 and huge <= 15 then
                                if not character:GetAttribute("Crouching") and not flag12 then
                                    fn10(true)
                                    flag12 = true
                                end
                            elseif flag12 then
                                if character:GetAttribute("Crouching") then
                                    fn10(false)
                                end

                                flag12 = false
                            end
                        end

                        task.wait(0.03)
                    end
                end)
            end
        end,
    })

    getgenv().AutoFastVaultEnabled = false
    getgenv().FastVaultHooked = false

    local function fn10()
        task.spawn(function()
            pcall(function()
                local modules = game:GetService("ReplicatedStorage"):WaitForChild("Modules", 5)
                local survivors = modules and modules:WaitForChild("Survivors", 5)
                local survivorAnimationsController = survivors and survivors:WaitForChild("SurvivorAnimationsController", 5)

                if survivorAnimationsController then
                    local module = require(survivorAnimationsController)

                    if type(module) == "table" then
                        if type(rawget(module, "_onVaultAnimation")) == "function" and not rawget(module, "__VaultHooked") then
                            module.__VaultHooked = true
                            local onVaultAnimation = module._onVaultAnimation

                            module._onVaultAnimation = function(arg, arg2, arg3, ...)
                                if not getgenv().AutoFastVaultEnabled then
                                    return onVaultAnimation(arg, arg2, arg3, ...)
                                end
                                local character = game:GetService("Players").LocalPlayer.Character
                                local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

                                if humanoidRootPart and arg2 and typeof(arg2) == "Instance" and arg2:IsA("BasePart") then
                                    local vector = Vector3.new(arg2.Position.X, humanoidRootPart.Position.Y, arg2.Position.Z)
                                    humanoidRootPart.CFrame = CFrame.new(humanoidRootPart.Position, vector)
                                    humanoidRootPart.Velocity = humanoidRootPart.CFrame.LookVector * 20
                                end

                                local isFacingStraightEnough = nil

                                if type(arg) == "table" and type(arg._isFacingStraightEnough) == "function" then
                                    isFacingStraightEnough = arg._isFacingStraightEnough

                                    arg._isFacingStraightEnough = function()
                                        return true
                                    end
                                end

                                local tbl6 = {pcall(onVaultAnimation, arg, arg2, true, ...)}

                                if isFacingStraightEnough then
                                    arg._isFacingStraightEnough = isFacingStraightEnough
                                end

                                return unpack(tbl6, 2)
                            end
                        end

                        if type(rawget(module, "_onPalletSlide")) == "function" and not rawget(module, "__PalletAnimHooked") then
                            module.__PalletAnimHooked = true
                            local onPalletSlide = module._onPalletSlide

                            module._onPalletSlide = function(arg, arg2, arg3, ...)
                                local flag12 = arg3

                                if getgenv().AutoFastVaultEnabled then
                                    flag12 = true
                                    local character = game:GetService("Players").LocalPlayer.Character
                                    local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

                                    if humanoidRootPart then
                                        humanoidRootPart.Velocity = humanoidRootPart.CFrame.LookVector * 20
                                    end
                                end

                                return onPalletSlide(arg, arg2, flag12, ...)
                            end
                        end

                        if type(rawget(module, "_initRemotes")) == "function" and not rawget(module, "__InitRemotesHooked") then
                            module.__InitRemotesHooked = true
                            local initRemotes = module._initRemotes

                            module._initRemotes = function(arg, ...)
                                local tbl6 = {initRemotes(arg, ...)}

                                if arg.vaultEventPallet and typeof(arg.vaultEventPallet) == "Instance" and arg.vaultEventPallet:IsA("RemoteEvent") then
                                    local vaultEventPallet = arg.vaultEventPallet

                                    local vaultEventPallet2 = {
                                        FireServer = function(arg2, arg3, arg4)
                                            local flag12 = arg4

                                            if getgenv().AutoFastVaultEnabled then
                                                flag12 = true
                                            end

                                            vaultEventPallet:FireServer(arg3, flag12)
                                        end,
                                    }

                                    setmetatable(vaultEventPallet2, {
                                        __index = function(arg2, arg3)
                                            local v12 = vaultEventPallet[arg3]
                                            if type(v12) == "function" then
                                                return function(arg4, ...)
                                                    return v12(vaultEventPallet, ...)
                                                end
                                            end
                                            return v12
                                        end,
                                    })

                                    arg.vaultEventPallet = vaultEventPallet2
                                end

                                return unpack(tbl6)
                            end
                        end
                    end
                end

                for k, v12 in pairs(getgc(true)) do
                    if type(v12) == "table" and rawget(v12, "vaultEventPallet") and not rawget(v12, "__PalletHooked") then
                        local value = rawget(v12, "vaultEventPallet")

                        if typeof(value) == "Instance" and value:IsA("RemoteEvent") then
                            v12.__PalletHooked = true

                            local vaultEventPallet = {
                                FireServer = function(arg, arg2, arg3)
                                    local flag12 = arg3

                                    if getgenv().AutoFastVaultEnabled then
                                        flag12 = true
                                    end

                                    value:FireServer(arg2, flag12)
                                end,
                            }

                            setmetatable(vaultEventPallet, {
                                __index = function(arg, arg2)
                                    local v13 = value[arg2]
                                    if type(v13) == "function" then
                                        return function(arg3, ...)
                                            return v13(value, ...)
                                        end
                                    end
                                    return v13
                                end,
                            })

                            v12.vaultEventPallet = vaultEventPallet
                        end
                    end
                end
            end)
        end)
    end

    v10:AddToggle({
        Title = "Auto Fast Vault",
        Default = false,
        Callback = function(autoFastVaultEnabled)
            getgenv().AutoFastVaultEnabled = autoFastVaultEnabled

            if autoFastVaultEnabled and not getgenv().FastVaultHooked then
                getgenv().FastVaultHooked = true
                fn10()
            end
        end,
    })

    local connection3 = nil

    local function fn11()
        local character = localPlayer.Character
        if not character then
            return
        end
        local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
        if not humanoidRootPart then
            return
        end
        local remotes = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
        local healing = remotes and remotes:FindFirstChild("Healing")
        local healEvent = healing and healing:FindFirstChild("HealEvent")

        if healEvent then
            healEvent:FireServer(humanoidRootPart, true)
            character:SetAttribute("isHealing", true)

            if connection3 then
                connection3:Disconnect()
            end

            local humanoid = character:FindFirstChildOfClass("Humanoid")

            if humanoid then
                connection3 = humanoid:GetPropertyChangedSignal("MoveDirection"):Connect(function()
                    if humanoid.MoveDirection.Magnitude > 0 then
                        pcall(function()
                            healEvent:FireServer(humanoidRootPart, false)
                            character:SetAttribute("isHealing", false)
                        end)

                        if connection3 then
                            connection3:Disconnect()
                            connection3 = nil
                        end
                    end
                end)
            end
        end
    end

    local flag12 = false
    local v12 = nil
    local h = Enum.KeyCode.H
    local str4 = "H"

    v10:AddToggle({
        Title = "Enable Self Heal Shortcut",
        Default = false,
        Callback = function(arg)
            flag12 = arg

            if arg then
                if not v12 then
                    v12 = lib.FeatureHUDManager:AddButton("Self Heal", function()
                        fn11()
                    end, str4)

                    tbl.Register(v12, "Survivor")
                end
            elseif v12 then
                lib.FeatureHUDManager:RemoveButton(v12)
                v12 = nil
            end
        end,
    })

    v10:AddHotkey({
        Title = "Self Heal Hotkey",
        Default = "H",
        Callback = function(arg, selfHealHotkeySetTo)
            h = arg
            str4 = selfHealHotkeySetTo

            if v12 then
                v12:UpdateHotkey(selfHealHotkeySetTo)
            end

            fn("Hotkey", "Self Heal Hotkey set to: " .. selfHealHotkeySetTo)
        end,
    })

    UserInputService2.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then
            return
        end

        if flag12 and input.KeyCode == h then
            fn11()
        end
    end)

    local v13 = v2:AddSection("Auto Generator Rush")
    local flag13 = false
    local n4 = 30
    local screenGui = nil
    local thread3 = nil

    local function fn12(arg)
        if not arg.Team then
            return false
        end
        local v14 = string.lower(arg.Team.Name)
        local v15 = string.find(v14, "killer")
        local v16 = v15 or string.find(v14, "murderer")
        return v16
    end

    local function fn13()
        local v14 = fn2()
        if not v14 then
            return math.huge
        end
        local huge = math.huge

        for i, player in ipairs(Players:GetPlayers()) do
            if player ~= localPlayer and player.Character and fn12(player) then
                local humanoidRootPart = player.Character:FindFirstChild("HumanoidRootPart")

                if humanoidRootPart then
                    local magnitude = (humanoidRootPart.Position - v14.Position).Magnitude

                    if magnitude < huge then
                        huge = magnitude
                    end
                end
            end
        end

        return huge
    end

    local function fn14(arg)
        if screenGui then
            return
        end
        local playerGui = localPlayer:FindFirstChild("PlayerGui")
        if not playerGui then
            return
        end
        screenGui = Instance.new("ScreenGui")
        screenGui.Name = "GenRushCancelGui"
        screenGui.ResetOnSpawn = false
        screenGui.DisplayOrder = 9999
        screenGui.IgnoreGuiInset = true
        screenGui.Parent = playerGui
        local textButton = Instance.new("TextButton")
        textButton.Size = UDim2.new(0, 56, 0, 56)
        textButton.Position = UDim2.new(0, 20, 0.5, 0)
        textButton.AnchorPoint = Vector2.new(0, 0.5)
        textButton.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
        textButton.BorderSizePixel = 0
        textButton.Text = "X"
        textButton.TextColor3 = Color3.new(1, 1, 1)
        textButton.TextSize = 22
        textButton.Font = Enum.Font.GothamBold
        textButton.AutoButtonColor = false
        textButton.Parent = screenGui
        Instance.new("UICorner", textButton).CornerRadius = UDim.new(1, 0)
        local textLabel = Instance.new("TextLabel")
        textLabel.Size = UDim2.new(1, 0, 0, 16)
        textLabel.Position = UDim2.new(0, 0, 1, 4)
        textLabel.BackgroundTransparency = 1
        textLabel.Text = "[Q]"
        textLabel.TextColor3 = Color3.fromRGB(220, 50, 50)
        textLabel.TextSize = 11
        textLabel.Font = Enum.Font.GothamBold
        textLabel.Parent = textButton

        textButton.MouseButton1Click:Connect(function()
            if arg then
                arg()
            end
        end)
    end

    local function fn15()
        if screenGui then
            screenGui:Destroy()
            screenGui = nil
        end
    end

    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then
            return
        end

        if input.KeyCode == Enum.KeyCode.Q and screenGui then
            flag13 = false
            fn15()
        end
    end)

    local function fn16()
        local tbl6 = {}
        local map = Workspace:FindFirstChild("Map")
        if not map then
            return tbl6
        end
        local CollectionService = game:GetService("CollectionService")
        local v14, v15, v16 = ipairs(map:GetDescendants())
        local v17 = v16
        local v18 = v14
        local v19 = v15

        while true do
            local v20, v21 = v18(v19, v17)
            if v20 == nil then
                break
            end
            v17 = v20

            if v21:IsA("Model") and v21.Name == "Generator" then
                local flag14 = false

                if CollectionService:HasTag(v21, "Blocked") or v21.Parent and CollectionService:HasTag(v21.Parent, "Blocked") then
                    flag14 = true
                end

                if v21:GetAttribute("isGenBlocked") or v21:GetAttribute("Blocked") then
                    flag14 = true
                end

                local v22, v23, v24 = pairs(v21:GetAttributes())
                local v25 = v18
                local v26 = v19

                for k in v22, v23, v24 do
                    if string.match(k, "ScourgeHook_") then
                        flag14 = true
                        break
                    end
                    continue
                end

                v17 = v20
                v18 = v25
                v19 = v26

                if not flag14 then
                    local attribute = v21:GetAttribute("RepairProgress")
                    local n5 = attribute or 0

                    if n5 < 100 then
                        local basePart = v21:FindFirstChildWhichIsA("BasePart")

                        for i, child in ipairs(v21:GetChildren()) do
                            if child.Name:match("GeneratorPoint") then
                                table.insert(tbl6, {gen = v21, pt = child, part = basePart, progress = n5})
                                break
                            end
                            continue
                        end

                        v17 = v20
                        v18 = v25
                        v19 = v26
                    end
                end
            end
        end

        table.sort(tbl6, function(arg, arg2)
            local flag14 = arg2.progress < arg.progress
            return flag14
        end)

        return tbl6
    end

    local function fn17()
        local n5 = 0
        local map = Workspace:FindFirstChild("Map")

        if map then
            for i, descendant in ipairs(map:GetDescendants()) do
                if descendant:IsA("Model") and descendant.Name == "Generator" then
                    local attribute = descendant:GetAttribute("RepairProgress")
                    local n6 = attribute or 0

                    if n6 >= 100 then
                        n5 = n5 + 1
                    end
                end
            end
        end

        return n5
    end

    local function fn18()
        local remotes = ReplicatedStorage:FindFirstChild("Remotes")
        local generator = remotes and remotes:FindFirstChild("Generator")
        local repairEvent = generator and generator:FindFirstChild("RepairEvent")
        local skillCheckResultEvent = generator and generator:FindFirstChild("SkillCheckResultEvent")
        return repairEvent, skillCheckResultEvent
    end

    v13:AddToggle({
        Title = "Auto Gen Rush",
        Default = false,
        NoSave = true,
        Callback = function(arg)
            flag13 = arg

            if not flag13 then
                fn15()

                if thread3 then
                    pcall(task.cancel, thread3)
                    thread3 = nil
                end

                local v14, v15 = fn18()

                if v14 and v15 then
                    local map = Workspace:FindFirstChild("Map")

                    if map then
                        local v16, v17, v18 = ipairs(map:GetDescendants())
                        local v19 = v18
                        local v20 = v16
                        local v21 = v17

                        while true do
                            local v22, v23 = v20(v21, v19)
                            if v22 == nil then
                                break
                            end
                            v19 = v22

                            if v23:IsA("Model") and v23.Name == "Generator" then
                                for i, child in ipairs(v23:GetChildren()) do
                                    if child.Name:match("GeneratorPoint") then
                                        pcall(v14.FireServer, v14, child, false)
                                        pcall(v15.FireServer, v15, "neutral", 0, v23, child)
                                        break
                                    end

                                    continue
                                end

                                v19 = v22
                            end
                        end
                    end
                end

                return
            end

            thread3 = task.spawn(function()
                local v14, v15 = fn18()
                local v16 = v14
                local v17 = v15
                local n5 = 0
                local tbl6 = {}
                local v18 = nil
                local v19 = nil

                local function fn19(cFrame)
                    local v20 = fn2()
                    local character = localPlayer.Character
                    if not v20 or not character or character:GetAttribute("IsCarried") or character:GetAttribute("IsHooked") then
                        return
                    end
                    v20.CFrame = cFrame
                    local humanoid = character:FindFirstChildOfClass("Humanoid")

                    if humanoid then
                        humanoid:MoveTo(cFrame.Position)
                    end

                    for i = 1, 3 do
                        task.wait(0.1)
                        v20.CFrame = cFrame
                    end
                end

                local function fn20()
                    local tbl7 = {}
                    local map = Workspace:FindFirstChild("Map")
                    if not map then
                        return tbl7
                    end

                    for i, descendant in ipairs(map:GetDescendants()) do
                        if descendant:IsA("Model") and descendant.Name == "Gate" then
                            local lever = descendant:FindFirstChild("Lever")
                            local exitPoint = lever or descendant:FindFirstChild("ExitPoint", true) or descendant:FindFirstChildWhichIsA("BasePart", true)
                            local attribute = descendant:GetAttribute("ExitProgress")
                            local attribute2 = attribute or descendant:GetAttribute("GateProgress") or descendant:GetAttribute("Progress") or 0
                            local attribute3 = descendant:GetAttribute("isOpened")
                            local attribute4 = attribute3 or descendant:GetAttribute("Opened") or attribute2 >= 100
                            local flag14 = false

                            if descendant:GetAttribute("Powered") or descendant:GetAttribute("isPowered") or descendant:GetAttribute("State") == "Powered" then
                                flag14 = true
                            end

                            if attribute2 > 0 or attribute4 then
                                flag14 = true
                            end

                            if exitPoint then
                                local proximityPrompt = exitPoint:FindFirstChildWhichIsA("ProximityPrompt")

                                if proximityPrompt and proximityPrompt.Enabled then
                                    flag14 = true
                                end
                            end

                            if exitPoint then
                                table.insert(tbl7, {
                                    gate = descendant,
                                    pt = exitPoint,
                                    progress = attribute2,
                                    isOpened = attribute4,
                                    isPowered = flag14,
                                })
                            end
                        end
                    end

                    return tbl7
                end

                local function fn21()
                    local leverEvent = ReplicatedStorage:FindFirstChild("Remotes"):FindFirstChild("Exit"):FindFirstChild("LeverEvent")

                    if v19 and leverEvent then
                        pcall(leverEvent.FireServer, leverEvent, v19.pt, false)
                    end
                end

                local function fn22()
                    local v20 = fn2()
                    if not v20 then
                        return
                    end
                    local map = workspace:FindFirstChild("Map")

                    if map then
                        for i, descendant in ipairs(map:GetDescendants()) do
                            local v21 = string.lower(descendant.Name)

                            if descendant:IsA("BasePart") and (string.find(v21, "fininshline") or string.find(v21, "finishline") or v21 == "finish line" or v21 == "escape" or v21 == "exittrigger" or v21 == "escapetrigger") then
                                pcall(function()
                                    v20.CFrame = descendant.CFrame
                                    task.wait(0.5)
                                end)
                            end
                        end
                    end
                end

                local function fn23()
                    if not v18 or not v16 or not v17 then
                        return
                    end
                    pcall(v16.FireServer, v16, v18.pt, false)
                    pcall(v17.FireServer, v17, "neutral", 0, v18.gen, v18.pt)
                end

                local function fn24()
                    local character = localPlayer.Character
                    if not character then
                        return false
                    end

                    if not character:FindFirstChild("HumanoidRootPart") then
                        return false
                    end
                    local currentCamera = workspace.CurrentCamera
                    if currentCamera and currentCamera.CameraType == Enum.CameraType.Scriptable then
                        return false
                    end
                    local playerGui = localPlayer:FindFirstChild("PlayerGui")

                    if playerGui then
                        local survivor = playerGui:FindFirstChild("Survivor")
                        local survivorCon = survivor or playerGui:FindFirstChild("Survivor-con") or playerGui:FindFirstChild("Survivor-mob")
                        if not survivorCon then
                            return false
                        end
                    end

                    if character:GetAttribute("IsCarried") or character:GetAttribute("IsHooked") or character:GetAttribute("IsCrawling") or character:GetAttribute("State") == "Crawling" then
                        return false
                    end

                    if not character:GetAttribute("isRepairing") and character:FindFirstChild("CheckInterractable") then
                        character:FindFirstChild("CheckInterractable"):GetAttribute("isRepairing")
                    end

                    if not character:GetAttribute("isExiting") and character:FindFirstChild("CheckInterractable") then
                        character:FindFirstChild("CheckInterractable"):GetAttribute("isExiting")
                    end

                    return true
                end

                fn14(function()
                    flag13 = false
                    fn23()
                    fn21()
                    v18 = nil
                    v19 = nil
                    fn15()
                end)

                while flag13 do
                    if fn24() then
                        if not v16 or not v17 then
                            local v20, v21 = fn18()
                            v16 = v20
                            v17 = v21
                        end

                        if v16 and v17 then
                            if tick() - n5 > 3 then
                                tbl6 = fn16()
                                n5 = tick()
                            end

                            local flag14 = false
                            local v20 = fn20()

                            for i, v21 in ipairs(v20) do
                                if v21.isPowered then
                                    flag14 = true
                                    break
                                end
                                continue
                            end

                            if fn17() < 5 and not flag14 then
                                if v18 then
                                    local attribute = v18.gen:GetAttribute("RepairProgress")
                                    local n6 = attribute or 0

                                    if n6 >= 100 or not v18.part or not v18.part.Parent then
                                        pcall(v16.FireServer, v16, v18.pt, false)
                                        v18 = nil
                                        n5 = 0
                                    end
                                end

                                if not v18 then
                                    v18 = tbl6[1]

                                    if v18 then
                                        fn19(v18.part.CFrame * CFrame.new(0, 0, 4))
                                    end
                                end

                                if v18 then
                                    local flag15 = true
                                    local v21 = fn13()

                                    if v21 <= n4 then
                                        flag15 = false
                                        fn23()
                                        local v22 = nil
                                        local n6 = 0
                                        local v23, v24, v25 = ipairs(tbl6)
                                        local v26 = v25
                                        local v27 = v23
                                        local v28 = v24

                                        while true do
                                            local v29, v30 = v27(v28, v26)
                                            if v29 == nil then
                                                break
                                            end
                                            v26 = v29

                                            if v30.gen ~= v18.gen and v30.part then
                                                local huge = math.huge

                                                for i, player in ipairs(Players:GetPlayers()) do
                                                    if player ~= localPlayer and player.Character and fn12(player) then
                                                        local humanoidRootPart = player.Character:FindFirstChild("HumanoidRootPart")

                                                        if humanoidRootPart then
                                                            local magnitude = (humanoidRootPart.Position - v30.part.Position).Magnitude

                                                            if magnitude < huge then
                                                                huge = magnitude
                                                            end
                                                        end
                                                    end
                                                end

                                                v26 = v29

                                                if n6 < huge then
                                                    n6 = huge
                                                    v22 = v30
                                                end
                                            end
                                        end

                                        if v22 and v21 < n6 then
                                            v18 = v22
                                            fn19(v18.part.CFrame * CFrame.new(0, 0, 4))
                                        end
                                    end

                                    if flag15 then
                                        pcall(v16.FireServer, v16, v18.pt, true)
                                        pcall(v17.FireServer, v17, "success", 1, v18.gen, v18.pt)
                                    end

                                    task.wait(0.2)
                                else
                                    task.wait(0.5)
                                end
                            else
                                if v18 then
                                    fn23()
                                    v18 = nil
                                end

                                fn21()
                                task.wait(0.2)
                                fn22()
                                task.wait(2)
                            end
                        else
                            task.wait(1)
                        end
                    else
                        task.wait(1)
                    end
                end

                fn23()
                fn21()
                fn15()
            end)
        end,
    })

    v13:AddInput({
        Title = "Killer Escape Distance",
        Default = tostring(n4),
        NoSave = true,
        Callback = function(arg)
            local num = tonumber(arg)

            if num and num > 0 then
                n4 = num
            end
        end,
    })

    local tbl6 = {enabled = false, thread = nil, connection = nil}

    v2:AddSection("Bypass Generator [OP]", false, false):AddToggle({
        Title = "Enable Bypass Generator",
        Default = false,
        NoSave = true,
        Callback = function(enabled)
            tbl6.enabled = enabled

            if not enabled then
                -- Restore the controls patched by Bypass Generator before stopping its worker.
                if type(_G.LynxRestoreMovement) == "function" then
                    pcall(_G.LynxRestoreMovement)
                    _G.LynxRestoreMovement = nil
                end
                local currentCharacter = localPlayer.Character
                local currentRoot = currentCharacter and currentCharacter:FindFirstChild("HumanoidRootPart")
                local currentHumanoid = currentCharacter and currentCharacter:FindFirstChildOfClass("Humanoid")
                if currentRoot then
                    pcall(function() currentRoot.Anchored = false end)
                end
                if currentHumanoid then
                    pcall(function() currentHumanoid.AutoRotate = true end)
                end
            end

            if tbl6.thread then
                pcall(task.cancel, tbl6.thread)
                tbl6.thread = nil
            end

            if tbl6.connection then
                tbl6.connection:Disconnect()
                tbl6.connection = nil
            end

            if not enabled then
                lib:MakeNotify({
                    Title = "Bypass Generator",
                    Description = "Stopped.",
                    Delay = 2,
                })

                return
            end

            lib:MakeNotify({
                Title = "Bypass Generator",
                Description = "Active!",
                Delay = 2,
            })

            tbl6.thread = task.spawn(function()
                _G.LynxRestoreMovement = nil
                local __locals = {}
                local generator, repairEvent, flag14, v14, connection4, connection5, connection6, TweenService, controls, getMoveVector, fn19, fn20, SurvivorActions, v15, fn21, fn22
                local character, humanoidRootPart, v16, humanoid, v17, checkInterractable, v18, v19, huge, v587, v20, v21, basePart, magnitude, tbl7, v22
                local v597, v23, v24, v25, huge2, v605, v26, v27, magnitude2, tbl8, v28, flag15, thread4, fn23
                local v622, v623, v624, v29, v633, v634, v30, v31, n5, n6, n7, thread5
                local v647, v32, character2, humanoidRootPart2, humanoid2, checkInterractable2, map, v33, huge3, v660, v34, v35, basePart2, magnitude3, tbl9
                local v669, v36, v37, huge4, v676, v38, v39, magnitude4, tbl10
                local v694, v40, character3, humanoidRootPart3, humanoid3, checkInterractable3, map2, v41, huge5, v707, v42, v43, basePart3, magnitude5, tbl11
                local v716, v44, v45, huge6, v723, v46, v47, magnitude6, tbl12
                local v741, v48, character4, humanoidRootPart4, humanoid4, checkInterractable4, map3, v49, huge7, v754, v50, v51, basePart4, magnitude7, tbl13
                local v763, v52, v53, huge8, v770, v54, v55, magnitude8, tbl14
                local v788, v56, character5, humanoidRootPart5, humanoid5, checkInterractable5, map4, v57, huge9, v801, v58, v59, basePart5, magnitude9, tbl15
                local v810, v60, v61, huge10, v817, v62, v63, magnitude10, tbl16
                local v835, v64, character6, humanoidRootPart6, humanoid6, checkInterractable6, map5, v65, huge11, v848, v66, v67, basePart6, magnitude11, tbl17
                local v857, v68, v69, huge12, v864, v70, v71, magnitude12, tbl18, n8
                n8 = 1

                while true do
                    if n8 <= 93 then
                        if n8 <= 46 then
                            if n8 <= 23 then
                                if n8 == 1 then
                                    generator = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Generator")
                                    repairEvent = generator:WaitForChild("RepairEvent")
                                    __locals.v549 = generator:WaitForChild("RepairAnim")
                                    __locals.v550 = generator:WaitForChild("SkillCheckResultEvent")
                                    __locals.v551 = generator:WaitForChild("SkillCheckEvent")
                                    flag14 = false
                                    v14 = nil
                                    connection4 = nil
                                    connection5 = nil
                                    connection6 = nil
                                    TweenService = game:GetService("TweenService")
                                    controls = nil
                                    getMoveVector = nil

                                    pcall(function()
                                        controls = require(localPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetControls()
                                        getMoveVector = controls.GetMoveVector
                                    end)

                                    fn19 = function()
                                        if controls and getMoveVector then
                                            controls.GetMoveVector = function()
                                                return Vector3.zero
                                            end
                                        end
                                    end

                                    fn20 = function()
                                        if controls and getMoveVector then
                                            controls.GetMoveVector = getMoveVector
                                        end
                                        if _G.LynxRestoreMovement == fn20 then
                                            _G.LynxRestoreMovement = nil
                                        end
                                    end
                                    _G.LynxRestoreMovement = fn20

                                    SurvivorActions = nil
                                    v15 = nil

                                    pcall(function()
                                        SurvivorActions = require(ReplicatedStorage.Modules.Survivors.SurvivorActions)
                                        local startRepair = SurvivorActions.startRepair

                                        SurvivorActions.startRepair = function(arg, arg2)
                                            v15 = arg
                                            return startRepair(arg, arg2)
                                        end
                                    end)

                                    __locals.v568 = function()
                                        local playerGui = localPlayer:FindFirstChild("PlayerGui")
                                        local progressPromptGui = playerGui and playerGui:FindFirstChild("ProgressPromptGui")
                                        local frame2 = progressPromptGui and progressPromptGui:FindFirstChild("Frame")
                                        return frame2
                                    end

                                    fn21 = function(arg, arg2)
                                        v14 = arg2

                                        if connection4 then
                                            connection4:Disconnect()
                                        end

                                        connection4 = arg:GetAttributeChangedSignal("isRepairing"):Connect(function()
                                            if flag14 and not arg:GetAttribute("isRepairing") then
                                                task.defer(function()
                                                    if flag14 then
                                                        arg:SetAttribute("isRepairing", true)
                                                    end
                                                end)
                                            end
                                        end)

                                        if connection5 then
                                            connection5:Disconnect()
                                        end

                                        local v72 = __locals.v568()

                                        if v72 then
                                            v72.Visible = true

                                            connection5 = v72:GetPropertyChangedSignal("Visible"):Connect(function()
                                                if flag14 and not v72.Visible then
                                                    v72.Visible = true
                                                end
                                            end)
                                        end

                                        if connection6 then
                                            connection6:Disconnect()
                                        end

                                        connection6 = __locals.v549.OnClientEvent:Connect(function(arg3, arg4, arg5, arg6, arg7)
                                            if not flag14 then
                                                return
                                            end

                                            if arg4 == true and arg7 == false then
                                                if arg5 and arg5.Name then
                                                    v14 = arg5
                                                end
                                            elseif arg7 == true then
                                                task.defer(function()
                                                    if not flag14 then
                                                        return
                                                    end
                                                    arg:SetAttribute("isRepairing", true)
                                                    local character7 = localPlayer.Character
                                                    local humanoidRootPart7 = character7 and localPlayer.Character:FindFirstChild("HumanoidRootPart")

                                                    if humanoidRootPart7 then
                                                        humanoidRootPart7.Anchored = true
                                                    end
                                                end)
                                            end
                                        end)
                                    end

                                    fn22 = function()
                                        if connection4 then
                                            connection4:Disconnect()
                                            connection4 = nil
                                        end

                                        if connection5 then
                                            connection5:Disconnect()
                                            connection5 = nil
                                        end

                                        if connection6 then
                                            connection6:Disconnect()
                                            connection6 = nil
                                        end

                                        v14 = nil
                                        local v72 = __locals.v568()

                                        if v72 then
                                            v72.Visible = false
                                        end
                                    end

                                    tbl6.connection = __locals.v551.OnClientEvent:Connect(function(arg, arg2)
                                        if not tbl6.enabled then
                                            return
                                        end
                                        task.wait(math.random(15, 30) / 100)

                                        pcall(function()
                                            __locals.v550:FireServer("success", 1, arg, arg2)
                                        end)
                                    end)

                                    n8 = 2
                                elseif n8 == 2 then
                                    if tbl6.enabled then
                                        n8 = 3
                                    else
                                        n8 = 186
                                    end
                                elseif n8 == 3 then
                                    task.wait(0.1)
                                    character = localPlayer.Character

                                    if character then
                                        n8 = 4
                                    else
                                        n8 = 2
                                    end
                                elseif n8 == 4 then
                                    humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
                                    v16 = humanoidRootPart
                                    humanoid = character:FindFirstChild("Humanoid")
                                    v17 = humanoid
                                    checkInterractable = character:FindFirstChild("CheckInterractable")
                                    v18 = checkInterractable

                                    if humanoidRootPart and humanoid and checkInterractable and checkInterractable:GetAttribute("isRepairing") then
                                        n8 = 5
                                    else
                                        n8 = 2
                                    end
                                elseif n8 == 5 then
                                    __locals.v582 = Workspace:FindFirstChild("Map")

                                    if __locals.v582 then
                                        n8 = 6
                                    else
                                        n8 = 2
                                    end
                                elseif n8 == 6 then
                                    v19 = nil
                                    huge = math.huge
                                    __locals.v585, __locals.v586, __locals.v587 = ipairs(__locals.v582:GetDescendants())
                                    v587 = __locals.v587
                                    n8 = 7
                                elseif n8 == 7 then
                                    v20, v21 = __locals.v585(__locals.v586, v587)

                                    if v20 == nil then
                                        n8 = 12
                                    else
                                        n8 = 8
                                    end
                                elseif n8 == 8 then
                                    v587 = v20

                                    if v21:IsA("Model") and v21.Name == "Generator" then
                                        n8 = 9
                                    else
                                        n8 = 7
                                    end
                                elseif n8 == 9 then
                                    basePart = v21:FindFirstChildWhichIsA("BasePart")

                                    if basePart then
                                        n8 = 10
                                    else
                                        n8 = 7
                                    end
                                elseif n8 == 10 then
                                    magnitude = (humanoidRootPart.Position - basePart.Position).Magnitude

                                    if magnitude < huge then
                                        n8 = 11
                                    else
                                        n8 = 7
                                    end
                                elseif n8 == 11 then
                                    huge = magnitude
                                    v19 = v21
                                    n8 = 7
                                elseif n8 == 12 then
                                    if v19 then
                                        n8 = 13
                                    else
                                        n8 = 2
                                    end
                                elseif n8 == 13 then
                                    tbl7 = {}
                                    v22 = tbl7
                                    __locals.v595, __locals.v596, __locals.v597 = ipairs(v19:GetDescendants())
                                    v597 = __locals.v597
                                    n8 = 14
                                elseif n8 == 14 then
                                    v23, v24 = __locals.v595(__locals.v596, v597)

                                    if v23 == nil then
                                        n8 = 17
                                    else
                                        n8 = 15
                                    end
                                elseif n8 == 15 then
                                    v597 = v23

                                    if v24.Name:match("GeneratorPoint%d*") and v24:IsA("BasePart") then
                                        n8 = 16
                                    else
                                        n8 = 14
                                    end
                                elseif n8 == 16 then
                                    table.insert(tbl7, v24)
                                    n8 = 14
                                elseif n8 == 17 then
                                    if #tbl7 <= 1 then
                                        n8 = 2
                                    else
                                        n8 = 18
                                    end
                                elseif n8 == 18 then
                                    v25 = tbl7[1]
                                    huge2 = math.huge
                                    __locals.v603, __locals.v604, __locals.v605 = ipairs(tbl7)
                                    v605 = __locals.v605
                                    n8 = 19
                                elseif n8 == 19 then
                                    v26, v27 = __locals.v603(__locals.v604, v605)

                                    if v26 == nil then
                                        n8 = 22
                                    else
                                        n8 = 20
                                    end
                                elseif n8 == 20 then
                                    v605 = v26
                                    magnitude2 = (humanoidRootPart.Position - v27.Position).Magnitude

                                    if magnitude2 < huge2 then
                                        n8 = 21
                                    else
                                        n8 = 19
                                    end
                                elseif n8 == 21 then
                                    huge2 = magnitude2
                                    v25 = v27
                                    n8 = 19
                                elseif n8 == 22 then
                                    flag14 = true
                                    fn21(checkInterractable, v25)
                                    fn19()
                                    tbl8 = {}
                                    v28 = tbl8
                                    tbl8[1] = v25
                                    flag15 = false

                                    thread4 = task.spawn(function()
                                        while flag14 and tbl6.enabled do
                                            task.wait(0.05)

                                            if humanoid.MoveDirection.Magnitude > 0.1 then
                                                flag15 = true
                                                flag14 = false
                                                break
                                            end
                                        end
                                    end)

                                    fn23 = function(currentRepairPoint)
                                        if flag15 then
                                            return
                                        end

                                        if v15 and v15.state then
                                            v15.state.currentRepairPoint = currentRepairPoint
                                        end

                                        local n9 = math.clamp((humanoidRootPart.Position - currentRepairPoint.Position).Magnitude / 30, 0.08, 1.2)
                                        humanoidRootPart.Anchored = false
                                        humanoid.AutoRotate = true
                                        local tween = TweenService:Create(humanoidRootPart, TweenInfo.new(n9, Enum.EasingStyle.Linear), {CFrame = currentRepairPoint.CFrame})
                                        tween:Play()
                                        local flag16 = false

                                        tween.Completed:Connect(function()
                                            flag16 = true
                                        end)

                                        while not flag16 and not flag15 do
                                            task.wait(0.03)
                                        end

                                        if not flag15 then
                                            task.wait(0.05)

                                            if not flag15 then
                                                humanoidRootPart.Anchored = true
                                                humanoid.AutoRotate = false
                                                local generatorBody = v19:FindFirstChild("GeneratorBody")
                                                local primaryPart = generatorBody or v19.PrimaryPart
                                                local position = primaryPart and primaryPart.Position or currentRepairPoint.Position
                                                local vector = Vector3.new(position.X, currentRepairPoint.Position.Y, position.Z)

                                                if (currentRepairPoint.Position - vector).Magnitude > 0.01 then
                                                    humanoidRootPart.CFrame = CFrame.lookAt(currentRepairPoint.Position, vector)
                                                end

                                                return
                                            end

                                            humanoidRootPart.Anchored = false
                                            humanoid.AutoRotate = true
                                            return
                                        end

                                        tween:Cancel()
                                        humanoidRootPart.Anchored = false
                                        humanoid.AutoRotate = true
                                    end

                                    __locals.v622, __locals.v623, __locals.v624 = ipairs(tbl7)
                                    v622 = __locals.v622
                                    v623 = __locals.v623
                                    v624 = __locals.v624
                                    n8 = 23
                                elseif n8 == 23 then
                                    v29 = v624
                                    v633 = v622
                                    v634 = v623
                                    n8 = 24
                                end
                            elseif n8 == 24 then
                                v30, v31 = v633(v634, v29)

                                if v30 == nil then
                                    n8 = 41
                                else
                                    n8 = 25
                                end
                            elseif n8 == 25 then
                                v29 = v30

                                if tbl6.enabled and not flag15 then
                                    n8 = 26
                                else
                                    n8 = 41
                                end
                            elseif n8 == 26 then
                                if v31 == v25 then
                                    n8 = 24
                                else
                                    n8 = 27
                                end
                            elseif n8 == 27 then
                                fn23(v31)

                                if flag15 then
                                    n8 = 41
                                else
                                    n8 = 28
                                end
                            elseif n8 == 28 then
                                if v15 then
                                    n8 = 29
                                else
                                    n8 = 30
                                end
                            elseif n8 == 29 then
                                pcall(function()
                                    SurvivorActions.startRepair(v15, v31)
                                end)

                                n8 = 31
                            elseif n8 == 30 then
                                pcall(function()
                                    repairEvent:FireServer(v31, true)
                                end)

                                n8 = 31
                            elseif n8 == 31 then
                                task.wait(0.15)

                                if flag15 then
                                    n8 = 41
                                else
                                    n8 = 32
                                end
                            elseif n8 == 32 then
                                if v15 then
                                    n8 = 33
                                else
                                    n8 = 34
                                end
                            elseif n8 == 33 then
                                pcall(function()
                                    SurvivorActions.startRepair(v15, v31)
                                end)

                                n8 = 35
                            elseif n8 == 34 then
                                pcall(function()
                                    repairEvent:FireServer(v31, true)
                                end)

                                n8 = 35
                            elseif n8 == 35 then
                                task.wait(0.05)

                                if flag15 then
                                    n8 = 41
                                else
                                    n8 = 36
                                end
                            elseif n8 == 36 then
                                table.insert(v28, v31)
                                __locals.v633 = v633
                                __locals.v634 = v634
                                n5 = 0
                                n8 = 37
                            elseif n8 == 37 then
                                n6 = n5 + 1

                                if n6 <= 4 then
                                    n8 = 38
                                else
                                    n8 = 39
                                end
                            elseif n8 == 38 then
                                n5 = n6

                                if tbl6.enabled and not flag15 then
                                    n8 = 40
                                else
                                    n8 = 39
                                end
                            elseif n8 == 39 then
                                v29 = v30
                                v633 = __locals.v633
                                v634 = __locals.v634
                                n8 = 24
                            elseif n8 == 40 then
                                task.wait(0.04)
                                n8 = 37
                            elseif n8 == 41 then
                                if flag15 then
                                    n8 = 43
                                else
                                    n8 = 42
                                end
                            elseif n8 == 42 then
                                fn23(v25)
                                n8 = 43
                            elseif n8 == 43 then
                                if flag15 then
                                    n8 = 47
                                else
                                    n8 = 44
                                end
                            elseif n8 == 44 then
                                if v15 and v15.state then
                                    n8 = 45
                                else
                                    n8 = 46
                                end
                            elseif n8 == 45 then
                                v15.state.currentRepairPoint = v25
                                n8 = 46
                            elseif n8 == 46 then
                                pcall(function()
                                    repairEvent:FireServer(v25, true)
                                end)

                                task.wait(0.1)
                                n8 = 47
                            end
                        elseif n8 <= 69 then
                            if n8 == 47 then
                                n7 = 0

                                thread5 = task.spawn(function()
                                    while flag14 and tbl6.enabled do
                                        n7 = n7 + 1

                                        if n7 % 12 == 0 then
                                            for i, v72 in ipairs(v28) do
                                                pcall(function()
                                                    repairEvent:FireServer(v72, true)
                                                end)
                                            end
                                        end

                                        task.wait(0.05)
                                    end
                                end)

                                n8 = 48
                            elseif n8 == 48 then
                                if tbl6.enabled and not flag15 then
                                    n8 = 75
                                else
                                    n8 = 49
                                end
                            elseif n8 == 49 then
                                flag14 = false
                                flag15 = true
                                pcall(task.cancel, thread4)
                                pcall(task.cancel, thread5)
                                fn20()
                                fn22()
                                v16.Anchored = false
                                v17.AutoRotate = true
                                __locals.v833, __locals.v834, __locals.v835 = ipairs(v22)
                                v835 = __locals.v835
                                n8 = 50
                            elseif n8 == 50 then
                                v64, __locals.v838 = __locals.v833(__locals.v834, v835)

                                if v64 == nil then
                                    n8 = 52
                                else
                                    n8 = 51
                                end
                            elseif n8 == 51 then
                                v835 = v64

                                pcall(function()
                                    repairEvent:FireServer(__locals.v838, false)
                                end)

                                n8 = 50
                            elseif n8 == 52 then
                                task.wait(0.3)
                                n8 = 53
                            elseif n8 == 53 then
                                if tbl6.enabled then
                                    n8 = 54
                                else
                                    n8 = 74
                                end
                            elseif n8 == 54 then
                                task.wait(0.1)
                                character6 = localPlayer.Character

                                if character6 then
                                    n8 = 55
                                else
                                    n8 = 53
                                end
                            elseif n8 == 55 then
                                humanoidRootPart6 = character6:FindFirstChild("HumanoidRootPart")
                                v16 = humanoidRootPart6
                                humanoid6 = character6:FindFirstChild("Humanoid")
                                v17 = humanoid6
                                checkInterractable6 = character6:FindFirstChild("CheckInterractable")
                                v18 = checkInterractable6

                                if humanoidRootPart6 and humanoid6 and checkInterractable6 and checkInterractable6:GetAttribute("isRepairing") then
                                    n8 = 56
                                else
                                    n8 = 53
                                end
                            elseif n8 == 56 then
                                map5 = Workspace:FindFirstChild("Map")

                                if map5 then
                                    n8 = 57
                                else
                                    n8 = 53
                                end
                            elseif n8 == 57 then
                                v65 = nil
                                huge11 = math.huge
                                __locals.v846, __locals.v847, __locals.v848 = ipairs(map5:GetDescendants())
                                v848 = __locals.v848
                                n8 = 58
                            elseif n8 == 58 then
                                v66, v67 = __locals.v846(__locals.v847, v848)

                                if v66 == nil then
                                    n8 = 63
                                else
                                    n8 = 59
                                end
                            elseif n8 == 59 then
                                v848 = v66

                                if v67:IsA("Model") and v67.Name == "Generator" then
                                    n8 = 60
                                else
                                    n8 = 58
                                end
                            elseif n8 == 60 then
                                basePart6 = v67:FindFirstChildWhichIsA("BasePart")

                                if basePart6 then
                                    n8 = 61
                                else
                                    n8 = 58
                                end
                            elseif n8 == 61 then
                                magnitude11 = (humanoidRootPart6.Position - basePart6.Position).Magnitude

                                if magnitude11 < huge11 then
                                    n8 = 62
                                else
                                    n8 = 58
                                end
                            elseif n8 == 62 then
                                huge11 = magnitude11
                                v65 = v67
                                n8 = 58
                            elseif n8 == 63 then
                                if v65 then
                                    n8 = 64
                                else
                                    n8 = 53
                                end
                            elseif n8 == 64 then
                                tbl17 = {}
                                v22 = tbl17
                                __locals.v855, __locals.v856, __locals.v857 = ipairs(v65:GetDescendants())
                                v857 = __locals.v857
                                n8 = 65
                            elseif n8 == 65 then
                                v68, v69 = __locals.v855(__locals.v856, v857)

                                if v68 == nil then
                                    n8 = 68
                                else
                                    n8 = 66
                                end
                            elseif n8 == 66 then
                                v857 = v68

                                if v69.Name:match("GeneratorPoint%d*") and v69:IsA("BasePart") then
                                    n8 = 67
                                else
                                    n8 = 65
                                end
                            elseif n8 == 67 then
                                table.insert(tbl17, v69)
                                n8 = 65
                            elseif n8 == 68 then
                                if #tbl17 <= 1 then
                                    n8 = 53
                                else
                                    n8 = 69
                                end
                            elseif n8 == 69 then
                                v25 = tbl17[1]
                                huge12 = math.huge
                                __locals.v862, __locals.v863, __locals.v864 = ipairs(tbl17)
                                v864 = __locals.v864
                                n8 = 70
                            end
                        elseif n8 == 70 then
                            v70, v71 = __locals.v862(__locals.v863, v864)

                            if v70 == nil then
                                n8 = 73
                            else
                                n8 = 71
                            end
                        elseif n8 == 71 then
                            v864 = v70
                            magnitude12 = (humanoidRootPart6.Position - v71.Position).Magnitude

                            if magnitude12 < huge12 then
                                n8 = 72
                            else
                                n8 = 70
                            end
                        elseif n8 == 72 then
                            huge12 = magnitude12
                            v25 = v71
                            n8 = 70
                        elseif n8 == 73 then
                            flag14 = true
                            fn21(checkInterractable6, v25)
                            fn19()
                            tbl18 = {}
                            v28 = tbl18
                            tbl18[1] = v25
                            flag15 = false

                            thread4 = task.spawn(function()
                                while flag14 and tbl6.enabled do
                                    task.wait(0.05)

                                    if humanoid6.MoveDirection.Magnitude > 0.1 then
                                        flag15 = true
                                        flag14 = false
                                        break
                                    end
                                end
                            end)

                            fn23 = function(currentRepairPoint)
                                if flag15 then
                                    return
                                end

                                if v15 and v15.state then
                                    v15.state.currentRepairPoint = currentRepairPoint
                                end

                                local n9 = math.clamp((humanoidRootPart6.Position - currentRepairPoint.Position).Magnitude / 30, 0.08, 1.2)
                                humanoidRootPart6.Anchored = false
                                humanoid6.AutoRotate = true
                                local tween = TweenService:Create(humanoidRootPart6, TweenInfo.new(n9, Enum.EasingStyle.Linear), {CFrame = currentRepairPoint.CFrame})
                                tween:Play()
                                local flag16 = false

                                tween.Completed:Connect(function()
                                    flag16 = true
                                end)

                                while not flag16 and not flag15 do
                                    task.wait(0.03)
                                end

                                if not flag15 then
                                    task.wait(0.05)

                                    if not flag15 then
                                        humanoidRootPart6.Anchored = true
                                        humanoid6.AutoRotate = false
                                        local generatorBody = v65:FindFirstChild("GeneratorBody")
                                        local primaryPart = generatorBody or v65.PrimaryPart
                                        local position = primaryPart and primaryPart.Position or currentRepairPoint.Position
                                        local vector = Vector3.new(position.X, currentRepairPoint.Position.Y, position.Z)

                                        if (currentRepairPoint.Position - vector).Magnitude > 0.01 then
                                            humanoidRootPart6.CFrame = CFrame.lookAt(currentRepairPoint.Position, vector)
                                        end

                                        return
                                    end

                                    humanoidRootPart6.Anchored = false
                                    humanoid6.AutoRotate = true
                                    return
                                end

                                tween:Cancel()
                                humanoidRootPart6.Anchored = false
                                humanoid6.AutoRotate = true
                            end

                            __locals.v877, __locals.v878, __locals.v879 = ipairs(tbl17)
                            v622 = __locals.v877
                            v623 = __locals.v878
                            v624 = __locals.v879
                            n8 = 23
                        elseif n8 == 74 then
                            fn22()
                            return
                        elseif n8 == 75 then
                            task.wait(0.05)

                            if v18:GetAttribute("isRepairing") then
                                n8 = 48
                            else
                                n8 = 76
                            end
                        elseif n8 == 76 then
                            if tbl6.enabled and not flag15 then
                                n8 = 103
                            else
                                n8 = 77
                            end
                        elseif n8 == 77 then
                            flag14 = false
                            flag15 = true
                            pcall(task.cancel, thread4)
                            pcall(task.cancel, thread5)
                            fn20()
                            fn22()
                            v16.Anchored = false
                            v17.AutoRotate = true
                            __locals.v786, __locals.v787, __locals.v788 = ipairs(v22)
                            v788 = __locals.v788
                            n8 = 78
                        elseif n8 == 78 then
                            v56, __locals.v791 = __locals.v786(__locals.v787, v788)

                            if v56 == nil then
                                n8 = 80
                            else
                                n8 = 79
                            end
                        elseif n8 == 79 then
                            v788 = v56

                            pcall(function()
                                repairEvent:FireServer(__locals.v791, false)
                            end)

                            n8 = 78
                        elseif n8 == 80 then
                            task.wait(0.3)
                            n8 = 81
                        elseif n8 == 81 then
                            if tbl6.enabled then
                                n8 = 82
                            else
                                n8 = 102
                            end
                        elseif n8 == 82 then
                            task.wait(0.1)
                            character5 = localPlayer.Character

                            if character5 then
                                n8 = 83
                            else
                                n8 = 81
                            end
                        elseif n8 == 83 then
                            humanoidRootPart5 = character5:FindFirstChild("HumanoidRootPart")
                            v16 = humanoidRootPart5
                            humanoid5 = character5:FindFirstChild("Humanoid")
                            v17 = humanoid5
                            checkInterractable5 = character5:FindFirstChild("CheckInterractable")
                            v18 = checkInterractable5

                            if humanoidRootPart5 and humanoid5 and checkInterractable5 and checkInterractable5:GetAttribute("isRepairing") then
                                n8 = 84
                            else
                                n8 = 81
                            end
                        elseif n8 == 84 then
                            map4 = Workspace:FindFirstChild("Map")

                            if map4 then
                                n8 = 85
                            else
                                n8 = 81
                            end
                        elseif n8 == 85 then
                            v57 = nil
                            huge9 = math.huge
                            __locals.v799, __locals.v800, __locals.v801 = ipairs(map4:GetDescendants())
                            v801 = __locals.v801
                            n8 = 86
                        elseif n8 == 86 then
                            v58, v59 = __locals.v799(__locals.v800, v801)

                            if v58 == nil then
                                n8 = 91
                            else
                                n8 = 87
                            end
                        elseif n8 == 87 then
                            v801 = v58

                            if v59:IsA("Model") and v59.Name == "Generator" then
                                n8 = 88
                            else
                                n8 = 86
                            end
                        elseif n8 == 88 then
                            basePart5 = v59:FindFirstChildWhichIsA("BasePart")

                            if basePart5 then
                                n8 = 89
                            else
                                n8 = 86
                            end
                        elseif n8 == 89 then
                            magnitude9 = (humanoidRootPart5.Position - basePart5.Position).Magnitude

                            if magnitude9 < huge9 then
                                n8 = 90
                            else
                                n8 = 86
                            end
                        elseif n8 == 90 then
                            huge9 = magnitude9
                            v57 = v59
                            n8 = 86
                        elseif n8 == 91 then
                            if v57 then
                                n8 = 92
                            else
                                n8 = 81
                            end
                        elseif n8 == 92 then
                            tbl15 = {}
                            v22 = tbl15
                            __locals.v808, __locals.v809, __locals.v810 = ipairs(v57:GetDescendants())
                            v810 = __locals.v810
                            n8 = 93
                        elseif n8 == 93 then
                            v60, v61 = __locals.v808(__locals.v809, v810)

                            if v60 == nil then
                                n8 = 96
                            else
                                n8 = 94
                            end
                        end
                    elseif n8 <= 139 then
                        if n8 <= 116 then
                            if n8 == 94 then
                                v810 = v60

                                if v61.Name:match("GeneratorPoint%d*") and v61:IsA("BasePart") then
                                    n8 = 95
                                else
                                    n8 = 93
                                end
                            elseif n8 == 95 then
                                table.insert(tbl15, v61)
                                n8 = 93
                            elseif n8 == 96 then
                                if #tbl15 <= 1 then
                                    n8 = 81
                                else
                                    n8 = 97
                                end
                            elseif n8 == 97 then
                                v25 = tbl15[1]
                                huge10 = math.huge
                                __locals.v815, __locals.v816, __locals.v817 = ipairs(tbl15)
                                v817 = __locals.v817
                                n8 = 98
                            elseif n8 == 98 then
                                v62, v63 = __locals.v815(__locals.v816, v817)

                                if v62 == nil then
                                    n8 = 101
                                else
                                    n8 = 99
                                end
                            elseif n8 == 99 then
                                v817 = v62
                                magnitude10 = (humanoidRootPart5.Position - v63.Position).Magnitude

                                if magnitude10 < huge10 then
                                    n8 = 100
                                else
                                    n8 = 98
                                end
                            elseif n8 == 100 then
                                huge10 = magnitude10
                                v25 = v63
                                n8 = 98
                            elseif n8 == 101 then
                                flag14 = true
                                fn21(checkInterractable5, v25)
                                fn19()
                                tbl16 = {}
                                v28 = tbl16
                                tbl16[1] = v25
                                flag15 = false

                                thread4 = task.spawn(function()
                                    while flag14 and tbl6.enabled do
                                        task.wait(0.05)

                                        if humanoid5.MoveDirection.Magnitude > 0.1 then
                                            flag15 = true
                                            flag14 = false
                                            break
                                        end
                                    end
                                end)

                                fn23 = function(currentRepairPoint)
                                    if flag15 then
                                        return
                                    end

                                    if v15 and v15.state then
                                        v15.state.currentRepairPoint = currentRepairPoint
                                    end

                                    local n9 = math.clamp((humanoidRootPart5.Position - currentRepairPoint.Position).Magnitude / 30, 0.08, 1.2)
                                    humanoidRootPart5.Anchored = false
                                    humanoid5.AutoRotate = true
                                    local tween = TweenService:Create(humanoidRootPart5, TweenInfo.new(n9, Enum.EasingStyle.Linear), {CFrame = currentRepairPoint.CFrame})
                                    tween:Play()
                                    local flag16 = false

                                    tween.Completed:Connect(function()
                                        flag16 = true
                                    end)

                                    while not flag16 and not flag15 do
                                        task.wait(0.03)
                                    end

                                    if not flag15 then
                                        task.wait(0.05)

                                        if not flag15 then
                                            humanoidRootPart5.Anchored = true
                                            humanoid5.AutoRotate = false
                                            local generatorBody = v57:FindFirstChild("GeneratorBody")
                                            local primaryPart = generatorBody or v57.PrimaryPart
                                            local position = primaryPart and primaryPart.Position or currentRepairPoint.Position
                                            local vector = Vector3.new(position.X, currentRepairPoint.Position.Y, position.Z)

                                            if (currentRepairPoint.Position - vector).Magnitude > 0.01 then
                                                humanoidRootPart5.CFrame = CFrame.lookAt(currentRepairPoint.Position, vector)
                                            end

                                            return
                                        end

                                        humanoidRootPart5.Anchored = false
                                        humanoid5.AutoRotate = true
                                        return
                                    end

                                    tween:Cancel()
                                    humanoidRootPart5.Anchored = false
                                    humanoid5.AutoRotate = true
                                end

                                __locals.v830, __locals.v831, __locals.v832 = ipairs(tbl15)
                                v622 = __locals.v830
                                v623 = __locals.v831
                                v624 = __locals.v832
                                n8 = 23
                            elseif n8 == 102 then
                                fn22()
                                return
                            elseif n8 == 103 then
                                task.wait(0.05)

                                if v18:GetAttribute("isRepairing") then
                                    n8 = 48
                                else
                                    n8 = 104
                                end
                            elseif n8 == 104 then
                                if tbl6.enabled and not flag15 then
                                    n8 = 131
                                else
                                    n8 = 105
                                end
                            elseif n8 == 105 then
                                flag14 = false
                                flag15 = true
                                pcall(task.cancel, thread4)
                                pcall(task.cancel, thread5)
                                fn20()
                                fn22()
                                v16.Anchored = false
                                v17.AutoRotate = true
                                __locals.v739, __locals.v740, __locals.v741 = ipairs(v22)
                                v741 = __locals.v741
                                n8 = 106
                            elseif n8 == 106 then
                                v48, __locals.v744 = __locals.v739(__locals.v740, v741)

                                if v48 == nil then
                                    n8 = 108
                                else
                                    n8 = 107
                                end
                            elseif n8 == 107 then
                                v741 = v48

                                pcall(function()
                                    repairEvent:FireServer(__locals.v744, false)
                                end)

                                n8 = 106
                            elseif n8 == 108 then
                                task.wait(0.3)
                                n8 = 109
                            elseif n8 == 109 then
                                if tbl6.enabled then
                                    n8 = 110
                                else
                                    n8 = 130
                                end
                            elseif n8 == 110 then
                                task.wait(0.1)
                                character4 = localPlayer.Character

                                if character4 then
                                    n8 = 111
                                else
                                    n8 = 109
                                end
                            elseif n8 == 111 then
                                humanoidRootPart4 = character4:FindFirstChild("HumanoidRootPart")
                                v16 = humanoidRootPart4
                                humanoid4 = character4:FindFirstChild("Humanoid")
                                v17 = humanoid4
                                checkInterractable4 = character4:FindFirstChild("CheckInterractable")
                                v18 = checkInterractable4

                                if humanoidRootPart4 and humanoid4 and checkInterractable4 and checkInterractable4:GetAttribute("isRepairing") then
                                    n8 = 112
                                else
                                    n8 = 109
                                end
                            elseif n8 == 112 then
                                map3 = Workspace:FindFirstChild("Map")

                                if map3 then
                                    n8 = 113
                                else
                                    n8 = 109
                                end
                            elseif n8 == 113 then
                                v49 = nil
                                huge7 = math.huge
                                __locals.v752, __locals.v753, __locals.v754 = ipairs(map3:GetDescendants())
                                v754 = __locals.v754
                                n8 = 114
                            elseif n8 == 114 then
                                v50, v51 = __locals.v752(__locals.v753, v754)

                                if v50 == nil then
                                    n8 = 119
                                else
                                    n8 = 115
                                end
                            elseif n8 == 115 then
                                v754 = v50

                                if v51:IsA("Model") and v51.Name == "Generator" then
                                    n8 = 116
                                else
                                    n8 = 114
                                end
                            elseif n8 == 116 then
                                basePart4 = v51:FindFirstChildWhichIsA("BasePart")

                                if basePart4 then
                                    n8 = 117
                                else
                                    n8 = 114
                                end
                            end
                        elseif n8 == 117 then
                            magnitude7 = (humanoidRootPart4.Position - basePart4.Position).Magnitude

                            if magnitude7 < huge7 then
                                n8 = 118
                            else
                                n8 = 114
                            end
                        elseif n8 == 118 then
                            huge7 = magnitude7
                            v49 = v51
                            n8 = 114
                        elseif n8 == 119 then
                            if v49 then
                                n8 = 120
                            else
                                n8 = 109
                            end
                        elseif n8 == 120 then
                            tbl13 = {}
                            v22 = tbl13
                            __locals.v761, __locals.v762, __locals.v763 = ipairs(v49:GetDescendants())
                            v763 = __locals.v763
                            n8 = 121
                        elseif n8 == 121 then
                            v52, v53 = __locals.v761(__locals.v762, v763)

                            if v52 == nil then
                                n8 = 124
                            else
                                n8 = 122
                            end
                        elseif n8 == 122 then
                            v763 = v52

                            if v53.Name:match("GeneratorPoint%d*") and v53:IsA("BasePart") then
                                n8 = 123
                            else
                                n8 = 121
                            end
                        elseif n8 == 123 then
                            table.insert(tbl13, v53)
                            n8 = 121
                        elseif n8 == 124 then
                            if #tbl13 <= 1 then
                                n8 = 109
                            else
                                n8 = 125
                            end
                        elseif n8 == 125 then
                            v25 = tbl13[1]
                            huge8 = math.huge
                            __locals.v768, __locals.v769, __locals.v770 = ipairs(tbl13)
                            v770 = __locals.v770
                            n8 = 126
                        elseif n8 == 126 then
                            v54, v55 = __locals.v768(__locals.v769, v770)

                            if v54 == nil then
                                n8 = 129
                            else
                                n8 = 127
                            end
                        elseif n8 == 127 then
                            v770 = v54
                            magnitude8 = (humanoidRootPart4.Position - v55.Position).Magnitude

                            if magnitude8 < huge8 then
                                n8 = 128
                            else
                                n8 = 126
                            end
                        elseif n8 == 128 then
                            huge8 = magnitude8
                            v25 = v55
                            n8 = 126
                        elseif n8 == 129 then
                            flag14 = true
                            fn21(checkInterractable4, v25)
                            fn19()
                            tbl14 = {}
                            v28 = tbl14
                            tbl14[1] = v25
                            flag15 = false

                            thread4 = task.spawn(function()
                                while flag14 and tbl6.enabled do
                                    task.wait(0.05)

                                    if humanoid4.MoveDirection.Magnitude > 0.1 then
                                        flag15 = true
                                        flag14 = false
                                        break
                                    end
                                end
                            end)

                            fn23 = function(currentRepairPoint)
                                if flag15 then
                                    return
                                end

                                if v15 and v15.state then
                                    v15.state.currentRepairPoint = currentRepairPoint
                                end

                                local n9 = math.clamp((humanoidRootPart4.Position - currentRepairPoint.Position).Magnitude / 30, 0.08, 1.2)
                                humanoidRootPart4.Anchored = false
                                humanoid4.AutoRotate = true
                                local tween = TweenService:Create(humanoidRootPart4, TweenInfo.new(n9, Enum.EasingStyle.Linear), {CFrame = currentRepairPoint.CFrame})
                                tween:Play()
                                local flag16 = false

                                tween.Completed:Connect(function()
                                    flag16 = true
                                end)

                                while not flag16 and not flag15 do
                                    task.wait(0.03)
                                end

                                if not flag15 then
                                    task.wait(0.05)

                                    if not flag15 then
                                        humanoidRootPart4.Anchored = true
                                        humanoid4.AutoRotate = false
                                        local generatorBody = v49:FindFirstChild("GeneratorBody")
                                        local primaryPart = generatorBody or v49.PrimaryPart
                                        local position = primaryPart and primaryPart.Position or currentRepairPoint.Position
                                        local vector = Vector3.new(position.X, currentRepairPoint.Position.Y, position.Z)

                                        if (currentRepairPoint.Position - vector).Magnitude > 0.01 then
                                            humanoidRootPart4.CFrame = CFrame.lookAt(currentRepairPoint.Position, vector)
                                        end

                                        return
                                    end

                                    humanoidRootPart4.Anchored = false
                                    humanoid4.AutoRotate = true
                                    return
                                end

                                tween:Cancel()
                                humanoidRootPart4.Anchored = false
                                humanoid4.AutoRotate = true
                            end

                            __locals.v783, __locals.v784, __locals.v785 = ipairs(tbl13)
                            v622 = __locals.v783
                            v623 = __locals.v784
                            v624 = __locals.v785
                            n8 = 23
                        elseif n8 == 130 then
                            fn22()
                            return
                        elseif n8 == 131 then
                            task.wait(0.05)

                            if v18:GetAttribute("isRepairing") then
                                n8 = 48
                            else
                                n8 = 132
                            end
                        elseif n8 == 132 then
                            if tbl6.enabled and not flag15 then
                                n8 = 159
                            else
                                n8 = 133
                            end
                        elseif n8 == 133 then
                            flag14 = false
                            flag15 = true
                            pcall(task.cancel, thread4)
                            pcall(task.cancel, thread5)
                            fn20()
                            fn22()
                            v16.Anchored = false
                            v17.AutoRotate = true
                            __locals.v692, __locals.v693, __locals.v694 = ipairs(v22)
                            v694 = __locals.v694
                            n8 = 134
                        elseif n8 == 134 then
                            v40, __locals.v697 = __locals.v692(__locals.v693, v694)

                            if v40 == nil then
                                n8 = 136
                            else
                                n8 = 135
                            end
                        elseif n8 == 135 then
                            v694 = v40

                            pcall(function()
                                repairEvent:FireServer(__locals.v697, false)
                            end)

                            n8 = 134
                        elseif n8 == 136 then
                            task.wait(0.3)
                            n8 = 137
                        elseif n8 == 137 then
                            if tbl6.enabled then
                                n8 = 138
                            else
                                n8 = 158
                            end
                        elseif n8 == 138 then
                            task.wait(0.1)
                            character3 = localPlayer.Character

                            if character3 then
                                n8 = 139
                            else
                                n8 = 137
                            end
                        elseif n8 == 139 then
                            humanoidRootPart3 = character3:FindFirstChild("HumanoidRootPart")
                            v16 = humanoidRootPart3
                            humanoid3 = character3:FindFirstChild("Humanoid")
                            v17 = humanoid3
                            checkInterractable3 = character3:FindFirstChild("CheckInterractable")
                            v18 = checkInterractable3

                            if humanoidRootPart3 and humanoid3 and checkInterractable3 and checkInterractable3:GetAttribute("isRepairing") then
                                n8 = 140
                            else
                                n8 = 137
                            end
                        end
                    elseif n8 <= 162 then
                        if n8 == 140 then
                            map2 = Workspace:FindFirstChild("Map")

                            if map2 then
                                n8 = 141
                            else
                                n8 = 137
                            end
                        elseif n8 == 141 then
                            v41 = nil
                            huge5 = math.huge
                            __locals.v705, __locals.v706, __locals.v707 = ipairs(map2:GetDescendants())
                            v707 = __locals.v707
                            n8 = 142
                        elseif n8 == 142 then
                            v42, v43 = __locals.v705(__locals.v706, v707)

                            if v42 == nil then
                                n8 = 147
                            else
                                n8 = 143
                            end
                        elseif n8 == 143 then
                            v707 = v42

                            if v43:IsA("Model") and v43.Name == "Generator" then
                                n8 = 144
                            else
                                n8 = 142
                            end
                        elseif n8 == 144 then
                            basePart3 = v43:FindFirstChildWhichIsA("BasePart")

                            if basePart3 then
                                n8 = 145
                            else
                                n8 = 142
                            end
                        elseif n8 == 145 then
                            magnitude5 = (humanoidRootPart3.Position - basePart3.Position).Magnitude

                            if magnitude5 < huge5 then
                                n8 = 146
                            else
                                n8 = 142
                            end
                        elseif n8 == 146 then
                            huge5 = magnitude5
                            v41 = v43
                            n8 = 142
                        elseif n8 == 147 then
                            if v41 then
                                n8 = 148
                            else
                                n8 = 137
                            end
                        elseif n8 == 148 then
                            tbl11 = {}
                            v22 = tbl11
                            __locals.v714, __locals.v715, __locals.v716 = ipairs(v41:GetDescendants())
                            v716 = __locals.v716
                            n8 = 149
                        elseif n8 == 149 then
                            v44, v45 = __locals.v714(__locals.v715, v716)

                            if v44 == nil then
                                n8 = 152
                            else
                                n8 = 150
                            end
                        elseif n8 == 150 then
                            v716 = v44

                            if v45.Name:match("GeneratorPoint%d*") and v45:IsA("BasePart") then
                                n8 = 151
                            else
                                n8 = 149
                            end
                        elseif n8 == 151 then
                            table.insert(tbl11, v45)
                            n8 = 149
                        elseif n8 == 152 then
                            if #tbl11 <= 1 then
                                n8 = 137
                            else
                                n8 = 153
                            end
                        elseif n8 == 153 then
                            v25 = tbl11[1]
                            huge6 = math.huge
                            __locals.v721, __locals.v722, __locals.v723 = ipairs(tbl11)
                            v723 = __locals.v723
                            n8 = 154
                        elseif n8 == 154 then
                            v46, v47 = __locals.v721(__locals.v722, v723)

                            if v46 == nil then
                                n8 = 157
                            else
                                n8 = 155
                            end
                        elseif n8 == 155 then
                            v723 = v46
                            magnitude6 = (humanoidRootPart3.Position - v47.Position).Magnitude

                            if magnitude6 < huge6 then
                                n8 = 156
                            else
                                n8 = 154
                            end
                        elseif n8 == 156 then
                            huge6 = magnitude6
                            v25 = v47
                            n8 = 154
                        elseif n8 == 157 then
                            flag14 = true
                            fn21(checkInterractable3, v25)
                            fn19()
                            tbl12 = {}
                            v28 = tbl12
                            tbl12[1] = v25
                            flag15 = false

                            thread4 = task.spawn(function()
                                while flag14 and tbl6.enabled do
                                    task.wait(0.05)

                                    if humanoid3.MoveDirection.Magnitude > 0.1 then
                                        flag15 = true
                                        flag14 = false
                                        break
                                    end
                                end
                            end)

                            fn23 = function(currentRepairPoint)
                                if flag15 then
                                    return
                                end

                                if v15 and v15.state then
                                    v15.state.currentRepairPoint = currentRepairPoint
                                end

                                local n9 = math.clamp((humanoidRootPart3.Position - currentRepairPoint.Position).Magnitude / 30, 0.08, 1.2)
                                humanoidRootPart3.Anchored = false
                                humanoid3.AutoRotate = true
                                local tween = TweenService:Create(humanoidRootPart3, TweenInfo.new(n9, Enum.EasingStyle.Linear), {CFrame = currentRepairPoint.CFrame})
                                tween:Play()
                                local flag16 = false

                                tween.Completed:Connect(function()
                                    flag16 = true
                                end)

                                while not flag16 and not flag15 do
                                    task.wait(0.03)
                                end

                                if not flag15 then
                                    task.wait(0.05)

                                    if not flag15 then
                                        humanoidRootPart3.Anchored = true
                                        humanoid3.AutoRotate = false
                                        local generatorBody = v41:FindFirstChild("GeneratorBody")
                                        local primaryPart = generatorBody or v41.PrimaryPart
                                        local position = primaryPart and primaryPart.Position or currentRepairPoint.Position
                                        local vector = Vector3.new(position.X, currentRepairPoint.Position.Y, position.Z)

                                        if (currentRepairPoint.Position - vector).Magnitude > 0.01 then
                                            humanoidRootPart3.CFrame = CFrame.lookAt(currentRepairPoint.Position, vector)
                                        end

                                        return
                                    end

                                    humanoidRootPart3.Anchored = false
                                    humanoid3.AutoRotate = true
                                    return
                                end

                                tween:Cancel()
                                humanoidRootPart3.Anchored = false
                                humanoid3.AutoRotate = true
                            end

                            __locals.v736, __locals.v737, __locals.v738 = ipairs(tbl11)
                            v622 = __locals.v736
                            v623 = __locals.v737
                            v624 = __locals.v738
                            n8 = 23
                        elseif n8 == 158 then
                            fn22()
                            return
                        elseif n8 == 159 then
                            task.wait(0.05)

                            if v18:GetAttribute("isRepairing") then
                                n8 = 48
                            else
                                n8 = 160
                            end
                        elseif n8 == 160 then
                            flag14 = false
                            flag15 = true
                            pcall(task.cancel, thread4)
                            pcall(task.cancel, thread5)
                            fn20()
                            fn22()
                            v16.Anchored = false
                            v17.AutoRotate = true
                            __locals.v645, __locals.v646, __locals.v647 = ipairs(v22)
                            v647 = __locals.v647
                            n8 = 161
                        elseif n8 == 161 then
                            v32, __locals.v650 = __locals.v645(__locals.v646, v647)

                            if v32 == nil then
                                n8 = 163
                            else
                                n8 = 162
                            end
                        elseif n8 == 162 then
                            v647 = v32

                            pcall(function()
                                repairEvent:FireServer(__locals.v650, false)
                            end)

                            n8 = 161
                        end
                    elseif n8 == 163 then
                        task.wait(0.3)
                        n8 = 164
                    elseif n8 == 164 then
                        if tbl6.enabled then
                            n8 = 165
                        else
                            n8 = 185
                        end
                    elseif n8 == 165 then
                        task.wait(0.1)
                        character2 = localPlayer.Character

                        if character2 then
                            n8 = 166
                        else
                            n8 = 164
                        end
                    elseif n8 == 166 then
                        humanoidRootPart2 = character2:FindFirstChild("HumanoidRootPart")
                        v16 = humanoidRootPart2
                        humanoid2 = character2:FindFirstChild("Humanoid")
                        v17 = humanoid2
                        checkInterractable2 = character2:FindFirstChild("CheckInterractable")
                        v18 = checkInterractable2

                        if humanoidRootPart2 and humanoid2 and checkInterractable2 and checkInterractable2:GetAttribute("isRepairing") then
                            n8 = 167
                        else
                            n8 = 164
                        end
                    elseif n8 == 167 then
                        map = Workspace:FindFirstChild("Map")

                        if map then
                            n8 = 168
                        else
                            n8 = 164
                        end
                    elseif n8 == 168 then
                        v33 = nil
                        huge3 = math.huge
                        __locals.v658, __locals.v659, __locals.v660 = ipairs(map:GetDescendants())
                        v660 = __locals.v660
                        n8 = 169
                    elseif n8 == 169 then
                        v34, v35 = __locals.v658(__locals.v659, v660)

                        if v34 == nil then
                            n8 = 174
                        else
                            n8 = 170
                        end
                    elseif n8 == 170 then
                        v660 = v34

                        if v35:IsA("Model") and v35.Name == "Generator" then
                            n8 = 171
                        else
                            n8 = 169
                        end
                    elseif n8 == 171 then
                        basePart2 = v35:FindFirstChildWhichIsA("BasePart")

                        if basePart2 then
                            n8 = 172
                        else
                            n8 = 169
                        end
                    elseif n8 == 172 then
                        magnitude3 = (humanoidRootPart2.Position - basePart2.Position).Magnitude

                        if magnitude3 < huge3 then
                            n8 = 173
                        else
                            n8 = 169
                        end
                    elseif n8 == 173 then
                        huge3 = magnitude3
                        v33 = v35
                        n8 = 169
                    elseif n8 == 174 then
                        if v33 then
                            n8 = 175
                        else
                            n8 = 164
                        end
                    elseif n8 == 175 then
                        tbl9 = {}
                        v22 = tbl9
                        __locals.v667, __locals.v668, __locals.v669 = ipairs(v33:GetDescendants())
                        v669 = __locals.v669
                        n8 = 176
                    elseif n8 == 176 then
                        v36, v37 = __locals.v667(__locals.v668, v669)

                        if v36 == nil then
                            n8 = 179
                        else
                            n8 = 177
                        end
                    elseif n8 == 177 then
                        v669 = v36

                        if v37.Name:match("GeneratorPoint%d*") and v37:IsA("BasePart") then
                            n8 = 178
                        else
                            n8 = 176
                        end
                    elseif n8 == 178 then
                        table.insert(tbl9, v37)
                        n8 = 176
                    elseif n8 == 179 then
                        if #tbl9 <= 1 then
                            n8 = 164
                        else
                            n8 = 180
                        end
                    elseif n8 == 180 then
                        v25 = tbl9[1]
                        huge4 = math.huge
                        __locals.v674, __locals.v675, __locals.v676 = ipairs(tbl9)
                        v676 = __locals.v676
                        n8 = 181
                    elseif n8 == 181 then
                        v38, v39 = __locals.v674(__locals.v675, v676)

                        if v38 == nil then
                            n8 = 184
                        else
                            n8 = 182
                        end
                    elseif n8 == 182 then
                        v676 = v38
                        magnitude4 = (humanoidRootPart2.Position - v39.Position).Magnitude

                        if magnitude4 < huge4 then
                            n8 = 183
                        else
                            n8 = 181
                        end
                    elseif n8 == 183 then
                        huge4 = magnitude4
                        v25 = v39
                        n8 = 181
                    elseif n8 == 184 then
                        flag14 = true
                        fn21(checkInterractable2, v25)
                        fn19()
                        tbl10 = {}
                        v28 = tbl10
                        tbl10[1] = v25
                        flag15 = false

                        thread4 = task.spawn(function()
                            while flag14 and tbl6.enabled do
                                task.wait(0.05)

                                if humanoid2.MoveDirection.Magnitude > 0.1 then
                                    flag15 = true
                                    flag14 = false
                                    break
                                end
                            end
                        end)

                        fn23 = function(currentRepairPoint)
                            if flag15 then
                                return
                            end

                            if v15 and v15.state then
                                v15.state.currentRepairPoint = currentRepairPoint
                            end

                            local n9 = math.clamp((humanoidRootPart2.Position - currentRepairPoint.Position).Magnitude / 30, 0.08, 1.2)
                            humanoidRootPart2.Anchored = false
                            humanoid2.AutoRotate = true
                            local tween = TweenService:Create(humanoidRootPart2, TweenInfo.new(n9, Enum.EasingStyle.Linear), {CFrame = currentRepairPoint.CFrame})
                            tween:Play()
                            local flag16 = false

                            tween.Completed:Connect(function()
                                flag16 = true
                            end)

                            while not flag16 and not flag15 do
                                task.wait(0.03)
                            end

                            if not flag15 then
                                task.wait(0.05)

                                if not flag15 then
                                    humanoidRootPart2.Anchored = true
                                    humanoid2.AutoRotate = false
                                    local generatorBody = v33:FindFirstChild("GeneratorBody")
                                    local primaryPart = generatorBody or v33.PrimaryPart
                                    local position = primaryPart and primaryPart.Position or currentRepairPoint.Position
                                    local vector = Vector3.new(position.X, currentRepairPoint.Position.Y, position.Z)

                                    if (currentRepairPoint.Position - vector).Magnitude > 0.01 then
                                        humanoidRootPart2.CFrame = CFrame.lookAt(currentRepairPoint.Position, vector)
                                    end

                                    return
                                end

                                humanoidRootPart2.Anchored = false
                                humanoid2.AutoRotate = true
                                return
                            end

                            tween:Cancel()
                            humanoidRootPart2.Anchored = false
                            humanoid2.AutoRotate = true
                        end

                        __locals.v689, __locals.v690, __locals.v691 = ipairs(tbl9)
                        v622 = __locals.v689
                        v623 = __locals.v690
                        v624 = __locals.v691
                        n8 = 23
                    elseif n8 == 185 then
                        pcall(fn20)
                        fn22()
                        return
                    elseif n8 == 186 then
                        pcall(fn20)
                        fn22()
                        return
                    end
                end
            end)
        end,
    })

    local str5 = "Instant"
    local v14 = v2:AddSection("Auto Skillcheck Perfect")

    v14:AddDropdown({
        Title = "Skillcheck Mode",
        Options = {"Legit", "Instant"},
        Default = "Instant",
        Callback = function(arg)
            str5 = arg
        end,
    })

    v14:AddToggle({
        Title = "Enable Auto Skillcheck Perfect",
        Default = false,
        Callback = function(arg)
            if _G.SkillcheckThread then
                pcall(task.cancel, _G.SkillcheckThread)
                _G.SkillcheckThread = nil
            end

            if not arg then
                return
            end

            _G.SkillcheckThread = task.spawn(function()
                local VirtualInputManager = game:GetService("VirtualInputManager")
                local touchEnabled = UserInputService.TouchEnabled

                local function fn19(arg2)
                    if touchEnabled then
                        local survivorMob = arg2:FindFirstChild("Survivor-mob")
                        local controls = survivorMob and survivorMob:FindFirstChild("Controls")
                        local action = controls and controls:FindFirstChild("action")

                        if action then
                            local flag14 = false

                            if type(getconnections) == "function" then
                                local v15 = getconnections(action.MouseButton1Down)

                                if v15 and #v15 > 0 then
                                    for i, v16 in ipairs(v15) do
                                        pcall(function()
                                            v16:Function()
                                        end)
                                    end

                                    flag14 = true
                                end

                                task.wait(0.01)
                                local v16 = getconnections(action.MouseButton1Up)

                                if v16 and #v16 > 0 then
                                    for i, v17 in ipairs(v16) do
                                        pcall(function()
                                            v17:Function()
                                        end)
                                    end
                                end
                            end

                            if not flag14 then
                                pcall(function()
                                    action:FireButton1Down()
                                end)

                                task.wait(0.01)

                                pcall(function()
                                    action:FireButton1Up()
                                end)
                            end
                        end
                    else
                        pcall(function()
                            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
                            task.wait(0.03)
                            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
                        end)
                    end
                end

                local flag14 = false
                local connection4 = nil
                local connection5 = nil

                local function fn20()
                    if connection4 then
                        connection4:Disconnect()
                    end

                    if connection5 then
                        connection5:Disconnect()
                    end

                    local ok, result = pcall(function()
                        return ReplicatedStorage.Remotes.KillerPerks.kingscourge
                    end)

                    if not ok or not result then
                        return
                    end
                    local kingScourgeStart = result:FindFirstChild("KingScourgeStart")
                    local kingScourgeEnd = result:FindFirstChild("KingScourgeEnd")

                    if kingScourgeStart then
                        connection4 = kingScourgeStart.OnClientEvent:Connect(function()
                            flag14 = true
                        end)
                    end

                    if kingScourgeEnd then
                        connection5 = kingScourgeEnd.OnClientEvent:Connect(function()
                            flag14 = false
                        end)
                    end
                end

                fn20()
                local flag15 = false
                local v15 = nil
                local v16 = nil

                while task.wait(0.016) do
                    local playerGui = localPlayer:FindFirstChild("PlayerGui")

                    if playerGui then
                        local skillCheckPromptGui = playerGui:FindFirstChild("SkillCheckPromptGui")

                        if skillCheckPromptGui then
                            local check = skillCheckPromptGui:FindFirstChild("Check")

                            if check then
                                local line = check:FindFirstChild("Line")
                                local goal = check:FindFirstChild("Goal")

                                if line and goal then
                                    if check.Visible then
                                        local team = localPlayer.Team
                                        local name = team and localPlayer.Team.Name or ""

                                        if name == "Survivors" then
                                            local character = localPlayer.Character

                                            if character then
                                                if character ~= v16 then
                                                    v16 = character
                                                    flag14 = false
                                                    flag15 = false
                                                    v15 = nil
                                                    fn20()
                                                end

                                                local rotation = goal.Rotation

                                                if rotation ~= v15 then
                                                    v15 = rotation
                                                    flag15 = false
                                                end

                                                if not flag15 then
                                                    local n5 = rotation + 102
                                                    local n6 = rotation + 116
                                                    local rotation2 = line.Rotation

                                                    if str5 == "Instant" and not flag14 then
                                                        line.Rotation = rotation + 109
                                                        fn19(playerGui)
                                                        flag15 = true
                                                    elseif str5 == "Legit" and not flag14 then
                                                        if n5 <= rotation2 and rotation2 <= n6 then
                                                            fn19(playerGui)
                                                            flag15 = true
                                                        end
                                                    elseif flag14 and n5 <= rotation2 and rotation2 <= n6 then
                                                        fn19(playerGui)
                                                        flag15 = true
                                                    end
                                                end
                                            end
                                        end
                                    else
                                        flag15 = false
                                        v15 = nil
                                        flag14 = false
                                    end
                                end
                            end
                        end
                    end
                end
            end)
        end,
    })

    local v15 = v2:AddSection("King's Scourge", false, false)
    local flag14 = false
    local connection4 = nil

    v15:AddToggle({
        Title = "Instant King's Scourge",
        Default = false,
        Callback = function(arg)
            flag14 = arg

            if arg then
                if not connection4 then
                    pcall(function()
                        local remotes = game:GetService("ReplicatedStorage"):WaitForChild("Remotes", 5)
                        local kingScourgeStart = remotes.KillerPerks.kingscourge:WaitForChild("KingScourgeStart", 5)
                        remotes.KillerPerks.kingscourge:WaitForChild("KingScourgeHit", 5)

                        connection4 = kingScourgeStart.OnClientEvent:Connect(function(arg2, arg3, arg4)
                            if flag14 then
                                task.spawn(function()
                                    local n5 = arg4 or 1
                                    local n6 = 0
                                    local n7 = 0

                                    while n6 < n5 and n7 < 100 do
                                        task.wait(0.03)
                                        n7 = n7 + 1
                                        local playerGui = localPlayer:FindFirstChild("PlayerGui")

                                        if playerGui then
                                            local skillCheckPromptGui = playerGui:FindFirstChild("SkillCheckPromptGui")

                                            if skillCheckPromptGui then
                                                local check = skillCheckPromptGui:FindFirstChild("Check")

                                                if check and check.Visible then
                                                    local line = check:FindFirstChild("Line")
                                                    local goal = check:FindFirstChild("Goal")

                                                    if line and goal then
                                                        pcall(function()
                                                            line.Rotation = goal.Rotation + 109
                                                        end)

                                                        local UserInputService3 = game:GetService("UserInputService")
                                                        local VirtualInputManager = game:GetService("VirtualInputManager")

                                                        if UserInputService3.TouchEnabled then
                                                            local survivorMob = playerGui:FindFirstChild("Survivor-mob")
                                                            local controls = survivorMob and survivorMob:FindFirstChild("Controls")
                                                            local action = controls and controls:FindFirstChild("action")

                                                            if action then
                                                                local flag15 = false

                                                                if type(getconnections) == "function" then
                                                                    local v16 = getconnections(action.MouseButton1Down)

                                                                    if v16 and #v16 > 0 then
                                                                        for i, v17 in ipairs(v16) do
                                                                            pcall(function()
                                                                                v17:Function()
                                                                            end)
                                                                        end

                                                                        flag15 = true
                                                                    end

                                                                    task.wait(0.01)
                                                                    local v17 = getconnections(action.MouseButton1Up)

                                                                    if v17 and #v17 > 0 then
                                                                        for i, v18 in ipairs(v17) do
                                                                            pcall(function()
                                                                                v18:Function()
                                                                            end)
                                                                        end
                                                                    end
                                                                end

                                                                if not flag15 then
                                                                    pcall(function()
                                                                        action:FireButton1Down()
                                                                    end)

                                                                    task.wait(0.01)

                                                                    pcall(function()
                                                                        action:FireButton1Up()
                                                                    end)
                                                                end
                                                            end
                                                        else
                                                            pcall(function()
                                                                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
                                                                task.wait(0.01)
                                                                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
                                                            end)
                                                        end

                                                        n6 = n6 + 1
                                                        task.wait(0.05)
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end)
                            end
                        end)
                    end)
                end
            elseif connection4 then
                connection4:Disconnect()
                connection4 = nil
            end
        end,
    })

    local v16 = v2:AddSection("Fake Perks")
    local flag15 = false
    local thread4 = nil

    v16:AddToggle({
        Title = "Fake Flowstate",
        Default = false,
        Callback = function(arg)
            flag15 = arg

            if arg then
                thread4 = task.spawn(function()
                    while flag15 do
                        if localPlayer.Team and localPlayer.Team.Name == "Survivors" then
                            local character = localPlayer.Character

                            if character then
                                character:SetAttribute("Flowstate", true)
                            end
                        end

                        task.wait(1)
                    end
                end)
            else
                if thread4 then
                    pcall(task.cancel, thread4)
                    thread4 = nil
                end

                local character = localPlayer.Character

                if character then
                    character:SetAttribute("Flowstate", false)
                end
            end
        end,
    })

    local flag16 = false
    local n5 = 0
    local connection5 = nil

    v16:AddToggle({
        Title = "Fake Heads Up",
        Default = false,
        Callback = function(arg)
            flag16 = arg

            if arg then
                connection5 = game:GetService("RunService").Heartbeat:Connect(function()
                    if not flag16 then
                        return
                    end

                    if not localPlayer.Team or localPlayer.Team.Name ~= "Survivors" then
                        return
                    end
                    local character = localPlayer.Character
                    if not character then
                        return
                    end
                    local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
                    if not humanoidRootPart then
                        return
                    end

                    if tick() < n5 then
                        return
                    end
                    local character2 = nil

                    for i, player in ipairs(Players:GetPlayers()) do
                        if player ~= localPlayer and player.Character and player.Team then
                            local v17 = string.lower(player.Team.Name)
                            if string.find(v17, "killer") or string.find(v17, "murderer") then
                                character2 = player.Character
                                break
                            end
                            continue
                        end
                    end

                    if not character2 then
                        character2 = game:GetService("CollectionService"):GetTagged("Killer")[1]
                    end

                    if character2 then
                        local humanoidRootPart2 = character2:FindFirstChild("HumanoidRootPart")

                        if humanoidRootPart2 and (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude <= 50 then
                            n5 = tick() + 3
                            local sound = Instance.new("Sound")
                            sound.SoundId = "rbxassetid://609149795"
                            sound.Volume = 5
                            sound.Parent = workspace
                            sound:Play()
                            game:GetService("Debris"):AddItem(sound, 2)
                            local highlight = Instance.new("Highlight")
                            highlight.FillColor = Color3.fromRGB(255, 0, 0)
                            highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                            highlight.FillTransparency = 0.5
                            highlight.Parent = character2
                            game:GetService("Debris"):AddItem(highlight, 4)

                            if character:FindFirstChildOfClass("Humanoid") then
                                character:SetAttribute("speedboost", 1.2)

                                coroutine.wrap(function()
                                    task.wait(3)

                                    if character and character:GetAttribute("speedboost") == 1.2 then
                                        character:SetAttribute("speedboost", 1)
                                    end
                                end)()
                            end
                        end
                    end
                end)
            elseif connection5 then
                connection5:Disconnect()
                connection5 = nil
            end
        end,
    })

    local flag17 = false
    local flag18 = false
    local connection6 = nil

    v16:AddToggle({
        Title = "Fake Quick Recovery",
        Default = false,
        Callback = function(arg)
            flag17 = arg

            if arg then
                if not connection6 then
                    pcall(function()
                        connection6 = game:GetService("ReplicatedStorage"):WaitForChild("Remotes", 5).Window:WaitForChild("Vaultbindable", 5).Event:Connect(function()
                            if flag17 and not flag18 then
                                if not localPlayer.Team or localPlayer.Team.Name ~= "Survivors" then
                                    return
                                end

                                task.spawn(function()
                                    flag18 = true
                                    task.wait(0.8)
                                    local character = localPlayer.Character

                                    if character then
                                        character:SetAttribute("speedboost", 1.4)
                                    end

                                    task.wait(3)
                                    local character2 = localPlayer.Character

                                    if character2 and character2:GetAttribute("speedboost") == 1.4 then
                                        character2:SetAttribute("speedboost", 1)
                                    end

                                    task.wait(1)
                                    flag18 = false
                                end)
                            end
                        end)
                    end)
                end
            else
                if connection6 then
                    connection6:Disconnect()
                    connection6 = nil
                end

                local character = localPlayer.Character

                if character and character:GetAttribute("speedboost") == 1.4 then
                    character:SetAttribute("speedboost", 1)
                end

                flag18 = false
            end
        end,
    })

    local flag19 = false
    local thread5 = nil

    v16:AddToggle({
        Title = "Fake Snake Step",
        Default = false,
        Callback = function(arg)
            flag19 = arg

            if arg then
                thread5 = task.spawn(function()
                    while flag19 do
                        if localPlayer.Team and localPlayer.Team.Name == "Survivors" then
                            local character = localPlayer.Character

                            if character and character:GetAttribute("snakestep") ~= 2.1 then
                                character:SetAttribute("snakestep", 2.1)
                            end
                        end

                        task.wait(1)
                    end
                end)
            else
                if thread5 then
                    pcall(task.cancel, thread5)
                    thread5 = nil
                end

                local character = localPlayer.Character

                if character and character:GetAttribute("snakestep") == 2.1 then
                    character:SetAttribute("snakestep", 0.47619047619047616)
                    task.wait(0.1)
                    character:SetAttribute("snakestep", nil)
                end
            end
        end,
    })

    if not _G.PerfectLandingHooked then
        _G.PerfectLandingHooked = true
        _G.FakePerfectLandingEnabled = false
        _G.PerfectLandingCooldown = false
        local v17 = nil

        v17 = hookmetamethod(game, "__namecall", function(arg, ...)
            local v18 = getnamecallmethod()

            if v18 == "Play" and typeof(arg) == "Instance" and arg:IsA("AnimationTrack") then
                local v19 = tostring
                local animation = arg.Animation
                local animationId = animation and arg.Animation.AnimationId or ""
                local v20 = v19(animationId)

                if v20:find("116394362601423") or v20:find("92576248245388") or v20:find("72862325728065") or v20:find("75333108913266") or v20:find("124735239320776") or v20:find("111824163160605") or v20:find("75029269564639") then
                    local character = game.Players.LocalPlayer.Character

                    if character and (character:GetAttribute("Knocked") or character:GetAttribute("IsKnocked") or character:GetAttribute("IsCarried") or character:GetAttribute("IsHooked") or character:GetAttribute("Hooked")) then
                        if setnamecallmethod then
                            setnamecallmethod(v18)
                        end

                        arg.Priority = Enum.AnimationPriority.Core
                        arg:AdjustWeight(0, 0)
                        arg:AdjustSpeed(0)
                        arg:Stop(0)
                        return
                    end
                end
            end

            if _G.spoofAvatarEnabled and v18 == "GetUserThumbnailAsync" and arg == game:GetService("Players") and ({...})[1] == localPlayer.UserId then
                return _G.spoofAvatarId, true
            end

            if _G.FakePerfectLandingEnabled and v18 == "FireServer" and tostring(arg) == "Fall" and localPlayer.Team and localPlayer.Team.Name == "Survivors" then
                if not _G.PerfectLandingCooldown then
                    task.spawn(function()
                        _G.PerfectLandingCooldown = true
                        local character = game.Players.LocalPlayer.Character

                        if character then
                            character:SetAttribute("speedboost", 1.4)
                        end

                        task.wait(3)
                        local character2 = game.Players.LocalPlayer.Character

                        if character2 and character2:GetAttribute("speedboost") == 1.4 then
                            character2:SetAttribute("speedboost", 1)
                        end

                        task.wait(1)
                        _G.PerfectLandingCooldown = false
                    end)
                end

                return
            end

            if _G.isSilentAimEnabled and v18 == "FireServer" and tostring(arg) == "Fire" and arg.Parent and arg.Parent.Name == "Twist of Fate" then
                if _G.FiringSilentAim then
                    if setnamecallmethod then
                        setnamecallmethod(v18)
                    end

                    return v17(arg, ...)
                end

                if _G.JustForceFired and tick() - _G.JustForceFired < 0.5 then
                    return
                end

                if _G.getSilentAimTargetDirection then
                    local ok, result, result2, result3 = pcall(_G.getSilentAimTargetDirection)

                    if ok and result and result2 and result3 then
                        local value = select(1, ...)

                        if result.X == result.X then
                            task.spawn(function()
                                local character = game.Players.LocalPlayer.Character
                                local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
                                local rootJoint = humanoidRootPart

                                if humanoidRootPart then
                                    local rootJoint2 = humanoidRootPart:FindFirstChild("RootJoint")
                                    rootJoint = rootJoint2 or character:FindFirstChild("RootJoint", true)
                                end

                                local attribute = character and character:GetAttribute("IsCarried")
                                local cFrame = nil
                                local v19 = nil

                                if humanoidRootPart and rootJoint and result3 then
                                    local vector = Vector3.new(result3.X - humanoidRootPart.Position.X, 0, result3.Z - humanoidRootPart.Position.Z)

                                    if vector.Magnitude > 0.001 then
                                        local c0 = rootJoint.C0
                                        v19 = c0
                                        local cframe = CFrame.lookAt(humanoidRootPart.Position, humanoidRootPart.Position + vector.Unit)
                                        local c02 = humanoidRootPart.CFrame:ToObjectSpace(cframe) * c0

                                        if not attribute then
                                            cFrame = humanoidRootPart.CFrame
                                            humanoidRootPart.CFrame = cframe
                                        end

                                        rootJoint.C0 = c02
                                        local updateCharacterLook = game:GetService("ReplicatedStorage"):FindFirstChild("UpdateCharacterLook", true)

                                        if updateCharacterLook then
                                            local torso = character:FindFirstChild("Torso")
                                            local head = character:FindFirstChild("Head")
                                            local neck = head and head:FindFirstChild("Neck") or torso and torso:FindFirstChild("Neck")
                                            local rightHip = torso and torso:FindFirstChild("Right Hip")
                                            local leftHip = torso and torso:FindFirstChild("Left Hip")
                                            local rightShoulder = torso and torso:FindFirstChild("Right Shoulder")

                                            if neck and rightHip and leftHip and rightShoulder then
                                                updateCharacterLook:FireServer(neck.C0, c02, rightHip.C0, leftHip.C0, rightShoulder.C0)
                                            end
                                        end
                                    end
                                end

                                if cFrame then
                                    task.wait()
                                end

                                _G.FiringSilentAim = true

                                pcall(function()
                                    arg:FireServer(value, result)
                                end)

                                if cFrame then
                                    task.wait()
                                end

                                _G.FiringSilentAim = false

                                if humanoidRootPart and cFrame then
                                    humanoidRootPart.CFrame = cFrame
                                end

                                if rootJoint and v19 then
                                    rootJoint.C0 = v19
                                end
                            end)

                            return
                        end

                        if setnamecallmethod then
                            setnamecallmethod(v18)
                        end

                        return v17(arg, ...)
                    end
                end
            end

            if _G.FlaskSilentAimEnabled and v18 == "FireServer" and typeof(arg) == "Instance" and tostring(arg) == "ThrowFlask" and arg.Parent and arg.Parent.Name == "Cure" then
                if _G.FiringFlaskSilentAim then
                    if setnamecallmethod then
                        setnamecallmethod(v18)
                    end

                    return v17(arg, ...)
                end

                if _G.getFlaskSilentAimTargetDirection then
                    local tbl7 = {...}
                    local v19 = tbl7[2]
                    local position = v19 or workspace.CurrentCamera.CFrame.Position
                    local ok, result, result2 = pcall(_G.getFlaskSilentAimTargetDirection, position)

                    if ok and result and result2 and result.X == result.X then
                        task.spawn(function()
                            _G.FiringFlaskSilentAim = true

                            pcall(function()
                                local character = game:GetService("Players").LocalPlayer.Character

                                if character then
                                    local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

                                    if humanoidRootPart then
                                        local vector = Vector3.new(result.X, 0, result.Z)

                                        if vector.Magnitude > 0.01 then
                                            humanoidRootPart.CFrame = CFrame.new(humanoidRootPart.Position, humanoidRootPart.Position + vector.Unit)
                                        end
                                    end
                                end
                            end)

                            tbl7[1] = result
                            tbl7[2] = result2

                            pcall(function()
                                arg:FireServer(unpack(tbl7))
                            end)

                            _G.FiringFlaskSilentAim = false
                        end)

                        return
                    end
                end
            end

            if _G.SpearSilentAimEnabled and v18 == "FireServer" and tostring(arg) == "Spearthrow" and arg.Parent and arg.Parent.Name == "Veil" then
                if _G.FiringSpearSilentAim then
                    if setnamecallmethod then
                        setnamecallmethod(v18)
                    end

                    return v17(arg, ...)
                end

                if _G.getSpearSilentAimTargetDirection then
                    local tbl7 = {...}
                    local v19 = tbl7[2]
                    local n6 = v19 or 165
                    local ok, result, result2 = pcall(_G.getSpearSilentAimTargetDirection, n6, tbl7[3])

                    if ok and result and result2 then
                        task.spawn(function()
                            _G.FiringSpearSilentAim = true

                            pcall(function()
                                local character = game.Players.LocalPlayer.Character

                                if character then
                                    local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

                                    if humanoidRootPart then
                                        local vector = Vector3.new(result.X, 0, result.Z)

                                        if vector.Magnitude > 0.01 then
                                            humanoidRootPart.CFrame = CFrame.new(humanoidRootPart.Position, humanoidRootPart.Position + vector.Unit)
                                        end
                                    end
                                end
                            end)

                            tbl7[1] = result
                            tbl7[3] = result2
                            tbl7[4] = 0

                            pcall(function()
                                arg:FireServer(unpack(tbl7))
                            end)

                            _G.FiringSpearSilentAim = false
                        end)

                        return
                    end
                end
            end

            if setnamecallmethod then
                setnamecallmethod(v18)
            end

            return v17(arg, ...)
        end)
    end

    v16:AddToggle({
        Title = "Fake Perfect Landing",
        Default = false,
        Callback = function(fakePerfectLandingEnabled)
            _G.FakePerfectLandingEnabled = fakePerfectLandingEnabled

            if not fakePerfectLandingEnabled then
                local character = localPlayer.Character

                if character and character:GetAttribute("speedboost") == 1.4 then
                    character:SetAttribute("speedboost", 1)
                end

                _G.PerfectLandingCooldown = false
            end
        end,
    })

    local flag20 = false
    local connection7 = nil
    local connection8 = nil
    local flag21 = false
    local v17 = nil

    local function fn19(character)
        if connection8 then
            connection8:Disconnect()
        end

        connection8 = character:GetAttributeChangedSignal("speedboost"):Connect(function()
            if not flag20 then
                return
            end

            if not localPlayer.Team or localPlayer.Team.Name ~= "Survivors" then
                return
            end
            local attribute = character:GetAttribute("speedboost")
            local n6 = attribute or 1

            if n6 > 1 then
                if not flag21 then
                    v17 = n6
                end
            elseif n6 <= 1 and v17 and not flag21 then
                flag21 = true
                local v18 = v17
                v17 = nil

                task.spawn(function()
                    local character2 = localPlayer.Character

                    if character2 then
                        character2:SetAttribute("speedboost", v18)
                    end

                    task.wait(3)
                    local character3 = localPlayer.Character

                    if character3 and character3:GetAttribute("speedboost") == v18 then
                        character3:SetAttribute("speedboost", 1)
                    end

                    flag21 = false
                end)
            end
        end)
    end

    v16:AddToggle({
        Title = "Fake Time To Grow Up",
        Default = false,
        Callback = function(arg)
            flag20 = arg

            if arg then
                if localPlayer.Character then
                    fn19(localPlayer.Character)
                end

                if not connection7 then
                    connection7 = localPlayer.CharacterAdded:Connect(fn19)
                end
            else
                if connection7 then
                    connection7:Disconnect()
                    connection7 = nil
                end

                if connection8 then
                    connection8:Disconnect()
                    connection8 = nil
                end

                flag21 = false
                v17 = nil
            end
        end,
    })

    local v18 = v2:AddSection("Generator Info")
    local flag22 = false
    local connection9 = nil

    local function fn20()
        for i, descendant in ipairs(workspace:GetDescendants()) do
            if descendant:IsA("BillboardGui") and descendant.Name == "LynxGenESP" then
                descendant:Destroy()
            end
        end
    end

    local tbl7 = {}
    local thread6 = nil

    local function fn21()
        local tbl8 = {}
        local map = workspace:FindFirstChild("Map")

        if map then
            for i, descendant in ipairs(map:GetDescendants()) do
                if descendant:IsA("Model") and descendant.Name == "Generator" then
                    local generatorBody = descendant:FindFirstChild("GeneratorBody")
                    local primaryPart = generatorBody or descendant.PrimaryPart or descendant:FindFirstChildWhichIsA("BasePart")

                    if primaryPart then
                        table.insert(tbl8, {model = descendant, part = primaryPart})
                    end
                end
            end
        end

        tbl7 = tbl8
    end

    v18:AddToggle({
        Title = "Show Generator Progression",
        Default = false,
        Callback = function(arg)
            flag22 = arg

            if not arg then
                if connection9 then
                    connection9:Disconnect()
                    connection9 = nil
                end

                if thread6 then
                    pcall(task.cancel, thread6)
                    thread6 = nil
                end

                fn20()
                return
            end

            thread6 = task.spawn(function()
                while flag22 do
                    fn21()
                    task.wait(3)
                end
            end)

            connection9 = RunService.RenderStepped:Connect(function()
                for i, v19 in ipairs(tbl7) do
                    local model = v19.model
                    local part2 = v19.part

                    if model and model.Parent and part2 and part2.Parent then
                        local attribute = model:GetAttribute("RepairProgress")
                        local n6 = attribute or 0
                        local lynxGenESP = part2:FindFirstChild("LynxGenESP")
                        local v20 = lynxGenESP

                        if not lynxGenESP then
                            local billboardGui = Instance.new("BillboardGui")
                            v20 = billboardGui
                            billboardGui.Name = "LynxGenESP"
                            billboardGui.Size = UDim2.new(0, 65, 0, 24)
                            billboardGui.StudsOffset = Vector3.new(0, 4.5, 0)
                            billboardGui.AlwaysOnTop = true
                            billboardGui.Parent = part2
                            local textLabel = Instance.new("TextLabel")
                            textLabel.Name = "ProgText"
                            textLabel.Size = UDim2.new(1, 0, 0, 14)
                            textLabel.Position = UDim2.new(0, 0, 0, 0)
                            textLabel.BackgroundTransparency = 1
                            textLabel.TextStrokeTransparency = 0.3
                            textLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
                            textLabel.Font = Enum.Font.GothamBlack
                            textLabel.TextSize = 11
                            textLabel.TextColor3 = Color3.new(1, 1, 1)
                            textLabel.ZIndex = 2
                            textLabel.Parent = billboardGui
                            local frame2 = Instance.new("Frame")
                            frame2.Name = "BackBar"
                            frame2.Size = UDim2.new(1, 0, 0, 5)
                            frame2.Position = UDim2.new(0, 0, 0, 17)
                            frame2.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
                            frame2.BackgroundTransparency = 0.2
                            frame2.BorderSizePixel = 0
                            frame2.Parent = billboardGui
                            local uiCorner2 = Instance.new("UICorner")
                            uiCorner2.CornerRadius = UDim.new(1, 0)
                            uiCorner2.Parent = frame2
                            local uiStroke2 = Instance.new("UIStroke")
                            uiStroke2.Color = Color3.fromRGB(0, 0, 0)
                            uiStroke2.Thickness = 1.2
                            uiStroke2.Transparency = 0.3
                            uiStroke2.Parent = frame2
                            local frame3 = Instance.new("Frame")
                            frame3.Name = "FillBar"
                            frame3.Size = UDim2.new(0, 0, 1, 0)
                            frame3.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
                            frame3.BorderSizePixel = 0
                            frame3.Parent = frame2
                            local uiCorner3 = Instance.new("UICorner")
                            uiCorner3.CornerRadius = UDim.new(1, 0)
                            uiCorner3.Parent = frame3
                        end

                        local backBar = v20:FindFirstChild("BackBar")
                        local fillBar = backBar and backBar:FindFirstChild("FillBar")
                        local progText = v20:FindFirstChild("ProgText")

                        if fillBar and progText then
                            local n7 = math.clamp(n6, 0, 100)
                            progText.Text = string.format("%.1f%%", n7)
                            fillBar.Size = UDim2.new(n7 / 100, 0, 1, 0)

                            if n7 >= 100 then
                                fillBar.BackgroundColor3 = Color3.fromRGB(50, 255, 50)
                            elseif n7 > 0 then
                                fillBar.BackgroundColor3 = Color3.fromRGB(255, 200, 50)
                            else
                                fillBar.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
                            end
                        end
                    end
                end
            end)
        end,
    })

    local v19 = v2:AddSection("Bypass Gate")

    v19:AddToggle({
        Title = "Bypass Gate",
        Default = false,
        Callback = function(arg)
            for k, v20 in pairs(fn3()) do
                local gate = v20:FindFirstChild("Gate")

                if gate then
                    local leftGate = gate:FindFirstChild("LeftGate")
                    local rightGate = gate:FindFirstChild("RightGate")
                    local box = gate:FindFirstChild("Box")

                    if arg then
                        if leftGate then
                            leftGate.Transparency = 1
                            leftGate.CanCollide = false
                        end

                        if rightGate then
                            rightGate.Transparency = 1
                            rightGate.CanCollide = false
                        end

                        if box then
                            box.CanCollide = false
                        end
                    else
                        if leftGate then
                            leftGate.Transparency = 0
                            leftGate.CanCollide = true
                        end

                        if rightGate then
                            rightGate.Transparency = 0
                            rightGate.CanCollide = true
                        end

                        if box then
                            box.CanCollide = true
                        end
                    end
                end
            end
        end,
    })

    local function fn22()
        task.spawn(function()
            local v20 = fn2()
            if not v20 then
                fn("Beat", "Character not found!")
                return
            end

            if localPlayer.Team and (localPlayer.Team.Name == "Spectator" or localPlayer.Team.Name == "Menu" or localPlayer.Team.Name == "Lobby") then
                fn("Beat", "You are not in a Match (Still in Lobby/Spectator)!")
                return
            end
            local map = workspace:FindFirstChild("Map")

            if map then
                for i, descendant in ipairs(map:GetDescendants()) do
                    local v21 = string.lower(descendant.Name)

                    if descendant:IsA("BasePart") and (string.find(v21, "fininshline") or string.find(v21, "finishline") or v21 == "finish line" or v21 == "escape" or v21 == "exittrigger" or v21 == "escapetrigger") then
                        pcall(function()
                            v20.CFrame = descendant.CFrame
                            task.wait(0.2)

                            if firetouchinterest then
                                firetouchinterest(v20, descendant, 0)
                                task.wait(0.1)
                                firetouchinterest(v20, descendant, 1)
                            end

                            task.wait(0.5)
                        end)
                    end
                end
            end

            fn("Beat", "Auto Escape triggered!")
        end)
    end

    local f4 = Enum.KeyCode.F4
    local str6 = "F4"
    local v20 = nil

    v19:AddToggle({
        Title = "Enable Beat Game Shortcut",
        Default = false,
        Callback = function(arg)
            if arg then
                if not v20 then
                    v20 = lib.FeatureHUDManager:AddButton("Beat Game", function()
                        fn22()
                    end, str6)

                    tbl.Register(v20, "Survivor")
                end
            elseif v20 then
                lib.FeatureHUDManager:RemoveButton(v20)
                v20 = nil
            end
        end,
    })

    v19:AddHotkey({
        Title = "Beat Game Hotkey",
        Default = "F4",
        Callback = function(arg, beatGameHotkeySetTo)
            f4 = arg
            str6 = beatGameHotkeySetTo

            if v20 then
                v20:UpdateHotkey(beatGameHotkeySetTo)
            end

            fn("Hotkey", "Beat Game Hotkey set to: " .. beatGameHotkeySetTo)
        end,
    })

    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then
            return
        end

        if input.KeyCode == f4 then
            fn22()
        end
    end)

    local v21 = v2:AddSection("Instant Teleport (Gate)", false, false)
    local startGate = nil

    v21:AddToggle({
        Title = "Instant Teleport (Gate)",
        Default = false,
        Callback = function(arg)
            task.spawn(function()
                local ReplicatedStorage2 = game:GetService("ReplicatedStorage")
                local gateClient = ReplicatedStorage2:FindFirstChild("GateClient", true)

                if not gateClient then
                    pcall(function()
                        gateClient = ReplicatedStorage2:WaitForChild("Modules", 3):WaitForChild("Items", 3):WaitForChild("GateClient", 3)
                    end)
                end

                if gateClient then
                    local ok, result = pcall(require, gateClient)

                    if ok and type(result) == "table" and result.StartGate then
                        if not startGate then
                            startGate = result.StartGate
                        end

                        if arg then
                            result.StartGate = function(arg2, ...)
                                local gateDuration = arg2.gateDuration
                                arg2.gateDuration = 0
                                local v22 = startGate(arg2, ...)
                                arg2.gateDuration = gateDuration
                                return v22
                            end
                        else
                            result.StartGate = startGate
                        end
                    end
                end
            end)
        end,
    })

    task.wait()
    local v22 = v:AddTab({Name = "Killer", Icon = "boss"})
    local flag23 = false
    local thread7 = nil
    local connection10 = nil

    v22:AddSection("Auto Hook"):AddToggle({
        Title = "Enable Auto Hook",
        Default = false,
        NoSave = true,
        Callback = function(arg)
            flag23 = arg

            if thread7 then
                pcall(task.cancel, thread7)
                thread7 = nil
            end

            if connection10 then
                connection10:Disconnect()
                connection10 = nil
            end

            if not arg then
                return
            end
            local carry = ReplicatedStorage.Remotes.Carry
            local carrySurvivorEvent = carry.CarrySurvivorEvent
            local hookEvent = carry.HookEvent
            local flag24 = false

            local function fn23()
                local team = localPlayer.Team
                local flag25 = team and localPlayer.Team.Name == "Killer"
                return flag25
            end

            local v23 = nil
            local n6 = 0

            local function fn24()
                local now = tick()
                local flag25

                if v23 then
                    flag25 = false
                else
                    flag25 = true
                end

                if not flag25 then
                    flag25 = now - n6 > 5
                end

                if not flag25 and v23 then
                    for i, v24 in ipairs(v23) do
                        if not v24.model.Parent or not v24.part.Parent then
                            flag25 = true
                            break
                        end
                        continue
                    end
                end

                if flag25 then
                    local tbl8 = {}
                    local map = workspace:FindFirstChild("Map")
                    local v24 = map or workspace

                    for i, descendant in ipairs(v24:GetDescendants()) do
                        if descendant.Name == "Hook" and descendant:IsA("Model") then
                            local hookPoint = descendant:FindFirstChild("HookPoint")

                            if hookPoint then
                                table.insert(tbl8, {model = descendant, part = hookPoint})
                            end
                        end
                    end

                    v23 = tbl8
                    n6 = now
                end

                return v23
            end

            local function fn25(arg2, arg3)
                local humanoidRootPart = arg2:FindFirstChild("HumanoidRootPart")
                if not humanoidRootPart then
                    return false
                end

                for i, v24 in ipairs(arg3) do
                    if v24.part and v24.part.Parent and (v24.part.Position - humanoidRootPart.Position).Magnitude < 6 then
                        return true
                    end
                end

                return false
            end

            local function fn26(arg2)
                local flag25 = arg2:GetAttribute("IsCarried") == true
                return flag25
            end

            local function fn27(arg2)
                local v24 = nil
                local huge = math.huge
                local character = nil
                local v25 = fn2()
                if not v25 then
                    return nil, nil
                end

                for i, player in ipairs(Players:GetPlayers()) do
                    if player ~= localPlayer and player.Character and player.Team and player.Team.Name == "Survivors" then
                        local humanoidRootPart = player.Character:FindFirstChild("HumanoidRootPart")
                        local humanoid = player.Character:FindFirstChildOfClass("Humanoid")

                        if humanoidRootPart and humanoid then
                            local n7 = humanoid.MaxHealth > 0 and humanoid.Health / humanoid.MaxHealth or 0

                            if n7 <= 0.25 and n7 > 0 and not fn25(player.Character, arg2) and not fn26(player.Character) then
                                local magnitude = (humanoidRootPart.Position - v25.Position).Magnitude

                                if magnitude < huge then
                                    huge = magnitude
                                    v24 = humanoidRootPart
                                    character = player.Character
                                end
                            end
                        end
                    end
                end

                return v24, character
            end

            local function fn28(arg2, arg3)
                local v24 = nil
                local huge = math.huge

                for i, v25 in ipairs(arg3) do
                    if v25.part and v25.part.Parent then
                        local magnitude = (v25.part.Position - arg2).Magnitude

                        if magnitude < huge then
                            huge = magnitude
                            v24 = v25
                        end
                    end
                end

                return v24
            end

            local function fn29()
                if not flag23 or flag24 then
                    return
                end

                if not fn23() then
                    return
                end

                if not fn2() then
                    return
                end
                local character = localPlayer.Character
                if not character then
                    return
                end

                if character:GetAttribute("IsStunned") then
                    return
                end

                if character:GetAttribute("Immobile") then
                    return
                end

                if character:GetAttribute("IsCarrying") then
                    return
                end
                local v24 = fn24()
                if #v24 == 0 then
                    return
                end
                local v25, v26 = fn27(v24)
                if not v25 or not v26 then
                    return
                end

                if not v25.Parent then
                    return
                end
                local v27 = fn28(v25.Position, v24)
                if not v27 then
                    return
                end
                flag24 = true

                task.spawn(function()
                    pcall(function()
                        local v28 = fn2()
                        if not v28 or not v28.Parent then
                            return
                        end
                        v28.CFrame = CFrame.new(v25.Position + Vector3.new(0, 3, 0), v25.Position)
                        task.wait(0.2)
                        if not v26 or not v26.Parent then
                            return
                        end
                        carrySurvivorEvent:FireServer(v26)
                        task.wait(0.5)
                        local v29 = fn2()
                        if not v29 or not v29.Parent then
                            return
                        end

                        if not v27.part or not v27.part.Parent then
                            return
                        end
                        v29.CFrame = CFrame.new(v27.part.Position + Vector3.new(0, 3, 0))
                        task.wait(0.3)
                        local hookPoint = v27.model:FindFirstChild("HookPoint")
                        local hookHitbox = hookPoint or v27.model:FindFirstChild("HookHitbox") or v27.part

                        if hookHitbox and hookHitbox.Parent then
                            hookEvent:FireServer(hookHitbox)
                        end
                    end)

                    task.wait(1)
                    flag24 = false
                end)
            end

            connection10 = localPlayer.CharacterAdded:Connect(function()
                flag24 = false
                v23 = nil
            end)

            thread7 = task.spawn(function()
                while flag23 do
                    pcall(fn29)
                    task.wait(1.5)
                end
            end)
        end,
    })

    local flag24 = false

    v22:AddSection("Kill All Instant"):AddToggle({
        Title = "Kill All (Risk Ban)",
        Default = false,
        NoSave = true,
        Callback = function(arg)
            flag24 = arg

            if arg then
                task.spawn(function()
                    local ok, result = pcall(function()
                        return ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Attacks"):WaitForChild("BasicAttack")
                    end)

                    if not ok or not result then
                        return
                    end

                    while flag24 do
                        local v23 = fn2()
                        local character = localPlayer.Character

                        if v23 and v23.Parent and character and not character:GetAttribute("IsCarried") and not character:GetAttribute("IsStunned") and not character:GetAttribute("Immobile") then
                            for i, player in ipairs(Players:GetPlayers()) do
                                if not flag24 then
                                    break
                                end

                                if player ~= localPlayer and player.Character then
                                    local humanoidRootPart = player.Character:FindFirstChild("HumanoidRootPart")
                                    local humanoid = player.Character:FindFirstChildOfClass("Humanoid")

                                    if humanoidRootPart and humanoidRootPart.Parent and humanoid and humanoid.Health > 0 then
                                        pcall(function()
                                            v23.CFrame = humanoidRootPart.CFrame * CFrame.new(0, 0, 2)
                                        end)

                                        task.wait(0.1)

                                        pcall(function()
                                            result:FireServer()
                                        end)

                                        task.wait(0.2)
                                    end
                                end
                            end
                        end

                        task.wait(0.3)
                    end
                end)
            end
        end,
    })

    local flag25 = false
    local n6 = 12
    local v23 = v22:AddSection("Auto Attack")

    v23:AddToggle({
        Title = "Auto Attack (No Animation)",
        Default = false,
        Callback = function(arg)
            flag25 = arg

            if arg then
                task.spawn(function()
                    local ok, result = pcall(function()
                        return ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Attacks"):WaitForChild("BasicAttack")
                    end)

                    if not ok or not result then
                        return
                    end

                    while flag25 do
                        local v24 = fn2()
                        local character = localPlayer.Character

                        if v24 and v24.Parent and character and not character:GetAttribute("IsCarried") and not character:GetAttribute("IsStunned") and not character:GetAttribute("Immobile") then
                            for i, player in ipairs(Players:GetPlayers()) do
                                if not flag25 then
                                    break
                                end

                                if player ~= localPlayer and player.Character then
                                    local humanoidRootPart = player.Character:FindFirstChild("HumanoidRootPart")
                                    local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
                                    if not humanoidRootPart or not humanoidRootPart.Parent or not humanoid or humanoid.Health <= 0 or (humanoidRootPart.Position - v24.Position).Magnitude > n6 then
                                        continue
                                    end

                                    pcall(function()
                                        result:FireServer(false)
                                    end)

                                    break
                                end

                                continue
                            end
                        end

                        task.wait(0.15)
                    end
                end)
            end
        end,
    })

    v23:AddInput({
        Title = "Attack Range (studs)",
        Default = "12",
        Callback = function(arg)
            local num = tonumber(arg)

            if num then
                n6 = num
            end
        end,
    })

    local flag26 = false

    v22:AddSection("Killer Utility"):AddToggle({
        Title = "No Flashlight (Anti Blind)",
        Default = false,
        Callback = function(arg)
            flag26 = arg

            if arg then
                task.spawn(function()
                    while flag26 do
                        local playerGui = localPlayer:FindFirstChild("PlayerGui")

                        if playerGui then
                            for k, descendant in pairs(playerGui:GetDescendants()) do
                                if descendant:IsA("GuiObject") and descendant.Name == "Blind" then
                                    descendant:Destroy()
                                end
                            end
                        end

                        task.wait(1)
                    end
                end)
            end
        end,
    })

    local v24 = v22:AddSection("Drop All Pallet [OP]")
    local h2 = Enum.KeyCode.H

    local function fn23()
        local remotes = ReplicatedStorage:FindFirstChild("Remotes")
        if not remotes then
            return
        end
        local pallet = remotes:FindFirstChild("Pallet")
        if not pallet then
            return
        end
        local palletDropEvent = pallet:FindFirstChild("PalletDropEvent")
        local palletDropAnim = palletDropEvent or pallet:FindFirstChild("PalletDropAnim")
        if not palletDropAnim then
            fn("Error", "PalletDrop event not found!")
            return
        end
        local n7 = 0

        for i, descendant in ipairs(workspace:GetDescendants()) do
            if descendant.Name == "PalletPoint" then
                pcall(function()
                    palletDropAnim:FireServer(descendant)
                    n7 = n7 + 1
                end)
            end
        end

        fn("Success!", "Dropped " .. n7 .. " Pallets on the map!")
    end

    local v25 = nil
    local flag27 = false
    local str7 = "H"

    v24:AddToggle({
        Title = "Enable Drop Pallet Shortcut",
        Default = false,
        Callback = function(arg)
            flag27 = arg

            if arg then
                if not v25 then
                    v25 = lib.FeatureHUDManager:AddButton("Drop All Pallets", function()
                        fn23()
                    end, str7)

                    tbl.Register(v25, "Killer")
                end
            elseif v25 then
                lib.FeatureHUDManager:RemoveButton(v25)
                v25 = nil
            end
        end,
    })

    v24:AddButton({Title = "Drop All Pallets Instantly", Callback = fn23})

    v24:AddHotkey({
        Title = "Hotkey PC",
        Default = "H",
        Callback = function(arg, dropPalletHotkeySetTo)
            h2 = arg
            str7 = dropPalletHotkeySetTo

            if v25 then
                v25:UpdateHotkey(dropPalletHotkeySetTo)
            end

            fn("Hotkey", "Drop Pallet Hotkey set to: " .. dropPalletHotkeySetTo)
        end,
    })

    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if not gameProcessed and flag27 and input.KeyCode == h2 then
            fn23()
        end
    end)

    local v26 = v22:AddSection("No Cooldown SKill")
    local flag28 = false

    v26:AddToggle({
        Title = "No Cooldown (M2 & Q) [Hidden]",
        Default = false,
        Callback = function(arg)
            flag28 = arg

            if arg then
                fn("Active!", "No Cooldown Hidden (Auto-Hook) running.")

                task.spawn(function()
                    while flag28 do
                        if localPlayer:GetAttribute("SelectedKiller") == "Hidden" then
                            local tbl8 = {}

                            if localPlayer.Character then
                                table.insert(tbl8, localPlayer.Character)
                            end

                            local playerScripts = localPlayer:FindFirstChild("PlayerScripts")

                            if playerScripts then
                                table.insert(tbl8, playerScripts)
                            end

                            local v27, v28, v29 = ipairs(tbl8)
                            local v30 = v29
                            local v31 = v27
                            local v32 = v28

                            while true do
                                local v33, v34 = v31(v32, v30)
                                if v33 == nil then
                                    break
                                end

                                for i, descendant in ipairs(v34:GetDescendants()) do
                                    if descendant:IsA("LocalScript") and descendant.Name == "Powers" and not descendant:GetAttribute("HiddenHooked") then
                                        local ok, result = pcall(getsenv, descendant)

                                        if ok and result then
                                            if result.startCooldown and not _G.OldStartCooldown then
                                                _G.OldStartCooldown = hookfunction(result.startCooldown, function() end)
                                            end

                                            if result.task and result.task.delay and not _G.OldTaskDelay then
                                                _G.OldTaskDelay = hookfunction(result.task.delay, function(arg2, arg3)
                                                    if arg2 ~= 17 and arg2 ~= 25 then
                                                        return _G.OldTaskDelay(arg2, arg3)
                                                    end
                                                    return task.spawn(arg3)
                                                end)
                                            end

                                            descendant:SetAttribute("HiddenHooked", true)
                                        end
                                    end
                                end

                                v30 = v33
                            end
                        end

                        task.wait(1)
                    end
                end)
            else
                fn("Inactive!", "No Cooldown Hidden turned off.")

                if _G.OldStartCooldown or _G.OldTaskDelay then
                    local tbl8 = {}

                    if localPlayer.Character then
                        table.insert(tbl8, localPlayer.Character)
                    end

                    local playerScripts = localPlayer:FindFirstChild("PlayerScripts")

                    if playerScripts then
                        table.insert(tbl8, playerScripts)
                    end

                    local v27, v28, v29 = ipairs(tbl8)
                    local v30 = v29
                    local v31 = v27
                    local v32 = v28

                    while true do
                        local v33, v34 = v31(v32, v30)
                        if v33 == nil then
                            break
                        end

                        for i, descendant in ipairs(v34:GetDescendants()) do
                            if descendant:IsA("LocalScript") and descendant.Name == "Powers" then
                                local ok, result = pcall(getsenv, descendant)

                                if ok and result then
                                    if _G.OldStartCooldown and result.startCooldown then
                                        hookfunction(result.startCooldown, _G.OldStartCooldown)
                                    end

                                    if _G.OldTaskDelay and result.task and result.task.delay then
                                        hookfunction(result.task.delay, _G.OldTaskDelay)
                                    end

                                    descendant:SetAttribute("HiddenHooked", nil)
                                end
                            end
                        end

                        v30 = v33
                    end

                    _G.OldStartCooldown = nil
                    _G.OldTaskDelay = nil
                end
            end
        end,
    })

    v26:AddToggle({
        Title = "No Cooldown (Q & M2) [Myers]",
        Default = false,
        Callback = function(arg)
            if arg then
                local v27 = nil
                local v28 = nil
                local v29 = nil
                local v30 = nil
                local v31 = nil
                local v32 = nil
                local flag29 = false
                local animation = Instance.new("Animation")
                animation.AnimationId = "rbxassetid://77477445889320"
                local v33 = nil

                local function fn24()
                    local v34 = nil
                    local v35, v36, v37 = pairs(getgc())
                    local v38 = v37
                    local v39 = v35
                    local v40 = v36

                    while true do
                        local v41, v42 = v39(v40, v38)
                        if v41 == nil then
                            break
                        end
                        v38 = v41

                        if type(v42) == "function" and islclosure(v42) and not isexecutorclosure(v42) then
                            local ok, result = pcall(debug.getupvalues, v42)

                            if ok and result then
                                local flag30 = false
                                local flag31 = false

                                for k, v43 in pairs(result) do
                                    if typeof(v43) == "Instance" then
                                        if v43.Name == "ConsumeReady" then
                                            flag30 = true
                                        end

                                        if v43.Name == "BasicAttack" then
                                            flag31 = true
                                        end
                                    end
                                end

                                v38 = v41
                                if flag30 and flag31 then
                                    v34 = v42
                                    break
                                end
                            end
                        end
                    end

                    if v34 then
                        local ok, result = pcall(debug.getupvalues, v34)

                        if ok and result then
                            local v41 = nil
                            local v42 = nil
                            local v43 = nil
                            local v44 = nil
                            local v45 = nil
                            local v46, v47, v48 = pairs(result)
                            local v49 = v48
                            local v50 = v46
                            local v51 = v47

                            while true do
                                local v52, v53 = v50(v51, v49)
                                if v52 == nil then
                                    break
                                end
                                v49 = v52

                                if typeof(v53) == "Instance" then
                                    if v53.Name == "BasicAttack" then
                                        v41 = v53
                                    end

                                    if v53.Name == "ConsumeReady" then
                                        v42 = v53
                                    end

                                    if v53.Name == "SoundPlayer" then
                                        v43 = v53
                                    end

                                    if v53.Name == "grab" then
                                        v45 = v53
                                    end
                                elseif type(v53) == "function" then
                                    local ok2, result2 = pcall(debug.getupvalues, v53)

                                    if ok2 and result2 then
                                        local flag30 = false

                                        for k, v54 in pairs(result2) do
                                            if typeof(v54) == "Instance" and v54:IsA("Player") then
                                                flag30 = true
                                                break
                                            end
                                        end

                                        v49 = v52

                                        if flag30 then
                                            v44 = v53
                                        end
                                    end
                                end
                            end

                            if v41 and v44 and v45 then
                                v28 = v41
                                v29 = v42
                                v30 = v43
                                v31 = v44
                                v32 = v45
                                v27 = v34
                                local UserInputService3 = game:GetService("UserInputService")
                                local v52, v53, v54 = pairs(getconnections(UserInputService3.InputBegan))
                                local v55 = v54
                                local v56 = v52
                                local v57 = v53

                                while true do
                                    local v58, v59 = v56(v57, v55)
                                    if v58 == nil then
                                        break
                                    end
                                    v55 = v58
                                    local function_ = v59.Function

                                    if function_ then
                                        local ok2, result2 = pcall(debug.getupvalues, function_)

                                        if ok2 and result2 then
                                            for k, v60 in pairs(result2) do
                                                if v60 == v27 then
                                                    v59:Disable()
                                                end
                                            end

                                            v55 = v58
                                        end
                                    end
                                end

                                return true
                            end
                        end
                    end

                    return false
                end

                local n7 = 0

                local function fn25()
                    n7 = n7 + 1
                    local v34 = n7
                    v27 = nil
                    v28 = nil
                    v29 = nil
                    v30 = nil
                    v31 = nil
                    v32 = nil

                    for i = 1, 30 do
                        if n7 ~= v34 then
                            return
                        end

                        if localPlayer.Team and localPlayer.Team.Name == "Killer" and fn24() then
                            break
                        end
                        task.wait(1)
                    end
                end

                if localPlayer.Character and localPlayer.Team and localPlayer.Team.Name == "Killer" then
                    task.spawn(fn25)
                end

                _G.MyersSpawnConn = localPlayer.CharacterAdded:Connect(function(character)
                    task.wait(2)

                    if localPlayer.Team and localPlayer.Team.Name == "Killer" then
                        task.spawn(fn25)
                    end
                end)

                _G.MyersTeamConn = localPlayer:GetPropertyChangedSignal("Team"):Connect(function()
                    task.wait(2)

                    if localPlayer.Team and localPlayer.Team.Name == "Killer" then
                        task.spawn(fn25)
                    end
                end)

                local function fn26()
                    if flag29 then
                        return
                    end

                    if not v28 or not v31 or not v32 then
                        return
                    end

                    if not localPlayer.Team or localPlayer.Team.Name ~= "Killer" then
                        return
                    end
                    local character = localPlayer.Character
                    if not character then
                        return
                    end
                    local humanoid = character:FindFirstChild("Humanoid")
                    local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

                    if humanoid and humanoidRootPart and humanoid.Health > 0 and not character:GetAttribute("IsCarrying") then
                        flag29 = true
                        local checkInterractable = character:FindFirstChild("CheckInterractable")

                        if checkInterractable then
                            checkInterractable:SetAttribute("action", true)
                        end

                        if not v33 or v33.Parent == nil then
                            v33 = humanoid:LoadAnimation(animation)
                        end

                        v33:Play()

                        if v30 then
                            v30:FireServer("132736711620405", humanoidRootPart, 0.3, 70)
                        end

                        local bodyVelocity = Instance.new("BodyVelocity")
                        bodyVelocity.MaxForce = Vector3.new(100000, 0, 100000)
                        bodyVelocity.Velocity = Vector3.new(0, 0, 0)
                        bodyVelocity.Parent = humanoidRootPart
                        local flag30 = true
                        local v34 = nil

                        local connection11 = game:GetService("RunService").RenderStepped:Connect(function()
                            if flag30 and bodyVelocity.Parent then
                                local currentCamera = workspace.CurrentCamera

                                if currentCamera then
                                    local vector = Vector3.new(currentCamera.CFrame.LookVector.X, 0, currentCamera.CFrame.LookVector.Z)

                                    if vector.Magnitude > 0.001 then
                                        bodyVelocity.Velocity = vector.Unit * 23
                                    end
                                end
                            end
                        end)

                        v28:FireServer(true)

                        if v29 then
                            v29:FireServer()
                        end

                        v34 = v31(function(arg2)
                            if flag30 and v32 then
                                v32:FireServer(arg2)
                                flag30 = false

                                if connection11 then
                                    connection11:Disconnect()
                                end

                                if v33 and v33.IsPlaying then
                                    v33:Stop(0.1)
                                end

                                if bodyVelocity and bodyVelocity.Parent then
                                    bodyVelocity:Destroy()
                                end

                                if checkInterractable then
                                    checkInterractable:SetAttribute("action", false)
                                end

                                if v34 then
                                    v34()
                                end

                                flag29 = false
                            end
                        end)

                        task.delay(2, function()
                            if flag30 then
                                flag30 = false

                                if connection11 then
                                    connection11:Disconnect()
                                end

                                if v33 and v33.IsPlaying then
                                    v33:Stop(0.1)
                                end

                                if bodyVelocity and bodyVelocity.Parent then
                                    bodyVelocity:Destroy()
                                end

                                if checkInterractable then
                                    checkInterractable:SetAttribute("action", false)
                                end

                                if v34 then
                                    v34()
                                end

                                flag29 = false
                            end
                        end)
                    end
                end

                _G.MyersManualQ = UserInputService.InputBegan:Connect(function(input, gameProcessed)
                    if not gameProcessed and input.KeyCode == Enum.KeyCode.Q then
                        fn26()
                    end
                end)

                if localPlayer:GetAttribute("platform") == "Mobile" then
                    local playerGui = localPlayer:FindFirstChild("PlayerGui")

                    if playerGui then
                        local slasherMob = playerGui:FindFirstChild("Slasher-mob")

                        if slasherMob and slasherMob:FindFirstChild("Controls") and slasherMob.Controls:FindFirstChild("move2") then
                            if _G.MyersMobileBtn then
                                _G.MyersMobileBtn:Disconnect()
                                _G.MyersMobileBtn = nil
                            end

                            _G.MyersMobileBtn = slasherMob.Controls.move2.MouseButton1Click:Connect(fn26)
                        end
                    end
                end

                fn("Active!", "Myers Q auto-loader system enabled.")
            else
                if _G.MyersSpawnConn then
                    _G.MyersSpawnConn:Disconnect()
                    _G.MyersSpawnConn = nil
                end

                if _G.MyersTeamConn then
                    _G.MyersTeamConn:Disconnect()
                    _G.MyersTeamConn = nil
                end

                if _G.MyersManualQ then
                    _G.MyersManualQ:Disconnect()
                    _G.MyersManualQ = nil
                end

                if _G.MyersMobileBtn then
                    _G.MyersMobileBtn:Disconnect()
                    _G.MyersMobileBtn = nil
                end

                fn("Inactive!", "No Cooldown Myers turned off.")
            end
        end,
    })

    local flag29 = false

    v26:AddToggle({
        Title = "No Cooldown (M2 & Q) [Abysswalker]",
        Default = false,
        Callback = function(arg)
            flag29 = arg

            if arg then
                fn("Active!", "No Cooldown Abysswalker (Auto-Hook) running.")

                task.spawn(function()
                    while flag29 do
                        if localPlayer:GetAttribute("SelectedKiller") == "Abysswalker" then
                            local tbl8 = {}

                            if localPlayer.Character then
                                table.insert(tbl8, localPlayer.Character)
                            end

                            local playerScripts = localPlayer:FindFirstChild("PlayerScripts")

                            if playerScripts then
                                table.insert(tbl8, playerScripts)
                            end

                            local v27, v28, v29 = ipairs(tbl8)
                            local v30 = v29
                            local v31 = v27
                            local v32 = v28

                            while true do
                                local v33, v34 = v31(v32, v30)
                                if v33 == nil then
                                    break
                                end

                                for i, descendant in ipairs(v34:GetDescendants()) do
                                    if descendant:IsA("LocalScript") and descendant.Name == "Animations" and not descendant:GetAttribute("AbyssHooked") then
                                        local ok, result = pcall(getsenv, descendant)

                                        if ok and result and result.task and result.task.delay then
                                            if not _G.OldTaskDelayAbyss then
                                                _G.OldTaskDelayAbyss = hookfunction(result.task.delay, function(arg2, arg3)
                                                    if arg2 == 30 then
                                                        return task.spawn(arg3)
                                                    end
                                                    return _G.OldTaskDelayAbyss(arg2, arg3)
                                                end)
                                            end

                                            descendant:SetAttribute("AbyssHooked", true)
                                        end
                                    end
                                end

                                v30 = v33
                            end
                        end

                        task.wait(1)
                    end
                end)
            else
                fn("Inactive!", "No Cooldown Abysswalker turned off.")

                if _G.OldTaskDelayAbyss then
                    local tbl8 = {}

                    if localPlayer.Character then
                        table.insert(tbl8, localPlayer.Character)
                    end

                    local playerScripts = localPlayer:FindFirstChild("PlayerScripts")

                    if playerScripts then
                        table.insert(tbl8, playerScripts)
                    end

                    local v27, v28, v29 = ipairs(tbl8)
                    local v30 = v29
                    local v31 = v27
                    local v32 = v28

                    while true do
                        local v33, v34 = v31(v32, v30)
                        if v33 == nil then
                            break
                        end

                        for i, descendant in ipairs(v34:GetDescendants()) do
                            if descendant:IsA("LocalScript") and descendant.Name == "Animations" then
                                local ok, result = pcall(getsenv, descendant)

                                if ok and result and result.task and result.task.delay then
                                    hookfunction(result.task.delay, _G.OldTaskDelayAbyss)
                                    descendant:SetAttribute("AbyssHooked", nil)
                                end
                            end
                        end

                        v30 = v33
                    end

                    _G.OldTaskDelayAbyss = nil
                end
            end
        end,
    })

    local flag30 = false

    v26:AddToggle({
        Title = "Infinite Frenzy [Jeff]",
        Default = false,
        Callback = function(arg)
            flag30 = arg

            if arg then
                fn("Active!", "Infinite Frenzy Jeff berjalan. Tekan tombol skill lagi untuk mematikan!")

                if not _G.JeffFrenzyInputConn then
                    _G.JeffFrenzyInputConn = game:GetService("UserInputService").InputBegan:Connect(function(input, gameProcessed)
                        local flag31 = input.UserInputType == Enum.UserInputType.MouseButton2 or input.KeyCode == Enum.KeyCode.ButtonL1

                        if flag31 then
                            local v27 = _G
                            local jeffFrenzyLoopActive

                            if _G.JeffFrenzyLoopActive then
                                jeffFrenzyLoopActive = false
                            else
                                jeffFrenzyLoopActive = true
                            end

                            v27.JeffFrenzyLoopActive = jeffFrenzyLoopActive
                            local remotes = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")

                            if remotes and remotes:FindFirstChild("Killers") and remotes.Killers:FindFirstChild("Killer") then
                                local killer = remotes.Killers.Killer
                                local cooldownEvent = killer:FindFirstChild("CooldownEvent")
                                local deactivate = killer:FindFirstChild("Deactivate")

                                if _G.JeffFrenzyLoopActive then
                                    if cooldownEvent then
                                        for i, v28 in ipairs(getconnections(cooldownEvent.OnClientEvent)) do
                                            v28:Disable()
                                        end
                                    end

                                    if deactivate then
                                        for i, v28 in ipairs(getconnections(deactivate.OnClientEvent)) do
                                            v28:Disable()
                                        end

                                        if not _G.JeffDeactivateBypass then
                                            _G.JeffDeactivateBypass = deactivate.OnClientEvent:Connect(function()
                                                if _G.JeffFrenzyLoopActive then
                                                    local powerDoneDeactivating = killer:FindFirstChild("PowerDoneDeactivating")

                                                    if powerDoneDeactivating then
                                                        powerDoneDeactivating:FireServer()
                                                    end
                                                end
                                            end)
                                        end
                                    end
                                else
                                    _G.JeffFrenzyBlockActivate = true

                                    task.delay(1.5, function()
                                        _G.JeffFrenzyBlockActivate = false
                                    end)

                                    if cooldownEvent then
                                        for i, v28 in ipairs(getconnections(cooldownEvent.OnClientEvent)) do
                                            v28:Enable()
                                        end
                                    end

                                    if deactivate then
                                        for i, v28 in ipairs(getconnections(deactivate.OnClientEvent)) do
                                            v28:Enable()
                                        end
                                    end

                                    local deactivatefromclient = killer:FindFirstChild("Deactivatefromclient")

                                    if deactivatefromclient then
                                        deactivatefromclient:FireServer()
                                    end

                                    local character = localPlayer.Character

                                    if character then
                                        character:SetAttribute("Frenzy", true)

                                        task.delay(0.05, function()
                                            character:SetAttribute("Frenzy", false)
                                            local humanoid = character:FindFirstChildOfClass("Humanoid")

                                            if humanoid then
                                                local attribute = character:GetAttribute("Speed")
                                                local n7 = attribute or 15
                                                local attribute2 = character:GetAttribute("speedboost")
                                                local n8 = attribute2 or 1
                                                humanoid.WalkSpeed = n7 * n8
                                            end
                                        end)

                                        character:SetAttribute("FrenzyEnding", true)

                                        task.delay(0.05, function()
                                            character:SetAttribute("FrenzyEnding", false)
                                        end)
                                    end
                                end
                            end
                        end
                    end)
                end

                if not _G.JeffNamecallHook then
                    _G.JeffNamecallHook = true
                    local v27 = nil

                    v27 = hookmetamethod(game, "__namecall", function(arg2, ...)
                        if not flag30 then
                            return v27(arg2, ...)
                        end
                        local v28 = getnamecallmethod()

                        if v28 == "FireServer" then
                            local name = arg2.Name

                            if name == "Deactivatefromclient" then
                                if _G.JeffFrenzyLoopActive then
                                    return
                                end
                            elseif name == "BasicAttack" then
                                if _G.JeffFrenzyLoopActive then
                                    local tbl8 = {...}
                                    tbl8[1] = false
                                    return v27(arg2, unpack(tbl8))
                                end
                            elseif name == "ActivatePower" and _G.JeffFrenzyBlockActivate then
                                return
                            end
                        elseif v28 == "GetAttribute" and _G.JeffFrenzyLoopActive and arg2 == localPlayer.Character then
                            if (...) == "Frenzy" then
                                return true
                            end

                            if (...) == "Speed" then
                                local v29 = v27(arg2, ...)

                                if v29 and v29 > 15 then
                                    _G.JeffLastFrenzySpeed = v29
                                end

                                if v29 == 15 and _G.JeffLastFrenzySpeed then
                                    return _G.JeffLastFrenzySpeed
                                end
                                return v29
                            end
                        end

                        return v27(arg2, ...)
                    end)
                end
            else
                fn("Inactive!", "Infinite Frenzy Jeff dimatikan.")
                _G.JeffFrenzyLoopActive = false

                if _G.JeffFrenzyInputConn then
                    _G.JeffFrenzyInputConn:Disconnect()
                    _G.JeffFrenzyInputConn = nil
                end
            end
        end,
    })

    local flag31 = false

    v26:AddToggle({
        Title = "Infinite Pursuit & Invis [Jason]",
        Default = false,
        Callback = function(arg)
            flag31 = arg

            if arg then
                fn("Active!", "Infinite Jason running. Press Q/M2 again to disable skill!")

                if not _G.JasonPursuitInputConn then
                    _G.JasonPursuitInputConn = game:GetService("UserInputService").InputBegan:Connect(function(input, gameProcessed)
                        if gameProcessed then
                            return
                        end
                        local lower = string.lower
                        local attribute = localPlayer:GetAttribute("SelectedKiller")
                        local str8 = attribute or ""
                        local v27 = lower(str8)

                        if v27 == "jason" or v27 == "slasher" then
                            local flag32 = input.UserInputType == Enum.UserInputType.MouseButton2 or input.KeyCode == Enum.KeyCode.ButtonL1

                            if flag32 and _G.JasonPursuitCancel then
                                task.spawn(_G.JasonPursuitCancel)
                                _G.JasonPursuitCancel = nil
                            end
                        end
                    end)
                end

                task.spawn(function()
                    while flag31 do
                        local lower = string.lower
                        local attribute = localPlayer:GetAttribute("SelectedKiller")
                        local str8 = attribute or ""
                        local v27 = lower(str8)

                        if v27 == "jason" or v27 == "slasher" then
                            local playerGui = localPlayer:FindFirstChild("PlayerGui")
                            local slasherMob = playerGui and playerGui:FindFirstChild("Slasher-mob")
                            local move2 = slasherMob and slasherMob:FindFirstChild("Controls") and slasherMob.Controls:FindFirstChild("move2")

                            if move2 and not move2:GetAttribute("JasonHooked") then
                                move2:SetAttribute("JasonHooked", true)

                                move2.MouseButton1Click:Connect(function()
                                    if _G.JasonPursuitCancel then
                                        task.spawn(_G.JasonPursuitCancel)
                                        _G.JasonPursuitCancel = nil
                                    end
                                end)
                            end

                            local tbl8 = {}

                            if localPlayer.Character then
                                table.insert(tbl8, localPlayer.Character)
                            end

                            local playerScripts = localPlayer:FindFirstChild("PlayerScripts")

                            if playerScripts then
                                table.insert(tbl8, playerScripts)
                            end

                            local v28, v29, v30 = ipairs(tbl8)
                            local v31 = v30
                            local v32 = v28
                            local v33 = v29

                            while true do
                                local v34, v35 = v32(v33, v31)
                                if v34 == nil then
                                    break
                                end

                                for i, descendant in ipairs(v35:GetDescendants()) do
                                    if descendant:IsA("LocalScript") and descendant.Name == "Powers" and not descendant:GetAttribute("JasonInfHooked") then
                                        local ok, result = pcall(getsenv, descendant)

                                        if ok and result and result.task and result.task.delay then
                                            if not _G.OldTaskDelayJasonInf then
                                                _G.OldTaskDelayJasonInf = hookfunction(result.task.delay, function(arg2, jasonPursuitCancel)
                                                    local lower2 = string.lower
                                                    local attribute2 = localPlayer:GetAttribute("SelectedKiller")
                                                    local str9 = attribute2 or ""
                                                    local v36 = lower2(str9)

                                                    if v36 == "jason" or v36 == "slasher" then
                                                        if arg2 == 13 then
                                                            return
                                                        end

                                                        if arg2 == 20 then
                                                            _G.JasonPursuitCancel = jasonPursuitCancel
                                                            return
                                                        end

                                                        if arg2 == 80 or arg2 == 60 then
                                                            return task.spawn(jasonPursuitCancel)
                                                        end
                                                    end

                                                    return _G.OldTaskDelayJasonInf(arg2, jasonPursuitCancel)
                                                end)
                                            end

                                            descendant:SetAttribute("JasonInfHooked", true)
                                        end
                                    end
                                end

                                v31 = v34
                            end
                        end

                        task.wait(1)
                    end
                end)
            else
                fn("Inactive!", "Infinite Jason turned off.")
                flag31 = false
                _G.JasonPursuitCancel = nil

                if _G.JasonPursuitInputConn then
                    _G.JasonPursuitInputConn:Disconnect()
                    _G.JasonPursuitInputConn = nil
                end

                if _G.OldTaskDelayJasonInf then
                    local tbl8 = {}

                    if localPlayer.Character then
                        table.insert(tbl8, localPlayer.Character)
                    end

                    local playerScripts = localPlayer:FindFirstChild("PlayerScripts")

                    if playerScripts then
                        table.insert(tbl8, playerScripts)
                    end

                    local v27, v28, v29 = ipairs(tbl8)
                    local v30 = v29
                    local v31 = v27
                    local v32 = v28

                    while true do
                        local v33, v34 = v31(v32, v30)
                        if v33 == nil then
                            break
                        end

                        for i, descendant in ipairs(v34:GetDescendants()) do
                            if descendant:IsA("LocalScript") and descendant.Name == "Powers" then
                                local ok, result = pcall(getsenv, descendant)

                                if ok and result and result.task and result.task.delay then
                                    hookfunction(result.task.delay, _G.OldTaskDelayJasonInf)
                                    descendant:SetAttribute("JasonInfHooked", nil)
                                end
                            end
                        end

                        v30 = v33
                    end

                    _G.OldTaskDelayJasonInf = nil
                end
            end
        end,
    })

    local v27 = v22:AddSection("Hidden M2 Aimbot")
    local flag32 = false
    local flag33 = false
    local n7 = 0
    local connection11 = nil
    local connection12 = nil
    local connection13 = nil

    local function fn24()
        local character = localPlayer.Character
        local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
        if not humanoidRootPart then
            return nil
        end
        local v28 = nil
        local huge = math.huge
        local currentCamera = workspace.CurrentCamera

        for i, player in ipairs(Players:GetPlayers()) do
            if player ~= localPlayer then
                local character2 = player.Character
                local humanoidRootPart2 = character2 and character2:FindFirstChild("HumanoidRootPart")
                local humanoid = character2 and character2:FindFirstChildOfClass("Humanoid")

                if humanoidRootPart2 and humanoid and humanoid.Health > 0 then
                    local flag34 = character2:GetAttribute("Knocked") == true or character2:FindFirstChild("Knocked") ~= nil
                    local flag35 = character2:GetAttribute("IsHooked") == true or character2:FindFirstChild("Hooked") ~= nil

                    if not flag34 and not flag35 then
                        local flag36 = false

                        if player.Team then
                            local v29 = string.lower(player.Team.Name)

                            if v29:find("survivor") or v29:find("runner") or v29:find("lobby") then
                                flag36 = true
                            end
                        else
                            flag36 = true
                        end

                        if flag36 then
                            local magnitude = (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude

                            if magnitude < huge then
                                local raycastParams = RaycastParams.new()
                                raycastParams.FilterDescendantsInstances = {character, character2, currentCamera}
                                raycastParams.FilterType = Enum.RaycastFilterType.Exclude

                                if not workspace:Raycast(currentCamera.CFrame.Position, (humanoidRootPart2.Position - currentCamera.CFrame.Position).Unit * magnitude, raycastParams) then
                                    v28 = humanoidRootPart2
                                    huge = magnitude
                                end
                            end
                        end
                    end
                end
            end
        end

        return v28
    end

    v27:AddToggle({
        Title = "Hidden M2 Aimbot (Nearest Visible)",
        Default = false,
        Callback = function(arg)
            flag32 = arg
            local UserInputService3 = game:GetService("UserInputService")

            if connection11 then
                connection11:Disconnect()
                connection11 = nil
            end

            if connection12 then
                connection12:Disconnect()
                connection12 = nil
            end

            if connection13 then
                connection13:Disconnect()
                connection13 = nil
            end

            flag33 = false

            if arg then
                connection11 = UserInputService3.InputBegan:Connect(function(input, gameProcessed)
                    if not gameProcessed and input.UserInputType == Enum.UserInputType.MouseButton2 then
                        flag33 = true
                        n7 = tick()
                    end
                end)

                connection12 = UserInputService3.InputEnded:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton2 then
                        flag33 = false
                    end
                end)

                task.spawn(function()
                    while flag32 do
                        local playerGui = localPlayer:FindFirstChild("PlayerGui")
                        local hiddenMob = playerGui and playerGui:FindFirstChild("Hidden-mob")
                        local move2 = hiddenMob and hiddenMob:FindFirstChild("Controls") and hiddenMob.Controls:FindFirstChild("move2")

                        if move2 and not move2:GetAttribute("AimbotBound") then
                            move2:SetAttribute("AimbotBound", true)

                            move2.InputBegan:Connect(function(input)
                                if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
                                    flag33 = true
                                    n7 = tick()
                                end
                            end)

                            move2.InputEnded:Connect(function(input)
                                if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
                                    flag33 = false
                                end
                            end)
                        end

                        task.wait(1)
                    end
                end)

                connection13 = RunService.RenderStepped:Connect(function()
                    if flag32 then
                        if localPlayer:GetAttribute("SelectedKiller") ~= "Hidden" then
                            return
                        end
                        local team = localPlayer.Team
                        if not team then
                            return
                        end
                        local v28 = string.lower(team.Name)
                        if not v28:find("killer") and not v28:find("murderer") then
                            return
                        end
                        local character = localPlayer.Character
                        local checkInterractable = character and character:FindFirstChild("CheckInterractable")
                        local flag34 = checkInterractable and checkInterractable:GetAttribute("action") == true
                        local v29 = flag33
                        local flag35 = v29

                        if not v29 and flag34 and tick() - n7 < 2 then
                            flag35 = true
                        end

                        if flag35 then
                            local v30 = fn24()

                            if v30 then
                                local currentCamera = workspace.CurrentCamera
                                currentCamera.CFrame = CFrame.new(currentCamera.CFrame.Position, v30.Position)
                            end
                        end
                    end
                end)
            end
        end,
    })

    local v28 = v22:AddSection("Mask Selection [The Masked]")
    local v29 = nil
    local rightControl = Enum.KeyCode.RightControl

    v28:AddToggle({
        Title = "Enable Mask Selection GUI",
        Default = false,
        Callback = function(arg)
            if arg then
                if not v29 then
                    local screenGui2 = Instance.new("ScreenGui")
                    screenGui2.Name = "VD_MaskSelectionGUI"
                    screenGui2.ResetOnSpawn = false
                    screenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Global
                    local UserInputService3 = game:GetService("UserInputService")
                    local touchEnabled = UserInputService3.TouchEnabled
                    local flag34 = touchEnabled

                    if touchEnabled then
                        if UserInputService3.MouseEnabled then
                            flag34 = false
                        else
                            flag34 = true
                        end
                    end

                    local frame2 = Instance.new("Frame")
                    frame2.Size = UDim2.new(0, 70, 0.7, 0)
                    local vector2 = flag34 and Vector2.new(1, 0.5) or Vector2.new(0, 0.5)
                    frame2.AnchorPoint = vector2
                    local udim2 = flag34 and UDim2.new(0.985, 0, 0.5, 0) or UDim2.new(0.015, 0, 0.5, 0)
                    frame2.Position = udim2
                    frame2.BackgroundTransparency = 1
                    frame2.Active = true
                    frame2.Draggable = false
                    local frame3 = Instance.new("Frame")
                    frame3.Size = UDim2.new(0, 1, 1, 0)
                    local udim22 = flag34 and UDim2.new(0, -6, 0, 0) or UDim2.new(1, 5, 0, 0)
                    frame3.Position = udim22
                    frame3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                    frame3.BorderSizePixel = 0
                    frame3.BackgroundTransparency = 0.5
                    frame3.Parent = frame2
                    local scrollingFrame = Instance.new("ScrollingFrame")
                    scrollingFrame.Size = UDim2.new(1, 0, 1, 0)
                    scrollingFrame.Position = UDim2.new(0, 0, 0, 0)
                    scrollingFrame.BackgroundTransparency = 1
                    scrollingFrame.ScrollBarThickness = 0
                    scrollingFrame.BorderSizePixel = 0
                    scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 660)
                    scrollingFrame.Parent = frame2
                    local uiGridLayout = Instance.new("UIGridLayout")
                    uiGridLayout.CellSize = UDim2.new(0, 60, 0, 60)
                    uiGridLayout.CellPadding = UDim2.new(0, 10, 0, 10)
                    uiGridLayout.FillDirection = Enum.FillDirection.Vertical
                    uiGridLayout.SortOrder = Enum.SortOrder.LayoutOrder
                    uiGridLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
                    uiGridLayout.Parent = scrollingFrame

                    uiGridLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
                        local absoluteContentSize = uiGridLayout.AbsoluteContentSize
                        frame2.Size = UDim2.new(0, absoluteContentSize.X + 10, 0.7, 0)
                        scrollingFrame.Size = UDim2.new(1, -5, 1, 0)
                        scrollingFrame.CanvasSize = UDim2.new(0, absoluteContentSize.X, 0, 0)
                    end)

                    local flag35 = false

                    local function fn25(arg2)
                        if flag35 then
                            return
                        end

                        task.spawn(function()
                            flag35 = true
                            local character = localPlayer.Character
                            if not character then
                                flag35 = false
                                return
                            end
                            local humanoid = character:FindFirstChildOfClass("Humanoid")
                            local remotes = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")

                            if remotes and remotes:FindFirstChild("Killers") and remotes.Killers:FindFirstChild("Masked") then
                                local deactivatepower = remotes.Killers.Masked:FindFirstChild("Deactivatepower")
                                local activatepower = remotes.Killers.Masked:FindFirstChild("Activatepower")
                                local maskon = remotes.Killers.Masked:FindFirstChild("Maskon")
                                local attribute = character:GetAttribute("Mask")
                                local flag36 = attribute and attribute ~= "Richard" and attribute ~= ""
                                local n8 = 1.5

                                if humanoid then
                                    pcall(function()
                                        local animation = Instance.new("Animation")
                                        animation.AnimationId = "rbxassetid://92125118598365"
                                        local v30 = humanoid:LoadAnimation(animation)
                                        v30:Play()
                                        local length = v30.Length > 0 and v30.Length or 1.5
                                        n8 = length
                                    end)
                                end

                                if maskon then
                                    maskon:Fire()
                                end

                                task.wait(n8 / 2)

                                if arg2 then
                                    if activatepower then
                                        activatepower:FireServer(arg2)
                                    end
                                elseif flag36 and deactivatepower then
                                    deactivatepower:FireServer()
                                end

                                task.wait(n8 / 2)
                            end

                            flag35 = false
                        end)
                    end

                    local tbl8 = {
                        Alex = "rbxassetid://76210042448512",
                        Brandon = "rbxassetid://136513658255567",
                        Cobra = "rbxassetid://137413955195148",
                        Rabbit = "rbxassetid://98249074354361",
                        Richter = "rbxassetid://72578975961512",
                        Tony = "rbxassetid://83102567666523",
                    }

                    for i, v30 in ipairs({"Alex", "Brandon", "Cobra", "Rabbit", "Richter", "Tony"}) do
                        local textButton = Instance.new("TextButton")
                        textButton.Size = UDim2.new(0, 60, 0, 60)
                        textButton.BackgroundColor3 = Color3.fromRGB(37, 37, 44)
                        textButton.BorderSizePixel = 0
                        textButton.Text = ""
                        textButton.AutoButtonColor = false
                        textButton.Parent = scrollingFrame
                        local imageLabel = Instance.new("ImageLabel")
                        imageLabel.Size = UDim2.new(1, 0, 1, 0)
                        imageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
                        imageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
                        imageLabel.BackgroundColor3 = Color3.fromRGB(76, 76, 76)
                        imageLabel.BackgroundTransparency = 1
                        imageLabel.Image = "rbxassetid://8012052454"
                        imageLabel.Parent = textButton
                        local imageLabel2 = Instance.new("ImageLabel")
                        imageLabel2.Size = UDim2.new(1, 0, 1, 0)
                        imageLabel2.Position = UDim2.new(0.5, 0, 0.5, 0)
                        imageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
                        imageLabel2.BackgroundTransparency = 1
                        imageLabel2.Image = "rbxassetid://13662414759"
                        imageLabel2.Parent = textButton
                        local imageLabel3 = Instance.new("ImageLabel")
                        imageLabel3.Size = UDim2.new(1, 0, 1, -12)
                        imageLabel3.Position = UDim2.new(0.5, 0, 0, 0)
                        imageLabel3.AnchorPoint = Vector2.new(0.5, 0)
                        imageLabel3.BackgroundTransparency = 1
                        local v31 = tbl8[v30]
                        local image = v31 or "rbxassetid://0"
                        imageLabel3.Image = image
                        imageLabel3.ScaleType = Enum.ScaleType.Fit
                        imageLabel3.Parent = textButton
                        local textLabel = Instance.new("TextLabel")
                        textLabel.Size = UDim2.new(1, 0, 0, 12)
                        textLabel.Position = UDim2.new(0, 0, 1, -12)
                        textLabel.BackgroundTransparency = 1
                        textLabel.Text = v30
                        textLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
                        textLabel.Font = Enum.Font.GothamBold
                        textLabel.TextSize = 10
                        textLabel.ZIndex = textButton.ZIndex + 4
                        textLabel.Parent = textButton
                        local textLabel2 = Instance.new("TextLabel")
                        textLabel2.Size = UDim2.new(0, 15, 0, 15)
                        textLabel2.Position = UDim2.new(1, -2, 0, 2)
                        textLabel2.AnchorPoint = Vector2.new(1, 0)
                        textLabel2.BackgroundTransparency = 1
                        textLabel2.Text = tostring(i)
                        textLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
                        textLabel2.Font = Enum.Font.GothamBold
                        textLabel2.TextSize = 10
                        textLabel2.TextStrokeTransparency = 0
                        textLabel2.ZIndex = textButton.ZIndex + 5
                        textLabel2.Parent = textButton

                        textButton.MouseEnter:Connect(function()
                            game:GetService("TweenService"):Create(textButton, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(50, 50, 58)}):Play()
                        end)

                        textButton.MouseLeave:Connect(function()
                            game:GetService("TweenService"):Create(textButton, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(37, 37, 44)}):Play()
                        end)

                        textButton.MouseButton1Click:Connect(function()
                            if screenGui2.Enabled then
                                fn25(v30)
                            end
                        end)
                    end

                    local textButton = Instance.new("TextButton")
                    textButton.Size = UDim2.new(0, 60, 0, 60)
                    textButton.BackgroundColor3 = Color3.fromRGB(37, 37, 44)
                    textButton.BorderSizePixel = 0
                    textButton.Text = ""
                    textButton.AutoButtonColor = false
                    textButton.Parent = scrollingFrame
                    local imageLabel = Instance.new("ImageLabel")
                    imageLabel.Size = UDim2.new(1, 0, 1, 0)
                    imageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
                    imageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
                    imageLabel.BackgroundTransparency = 1
                    imageLabel.Image = "rbxassetid://8012052454"
                    imageLabel.Parent = textButton
                    local imageLabel2 = Instance.new("ImageLabel")
                    imageLabel2.Size = UDim2.new(1, 0, 1, 0)
                    imageLabel2.Position = UDim2.new(0.5, 0, 0.5, 0)
                    imageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
                    imageLabel2.BackgroundTransparency = 1
                    imageLabel2.Image = "rbxassetid://13662414759"
                    imageLabel2.Parent = textButton
                    local imageLabel3 = Instance.new("ImageLabel")
                    imageLabel3.Size = UDim2.new(1, 0, 1, -12)
                    imageLabel3.Position = UDim2.new(0.5, 0, 0, 0)
                    imageLabel3.AnchorPoint = Vector2.new(0.5, 0)
                    imageLabel3.BackgroundTransparency = 1
                    imageLabel3.Image = "rbxassetid://110441838520158"
                    imageLabel3.ScaleType = Enum.ScaleType.Fit
                    imageLabel3.Parent = textButton
                    local textLabel = Instance.new("TextLabel")
                    textLabel.Size = UDim2.new(1, 0, 0, 12)
                    textLabel.Position = UDim2.new(0, 0, 1, -12)
                    textLabel.BackgroundTransparency = 1
                    textLabel.Text = "Deactivated"
                    textLabel.TextColor3 = Color3.fromRGB(255, 120, 120)
                    textLabel.Font = Enum.Font.GothamBold
                    textLabel.TextSize = 10
                    textLabel.ZIndex = textButton.ZIndex + 4
                    textLabel.Parent = textButton
                    local textLabel2 = Instance.new("TextLabel")
                    textLabel2.Size = UDim2.new(0, 15, 0, 15)
                    textLabel2.Position = UDim2.new(1, -2, 0, 2)
                    textLabel2.AnchorPoint = Vector2.new(1, 0)
                    textLabel2.BackgroundTransparency = 1
                    textLabel2.Text = "7"
                    textLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
                    textLabel2.Font = Enum.Font.GothamBold
                    textLabel2.TextSize = 10
                    textLabel2.TextStrokeTransparency = 0
                    textLabel2.ZIndex = textButton.ZIndex + 5
                    textLabel2.Parent = textButton

                    textButton.MouseEnter:Connect(function()
                        game:GetService("TweenService"):Create(textButton, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(50, 50, 58)}):Play()
                    end)

                    textButton.MouseLeave:Connect(function()
                        game:GetService("TweenService"):Create(textButton, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(37, 37, 44)}):Play()
                    end)

                    textButton.MouseButton1Click:Connect(function()
                        if screenGui2.Enabled then
                            fn25(nil)
                        end
                    end)

                    frame2.Parent = screenGui2
                    local textButton2 = Instance.new("TextButton")
                    textButton2.Size = UDim2.new(0, 20, 0, 60)
                    local udim23 = flag34 and UDim2.new(0, -7, 0, 0) or UDim2.new(1, 6, 0.5, 0)
                    textButton2.Position = udim23
                    local vector22 = flag34 and Vector2.new(1, 0) or Vector2.new(0, 0.5)
                    textButton2.AnchorPoint = vector22
                    textButton2.BackgroundColor3 = Color3.fromRGB(37, 37, 44)
                    textButton2.BorderSizePixel = 0
                    textButton2.Text = ""
                    textButton2.AutoButtonColor = false
                    textButton2.Parent = frame2
                    local imageLabel4 = Instance.new("ImageLabel")
                    imageLabel4.Size = UDim2.new(1, 0, 1, 0)
                    imageLabel4.Position = UDim2.new(0.5, 0, 0.5, 0)
                    imageLabel4.AnchorPoint = Vector2.new(0.5, 0.5)
                    imageLabel4.BackgroundTransparency = 1
                    imageLabel4.Image = "rbxassetid://8012052454"
                    imageLabel4.Parent = textButton2
                    local imageLabel5 = Instance.new("ImageLabel")
                    imageLabel5.Size = UDim2.new(1, 0, 1, 0)
                    imageLabel5.Position = UDim2.new(0.5, 0, 0.5, 0)
                    imageLabel5.AnchorPoint = Vector2.new(0.5, 0.5)
                    imageLabel5.BackgroundTransparency = 1
                    imageLabel5.Image = "rbxassetid://13662414759"
                    imageLabel5.Parent = textButton2
                    local imageLabel6 = Instance.new("ImageLabel")
                    imageLabel6.Size = UDim2.new(0.8, 0, 0.8, 0)
                    imageLabel6.Position = UDim2.new(0.5, 0, 0.5, 0)
                    imageLabel6.AnchorPoint = Vector2.new(0.5, 0.5)
                    imageLabel6.BackgroundTransparency = 1
                    imageLabel6.Image = "rbxassetid://137411877612961"
                    imageLabel6.ScaleType = Enum.ScaleType.Fit
                    local rotation = flag34 and 180 or 0
                    imageLabel6.Rotation = rotation
                    imageLabel6.Parent = textButton2
                    local flag36 = true

                    local function fn26()
                        local flag37

                        if flag36 then
                            flag37 = false
                        else
                            flag37 = true
                        end

                        flag36 = flag37
                        local TweenService = game:GetService("TweenService")
                        local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

                        if flag36 then
                            local rotation2 = flag34 and 180 or 0
                            imageLabel6.Rotation = rotation2
                            local udim24 = flag34 and UDim2.new(0.985, 0, 0.5, 0) or UDim2.new(0.015, 0, 0.5, 0)
                            TweenService:Create(frame2, tweenInfo, {Position = udim24}):Play()
                        else
                            local rotation2 = flag34 and 0 or 180
                            imageLabel6.Rotation = rotation2
                            local offset = frame2.Size.X.Offset
                            local udim24 = flag34 and UDim2.new(1, offset + 7, 0.5, 0) or UDim2.new(0, -(offset + 6), 0.5, 0)
                            TweenService:Create(frame2, tweenInfo, {Position = udim24}):Play()
                        end
                    end

                    textButton2.MouseButton1Click:Connect(fn26)
                    local tbl9 = {}
                    tbl9[Enum.KeyCode.One] = "Alex"
                    tbl9[Enum.KeyCode.Two] = "Brandon"
                    tbl9[Enum.KeyCode.Three] = "Cobra"
                    tbl9[Enum.KeyCode.Four] = "Rabbit"
                    tbl9[Enum.KeyCode.Five] = "Richter"
                    tbl9[Enum.KeyCode.Six] = "Tony"

                    local connection14 = game:GetService("UserInputService").InputBegan:Connect(function(input, gameProcessed)
                        if gameProcessed then
                            return
                        end

                        if input.KeyCode == rightControl then
                            fn26()
                            return
                        end

                        if screenGui2.Enabled then
                            local remotes = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")

                            if remotes and remotes:FindFirstChild("Killers") and remotes.Killers:FindFirstChild("Masked") then
                                if tbl9[input.KeyCode] then
                                    fn25(tbl9[input.KeyCode])
                                elseif input.KeyCode == Enum.KeyCode.Seven then
                                    fn25(nil)
                                end
                            end
                        end
                    end)

                    screenGui2.Destroying:Connect(function()
                        if connection14 then
                            connection14:Disconnect()
                        end
                    end)

                    screenGui2.Parent = game:GetService("CoreGui")
                    v29 = screenGui2

                    task.spawn(function()
                        while v29 == screenGui2 and screenGui2.Parent do
                            local flag37 = false
                            local selectedKiller = localPlayer:FindFirstChild("SelectedKiller")

                            if selectedKiller and selectedKiller:IsA("StringValue") then
                                flag37 = selectedKiller.Value == "Masked"
                            elseif localPlayer:GetAttribute("SelectedKiller") == "Masked" then
                                flag37 = true
                            end

                            local team = localPlayer.Team
                            local enabled = team and localPlayer.Team.Name == "Killer" and flag37
                            screenGui2.Enabled = enabled
                            task.wait(0.5)
                        end
                    end)
                end
            elseif v29 then
                v29:Destroy()
                v29 = nil
            end
        end,
    })

    pcall(function()
        v28:AddInput({
            Title = "Toggle Hotkey",
            Default = "RightControl",
            Callback = function(arg)
                for k, v30 in pairs(Enum.KeyCode:GetEnumItems()) do
                    if string.lower(v30.Name) == string.lower(arg) then
                        rightControl = v30
                        fn("Hotkey Set", "Toggle Mask GUI set to " .. v30.Name)
                        return
                    end
                end

                fn("Error", "Invalid KeyCode name!")
            end,
        })
    end)

    local flag34 = false

    v22:AddSection("Trigger Auto Parry"):AddToggle({
        Title = "Trigger Auto Parry (Fake Hit)",
        Default = false,
        Callback = function(arg)
            flag34 = arg

            if arg then
                task.spawn(function()
                    local tbl8 = {"rbxassetid://110355011987939"}
                    local v30 = nil
                    local tbl9 = {}

                    while flag34 do
                        local character = game.Players.LocalPlayer.Character

                        if character and not character:GetAttribute("IsStunned") and not character:GetAttribute("Immobile") then
                            local humanoid = character:FindFirstChildOfClass("Humanoid")
                            local animator = humanoid and humanoid:FindFirstChildOfClass("Animator")

                            if animator then
                                if v30 ~= animator then
                                    v30 = animator
                                    tbl9 = {}

                                    for i, v31 in ipairs(tbl8) do
                                        pcall(function()
                                            local animation = Instance.new("Animation")
                                            animation.AnimationId = v31
                                            local v32 = animator:LoadAnimation(animation)
                                            v32.Priority = Enum.AnimationPriority.Core
                                            table.insert(tbl9, v32)
                                        end)
                                    end
                                end

                                for i, v31 in ipairs(tbl9) do
                                    pcall(function()
                                        v31:Play(0, 0.001, 1)

                                        task.delay(0.2, function()
                                            if v31 and v31.IsPlaying then
                                                v31:Stop()
                                            end
                                        end)
                                    end)
                                end
                            end
                        end

                        task.wait(0.3)
                    end
                end)
            end
        end,
    })

    local v30 = v22:AddSection("Fake Perks & Attributes")
    local flag35 = false
    local flag36 = false
    local flag37 = false
    local flag38 = false

    v30:AddToggle({
        Title = "Fake Containment (Instant Vault)",
        Default = false,
        Callback = function(arg)
            flag35 = arg
        end,
    })

    v30:AddToggle({
        Title = "Fake Murderous Acrobatics",
        Default = false,
        Callback = function(arg)
            flag36 = arg
        end,
    })

    v30:AddToggle({
        Title = "Instant Break (Pallet & Gen)",
        Default = false,
        Callback = function(arg)
            flag37 = arg
        end,
    })

    v30:AddToggle({
        Title = "Super Speed (Walk Faster)",
        Default = false,
        Callback = function(arg)
            flag38 = arg
        end,
    })

    task.spawn(function()
        while task.wait(0.5) do
            local localPlayer2 = game.Players.LocalPlayer
            local team = localPlayer2.Team
            local flag39 = team and localPlayer2.Team.Name == "Killer"
            local character = localPlayer2.Character

            if character then
                if flag39 and flag35 then
                    character:SetAttribute("swift", 2)
                elseif flag39 and flag36 then
                    character:SetAttribute("swift", 1.3)
                elseif character:GetAttribute("swift") == 2 or character:GetAttribute("swift") == 1.3 then
                    character:SetAttribute("swift", 1)
                end

                if flag39 and flag37 then
                    character:SetAttribute("breakspeed", 2)
                elseif character:GetAttribute("breakspeed") == 2 then
                    character:SetAttribute("breakspeed", 1)
                end

                if flag39 and flag38 then
                    character:SetAttribute("speedboost", 1.5)
                elseif flag39 and flag36 then
                    character:SetAttribute("speedboost", 1.05)
                elseif character:GetAttribute("speedboost") == 1.5 or character:GetAttribute("speedboost") == 1.05 then
                    character:SetAttribute("speedboost", 1)
                end
            end
        end
    end)

    task.wait()
    local v31 = v:AddTab({Name = "Auto Farm [BETA]", Icon = "scroll"})
    local flag39 = false
    local tbl8 = {}
    local thread8 = nil

    v31:AddSection("Anti AFK"):AddToggle({
        Title = "Stay Active (Anti AFK)",
        Default = true,
        Callback = function(arg)
            if arg then
                if flag39 then
                    return
                end
                flag39 = true

                if getconnections and type(getconnections) == "function" then
                    pcall(function()
                        for i, v32 in ipairs(getconnections(localPlayer.Idled)) do
                            if v32 then
                                if v32.Disable then
                                    pcall(v32.Disable, v32)
                                end

                                if v32.DisableConnection then
                                    pcall(v32.DisableConnection, v32)
                                end

                                table.insert(tbl8, v32)
                            end
                        end
                    end)
                end

                if #tbl8 == 0 then
                    local VirtualUser = game:GetService("VirtualUser")

                    thread8 = task.spawn(function()
                        while flag39 do
                            task.wait(math.random() * 50 + 40)
                            if not flag39 then
                                break
                            end

                            pcall(function()
                                VirtualUser:CaptureController()
                                VirtualUser:ClickButton2(Vector2.new(), workspace.CurrentCamera.CFrame)
                            end)
                        end
                    end)
                end
            else
                if not flag39 then
                    return
                end
                flag39 = false

                if thread8 then
                    pcall(task.cancel, thread8)
                    thread8 = nil
                end

                pcall(function()
                    for i, v32 in ipairs(tbl8) do
                        if v32 then
                            if v32.Enable then
                                pcall(v32.Enable, v32)
                            end

                            if v32.EnableConnection then
                                pcall(v32.EnableConnection, v32)
                            end
                        end
                    end

                    tbl8 = {}
                end)
            end
        end,
    })

    local flag40 = false
    local thread9 = nil

    v31:AddSection("Auto Farm", false, false):AddToggle({
        Title = "Enable Auto Farm",
        Default = false,
        Callback = function(arg)
            flag40 = arg

            if thread9 then
                pcall(task.cancel, thread9)
                thread9 = nil
            end

            if not arg then
                return
            end

            thread9 = task.spawn(function()
                local TeleportService = game:GetService("TeleportService")
                local HttpService_ = game:GetService("HttpService")
                local CollectionService = game:GetService("CollectionService")
                local flag41 = false

                local function fn25()
                    if flag41 then
                        return
                    end
                    flag41 = true
                    fn("AutoFarm", "Finding new server...")

                    task.spawn(function()
                        task.wait(15)

                        if flag41 then
                            fn("AutoFarm", "Slow server search. Rejoining...")

                            pcall(function()
                                game:GetService("TeleportService"):Teleport(game.PlaceId, localPlayer)
                            end)
                        end
                    end)

                    task.spawn(function()
                        local placeId = game.PlaceId
                        local jobId = game.JobId
                        local id = nil
                        local nextPageCursor = nil
                        local v32 = queue_on_teleport
                        local queueOnTeleport = v32

                        if not v32 then
                            local v33 = syn
                            queueOnTeleport = v33 and syn.queue_on_teleport
                        end

                        if not queueOnTeleport then
                            local v33 = fluxus
                            queueOnTeleport = v33 and fluxus.queue_on_teleport
                        end

                        if type(queueOnTeleport) == "function" then
                            pcall(function()
                                queueOnTeleport("loadstring(game:HttpGet(\"https://raw.githubusercontent.com/habibrodriguez7-art/IronBrew2/refs/heads/main/standalone.lua\"))()")
                            end)
                        end

                        local ok, result, v33, ok2, result2

                        repeat
                            ok, result = pcall(function()
                                local format = string.format
                                local v34 = nextPageCursor
                                local str8 = v34 and "&cursor=" .. nextPageCursor or ""
                                local v35 = format("https://games.roproxy.com/v1/games/%d/servers/Public?sortOrder=Desc&limit=100%s", placeId, str8)
                                return HttpService_:JSONDecode(game:HttpGet(v35))
                            end)

                            v33 = result

                            if not ok or type(result) ~= "table" or not result.data then
                                ok2, result2 = pcall(function()
                                    local format = string.format
                                    local v34 = nextPageCursor
                                    local str8 = v34 and "&cursor=" .. nextPageCursor or ""
                                    local v35 = format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Desc&limit=100%s", placeId, str8)
                                    return HttpService_:JSONDecode(game:HttpGet(v35))
                                end)

                                v33 = result2
                                if not ok2 or type(result2) ~= "table" or not result2.data then
                                    break
                                end
                            end

                            for i, v34 in ipairs(v33.data) do
                                if v34.id ~= jobId and v34.playing > 0 and v34.playing < v34.maxPlayers - 1 then
                                    id = v34.id
                                    break
                                end
                            end

                            nextPageCursor = v33.nextPageCursor
                        until id or not nextPageCursor

                        pcall(function()
                            if id then
                                TeleportService:TeleportToPlaceInstance(placeId, id, localPlayer)
                            else
                                TeleportService:Teleport(placeId, localPlayer)
                            end
                        end)

                        task.wait(10)
                        flag41 = false
                    end)
                end

                local fn26 = nil

                local tbl9 = {
                    timeState = "",
                    timeLeft = 0,
                    statusText = "",
                    lobbyJoinTick = tick(),
                    roundStartTick = nil,
                    startAttempted = false,
                    seenIntermission = false,
                }

                local thread10 = nil
                local remotes = game:GetService("ReplicatedStorage"):WaitForChild("Remotes", 5)

                if remotes then
                    local timeUpdateEvent = remotes:WaitForChild("TimeUpdateEvent", 5)

                    if timeUpdateEvent then
                        timeUpdateEvent.OnClientEvent:Connect(function(timeState, timeLeft)
                            tbl9.timeState = timeState
                            tbl9.timeLeft = timeLeft

                            if flag40 then
                                fn26()
                            end
                        end)
                    end

                    local statusUpdateEvent = remotes:WaitForChild("StatusUpdateEvent", 5)

                    if statusUpdateEvent then
                        statusUpdateEvent.OnClientEvent:Connect(function(statusText, arg2, arg3)
                            tbl9.statusText = statusText

                            if flag40 then
                                fn26()
                            end
                        end)
                    end
                end

                fn26 = function()
                    if not flag40 then
                        return
                    end
                    local team = localPlayer.Team
                    local name = team and localPlayer.Team.Name or ""

                    if name ~= "Killer" and name ~= "Murderer" then
                        if name == "Survivors" then
                            tbl9.lobbyJoinTick = tick()
                            tbl9.roundStartTick = nil

                            if not thread10 or coroutine.status(thread10) == "dead" then
                                thread10 = task.spawn(function()
                                    task.wait(5)
                                    local n8 = 0

                                    while flag40 and localPlayer.Team and localPlayer.Team.Name == "Survivors" do
                                        local character = localPlayer.Character
                                        local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
                                        local map = workspace:FindFirstChild("Map")

                                        if humanoidRootPart and map then
                                            local flag42 = false

                                            for i, descendant in ipairs(map:GetDescendants()) do
                                                local v32 = string.lower(descendant.Name)

                                                if descendant:IsA("BasePart") and (string.find(v32, "fininshline") or string.find(v32, "finishline") or v32 == "finish line" or v32 == "escape" or v32 == "exittrigger" or v32 == "escapetrigger") then
                                                    pcall(function()
                                                        humanoidRootPart.CFrame = descendant.CFrame * CFrame.new(0, math.random(-10, 10) / 10, 0)
                                                        task.wait(0.2)

                                                        if firetouchinterest then
                                                            firetouchinterest(humanoidRootPart, descendant, 0)
                                                            task.wait(0.1)
                                                            firetouchinterest(humanoidRootPart, descendant, 1)
                                                        end
                                                    end)

                                                    flag42 = true
                                                    task.wait(0.5)
                                                end
                                            end

                                            if flag42 then
                                                task.wait(1.5)
                                                local n9 = n8 + 2
                                                n8 = n9

                                                if n9 > 30 then
                                                    fn("AutoFarm", "Stuck while attempting to escape, finding new server...")
                                                    fn25()
                                                    break
                                                end
                                            end
                                        end

                                        task.wait(0.5)
                                    end

                                    thread10 = nil
                                end)
                            end
                        elseif name == "Spectator" or name == "Menu" or name == "Lobby" or name == "" or CollectionService:HasTag(localPlayer, "Ready") then
                            local lower = string.lower
                            local timeState = tbl9.timeState
                            local str8 = timeState or ""
                            local v32 = lower(str8)
                            local lower2 = string.lower
                            local statusText = tbl9.statusText
                            local str9 = statusText or ""
                            local v33 = lower2(str9)
                            local num = tonumber(tbl9.timeLeft)
                            local n8 = num or 0

                            if not string.find(v32, "intermission") and not string.find(v32, "starting") and not string.find(v32, "voting") and not string.find(v33, "intermission") and not string.find(v33, "starting") then
                                if not string.find(v32, "round") and not string.find(v32, "ingame") and not string.find(v32, "match") then
                                    if string.find(v33, "waiting") and string.find(v33, "players") then
                                        tbl9.roundStartTick = nil

                                        if not tbl9.startAttempted then
                                            tbl9.startAttempted = true

                                            pcall(function()
                                                local remotes2 = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")

                                                if remotes2 then
                                                    local mechanics = remotes2:FindFirstChild("Mechanics")
                                                    local mechanics2 = mechanics

                                                    if not mechanics then
                                                        local parent = remotes2.Parent
                                                        mechanics2 = parent and remotes2.Parent:FindFirstChild("Mechanics")
                                                    end

                                                    if mechanics2 and mechanics2:FindFirstChild("Chat") and mechanics2.Chat:FindFirstChild("PanelAction") then
                                                        mechanics2.Chat.PanelAction:InvokeServer("startgame")
                                                    end
                                                end
                                            end)

                                            task.wait(3)
                                        end

                                        if string.lower(tbl9.statusText) == v33 then
                                            fn25()
                                        end
                                    else
                                        tbl9.roundStartTick = nil
                                        local map = workspace:FindFirstChild("Map")
                                        local flag42 = map and #map:GetChildren() > 0

                                        if tick() - tbl9.lobbyJoinTick > 3 then
                                            if flag42 then
                                                fn25()
                                            elseif tick() - tbl9.lobbyJoinTick > 25 then
                                                fn25()
                                            end
                                        end
                                    end
                                else
                                    if not tbl9.roundStartTick then
                                        tbl9.roundStartTick = tick()
                                    end

                                    if tbl9.seenIntermission then
                                        if tick() - tbl9.roundStartTick > 15 then
                                            fn25()
                                        end
                                    elseif tick() - tbl9.roundStartTick > 3 then
                                        fn25()
                                    end
                                end
                            else
                                tbl9.roundStartTick = nil
                                tbl9.seenIntermission = true

                                if n8 > 60 then
                                    fn25()
                                else
                                    tbl9.lobbyJoinTick = tick()
                                end
                            end
                        end
                    else
                        fn("AutoFarm", "Selected as Killer, finding new server...")
                        fn25()
                    end
                end

                localPlayer:GetPropertyChangedSignal("Team"):Connect(fn26)
                localPlayer.CharacterAdded:Connect(fn26)

                CollectionService:GetInstanceAddedSignal("Ready"):Connect(function(arg2)
                    if arg2 == localPlayer then
                        fn26()
                    end
                end)

                fn26()

                while flag40 do
                    task.wait(5)
                    fn26()
                end
            end)
        end,
    })

    local tbl9 = {
        WebhookUrl = "",
        LastWebhookTime = 0,
        WebhookEnabled = false,
    }

    if isfile and readfile and isfile("LynxFarmConfig.json") then
        local ok, result = pcall(function()
            return HttpService:JSONDecode(readfile("LynxFarmConfig.json"))
        end)

        if ok and type(result) == "table" then
            local webhookUrl = result.WebhookUrl
            local webhookUrl2 = webhookUrl or ""
            tbl9.WebhookUrl = webhookUrl2
            local num = tonumber(result.LastWebhookTime)
            local lastWebhookTime = num or 0
            tbl9.LastWebhookTime = lastWebhookTime

            if type(result.WebhookEnabled) == "boolean" then
                tbl9.WebhookEnabled = result.WebhookEnabled
            end
        end
    end

    local function fn25()
        if writefile then
            pcall(function()
                writefile("LynxFarmConfig.json", HttpService:JSONEncode(tbl9))
            end)
        end
    end

    local function fn26(arg)
        if not arg and not tbl9.WebhookEnabled then
            return false, "Webhook disabled"
        end

        if tbl9.WebhookUrl == "" then
            return false, "No URL"
        end
        local v32 = syn
        local request_ = v32 and syn.request

        if not request_ then
            local v33 = http
            request_ = v33 and http.request
        end

        if not request_ then
            request_ = http_request
        end

        if not request_ then
            local v33 = fluxus
            request_ = v33 and fluxus.request
        end

        if not request_ then
            request_ = request
        end

        if not request_ then
            return false, "Executor does not support requests"
        end
        local attribute = localPlayer:GetAttribute("Level")
        local value = attribute

        if not attribute then
            local leaderstats = localPlayer:FindFirstChild("leaderstats")
            value = leaderstats and localPlayer.leaderstats:FindFirstChild("Level") and localPlayer.leaderstats.Level.Value
        end

        if not value then
            value = 0
        end

        local attribute2 = localPlayer:GetAttribute("Screws")
        local value2 = attribute2

        if not attribute2 then
            local leaderstats = localPlayer:FindFirstChild("leaderstats")
            value2 = leaderstats and localPlayer.leaderstats:FindFirstChild("Screws") and localPlayer.leaderstats.Screws.Value
        end

        if not value2 then
            value2 = 0
        end

        local attribute3 = localPlayer:GetAttribute("Gears")
        local value3 = attribute3

        if not attribute3 then
            local leaderstats = localPlayer:FindFirstChild("leaderstats")
            value3 = leaderstats and localPlayer.leaderstats:FindFirstChild("Gears") and localPlayer.leaderstats.Gears.Value
        end

        if not value3 then
            value3 = 0
        end

        local displayName = localPlayer.DisplayName
        local name = displayName or localPlayer.Name
        local imageUrl = nil

        pcall(function()
            local v33 = request_({
                Url = string.format("https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds=%d&size=420x420&format=Png&isCircular=false", localPlayer.UserId),
                Method = "GET",
            })

            if v33 and v33.Body then
                local data = HttpService:JSONDecode(v33.Body)

                if data and data.data and data.data[1] then
                    imageUrl = data.data[1].imageUrl
                end
            end
        end)

        local str8 = arg and "Lynx Auto Farm - Webhook Test" or "Lynx Auto Farm - Status Update"

        local tbl10 = {
            username = "Lynx | Auto Farm",
            avatar_url = "https://raw.githubusercontent.com/habibrodriguez7-art/kontol/refs/heads/main/majesticons--planet-ring-2.png",
            content = name .. " — Auto Farm Update",
        }

        local embeds = {}

        local tbl11 = {
            author = {
                name = "Lynx | Auto Farm",
                icon_url = "https://raw.githubusercontent.com/habibrodriguez7-art/kontol/refs/heads/main/majesticons--planet-ring-2.png",
            },
            title = str8,
            description = "Account status **||" .. name .. "||** — Auto Farm Progress",
            type = "rich",
            color = 16747520,
        }

        local v33 = imageUrl

        if v33 then
            local tbl12 = {}
            v33 = tbl12
            tbl12.url = imageUrl
        end

        if not v33 then
            v33 = nil
        end

        tbl11.thumbnail = v33

        tbl11.fields = {
            {
                name = "〢Level :",
                value = "`" .. tostring(value) .. "`",
                inline = true,
            },
            {
                name = "〢Screws :",
                value = "`" .. tostring(value2) .. "`",
                inline = true,
            },
            {
                name = "〢Gears :",
                value = "`" .. tostring(value3) .. "`",
                inline = true,
            },
        }

        tbl11.footer = {
            text = "Lynx | Auto Farm • " .. os.date("%m/%d/%Y %I:%M"),
        }

        tbl11.timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ")
        embeds[1] = tbl11
        tbl10.embeds = embeds

        local ok, result = pcall(function()
            request_({
                Url = tbl9.WebhookUrl,
                Method = "POST",
                Headers = {["Content-Type"] = "application/json"},
                Body = HttpService:JSONEncode(tbl10),
            })
        end)

        if ok and not arg then
            tbl9.LastWebhookTime = os.time()
            fn25()
        end

        return ok, result
    end

    local v32 = v31:AddSection("Discord Webhook")

    v32:AddToggle({
        Title = "Enable Discord Webhook",
        Default = tbl9.WebhookEnabled,
        Callback = function(webhookEnabled)
            tbl9.WebhookEnabled = webhookEnabled
            fn25()
        end,
    })

    v32:AddInput({
        Title = "Webhook URL (1 Hour/Log)",
        Default = tbl9.WebhookUrl,
        Callback = function(webhookUrl)
            tbl9.WebhookUrl = webhookUrl
            fn25()
        end,
    })

    v32:AddButton({
        Title = "Test Webhook",
        Callback = function()
            local v33, v34 = fn26(true)

            if v33 then
                fn("Webhook", "Test sent successfully!")
            else
                fn("Webhook", "Failed to send: " .. tostring(v34))
            end
        end,
    })

    task.spawn(function()
        task.wait(10)

        while task.wait(10) do
            if tbl9.WebhookUrl ~= "" and os.time() - tbl9.LastWebhookTime >= 3600 then
                fn26(false)
            end
        end
    end)

    task.wait()
end

do
    local v2 = v:AddTab({Name = "ESP", Icon = "eyes"})
    local flag = false
    local flag2 = true
    local flag3 = true
    local flag4 = true
    local flag5 = false
    local flag6 = false
    local flag7 = false
    local flag8 = true
    local flag9 = false
    local flag10 = false
    local flag11 = false
    local tbl = {}
    local tbl2 = {}
    local tbl3 = {}
    local tbl4 = {}
    local tbl5 = {}
    local tbl6 = {}
    local tbl7 = {}
    local flag12 = false
    local color = Color3.fromRGB(64, 224, 255)
    local color2 = Color3.fromRGB(255, 93, 108)
    local color3 = Color3.fromRGB(150, 0, 200)
    local color4 = Color3.fromRGB(255, 255, 255)
    local color5 = Color3.fromRGB(132, 255, 169)
    local color6 = Color3.fromRGB(74, 255, 181)
    local color7 = Color3.fromRGB(255, 200, 0)
    local tbl8 = {}
    local tbl9 = {}

    local function fn2(arg)
        local v3 = tbl[arg]

        if v3 then
            if v3.highlight then
                v3.highlight:Destroy()
            end

            if v3.bill then
                v3.bill:Destroy()
            end

            tbl[arg] = nil
            tbl3[arg] = nil
        end
    end

    local function fn3(arg)
        local v3 = tbl2[arg]

        if v3 then
            if v3.highlight then
                v3.highlight:Destroy()
            end

            if v3.bill then
                v3.bill:Destroy()
            end

            tbl2[arg] = nil
            tbl4[arg] = nil
        end
    end

    local function fn4(arg)
        local v3 = tbl8[arg]

        if v3 then
            if v3.highlight then
                v3.highlight:Destroy()
            end

            if v3.bill then
                v3.bill:Destroy()
            end

            tbl8[arg] = nil
        end
    end

    local function fn5(adornee, fillColor, arg)
        local highlight = Instance.new("Highlight")
        highlight.Adornee = adornee
        highlight.FillColor = fillColor
        highlight.FillTransparency = 0.8
        highlight.OutlineColor = fillColor
        highlight.OutlineTransparency = 0.1
        highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        highlight.Enabled = true
        highlight.Parent = adornee
        local billboardGui = Instance.new("BillboardGui")
        billboardGui.Size = UDim2.new(0, 400, 0, 30)
        billboardGui.Adornee = adornee
        billboardGui.AlwaysOnTop = true
        billboardGui.StudsOffsetWorldSpace = Vector3.new(0, 4, 0)
        billboardGui.Parent = adornee
        local textLabel = Instance.new("TextLabel", billboardGui)
        textLabel.Size = UDim2.new(1, 0, 1, 0)
        textLabel.BackgroundTransparency = 1
        textLabel.Font = Enum.Font.GothamBold
        textLabel.TextSize = 13
        textLabel.TextColor3 = fillColor
        textLabel.TextStrokeTransparency = 0
        textLabel.TextXAlignment = Enum.TextXAlignment.Center
        local name = arg or adornee.Name
        textLabel.Text = name
        textLabel.Visible = false
        local tbl10 = {highlight = highlight, bill = billboardGui, mainLbl = textLabel}
        local name2 = arg or adornee.Name
        tbl10.baseName = name2
        return tbl10
    end

    local function fn6(arg, arg2)
        if not arg then
            return nil
        end
        local attribute = arg:GetAttribute(arg2)
        if attribute ~= nil then
            return attribute
        end
        local v3 = arg:FindFirstChild(arg2)

        if v3 then
            local ok, result = pcall(function()
                return v3.Value
            end)

            if ok then
                return result
            end
        end

        return nil
    end

    local function fn7(arg)
        local humanoid = arg:FindFirstChildOfClass("Humanoid")
        if humanoid and humanoid.Health <= 0 then
            return true
        end

        if arg:FindFirstChild("Knocked") then
            return true
        end

        if arg:GetAttribute("Knocked") == true then
            return true
        end
        return false
    end

    local function fn8()
        for k, v3 in pairs(tbl9) do
            pcall(function()
                v3:Disconnect()
            end)
        end

        tbl9 = {}

        for k in pairs(tbl8) do
            fn4(k)
        end

        local function fn9(arg)
            if not flag8 then
                return
            end

            if not arg:IsA("Model") then
                return
            end

            if arg.Name:lower():sub(1, 3) == "scp" and not tbl8[arg] then
                tbl8[arg] = fn5(arg, color7, "Zombie Dummy")
            end
        end

        local fn10

        fn10 = function(arg, arg2)
            if arg2 > 4 then
                return
            end

            for k, child in pairs(arg:GetChildren()) do
                fn9(child)

                if child:IsA("Folder") or child:IsA("Model") then
                    fn10(child, arg2 + 1)
                end
            end
        end

        local map = workspace:FindFirstChild("Map")

        if map then
            fn10(map, 1)

            table.insert(tbl9, map.DescendantAdded:Connect(function(descendant)
                task.wait()
                fn9(descendant)
            end))

            table.insert(tbl9, map.DescendantRemoving:Connect(function(descendant)
                fn4(descendant)
            end))
        end

        for k, child in pairs(workspace:GetChildren()) do
            fn9(child)
        end

        table.insert(tbl9, workspace.ChildAdded:Connect(function(child)
            task.wait()
            fn9(child)
        end))

        table.insert(tbl9, workspace.ChildRemoved:Connect(function(child)
            fn4(child)
        end))
    end

    local function fn9(arg)
        local character = arg.Character
        if not character or character.Name == "Lobby" then
            return
        end
        local flag13 = false

        for i = 1, 10 do
            if arg.Team and arg.Team.Name ~= "Neutral" and arg.Team.Name ~= "" then
                flag13 = arg.Team.Name == "Killer"
                break
            end
            task.wait(0.5)
        end

        local v3 = tbl[character]
        local v4 = v3

        if v3 and v3.isMurder ~= flag13 then
            fn2(character)
            v4 = nil
        end

        if flag13 then
            if not flag3 then
                fn2(character)
                return
            end

            if not v4 then
                local selectedKiller = fn6(arg, "SelectedKiller")
                local name = selectedKiller and tostring(selectedKiller) ~= "" and tostring(selectedKiller) or arg.Name
                local v5 = fn5(character, color2, name)
                v5.isMurder = true
                v5.isKiller = true
                tbl[character] = v5
            end
        else
            if not flag2 then
                fn2(character)
                return
            end

            if not v4 then
                local v5 = fn5(character, color, arg.Name)
                v5.isMurder = false
                v5.isKiller = false
                v5.wasKnocked = false
                tbl[character] = v5
            end
        end
    end

    local function fn10()
        for k, v3 in pairs(tbl5) do
            pcall(function()
                v3:Disconnect()
            end)
        end

        tbl5 = {}
    end

    local function fn11()
        for k in pairs(tbl2) do
            fn3(k)
        end

        tbl4 = {}
    end

    local function fn12(arg)
        if not flag then
            return
        end

        if tbl4[arg] then
            return
        end

        if not arg:IsA("Model") then
            return
        end
        local name = arg.Name

        if name == "Generator" then
            if flag4 and not tbl2[arg] then
                tbl4[arg] = true
                tbl2[arg] = fn5(arg, color3, "Generator")
            end
        elseif name == "Gate" then
            if flag5 and not tbl2[arg] then
                tbl4[arg] = true
                tbl2[arg] = fn5(arg, color4, "Gate")
            end
        elseif name == "Hook" then
            if flag6 and not tbl2[arg] then
                tbl4[arg] = true
                tbl2[arg] = fn5(arg, color5, "Hook")
            end
        elseif (name == "Pallet" or name == "Palletwrong") and flag7 and not tbl2[arg] then
            tbl4[arg] = true
            tbl2[arg] = fn5(arg, color6, "Pallet")
        end
    end

    local function fn13()
        if not flag then
            return
        end

        if flag12 then
            return
        end
        flag12 = true
        fn10()
        fn11()
        local map = workspace:FindFirstChild("Map")

        if map then
            for k, v3 in pairs({"Generators", "Pallets", "Hooks", "Gate"}) do
                local v4 = map:FindFirstChild(v3)

                if v4 then
                    local fn14

                    fn14 = function(arg, arg2)
                        if arg2 > 3 then
                            return
                        end

                        for k2, child in pairs(arg:GetChildren()) do
                            fn12(child)

                            if child:IsA("Folder") or child:IsA("Model") then
                                fn14(child, arg2 + 1)
                            end
                        end
                    end

                    fn14(v4, 1)

                    table.insert(tbl5, v4.DescendantAdded:Connect(function(descendant)
                        task.wait()
                        fn12(descendant)
                    end))

                    table.insert(tbl5, v4.DescendantRemoving:Connect(function(descendant)
                        fn3(descendant)
                    end))
                end
            end

            local fn14

            fn14 = function(arg, arg2)
                if arg2 > 3 then
                    return
                end

                for k, child in pairs(arg:GetChildren()) do
                    fn12(child)

                    if child:IsA("Folder") or child:IsA("Model") then
                        fn14(child, arg2 + 1)
                    end
                end
            end

            fn14(map, 1)

            table.insert(tbl5, map.DescendantAdded:Connect(function(descendant)
                task.wait()
                fn12(descendant)
            end))

            table.insert(tbl5, map.DescendantRemoving:Connect(function(descendant)
                fn3(descendant)
            end))
        end

        fn8()
    end

    local function fn14(arg, arg2, arg3)
        local humanoidRootPart = arg:FindFirstChild("HumanoidRootPart")
        if not humanoidRootPart then
            return nil
        end
        local tbl10 = {}

        if flag9 then
            tbl10[#tbl10 + 1] = arg2.baseName
        end

        if flag11 then
            local humanoid = arg:FindFirstChildOfClass("Humanoid")

            if humanoid then
                tbl10[#tbl10 + 1] = "[ " .. math.floor(humanoid.Health) .. " HP ]"
            end
        end

        if flag10 and arg3 then
            tbl10[#tbl10 + 1] = "[ " .. math.floor((arg3.Position - humanoidRootPart.Position).Magnitude / 2) * 2 .. " M ]"
        end

        local str = #tbl10 > 0 and table.concat(tbl10, " ") or nil
        return str
    end

    local function fn15()
        if _G.LynxEspThread then
            pcall(task.cancel, _G.LynxEspThread)
            _G.LynxEspThread = nil
        end

        local v3 = flag9
        local v4 = v3 or flag10 or flag11

        if not v4 then
            for k, v5 in pairs(tbl) do
                if v5.highlight then
                    v5.highlight.Enabled = true
                end

                if v5.mainLbl then
                    v5.mainLbl.Visible = false
                end
            end

            for k, v5 in pairs(tbl8) do
                if v5.highlight then
                    v5.highlight.Enabled = true
                end
            end

            return
        end

        _G.LynxEspThread = task.spawn(function()
            while flag do
                local character = localPlayer.Character
                local humanoidRootPart = character and localPlayer.Character:FindFirstChild("HumanoidRootPart")

                for k, v5 in pairs(tbl) do
                    if k and k.Parent then
                        if v5.highlight then
                            v5.highlight.Enabled = true
                        end

                        if v5.isKiller then
                            local v6 = fn14(k, v5, humanoidRootPart)

                            if v6 then
                                if tbl3[k] ~= v6 then
                                    tbl3[k] = v6
                                    v5.mainLbl.Text = v6
                                    v5.mainLbl.Visible = true
                                end
                            else
                                tbl3[k] = nil
                                fn2(k)
                            end
                        else
                            local v6 = fn7(k)

                            if v5.wasKnocked ~= v6 then
                                v5.wasKnocked = v6
                                local color8 = v6 and Color3.fromRGB(255, 165, 0) or color

                                if v5.highlight then
                                    v5.highlight.FillColor = color8
                                    v5.highlight.OutlineColor = color8
                                end

                                if v5.mainLbl then
                                    v5.mainLbl.TextColor3 = color8
                                end
                            end

                            local v7 = fn14(k, v5, humanoidRootPart)

                            if v7 then
                                if tbl3[k] ~= v7 then
                                    tbl3[k] = v7
                                    v5.mainLbl.Text = v7
                                    v5.mainLbl.Visible = true
                                end
                            else
                                tbl3[k] = nil
                                fn2(k)
                            end
                        end
                    else
                        tbl3[k] = nil
                        fn2(k)
                    end
                end

                for k, v5 in pairs(tbl8) do
                    if k and k.Parent then
                        if v5.highlight then
                            v5.highlight.Enabled = true
                        end
                    else
                        fn4(k)
                    end
                end

                task.wait(1.5)
            end
        end)
    end

    local function fn16(arg)
        if tbl6[arg] then
            for k, v3 in pairs(tbl6[arg]) do
                pcall(function()
                    v3:Disconnect()
                end)
            end

            tbl6[arg] = nil
        end

        if arg.Character then
            fn2(arg.Character)
        end
    end

    local function fn17(arg)
        if arg == localPlayer then
            return
        end

        if tbl6[arg] then
            for k, v3 in pairs(tbl6[arg]) do
                pcall(function()
                    v3:Disconnect()
                end)
            end
        end

        local tbl10 = {
            arg.CharacterAdded:Connect(function()
                task.wait(2)

                if flag then
                    fn9(arg)
                end
            end),
            arg.CharacterRemoving:Connect(function(character)
                fn2(character)
            end),
            arg:GetPropertyChangedSignal("Team"):Connect(function()
                task.wait(0.5)
                if not flag then
                    return
                end

                if not arg.Character or arg.Character.Name == "Lobby" then
                    return
                end

                if tbl[arg.Character] then
                    fn2(arg.Character)
                end

                fn9(arg)
            end),
        }

        tbl6[arg] = tbl10

        if arg.Character and flag then
            fn9(arg)
        end
    end

    local function fn18()
        for k in pairs(tbl6) do
            fn16(k)
        end

        tbl6 = {}

        for k, v3 in pairs(tbl7) do
            pcall(function()
                v3:Disconnect()
            end)
        end

        tbl7 = {}

        for k, player in pairs(Players:GetPlayers()) do
            fn17(player)
        end

        table.insert(tbl7, Players.PlayerAdded:Connect(function(player)
            fn17(player)
        end))

        table.insert(tbl7, Players.PlayerRemoving:Connect(function(player)
            fn16(player)
        end))
    end

    localPlayer.CharacterAdded:Connect(function()
        flag12 = false
        tbl3 = {}
        fn11()
        fn10()

        for k in pairs(tbl8) do
            fn4(k)
        end

        for k, v3 in pairs(tbl9) do
            pcall(function()
                v3:Disconnect()
            end)
        end

        tbl9 = {}

        for k in pairs(tbl) do
            fn2(k)
        end

        task.wait(2)

        if flag then
            fn18()
            fn13()
            fn8()
            fn15()
        end
    end)

    v2:AddSection("Enable ESP"):AddToggle({
        Title = "Enable ESP",
        Default = false,
        Callback = function(arg)
            flag = arg

            if not arg then
                if _G.LynxEspThread then
                    pcall(task.cancel, _G.LynxEspThread)
                    _G.LynxEspThread = nil
                end

                for k in pairs(tbl) do
                    fn2(k)
                end

                fn11()
                fn10()

                for k in pairs(tbl8) do
                    fn4(k)
                end

                for k, v3 in pairs(tbl9) do
                    pcall(function()
                        v3:Disconnect()
                    end)
                end

                tbl9 = {}

                for k in pairs(tbl6) do
                    fn16(k)
                end

                for k, v3 in pairs(tbl7) do
                    pcall(function()
                        v3:Disconnect()
                    end)
                end

                tbl7 = {}
                tbl3 = {}
                flag12 = false
                return
            end

            fn18()
            fn13()
            fn8()
            fn15()
        end,
    })

    local v3 = v2:AddSection("ESP Role")

    v3:AddToggle({
        Title = "ESP Survivor",
        Default = true,
        Callback = function(arg)
            flag2 = arg
        end,
    })

    v3:AddToggle({
        Title = "ESP Killer",
        Default = true,
        Callback = function(arg)
            flag3 = arg
        end,
    })

    v3:AddToggle({
        Title = "ESP Zombie Dummy",
        Default = true,
        Callback = function(arg)
            flag8 = arg

            if arg then
                if flag then
                    fn8()
                end
            else
                for k in pairs(tbl8) do
                    fn4(k)
                end
            end
        end,
    })

    local v4 = v2:AddSection("ESP Object")

    v4:AddToggle({
        Title = "ESP Generator",
        Default = true,
        Callback = function(arg)
            flag4 = arg
        end,
    })

    v4:AddToggle({
        Title = "ESP Gate",
        Default = false,
        Callback = function(arg)
            flag5 = arg
        end,
    })

    v4:AddToggle({
        Title = "ESP Hook",
        Default = false,
        Callback = function(arg)
            flag6 = arg
        end,
    })

    v4:AddToggle({
        Title = "ESP Pallet",
        Default = false,
        Callback = function(arg)
            flag7 = arg
        end,
    })

    local function fn19()
        if flag then
            fn15()
        end
    end

    local v5 = v2:AddSection("ESP Settings")

    v5:AddToggle({
        Title = "Show Name",
        Default = false,
        Callback = function(arg)
            flag9 = arg
            fn19()
        end,
    })

    v5:AddToggle({
        Title = "Show Distance",
        Default = false,
        Callback = function(arg)
            flag10 = arg
            fn19()
        end,
    })

    v5:AddToggle({
        Title = "Show Health",
        Default = false,
        Callback = function(arg)
            flag11 = arg
            fn19()
        end,
    })

    local tbl10 = {
        ["Default Survivor"] = Color3.fromRGB(64, 224, 255),
        ["Default Killer"] = Color3.fromRGB(255, 93, 108),
        ["Default Generator"] = Color3.fromRGB(150, 0, 200),
        ["Default Gate"] = Color3.fromRGB(255, 255, 255),
        ["Default Hook"] = Color3.fromRGB(132, 255, 169),
        ["Default Pallet"] = Color3.fromRGB(74, 255, 181),
        ["Default Zombie Dummy"] = Color3.fromRGB(255, 200, 0),
        ["Merah (Red)"] = Color3.fromRGB(255, 0, 0),
        ["Hijau (Green)"] = Color3.fromRGB(0, 255, 0),
        ["Biru (Blue)"] = Color3.fromRGB(0, 0, 255),
        ["Kuning (Yellow)"] = Color3.fromRGB(255, 255, 0),
        ["Ungu (Purple)"] = Color3.fromRGB(128, 0, 128),
        Cyan = Color3.fromRGB(0, 255, 255),
        ["Putih (White)"] = Color3.fromRGB(255, 255, 255),
        ["Hitam (Black)"] = Color3.fromRGB(0, 0, 0),
        Pink = Color3.fromRGB(255, 192, 203),
        Orange = Color3.fromRGB(255, 165, 0),
    }

    local tbl11 = {}

    for k in pairs(tbl10) do
        table.insert(tbl11, k)
    end

    local v6 = v2:AddSection("Custom ESP Colors")

    pcall(function()
        v6:AddDropdown({
            Title = "Survivor Color",
            Options = tbl11,
            Default = "Default Survivor",
            Callback = function(arg)
                if tbl10[arg] then
                    color = tbl10[arg]
                end
            end,
        })

        v6:AddDropdown({
            Title = "Killer Color",
            Options = tbl11,
            Default = "Default Killer",
            Callback = function(arg)
                if tbl10[arg] then
                    color2 = tbl10[arg]
                end
            end,
        })

        v6:AddDropdown({
            Title = "Zombie Dummy Color",
            Options = tbl11,
            Default = "Default Zombie Dummy",
            Callback = function(arg)
                if tbl10[arg] then
                    color7 = tbl10[arg]
                end
            end,
        })

        v6:AddDropdown({
            Title = "Generator Color",
            Options = tbl11,
            Default = "Default Generator",
            Callback = function(arg)
                if tbl10[arg] then
                    color3 = tbl10[arg]
                end
            end,
        })

        v6:AddDropdown({
            Title = "Gate Color",
            Options = tbl11,
            Default = "Default Gate",
            Callback = function(arg)
                if tbl10[arg] then
                    color4 = tbl10[arg]
                end
            end,
        })

        v6:AddDropdown({
            Title = "Hook Color",
            Options = tbl11,
            Default = "Default Hook",
            Callback = function(arg)
                if tbl10[arg] then
                    color5 = tbl10[arg]
                end
            end,
        })

        v6:AddDropdown({
            Title = "Pallet Color",
            Options = tbl11,
            Default = "Default Pallet",
            Callback = function(arg)
                if tbl10[arg] then
                    color6 = tbl10[arg]
                end
            end,
        })
    end)

    task.wait()
    local v7 = v:AddTab({Name = "Aimbot", Icon = "crosshair"})
    local flag13 = false
    local flag14 = true
    local radius = 120
    local flag15 = false
    local flag16 = false
    local flag17 = false
    local tbl12 = {}
    local tbl13 = nil
    local circle = nil
    local v8 = nil
    local attachment = nil
    local attachment2 = nil
    local flag18 = false

    local function fn20()
        for i, v9 in ipairs(tbl12) do
            pcall(function()
                v9:Disconnect()
            end)
        end

        tbl12 = {}
    end

    local function fn21()
        pcall(function()
            if circle then
                circle:Remove()
            end
        end)

        circle = nil
    end

    local function fn22()
        pcall(function()
            if v8 then
                v8:Destroy()
            end
        end)

        pcall(function()
            if attachment then
                attachment:Destroy()
            end
        end)

        pcall(function()
            if attachment2 then
                attachment2:Destroy()
            end
        end)

        v8 = nil
        attachment = nil
        attachment2 = nil
    end

    local function fn23()
        fn20()
        fn21()
        fn22()
        flag18 = false
    end

    local function fn24(arg)
        local flag19 = arg and arg.Team and arg.Team.Name == "Killer"
        return flag19
    end

    local function fn25(arg)
        local humanoidRootPart = arg:FindFirstChild("HumanoidRootPart")
        if humanoidRootPart then
            return humanoidRootPart.Position
        end
        local torso = arg:FindFirstChild("Torso")
        local upperTorso = torso or arg:FindFirstChild("UpperTorso")
        if not upperTorso then
            return nil
        end
        return upperTorso.Position
    end

    local function fn26(arg, arg2)
        return arg2
    end

    local function fn27(arg, arg2)
        local v9 = nil
        local huge = math.huge

        for i, player in ipairs(Players:GetPlayers()) do
            if player ~= localPlayer and fn24(player) and player.Character then
                local humanoid = player.Character:FindFirstChildOfClass("Humanoid")

                if humanoid and humanoid.Health > 0 then
                    local v10 = fn25(player.Character)

                    if v10 then
                        local v11, v12 = arg:WorldToViewportPoint(v10)

                        if v12 and v11.Z > 0 then
                            local magnitude = (Vector2.new(v11.X, v11.Y) - arg2).Magnitude

                            if magnitude <= radius and magnitude < huge then
                                huge = magnitude
                                v9 = player
                            end
                        end
                    end
                end
            end
        end

        return v9
    end

    local function fn28()
        pcall(function()
            if circle then
                circle:Remove()
            end
        end)

        circle = nil
        if not flag15 then
            return
        end

        pcall(function()
            circle = Drawing.new("Circle")
            circle.Radius = radius
            local color8 = Color3.fromRGB(255, 255, 255)
            circle.Color = color8
            circle.Thickness = 2
            circle.Filled = false
            circle.NumSides = 64
            local viewportSize = workspace.CurrentCamera.ViewportSize
            local vector2 = Vector2.new(viewportSize.X / 2, viewportSize.Y / 2)
            circle.Position = vector2
            circle.Visible = true
        end)
    end

    local flag19 = false
    local str = "Cross"
    local screenGui = nil;

    (function()
        if tbl13 then
            return
        end
        local CoreGui = game:GetService("CoreGui")
        screenGui = Instance.new("ScreenGui")
        screenGui.Name = "LynxCrosshairGui"
        screenGui.ResetOnSpawn = false
        screenGui.IgnoreGuiInset = true
        screenGui.DisplayOrder = 99999

        if not pcall(function()
            screenGui.Parent = CoreGui
        end) then
            local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")

            if playerGui then
                screenGui.Parent = playerGui
            end
        end

        local color8 = Color3.fromRGB(255, 255, 255)

        tbl13 = {
            top = Instance.new("Frame"),
            bottom = Instance.new("Frame"),
            left = Instance.new("Frame"),
            right = Instance.new("Frame"),
            dot = Instance.new("Frame"),
        }

        for k, v9 in pairs(tbl13) do
            v9.BackgroundColor3 = color8
            v9.BorderSizePixel = 0
            v9.Visible = false
            v9.AnchorPoint = Vector2.new(0.5, 0.5)
            v9.Parent = screenGui
        end

        tbl13.top.Size = UDim2.new(0, 2, 0, 10)
        tbl13.bottom.Size = UDim2.new(0, 2, 0, 10)
        tbl13.left.Size = UDim2.new(0, 10, 0, 2)
        tbl13.right.Size = UDim2.new(0, 10, 0, 2)
        tbl13.dot.Size = UDim2.new(0, 6, 0, 6)
        local uiCorner = Instance.new("UICorner")
        uiCorner.CornerRadius = UDim.new(1, 0)
        uiCorner.Parent = tbl13.dot
    end)()

    local function fn29(arg, arg2)
        if not tbl13 then
            return
        end

        if str == "Dot" then
            tbl13.dot.Position = UDim2.new(0, arg, 0, arg2)
            tbl13.dot.Visible = true
            tbl13.top.Visible = false
            tbl13.bottom.Visible = false
            tbl13.left.Visible = false
            tbl13.right.Visible = false
        else
            tbl13.top.Position = UDim2.new(0, arg, 0, arg2 - 4 - 5)
            tbl13.bottom.Position = UDim2.new(0, arg, 0, arg2 + 4 + 5)
            tbl13.left.Position = UDim2.new(0, arg - 4 - 5, 0, arg2)
            tbl13.right.Position = UDim2.new(0, arg + 4 + 5, 0, arg2)
            tbl13.dot.Position = UDim2.new(0, arg, 0, arg2)
            tbl13.top.Visible = true
            tbl13.bottom.Visible = true
            tbl13.left.Visible = true
            tbl13.right.Visible = true
            tbl13.dot.Visible = true
        end

        flag19 = true
    end

    local function fn30()
        if not tbl13 or not flag19 then
            return
        end
        flag19 = false

        for k, v9 in pairs(tbl13) do
            v9.Visible = false
        end
    end

    RunService.RenderStepped:Connect(function()
        local currentCamera = workspace.CurrentCamera
        if not currentCamera then
            return
        end
        local viewportSize = currentCamera.ViewportSize
        local n = viewportSize.X / 2
        local n2 = viewportSize.Y / 2

        if circle then
            pcall(function()
                local vector2 = Vector2.new(n, n2)
                circle.Position = vector2
            end)
        end

        if flag16 then
            fn29(n, n2)
        else
            fn30()
        end
    end)

    local v9 = v7:AddSection("Aimbot & Crosshair")

    v9:AddToggle({
        Title = "Enable Aimbot",
        Default = false,
        Callback = function(arg)
            flag13 = arg
            fn23()
            if not arg then
                return
            end

            local function fn31()
                fn22()
                if not flag17 or not flag13 then
                    return
                end

                pcall(function()
                    local character = localPlayer.Character
                    local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
                    if not humanoidRootPart then
                        return
                    end
                    attachment = Instance.new("Attachment")
                    attachment.Name = "AimFrom"
                    local vector = Vector3.new(0, -2.8, 0)
                    attachment.Position = vector
                    attachment.Parent = humanoidRootPart
                    attachment2 = Instance.new("Attachment")
                    attachment2.Name = "AimTo"
                    attachment2.Parent = workspace.Terrain
                    local beam = Instance.new("Beam")
                    beam.Name = "AimBeam"
                    beam.Attachment0 = attachment
                    beam.Attachment1 = attachment2
                    beam.Color = ColorSequence.new(Color3.fromRGB(255, 100, 0))
                    beam.Width0 = 0.08
                    beam.Width1 = 0.08
                    beam.FaceCamera = true
                    beam.Transparency = NumberSequence.new(0)
                    beam.LightEmission = 1
                    beam.LightInfluence = 0
                    beam.TextureLength = 1
                    beam.Segments = 1
                    beam.Enabled = true
                    beam.Parent = humanoidRootPart
                    v8 = beam
                end)
            end

            fn28()
            fn31()

            table.insert(tbl12, localPlayer.CharacterAdded:Connect(function()
                task.wait(1)

                if flag13 and flag17 then
                    fn31()
                end
            end))

            table.insert(tbl12, UserInputService.InputBegan:Connect(function(input, gameProcessed)
                if not flag13 or not flag14 or gameProcessed then
                    return
                end

                if input.UserInputType == Enum.UserInputType.MouseButton2 then
                    flag18 = true
                end
            end))

            table.insert(tbl12, UserInputService.InputEnded:Connect(function(input)
                if not flag13 or not flag14 then
                    return
                end

                if input.UserInputType == Enum.UserInputType.MouseButton2 then
                    flag18 = false
                end
            end))

            table.insert(tbl12, RunService.RenderStepped:Connect(function()
                if not flag13 then
                    pcall(function()
                        if v8 then
                            v8.Enabled = false
                        end
                    end)

                    return
                end

                local currentCamera = workspace.CurrentCamera
                if not currentCamera then
                    return
                end
                local viewportSize = currentCamera.ViewportSize
                local vector2 = Vector2.new(viewportSize.X / 2, viewportSize.Y / 2)
                local flag20

                if flag14 then
                    flag20 = false
                else
                    flag20 = true
                end

                if not flag20 then
                    flag20 = flag18
                end

                local v10 = fn27(currentCamera, vector2)

                if v10 and v10.Character then
                    local v11 = fn25(v10.Character)

                    if v11 then
                        local v12 = fn26(v10, v11)

                        if flag17 then
                            if not v8 or not v8.Parent then
                                fn31()
                            end

                            if v8 then
                                pcall(function()
                                    v8.Enabled = true
                                end)

                                if attachment2 then
                                    pcall(function()
                                        attachment2.WorldPosition = v12
                                    end)
                                end
                            end
                        elseif v8 and v8.Enabled then
                            pcall(function()
                                v8.Enabled = false
                            end)
                        end

                        if flag20 then
                            pcall(function()
                                currentCamera.CFrame = CFrame.new(currentCamera.CFrame.Position, v12)
                            end)
                        end
                    end
                elseif v8 and v8.Enabled then
                    pcall(function()
                        v8.Enabled = false
                    end)
                end
            end))
        end,
    })

    v9:AddToggle({
        Title = "Hold RMB to Aim",
        Default = true,
        Callback = function(arg)
            flag14 = arg
        end,
    })

    v9:AddToggle({
        Title = "Show FOV Circle",
        Default = false,
        Callback = function(arg)
            flag15 = arg
            fn28()
        end,
    })

    v9:AddDropdown({
        Title = "Crosshair Style",
        Default = "Off",
        Options = {"Off", "Cross", "Dot"},
        Callback = function(arg)
            if arg == "Off" then
                flag16 = false
                fn30()
            else
                flag16 = true
                str = arg
            end
        end,
    })

    v9:AddToggle({
        Title = "Show Aim Line (3D)",
        Default = false,
        Callback = function(arg)
            flag17 = arg

            if not arg then
                pcall(function()
                    if v8 then
                        v8.Enabled = false
                    end
                end)
            end
        end,
    })

    v9:AddInput({
        Title = "FOV Radius (pixels)",
        Default = "120",
        Callback = function(arg)
            local radius2 = tonumber(arg)
            if not radius2 then
                return
            end
            radius = radius2

            pcall(function()
                if circle then
                    circle.Radius = radius2
                end
            end)
        end,
    })

    local part = nil
    local n = 0
    local fire = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Items"):WaitForChild("Twist of Fate"):WaitForChild("Fire")
    local targetChangedTo = "Killer"

    local function fn31()
        local character = localPlayer.Character

        if character then
            local tool = character:FindFirstChildOfClass("Tool")

            if tool then
                local gun = tool:FindFirstChild("gun", true)
                local emperorGun = gun or tool:FindFirstChild("EmperorGun", true)

                if emperorGun then
                    if emperorGun:IsA("Model") then
                        return emperorGun:GetPivot().Position
                    end

                    if emperorGun:IsA("BasePart") then
                        return emperorGun.Position
                    end
                end

                local handle = tool:FindFirstChild("Handle", true)

                if handle then
                    if handle:IsA("Model") then
                        return handle:GetPivot().Position
                    end

                    if handle:IsA("BasePart") then
                        return handle.Position
                    end
                end
            end

            local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
            if humanoidRootPart then
                return humanoidRootPart.Position
            end
        end

        return workspace.CurrentCamera.CFrame.Position
    end

    local function getSilentAimTargetDirection()
        local character = localPlayer.Character
        if not character then
            return nil, nil, nil
        end
        local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
        if not humanoidRootPart then
            return nil, nil, nil
        end
        local v10 = nil
        local huge = math.huge

        if targetChangedTo == "Killer" or targetChangedTo == "Survivor" then
            for i, player in ipairs(Players:GetPlayers()) do
                if player ~= localPlayer then
                    local team = player.Team
                    local flag20 = team and player.Team.Name == "Killer" or player:GetAttribute("Team") == "Killer"
                    local flag21 = false

                    if targetChangedTo == "Killer" and flag20 then
                        flag21 = true
                    elseif targetChangedTo == "Survivor" and not flag20 then
                        flag21 = true
                    end

                    if flag21 and player.Character then
                        local humanoidRootPart2 = player.Character:FindFirstChild("HumanoidRootPart")
                        local upperTorso = humanoidRootPart2 or player.Character:FindFirstChild("UpperTorso") or player.Character:FindFirstChild("Torso")

                        if upperTorso then
                            local magnitude = (humanoidRootPart.Position - upperTorso.Position).Magnitude

                            if magnitude < huge then
                                huge = magnitude
                                v10 = upperTorso
                            end
                        end
                    end
                end
            end
        end

        if targetChangedTo == "Zombie" then
            for i, descendant in ipairs(workspace:GetDescendants()) do
                if descendant:FindFirstChild("Humanoid") and descendant:FindFirstChild("HumanoidRootPart") and not Players:GetPlayerFromCharacter(descendant) then
                    local humanoidRootPart2 = descendant:FindFirstChild("HumanoidRootPart")
                    local magnitude = (humanoidRootPart.Position - humanoidRootPart2.Position).Magnitude

                    if magnitude < huge then
                        huge = magnitude
                        v10 = humanoidRootPart2
                    end
                end
            end
        end

        if not v10 then
            return nil, nil, nil
        end
        local attribute = character:GetAttribute("IsCarried")
        local head = character:FindFirstChild("Head")
        local position = head and character.Head.Position or humanoidRootPart.Position
        local position2 = v10.Position
        local n2 = position2

        if targetHum and not attribute then
            local assemblyLinearVelocity = v10.AssemblyLinearVelocity
            local velocity = assemblyLinearVelocity

            if not assemblyLinearVelocity or assemblyLinearVelocity.Magnitude == 0 then
                velocity = v10.Velocity
            end

            if velocity.Magnitude > 2 then
                local networkPing = game:GetService("Players").LocalPlayer:GetNetworkPing()
                local n3 = networkPing

                if type(networkPing) ~= "number" or networkPing < 0 then
                    n3 = 0.05
                end

                n2 = position2 + velocity * (n3 + (v10.Position - position).Magnitude / 150)
            end
        end

        local flag20 = false
        local torso = character:FindFirstChild("Torso")
        local upperTorso = torso or character:FindFirstChild("UpperTorso")

        if upperTorso and math.abs(upperTorso.CFrame.UpVector.Y) < 0.5 then
            flag20 = true
        end

        local v11, unit

        if attribute then
            local n3 = v10.Position + v10.CFrame.RightVector * 1.5
            n2 = n3
            local v12 = fn31()
            v11 = v12
            unit = (n3 - v12).Unit
        elseif flag20 then
            local v12 = fn31()
            v11 = v12
            local n3 = v10.Position - Vector3.new(0, 1.2, 0)
            n2 = n3
            unit = (n3 - v12).Unit
        else
            local v12 = fn31()
            v11 = v12
            unit = (n2 - v12).Unit
        end

        return unit, v11, n2
    end

    _G.getSilentAimTargetDirection = getSilentAimTargetDirection

    local function fn32()
        local character = localPlayer.Character
        if not character then
            return nil
        end
        local twistOfFate = character:FindFirstChild("Twist of Fate", true)
        local twistOfFate2 = twistOfFate or localPlayer.Backpack:FindFirstChild("Twist of Fate", true)
        if not twistOfFate2 then
            return nil
        end
        local rightArm = twistOfFate2:FindFirstChild("Right Arm")

        if rightArm then
            local gun = rightArm:FindFirstChild("gun")
            if gun then
                return gun
            end
            local emperorGun = rightArm:FindFirstChild("EmperorGun")
            if emperorGun then
                return emperorGun
            end
        end

        return twistOfFate2
    end

    local function fn33()
        if part then
            part:Destroy()
            part = nil
        end
    end

    local v10 = v7:AddSection("Silent Aim Twist of Fate", false, false)
    local flag20 = false
    local v11 = nil

    local function fn34(arg)
        if not v11 then
            return
        end

        if v11.isPC then
            v11:UpdateText(arg)
        else
            local container = v11.container
            local label = container and v11.container:FindFirstChild("Label")

            if label then
                label.Text = "<b>" .. tostring(arg) .. "</b>"
            end
        end
    end

    v10:AddDropdown({
        Title = "Target Mode",
        Options = {"Killer", "Survivor", "Zombie"},
        Default = "Killer",
        Callback = function(target)
            targetChangedTo = target
            fn34("Target: " .. target)
        end,
    })

    local function fn35()
        if targetChangedTo == "Killer" then
            targetChangedTo = "Survivor"
        elseif targetChangedTo == "Survivor" then
            targetChangedTo = "Zombie"
        else
            targetChangedTo = "Killer"
        end

        fn("Silent Aim Target", "Target changed to: " .. targetChangedTo)
        fn34("Target: " .. targetChangedTo)
    end

    v10:AddToggle({
        Title = "Enable Target Cycle Shortcut",
        Default = false,
        Callback = function(arg)
            if arg then
                if not v11 then
                    v11 = lib.FeatureHUDManager:AddButton("Target: " .. targetChangedTo, function()
                        fn35()
                    end, "K/J/L")

                    if _G.SilentAimHUDLoop then
                        _G.SilentAimHUDLoop:Disconnect()
                    end

                    _G.SilentAimHUDLoop = game:GetService("RunService").Heartbeat:Connect(function()
                        if v11 and v11.container then
                            local team = game.Players.LocalPlayer.Team
                            local str2 = team and string.lower(game.Players.LocalPlayer.Team.Name) or ""
                            local flag21 = str2 == "survivor" or str2 == "survivors"
                            local container = v11.container
                            local visible = flag21 and fn32() ~= nil
                            container.Visible = visible
                        end
                    end)
                end
            else
                if v11 then
                    lib.FeatureHUDManager:RemoveButton(v11)
                    v11 = nil
                end

                if _G.SilentAimHUDLoop then
                    _G.SilentAimHUDLoop:Disconnect()
                    _G.SilentAimHUDLoop = nil
                end
            end
        end,
    })

    local k = Enum.KeyCode.K
    local j = Enum.KeyCode.J
    local l = Enum.KeyCode.L

    v10:AddHotkey({
        Title = "Hotkey PC (Target Killer)",
        Default = "K",
        Callback = function(arg, arg2)
            k = arg
        end,
    })

    v10:AddHotkey({
        Title = "Hotkey PC (Target Survivor)",
        Default = "J",
        Callback = function(arg, arg2)
            j = arg
        end,
    })

    v10:AddHotkey({
        Title = "Hotkey PC (Target Zombie)",
        Default = "L",
        Callback = function(arg, arg2)
            l = arg
        end,
    })

    if _G.AimTargetHotkeysConn then
        _G.AimTargetHotkeysConn:Disconnect()
    end

    _G.AimTargetHotkeysConn = game:GetService("UserInputService").InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then
            return
        end

        if input.KeyCode == k then
            targetChangedTo = "Killer"
            fn("Silent Aim Target", "Target changed to: Killer")
            fn34("Target: Killer")
        elseif input.KeyCode == j then
            targetChangedTo = "Survivor"
            fn("Silent Aim Target", "Target changed to: Survivor")
            fn34("Target: Survivor")
        elseif input.KeyCode == l then
            targetChangedTo = "Zombie"
            fn("Silent Aim Target", "Target changed to: Zombie")
            fn34("Target: Zombie")
        end
    end)

    v10:AddToggle({
        Title = "Enable Silent Aim Twist of Fate",
        Default = false,
        Callback = function(isSilentAimEnabled)
            flag20 = isSilentAimEnabled
            _G.isSilentAimEnabled = isSilentAimEnabled

            for i, v12 in ipairs({
                "SilentAimConn",
                "SilentAimRMBConn",
                "SilentAimRMBEndConn",
                "SilentAimFireConn",
                "SilentAimMobConn",
                "SilentAimForceFireConn",
                "SilentAimAnimConn",
                "SilentAimCharAddedConn",
            }) do
                if _G[v12] then
                    _G[v12]:Disconnect()
                    _G[v12] = nil
                end
            end

            if isSilentAimEnabled then
                local function fn36(character)
                    task.spawn(function()
                        local humanoid = character:WaitForChild("Humanoid", 3)
                        if not humanoid then
                            return
                        end
                        local animator = humanoid:WaitForChild("Animator", 3)
                        if not animator then
                            return
                        end

                        if _G.SilentAimAnimConn then
                            _G.SilentAimAnimConn:Disconnect()
                        end

                        _G.SilentAimAnimConn = animator.AnimationPlayed:Connect(function(arg)
                            local v12 = tostring
                            local animation = arg.Animation
                            local animationId = animation and arg.Animation.AnimationId or ""
                            local v13 = v12(animationId)

                            if v13:find("116394362601423") or v13:find("92576248245388") or v13:find("72862325728065") or v13:find("75333108913266") or v13:find("124735239320776") or v13:find("111824163160605") or v13:find("75029269564639") then
                                local character2 = game.Players.LocalPlayer.Character

                                if character2 and (character2:GetAttribute("Knocked") or character2:GetAttribute("IsKnocked") or character2:GetAttribute("IsCarried") or character2:GetAttribute("IsHooked") or character2:GetAttribute("Hooked")) then
                                    arg.Priority = Enum.AnimationPriority.Core
                                    arg:AdjustWeight(0, 0)
                                    arg:AdjustSpeed(0)
                                    arg:Stop(0)
                                end
                            end
                        end)
                    end)
                end

                if localPlayer.Character then
                    fn36(localPlayer.Character)
                end

                _G.SilentAimCharAddedConn = localPlayer.CharacterAdded:Connect(fn36)

                local function fn37()
                    local character = localPlayer.Character

                    if character and tick() - n > 1.05 then
                        local v12 = fn32()

                        if v12 then
                            local v13, v14, v15 = getSilentAimTargetDirection()
                            local lookVector = v13 or workspace.CurrentCamera.CFrame.LookVector
                            n = tick()
                            _G.JustForceFired = tick()

                            task.spawn(function()
                                local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
                                local rootJoint = humanoidRootPart

                                if humanoidRootPart then
                                    local rootJoint2 = humanoidRootPart:FindFirstChild("RootJoint")
                                    rootJoint = rootJoint2 or character:FindFirstChild("RootJoint", true)
                                end

                                local attribute = character and character:GetAttribute("IsCarried")
                                local cFrame = nil
                                local v16 = nil

                                if humanoidRootPart and rootJoint and v15 then
                                    local vector = Vector3.new(v15.X - humanoidRootPart.Position.X, 0, v15.Z - humanoidRootPart.Position.Z)

                                    if vector.Magnitude > 0.001 then
                                        local c0 = rootJoint.C0
                                        v16 = c0
                                        local cframe = CFrame.lookAt(humanoidRootPart.Position, humanoidRootPart.Position + vector.Unit)
                                        local c02 = humanoidRootPart.CFrame:ToObjectSpace(cframe) * c0

                                        if not attribute then
                                            cFrame = humanoidRootPart.CFrame
                                            humanoidRootPart.CFrame = cframe
                                        end

                                        rootJoint.C0 = c02
                                        local updateCharacterLook = game:GetService("ReplicatedStorage"):FindFirstChild("UpdateCharacterLook", true)

                                        if updateCharacterLook then
                                            local torso = character:FindFirstChild("Torso")
                                            local head = character:FindFirstChild("Head")
                                            local neck = head and head:FindFirstChild("Neck") or torso and torso:FindFirstChild("Neck")
                                            local rightHip = torso and torso:FindFirstChild("Right Hip")
                                            local leftHip = torso and torso:FindFirstChild("Left Hip")
                                            local rightShoulder = torso and torso:FindFirstChild("Right Shoulder")

                                            if neck and rightHip and leftHip and rightShoulder then
                                                updateCharacterLook:FireServer(neck.C0, c02, rightHip.C0, leftHip.C0, rightShoulder.C0)
                                            end
                                        end
                                    end
                                end

                                if cFrame then
                                    task.wait()
                                end

                                _G.FiringSilentAim = true

                                pcall(function()
                                    fire:FireServer(v12, lookVector)
                                end)

                                if cFrame then
                                    task.wait()
                                end

                                _G.FiringSilentAim = false

                                if humanoidRootPart and cFrame then
                                    humanoidRootPart.CFrame = cFrame
                                end

                                if rootJoint and v16 then
                                    rootJoint.C0 = v16
                                end
                            end)
                        end
                    end
                end

                _G.SilentAimForceFireConn = game:GetService("UserInputService").InputBegan:Connect(function(input, gameProcessed)
                    if gameProcessed then
                        return
                    end

                    if (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Gamepad1 and input.KeyCode == Enum.KeyCode.ButtonR2) and _G.SilentAimIsAiming then
                        fn37()
                    end
                end)

                local fn38

                fn38 = function(arg)
                    local controls = arg:FindFirstChild("Controls")

                    if not controls then
                        arg.ChildAdded:Connect(function(child)
                            if child.Name == "Controls" then
                                task.wait(0.2)
                                fn38(arg)
                            end
                        end)

                        return
                    end

                    local function fn39(child)
                        if child:IsA("ImageButton") and child.Name == "Gui-mob" then
                            local position = nil

                            child.InputBegan:Connect(function(input)
                                if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
                                    position = input.Position
                                end
                            end)

                            child.InputEnded:Connect(function(input)
                                if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
                                    if position then
                                        if (input.Position - position).Magnitude < 20 then
                                            fn37()
                                        end
                                    else
                                        fn37()
                                    end

                                    position = nil
                                end
                            end)
                        end
                    end

                    for i, child in ipairs(controls:GetChildren()) do
                        fn39(child)
                    end

                    controls.ChildAdded:Connect(fn39)
                end

                local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")

                if playerGui then
                    local survivorMob = playerGui:FindFirstChild("Survivor-mob")

                    if survivorMob then
                        fn38(survivorMob)
                    end

                    _G.SilentAimMobConn = playerGui.ChildAdded:Connect(function(child)
                        if child.Name == "Survivor-mob" then
                            task.wait(0.2)
                            fn38(child)
                        end
                    end)
                end
            end
        end,
    })

    v10:AddToggle({
        Title = "Enable Laser Effect",
        Default = false,
        Callback = function(arg)
            if typeof(_G.SilentAimLaserConn) == "RBXScriptConnection" then
                _G.SilentAimLaserConn:Disconnect()
            end

            _G.SilentAimLaserConn = nil

            pcall(function()
                game:GetService("RunService"):UnbindFromRenderStep("SilentAimHeadTrack")
            end)

            if _G.SilentAimLaserRMBConn then
                _G.SilentAimLaserRMBConn:Disconnect()
                _G.SilentAimLaserRMBConn = nil
            end

            if _G.SilentAimLaserRMBEndConn then
                _G.SilentAimLaserRMBEndConn:Disconnect()
                _G.SilentAimLaserRMBEndConn = nil
            end

            fn33()
            if not arg then
                return
            end
            local flag21 = false
            local fn36

            fn36 = function()
                local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
                if not playerGui then
                    return
                end
                local survivorMob = playerGui:FindFirstChild("Survivor-mob")

                if not survivorMob then
                    playerGui.ChildAdded:Connect(function(child)
                        if child.Name == "Survivor-mob" then
                            task.wait(0.2)
                            fn36()
                        end
                    end)

                    return
                end

                local controls = survivorMob:FindFirstChild("Controls")

                if not controls then
                    survivorMob.ChildAdded:Connect(function(child)
                        if child.Name == "Controls" then
                            task.wait(0.2)
                            fn36()
                        end
                    end)

                    return
                end

                local guiMob = controls:FindFirstChild("Gui-mob")
                if not guiMob then
                    return
                end

                guiMob.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
                        flag21 = true
                    end
                end)

                guiMob.InputEnded:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
                        flag21 = false

                        if part then
                            part.Transparency = 1
                        end
                    end
                end)
            end

            _G.SilentAimLaserRMBConn = UserInputService.InputBegan:Connect(function(input, gameProcessed)
                if gameProcessed then
                    return
                end

                if input.UserInputType == Enum.UserInputType.MouseButton2 then
                    flag21 = true
                    _G.SilentAimIsAiming = true
                end
            end)

            _G.SilentAimLaserRMBEndConn = UserInputService.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton2 then
                    flag21 = false
                    _G.SilentAimIsAiming = false

                    if part then
                        part.Transparency = 1
                    end
                end
            end)

            fn36()

            localPlayer.CharacterAdded:Connect(function()
                fn33()
                task.wait(0.5)
                fn36()
            end)

            if typeof(_G.SilentAimLaserConn) == "RBXScriptConnection" then
                _G.SilentAimLaserConn:Disconnect()
            end

            pcall(function()
                RunService:UnbindFromRenderStep("SilentAimHeadTrack")
            end)

            _G.SilentAimLaserConn = true

            RunService:BindToRenderStep("SilentAimHeadTrack", 2000, function()
                local character = localPlayer.Character
                local head = character and character:FindFirstChild("Head")
                local neck = head

                if head then
                    local neck2 = head:FindFirstChild("Neck")
                    neck = neck2

                    if not neck2 then
                        local torso = character:FindFirstChild("Torso")
                        neck = torso and character.Torso:FindFirstChild("Neck")
                    end
                end

                if not flag21 then
                    if part then
                        part.Transparency = 1
                    end

                    if neck and _G.OriginalNeckC0 then
                        neck.C0 = _G.OriginalNeckC0
                        _G.OriginalNeckC0 = nil
                    end

                    return
                end

                local v12, v13, v14 = getSilentAimTargetDirection()

                if v12 and v13 and v14 then
                    if neck and head and neck.Part0 and neck.Part1 then
                        if not _G.OriginalNeckC0 then
                            _G.OriginalNeckC0 = neck.C0
                        end

                        local cframe = CFrame.lookAt(head.Position, v14, neck.Part0.CFrame.UpVector)
                        local n2 = neck.Part0.CFrame:Inverse() * cframe * neck.C1
                        neck.C0 = CFrame.new(_G.OriginalNeckC0.Position) * (n2 - n2.Position)
                    end

                    if not part then
                        part = Instance.new("Part")
                        part.Name = "ToFLaser"
                        part.Anchored = true
                        part.CanCollide = false
                        part.CanTouch = false
                        part.CastShadow = false
                        part.Material = Enum.Material.Neon
                        local color8 = Color3.fromRGB(255, 50, 50)
                        part.Color = color8
                        part.Parent = workspace
                    end

                    local vector = Vector3.new(0.05, 0.05, (v14 - v13).Magnitude)
                    part.Size = vector
                    local cframe = CFrame.new((v13 + v14) / 2, v14)
                    part.CFrame = cframe
                    part.Transparency = 0
                    return
                end

                if part then
                    part.Transparency = 1
                end

                if neck and _G.OriginalNeckC0 then
                    neck.C0 = _G.OriginalNeckC0
                    _G.OriginalNeckC0 = nil
                end
            end)
        end,
    })

    local huge = math.huge
    local part2 = nil
    local spearthrow = game:GetService("ReplicatedStorage").Remotes.Killers.Veil.Spearthrow
    spearthrow = game:GetService("ReplicatedStorage").Remotes.Killers.Veil.vfx

    local function fn36(arg, arg2, arg3, arg4)
        local n2 = workspace.Gravity * 0.5
        local n3 = arg2.X - arg.X
        local n4 = arg2.Y - arg.Y
        local n5 = arg2.Z - arg.Z
        local v12 = math.sqrt(n3 * n3 + n5 * n5)
        if v12 < 0.01 then
            return Vector3.new(0, 1, 0), 0
        end
        local n6 = -0.5 * n2 * v12 * v12 / (arg3 * arg3)
        local n7 = v12 * v12 - 4 * n6 * (n6 - n4)
        local n8 = n7

        if n7 < 0 then
            n8 = 0
        end

        local n9 = (-v12 + math.sqrt(n8)) / (2 * n6)
        local v13 = math.atan(n9)
        local v14 = math.cos(v13)
        local v15 = math.sin(v13)
        local unit = Vector3.new(n3, 0, n5).Unit
        return Vector3.new(unit.X * v14, v15, unit.Z * v14), v12 / (arg3 * v14)
    end

    local function getSpearSilentAimTargetDirection(arg, arg2)
        local character = localPlayer.Character
        if not character or character:GetAttribute("Spears") == nil then
            return nil, nil, nil, nil, nil, nil
        end
        local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
        if not humanoidRootPart then
            return nil, nil, nil, nil
        end
        local v12 = nil
        local huge2 = math.huge

        for i, player in ipairs(Players:GetPlayers()) do
            if player ~= localPlayer and player.Team and player.Team.Name == "Survivors" and player.Character then
                local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
                local humanoidRootPart2 = player.Character:FindFirstChild("HumanoidRootPart")

                if humanoidRootPart2 and humanoid and humanoid.Health > 0 then
                    local attribute = player.Character:GetAttribute("IsCarried")
                    local attribute2 = attribute or player.Character:GetAttribute("IsDead") or player.Character:GetAttribute("Knocked") or player.Character:GetAttribute("IsHooked")

                    if not attribute2 then
                        local magnitude = (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude

                        if huge >= magnitude and magnitude < huge2 then
                            huge2 = magnitude
                            v12 = player
                        end
                    end
                end
            end
        end

        if not v12 or not v12.Character then
            return nil, nil, nil, nil
        end
        local humanoidRootPart2 = v12.Character:FindFirstChild("HumanoidRootPart")
        if not humanoidRootPart2 then
            return nil, nil, nil, nil
        end
        local n2 = arg or 165
        local attribute = character:GetAttribute("Spears")
        local n3 = attribute or 2
        local flag21 = n2 > 145 or n3 ~= 2
        local vector = Vector3.new(0, 0, 0)
        local humanoid = v12.Character:FindFirstChildOfClass("Humanoid")

        pcall(function()
            vector = humanoidRootPart2.AssemblyLinearVelocity
        end)

        if vector.Magnitude < 0.5 and humanoid and humanoid.MoveDirection.Magnitude > 0 then
            vector = humanoid.MoveDirection * humanoid.WalkSpeed
        end

        local networkPing = Players.LocalPlayer:GetNetworkPing()
        local n4 = networkPing

        if type(networkPing) ~= "number" or networkPing < 0 then
            n4 = 0.05
        end

        local n5 = math.clamp(n4 * 1.5, 0.1, 0.35)
        local n6 = 0
        local magnitude = (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude

        if magnitude > 250 then
            n6 = (magnitude - 250) * 0.15
        end

        local n7 = humanoidRootPart2.Position + Vector3.new(0, 0 + n6, 0) + vector * n5
        local n8 = humanoidRootPart.Position + Vector3.new(0, 1.5, 0)
        local v13, v14 = fn36(n8, n7, n2, flag21)
        local v15 = v13
        local v16 = v14

        for i = 1, 8 do
            local v17, v18 = fn36(n8, n7 + vector * v16, n2, flag21)
            v15 = v17
            v16 = v18
        end

        return v15, n8, n8 + v15 * n2 * v16, n2, humanoidRootPart2.Position + vector * n5 - Vector3.new(0, 2.5, 0), humanoidRootPart.Position - Vector3.new(0, 2.5, 0)
    end

    local function fn37()
        if part2 then
            part2:Destroy()
            part2 = nil
        end
    end

    local v12 = v7:AddSection("Spear Aimbot (Veil)", false, false)

    v12:AddToggle({
        Title = "Enable Spear Laser",
        Default = false,
        NoSave = true,
        Callback = function(arg)
            if _G.SpearLaserConn then
                _G.SpearLaserConn:Disconnect()
                _G.SpearLaserConn = nil
            end

            fn37()
            if not arg then
                return
            end

            _G.SpearLaserConn = RunService.RenderStepped:Connect(function()
                if localPlayer.Team and localPlayer.Team.Name == "Killer" then
                    local v13, v14, v15 = getSpearSilentAimTargetDirection()

                    if v13 and v14 and v15 then
                        if not part2 then
                            part2 = Instance.new("Part")
                            part2.Name = "SpearLaser"
                            part2.Anchored = true
                            part2.CanCollide = false
                            part2.CanTouch = false
                            part2.CastShadow = false
                            part2.Material = Enum.Material.Neon
                            local spearLaserColor = _G.SpearLaserColor
                            local color8 = spearLaserColor or Color3.fromRGB(50, 150, 255)
                            part2.Color = color8
                            part2.Parent = workspace
                        end

                        return error("attempt to perform arithmetic on a nil value (field '?')", 0)
                    end

                    if part2 then
                        part2.Transparency = 1
                    end

                    return
                end

                if part2 then
                    part2.Transparency = 1
                end
            end)
        end,
    })

    local tbl14 = {
        ["Default Blue"] = Color3.fromRGB(50, 150, 255),
        ["Merah (Red)"] = Color3.fromRGB(255, 0, 0),
        ["Hijau (Green)"] = Color3.fromRGB(0, 255, 0),
        ["Biru (Blue)"] = Color3.fromRGB(0, 0, 255),
        ["Kuning (Yellow)"] = Color3.fromRGB(255, 255, 0),
        ["Ungu (Purple)"] = Color3.fromRGB(128, 0, 128),
        Cyan = Color3.fromRGB(0, 255, 255),
        ["Putih (White)"] = Color3.fromRGB(255, 255, 255),
        ["Hitam (Black)"] = Color3.fromRGB(0, 0, 0),
        Pink = Color3.fromRGB(255, 192, 203),
        Orange = Color3.fromRGB(255, 165, 0),
    }

    local tbl15 = {}

    for k2 in pairs(tbl14) do
        table.insert(tbl15, k2)
    end

    v12:AddDropdown({
        Title = "Laser Color",
        Options = tbl15,
        Default = "Default Blue",
        Callback = function(arg)
            if tbl14[arg] then
                _G.SpearLaserColor = tbl14[arg]
            end
        end,
    })

    v12:AddToggle({
        Title = "Enable Silent Spear (Veil)",
        Default = false,
        NoSave = true,
        Callback = function(spearSilentAimEnabled)
            _G.SpearSilentAimEnabled = spearSilentAimEnabled
            _G.getSpearSilentAimTargetDirection = getSpearSilentAimTargetDirection
        end,
    })

    localPlayer.CharacterAdded:Connect(function()
        fn37()
    end)

    local v13 = v7:AddSection("Silent Flask (The Cure)", false, false)

    local function getFlaskSilentAimTargetDirection(arg)
        local Players2 = game:GetService("Players")
        local localPlayer2 = Players2.LocalPlayer
        local character = localPlayer2.Character
        if not character then
            return nil, nil, nil
        end
        local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
        if not humanoidRootPart then
            return nil, nil, nil
        end
        local v14 = nil
        local n2 = 60

        for i, player in ipairs(Players2:GetPlayers()) do
            if player ~= localPlayer2 and player.Team and player.Team.Name == "Survivors" and player.Character then
                local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
                local humanoidRootPart2 = player.Character:FindFirstChild("HumanoidRootPart")

                if humanoidRootPart2 and humanoid and humanoid.Health > 0 then
                    local attribute = player.Character:GetAttribute("IsCarried")
                    local attribute2 = attribute or player.Character:GetAttribute("IsDead") or player.Character:GetAttribute("Knocked") or player.Character:GetAttribute("IsHooked")

                    if not attribute2 then
                        local magnitude = (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude

                        if magnitude < n2 then
                            n2 = magnitude
                            v14 = player
                        end
                    end
                end
            end
        end

        if not v14 or not v14.Character then
            return nil, nil, nil
        end
        local humanoidRootPart2 = v14.Character:FindFirstChild("HumanoidRootPart")
        if not humanoidRootPart2 then
            return nil, nil, nil
        end
        local vector = Vector3.new(0, 0, 0)
        local humanoid = v14.Character:FindFirstChildOfClass("Humanoid")

        pcall(function()
            vector = humanoidRootPart2.AssemblyLinearVelocity
        end)

        if vector.Magnitude < 0.5 and humanoid and humanoid.MoveDirection.Magnitude > 0 then
            vector = humanoid.MoveDirection * humanoid.WalkSpeed
        end

        local n3 = 0.05

        pcall(function()
            local n4 = game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue() / 1000

            if type(n4) == "number" and n4 > 0 then
                n3 = n4
            end
        end)

        local gravity = workspace.Gravity
        local n4 = arg or humanoidRootPart.Position + Vector3.new(0, 1.5, 0)
        local n5 = humanoidRootPart2.Position - n4
        local magnitude = Vector2.new(n5.X, n5.Z).Magnitude
        local n6 = 81450625 - gravity * (gravity * magnitude * magnitude + 2 * n5.Y * 9025)
        local n7 = n6 < 0 and math.pi / 4 or math.atan((9025 - math.sqrt(n6)) / (gravity * magnitude))
        local n8 = magnitude / (95 * math.cos(n7))
        local n9 = n8

        if n8 ~= n8 or n8 == math.huge then
            n9 = magnitude / 95
        end

        local n10 = n9 + math.clamp(n3 * 1.5, 0, 0.3)
        local n11 = humanoidRootPart2.Position + vector * n10
        local n12 = n11 - n4
        local magnitude2 = Vector2.new(n12.X, n12.Z).Magnitude
        local n13 = 81450625 - gravity * (gravity * magnitude2 * magnitude2 + 2 * n12.Y * 9025)
        local n14

        if n13 < 0 then
            n14 = math.pi / 4
        else
            n14 = math.atan((9025 - math.sqrt(n13)) / (gravity * magnitude2))
        end

        local vector2 = Vector3.new(n12.X, 0, n12.Z)
        local unit

        if vector2.Magnitude > 0.001 then
            unit = vector2.Unit
        else
            unit = Vector3.new(1, 0, 0)
        end

        local unit2 = ((unit * math.cos(n14) + Vector3.new(0, math.sin(n14), 0)) * ((0.7 * math.sin(n14) + math.sqrt(0.49 * math.sin(n14) ^ 2 + 3.51)) / 2) - Vector3.new(0, 0.35, 0)).Unit
        if unit2.X == unit2.X then
            return unit2, n4, n11, humanoidRootPart2.Position, humanoidRootPart.Position
        end
        return nil, nil, nil
    end

    _G.getFlaskSilentAimTargetDirection = getFlaskSilentAimTargetDirection

    v13:AddToggle({
        Title = "Enable Silent Flask",
        Default = false,
        NoSave = true,
        Callback = function(flaskSilentAimEnabled)
            _G.FlaskSilentAimEnabled = flaskSilentAimEnabled

            if flaskSilentAimEnabled then
                _G.getFlaskSilentAimTargetDirection = getFlaskSilentAimTargetDirection
            end
        end,
    })

    local function fn38()
        if _G.FlaskLaser then
            _G.FlaskLaser:Destroy()
            _G.FlaskLaser = nil
        end
    end

    v13:AddToggle({
        Title = "Enable Flask Laser",
        Default = false,
        NoSave = true,
        Callback = function(arg)
            if _G.FlaskLaserConn then
                _G.FlaskLaserConn:Disconnect()
                _G.FlaskLaserConn = nil
            end

            fn38()
            if not arg then
                return
            end

            _G.FlaskLaserConn = game:GetService("RunService").RenderStepped:Connect(function()
                local localPlayer2 = game:GetService("Players").LocalPlayer

                if localPlayer2.Team and localPlayer2.Team.Name == "Killer" then
                    getFlaskSilentAimTargetDirection()

                    if _G.FlaskLaser then
                        _G.FlaskLaser.Transparency = 1
                    end

                    return
                end

                if _G.FlaskLaser then
                    _G.FlaskLaser.Transparency = 1
                end
            end)
        end,
    })

    game:GetService("Players").LocalPlayer.CharacterAdded:Connect(function()
        fn38()
    end)

    local flag21 = false
    local FlashAutoAim = nil
    local v14 = v7:AddSection("Auto Aim Flashlight")
    local flag22 = false
    local connection = nil
    local color8 = Color3.fromRGB(255, 255, 50)
    local part3 = Instance.new("Part")
    part3.Name = "LynxFlashlightRing"
    part3.Anchored = true
    part3.CanCollide = false
    part3.CanQuery = false
    part3.CastShadow = false
    part3.Transparency = 1
    part3.Size = Vector3.new(70, 0.1, 70)
    part3.Parent = workspace
    local surfaceGui = Instance.new("SurfaceGui")
    surfaceGui.Name = "FRingGui"
    surfaceGui.Face = Enum.NormalId.Top
    surfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
    surfaceGui.PixelsPerStud = 20
    surfaceGui.Parent = part3
    local frame = Instance.new("Frame")
    frame.Size = UDim2.fromScale(1, 1)
    frame.BackgroundTransparency = 1
    frame.Parent = surfaceGui
    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(0.5, 0)
    uiCorner.Parent = frame
    local uiStroke = Instance.new("UIStroke")
    uiStroke.Color = color8
    uiStroke.Thickness = 6
    uiStroke.Transparency = 1
    uiStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    uiStroke.Parent = frame

    local function fn39()
        if not connection then
            connection = RunService.RenderStepped:Connect(function()
                if not flag22 then
                    uiStroke.Transparency = 1
                    return
                end

                if localPlayer:GetAttribute("EquippedItem") == "Flashlight" then
                    local character = localPlayer.Character
                    local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

                    if humanoidRootPart then
                        part3.Size = Vector3.new(70, 0.1, 70)
                        part3.CFrame = CFrame.new(humanoidRootPart.Position - Vector3.new(0, 3, 0))
                        uiStroke.Transparency = 0.15
                    else
                        uiStroke.Transparency = 1
                    end

                    return
                end

                uiStroke.Transparency = 1
            end)
        end
    end

    local function fn40()
        local character = localPlayer.Character
        local humanoidRootPart = character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not humanoidRootPart then
            return nil
        end
        local huge2 = math.huge
        local n2 = nil

        for i, player in ipairs(Players:GetPlayers()) do
            if player ~= localPlayer and player.Character and player.Team then
                local v15 = string.lower(player.Team.Name)

                if string.find(v15, "killer") or string.find(v15, "murderer") then
                    local humanoidRootPart2 = player.Character:FindFirstChild("HumanoidRootPart")

                    if humanoidRootPart2 then
                        local magnitude = (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude

                        if magnitude < huge2 then
                            huge2 = magnitude
                            n2 = humanoidRootPart2.Position + Vector3.new(0, 1.5, 0)
                        end
                    end
                end
            end
        end

        return n2
    end

    local flag23 = false
    local flag24 = false
    local UserInputService2 = game:GetService("UserInputService")

    UserInputService2.InputBegan:Connect(function(input, gameProcessed)
        if input.UserInputType == Enum.UserInputType.MouseButton2 or input.KeyCode == Enum.KeyCode.ButtonL2 then
            flag23 = true
        end
    end)

    UserInputService2.InputEnded:Connect(function(input, gameProcessed)
        if input.UserInputType ~= Enum.UserInputType.MouseButton2 and input.KeyCode ~= Enum.KeyCode.ButtonL2 then
            if input.UserInputType == Enum.UserInputType.Touch then
                flag24 = false
            end
        else
            flag23 = false
        end
    end)

    local function fn41()
        local playerGui = localPlayer:FindFirstChild("PlayerGui")
        if not playerGui then
            return
        end

        local function fn42(descendant)
            if descendant:IsA("ImageButton") and descendant.Name == "Gui-mob" then
                descendant.MouseButton1Down:Connect(function()
                    flag24 = true
                end)
            end
        end

        for k2, descendant in pairs(playerGui:GetDescendants()) do
            fn42(descendant)
        end

        playerGui.DescendantAdded:Connect(fn42)
    end

    task.spawn(fn41)

    localPlayer.CharacterAdded:Connect(function()
        task.wait(1)
        fn41()
    end)

    local function fn42()
        if not flag23 and not flag24 then
            return false
        end

        if localPlayer:GetAttribute("EquippedItem") ~= "Flashlight" then
            return false
        end
        local character = localPlayer.Character
        local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
        if not humanoidRootPart then
            return false
        end
        return game:GetService("CollectionService"):HasTag(humanoidRootPart, "doing action")
    end

    local function fn43()
        if FlashAutoAim then
            return
        end

        FlashAutoAim = RunService:BindToRenderStep("FlashAutoAim", Enum.RenderPriority.Camera.Value + 1, function(arg)
            if not flag21 then
                return
            end

            if not fn42() then
                return
            end
            local v15 = fn40()
            if not v15 then
                return
            end
            local currentCamera = workspace.CurrentCamera
            if not currentCamera then
                return
            end
            local position = currentCamera.CFrame.Position
            if (v15 - position).Magnitude < 0.1 then
                return
            end
            currentCamera.CFrame = CFrame.lookAt(position, v15)
        end)
    end

    local function fn44()
        if FlashAutoAim then
            RunService:UnbindFromRenderStep("FlashAutoAim")
            FlashAutoAim = nil
        end
    end

    v14:AddToggle({
        Title = "Auto Aim Senter ke Killer",
        Default = false,
        Callback = function(arg)
            flag21 = arg

            if arg then
                fn43()

                lib:MakeNotify({
                    Title = "Flash Auto Aim ON",
                    Description = "Klik kanan / tombol senter = auto aim ke killer!",
                    Delay = 3,
                })
            else
                fn44()

                lib:MakeNotify({
                    Title = "Flash Auto Aim OFF",
                    Description = "Auto aim senter dimatikan.",
                    Delay = 2,
                })
            end
        end,
    })

    v14:AddToggle({
        Title = "Tampilkan Jarak Senter (Ring)",
        Default = false,
        Callback = function(arg)
            flag22 = arg

            if arg then
                fn39()
            else
                if connection then
                    connection:Disconnect()
                    connection = nil
                end

                uiStroke.Transparency = 1
            end
        end,
    })

    task.wait()
    local v15 = v:AddTab({Name = "Animation", Icon = "next"})
    local v16 = v15:AddSection("Custom Animations Tools", false, false)
    local Players2 = game:GetService("Players")
    local RunService2 = game:GetService("RunService")
    local localPlayer2 = Players2.LocalPlayer
    local flag25 = false
    local tbl16 = {}
    local flag26 = false
    local connection2 = nil

    local function createTool()
        local tool = Instance.new("Tool")
        tool.Name = "Jerk Off"
        tool.RequiresHandle = false
        tool.Parent = localPlayer2.Backpack
        return tool
    end

    local function fn45(arg, timePosition, arg2, arg3)
        local character = localPlayer2.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if not humanoid then
            return
        end
        local animation = Instance.new("Animation")
        animation.AnimationId = "rbxassetid://" .. arg
        local v17 = humanoid:LoadAnimation(animation)

        local connection3 = RunService2.RenderStepped:Connect(function()
            if flag25 then
                if arg2 <= v17.TimePosition or v17.IsPlaying == false then
                    v17:Play()
                    v17.TimePosition = timePosition
                end
            else
                v17:Stop()
            end
        end)

        tbl16[arg3] = connection3
        v17:Play()
        v17.TimePosition = timePosition
    end

    local function fn46()
        flag25 = true
        fn45("72042024", 0.5, 0.9, 1)
        fn45("168268306", 1, 1.001, 2)
    end

    local function fn47()
        flag25 = false

        for k2, v17 in pairs(tbl16) do
            v17:Disconnect()
        end

        tbl16 = {}
    end

    v16:AddToggle({
        Title = "Enable Jerk Off Tool",
        Default = false,
        Callback = function(arg)
            flag26 = arg

            if arg then
                local jerkOff = localPlayer2.Backpack:FindFirstChild("Jerk Off")

                if jerkOff then
                    jerkOff:Destroy()
                end

                local v17 = createTool()
                v17.Equipped:Connect(fn46)
                v17.Unequipped:Connect(fn47)

                if connection2 then
                    connection2:Disconnect()
                end

                connection2 = localPlayer2.CharacterAdded:Connect(function()
                    task.wait(1)
                    if not flag26 then
                        return
                    end
                    local jerkOff2 = localPlayer2.Backpack:FindFirstChild("Jerk Off")

                    if jerkOff2 then
                        jerkOff2:Destroy()
                    end

                    local v18 = createTool()
                    v18.Equipped:Connect(fn46)
                    v18.Unequipped:Connect(fn47)
                end)
            else
                fn47()

                if connection2 then
                    connection2:Disconnect()
                    connection2 = nil
                end

                local jerkOff = localPlayer2.Backpack:FindFirstChild("Jerk Off")

                if jerkOff then
                    jerkOff:Destroy()
                end

                local character = localPlayer2.Character

                if character then
                    local jerkOff2 = character:FindFirstChild("Jerk Off")

                    if jerkOff2 then
                        jerkOff2:Destroy()
                    end
                end
            end
        end,
    })

    local v17 = nil
    local flag27 = false
    local connection3 = nil

    local function createTool2()
        local tool = Instance.new("Tool")
        tool.Name = "Repair Anim"
        tool.RequiresHandle = false
        tool.Parent = localPlayer2.Backpack
        return tool
    end

    local function fn48()
        if v17 then
            v17:Stop(0.4)
            v17 = nil
        end
    end

    local function fn49()
        local character = localPlayer2.Character
        if not character then
            return
        end
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if not humanoid then
            return
        end
        local animator = humanoid:FindFirstChildOfClass("Animator")
        local animator2 = animator or Instance.new("Animator", humanoid)
        fn48()
        local animation = Instance.new("Animation")
        animation.AnimationId = "rbxassetid://83160743983246"
        v17 = animator2:LoadAnimation(animation)
        v17.Looped = true
        v17:Play(0.4)
    end

    v16:AddToggle({
        Title = "Enable Repair Anim Tool",
        Default = false,
        Callback = function(arg)
            flag27 = arg

            if arg then
                local repairAnim = localPlayer2.Backpack:FindFirstChild("Repair Anim")

                if repairAnim then
                    repairAnim:Destroy()
                end

                local v18 = createTool2()
                v18.Equipped:Connect(fn49)
                v18.Unequipped:Connect(fn48)

                if connection3 then
                    connection3:Disconnect()
                end

                connection3 = localPlayer2.CharacterAdded:Connect(function()
                    task.wait(1)
                    if not flag27 then
                        return
                    end
                    local repairAnim2 = localPlayer2.Backpack:FindFirstChild("Repair Anim")

                    if repairAnim2 then
                        repairAnim2:Destroy()
                    end

                    local v19 = createTool2()
                    v19.Equipped:Connect(fn49)
                    v19.Unequipped:Connect(fn48)
                end)
            else
                fn48()

                if connection3 then
                    connection3:Disconnect()
                    connection3 = nil
                end

                local repairAnim = localPlayer2.Backpack:FindFirstChild("Repair Anim")

                if repairAnim then
                    repairAnim:Destroy()
                end

                local character = localPlayer2.Character

                if character then
                    local repairAnim2 = character:FindFirstChild("Repair Anim")

                    if repairAnim2 then
                        repairAnim2:Destroy()
                    end
                end
            end
        end,
    })

    local v18 = v15:AddSection("Free Emotes (Bypass Shop)")
    local emotes = game:GetService("ReplicatedStorage"):WaitForChild("Emotes", 5)
    local tbl17 = {}
    local tbl18 = {}

    if emotes then
        for i, child in ipairs(emotes:GetChildren()) do
            if child:IsA("Folder") then
                local attribute = child:GetAttribute("animationid")

                if attribute then
                    table.insert(tbl17, child.Name)
                    tbl18[child.Name] = attribute
                end
            end
        end
    end

    table.sort(tbl17)
    local str2 = ""

    if #tbl17 > 0 then
        str2 = tbl17[1]
    end

    v18:AddDropdown({
        Title = "Select Emote",
        Options = tbl17,
        Default = str2,
        Callback = function(arg)
            str2 = arg
        end,
    })

    local v19 = nil

    local function fn50()
        if v19 then
            v19:Stop(0.3)
            v19 = nil
        end

        local remotes = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")

        if remotes then
            local emoteHandler = remotes:FindFirstChild("EmoteHandler")

            if emoteHandler then
                emoteHandler:FireServer("StopEmote")
            end
        end
    end

    v18:AddButton({
        Title = "Play Emote",
        Callback = function()
            if str2 == "" then
                return
            end
            fn50()
            local remotes = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")

            if remotes then
                local emoteHandler = remotes:FindFirstChild("EmoteHandler")

                if emoteHandler then
                    emoteHandler:FireServer(str2)
                    emoteHandler:FireServer("Play", str2)
                    emoteHandler:FireServer("PlayEmote", str2)
                end
            end

            local character = localPlayer2.Character
            if not character then
                return
            end
            local humanoid = character:FindFirstChildOfClass("Humanoid")
            if not humanoid then
                return
            end
            local animator = humanoid:FindFirstChildOfClass("Animator")
            local animator2 = animator or Instance.new("Animator", humanoid)
            local v20 = tbl18[str2]

            if v20 then
                local animation = Instance.new("Animation")
                animation.AnimationId = v20
                v19 = animator2:LoadAnimation(animation)
                v19:Play(0.3)
            end
        end,
    })

    v18:AddButton({
        Title = "Stop Emote",
        Callback = function()
            fn50()
        end,
    })

    local v20 = v15:AddSection("Avatar Changer")

    local tbl19 = {
        enabled = false,
        mode = "Template Avatar",
        templateId = nil,
        templateName = "",
        inputId = nil,
        inputName = "",
        applyConn = nil,
        currentDesc = nil,
    }

    local v21 = nil

    local tbl20 = {
        {Id = 7077243300, Label = "TV_TIKMAN"},
        {Id = 6010134024, Label = "Ninjaso02YT"},
        {Id = 1105009763, Label = "s1mple"},
        {Id = 3232392707, Label = "G0DG0MER"},
        {Id = 8673396266, Label = "spiderman"},
        {Id = 9939245108, Label = "ApiqqStoreeX8"},
        {Id = 8849874931, Label = "SnoopDogs"},
        {Id = 495215054, Label = "SnoopDog"},
        {Id = 3658593465, Label = "CFIDxMuell"},
        {Id = 8723543936, Label = "Izyy"},
        {Id = 9068204572, Label = "Cero"},
        {Id = 1922874709, Label = "StanniBunny"},
        {Id = 3853262070, Label = "S4INTRL"},
        {Id = 1718757907, Label = "1_PFT"},
        {Id = 8343523, Label = "Neko_Overlord"},
        {Id = 925872199, Label = "gamer"},
        {Id = 9758684471, Label = "Azure"},
        {Id = 776077949, Label = "DuckXander"},
        {Id = 293229095, Label = "SinisterUGC"},
        {Id = 3622565596, Label = "Bluff_006"},
        {Id = 77696047, Label = "caIIdrops"},
        {Id = 32958887, Label = "Juno"},
        {Id = 63578527, Label = "MistyPhantom"},
        {Id = 293215507, Label = "LoneWalker_L"},
        {Id = 178596165, Label = "LilDisquit"},
        {Id = 7712365803, Label = "TATA"},
        {Id = 9331384193, Label = "Ficha_NR"},
        {Id = 8898545773, Label = "Gracee"},
        {Id = 8997690084, Label = "3quinox"},
        {Id = 9273180503, Label = "Your_Miffy"},
        {Id = 425367613, Label = "QueenChroma"},
        {Id = 147302717, Label = "Hoshiko"},
        {Id = 8476353635, Label = "kify168"},
        {Id = 40397833, Label = "WILDES"},
        {Id = 75974130, Label = "TALON"},
        {Id = 510075070, Label = "Solace A.K.A Soleh"},
        {Id = 7909420830, Label = "ZAER"},
        {Id = 111233359, Label = "EA_GAMES"},
        {Id = 56602747, Label = "Stealthy"},
        {Id = 47058434, Label = "RZXTL"},
    }

    local tbl21 = {
        "Head",
        "Torso",
        "Left Arm",
        "Right Arm",
        "Left Leg",
        "Right Leg",
        "UpperTorso",
        "LowerTorso",
        "LeftUpperArm",
        "RightUpperArm",
        "LeftLowerArm",
        "RightLowerArm",
        "LeftHand",
        "RightHand",
        "LeftUpperLeg",
        "RightUpperLeg",
        "LeftLowerLeg",
        "RightLowerLeg",
        "LeftFoot",
        "RightFoot",
    }

    local function fn51(arg)
        for i, v22 in ipairs(tbl20) do
            if v22.Label == arg then
                return v22.Id
            end
        end

        return nil
    end

    local function fn52(arg, parent, arg2)
        for i, child in ipairs(parent:GetChildren()) do
            if child:IsA("Accessory") or child:IsA("Hat") or child:IsA("Shirt") or child:IsA("Pants") or child:IsA("ShirtGraphic") or child:IsA("CharacterMesh") then
                child:Destroy()
            end
        end

        for i, child in ipairs(arg:GetChildren()) do
            if not child:IsA("Accessory") and not child:IsA("Hat") then
                if child:IsA("Shirt") or child:IsA("Pants") or child:IsA("ShirtGraphic") or child:IsA("CharacterMesh") then
                    pcall(function()
                        child:Clone().Parent = parent
                    end)
                end
            else
                pcall(function()
                    local clone = child:Clone()
                    clone.Parent = parent
                    local handle = clone:FindFirstChild("Handle")
                    if not handle then
                        return
                    end
                    local accessoryWeld = handle:FindFirstChild("AccessoryWeld")

                    if accessoryWeld then
                        accessoryWeld:Destroy()
                    end

                    local name = nil

                    for i2, child2 in ipairs(handle:GetChildren()) do
                        if child2:IsA("Attachment") then
                            name = child2.Name
                            break
                        end
                        continue
                    end

                    local parent2 = nil
                    local v22 = nil

                    for i2, descendant in ipairs(parent:GetDescendants()) do
                        if descendant:IsA("Attachment") and descendant.Name == name and descendant.Parent ~= handle then
                            parent2 = descendant.Parent
                            v22 = descendant
                            break
                        end
                    end

                    if parent2 and parent2:IsA("BasePart") then
                        local weld = Instance.new("Weld")
                        weld.Name = "AccessoryWeld"
                        weld.Part0 = parent2
                        weld.Part1 = handle
                        weld.C0 = v22.CFrame
                        local v23 = handle:FindFirstChild(name)
                        local cFrame = v23 and v23.CFrame or CFrame.new()
                        weld.C1 = cFrame
                        weld.Parent = handle
                    else
                        local head = parent:FindFirstChild("Head")
                        local humanoidRootPart = head or parent:FindFirstChild("HumanoidRootPart")

                        if humanoidRootPart then
                            local weld = Instance.new("Weld")
                            weld.Name = "AccessoryWeld"
                            weld.Part0 = humanoidRootPart
                            weld.Part1 = handle
                            weld.Parent = handle
                        end
                    end
                end)
            end
        end

        if not parent:FindFirstChildOfClass("Shirt") and arg2 and arg2.Shirt and arg2.Shirt ~= 0 then
            pcall(function()
                local shirt = Instance.new("Shirt")
                shirt.ShirtTemplate = "rbxassetid://" .. tostring(arg2.Shirt)
                shirt.Parent = parent
            end)
        end

        if not parent:FindFirstChildOfClass("Pants") and arg2 and arg2.Pants and arg2.Pants ~= 0 then
            pcall(function()
                local pants = Instance.new("Pants")
                pants.PantsTemplate = "rbxassetid://" .. tostring(arg2.Pants)
                pants.Parent = parent
            end)
        end

        if arg2 and arg2.GraphicTShirt and arg2.GraphicTShirt ~= 0 and not parent:FindFirstChildOfClass("ShirtGraphic") then
            pcall(function()
                local shirtGraphic = Instance.new("ShirtGraphic")
                shirtGraphic.Graphic = "rbxassetid://" .. tostring(arg2.GraphicTShirt)
                shirtGraphic.Parent = parent
            end)
        end

        local bodyColors = arg:FindFirstChildOfClass("BodyColors")
        local bodyColors2 = parent:FindFirstChildOfClass("BodyColors")

        if bodyColors and bodyColors2 then
            bodyColors2.HeadColor3 = bodyColors.HeadColor3
            bodyColors2.TorsoColor3 = bodyColors.TorsoColor3
            bodyColors2.LeftArmColor3 = bodyColors.LeftArmColor3
            bodyColors2.RightArmColor3 = bodyColors.RightArmColor3
            bodyColors2.LeftLegColor3 = bodyColors.LeftLegColor3
            bodyColors2.RightLegColor3 = bodyColors.RightLegColor3
        end

        local head = arg:FindFirstChild("Head")
        local head2 = parent:FindFirstChild("Head")

        if head and head2 then
            local mesh = head:FindFirstChild("Mesh")
            local specialMesh = mesh or head:FindFirstChildOfClass("SpecialMesh")
            local mesh2 = head2:FindFirstChild("Mesh") or head2:FindFirstChildOfClass("SpecialMesh")

            if specialMesh then
                if not mesh2 then
                    mesh2 = Instance.new("SpecialMesh")
                    mesh2.Name = "Mesh"
                    mesh2.Parent = head2
                end

                pcall(function()
                    local meshId = specialMesh.MeshId
                    local meshId2 = meshId or ""
                    local textureId = specialMesh.TextureId
                    local textureId2 = textureId or ""

                    if meshId2:find("id=") then
                        meshId2 = "rbxassetid://" .. meshId2:match("id=(%d+)")
                    end

                    if textureId2:find("id=") then
                        textureId2 = "rbxassetid://" .. textureId2:match("id=(%d+)")
                    end

                    mesh2.MeshId = meshId2
                    mesh2.TextureId = textureId2
                    mesh2.Scale = specialMesh.Scale
                    mesh2.Offset = specialMesh.Offset
                    mesh2.MeshType = specialMesh.MeshType
                end)
            end

            local face = head:FindFirstChild("face")
            local decal = face or head:FindFirstChildOfClass("Decal")
            local face2 = head2:FindFirstChild("face") or head2:FindFirstChildOfClass("Decal")

            if decal then
                if face2 then
                    local texture = decal.Texture or ""

                    if texture:find("id=") then
                        texture = "rbxassetid://" .. texture:match("id=(%d+)")
                    end

                    pcall(function()
                        face2.Texture = texture
                    end)
                else
                    decal:Clone().Parent = head2
                end
            elseif face2 then
                face2:Destroy()
            end

            pcall(function()
                head2.Color = head.Color
                head2.Transparency = head.Transparency
            end)
        end

        for i, v22 in ipairs(tbl21) do
            local v23 = arg:FindFirstChild(v22)
            local v24 = parent:FindFirstChild(v22)

            if v23 and v24 then
                pcall(function()
                    v24.Color = v23.Color
                end)

                local surfaceAppearance = v23:FindFirstChildOfClass("SurfaceAppearance")
                local surfaceAppearance2 = v24:FindFirstChildOfClass("SurfaceAppearance")

                if surfaceAppearance then
                    if not surfaceAppearance2 then
                        surfaceAppearance2 = Instance.new("SurfaceAppearance")
                        surfaceAppearance2.Parent = v24
                    end

                    pcall(function()
                        surfaceAppearance2.ColorMap = surfaceAppearance.ColorMap
                        surfaceAppearance2.NormalMap = surfaceAppearance.NormalMap
                        surfaceAppearance2.RoughnessMap = surfaceAppearance.RoughnessMap
                        surfaceAppearance2.MetalnessMap = surfaceAppearance.MetalnessMap
                    end)
                elseif surfaceAppearance2 then
                    surfaceAppearance2:Destroy()
                end
            end
        end
    end

    local function fn53(arg, arg2)
        local v22 = nil
        if not pcall(function()
            v22 = Players:CreateHumanoidModelFromDescription(arg, Enum.HumanoidRigType.R6)
        end) or not v22 then
            return false
        end

        pcall(function()
            v22.Parent = workspace

            if v22.PrimaryPart then
                v22:SetPrimaryPartCFrame(CFrame.new(0, 50000, 0))
            end
        end)

        task.wait(3)

        local ok = pcall(function()
            fn52(v22, arg2, arg)
            local humanoid = arg2:FindFirstChildOfClass("Humanoid")

            if humanoid then
                pcall(function()
                    humanoid.BodyDepthScale.Value = arg.DepthScale
                    humanoid.BodyHeightScale.Value = arg.HeightScale
                    humanoid.BodyWidthScale.Value = arg.WidthScale
                    humanoid.HeadScale.Value = arg.HeadScale
                end)
            end
        end)

        pcall(function()
            v22:Destroy()
        end)

        return ok
    end

    local function fn54(arg)
        local character = localPlayer.Character
        if not character then
            return false
        end

        local ok, currentDesc = pcall(function()
            return Players:GetHumanoidDescriptionFromUserId(arg)
        end)

        if not ok or not currentDesc then
            return false
        end
        local v22 = fn53(currentDesc, character)

        if v22 then
            tbl19.currentDesc = currentDesc
        end

        return v22
    end

    local function fn55()
        local character = localPlayer.Character
        if not character then
            return
        end
        local v22 = v21
        local v23 = v22

        if not v22 then
            local ok, result = pcall(function()
                return Players:GetHumanoidDescriptionFromUserId(localPlayer.UserId)
            end)

            if not ok or not result then
                return
            end
            v23 = result
        end

        fn53(v23, character)
        tbl19.currentDesc = nil
    end

    local function fn56(arg, arg2)
        local makeNotify = lib.MakeNotify
        local tbl22 = {Title = "Avatar Changer", Description = arg}
        local color9 = arg2 or Color3.fromRGB(100, 200, 255)
        tbl22.Color = color9
        tbl22.Delay = 2
        makeNotify(lib, tbl22)
    end

    local function fn57()
        local templateId = tbl19.mode == "Template Avatar" and tbl19.templateId or tbl19.inputId
        local templateName = tbl19.mode == "Template Avatar" and tbl19.templateName or tbl19.inputName
        return templateId, templateName
    end

    local function fn58(arg, berhasilApply)
        if not arg then
            return fn56("Pilih avatar/username dulu!", Color3.fromRGB(255, 100, 100))
        end

        task.spawn(function()
            if not v21 then
                local ok, result = pcall(function()
                    return Players:GetHumanoidDescriptionFromUserId(localPlayer.UserId)
                end)

                if ok and result then
                    v21 = result
                end
            end

            if fn54(arg) then
                fn56("Berhasil apply: " .. berhasilApply)
            else
                fn56("Gagal apply avatar!", Color3.fromRGB(255, 100, 100))
            end
        end)
    end

    v20:AddDropdown({
        Title = "Select Mode",
        Options = {"Template Avatar", "Input Username"},
        Default = "Template Avatar",
        Callback = function(mode)
            tbl19.mode = mode
        end,
    })

    v20:AddDropdown({
        Title = "Select Avatar",
        Options = (function()
            local tbl22 = {}

            for i, v22 in ipairs(tbl20) do
                table.insert(tbl22, v22.Label)
            end

            return tbl22
        end)(),
        Callback = function(templateName)
            tbl19.templateId = fn51(templateName)
            tbl19.templateName = templateName

            if tbl19.enabled and tbl19.mode == "Template Avatar" then
                fn58(tbl19.templateId, templateName)
            end
        end,
    })

    v20:AddInput({
        Title = "Input Username",
        Default = "",
        Callback = function(inputName)
            if not inputName or inputName == "" then
                return
            end

            task.spawn(function()
                local ok, inputId = pcall(function()
                    return Players:GetUserIdFromNameAsync(inputName)
                end)

                if ok and inputId then
                    tbl19.inputId = inputId
                    tbl19.inputName = inputName

                    if tbl19.enabled and tbl19.mode == "Input Username" then
                        fn58(inputId, inputName)
                    else
                        fn56("Avatar " .. inputName .. " dipilih! (Aktifkan toggle)")
                    end
                else
                    fn56("Username tidak ditemukan!", Color3.fromRGB(255, 100, 100))
                end
            end)
        end,
    })

    v20:AddToggle({
        Title = "Enable Avatar Changer",
        Default = false,
        NoSave = true,
        Callback = function(enabled)
            tbl19.enabled = enabled

            if tbl19.applyConn then
                tbl19.applyConn:Disconnect()
                tbl19.applyConn = nil
            end

            if not enabled then
                task.spawn(function()
                    fn55()
                    fn56("Avatar dikembalikan ke asli.")
                end)

                return
            end

            local v22, v23 = fn57()

            if v22 then
                fn58(v22, v23)
            else
                fn56("Pilih avatar/username terlebih dahulu!", Color3.fromRGB(255, 100, 100))
            end

            tbl19.applyConn = localPlayer.CharacterAdded:Connect(function(character)
                local v24 = fn57()
                if not tbl19.enabled or not v24 then
                    return
                end
                task.wait(2)

                local ok, result = pcall(function()
                    return Players:GetHumanoidDescriptionFromUserId(v24)
                end)

                if ok and result then
                    fn53(result, character)
                end
            end)
        end,
    })

    v20:AddButton({
        Title = "Apply Now",
        Callback = function()
            local v22, v23 = fn57()
            fn58(v22, v23)
        end,
    })

    v20:AddButton({
        Title = "Reset to Original",
        Callback = function()
            tbl19.enabled = false

            if tbl19.applyConn then
                tbl19.applyConn:Disconnect()
                tbl19.applyConn = nil
            end

            task.spawn(function()
                fn55()
                fn56("Avatar dikembalikan ke asli.")
            end)
        end,
    })

    task.wait()
end

local v2 = v:AddTab({Name = "Settings", Icon = "settings"})

local function fn2(arg)
    local attributes = arg:GetAttributes()
    local flag = true

    if attributes.AllowKiller == false then
        flag = false
    end

    for k, attribute in pairs(attributes) do
        local v3 = string.lower(k)

        if v3:find("killer") then
            if v3:find("disable") and attribute == true then
                flag = false
            end

            if (v3:find("pref") or v3:find("toggle") or v3:find("enable")) and attribute == false then
                flag = false
            end
        end
    end

    local value = nil

    for k, attribute in pairs(attributes) do
        local v3 = string.lower(k)
        if (v3:find("chance") or v3:find("killerprob")) and type(attribute) == "number" then
            value = attribute
            break
        end
    end

    if not value then
        local leaderstats = arg:FindFirstChild("leaderstats")

        if leaderstats then
            for i, child in ipairs(leaderstats:GetChildren()) do
                if (child:IsA("IntValue") or child:IsA("NumberValue")) and string.lower(child.Name):find("chance") then
                    value = child.Value
                    break
                end
            end
        end
    end

    if not value then
        for i, child in ipairs(arg:GetChildren()) do
            if child:IsA("IntValue") or child:IsA("NumberValue") then
                local v3 = string.lower(child.Name)
                if not v3:find("chance") and not v3:find("killerprob") then
                    continue
                end
                value = child.Value
                break
            end

            continue
        end
    end

    return value, flag
end

local flag = false
local thread = nil

local function fn3(arg, arg2, arg3)
    local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
    if not playerGui then
        return
    end
    local vdPredictKillerIndicator = playerGui:FindFirstChild("VDPredictKillerIndicator")

    if arg and flag then
        if not vdPredictKillerIndicator then
            vdPredictKillerIndicator = Instance.new("ScreenGui")
            vdPredictKillerIndicator.Name = "VDPredictKillerIndicator"
            vdPredictKillerIndicator.ResetOnSpawn = false
            vdPredictKillerIndicator.DisplayOrder = 999999
            vdPredictKillerIndicator.IgnoreGuiInset = true
            vdPredictKillerIndicator.Parent = playerGui
            local frame = Instance.new("Frame")
            frame.Name = "Container"
            frame.Size = UDim2.new(0, 0, 0, 26)
            frame.Position = UDim2.new(0.5, 180, 0, 50)
            frame.AnchorPoint = Vector2.new(0.5, 0)
            frame.AutomaticSize = Enum.AutomaticSize.X
            frame.BackgroundColor3 = Color3.fromRGB(20, 5, 5)
            frame.BackgroundTransparency = 0.6
            frame.BorderSizePixel = 0
            frame.Parent = vdPredictKillerIndicator
            Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)
            local uiStroke = Instance.new("UIStroke")
            uiStroke.Color = Color3.fromRGB(255, 40, 40)
            uiStroke.Thickness = 1
            uiStroke.Parent = frame
            local uiGradient = Instance.new("UIGradient")

            uiGradient.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 50, 50)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 0, 0)),
            })

            uiGradient.Rotation = 90
            uiGradient.Parent = uiStroke
            local uiGradient2 = Instance.new("UIGradient")

            uiGradient2.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 10, 10)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 0, 0)),
            })

            uiGradient2.Rotation = 90
            uiGradient2.Parent = frame
            local uiListLayout = Instance.new("UIListLayout")
            uiListLayout.FillDirection = Enum.FillDirection.Horizontal
            uiListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
            uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
            uiListLayout.Padding = UDim.new(0, 8)
            uiListLayout.Parent = frame
            local uiPadding = Instance.new("UIPadding")
            uiPadding.PaddingLeft = UDim.new(0, 10)
            uiPadding.PaddingRight = UDim.new(0, 14)
            uiPadding.Parent = frame
            local imageLabel = Instance.new("ImageLabel")
            imageLabel.Name = "Icon"
            imageLabel.Size = UDim2.new(0, 18, 0, 18)
            imageLabel.BackgroundTransparency = 1
            imageLabel.Image = "rbxassetid://83745311364899"
            imageLabel.LayoutOrder = 1
            imageLabel.Parent = frame
            local textLabel = Instance.new("TextLabel")
            textLabel.Name = "Label"
            textLabel.Size = UDim2.new(0, 0, 1, 0)
            textLabel.AutomaticSize = Enum.AutomaticSize.X
            textLabel.BackgroundTransparency = 1
            textLabel.Font = Enum.Font.GothamBold
            textLabel.TextSize = 12
            textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            textLabel.RichText = true
            textLabel.Text = ""
            textLabel.LayoutOrder = 2
            textLabel.Parent = frame
            local RunService2 = game:GetService("RunService")

            if _G.PredictKillerPosConn then
                _G.PredictKillerPosConn:Disconnect()
            end

            _G.PredictKillerPosConn = RunService2.RenderStepped:Connect(function()
                if frame and frame.Parent then
                    local localPlayer2 = game:GetService("Players").LocalPlayer
                    local team = localPlayer2.Team
                    local name = team and localPlayer2.Team.Name or ""

                    if name ~= "Survivors" and name ~= "Killer" and name ~= "Murderer" then
                        vdPredictKillerIndicator.Enabled = true
                        local playerGui2 = localPlayer2 and localPlayer2:FindFirstChild("PlayerGui")
                        local username = nil

                        if playerGui2 then
                            for i, v3 in ipairs({"Spectator", "Spectator-mob", "Survivor", "Survivor-mob"}) do
                                local v4 = playerGui2:FindFirstChild(v3)
                                if v4 and v4:FindFirstChild("Info") and v4.Info:FindFirstChild("Your") and v4.Info.Your:FindFirstChild("Username") then
                                    username = v4.Info.Your.Username
                                    break
                                end
                            end
                        end

                        if username and username.AbsoluteSize.Y > 0 and username.Visible then
                            local absolutePosition = username.AbsolutePosition
                            local absoluteSize = username.AbsoluteSize
                            local guiInset = game:GetService("GuiService"):GetGuiInset()
                            frame.AnchorPoint = Vector2.new(0.5, 0)
                            frame.Position = UDim2.new(0, absolutePosition.X + absoluteSize.X / 2, 0, absolutePosition.Y + absoluteSize.Y + 2 + guiInset.Y)
                        else
                            frame.AnchorPoint = Vector2.new(0.5, 0)
                            frame.Position = UDim2.new(0.5, 180, 0, 50)
                        end

                        return
                    end

                    vdPredictKillerIndicator.Enabled = false
                    return
                end

                if _G.PredictKillerPosConn then
                    _G.PredictKillerPosConn:Disconnect()
                    _G.PredictKillerPosConn = nil
                end
            end)
        end

        local container = vdPredictKillerIndicator:FindFirstChild("Container")

        if container then
            local label = container:FindFirstChild("Label")

            if label then
                if arg2 then
                    label.Text = "<b>" .. arg2 .. " (" .. tostring(arg3) .. "%)</b>"
                else
                    label.Text = "<b>Scanning...</b>"
                end
            end
        end

        return
    end

    if vdPredictKillerIndicator then
        vdPredictKillerIndicator:Destroy()
    end
end

local function fn4()
    local n = -1
    local str = "Unknown"
    local n2 = -1
    local str2 = "Unknown"

    for i, player in ipairs(Players:GetPlayers()) do
        local v3, v4 = fn2(player)

        if v3 then
            local displayName = player.DisplayName

            if player == localPlayer and _G.LynxSpoofEnabled and _G.LynxSpoofName and _G.LynxSpoofName ~= "" then
                displayName = _G.LynxSpoofName
            end

            if n2 < v3 then
                n2 = v3
                str2 = displayName
            end

            if v4 and n < v3 then
                n = v3
                str = displayName
            end
        end
    end

    if str == "Unknown" then
        if str2 == "Unknown" then
            fn3(true, "Unknown", 0)
        else
            fn3(true, str2, n2)
        end
    else
        fn3(true, str, n)
    end
end

v2:AddSection("Killer prediction"):AddToggle({
    Title = "Predict Killer",
    Default = false,
    Callback = function(arg)
        flag = arg

        if thread then
            pcall(task.cancel, thread)
            thread = nil
        end

        if arg then
            fn3(true, nil, nil)

            thread = task.spawn(function()
                while flag do
                    local team = localPlayer.Team
                    local name = team and localPlayer.Team.Name or ""

                    if name ~= "Lobby" and name ~= "Menu" then
                        fn4()
                    else
                        fn4()
                    end

                    task.wait(1.5)
                end
            end)
        else
            fn3(false)
        end
    end,
})

local walkSpeed = 20
local v3 = nil
local tbl = {}
local connection = nil
local connection2 = nil
local v4 = nil
local connection3 = nil
local flag2 = false
local flag3 = false
local flag4 = false
local v5 = v2:AddSection("Player Utility")

v5:AddInput({
    Title = "Speed Value",
    Default = "20",
    Callback = function(arg)
        local num = tonumber(arg)

        if num then
            walkSpeed = num
        end
    end,
})

local function fn5(arg)
    if connection3 then
        connection3:Disconnect()
        connection3 = nil
    end

    if not flag2 then
        return
    end

    if not arg then
        return
    end
    local humanoid = arg:FindFirstChildOfClass("Humanoid") or arg:WaitForChild("Humanoid", 10)
    if not humanoid then
        return
    end
    task.wait(0.5)
    if not flag2 then
        return
    end

    connection3 = humanoid:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
        if not flag2 then
            return
        end
        local character = localPlayer.Character
        if not character then
            return
        end

        if character:GetAttribute("IsCarried") then
            return
        end

        if character:GetAttribute("IsHooked") then
            return
        end

        if character:GetAttribute("IsStunned") then
            return
        end

        if character:GetAttribute("Immobile") then
            return
        end

        if character:GetAttribute("MovementLocked") then
            return
        end

        if humanoid.WalkSpeed == 0 then
            return
        end

        pcall(function()
            humanoid.WalkSpeed = walkSpeed
        end)
    end)

    pcall(function()
        humanoid.WalkSpeed = walkSpeed
    end)
end

v5:AddToggle({
    Title = "Enable Run Speed",
    Default = false,
    Callback = function(arg)
        flag2 = arg

        if connection3 then
            connection3:Disconnect()
            connection3 = nil
        end

        if v4 then
            pcall(task.cancel, v4)
            v4 = nil
        end

        if arg then
            fn5(localPlayer.Character)
        else
            local character = localPlayer.Character
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")

            if humanoid then
                pcall(function()
                    local v6 = v3
                    local walkSpeed2 = v6 or 10
                    humanoid.WalkSpeed = walkSpeed2
                end)
            end

            v3 = nil
        end
    end,
})

local tbl2 = {
    "HumanoidRootPart",
    "Head",
    "Torso",
    "UpperTorso",
    "LowerTorso",
    "LeftLeg",
    "RightLeg",
    "LeftUpperLeg",
    "RightUpperLeg",
    "LeftLowerLeg",
    "RightLowerLeg",
    "LeftFoot",
    "RightFoot",
    "LeftUpperArm",
    "RightUpperArm",
    "LeftLowerArm",
    "RightLowerArm",
    "LeftHand",
    "RightHand",
}

local function fn6()
    if connection then
        connection:Disconnect()
        connection = nil
    end

    local character = localPlayer.Character
    if not character then
        return
    end
    tbl = {}

    for k, v6 in character:GetDescendants() do
        if v6:IsA("BasePart") then
            tbl[v6] = v6.CanCollide
            v6.CanCollide = false
        end
    end

    connection = RunService.Stepped:Connect(function()
        local character2 = localPlayer.Character
        if not character2 then
            return
        end

        if character2:GetAttribute("IsCarried") then
            return
        end

        if character2:GetAttribute("IsHooked") then
            return
        end

        if character2:GetAttribute("IsStunned") then
            return
        end

        for i, v6 in ipairs(tbl2) do
            local v7 = character2:FindFirstChild(v6)

            if v7 and v7.CanCollide then
                v7.CanCollide = false
            end
        end
    end)
end

v5:AddToggle({
    Title = "No Clip",
    Default = false,
    Callback = function(arg)
        flag3 = arg

        if arg then
            fn6()
        else
            if connection then
                connection:Disconnect()
                connection = nil
            end

            local character = localPlayer.Character

            if character and next(tbl) then
                for k, v6 in character:GetDescendants() do
                    if v6:IsA("BasePart") then
                        local v7 = tbl[v6]

                        if v7 ~= nil then
                            v6.CanCollide = v7
                        end
                    end
                end
            end

            tbl = {}
        end
    end,
})

local function fn7()
    if connection2 then
        connection2:Disconnect()
        connection2 = nil
    end

    local character = localPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")

    if humanoid then
        humanoid.AutoRotate = false
    end

    connection2 = RunService.RenderStepped:Connect(function()
        local character2 = localPlayer.Character
        if not character2 then
            return
        end

        if character2:GetAttribute("IsCarried") then
            return
        end

        if character2:GetAttribute("IsHooked") then
            return
        end

        if character2:GetAttribute("IsStunned") then
            return
        end
        local humanoidRootPart = character2:FindFirstChild("HumanoidRootPart")
        if not humanoidRootPart then
            return
        end
        local humanoid2 = character2:FindFirstChildOfClass("Humanoid")

        if humanoid2 and humanoid2.AutoRotate then
            humanoid2.AutoRotate = false
        end

        local lookVector = Workspace.CurrentCamera.CFrame.LookVector
        local vector = Vector3.new(lookVector.X, 0, lookVector.Z)

        if vector.Magnitude > 0.001 then
            humanoidRootPart.CFrame = CFrame.lookAt(humanoidRootPart.Position, humanoidRootPart.Position + vector.Unit)
        end
    end)
end

v5:AddToggle({
    Title = "Moonwalk (Body Follows Camera)",
    Default = false,
    Callback = function(arg)
        flag4 = arg

        if connection2 then
            connection2:Disconnect()
            connection2 = nil
        end

        if not arg then
            local character = localPlayer.Character
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")

            if humanoid then
                humanoid.AutoRotate = true
            end

            return
        end

        fn7()
    end,
})

localPlayer.CharacterAdded:Connect(function(character)
    v3 = nil
    tbl = {}

    if connection then
        connection:Disconnect()
        connection = nil
    end

    if connection2 then
        connection2:Disconnect()
        connection2 = nil
    end

    if connection3 then
        connection3:Disconnect()
        connection3 = nil
    end

    if v4 then
        pcall(task.cancel, v4)
        v4 = nil
    end

    character:WaitForChild("HumanoidRootPart", 10)
    character:WaitForChild("Humanoid", 10)
    character:WaitForChild("CheckInterractable", 15)
    task.wait(0.5)

    if flag2 then
        fn5(character)
    end

    if flag3 then
        fn6()
    end

    if flag4 then
        fn7()
    end
end)

local connection4 = nil
local flag5 = false
local flag6 = false

v5:AddToggle({
    Title = "Always Run (PC)",
    Default = false,
    Callback = function(arg)
        flag5 = arg
        local VirtualInputManager = game:GetService("VirtualInputManager")

        if connection4 then
            connection4:Disconnect()
            connection4 = nil
        end

        if arg then
            connection4 = RunService.Heartbeat:Connect(function()
                local character = localPlayer.Character
                local humanoid = character and character:FindFirstChildOfClass("Humanoid")

                if humanoid and humanoid.MoveDirection.Magnitude > 0 then
                    if not flag6 then
                        flag6 = true
                        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.LeftShift, false, game)
                    end
                elseif flag6 then
                    flag6 = false
                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.LeftShift, false, game)
                end
            end)
        elseif flag6 then
            flag6 = false
            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.LeftShift, false, game)
        end
    end,
})

local cameraMaxZoomDistance = localPlayer.CameraMaxZoomDistance
local flag7 = false
local connection5 = nil

v5:AddToggle({
    Title = "Unlimited Zoom",
    Default = false,
    Callback = function(arg)
        flag7 = arg

        if connection5 then
            connection5:Disconnect()
            connection5 = nil
        end

        if arg then
            connection5 = RunService.Heartbeat:Connect(function()
                if not flag7 then
                    return
                end
                local team = localPlayer.Team
                local str = team and string.lower(localPlayer.Team.Name) or ""
                local flag8 = str == "survivors" or str == "survivor" or str == "spectator" or str == "lobby"

                if flag8 and localPlayer.CameraMaxZoomDistance ~= 500 then
                    localPlayer.CameraMaxZoomDistance = 500
                end
            end)
        else
            local team = localPlayer.Team
            local str = team and string.lower(localPlayer.Team.Name) or ""
            local flag8 = str == "survivors" or str == "survivor" or str == "spectator" or str == "lobby"

            if flag8 then
                localPlayer.CameraMaxZoomDistance = cameraMaxZoomDistance
            end
        end
    end,
})

local flag8 = false
local flag9 = false
local connection6 = nil
local connection7 = nil
local connection8 = nil

local function fn8()
    if not flag8 then
        return
    end
    Lighting.Brightness = 2
    Lighting.ClockTime = 14
    Lighting.Ambient = Color3.fromRGB(255, 255, 255)
end

local function fn9()
    if not flag9 then
        return
    end
    local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")

    if atmosphere then
        atmosphere.Density = 0
    end
end

local fn10

fn10 = function()
    if connection7 then
        connection7:Disconnect()
        connection7 = nil
    end

    if connection8 then
        connection8:Disconnect()
        connection8 = nil
    end

    if not flag9 then
        return
    end
    local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")

    if atmosphere then
        connection7 = atmosphere:GetPropertyChangedSignal("Density"):Connect(function()
            if flag9 and atmosphere.Density ~= 0 then
                atmosphere.Density = 0
            end
        end)
    else
        connection8 = Lighting.ChildAdded:Connect(function(child)
            if child:IsA("Atmosphere") then
                connection8:Disconnect()
                connection8 = nil
                fn9()
                fn10()
            end
        end)
    end
end

local function fn11()
    task.wait(0.5)
    fn8()
    fn9()
    fn10()
end

localPlayer.CharacterAdded:Connect(fn11)

if localPlayer.Character then
    task.spawn(fn11)
end

local Visuals = v2:AddSection("Visuals")

Visuals:AddToggle({
    Title = "Full Bright",
    Default = false,
    Callback = function(arg)
        flag8 = arg

        if connection6 then
            connection6:Disconnect()
            connection6 = nil
        end

        if arg then
            fn8()

            connection6 = Lighting:GetPropertyChangedSignal("Brightness"):Connect(function()
                if flag8 and Lighting.Brightness ~= 2 then
                    fn8()
                end
            end)
        else
            Lighting.Brightness = 1
            Lighting.ClockTime = 12
            Lighting.Ambient = Color3.fromRGB(128, 128, 128)
        end
    end,
})

Visuals:AddToggle({
    Title = "No Fog",
    Default = false,
    Callback = function(arg)
        flag9 = arg

        if arg then
            fn9()
            fn10()
        else
            if connection7 then
                connection7:Disconnect()
                connection7 = nil
            end

            if connection8 then
                connection8:Disconnect()
                connection8 = nil
            end

            local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")

            if atmosphere then
                atmosphere.Density = 0.5
            end
        end
    end,
})

local Performance = v2:AddSection("Performance")
local connection9 = nil

Performance:AddToggle({
    Title = "Disable Particles",
    Default = false,
    Callback = function(arg)
        if connection9 then
            connection9:Disconnect()
            connection9 = nil
        end

        local function fn12()
            for i, descendant in ipairs(Workspace:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") or descendant:IsA("Beam") then
                    descendant.Enabled = false
                end
            end
        end

        if arg then
            fn12()

            connection9 = Workspace.DescendantAdded:Connect(function(descendant)
                if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") or descendant:IsA("Beam") then
                    descendant.Enabled = false
                end
            end)
        end
    end,
})

Performance:AddToggle({
    Title = "Lower Graphics",
    Default = false,
    Callback = function(arg)
        pcall(function()
            local rendering = settings().Rendering
            local level01 = arg and Enum.QualityLevel.Level01 or Enum.QualityLevel.Automatic
            rendering.QualityLevel = level01
        end)
    end,
})

local connection10 = nil

Performance:AddToggle({
    Title = "Disable Shadows",
    Default = false,
    Callback = function(arg)
        if connection10 then
            connection10:Disconnect()
            connection10 = nil
        end

        local globalShadows

        if arg then
            globalShadows = false
        else
            globalShadows = true
        end

        Lighting.GlobalShadows = globalShadows

        if arg then
            connection10 = localPlayer.CharacterAdded:Connect(function()
                task.wait(0.5)
                Lighting.GlobalShadows = false
            end)
        end
    end,
})

local flag10 = false
local n = 60

Performance:AddToggle({
    Title = "FPS Unlocker",
    Default = false,
    Callback = function(arg)
        flag10 = arg
        if not setfpscap then
            fn("FPS Cap", "setfpscap not supported on this executor")
            return
        end

        if arg then
            setfpscap(n)
            fn("FPS Cap", "FPS capped to " .. n)
        else
            setfpscap(0)
            fn("FPS Cap", "FPS cap removed (using default ingame)")
        end
    end,
})

Performance:AddDropdown({
    Title = "FPS Cap Value",
    Default = "60",
    Options = {
        "60",
        "90",
        "120",
        "144",
        "165",
        "180",
        "240",
    },
    Callback = function(arg)
        local num = tonumber(arg)
        if not num then
            return
        end
        n = num

        if flag10 and setfpscap then
            setfpscap(num)
            fn("FPS Cap", "FPS capped to " .. num)
        end
    end,
})

local connection11 = nil
local connection12 = nil

Performance:AddToggle({
    Title = "FPS Counter",
    Default = false,
    Callback = function(arg)
        local vdFps = localPlayer.PlayerGui:FindFirstChild("VD_FPS")

        if vdFps then
            vdFps:Destroy()
        end

        if connection11 then
            connection11:Disconnect()
            connection11 = nil
        end

        if connection12 then
            connection12:Disconnect()
            connection12 = nil
        end

        if not arg then
            return
        end

        local tbl3 = {
            Good = Color3.fromRGB(80, 255, 140),
            Warn = Color3.fromRGB(255, 220, 90),
            Bad = Color3.fromRGB(255, 90, 90),
        }

        local function fn12()
            local vdFps2 = localPlayer.PlayerGui:FindFirstChild("VD_FPS")

            if vdFps2 then
                vdFps2:Destroy()
            end

            local screenGui = Instance.new("ScreenGui")
            screenGui.Name = "VD_FPS"
            screenGui.ResetOnSpawn = false
            screenGui.DisplayOrder = 999999
            screenGui.IgnoreGuiInset = true
            screenGui.Parent = localPlayer.PlayerGui
            local frame = Instance.new("Frame")
            frame.Size = UDim2.new(0, 0, 0, 30)
            frame.Position = UDim2.new(0.5, 0, 0, 14)
            frame.AnchorPoint = Vector2.new(0.5, 0)
            frame.AutomaticSize = Enum.AutomaticSize.X
            frame.BackgroundColor3 = Color3.fromRGB(18, 8, 2)
            frame.BackgroundTransparency = 0.45
            frame.BorderSizePixel = 0
            frame.Parent = screenGui
            Instance.new("UICorner", frame).CornerRadius = UDim.new(1, 0)
            local uiGradient = Instance.new("UIGradient")

            uiGradient.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(8, 4, 1)),
                ColorSequenceKeypoint.new(0.25, Color3.fromRGB(30, 12, 2)),
                ColorSequenceKeypoint.new(0.5, Color3.fromRGB(70, 28, 4)),
                ColorSequenceKeypoint.new(0.75, Color3.fromRGB(30, 12, 2)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 4, 1)),
            })

            uiGradient.Rotation = 0
            uiGradient.Parent = frame
            local uiPadding = Instance.new("UIPadding")
            uiPadding.PaddingLeft = UDim.new(0, 14)
            uiPadding.PaddingRight = UDim.new(0, 14)
            uiPadding.PaddingTop = UDim.new(0, 0)
            uiPadding.PaddingBottom = UDim.new(0, 0)
            uiPadding.Parent = frame
            local frame2 = Instance.new("Frame")
            frame2.Size = UDim2.new(0.7, 0, 0, 1)
            frame2.Position = UDim2.new(0.15, 0, 0, 1)
            frame2.BackgroundColor3 = Color3.fromRGB(255, 160, 60)
            frame2.BackgroundTransparency = 0.5
            frame2.BorderSizePixel = 0
            frame2.Parent = frame
            Instance.new("UICorner", frame2).CornerRadius = UDim.new(1, 0)
            local uiGradient2 = Instance.new("UIGradient")

            uiGradient2.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.2, 0.3),
                NumberSequenceKeypoint.new(0.5, 0.2),
                NumberSequenceKeypoint.new(0.8, 0.3),
                NumberSequenceKeypoint.new(1, 1),
            })

            uiGradient2.Parent = frame2
            local textLabel = Instance.new("TextLabel")
            textLabel.Size = UDim2.new(0, 0, 1, 0)
            textLabel.AutomaticSize = Enum.AutomaticSize.X
            textLabel.BackgroundTransparency = 1
            textLabel.Text = "<b>P</b>"
            textLabel.TextColor3 = Color3.fromRGB(210, 150, 80)
            textLabel.TextSize = 11
            textLabel.Font = Enum.Font.GothamBold
            textLabel.TextXAlignment = Enum.TextXAlignment.Center
            textLabel.RichText = true
            textLabel.Parent = frame

            local tbl4 = {
                active = false,
                input = nil,
                startPos = nil,
                startCont = nil,
                changedConn = nil,
            }

            frame.InputBegan:Connect(function(input)
                if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end
                tbl4.active = true
                tbl4.startPos = input.Position
                tbl4.startCont = frame.Position

                if tbl4.changedConn then
                    tbl4.changedConn:Disconnect()
                end

                tbl4.changedConn = input.Changed:Connect(function()
                    if input.UserInputState == Enum.UserInputState.End then
                        tbl4.active = false

                        if tbl4.changedConn then
                            tbl4.changedConn:Disconnect()
                            tbl4.changedConn = nil
                        end
                    end
                end)
            end)

            frame.InputChanged:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                    tbl4.input = input
                end
            end)

            UserInputService.InputChanged:Connect(function(input)
                if input == tbl4.input and tbl4.active then
                    local n2 = input.Position - tbl4.startPos
                    frame.Position = UDim2.new(tbl4.startCont.X.Scale, tbl4.startCont.X.Offset + n2.X, tbl4.startCont.Y.Scale, tbl4.startCont.Y.Offset + n2.Y)
                end
            end)

            return frame, textLabel
        end

        local v6, v7 = fn12()
        local v8 = v6
        local v9 = v7

        connection12 = localPlayer.CharacterAdded:Connect(function()
            task.wait(1)

            if not localPlayer.PlayerGui:FindFirstChild("VD_FPS") then
                local v10, v11 = fn12()
                v8 = v10
                v9 = v11
            end
        end)

        local function fn13(arg2, arg3, arg4, arg5)
            local good = arg5 and (arg3 <= arg2 and tbl3.Good or arg4 <= arg2 and tbl3.Warn or tbl3.Bad) or (arg2 <= arg3 and tbl3.Good or arg2 <= arg4 and tbl3.Warn or tbl3.Bad)
            return string.format("<font color=\"rgb(%d,%d,%d)\">", math.floor(good.R * 255), math.floor(good.G * 255), math.floor(good.B * 255))
        end

        local n2 = 0
        local n3 = 0
        local n4 = 0
        local n5 = 0
        local n6 = 0

        connection11 = RunService.Heartbeat:Connect(function(deltaTime)
            if not v8 or not v8.Parent then
                return
            end
            n2 = n2 + 1
            n3 = n3 + deltaTime
            local now = tick()

            if now - n6 >= 2 then
                pcall(function()
                    n5 = math.floor(localPlayer:GetNetworkPing() * 1000)
                end)

                n6 = now
            end

            if now - n4 < 0.5 then
                return
            end
            n4 = now
            local n7 = n3 > 0 and math.floor(n2 / n3) or 0
            n2 = 0
            n3 = 0
            local text = string.format("%s%d fps</font>%s%s%d ms</font>", fn13(n7, 50, 30, true), n7, "<font color=\"rgb(90,40,10)\"> · </font>", fn13(n5, 50, 100, false), n5)
            v9.Text = text
        end)
    end,
})

local Server = v2:AddSection("Server")

Server:AddButton({
    Title = "Rejoin Server",
    Callback = function()
        pcall(function()
            game:GetService("TeleportService"):Teleport(game.PlaceId, localPlayer)
        end)
    end,
})

Server:AddButton({
    Title = "Serverhop (Find Small Server)",
    Callback = function()
        local TeleportService = game:GetService("TeleportService")
        local HttpService_ = game:GetService("HttpService")
        local placeId = game.PlaceId
        local jobId = game.JobId
        fn("Serverhop", "Finding a safe small server... (Don't move)")

        task.spawn(function()
            local id = nil
            local nextPageCursor = nil
            local ok, result, v6, ok2, result2

            repeat
                ok, result = pcall(function()
                    local format = string.format
                    local v7 = nextPageCursor
                    local str = v7 and "&cursor=" .. nextPageCursor or ""
                    local v8 = format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100%s", placeId, str)
                    return HttpService_:JSONDecode(game:HttpGet(v8))
                end)

                v6 = result

                if not ok or type(result) ~= "table" or not result.data then
                    ok2, result2 = pcall(function()
                        local format = string.format
                        local v7 = nextPageCursor
                        local str = v7 and "&cursor=" .. nextPageCursor or ""
                        local v8 = format("https://games.roproxy.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100%s", placeId, str)
                        return HttpService_:JSONDecode(game:HttpGet(v8))
                    end)

                    v6 = result2
                    if not ok2 or type(result2) ~= "table" or not result2.data then
                        break
                    end
                end

                for i, v7 in ipairs(v6.data) do
                    if v7.id ~= jobId and v7.playing > 0 and v7.playing < v7.maxPlayers then
                        id = v7.id
                        break
                    end
                end

                nextPageCursor = v6.nextPageCursor
            until id or not nextPageCursor

            pcall(function()
                if id then
                    fn("Serverhop", "Small server found! Teleporting...")
                    task.wait(1)
                    TeleportService:TeleportToPlaceInstance(placeId, id, localPlayer)
                else
                    fn("Serverhop", "Failed to find a small server, joining a random server...")
                    task.wait(1)
                    TeleportService:Teleport(placeId, localPlayer)
                end
            end)
        end)
    end,
})

local v6 = v2:AddSection("Hide Stats (Spoof)")
local flag11 = false
_G.spoofAvatarEnabled = false
_G.spoofAvatarId = "rbxassetid://104332967321169"
local name = localPlayer.Name

local function fn12(arg, arg2)
    local leaderstats = localPlayer:FindFirstChild("leaderstats")

    if leaderstats then
        local v7 = leaderstats:FindFirstChild(arg)
        local v8 = v7 or leaderstats:FindFirstChild(arg .. "s") or leaderstats:FindFirstChild(arg:sub(1, -2))
        if v8 then
            return v8.Value
        end
    end

    local attribute = localPlayer:GetAttribute(arg)
    local attribute2 = attribute or localPlayer:GetAttribute(arg .. "s") or arg2
    return attribute2
end

local Level = fn12("Level", 100)
local Screws = fn12("Screws", 9999)
local Gears = fn12("Gears", 9999)
local v7 = _G
local originalPlayerNames = _G.OriginalPlayerNames
local originalPlayerNames2 = originalPlayerNames or {}
v7.OriginalPlayerNames = originalPlayerNames2
local v8 = _G
local originalPlayerDisplayNames = _G.OriginalPlayerDisplayNames
local originalPlayerDisplayNames2 = originalPlayerDisplayNames or {}
v8.OriginalPlayerDisplayNames = originalPlayerDisplayNames2
local originalPlayerNames3 = _G.OriginalPlayerNames
local originalPlayerDisplayNames3 = _G.OriginalPlayerDisplayNames

local function fn13(arg, arg2)
    local ok, result = pcall(function()
        return arg[arg2]
    end)

    local v9 = ok and result or nil
    return v9
end

local function fn14(arg, arg2, arg3)
    pcall(function()
        if typeof(sethiddenproperty) == "function" then
            sethiddenproperty(arg, arg2, arg3)
        else
            arg[arg2] = arg3
        end
    end)
end

local tbl3 = {}

local function fn15(arg)
    if not arg:IsA("TextLabel") and not arg:IsA("TextButton") and not arg:IsA("TextBox") then
        return
    end
    local fn16

    fn16 = function()
        if not flag11 then
            return
        end
        local text = arg.Text
        if not text or text == "" then
            return
        end
        local v9 = text
        local flag12 = false

        for i, player in ipairs(Players:GetPlayers()) do
            if name ~= "" then
                local v10 = originalPlayerDisplayNames3[player.UserId]
                local v11 = originalPlayerNames3[player.UserId]

                if v10 and v10 ~= "" and string.find(v9, v10, 1, true) then
                    v9 = string.gsub(v9, v10, name)
                    flag12 = true
                end

                if v11 and v11 ~= "" and string.find(v9, v11, 1, true) then
                    v9 = string.gsub(v9, v11, name)
                    flag12 = true
                end
            end
        end

        if flag12 then
            local v10 = tbl3[arg]

            if v10 then
                v10:Disconnect()
            end

            tbl3[arg] = nil
            arg.Text = v9
            tbl3[arg] = arg:GetPropertyChangedSignal("Text"):Connect(fn16)
        end
    end

    if not tbl3[arg] then
        tbl3[arg] = arg:GetPropertyChangedSignal("Text"):Connect(fn16)
        fn16()
    end
end

local function fn16(arg)
    for i, descendant in ipairs(arg:GetDescendants()) do
        pcall(function()
            fn15(descendant)
        end)
    end

    arg.DescendantAdded:Connect(function(descendant)
        pcall(function()
            fn15(descendant)
        end)
    end)
end

pcall(function()
    fn16(game:GetService("CoreGui"))
end)

pcall(function()
    local playerGui = localPlayer:FindFirstChild("PlayerGui")
    local playerGui2 = playerGui or localPlayer:WaitForChild("PlayerGui")
    fn16(playerGui2)
end)

pcall(function()
    local TextChatService = game:GetService("TextChatService")

    if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
        local onIncomingMessage = TextChatService.OnIncomingMessage

        TextChatService.OnIncomingMessage = function(arg)
            local textChatMessageProperties = Instance.new("TextChatMessageProperties")

            if onIncomingMessage then
                local ok, result = pcall(onIncomingMessage, arg)

                if ok and result then
                    textChatMessageProperties = result
                end
            end

            if flag11 and arg.TextSource then
                local playerByUserId = Players:GetPlayerByUserId(arg.TextSource.UserId)

                if playerByUserId then
                    local v9 = originalPlayerNames3[playerByUserId.UserId]
                    local name2 = v9 or playerByUserId.Name
                    local v10 = originalPlayerDisplayNames3[playerByUserId.UserId]
                    local displayName = v10 or playerByUserId.DisplayName

                    if textChatMessageProperties.PrefixText and textChatMessageProperties.PrefixText ~= "" then
                        if displayName and displayName ~= "" then
                            textChatMessageProperties.PrefixText = string.gsub(textChatMessageProperties.PrefixText, displayName, name)
                        end

                        if name2 and name2 ~= "" then
                            textChatMessageProperties.PrefixText = string.gsub(textChatMessageProperties.PrefixText, name2, name)
                        end
                    else
                        local flag12 = name ~= "" and name or name2
                        textChatMessageProperties.PrefixText = "<font color='#FFFFFF'>[" .. flag12 .. "]</font>"
                    end
                end
            end

            return textChatMessageProperties
        end
    end
end)

local function fn17(arg)
    for i, player in ipairs(Players:GetPlayers()) do
        if not originalPlayerNames3[player.UserId] then
            originalPlayerNames3[player.UserId] = fn13(player, "Name")
        end

        if not originalPlayerDisplayNames3[player.UserId] then
            originalPlayerDisplayNames3[player.UserId] = player.DisplayName
        end

        if arg then
            if name ~= "" then
                fn14(player, "Name", name)
                fn14(player, "DisplayName", name)
            end
        else
            if originalPlayerNames3[player.UserId] then
                fn14(player, "Name", originalPlayerNames3[player.UserId])
            end

            if originalPlayerDisplayNames3[player.UserId] then
                fn14(player, "DisplayName", originalPlayerDisplayNames3[player.UserId])
            end
        end
    end

    for k, v9 in pairs(tbl3) do
        local v10 = v9

        if k and k.Parent then
            pcall(function()
                local str = type(v10) == "string" and v10 or "Text"
                v10 = str
                local v11 = k[v10]

                if type(v11) == "string" then
                    k[v10] = v11 .. " "
                    k[v10] = v11
                elseif typeof(v11) == "Color3" then
                    k[v10] = Color3.new(1, 1, 1)
                    k[v10] = v11
                end
            end)
        end
    end
end

local function fn18(arg, arg2, arg3, arg4)
    if not arg or arg:GetAttribute("Hooked_" .. arg2) then
        return
    end
    arg:SetAttribute("Hooked_" .. arg2, true)
    local v9 = arg[arg2]

    if v9 ~= arg3() then
        arg:SetAttribute("RealVal_" .. arg2, v9)
    end

    local function fn19()
        local v10 = arg3()
        local v11 = arg[arg2]

        if v11 ~= v10 then
            arg:SetAttribute("RealVal_" .. arg2, v11)
        end

        local attribute = arg:GetAttribute("RealVal_" .. arg2)
        local v12 = attribute or v11

        if flag11 and (not arg4 or not arg4(v12)) then
            if v11 ~= v10 then
                arg[arg2] = v10
            end
        elseif v11 ~= v12 then
            arg[arg2] = v12
        end
    end

    arg:GetPropertyChangedSignal(arg2):Connect(fn19)
    fn19()
    tbl3[arg] = arg2
end

local color = Color3.fromRGB(255, 140, 0)

local function fn19()
    local playerGui = localPlayer:FindFirstChild("PlayerGui")
    if not playerGui then
        return
    end
    local spectator = playerGui:FindFirstChild("Spectator")
    local info = spectator and spectator:FindFirstChild("Info")
    local leaderboard = info and info:FindFirstChild("Leaderboard") and info.Leaderboard:FindFirstChild("Leaderboard")

    if leaderboard then
        for i, child in ipairs(leaderboard:GetChildren()) do
            if child:IsA("Frame") and child.Name ~= "Template" then
                local username = child:FindFirstChild("Username")
                local border = child:FindFirstChild("Border")
                local level = border and border:FindFirstChild("Level")

                fn18(username, "Text", function()
                    local name2 = name ~= "" and name or child.Name
                    return name2
                end)

                fn18(level, "Text", function()
                    return tostring(Level)
                end)
            end
        end
    end

    local your = info and info:FindFirstChild("Your")

    if your then
        local username = your:FindFirstChild("Username")
        local border = your:FindFirstChild("Border")
        local level = border and border:FindFirstChild("Level")
        local screws = your:FindFirstChild("Screws")
        local gears = your:FindFirstChild("Gears")

        fn18(username, "Text", function()
            return name
        end)

        fn18(level, "Text", function()
            return tostring(Level)
        end)

        fn18(screws, "Text", function()
            return tostring(Screws)
        end)

        fn18(gears, "Text", function()
            return tostring(Gears)
        end)
    end

    local function fn20(arg)
        local flag12

        if arg then
            flag12 = false
        else
            flag12 = true
        end

        if not flag12 then
            flag12 = arg == ""
        end

        if not flag12 then
            flag12 = arg == "rbxasset://textures/ui/GuiImagePlaceholder.png"
        end

        if not flag12 then
            flag12 = arg == "rbxassetid://0"
        end

        return flag12
    end

    local v9, v10, v11 = ipairs({
        "Slasher",
        "Survivor",
        "Slasher-mob",
        "Survivor-mob",
        "Slasher-con",
        "Survivor-con",
        "Hidden",
        "Hidden-mob",
        "Hidden-con",
    })

    local v12 = v11
    local v13 = v9
    local v14 = v10

    while true do
        local v15, v16 = v13(v14, v12)
        if v15 == nil then
            break
        end
        v12 = v15
        local v17 = playerGui:FindFirstChild(v16)
        local frame = v17 and v17:FindFirstChild("Frame")

        if frame then
            for i, child in ipairs(frame:GetChildren()) do
                if child:IsA("Frame") then
                    local imageLabel = child:FindFirstChild("ImageLabel")

                    if imageLabel then
                        fn18(imageLabel, "Image", function()
                            return "rbxassetid://104332967321169"
                        end, fn20)

                        fn18(imageLabel, "ImageColor3", function()
                            return color
                        end, function()
                            local v18 = imageLabel and fn20(imageLabel.Image)
                            return v18
                        end)
                    end
                end
            end

            v12 = v15
        end
    end

    local ok, result = pcall(function()
        return game:GetService("CoreGui")
    end)

    local robloxGui = ok and result and result:FindFirstChild("RobloxGui")

    if robloxGui and not _G.CoreGuiAvatarHooked then
        _G.CoreGuiAvatarHooked = true

        local function fn21(descendant)
            if (descendant:IsA("ImageLabel") or descendant:IsA("ImageButton")) and not descendant:GetAttribute("CoreGuiHooked") then
                descendant:SetAttribute("CoreGuiHooked", true)

                local function fn22()
                    if descendant.Image:find("rbxthumb://type=AvatarHeadShot") then
                        fn18(descendant, "Image", function()
                            return "rbxassetid://104332967321169"
                        end)

                        fn18(descendant, "ImageColor3", function()
                            return color
                        end)
                    end
                end

                descendant:GetPropertyChangedSignal("Image"):Connect(fn22)
                fn22()
            end
        end

        for i, descendant in ipairs(robloxGui:GetDescendants()) do
            fn21(descendant)
        end

        robloxGui.DescendantAdded:Connect(fn21)
    end
end

task.spawn(function()
    while task.wait(2) do
        pcall(fn19)
    end
end)

Players.PlayerAdded:Connect(function(player)
    if not originalPlayerNames3[player.UserId] then
        originalPlayerNames3[player.UserId] = fn13(player, "Name")
    end

    if not originalPlayerDisplayNames3[player.UserId] then
        originalPlayerDisplayNames3[player.UserId] = player.DisplayName
    end

    if flag11 and name ~= "" then
        fn14(player, "Name", name)
        fn14(player, "DisplayName", name)
    end
end)

local function fn20()
    if not flag11 then
        return
    end

    if localPlayer:GetAttribute("Level") and localPlayer:GetAttribute("Level") ~= Level then
        localPlayer:SetAttribute("Level", Level)
    end

    if localPlayer:GetAttribute("Screws") and localPlayer:GetAttribute("Screws") ~= Screws then
        localPlayer:SetAttribute("Screws", Screws)
    end

    if localPlayer:GetAttribute("Gears") and localPlayer:GetAttribute("Gears") ~= Gears then
        localPlayer:SetAttribute("Gears", Gears)
    end

    local leaderstats = localPlayer:FindFirstChild("leaderstats")

    if leaderstats then
        for i, child in ipairs(leaderstats:GetChildren()) do
            local v9 = string.lower(child.Name)

            if v9 == "level" and child.Value ~= Level then
                child.Value = Level
            end

            if (v9 == "screws" or v9 == "screw") and child.Value ~= Screws then
                child.Value = Screws
            end

            if (v9 == "gears" or v9 == "gear") and child.Value ~= Gears then
                child.Value = Gears
            end
        end
    end
end

localPlayer.AttributeChanged:Connect(function(attribute)
    if flag11 and (attribute == "Level" or attribute == "Screws" or attribute == "Gears") then
        local flag12 = attribute == "Level" and Level or (attribute == "Screws" and Screws or Gears)

        if localPlayer:GetAttribute(attribute) ~= flag12 then
            localPlayer:SetAttribute(attribute, flag12)
        end
    end
end)

local leaderstats = localPlayer:FindFirstChild("leaderstats")

if leaderstats then
    for i, child in ipairs(leaderstats:GetChildren()) do
        local v9 = string.lower(child.Name)

        if v9 == "level" or v9 == "screws" or v9 == "screw" or v9 == "gears" or v9 == "gear" then
            child:GetPropertyChangedSignal("Value"):Connect(function()
                if not flag11 then
                    return
                end
                local value = v9 == "level" and Level or ((v9 == "screws" or v9 == "screw") and Screws or Gears)

                if child.Value ~= value then
                    child.Value = value
                end
            end)
        end
    end
end

v6:AddToggle({
    Title = "Enable Spoof Stats & Streamer Mode",
    Default = false,
    Callback = function(spoofAvatarEnabled)
        flag11 = spoofAvatarEnabled
        _G.spoofAvatarEnabled = spoofAvatarEnabled
        _G.LynxSpoofEnabled = spoofAvatarEnabled
        fn17(spoofAvatarEnabled)

        if spoofAvatarEnabled then
            fn20()
        end
    end,
})

v6:AddInput({
    Title = "Spoof Username",
    Default = name,
    Callback = function(lynxSpoofName)
        if lynxSpoofName and lynxSpoofName ~= "" then
            name = lynxSpoofName
            _G.LynxSpoofName = lynxSpoofName

            if flag11 then
                pcall(function()
                    if typeof(sethiddenproperty) == "function" then
                        sethiddenproperty(localPlayer, "Name", name)
                        sethiddenproperty(localPlayer, "DisplayName", name)
                    else
                        localPlayer.Name = name
                        localPlayer.DisplayName = name
                    end
                end)

                fn17(true)
            end
        end
    end,
})

v6:AddInput({
    Title = "Spoof Level",
    Default = tostring(Level),
    Callback = function(arg)
        local num = tonumber(arg)

        if num then
            Level = num

            if flag11 then
                fn20()
                fn17(true)
            end
        end
    end,
})

v6:AddInput({
    Title = "Spoof Screws",
    Default = tostring(Screws),
    Callback = function(arg)
        local num = tonumber(arg)

        if num then
            Screws = num

            if flag11 then
                fn20()
                fn17(true)
            end
        end
    end,
})

v6:AddInput({
    Title = "Spoof Gears",
    Default = tostring(Gears),
    Callback = function(arg)
        local num = tonumber(arg)

        if num then
            Gears = num

            if flag11 then
                fn20()
                fn17(true)
            end
        end
    end,
})

local v9 = v2:AddSection("Skip Cutscenes")
local flag12 = false
local tbl4 = {}

local function fn21()
    local localPlayer2 = game:GetService("Players").LocalPlayer
    local playerGui = localPlayer2:WaitForChild("PlayerGui")
    game:GetService("UserInputService").MouseIconEnabled = true
    workspace.CurrentCamera.FieldOfView = 70
    game:GetService("SoundService"):WaitForChild("chase").Volume = 0
    localPlayer2:SetAttribute("isspectating", true)
    localPlayer2:SetAttribute("killerend", true)
    local tbl5 = {Results = true, EndScreen = true, Darkness = true}

    for i, child in ipairs(playerGui:GetChildren()) do
        if child:IsA("ScreenGui") then
            local v10 = tbl5[child.Name]
            local enabled = v10 or false
            child.Enabled = enabled
        end
    end

    local backgroundSounds = workspace:FindFirstChild("BackgroundSounds")

    if backgroundSounds then
        for i, child in ipairs(backgroundSounds:GetChildren()) do
            child:Destroy()
        end
    end

    workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
end

v9:AddToggle({
    Title = "Skip Cutscenes",
    Default = false,
    Callback = function(arg)
        flag12 = arg

        if arg then
            fn("Active!", "All Cutscenes will be skipped instantly.")

            if _G.SkipCutAddedConn then
                _G.SkipCutAddedConn:Disconnect()
            end

            _G.SkipCutAddedConn = workspace.DescendantAdded:Connect(function(descendant)
                if flag12 and (descendant:IsA("LocalScript") or descendant:IsA("BaseScript")) and (descendant.Name == "cutscene" or descendant.Name == "Cuscene") then
                    descendant.Disabled = true
                end
            end)

            for i, descendant in ipairs(workspace:GetDescendants()) do
                if (descendant:IsA("LocalScript") or descendant:IsA("BaseScript")) and (descendant.Name == "cutscene" or descendant.Name == "Cuscene") then
                    descendant.Disabled = true
                end
            end

            local localPlayer2 = game:GetService("Players").LocalPlayer

            for i, descendant in ipairs(localPlayer2:GetDescendants()) do
                if (descendant:IsA("LocalScript") or descendant:IsA("BaseScript")) and (descendant.Name == "cutscene" or descendant.Name == "Cuscene") then
                    descendant.Disabled = true
                end
            end

            local remotes = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")

            if remotes then
                local game_ = remotes:FindFirstChild("Game")

                if game_ then
                    local endscreencutscene = game_:FindFirstChild("endscreencutscene")

                    if endscreencutscene then
                        table.insert(tbl4, endscreencutscene.OnClientEvent:Connect(function()
                            if flag12 then
                                fn21()
                            end
                        end))
                    end

                    local cutsceneEnd = game_:FindFirstChild("cutsceneEnd")

                    if cutsceneEnd then
                        table.insert(tbl4, cutsceneEnd.OnClientEvent:Connect(function()
                            if flag12 then
                                fn21()
                            end
                        end))
                    end

                    local cutsceneEnd2 = game_:FindFirstChild("cutsceneEnd2")

                    if cutsceneEnd2 then
                        table.insert(tbl4, cutsceneEnd2.OnClientEvent:Connect(function()
                            if flag12 then
                                fn21()
                            end
                        end))
                    end

                    local cutsceneEndwithownchar = game_:FindFirstChild("cutsceneEndwithownchar")

                    if cutsceneEndwithownchar then
                        table.insert(tbl4, cutsceneEndwithownchar.OnClientEvent:Connect(function()
                            if flag12 then
                                fn21()
                            end
                        end))
                    end

                    local cutscene = game_:FindFirstChild("cutscene")

                    if cutscene then
                        if cutscene:IsA("BindableEvent") then
                            table.insert(tbl4, cutscene.Event:Connect(function()
                                if flag12 then
                                    workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
                                end
                            end))
                        elseif cutscene:IsA("RemoteEvent") then
                            table.insert(tbl4, cutscene.OnClientEvent:Connect(function()
                                if flag12 then
                                    workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
                                end
                            end))
                        end
                    end
                end
            end
        else
            fn("Inactive!", "Cutscenes returned to normal.")

            if _G.SkipCutAddedConn then
                _G.SkipCutAddedConn:Disconnect()
                _G.SkipCutAddedConn = nil
            end

            for i, descendant in ipairs(workspace:GetDescendants()) do
                if (descendant:IsA("LocalScript") or descendant:IsA("BaseScript")) and (descendant.Name == "cutscene" or descendant.Name == "Cuscene") then
                    descendant.Disabled = false
                end
            end

            local localPlayer2 = game:GetService("Players").LocalPlayer

            for i, descendant in ipairs(localPlayer2:GetDescendants()) do
                if (descendant:IsA("LocalScript") or descendant:IsA("BaseScript")) and (descendant.Name == "cutscene" or descendant.Name == "Cuscene") then
                    descendant.Disabled = false
                end
            end

            for i, v10 in ipairs(tbl4) do
                if v10 then
                    v10:Disconnect()
                end
            end

            table.clear(tbl4)
        end
    end,
})

v:Build()
