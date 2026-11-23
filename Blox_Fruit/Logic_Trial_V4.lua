local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualInputManager = game:GetService("VirtualInputManager")
local LocalPlayer = Players.LocalPlayer
local Remotes = ReplicatedStorage:WaitForChild("Remotes")
local CommF = Remotes:WaitForChild("CommF_")

--[[
    1. Giai đoạn 1: Mở khóa đòn bẩy & Tìm Bánh răng xanh trên Đảo Bí Ẩn (Mirage Island)
]]
local function RunMirageAndPullLever()
    -- 1.1 Kiểm tra vật phẩm bắt buộc: Valkyrie Helm & Mirror Fractal
    local hasValk = CheckItemInventory("Valkyrie Helm")
    local hasMirror = CheckItemInventory("Mirror Fractal")
    if not hasValk or not hasMirror then
        CreateNotification({
            Title = "Banana Cat Hub",
            Desc = "Not Valkyrie Helm or not Mirror Fractal",
            ShowTime = 5
        })
        task.wait(5)
        return
    end

    -- 1.2 Nếu đền thờ đã mở cửa -> Đi tới đền thời gian và kéo cần gạt (Lever)
    if CommF:InvokeServer("CheckTempleDoor") then
        local temple = GetTempleOfTime()
        if not temple then
            toTarget(CFrame.new(28282.5703125, 14896.8505859375, 105.1042709350586))
            return
        end

        local char = LocalPlayer.Character
        local leverPart = temple.Lever.Part
        if (char.HumanoidRootPart.Position - leverPart.Position).Magnitude > 10 then
            toTarget(leverPart.CFrame)
        else
            fireproximityprompt(temple.Lever.Prompt.ProximityPrompt, 1)
            CreateNotification({
                Title = "Banana Cat Hub",
                Desc = "Done Pull Lever",
                ShowTime = 5
            })
            task.wait(5)
        end
        return
    end

    -- 1.3 Kiểm tra tiến độ Race V4 với Cổ nhân (Ancient One)
    local v4Progress = CommF:InvokeServer("RaceV4Progress", "Check")
    if v4Progress == 1 then
        CommF:InvokeServer("RaceV4Progress", "Begin")
        return
    elseif v4Progress == 2 then
        -- Lên đỉnh cây đại thụ (Great Tree) để vào không gian Ancient One
        local greatTreePeak = CFrame.new(3032.780029296875, 2280.85107421875, -7325.47802734375)
        toTarget(greatTreePeak)
        if (greatTreePeak.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude < 8 then
            CommF:InvokeServer("RaceV4Progress", "Teleport")
        end
        return
    elseif v4Progress == 3 then
        CommF:InvokeServer("RaceV4Progress", "Continue")
        return
    end

    -- 1.4 Tìm đảo Thần bí (MysticIsland / Mirage Island) và nhặt Blue Gear
    local mysticIsland = Workspace.Map:FindFirstChild("MysticIsland")
    if mysticIsland then
        if CheckClockTime() == "Night" then
            -- Ban đêm: Nhìn trăng bật tộc V3 và nhặt Blue Gear phát sáng
            CollectBlueGear()
        else
            -- Ban ngày: Đứng chờ tại điểm cao nhất của Mirage Island
            local highPoint = getHighestPoint()
            if highPoint then
                if (highPoint.CFrame * CFrame.new(0, 211.88, 0).Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 10 then
                    toTarget(highPoint.CFrame * CFrame.new(0, 211.88, 0))
                end
            else
                local fruitDealer = DetectNpc("Advanced Fruit Dealer")
                if fruitDealer then
                    toTarget(fruitDealer.HumanoidRootPart.CFrame)
                end
            end
        end
    else
        -- Chưa có Mirage Island -> Đổi server tìm Mirage nếu bật cấu hình
        if Settings["Hop Server [Trial Or Pull Lever]"] then
            SpecialHop("Mirage")
        end
    end
end

--[[
    2. Giai đoạn 2: Thực hiện Thử thách Đền thờ (Temple of Time Trials)
       Trích từ Key [15376]
]]
local function RunTempleTrial()
    -- Kiểm tra trăng tròn (Full Moon)
    local clock = Lighting.ClockTime
    local isFullMoon = (CheckMoon() == "Full Moon" and not (clock > 5 and clock < 12)) or (CheckMoon() == "Next Night")
    
    if not isFullMoon and Settings["Hop Server [Trial Or Pull Lever]"] then
        HopServer()
        return
    end

    -- Di chuyển đến Đền thời gian (Temple of Time)
    local temple = GetTempleOfTime()
    if not temple and not VerifyNearbyTrial() then
        toTarget(CFrame.new(28282.5703125, 14896.8505859375, 105.1042709350586))
        return
    end

    local topHud = LocalPlayer.PlayerGui.Main.TopHUDList
    local isRaidRunning = topHud.RaidTimer.Visible

    -- Nếu Thử thách đã bắt đầu (RaidTimer đang đếm ngược)
    if isRaidRunning then
        local myRace = LocalPlayer.Data.Race.Value

        --[[ THỬ THÁCH TỘC HUMAN: Trial of Strength ]]
        if myRace == "Human" then
            while topHud.RaidTimer.Visible do
                task.wait()
                local humanClone = TrialHuman()
                if humanClone and IsMobAlive(humanClone) then
                    sizepart(humanClone)
                    if Settings["Select Weapon"] == "Blox Fruit" then
                        toTarget(humanClone.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                    else
                        toTarget(humanClone.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
                    end
                    ClickM1(humanClone)
                    UsedualFlock()
                end
            end

        --[[ THỬ THÁCH TỘC SKYPIEA: Trial of the King (Nhảy bục mây) ]]
        elseif myRace == "Skypiea" then
            while topHud.RaidTimer.Visible do
                task.wait()
                local kingLoc = Workspace._WorldOrigin.Locations:FindFirstChild("Trial of the King")
                if kingLoc and (LocalPlayer.Character.HumanoidRootPart.Position - kingLoc.Position).Magnitude <= 1000 then
                    -- Bay thẳng về điểm kết thúc (FinishPart) của SkyTrial
                    toTarget(Workspace.Map.SkyTrial.Model.FinishPart.CFrame)
                    task.wait(3)
                    break
                end
            end

        --[[ THỬ THÁCH TỘC FISHMAN: Trial of Water (Hạ Sea Beast) ]]
        elseif myRace == "Fishman" then
            local waterLoc = Workspace._WorldOrigin.Locations:FindFirstChild("Trial of Water")
            if waterLoc and (waterLoc.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude < 1500 then
                local seaBeast = GetSeaBeastTrial()
                while topHud.RaidTimer.Visible and seaBeast and seaBeast.Parent do
                    task.wait()
                    local hrp = seaBeast:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        getgenv().AimPos = CFrame.new(hrp.Position.X, 40, hrp.Position.Z)
                        TeleportSeabeast2(seaBeast)
                        if (LocalPlayer.Character.HumanoidRootPart.Position - hrp.Position).Magnitude < 400 then
                            AutoAllSkill()
                        end
                    end
                end
            end

        --[[ THỬ THÁCH TỘC MINK: Trial of Speed (Mê cung) ]]
        elseif myRace == "Mink" then
            while topHud.RaidTimer.Visible do
                task.wait()
                local speedLoc = Workspace._WorldOrigin.Locations:FindFirstChild("Trial of Speed")
                if speedLoc and (LocalPlayer.Character.HumanoidRootPart.Position - speedLoc.Position).Magnitude <= 1000 then
                    toTarget(Workspace.StartPoint.CFrame * CFrame.new(0, 2, 0))
                    break
                end
            end

        --[[ THỬ THÁCH TỘC GHOUL: Trial of Carnage (Tiêu diệt bầy quái) ]]
        elseif myRace == "Ghoul" then
            while topHud.RaidTimer.Visible do
                task.wait()
                local ghoulMob = TrialGhoul()
                if ghoulMob and IsMobAlive(ghoulMob) then
                    sizepart(ghoulMob)
                    if Settings["Select Weapon"] == "Blox Fruit" then
                        toTarget(ghoulMob.HumanoidRootPart.CFrame * CFrame.new(-7, getgenv().YPosFruit or 20, 0))
                    else
                        toTarget(ghoulMob.HumanoidRootPart.CFrame * CFrame.new(7, 20, 0))
                    end
                    UsedualFlock()
                    ClickM1(ghoulMob)
                end
            end

        --[[ THỬ THÁCH TỘC CYBORG: Trial of Machine (Né tên lửa) ]]
        elseif myRace == "Cyborg" then
            repeat
                task.wait()
                toTarget(CFrame.new(28282.5703125, 14896.8505859375, 105.1042709350586))
            until not topHud.RaidTimer.Visible
        end

    else
        -- 2.2 Đang đứng chờ trước cửa Trial của tộc mình
        if temple then
            local myRace = LocalPlayer.Data.Race.Value
            local doorPart = temple[myRace .. "Corridor"].Door.Door.RightDoor.Union
            if (LocalPlayer.Character.HumanoidRootPart.Position - doorPart.Position).Magnitude > 8 then
                toTarget(doorPart.CFrame)
            end

            -- Đồng bộ kích hoạt phím T (bật V3) để cùng mở cửa thử thách với người chơi khác
            if Settings["Auto Turn On V3 Near Door"] and CheckMultiPlayerNearDoor() then
                VirtualInputManager:SendKeyEvent(true, "T", false, game)
                task.wait(0.1)
                VirtualInputManager:SendKeyEvent(false, "T", false, game)
            end
        end
    end
end

return {
    RunMirageAndPullLever = RunMirageAndPullLever,
    RunTempleTrial = RunTempleTrial
}
--[[ discord thienhuynhngoc]]
