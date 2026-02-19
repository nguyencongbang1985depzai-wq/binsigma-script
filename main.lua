local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Binsigma Super Script | Rayfield GUI",
   LoadingTitle = "Đang tải hệ thống Binsigma...",
   LoadingSubtitle = "by Binsigma Team",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "BinsigmaConfig",
      FileName = "BinsigmaMain"
   },
   KeySystem = true, 
   KeySettings = {
      Title = "Hệ Thống Key",
      Subtitle = "Nhập key để sử dụng",
      Note = "Key là: binsigmadeptraivai",
      FileName = "BinsigmaKey",
      SaveKey = true,
      GrabKeyFromSite = false,
      Key = {"binsigmadeptraivai"} 
   }
})

local lp = game.Players.LocalPlayer
local mouse = lp:GetMouse()

local MainTab = Window:CreateTab("Chức Năng Chính", 4483362458)

MainTab:CreateButton({
   Name = "Bay (Fly)",
   Callback = function()
       loadstring(game:HttpGet("https://raw.githubusercontent.com/XNEOFF/FlyGuiV3/main/FlyGuiV3.lua"))()
   end,
})

MainTab:CreateToggle({
   Name = "Noclip",
   CurrentValue = false,
   Callback = function(Value)
       _G.noclip = Value
       game:GetService("RunService").Stepped:Connect(function()
           if _G.noclip then
               for _, v in pairs(lp.Character:GetDescendants()) do
                   if v:IsA("BasePart") then v.CanCollide = false end
               end
           end
       end)
   end,
})

MainTab:CreateButton({
   Name = "Kill Aura",
   Callback = function()
       _G.KillAura = true
       while _G.KillAura do
           task.wait(0.1)
           for _, v in pairs(game.Players:GetPlayers()) do
               if v ~= lp and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
                   local dist = (lp.Character.HumanoidRootPart.Position - v.Character.HumanoidRootPart.Position).magnitude
                   if dist < 15 then
                       local tool = lp.Character:FindFirstChildOfClass("Tool")
                       if tool then tool:Activate() end
                   end
               end
           end
       end
   end,
})

MainTab:CreateInput({
   Name = "Bật Nhạc (Nhập ID)",
   PlaceholderText = "Nhập ID nhạc...",
   RemoveTextAfterFocusLost = false,
   Callback = function(Text)
       local s = Instance.new("Sound", game.Workspace)
       s.SoundId = "rbxassetid://"..Text
       s:Play()
   end,
})

MainTab:CreateInput({
   Name = "TP Đến Người Chơi",
   PlaceholderText = "Nhập tên...",
   RemoveTextAfterFocusLost = false,
   Callback = function(Text)
       local target = game.Players:FindFirstChild(Text)
       if target then
           lp.Character.HumanoidRootPart.CFrame = target.Character.HumanoidRootPart.CFrame
       end
   end,
})

MainTab:CreateButton({
   Name = "Bất Tử",
   Callback = function()
       lp.Character.Humanoid.MaxHealth = math.huge
       lp.Character.Humanoid.Health = math.huge
   end,
})

local NightTab = Window:CreateTab("Script 99 Night", 4483362458)

NightTab:CreateButton({
   Name = "The Dark Ones",
   Callback = function()
       loadstring(game:HttpGet('https://raw.githubusercontent.com/TheDarkoneMarcillisePex/Other-Scripts/refs/heads/main/99%20Nights%20In%20The%20Forest%20GUI'))()
   end,
})

Rayfield:LoadConfiguration()
