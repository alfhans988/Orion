-- Orion Classic Mobile · Dynamic Island
-- Pass your loaded OrionLib as the first argument or place this LocalScript
-- beside the Orion ModuleScript. Run this demo once in a fresh session.
local OrionLib = ...
if type(OrionLib) ~= "table" or not OrionLib.Island then
    OrionLib = require(script.Parent:WaitForChild("Orion"))
end

local Island = OrionLib.Island
local T = Island.Templates
local mint = Color3.fromRGB(140, 235, 195)
local blue = Color3.fromRGB(140, 192, 255)

-- 1. Tap this activity to dismiss it. Hold to read its description.
local function basic()
    Island:Activity({
        ID = "demo-saved",
        SmallIcon = "check",
        SmallIconColor = mint,
        SmallTitle = "Saved",
        Description = "Your changes are ready. Tap the compact pill to dismiss it.",
        OnClick = function(self) self:Destroy() end
    }):Show()
    Island:Select("demo-saved")
end

-- 2. Tap to close or restore this exact window. Hold for three window actions.
local Window = OrionLib:MakeWindow({
    Name = "Island demo", Icon = "layers", IntroEnabled = false,
    SaveConfig = false, HidePremium = true,
    Island = {
        ID = "demo-window", ShowTab = true, Priority = -1,
        Description = "Try a live activity or manage the demo window."
    }
})
local Tab = Window:MakeTab({Name = "Examples", Icon = "activity"})
local function button(name, callback)
    Tab:AddButton({Name = name, Callback = callback})
end

-- Restart a demo with fresh state. Ordinary data changes below only patch
-- the activity they belong to.
local function restart(id)
    local previous = Island:GetActivity(id)
    if previous then previous:Destroy() end
end
local function dismiss(_, activity)
    activity:Destroy()
end

-- 3. The clock uses a deadline so slow frames never add extra seconds.
local function countdown()
    restart("demo-timer")
    local remaining, deadline, paused = 60, os.clock() + 60, false
    local readout = T:Title({Title = "01:00", TitleColor = mint, HorizontalAlignment = "Right"})
    local function display(activity)
        local seconds = math.ceil(remaining)
        local value = string.format("%02d:%02d", math.floor(seconds / 60), seconds % 60)
        activity:SetRightTitle(value)
        readout.Title.Title.Text = value
    end
    local function toggle(control, activity)
        if paused then
            deadline = os.clock() + remaining
        else
            remaining = math.max(0, deadline - os.clock())
        end
        paused = not paused
        control:SetTitle(paused and "Resume" or "Pause")
        control:SetIcon(paused and "play" or "pause")
        activity:SetTitle(paused and "Paused" or "Timer")
        display(activity)
    end
    local clock = Island:Activity({
        ID = "demo-timer", SmallIcon = "timer", SmallTitle = "Timer",
        SmallRightTitle = "01:00", SmallRightTitleColor = mint,
        BigLeft = {T:Title({Title = "Countdown", Icon = "timer"})},
        BigRight = {readout},
        BigFooter = {T:Buttons({Actions = {
            {Title = "Pause", Icon = "pause", OnClick = toggle},
            {Title = "Cancel", Icon = "x", Filled = false, OnClick = dismiss}
        }})}
    })
    clock:Every(0.2, function(activity)
        if paused then return end
        local nextTime = math.max(0, deadline - os.clock())
        local changed = math.ceil(nextTime) ~= math.ceil(remaining)
        remaining = nextTime
        if changed then display(activity) end
        if remaining <= 0 then
            activity:Update({
                SmallIcon = "check", SmallTitle = "Time’s up", AutoHide = true, Duration = 4,
                BigLeft = {T:Title({Title = "Time’s up", Icon = "check"})},
                BigFooter = {T:Buttons({Actions = {{Title = "Done", OnClick = dismiss}}})}
            })
            return false
        end
    end)
    clock:ShowAsBig()
end

-- 4. This simulates 100 work units. For real loading, call SetProgress
-- from the callback that reports completed work.
local function loading()
    restart("demo-loading")
    local load = Island:Activity({
        ID = "demo-loading", SmallIcon = "download", SmallTitle = "Loading", Progress = 0,
        BigLeft = {T:Title({Title = "Loading demo", Icon = "download"})},
        BigFooter = {T:Progress({Title = "Work completed", Color = mint, Thickness = 8})}
    })
    local done = 0
    load:Every(0.15, function(activity)
        done = done + 2
        activity:SetProgress(done)
        if done == 100 then
            activity:Update({
                SmallIcon = "check", SmallTitle = "Loaded", AutoHide = true, Duration = 3,
                BigLeft = {T:Title({Title = "Complete", Icon = "check", IconColor = mint})}
            })
            return false
        end
    end)
    load:ShowAsBig()
end

-- 5. At expiry the previous pill returns. Show restarts the same notification.
local function notification()
    Island:Activity({
        ID = "demo-notice", SmallIcon = "bell", SmallTitle = "Sync complete",
        SmallIconColor = blue, AutoHide = true, Duration = 3, Priority = 100,
        OnClick = function(self) self:Hide() end
    }):Show()
    Island:Select("demo-notice")
end

-- 6. Expanded actions have their own handlers. The first updates its own icon.
local function actions()
    restart("demo-actions")
    local enabled = true
    Island:Activity({
        ID = "demo-actions", SmallTitle = "Alerts", SmallIcon = "bell", SmallRightTitle = "On",
        BigLeft = {T:Title({Title = "Alerts", Content = "Toggle this demo’s status."})},
        BigFooter = {T:Buttons({Actions = {
            {Title = "Mute", Icon = "bell-off", AccentColor = blue, OnClick = function(control, activity)
                enabled = not enabled
                control:SetTitle(enabled and "Mute" or "Unmute")
                control:SetIcon(enabled and "bell-off" or "bell")
                activity:Update({SmallIcon = enabled and "bell" or "bell-off", SmallRightTitle = enabled and "On" or "Off"})
            end},
            {Title = "Done", Filled = false, OnClick = function(_, activity) activity:HideBig() end},
            {Icon = "x", Filled = false, OnClick = dismiss}
        }})}
    }):ShowAsBig()
end

-- 7. Tap the bubble repeatedly to reach the window and every queued activity.
local function multiple()
    Island:Activity({ID = "demo-online", SmallTitle = "Online", SmallIcon = "wifi", SmallIconColor = mint}):Show()
    Island:Activity({ID = "demo-files", SmallTitle = "3 files", SmallIcon = "layers", SmallIconColor = blue}):Show()
    Island:Select("demo-files")
end

-- 8. Only this example needs a frame counter. Track disconnects it on removal.
local function performance()
    restart("demo-network")
    local player = game:GetService("Players").LocalPlayer
    local stats = Island:Activity({
        ID = "demo-network", SmallLeftIcon = "activity", SmallLeftTitle = "FPS",
        SmallRightIcon = "wifi", SmallRightTitle = "Ping", SmallLeftIconColor = mint, SmallRightIconColor = blue,
        BigLeft = {T:Title({Title = "Client performance", Content = "FPS and network ping, sampled twice a second."})},
        BigFooter = {T:Buttons({Actions = {{Title = "Stop", OnClick = dismiss}}})}
    })
    local elapsed, frames = 0, 0
    stats:Track(game:GetService("RunService").RenderStepped:Connect(function(dt)
        if not stats:IsVisible() then return end
        elapsed, frames = elapsed + dt, frames + 1
        if elapsed < 0.5 then return end
        local fps = math.floor(frames / elapsed + 0.5)
        elapsed, frames = 0, 0
        local ok, ping = pcall(function() return player:GetNetworkPing() end)
        local network = ok and type(ping) == "number" and math.floor(ping * 1000 + 0.5) .. " ms" or "Offline"
        stats:Update({SmallLeftTitle = fps .. " FPS", SmallRightTitle = network})
    end))
    Island:Select(stats.ID)
end

-- 9. A real TextLabel can share the expanded layout with image and button templates.
local function custom()
    restart("demo-custom")
    local count = 0
    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Font, label.TextSize, label.TextColor3 = Enum.Font.GothamBold, 19, mint
    label.Size, label.Text = UDim2.new(1, 0, 0, 48), "0 taps"
    Island:Activity({
        ID = "demo-custom", SmallIcon = "star", SmallTitle = "Taps", SmallRightTitle = "0",
        BigSize = Vector2.new(336, 142), BackgroundColor = "Second",
        BigLeft = {T:Image({Image = "rbxassetid://4483345998", Size = 44, Radius = 10, Alignment = "Center"})},
        BigRight = {label},
        BigFooter = {T:Buttons({Actions = {
            {Title = "Add", Icon = "plus", AccentColor = mint, OnClick = function(_, activity)
                count = count + 1
                label.Text = count == 1 and "1 tap" or count .. " taps"
                activity:SetRightTitle(count)
            end},
            {Title = "Close", Filled = false, OnClick = dismiss}
        }})}
    }):ShowAsBig()
end

-- 10. Repeated presses update the same instance, including its theme color.
local available = false
local function update()
    local status = Island:GetActivity("demo-status") or Island:Activity({ID = "demo-status", SmallTitle = "Service"})
    available = not available
    status:Update({
        SmallLeftIcon = available and "check-circle" or "alert-circle",
        SmallLeftIconColor = available and mint or "Orange",
        SmallRightTitle = available and "Online" or "Offline",
        SmallRightTitleColor = available and mint or "Orange",
        Description = available and "All systems ready" or "Waiting for a connection"
    })
    status:Show()
    Island:Select(status.ID)
end

Tab:AddParagraph("Try the pill", "Tap the window pill to hide or restore this window. Hold for actions. Tap the small bubble to cycle activities.")
button("1. Saved badge", basic)
button("2. Window controls", function() Window:GetIsland():ShowAsBig() end)
button("3. Start a countdown", countdown)
button("4. Animate loading", loading)
button("5. Show a notification", notification)
button("6. Interactive actions", actions)
button("7. Multiple activities", multiple)
button("8. Live FPS and ping", performance)
button("9. Custom layout", custom)
button("10. Change service status", update)
button("Next activity", function() Island:Next() end)
button("Reset examples", function()
    for _, activity in ipairs(Island:GetActivities()) do
        if activity.ID:sub(1, 5) == "demo-" and activity ~= Window:GetIsland() then activity:Destroy() end
    end
    available = false
    Window:GetIsland():Show():HideBig()
    Island:Select(Window:GetIsland().ID)
end)
OrionLib:Init()
