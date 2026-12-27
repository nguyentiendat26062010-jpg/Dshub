type Hooks = {
    OnStage: (Text: string) -> (),
    OnWait: (Left: number) -> (),
    OnUnlocked: (Provider: string, Expire: number, Elapsed: string) -> (),
    OnRejected: (Text: string) -> (),
}

local EmbeddedFreeScript = [====[
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")

local Plr = Players.LocalPlayer

if Settings.Translator == true then
    pcall(function()
        _G.RedzTranslator = HttpService:JSONDecode(game:HttpGet("https://raw.githubusercontent.com/PlockScripts/newredz/refs/heads/main/NewTranslator/NewBloxFruits/NewPortuguese.json"))
    end)
end

local function JoinTeam()
    local targetTeam = "Marines"
    if Settings.JoinTeam == "Pirates" then
        targetTeam = "Pirates"
    end

    if not Plr.Team or (Plr.Team.Name ~= "Marines" and Plr.Team.Name ~= "Pirates") then
        pcall(function()
            ReplicatedStorage
                :WaitForChild("Remotes")
                :WaitForChild("CommF_")
                :InvokeServer("SetTeam", targetTeam)
        end)
    end
end

JoinTeam()


local vu32 = loadstring(game:HttpGet("https://raw.githubusercontent.com/PlockScripts/Library-ui/686e0c721451f34d71dda55ca55f1246069b7306/redz-V5-remake/main.luau"))()
local v466 = vu32:MakeWindow({
    Title = "Dshub",
    SubTitle = "dat26",
    SaveFolder = "DSv5.lua"
})

v466:AddMinimizeButton({
    Button = { Image = "rbxassetid://92346922371118", BackgroundTransparency = 0 },
    Size = UDim2.new(0, 35, 0, 35),
    Corner = { CornerRadius = UDim.new(0.25, 0) },
})


local v496 = v466:MakeTab({"Settings", "settings"})
local _ = v496:AddSection({"Settings"})

local SAFE_RADIUS = 120
local function PlayerNearby()
    local me = game.Players.LocalPlayer
    local root = me.Character and me.Character:FindFirstChild("HumanoidRootPart")
    if not root then return true end
    for _, other in ipairs(game.Players:GetPlayers()) do
        local hrp = other ~= me and other.Character and other.Character:FindFirstChild("HumanoidRootPart")
        if hrp and (hrp.Position - root.Position).Magnitude <= SAFE_RADIUS then
            return true
        end
    end
    return false
end

v496:AddToggle({
    Name = "Fast Attack",
    Description = "",
    Default = true,
    Callback = function(value)
        _G.AutoAttack = value
        if value then
            print("")
        else
            print("")
        end
    end
})

local v1 = next
local v2 = {
    game.ReplicatedStorage.Util,
    game.ReplicatedStorage.Common,
    game.ReplicatedStorage.Remotes,
    game.ReplicatedStorage.Assets,
    game.ReplicatedStorage.FX,
}
local v3 = nil
local u4 = nil
local u5 = nil

while true do
    local v6

    v3, v6 = v1(v2, v3)

    if v3 == nil then
        break
    end

    local v7 = next
    local v8, v9 = v6:GetChildren()

    while true do
        local v10

        v9, v10 = v7(v8, v9)

        if v9 == nil then
            break
        end
        if v10:IsA('RemoteEvent') and v10:GetAttribute('Id') then
            u5 = v10:GetAttribute('Id')
            u4 = v10
        end
    end

    v6.ChildAdded:Connect(function(p11)
        if p11:IsA('RemoteEvent') and p11:GetAttribute('Id') then
            u5 = p11:GetAttribute('Id')
            u4 = p11
        end
    end)
end

task.spawn(function()
    while task.wait(0.0001) do
        -- Só executa se o toggle estiver ativado
        if _G.AutoAttack and not PlayerNearby() then
            local _Character = game.Players.LocalPlayer.Character
            local v13

            if _Character then
                v13 = _Character:FindFirstChild('HumanoidRootPart')
            else
                v13 = _Character
            end

            local v14, v15, v16 = ipairs({
                workspace.Enemies,
            })
            local u17 = {}

            while true do
                local v18

                v16, v18 = v14(v15, v16)

                if v16 == nil then
                    break
                end

                local v19, v20, v21 = ipairs(v18 and v18:GetChildren() or {})

                while true do
                    local v22

                    v21, v22 = v19(v20, v21)

                    if v21 == nil then
                        break
                    end

                    local _HumanoidRootPart = v22:FindFirstChild('HumanoidRootPart')
                    local _Humanoid = v22:FindFirstChild('Humanoid')

                    if not game.Players:GetPlayerFromCharacter(v22) and (_HumanoidRootPart and (_Humanoid and (_Humanoid.Health > 0 and (_HumanoidRootPart.Position - v13.Position).Magnitude <= 60))) then
                        local v25, v26, v27 = ipairs(v22:GetChildren())

                        while true do
                            local v28

                            v27, v28 = v25(v26, v27)

                            if v27 == nil then
                                break
                            end
                            if v28:IsA('BasePart') and (_HumanoidRootPart.Position - v13.Position).Magnitude <= 60 then
                                u17[#u17 + 1] = {v22, v28}
                            end
                        end
                    end
                end
            end

            local _Tool = _Character:FindFirstChildOfClass('Tool')

            -- M1 sung / trai ac quy: chi nham quai
            if #u17 > 0 and _Tool and (_Tool.ToolTip == 'Gun' or _Tool.ToolTip == 'Blox Fruit') then
                pcall(function()
                    local mob, best = nil, math.huge
                    for _, hit in ipairs(u17) do
                        local d = (hit[2].Position - v13.Position).Magnitude
                        if d < best then mob, best = hit[1], d end
                    end
                    local part = mob:FindFirstChild('Head') or mob.HumanoidRootPart
                    if _Tool.ToolTip == 'Blox Fruit' then
                        local remote = _Tool:FindFirstChild('LeftClickRemote')
                        if remote then
                            remote:FireServer((part.Position - v13.Position).Unit, 1)
                        end
                    else
                        game.ReplicatedStorage.Modules.Net['RE/ShootGunEvent']:FireServer(part.Position, {part})
                    end
                end)
                task.wait(0.1)
            end

            if #u17 > 0 and (_Tool and (_Tool:GetAttribute('WeaponType') == 'Melee' or _Tool:GetAttribute('WeaponType') == 'Sword')) then
                pcall(function()
                    require(game.ReplicatedStorage.Modules.Net):RemoteEvent('RegisterHit', true)
                    game.ReplicatedStorage.Modules.Net['RE/RegisterAttack']:FireServer()

                    local _Head = u17[1][1]:FindFirstChild('Head')

                    if _Head then
                        game.ReplicatedStorage.Modules.Net['RE/RegisterHit']:FireServer(_Head, u17, {}, tostring(game.Players.LocalPlayer.UserId):sub(2, 4) .. tostring(coroutine.running()):sub(11, 15))
                        cloneref(u4):FireServer(string.gsub('RE/RegisterHit', '.', function(p31)
                            return string.char(bit32.bxor(string.byte(p31), math.floor(workspace:GetServerTimeNow() / 10 % 10) + 1))
                        end), bit32.bxor(u5 + 909090, game.ReplicatedStorage.Modules.Net.seed:InvokeServer() * 2), _Head, u17)
                    end
                end)
            end
        end
    end
end)

_G.BringMonster = true
v496:AddToggle({Name = "Bring Mob", Description = "", Default = true, Callback = function(v)
    _G.BringMonster = v
end})
task.spawn(function()
    while task.wait(0.2) do
        if _G.BringMonster and not PlayerNearby() then
            pcall(function()
                local root = Plr.Character.HumanoidRootPart
                local mobs, anchor, best = {}, nil, 320
                for _, mob in ipairs(workspace.Enemies:GetChildren()) do
                    local hum, hrp = mob:FindFirstChild("Humanoid"), mob:FindFirstChild("HumanoidRootPart")
                    if hum and hrp and hum.Health > 0 then
                        local d = (hrp.Position - root.Position).Magnitude
                        if d <= 320 then
                            table.insert(mobs, mob)
                            if d <= best then anchor, best = mob, d end
                        end
                    end
                end
                if not anchor then return end
                local pos = anchor.HumanoidRootPart.CFrame
                for _, mob in ipairs(mobs) do
                    if mob.Name == anchor.Name then
                        mob.HumanoidRootPart.CFrame = pos
                        mob.HumanoidRootPart.CanCollide = false
                        mob.HumanoidRootPart.Size = Vector3.new(60, 60, 60)
                    end
                end
                if sethiddenproperty then sethiddenproperty(Plr, "SimulationRadius", math.huge) end
            end)
        end
    end
end)

local Players = game:GetService("Players")
local l_LocalPlayer_18 = Players.LocalPlayer

-- arquivos de save
local SPEED_SAVE_FILE = "walkspeed_save.txt"
local JUMP_SAVE_FILE = "jump_save.txt"

-- carrega valores salvos
if isfile(SPEED_SAVE_FILE) then
	getgenv().WalkSpeedValue = tonumber(readfile(SPEED_SAVE_FILE)) or 58
else
	getgenv().WalkSpeedValue = 58
end

if isfile(JUMP_SAVE_FILE) then
	getgenv().JumpValue = tonumber(readfile(JUMP_SAVE_FILE)) or 58
else
	getgenv().JumpValue = 58
end

local function v1135(v1133)
	local v1134 = v1133:WaitForChild("Humanoid", 5)
	if v1134 then
		v1134.WalkSpeed = getgenv().WalkSpeedValue
		v1134.JumpPower = getgenv().JumpValue

		v1134:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
			v1134.WalkSpeed = getgenv().WalkSpeedValue
		end)

		v1134:GetPropertyChangedSignal("JumpPower"):Connect(function()
			v1134.JumpPower = getgenv().JumpValue
		end)
	end
end

l_LocalPlayer_18.CharacterAdded:Connect(function(v1136)
	v1135(v1136)
end)

if l_LocalPlayer_18.Character then
	v1135(l_LocalPlayer_18.Character)
end

v496:AddSlider({
	Title = "Speed",
	Min = 26,
	Max = 300,
	Default = getgenv().WalkSpeedValue,
	Callback = function(v1137)
		getgenv().WalkSpeedValue = v1137
		writefile(SPEED_SAVE_FILE, tostring(v1137))

		local v1138 = l_LocalPlayer_18.Character and l_LocalPlayer_18.Character:FindFirstChild("Humanoid")
		if v1138 then
			v1138.WalkSpeed = v1137
		end
	end
})

v496:AddSlider({
	Title = "Jump",
	Min = 50,
	Max = 500,
	Default = getgenv().JumpValue,
	Callback = function(v1139)
		getgenv().JumpValue = v1139
		writefile(JUMP_SAVE_FILE, tostring(v1139))

		local v1140 = l_LocalPlayer_18.Character and l_LocalPlayer_18.Character:FindFirstChild("Humanoid")
		if v1140 then
			v1140.JumpPower = v1139
		end
	end
})

local lavaConnection
local function RemoveLavaPart(obj)
    if obj:IsA("BasePart") and obj.Name:lower():find("lava") then
        pcall(obj.Destroy, obj)
    end
end
v496:AddToggle({Name = "Delete Lava", Description = "", Default = false, Callback = function(v)
    if lavaConnection then lavaConnection:Disconnect() lavaConnection = nil end
    if not v then return end
    lavaConnection = workspace.DescendantAdded:Connect(function(obj)
        task.defer(RemoveLavaPart, obj)
    end)
    for _, obj in ipairs(workspace:GetDescendants()) do
        RemoveLavaPart(obj)
    end
end})

_G.WalkWater = true
v496:AddToggle({Title = "Walk on Water", Default = true, Callback = function(v)
    _G.WalkWater = v
end})
task.spawn(function()
    while task.wait(0.2) do
        pcall(function()
            local plane = workspace.Map["WaterBase-Plane"]
            local size = Vector3.new(1000, _G.WalkWater and 112 or 80, 1000)
            if plane.Size ~= size then plane.Size = size end
        end)
    end
end)

v496:AddToggle({
    Title = "Auto Active Race V3",
    Description = "",
    Value = false,
    Callback = function(v1171)
        _G.AutoRaceV3 = v1171
    end
})
spawn(function()
    while wait() do
        pcall(function()
            if _G.AutoRaceV3 then
                game:GetService("ReplicatedStorage").Remotes.CommE:FireServer("ActivateAbility")
            end
        end)
    end
end)
_G.AutoRaceV4 = false

v496:AddToggle({
    Title = "Auto Active Race V4",
    Description = "",
    Value = false,
    Callback = function(state)
        _G.AutoRaceV4 = state
    end
})

spawn(function()
    while task.wait(0.5) do
        if _G.AutoRaceV4 then
            pcall(function()

                local player = game.Players.LocalPlayer
                local char = player.Character
                if not char then return end

                local energy = char:FindFirstChild("RaceEnergy")
                local transformed = char:FindFirstChild("RaceTransformed")

                if energy and transformed then
                    if energy.Value >= 1 and not transformed.Value then
                        
                        local vim = game:GetService("VirtualInputManager")
                        vim:SendKeyEvent(true, Enum.KeyCode.Y, false, game)
                        task.wait(0.1)
                        vim:SendKeyEvent(false, Enum.KeyCode.Y, false, game)

                        task.wait(5)
                    end
                end

            end)
        end
    end
end)

local _ = v496:AddSection({"Reset Stats , Random Race"})
v496:AddButton({
    Title = "buy Ghoul",
    Description = "",
    Callback = function()
        local v1162 = {[1] = "Ectoplasm", [2] = "Change", [3] = 4}
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(v1162))
    end
})
v496:AddButton({
    Title = "buy Cyborg",
    Description = "",
    Callback = function()
        local v1163 = {[1] = "CyborgTrainer", [2] = "Buy"}
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack(v1163))
    end
})
v496:AddButton({
    Title = "Reset Stats 2,500F",
    Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BlackbeardReward", "Refund", "1")
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BlackbeardReward", "Refund", "2")
    end
})
v496:AddButton({
    Title = "Random Race 3,000F",
    Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BlackbeardReward", "Reroll", "1")
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BlackbeardReward", "Reroll", "2")
    end
})


local _ = v496:AddSection({"Teleport Sea"})
v496:AddButton({
    Name = "Sea 1",
    Description = "",
    Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelMain")
    end
})
v496:AddButton({
    Name = "Sea 2",
    Description = "",
    Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelDressrosa")
    end
})
v496:AddButton({
    Name = "Sea 3",
    Description = "",
    Callback = function()
        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("TravelZou")
    end
})



v496:AddSection({"Status"})

local TyrantStatus = v496:AddParagraph({
    Title = "Tyrant of the Skies",
    Desc = "Status: "
})
spawn(function()
    pcall(function()
        while task.wait(2) do
            if game:GetService("Workspace").Enemies:FindFirstChild("Tyrant of the Skies") then
                TyrantStatus:SetDesc("Status : ✅️")
            else
                TyrantStatus:SetDesc("Status : ❌️")
            end
        end
    end)
end)
local CheckRip = v496:AddParagraph({
    Title = "Rip_Indra",
    Desc = "Status: "
})
spawn(function()
    while task.wait(2) do
        pcall(function()
            if game:GetService("ReplicatedStorage"):FindFirstChild("rip_indra True Form") 
            or game:GetService("Workspace").Enemies:FindFirstChild("rip_indra") then
                CheckRip:SetDesc("Status : ✅️")
            else
                CheckRip:SetDesc("Status : ❌️")
            end
        end)
    end
end)
local CheckDoughKing = v496:AddParagraph({
    Title = "Dough King",
    Desc = "Status: "
})
spawn(function()
    while task.wait(2) do
        pcall(function()
            if game:GetService("ReplicatedStorage"):FindFirstChild("Dough King") 
            or game:GetService("Workspace").Enemies:FindFirstChild("Dough King") then
                CheckDoughKing:SetDesc("Status : ✅️")
            else
                CheckDoughKing:SetDesc("Status : ❌️")
            end
        end)
    end
end)
local EliteHunter = v496:AddParagraph({
    Title = "Elite Hunter",
    Desc = "Status: "
})
spawn(function()
    while task.wait(2) do
        pcall(function()
            local rs = game:GetService("ReplicatedStorage")
            local ws = game:GetService("Workspace").Enemies
            local progress = rs.Remotes.CommF_:InvokeServer("EliteHunter", "Progress")
            if rs:FindFirstChild("Diablo") or rs:FindFirstChild("Deandre") or rs:FindFirstChild("Urban")
            or ws:FindFirstChild("Diablo") or ws:FindFirstChild("Deandre") or ws:FindFirstChild("Urban") then
                EliteHunter:SetDesc("Status : ✅️ | Killed: " .. progress)
            else
                EliteHunter:SetDesc("Status : ❌️ | Killed: " .. progress)
            end
        end)
    end
end)
local Pullever = v496:AddParagraph({
    Title = "Pull Lever",
    Desc = "Status: "
})
spawn(function()
    while task.wait(2) do
        pcall(function()
            if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CheckTempleDoor") then
                Pullever:SetDesc("✅")
            else
                Pullever:SetDesc("❌")
            end
        end)
    end
end)
local FM = v496:AddParagraph({
    Title = "Full Moon",
    Desc = ""
})
spawn(function()
    while task.wait(2) do
        pcall(function()
            local moonId = game:GetService("Lighting").Sky.MoonTextureId
            if moonId == "http://www.roblox.com/asset/?id=9709149431" then
                FM:SetDesc("Moon: 5/5")
            elseif moonId == "http://www.roblox.com/asset/?id=9709149052" then
                FM:SetDesc("Moon: 4/5")
            elseif moonId == "http://www.roblox.com/asset/?id=9709143733" then
                FM:SetDesc("Moon: 3/5")
            elseif moonId == "http://www.roblox.com/asset/?id=9709150401" then
                FM:SetDesc("Moon: 2/5")
            elseif moonId == "http://www.roblox.com/asset/?id=9709149680" then
                FM:SetDesc("Moon: 1/5")
            else
                FM:SetDesc("Moon: 0/5")
            end
        end)
    end
end)
local LegendarySword = v496:AddParagraph({
    Title = "Legendary Sword",
    Desc = "Status: "
})
spawn(function()
    pcall(function()
        while task.wait(2) do
            local rs = game:GetService("ReplicatedStorage").Remotes.CommF_   
            if rs:InvokeServer("LegendarySwordDealer", "1") then
                LegendarySword:SetDesc("Shisui")
            elseif rs:InvokeServer("LegendarySwordDealer", "2") then
                LegendarySword:SetDesc("Wando")
            elseif rs:InvokeServer("LegendarySwordDealer", "3") then
                LegendarySword:SetDesc("Saddi")
            else
                LegendarySword:SetDesc("Not Found Legend Swords")
            end
        end
    end)
end)
local Bone = v496:AddParagraph({
    Title = "Bone",
    Desc = ""
})
spawn(function()
    pcall(function()
        while task.wait(2) do
            local bones = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Check")
            Bone:SetDesc("You Have : " .. tostring(bones) .. " Bones")
        end
    end)
end)



return v466
]====]

local Directory = "https://raw.githubusercontent.com/nguyentiendat26062010-jpg/Dshub/refs/heads/main/Dshub.txt"

local Config = {
    KeyFile = "Quantum Onyx Hub/Key.json",
    KeyLinks = {
        Lootlabs = "https://flowauth.net/reward/e4072a6b4b6a6852588eda32f85b4c24",
        Linkvertise = "https://flowauth.net/reward/e4072a6b4b6a6852588eda32f85b4c24",
    },
    Luarmor = {
        KeyLength = 32,
        ScriptId = "0ae9fe4cf963e3a13d25eed0e2ce5940",
        Sdk = "https://sdkapi-public.luarmor.net/library.lua",
        Loader = "https://api.luarmor.net/files/v4/loaders/0ae9fe4cf963e3a13d25eed0e2ce5940.lua",
    },
    FlowAuth = {
        KeyLength = 28,
        Cooldown = 120,
        Loader = "https://flowauth.net/v1/loaders/QuantumOnyxNEXT.lua",
        Timeout = 25,
    },
    FreeScripts = {
        [994732206] = Directory .. "/BloxFruits.lua",
        [9186719164] = Directory .. "/SailorPiece.lua",
        [8191429227] = Directory .. "/CutTrees.lua",
    },
}

local Logos = {
    Quantum = "rbxassetid://92346922371118",
    Lootlabs = "rbxassetid://77966747286275",
    Linkvertise = "rbxassetid://95349302036454",
    ["Unlock premium"] = "rbxassetid://91060453625443",
    ["Play free version"] = "rbxassetid://96455029881340",
    ["Get a key"] = "rbxassetid://95358060640270",
    ["Join Discord"] = "rbxassetid://104637180786371",
    Close = "rbxassetid://99498012187507",
    Back = "rbxassetid://110003989359207",
    Shown = "rbxassetid://111977003244319",
    Hidden = "rbxassetid://121369439889623",
    Spark = "rbxassetid://84709326560966",
}

local LuarmorMessages = {
    sdk_unreachable = "Could not reach the key servers. Try again.",
    check_error = "Verification failed. Try again.",
    KEY_HWID_LOCKED = "This key is linked to another device. Reset its HWID.",
    KEY_EXPIRED = "This key has expired. Get a new one.",
    KEY_BANNED = "This key is banned.",
    KEY_INCORRECT = "Key not found. Check it and try again.",
    KEY_INVALID = "Key not found. Check it and try again.",
}

local Theme = {
    Base = Color3.fromRGB(0, 0, 0),
    Deep = Color3.fromRGB(8, 20, 38),
    Line = Color3.fromRGB(24, 54, 92),
    Accent = Color3.fromRGB(50, 149, 255),
    Text = Color3.fromRGB(246, 241, 235),
    Soft = Color3.fromRGB(200, 216, 234),
    Muted = Color3.fromRGB(130, 155, 184),
    Pass = Color3.fromRGB(92, 240, 170),
    Fail = Color3.fromRGB(255, 92, 72),
    Warn = Color3.fromRGB(255, 196, 84),
}

local Faces = {
    Menu = Font.new("rbxasset://fonts/families/Kanit.json", Enum.FontWeight.Medium, Enum.FontStyle.Italic),
    Body = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium),
    Mono = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Medium),
}

local Layouts = {
    Tall = { Size = Vector2.new(420, 540), Edge = 440, Logo = Vector2.new(152, 102), LogoWidth = 212, Banner = Vector2.new(620, 198), Fade = 90, Body = Vector2.new(48, 198), Footer = Vector2.new(48, 494) },
    Wide = { Size = Vector2.new(640, 330), Edge = 610, Logo = Vector2.new(130, 136), LogoWidth = 192, Banner = Vector2.new(330, 340), Fade = 0, Body = Vector2.new(256, 22), Footer = Vector2.new(36, 272) },
}

local Services = setmetatable({}, {
    __index = function(self, Name: string)
        local Service = game:GetService(Name)
        rawset(self, Name, Service)
        return Service
    end,
})

local LocalPlayer = Services.Players.LocalPlayer

local KeyStore = {}

function KeyStore:Write(Data: { [string]: string })
    pcall(function()
        if not isfolder(Config.Folder) then makefolder(Config.Folder) end
        writefile(Config.KeyFile, Services.HttpService:JSONEncode(Data))
    end)
end

function KeyStore:Read(): string
    local Loaded, Data = pcall(function()
        return isfile(Config.KeyFile) and Services.HttpService:JSONDecode(readfile(Config.KeyFile))
    end)
    return Loaded and type(Data) == "table" and Data.key and (tostring(Data.key):gsub("%s+", "")) or ""
end

local function GetHwid(): string
    local Loaded, Hwid = pcall(function()
        return (gethwid or get_hwid)()
    end)
    if not Loaded or not Hwid or tostring(Hwid) == "" then
        Loaded, Hwid = pcall(function()
            return Services.RbxAnalyticsService:GetClientId()
        end)
    end
    return Loaded and tostring(Hwid) or tostring(LocalPlayer.UserId)
end

local function Notify(Title: string, Text: string)
    pcall(function()
        Services.StarterGui:SetCore("SendNotification", { Title = Title, Text = Text, Duration = 5 })
    end)
end

local function FormatExpire(Expire: number): string
    if Expire <= 0 then return "Lifetime" end
    local Left = math.max(Expire - os.time(), 0)
    local Days, Hours, Minutes = Left // 86400, Left % 86400 // 3600, Left % 3600 // 60
    return Days > 0 and `{Days}d {Hours}h` or Hours > 0 and `{Hours}h {Minutes}m` or `{Minutes}m`
end

local Launcher = { Closed = false, Failed = false, Queue = {} :: { () -> () } }

function Launcher:Listen()
    repeat
        task.wait(0.1)
        local Job = table.remove(self.Queue, 1)
        if Job then task.spawn(Job) end
    until self.Closed and #self.Queue == 0
end

function Launcher:Booting(): boolean
    local Began = getgenv().QuantumBoot
    return Began ~= nil and os.clock() - Began < 180
end

function Launcher:Load(Url: string)
    table.insert(self.Queue, function()
        local Loaded, Reply = pcall(function()
            loadstring(game:HttpGet(Url))()
        end)
        if not Loaded then warn("[Quantum Onyx] " .. tostring(Reply)) end
    end)
end

local Auth = {}

function Auth:CheckLuarmor(Key: string): (boolean, any)
    local Loaded, Sdk = pcall(function()
        return loadstring(game:HttpGet(Config.Luarmor.Sdk))()
    end)
    if not Loaded or type(Sdk) ~= "table" then return false, "sdk_unreachable" end

    Sdk.script_id = Config.Luarmor.ScriptId
    local Checked, Reply = pcall(function()
        return Sdk.check_key(Key)
    end)
    if not Checked or type(Reply) ~= "table" then return false, "check_error" end
    if Reply.code ~= "KEY_VALID" then return false, Reply.code end

    local Data = Reply.data or {}
    local Expire = Data.auth_expire or 0
    if Expire > 0 and Expire <= os.time() then return false, "KEY_EXPIRED" end
    return true, Data
end

function Auth:LoadFlowAuth(Key: string): (boolean, string?, string?)
    local Fetched, Page = pcall(request, { Url = Config.FlowAuth.Loader, Method = "GET" })
    local Chunk = Fetched and Page.StatusCode == 200 and loadstring(Page.Body)
    if not Chunk then return false, Fetched and Page.StatusCode == 429 and "rate_limited" or "unreachable" end

    local Env = getgenv()
    local Active, Api = Env.QuantumOnyxActive, Env.QO_API
    local Finished, Closed, Accepted, Reply = false, false, true, nil
    table.insert(Launcher.Queue, function()
        Env.QuantumBoot = os.clock()
        Accepted, Reply = pcall(Chunk, Key)
        Launcher.Failed = not Accepted
        Env.QuantumBoot = nil
        Finished = true
        if Closed and not Accepted then
            warn("[Quantum Onyx] " .. tostring(Reply))
            Notify("Script stopped", "It stopped while loading. Run it again.")
        end
    end)

    local Began = os.clock()
    repeat
        task.wait(0.1)
        local Started = Env.QuantumOnyxActive and (not Active or Env.QO_API ~= Api)
    until Finished or Started or os.clock() - Began >= Config.FlowAuth.Timeout
    Closed = Accepted
    if Accepted then return true end
    warn("[Quantum Onyx] " .. tostring(Reply))
    return false, tostring(Reply):match("%[FlowAuthError:([%w_]+)%]") or "load_failed", (tostring(Reply):gsub("^.*%[FlowAuthError:[%w_]+%]%s*", ""))
end

function Auth:ShareLuarmorKey(Key: string, Data: any)
    local Env = getgenv()
    Env.script_key = Key
    Env.key = Key
    Env.key_expire = Data.auth_expire or 0
    Env.key_note = Data.note or ""
    Env.key_executions = Data.total_executions or 0
    _G.script_key = Key
    shared.script_key = Key
    pcall(function()
        getrenv().script_key = Key
    end)
end

function Auth:Detect(Key: string): string?
    if Key:lower():find("quantumonyx", 1, true) then return "FlowAuth" end
    if Key:find("%W") then return nil end
    return #Key == Config.Luarmor.KeyLength and "Luarmor" or #Key == Config.FlowAuth.KeyLength and "FlowAuth" or nil
end

function Auth:ResolveLuarmor(Key: string, Hooks: Hooks, Began: number)
    local Valid, Reply = self:CheckLuarmor(Key)
    if not Valid then
        if Reply ~= "sdk_unreachable" and Reply ~= "check_error" then KeyStore:Write({}) end
        return Hooks.OnRejected(LuarmorMessages[Reply] or LuarmorMessages.KEY_INVALID)
    end

    KeyStore:Write({ key = Key })
    self:ShareLuarmorKey(Key, Reply)
    Hooks.OnUnlocked("Luarmor", Reply.auth_expire or 0, string.format("%.2fs", os.clock() - Began))
    Launcher:Load(Config.Luarmor.Loader)
end

function Auth:WaitTurn(Hooks: Hooks): boolean
    local Env = getgenv()
    while (Env.QuantumCooldown or 0) > os.time() do
        if Launcher.Closed then return false end
        Hooks.OnWait(Env.QuantumCooldown - os.time())
        task.wait(1)
    end
    return not Launcher.Closed
end

function Auth:ResolveFlowAuth(Key: string, Hooks: Hooks, Began: number)
    local Env = getgenv()
    if Env.QuantumRejected == Key then return Hooks.OnRejected(LuarmorMessages.KEY_INVALID) end

    local Accepted, Code, Detail
    for i = 1, 3 do
        if not self:WaitTurn(Hooks) then return end
        Hooks.OnStage("Checking your key...")
        Accepted, Code, Detail = self:LoadFlowAuth(Key)
        if Code ~= "rate_limited" then break end
        Env.QuantumCooldown = os.time() + Config.FlowAuth.Cooldown
    end

    if Accepted then
        KeyStore:Write({ key = Key })
        return Hooks.OnUnlocked("FlowAuth", 0, string.format("%.2fs", os.clock() - Began))
    end
    if Code == "rate_limited" then return Hooks.OnRejected("Too many attempts. Try again in a few minutes.") end
    if Code == "unreachable" then return Hooks.OnRejected(LuarmorMessages.sdk_unreachable) end
    if Code == "load_failed" then return Hooks.OnRejected("The script stopped while loading. Try again.") end

    if Code == "invalid_key" then Env.QuantumRejected = Key end
    KeyStore:Write({})
    Hooks.OnRejected(Code == "invalid_key" and LuarmorMessages.KEY_INVALID or Detail or LuarmorMessages.check_error)
end

function Auth:Resolve(Key: string, Hooks: Hooks)
    local Provider = self:Detect(Key)
    if not Provider then return Hooks.OnRejected("That doesn't look like a full key. Copy it again.") end

    if Provider == "Luarmor" then Hooks.OnStage("Checking your key...") end
    self["Resolve" .. Provider](self, Key, Hooks, os.clock())
end

local function Tween(Target: Instance, Time: number, Props: { [string]: any }, Style: Enum.EasingStyle?, Direction: Enum.EasingDirection?)
    Services.TweenService:Create(Target, TweenInfo.new(Time, Style or Enum.EasingStyle.Quint, Direction or Enum.EasingDirection.Out), Props):Play()
end

local function New(Class: string, Props: { [string]: any }, Children: { Instance }?): any
    local Object = Instance.new(Class)
    if Object:IsA("GuiObject") then Object.BorderSizePixel = 0 end
    for k, v in Props do
        if k ~= "Parent" then (Object :: any)[k] = v end
    end
    for _, v in Children or {} do
        v.Parent = Object
    end
    Object.Parent = Props.Parent
    return Object
end

local function Label(Text: string, Position: UDim2, Size: UDim2, TextSize: number, Color: Color3, FontFace: Font, Parent: Instance): TextLabel
    return New("TextLabel", {
        BackgroundTransparency = 1,
        FontFace = FontFace,
        Position = Position,
        Size = Size,
        Text = Text,
        TextColor3 = Color,
        TextSize = TextSize,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = Parent,
    })
end

local Pill = {}

function Pill:Build()
    self.Began = getgenv().QuantumBoot or os.clock()
    self.Gui = New("ScreenGui", { Name = "QuantumPill", DisplayOrder = 998, ResetOnSpawn = false })
    self.Lit = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.35, 0.35), NumberSequenceKeypoint.new(1, 0.8) })
    self.Flow = New("UIGradient", { Transparency = self.Lit })
    self.Stroke = New("UIStroke", { Color = Theme.Accent, Thickness = 1.5 }, { self.Flow })
    self.Haze = New("UIGradient", { Transparency = NumberSequence.new(0.72, 1) })
    self.Halo = New("UIStroke", { Color = Theme.Accent, Thickness = 4 }, { self.Haze })
    self.Box = New("Frame", {
        AnchorPoint = Vector2.new(0.5, 0),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.06,
        Position = UDim2.new(0.5, 0, 0, -120),
        Size = UDim2.fromOffset(290, 52),
        Parent = self.Gui,
    }, { New("UICorner", { CornerRadius = UDim.new(0, 10) }), New("UIGradient", { Color = ColorSequence.new(Theme.Base, Theme.Deep) }), self.Stroke })
    New("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = self.Box }, { New("UICorner", { CornerRadius = UDim.new(0, 10) }), self.Halo })
    New("ImageLabel", { BackgroundTransparency = 1, Image = Logos.Quantum, Position = UDim2.fromOffset(12, 9), ScaleType = Enum.ScaleType.Fit, Size = UDim2.fromOffset(40, 30), Parent = self.Box })
    self.Title = Label("", UDim2.fromOffset(62, 7), UDim2.new(1, -108, 0, 18), 16, Theme.Text, Faces.Body, self.Box)
    self.Detail = Label("", UDim2.fromOffset(62, 25), UDim2.new(1, -74, 0, 15), 13, Theme.Muted, Faces.Body, self.Box)
    self.Clock = Label("0s", UDim2.new(1, -52, 0, 7), UDim2.fromOffset(40, 18), 13, Theme.Soft, Faces.Body, self.Box)
    self.Clock.TextXAlignment = Enum.TextXAlignment.Right
    local Line = New("Frame", { BackgroundColor3 = Theme.Line, BackgroundTransparency = 0.5, ClipsDescendants = true, Position = UDim2.new(0, 12, 1, -6), Size = UDim2.new(1, -24, 0, 2), Parent = self.Box })
    self.Fill = New("Frame", { BackgroundColor3 = Theme.Accent, Parent = Line })
    self.Sweep = Services.TweenService:Create(self.Fill, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1), { Position = UDim2.fromScale(1, 0) })
    self.Gui.Parent = getgenv().HIDEUI or gethui and gethui() or Services.CoreGui
    Tween(self.Box, 0.4, { Position = UDim2.new(0.5, 0, 0, 10) })
    for _, v in { self.Flow, self.Haze } do
        Services.TweenService:Create(v, TweenInfo.new(3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), { Rotation = 360 }):Play()
    end
    task.spawn(function(Gui: ScreenGui)
        while self.Gui == Gui do
            self.Clock.Text = `{math.floor(os.clock() - self.Began)}s`
            task.wait(0.5)
        end
    end, self.Gui)
end

function Pill:Show(Title: string, Detail: string, Color: Color3, Amount: number?)
    if not self.Gui then self:Build() end
    self.Title.Text = Title
    self.Detail.Text = Detail
    self.Clock.Visible = Amount == nil
    Tween(self.Stroke, 0.25, { Color = Color })
    Tween(self.Halo, 0.25, { Color = Color })
    self.Flow.Transparency = Amount == 1 and NumberSequence.new(0) or self.Lit
    Tween(self.Fill, 0.25, { BackgroundColor3 = Color })
    if Amount then
        self.Sweep:Cancel()
        self.Fill.Position = UDim2.new()
        Tween(self.Fill, 0.3, { Size = UDim2.fromScale(Amount, 1) })
    elseif self.Sweep.PlaybackState ~= Enum.PlaybackState.Playing then
        self.Fill.Position = UDim2.fromScale(-0.35, 0)
        self.Fill.Size = UDim2.fromScale(0.35, 1)
        self.Sweep:Play()
    end
end

function Pill:Hide()
    if not self.Gui then return end
    self.Sweep:Cancel()
    Tween(self.Box, 0.3, { Position = UDim2.new(0.5, 0, 0, -120) }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
    task.delay(0.35, self.Gui.Destroy, self.Gui)
    self.Gui = nil
end

function Pill:Track(Delay: number)
    task.spawn(function()
        task.wait(Delay)
        local Tracked = Launcher:Booting()
        while Launcher:Booting() do
            self:Show("Loading Dshub", "This can take up to a minute", Theme.Accent)
            task.wait(0.5)
        end
        if Tracked and not getgenv().QuantumBoot and not Launcher.Failed then
            self:Show("Dshub is ready", "Everything is loaded", Theme.Pass, 1)
            task.wait(1.5)
        end
        self:Hide()
    end)
end

local Interface = {}
Interface.__index = Interface

function Interface.new()
    local self = setmetatable({ Busy = false, Firsts = {}, Pages = {}, Rest = NumberSequence.new(0.7, 0) }, Interface)

    self.Gui = New("ScreenGui", {
        Name = "KL_" .. math.random(1e6),
        ClipToDeviceSafeArea = false,
        DisplayOrder = 999,
        IgnoreGuiInset = true,
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    })
    self.Backdrop = New("Frame", {
        Active = true,
        BackgroundColor3 = Theme.Base,
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(-200, -200),
        Size = UDim2.new(1, 400, 1, 400),
        Parent = self.Gui,
    })
    self.Stage = New("Frame", {
        AnchorPoint = Vector2.new(0, 0.5),
        BackgroundTransparency = 1,
        Parent = self.Gui,
    })
    self.Scale = New("UIScale", { Parent = self.Stage })

    self:BuildSlab()
    self.Logo = New("ImageLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        Image = Logos.Quantum,
        ScaleType = Enum.ScaleType.Fit,
        Parent = self.Stage,
    })
    self.Body = New("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(320, 282), Parent = self.Stage })
    self:BuildInput()
    self:BuildMenus()
    task.spawn(Services.ContentProvider.PreloadAsync, Services.ContentProvider, { self.Pages[2] })
    self.Unlock = self.Firsts[1]
    self:Select(self.Unlock, 1)
    self:BuildFooter()

    self.Gui.Parent = getgenv().HIDEUI or gethui and gethui() or Services.CoreGui
    self:Fit()
    self.Gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() self:Fit() end)
    self.Stage.Position = self.Away
    Tween(self.Backdrop, 0.3, { BackgroundTransparency = 0.7 })
    Tween(self.Stage, 0.45, { Position = UDim2.fromScale(0, 0.5) })
    return self
end

function Interface:Fit()
    local Screen = self.Gui.AbsoluteSize
    local Layout = Screen.Y < 500 and Screen.X > Screen.Y and Layouts.Wide or Layouts.Tall
    local Scale = math.min(Screen.X / Layout.Size.X, Screen.Y / Layout.Size.Y, 1.6)

    self.Scale.Scale = Scale
    self.Away = UDim2.new(0, -(Layout.Edge + 130) * Scale, 0.5, 0)
    self.Stage.Size = UDim2.fromOffset(Layout.Size.X, Layout.Size.Y)
    self.Slab.Position = UDim2.fromOffset(Layout.Edge - 440, Layout.Size.Y / 2 - 94)
    self.Edge.Size = UDim2.fromOffset(4 / Scale, Screen.Y / Scale * 1.06)
    self:PlaceBanner(Layout, Screen.Y / Scale)
    self.Body.Position = UDim2.fromOffset(Layout.Body.X, Layout.Body.Y)
    self.Footer.Position = UDim2.fromOffset(Layout.Footer.X, Layout.Footer.Y)
    self.Logo.Position = UDim2.fromOffset(Layout.Logo.X, Layout.Logo.Y)
    self.Logo.Size = UDim2.fromOffset(Layout.LogoWidth, Layout.LogoWidth * 0.755)
end

function Interface:BuildSlab()
    self.Slab = New("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Color3.new(1, 1, 1),
        Rotation = 12,
        Size = UDim2.fromOffset(900, 1600),
        Parent = self.Stage,
    }, { New("UIGradient", { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Theme.Base), ColorSequenceKeypoint.new(0.6, Theme.Base), ColorSequenceKeypoint.new(1, Theme.Deep) }) }) })
    New("Frame", {
        BackgroundColor3 = Theme.Base,
        Position = UDim2.fromScale(1, 0),
        Size = UDim2.new(0, 70, 1, 0),
        Parent = self.Slab,
    }, { New("UIGradient", { Transparency = NumberSequence.new(0.45, 1) }) })

    self.BannerFade = New("UIGradient", { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(0.6, 0.65), NumberSequenceKeypoint.new(1, 1) }) })
    self.Banner = New("ImageLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        Image = `rbxthumb://type=GameThumbnail&id={game.PlaceId}&w=768&h=432`,
        ImageColor3 = Theme.Soft,
        Rotation = -12,
        ScaleType = Enum.ScaleType.Crop,
    }, { self.BannerFade })
    self.Clip = New("CanvasGroup", { AnchorPoint = Vector2.new(1, 0.5), BackgroundTransparency = 1, Parent = self.Slab }, { self.Banner })

    self.Edge = New("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Theme.Accent,
        BackgroundTransparency = 0.4,
        Position = UDim2.fromScale(1, 0.5),
        Parent = self.Slab,
    }, { New("UIGradient", { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) }) }) })
    self.Halo = New("Frame", {
        AnchorPoint = Vector2.new(0.5, 0),
        BackgroundColor3 = Theme.Accent,
        BackgroundTransparency = 1,
        Position = UDim2.fromScale(0.5, 0),
        Size = UDim2.new(0, 12, 1, 0),
        Parent = self.Edge,
    }, { New("UIGradient", { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.8), NumberSequenceKeypoint.new(1, 1) }) }) })
    self.Spark = New("ImageLabel", {
        AnchorPoint = Vector2.new(0.5, 0),
        BackgroundTransparency = 1,
        Image = Logos.Spark,
        ImageColor3 = Theme.Text,
        Size = UDim2.new(0, 10, 0.22, 0),
        Visible = false,
        Parent = self.Edge,
    })
    self.SparkMotion = Services.TweenService:Create(self.Spark, TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1), { Position = UDim2.fromScale(0.5, -0.22) })
end

function Interface:PlaceBanner(Layout: any, Height: number)
    local Top = math.min((Layout.Size.Y - Height) / 2, 0)
    local Bottom = Layout.Fade == 0 and Layout.Size.Y - Top or Layout.Banner.Y
    local Offset = Vector2.new(Layout.Banner.X / 2 - 60 - Layout.Edge + 440, (Top + Bottom) / 2 - Layout.Size.Y / 2 + 94)
    local Cos, Sin = math.cos(math.rad(12)), math.sin(math.rad(12))
    local Center = Vector2.new(Offset.X * Cos + Offset.Y * Sin, Offset.Y * Cos - Offset.X * Sin)
    local Size = Vector2.new(Layout.Banner.X, Bottom - Top)

    self.BannerFade.Rotation = Layout.Fade
    self.Banner.Size = UDim2.fromOffset(Size.X, Size.Y)
    self.Banner.Position = UDim2.new(1, Center.X - 450, 0.5, 0)
    self.Clip.Position = UDim2.new(1, 0, 0.5, Center.Y)
    self.Clip.Size = UDim2.fromOffset(450 - Center.X + (Size.X * Cos + Size.Y * Sin) / 2, Size.X * Sin + Size.Y * Cos)
end

function Interface:Ignite(Color: Color3, Dim: number)
    Tween(self.Edge, 0.3, { BackgroundColor3 = Color, BackgroundTransparency = Dim * 0.4 })
    Tween(self.Halo, 0.3, { BackgroundColor3 = Color, BackgroundTransparency = Dim })
end

function Interface:BuildInput()
    self.Status = Label("Free version • Press below to launch Dshub.", UDim2.fromOffset(0, 8), UDim2.fromOffset(320, 42), 15, Theme.Muted, Faces.Body, self.Body)
    self.Status.TextWrapped = true
    self.Status.TextYAlignment = Enum.TextYAlignment.Top
end

function Interface:Glow(Color: Color3, Transparency: number)
    self.Stroke.Color = Color
    Tween(self.Stroke, 0.2, { Transparency = Transparency })
end

function Interface:Reveal(Shown: boolean)
    self.Shown = Shown
    self.Eye.Image = Logos[Shown and "Shown" or "Hidden"]
    self.Input.TextTransparency = (Shown or self.Input.Text == "") and 0 or 1
    self.Mask.Text = Shown and "" or string.rep("•", math.min(#self.Input.Text, 30))
end

function Interface:Select(Title: TextLabel, Order: number)
    if self.Active == Title then return end
    if self.Active then self.Active.TextColor3 = Theme.Soft end
    self.Active = Title
    Title.TextColor3 = Theme.Text
    Tween(self.Cursor, 0.18, { Position = UDim2.fromOffset(0, 92 + (Order - 1) * 38) })
end

function Interface:Entry(Page: Frame, Order: number, Text: string, Callback: () -> ()): TextLabel
    local Button = New("TextButton", {
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, (Order - 1) * 38),
        Size = UDim2.fromOffset(320, 36),
        Text = "",
        Parent = Page,
    })
    New("ImageLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        Image = Logos[Text],
        Position = UDim2.fromOffset(24, 18),
        ScaleType = Enum.ScaleType.Fit,
        Size = UDim2.fromOffset(22, 22),
        Parent = Button,
    })
    local Title = Label(Text, UDim2.fromOffset(46, 0), UDim2.new(1, -46, 1, 0), 20, Theme.Soft, Faces.Menu, Button)

    Button.MouseEnter:Connect(function() self:Select(Title, Order) end)
    Button.Activated:Connect(Callback)
    return Title
end

function Interface:BuildMenus()
    self.Cursor = New("Frame", {
        BackgroundColor3 = Theme.Accent,
        Position = UDim2.fromOffset(0, 92),
        Size = UDim2.fromOffset(320, 36),
        Parent = self.Body,
    }, { New("UICorner", { CornerRadius = UDim.new(0, 6) }) })

    self.Pages[1] = New("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, 92),
        Size = UDim2.fromOffset(320, 76),
        Visible = true,
        ZIndex = 2,
        Parent = self.Body,
    })
    self.Firsts[1] = self:Entry(self.Pages[1], 1, "Play free version", function()
        self:LaunchFree()
    end)
    self:Entry(self.Pages[1], 2, "Close", function()
        self:Close()
    end)
end

function Interface:BuildFooter()
    self.Footer = New("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(210, 32), Parent = self.Stage })
    local Avatar = New("ImageLabel", { BackgroundColor3 = Theme.Line, Size = UDim2.fromOffset(32, 32), Parent = self.Footer }, { New("UICorner", { CornerRadius = UDim.new(1, 0) }) })
    Label(LocalPlayer.DisplayName, UDim2.fromOffset(42, 0), UDim2.fromOffset(168, 17), 15, Theme.Text, Faces.Body, self.Footer)
    Label(`HWID {GetHwid():sub(1, 8)}`, UDim2.fromOffset(42, 17), UDim2.fromOffset(168, 15), 12, Theme.Muted, Faces.Body, self.Footer)

    task.spawn(pcall, function()
        Avatar.Image = Services.Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
    end)
end

function Interface:Open(Page: number)
    for i, v in self.Pages do
        v.Visible = i == Page
    end
    self.Cursor.BackgroundTransparency = Page == 1 and 0 or 0.7
    self:Select(self.Firsts[Page], 1)
    self.Pages[Page].Position = UDim2.fromOffset(Page == 1 and -14 or 14, 92)
    Tween(self.Pages[Page], 0.2, { Position = UDim2.fromOffset(0, 92) })
end

function Interface:Say(Text: string, Color: Color3?)
    self.Status.Text = Text
    self.Status.TextColor3 = Color or Theme.Muted
end

function Interface:Finish(Color: Color3)
    self.Motion:Cancel()
    self.SparkMotion:Cancel()
    self.Flow.Rotation = 90
    self.Flow.Transparency = self.Rest
    self.Spark.Visible = false
    self:Ignite(Color, 0)
    self:Glow(Color, 0)
end

function Interface:Close()
    Launcher.Closed = true
    Tween(self.Backdrop, 0.3, { BackgroundTransparency = 1 })
    Tween(self.Stage, 0.3, { Position = self.Away }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    task.delay(0.35, self.Gui.Destroy, self.Gui)
end

function Interface:LaunchFree()
    if self.Busy then return end
    self.Busy = true
    self:Say("Starting Dshub...", Theme.Pass)
    self:Close()
    task.spawn(function()
        local ok, err = pcall(function()
            local chunk, compileError = loadstring(EmbeddedFreeScript)
            if type(chunk) ~= "function" then
                error("Dshub1 compile error: " .. tostring(compileError or "loadstring returned nil"), 0)
            end
            return chunk()
        end)
        if not ok then
            warn("[Dshub] " .. tostring(err))
            Notify("Dshub error", tostring(err))
        end
    end)
end

function Interface:Submit()
    local Key = self.Input.Text:gsub("%s+", "")
    if self.Busy then return end
    if Key == "" then return self:Say("Paste a key first.", Theme.Warn) end

    self.Busy = true
    self.Unlock.Text = "Checking key..."

    Auth:Resolve(Key, {
        OnWait = function(Left)
            self:Finish(Theme.Warn)
            self.Unlock.Text = "Waiting..."
            self:Say(`Too many attempts. Retrying by itself in {Left}s.`, Theme.Warn)
        end,
        OnStage = function(Text)
            self.Unlock.Text = "Checking key..."
            self.Flow.Transparency = NumberSequence.new(1, 0)
            self:Glow(Theme.Accent, 0)
            self.Motion:Play()
            self.Spark.Position = UDim2.fromScale(0.5, 1)
            self.Spark.Visible = true
            self.SparkMotion:Play()
            self:Ignite(Theme.Accent, 0)
            self:Say(Text, Theme.Text)
        end,
        OnUnlocked = function(Provider, Expire, Elapsed)
            self:Finish(Theme.Pass)
            self.Unlock.Text = "Unlocked"
            self:Say(`Key verified in {Elapsed}. Loading...`, Theme.Pass)
            Notify("Key verified", Provider == "Luarmor" and `Expires: {FormatExpire(Expire)}` or "Premium unlocked")
            task.wait(0.6)
            self:Close()
            Pill:Track(0)
        end,
        OnRejected = function(Text)
            self.Busy = false
            self.Unlock.Text = "Unlock premium"
            self:Finish(Theme.Fail)
            self:Say(Text, Theme.Fail)
            Notify("Could not unlock", Text)
        end,
    })
end

if Launcher:Booting() then
    return Notify("Already loading", "Dshub is already starting.")
end

Interface.new()
Launcher:Listen()