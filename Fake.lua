--[[
 .____                  ________ ___.    _____                           __                
 |    |    __ _______   \_____  \\_ |___/ ____\_ __  ______ ____ _____ _/  |_  ___________ 
 |    |   |  |  \__  \   /   |   \| __ \   __\  |  \/  ___// ___\\__  \\   __\/  _ \_  __ \
 |    |___|  |  // __ \_/    |    \ \_\ \  | |  |  /\___ \\  \___ / __ \|  | (  <_> )  | \/
 |_______ \____/(____  /\_______  /___  /__| |____//____  >\___  >____  /__|  \____/|__|   
         \/          \/         \/    \/                \/     \/     \/                   
          \_Welcome to LuaObfuscator.com   (Alpha 0.10.9) ~  Much Love, Ferib 

]]--

if not game:IsLoaded() then
	game.Loaded:Wait();
end
print("[Hub] >>> Script đã chạy");
local v0 = game:GetService("Players");
local v1 = game:GetService("ReplicatedStorage");
local v2 = game:GetService("RunService");
local v3 = game:GetService("UserInputService");
local v4 = game:GetService("VirtualUser");
local v5 = game:GetService("TeleportService");
local v6 = game:GetService("GuiService");
local v7 = game:GetService("CoreGui");
local v8 = v0.LocalPlayer;
local v9 = v8:WaitForChild("PlayerGui");
local v10 = table.unpack or unpack;
local v11 = (getgenv and getgenv()) or _G;
if v11.__WAZUZU_CLEANUP then
	pcall(v11.__WAZUZU_CLEANUP);
end
local v12 = {};
v11.__WAZUZU_TOKEN = v12;
local function v14()
	return v11.__WAZUZU_TOKEN == v12;
end
local v15 = {};
local function v16(v168)
	local FlatIdent_6E445 = 0;
	while true do
		if (FlatIdent_6E445 == 0) then
			table.insert(v15, v168);
			return v168;
		end
	end
end
local v17 = {HUB_NAME="W-azuzu Hub",SCRIPT_URL="",MUSIC_URL="https://raw.githubusercontent.com/Dan41/Roblox-Scripts/refs/heads/main/Youtube%20Music%20Player/YoutubeMusicPlayer.lua",ATTACK_DELAY=0.1,ATTACK_METHOD="fire",TOOL_REMOTE="Remote",COMBO_MAX=5,HOVER_OFFSET=Vector3.new(0, 7, 0),ISLAND_MARGIN=40,ISLAND_HEIGHT=60,FIXED_ISLAND_RADIUS=500,NO_MOB_TIMEOUT=8,QUEST_GRACE=3,PREFER_BOSS=true,DEFAULT_RANGE=50,DEFAULT_BRING_RADIUS=60,CLUSTER_DIST=35,BRING_MAX=12,NEAREST_FOLLOW_CHARACTER=false,FRUIT_PATTERN="fruit",ESP_INTERVAL=0.5,RANDOM_FRUIT_INTERVAL=2,FRUIT_SCAN_INTERVAL=1,CHESTS_FOLDER="Chests",TOUCH_DELAY=0.1,TOUCH_END_DELAY=0.05,HEIGHT_OFFSET=5.5,CANDY_TARGETS={Bandit=true,Trainee=true},SPAWN_POS={Trainee=Vector3.new(1068.0799560546875, 34.49700164794922, 1442.6820068359375),Bandit=Vector3.new(-2838, 41, 2147)},SWITCH_AREA_AFTER=12,NO_DAMAGE_TIMEOUT=1.5,PAUSE_FLY_TIME=1,TESTING_EVENT="TestingEvent",STAT_REMOTE="RequestAddStat",POINTS_NAME="AvaiablePoints",MISC_APPLY_INTERVAL=0.5};
local v18 = {"Melee","Blox Fruit","Sword","Gun"};
local v19 = {"Melee","Defense","Sword","Gun","Blox Fruit"};
local v20 = {{title="Sword",remote="SwordDealerRequest",items={"Katana","Cutlass","Dual Katana","Iron Mace","Triple Katana","Pipe","Dual-Headed Blade","Soul Cane","Bisento"}},{title="Gun",remote="GunDealerRequest",items={"Flintlock","Slingshot","Musket","Refined Slingshot","Refined Flintlock","Cannon"}},{title="Fighting Style",remote="FightStyleRequest",items={"Black Leg","Electric","Water Kung Fu"}}};
local v21 = {remote="AbilityTeacherRequest",items={"Geppo","Buso","FlashStep"}};
local v22 = {{island="Windmill",from=1,to=10,npc="Bandit Quest Giver",quest="BanditQuest1",options={{number=1,minLevel=0,mob="Bandit",count=5,boss=false}}},{island="MarineStart",from=1,to=10,npc="Marine Leader",quest="MarineQuest",options={{number=1,minLevel=0,mob="Trainee",count=5,boss=false}}},{island="Jungle",from=10,to=30,npc="Adventurer",quest="JungleQuest",options={{number=1,minLevel=10,mob="Monkey",count=6,boss=false},{number=2,minLevel=15,mob="Gorilla",count=8,boss=false},{number=3,minLevel=20,mob="The Gorilla King",count=1,boss=true}}},{island="Pirate",from=30,to=60,npc="Pirate Adventurer",quest="BuggyQuest1",options={{number=1,minLevel=30,mob="Pirate",count=8,boss=false},{number=2,minLevel=40,mob="Brute",count=8,boss=false},{number=3,minLevel=55,mob="Bobby",count=1,boss=true}}},{island="Desert",from=60,to=90,npc="Desert Adventurer",quest="DesertQuest",options={{number=1,minLevel=60,mob="Desert Bandit",count=8,boss=false},{number=2,minLevel=75,mob="Desert Officer",count=6,boss=false}}},{island="Ice",from=90,to=120,npc="Villager",quest="SnowQuest",options={{number=1,minLevel=90,mob="Snow Bandit",count=7,boss=false},{number=2,minLevel=100,mob="Snowman",count=8,boss=false},{number=3,minLevel=105,mob="Yeti",count=1,boss=true}}},{island="MarineBase",from=120,to=150,npc="Marine",quest="MarineQuest2",options={{number=1,minLevel=120,mob="Chief Petty Officer",count=8,boss=false},{number=2,minLevel=130,mob="Vice Admiral",count=1,boss=true}}},{island="Sky",from=150,to=190,npc="Sky Quest Giver 1",quest="SkyQuest",options={{number=1,minLevel=150,mob="Sky Bandit",count=7,boss=false},{number=2,minLevel=175,mob="Dark Master",count=8,boss=false}}},{island="Prison",from=190,to=250,npc="Head Jailer",quest="ImpelQuest",options={{number=1,minLevel=220,mob="Warden",count=1,boss=true},{number=2,minLevel=230,mob="Chief Warden",count=1,boss=true},{number=3,minLevel=240,mob="Flamingo",count=1,boss=true}}},{island="Colosseum",from=250,to=300,npc="Colosseum Quest Giver",quest="ColosseumQuest",options={{number=1,minLevel=250,mob="Toga Warrior",count=7,boss=false},{number=2,minLevel=275,mob="Gladiator",count=8,boss=false}}},{island="Magma",from=300,to=375,npc="The Mayor",quest="MagmaQuest",options={{number=1,minLevel=300,mob="Military Soldier",count=7,boss=false},{number=2,minLevel=325,mob="Military Spy",count=8,boss=false},{number=3,minLevel=350,mob="Magma Admiral",count=1,boss=true}}},{island="Fishmen",from=375,to=450,npc="King Neptune",quest="FishmanQuest",options={{number=1,minLevel=375,mob="Fishman Warrior",count=8,boss=false},{number=2,minLevel=400,mob="Fishman Commando",count=7,boss=false},{number=3,minLevel=425,mob="Fishman Lord",count=1,boss=true}}},{island="SkyArea1",from=450,to=525,npc="Mole",quest="SkyExp1Quest",position=Vector3.new(-7944, 5546, -467),options={{number=1,minLevel=450,mob="God's Guard",count=7,boss=false},{number=2,minLevel=475,mob="Shanda",count=9,boss=false},{number=3,minLevel=500,mob="Wysper",count=1,boss=true}}},{island="SkyArea2",from=525,to=625,npc="Sky Quest Giver 2",quest="SkyExp2Quest",options={{number=1,minLevel=525,mob="Royal Squad",count=8,boss=false},{number=2,minLevel=550,mob="Royal Soldier",count=8,boss=false},{number=3,minLevel=575,mob="Thunder God",count=1,boss=true}}},{island="Fountain",from=625,to=700,npc="Freezeburg Quest Giver",quest="FountainQuest",options={{number=1,minLevel=625,mob="Galley Pirate",count=8,boss=false},{number=2,minLevel=650,mob="Galley Captain",count=9,boss=false},{number=3,minLevel=675,mob="Cyborg",count=1,boss=true}}}};
local v23 = {level=false,noquest=false,nearest=false};
local v24 = {"level","noquest","nearest"};
local v25 = {candy_running=false,candy_target=nil,lastType=nil,noTargetSince=nil,lastScan=0,lastAttack=0,weaponMissing=false,paused=false,pauseUntil=0,damageTarget=nil,damageAt=0,lastHealth=0,chest_running=false,weapon="Melee",method="No Bring Mob",bringRadius=v17.DEFAULT_BRING_RADIUS,nearestRange=v17.DEFAULT_RANGE,nearestCenter=nil,masteryValues={},autoRandom=false,autoCollect=false,autoReconnect=false,reconnecting=false};
local v26 = {hoverPos=nil,pinned={},paused=false,char=nil,lastClaim=0};
local v27 = {};
local v28 = CFrame.new();
local v29 = false;
local v30 = nil;
local v31 = 0;
local v32 = nil;
local v33 = 0;
local v34 = 0;
local v35 = 0;
local v36 = nil;
local v37 = nil;
local v38 = {};
local function v39(v169)
	local FlatIdent_95CAC = 0;
	local v170;
	while true do
		if (FlatIdent_95CAC == 0) then
			v170 = nil;
			return function(v561)
				local FlatIdent_1EFF8 = 0;
				local v562;
				while true do
					if (FlatIdent_1EFF8 == 1) then
						if v562 then
							local FlatIdent_76979 = 0;
							while true do
								if (FlatIdent_76979 == 0) then
									v170 = v561;
									v562.set(v561);
									break;
								end
							end
						end
						break;
					end
					if (FlatIdent_1EFF8 == 0) then
						if (v561 == v170) then
							return;
						end
						v562 = v38[v169];
						FlatIdent_1EFF8 = 1;
					end
				end
			end;
		end
	end
end
local v40 = v39("farm");
local v41 = v39("chest");
local v42 = v39("candy");
local v43 = v39("candyValue");
local v44 = v39("points");
local v45 = v39("teleport");
local v46 = v39("shop");
local function v47(v171)
	local FlatIdent_82400 = 0;
	while true do
		if (FlatIdent_82400 == 0) then
			print("[Hub] " .. v171);
			v40(v171);
			break;
		end
	end
end
local function v48(v172)
	print("[Hub] " .. v172);
	v46(v172);
end
local function v49()
	for v563, v564 in ipairs(v24) do
		if v23[v564] then
			return v564;
		end
	end
	return nil;
end
local function v50(v173)
	return v49() == v173;
end
local function v51()
	local FlatIdent_4A232 = 0;
	local v174;
	local v175;
	local v176;
	while true do
		if (1 == FlatIdent_4A232) then
			v175 = v174:FindFirstChild("HumanoidRootPart");
			v176 = v174:FindFirstChildOfClass("Humanoid");
			FlatIdent_4A232 = 2;
		end
		if (FlatIdent_4A232 == 2) then
			if (v175 and v176 and (v176.Health > 0)) then
				return v174, v175, v176;
			end
			return nil;
		end
		if (FlatIdent_4A232 == 0) then
			v174 = v8.Character;
			if not v174 then
				return nil;
			end
			FlatIdent_4A232 = 1;
		end
	end
end
local function v52()
	local v177 = v8.Character;
	if not v177 then
		return nil;
	end
	local v178 = v177:FindFirstChild("HumanoidRootPart");
	local v179 = v177:FindFirstChildOfClass("Humanoid");
	if (v178 and v179) then
		return v177, v178, v179;
	end
	return nil;
end
local function v53()
	local FlatIdent_69270 = 0;
	local v180;
	local v181;
	while true do
		if (FlatIdent_69270 == 1) then
			if (v181 and v181:IsA("ValueBase")) then
				return tonumber(v181.Value);
			end
			return nil;
		end
		if (FlatIdent_69270 == 0) then
			v180 = v0:FindFirstChild(v8.Name);
			v181 = v180 and v180:FindFirstChild("Level");
			FlatIdent_69270 = 1;
		end
	end
end
local function v54(v182)
	local FlatIdent_7126A = 0;
	while true do
		if (FlatIdent_7126A == 1) then
			return nil;
		end
		if (FlatIdent_7126A == 0) then
			if v182:IsA("BasePart") then
				return v182.Position;
			end
			if v182:IsA("Model") then
				local v781, v782 = pcall(function()
					return v182:GetPivot();
				end);
				if v781 then
					return v782.Position;
				end
				local v783 = v182:FindFirstChildWhichIsA("BasePart", true);
				if v783 then
					return v783.Position;
				end
			end
			FlatIdent_7126A = 1;
		end
	end
end
local function v55(v183)
	local FlatIdent_2661B = 0;
	while true do
		if (FlatIdent_2661B == 1) then
			return v183:FindFirstChildWhichIsA("BasePart", true);
		end
		if (FlatIdent_2661B == 0) then
			if v183:IsA("BasePart") then
				return v183;
			end
			if (v183:IsA("Model") and v183.PrimaryPart) then
				return v183.PrimaryPart;
			end
			FlatIdent_2661B = 1;
		end
	end
end
local function v56(v184, v185, v186)
	local FlatIdent_7366E = 0;
	local v187;
	local v188;
	while true do
		if (FlatIdent_7366E == 3) then
			if ((v30 ~= v184) or ((os.clock() - v31) >= 1)) then
				v30 = v184;
				v31 = os.clock();
				for v975, v976 in ipairs(v184:GetDescendants()) do
					if v976:IsA("BasePart") then
						v976.CanCollide = false;
					end
				end
			end
			break;
		end
		if (FlatIdent_7366E == 1) then
			v187 = v185:FindFirstChild("FarmAntiGrav");
			if not v187 then
				local FlatIdent_A36C = 0;
				while true do
					if (FlatIdent_A36C == 1) then
						v187.MaxForce = Vector3.new(8999999488, 8999999488, 8999999488);
						v187.Velocity = Vector3.zero;
						FlatIdent_A36C = 2;
					end
					if (FlatIdent_A36C == 0) then
						v187 = Instance.new("BodyVelocity");
						v187.Name = "FarmAntiGrav";
						FlatIdent_A36C = 1;
					end
					if (FlatIdent_A36C == 2) then
						v187.Parent = v185;
						break;
					end
				end
			end
			FlatIdent_7366E = 2;
		end
		if (0 == FlatIdent_7366E) then
			if not v29 then
				local FlatIdent_61585 = 0;
				while true do
					if (0 == FlatIdent_61585) then
						v29 = true;
						v28 = v185.CFrame - v185.CFrame.Position;
						break;
					end
				end
			end
			if v186.AutoRotate then
				v186.AutoRotate = false;
			end
			FlatIdent_7366E = 1;
		end
		if (2 == FlatIdent_7366E) then
			v188 = v185:FindFirstChild("FarmAntiSpin");
			if not v188 then
				local FlatIdent_27957 = 0;
				while true do
					if (FlatIdent_27957 == 1) then
						v188.MaxTorque = Vector3.new(8999999488, 8999999488, 8999999488);
						v188.P = 90000;
						FlatIdent_27957 = 2;
					end
					if (0 == FlatIdent_27957) then
						v188 = Instance.new("BodyGyro");
						v188.Name = "FarmAntiSpin";
						FlatIdent_27957 = 1;
					end
					if (FlatIdent_27957 == 2) then
						v188.D = 500;
						v188.CFrame = v28;
						FlatIdent_27957 = 3;
					end
					if (FlatIdent_27957 == 3) then
						v188.Parent = v185;
						break;
					end
				end
			end
			FlatIdent_7366E = 3;
		end
	end
end
local function v57()
	return (v26.hoverPos ~= nil) or (v25.candy_running and not v25.paused);
end
local function v58()
	local FlatIdent_6C782 = 0;
	local v189;
	local v190;
	local v191;
	local v193;
	local v194;
	while true do
		if (2 == FlatIdent_6C782) then
			if not v37 then
				for v977, v978 in ipairs(v189:GetDescendants()) do
					if v978:IsA("BasePart") then
						v978.CanCollide = true;
					end
				end
			end
			v193 = v190:FindFirstChild("FarmAntiGrav");
			if v193 then
				v193:Destroy();
			end
			FlatIdent_6C782 = 3;
		end
		if (FlatIdent_6C782 == 1) then
			v189, v190, v191 = v52();
			if not v189 then
				return;
			end
			v191.AutoRotate = true;
			FlatIdent_6C782 = 2;
		end
		if (FlatIdent_6C782 == 0) then
			if v57() then
				return;
			end
			v30 = nil;
			v29 = false;
			FlatIdent_6C782 = 1;
		end
		if (3 == FlatIdent_6C782) then
			v194 = v190:FindFirstChild("FarmAntiSpin");
			if v194 then
				v194:Destroy();
			end
			break;
		end
	end
end
local function v59()
	local FlatIdent_65290 = 0;
	while true do
		if (FlatIdent_65290 == 0) then
			pcall(function()
				sethiddenproperty(v8, "SimulationRadius", 1000000000);
			end);
			pcall(function()
				v8.MaximumSimulationRadius = 1000000000;
			end);
			break;
		end
	end
end
local function v60(v195, v196)
	local FlatIdent_7A75F = 0;
	local v197;
	local v198;
	local v199;
	while true do
		if (FlatIdent_7A75F == 1) then
			if not v197 then
				return;
			end
			v198 = v195:FindFirstChildOfClass("Humanoid");
			FlatIdent_7A75F = 2;
		end
		if (FlatIdent_7A75F == 0) then
			if v26.pinned[v195] then
				return;
			end
			v197 = v195:FindFirstChild("HumanoidRootPart");
			FlatIdent_7A75F = 1;
		end
		if (FlatIdent_7A75F == 3) then
			v26.pinned[v195] = v199;
			v59();
			FlatIdent_7A75F = 4;
		end
		if (FlatIdent_7A75F == 2) then
			v199 = {cf=(v196 or v197.CFrame),hrp=v197,hum=v198,ws=((v198 and v198.WalkSpeed) or nil)};
			if v198 then
				v198.WalkSpeed = 0;
			end
			FlatIdent_7A75F = 3;
		end
		if (FlatIdent_7A75F == 4) then
			v26.lastClaim = os.clock();
			break;
		end
	end
end
local function v61(v202)
	local FlatIdent_295EB = 0;
	local v203;
	while true do
		if (FlatIdent_295EB == 1) then
			v26.pinned[v202] = nil;
			if (v203.hum and v203.hum.Parent and (v203.hum.Health > 0) and v203.ws) then
				v203.hum.WalkSpeed = v203.ws;
			end
			break;
		end
		if (FlatIdent_295EB == 0) then
			v203 = v26.pinned[v202];
			if not v203 then
				return;
			end
			FlatIdent_295EB = 1;
		end
	end
end
local function v62()
	for v566 in pairs(v26.pinned) do
		v61(v566);
	end
end
local function v63()
	local FlatIdent_7B75 = 0;
	local v205;
	local v206;
	while true do
		if (FlatIdent_7B75 == 0) then
			v205 = v8.Character;
			if (v26.char ~= v205) then
				local FlatIdent_7EB60 = 0;
				while true do
					if (FlatIdent_7EB60 == 0) then
						v26.char = v205;
						v26.hoverPos = nil;
						FlatIdent_7EB60 = 1;
					end
					if (FlatIdent_7EB60 == 1) then
						v62();
						break;
					end
				end
			end
			FlatIdent_7B75 = 1;
		end
		if (FlatIdent_7B75 == 1) then
			if (not v26.hoverPos and (next(v26.pinned) == nil)) then
				return;
			end
			for v567, v568 in pairs(v26.pinned) do
				if v568.hrp.Parent then
					v568.hrp.CFrame = v568.cf;
					v568.hrp.AssemblyLinearVelocity = Vector3.zero;
					v568.hrp.AssemblyAngularVelocity = Vector3.zero;
				else
					v26.pinned[v567] = nil;
				end
			end
			FlatIdent_7B75 = 2;
		end
		if (FlatIdent_7B75 == 2) then
			v206 = os.clock();
			if (((v206 - v26.lastClaim) > 3) and (next(v26.pinned) ~= nil)) then
				local FlatIdent_817B0 = 0;
				while true do
					if (FlatIdent_817B0 == 0) then
						v26.lastClaim = v206;
						v59();
						break;
					end
				end
			end
			FlatIdent_7B75 = 3;
		end
		if (FlatIdent_7B75 == 3) then
			if (v26.hoverPos and not v26.paused) then
				local v802, v803, v804 = v51();
				if v803 then
					local FlatIdent_62B5E = 0;
					while true do
						if (FlatIdent_62B5E == 1) then
							v803.AssemblyLinearVelocity = Vector3.zero;
							v803.AssemblyAngularVelocity = Vector3.zero;
							break;
						end
						if (FlatIdent_62B5E == 0) then
							v56(v802, v803, v804);
							v803.CFrame = CFrame.new(v26.hoverPos) * v28;
							FlatIdent_62B5E = 1;
						end
					end
				end
			end
			break;
		end
	end
end
local function v64(v207)
	local FlatIdent_52551 = 0;
	local v209;
	local v210;
	while true do
		if (FlatIdent_52551 == 0) then
			v26.hoverPos = v207;
			v209, v210 = v51();
			FlatIdent_52551 = 1;
		end
		if (FlatIdent_52551 == 1) then
			if v210 then
				local FlatIdent_2D88C = 0;
				while true do
					if (FlatIdent_2D88C == 0) then
						v210.AssemblyLinearVelocity = Vector3.zero;
						v210.CFrame = CFrame.new(v207) * v28;
						break;
					end
				end
			end
			break;
		end
	end
end
local function v65()
	local FlatIdent_D79D = 0;
	while true do
		if (0 == FlatIdent_D79D) then
			v62();
			v26.hoverPos = nil;
			FlatIdent_D79D = 1;
		end
		if (FlatIdent_D79D == 1) then
			v58();
			break;
		end
	end
end
v16(v2.Heartbeat:Connect(v63));
local function v66(v212)
	if v212:IsA("Model") then
		local FlatIdent_87256 = 0;
		local v808;
		local v809;
		local v810;
		while true do
			if (FlatIdent_87256 == 0) then
				v808, v809, v810 = pcall(function()
					return v212:GetBoundingBox();
				end);
				if (v808 and v809 and v810 and (v810.Magnitude > 0)) then
					return v809, v810;
				end
				break;
			end
		end
	end
	local v213 = v212:GetDescendants();
	if v212:IsA("BasePart") then
		table.insert(v213, v212);
	end
	local v214, v215 = nil, nil;
	local v216 = 0;
	for v569, v570 in ipairs(v213) do
		if v570:IsA("BasePart") then
			local v985 = v570.Position;
			if not v214 then
				v214, v215 = v985, v985;
			else
				local FlatIdent_2B228 = 0;
				while true do
					if (FlatIdent_2B228 == 0) then
						v214 = Vector3.new(math.min(v214.X, v985.X), math.min(v214.Y, v985.Y), math.min(v214.Z, v985.Z));
						v215 = Vector3.new(math.max(v215.X, v985.X), math.max(v215.Y, v985.Y), math.max(v215.Z, v985.Z));
						break;
					end
				end
			end
			v216 = v216 + 1;
			if (v216 >= 3000) then
				break;
			end
		end
	end
	if not v214 then
		return nil, nil;
	end
	return CFrame.new((v214 + v215) / 2), v215 - v214;
end
local function v67(v217)
	local FlatIdent_28F1 = 0;
	local v218;
	local v219;
	local v220;
	local v221;
	while true do
		if (0 == FlatIdent_28F1) then
			if v27[v217] then
				return v27[v217];
			end
			v218 = workspace:FindFirstChild("Map");
			FlatIdent_28F1 = 1;
		end
		if (FlatIdent_28F1 == 3) then
			return nil;
		end
		if (1 == FlatIdent_28F1) then
			v219 = v218 and v218:FindFirstChild(v217);
			if not v219 then
				return nil;
			end
			FlatIdent_28F1 = 2;
		end
		if (2 == FlatIdent_28F1) then
			v220, v221 = v66(v219);
			if v220 then
				local FlatIdent_5B2CE = 0;
				while true do
					if (FlatIdent_5B2CE == 0) then
						v27[v217] = {cf=v220,size=v221};
						return v27[v217];
					end
				end
			end
			FlatIdent_28F1 = 3;
		end
	end
end
local function v68(v222)
	local FlatIdent_2E9CB = 0;
	local v223;
	local v224;
	local v225;
	while true do
		if (FlatIdent_2E9CB == 1) then
			v225 = v224.Position - v222.cf.Position;
			return (math.abs(v225.X) <= ((v222.size.X / 2) + v17.ISLAND_MARGIN)) and (math.abs(v225.Z) <= ((v222.size.Z / 2) + v17.ISLAND_MARGIN));
		end
		if (FlatIdent_2E9CB == 0) then
			v223, v224 = v51();
			if not v224 then
				return false;
			end
			FlatIdent_2E9CB = 1;
		end
	end
end
local function v69(v226)
	if v226.position then
		return v226.position;
	end
	local v227 = v67(v226.island);
	if v227 then
		return v227.cf.Position + Vector3.new(0, (v227.size.Y / 2) + v17.ISLAND_HEIGHT, 0);
	end
	return nil;
end
local function v70(v228)
	local FlatIdent_8BC55 = 0;
	local v229;
	while true do
		if (FlatIdent_8BC55 == 0) then
			if v228.position then
				local v812, v813 = v51();
				if v813 then
					local FlatIdent_6A091 = 0;
					local v1078;
					while true do
						if (FlatIdent_6A091 == 0) then
							v1078 = v813.Position - v228.position;
							if (Vector3.new(v1078.X, 0, v1078.Z).Magnitude <= v17.FIXED_ISLAND_RADIUS) then
								return;
							end
							break;
						end
					end
				end
				v47("Đang tp tới đảo " .. v228.island);
				v64(v228.position);
				return;
			end
			v229 = v67(v228.island);
			FlatIdent_8BC55 = 1;
		end
		if (FlatIdent_8BC55 == 1) then
			if not v229 then
				local FlatIdent_1CF13 = 0;
				while true do
					if (FlatIdent_1CF13 == 0) then
						v47("Không thấy Workspace/Map/" .. v228.island .. ", bỏ qua tp đảo");
						return;
					end
				end
			end
			if v68(v229) then
				return;
			end
			FlatIdent_8BC55 = 2;
		end
		if (FlatIdent_8BC55 == 2) then
			v47("Đang tp tới đảo " .. v228.island);
			v64(v69(v228));
			break;
		end
	end
end
local function v71(v230)
	local v231 = {};
	for v571, v572 in ipairs(v22) do
		if ((v230 >= v572.from) and (v230 < v572.to)) then
			table.insert(v231, v571);
		end
	end
	if (#v231 == 0) then
		if (v230 >= v22[#v22].to) then
			return #v22;
		end
		return 1;
	end
	if (#v231 == 1) then
		return v231[1];
	end
	local v232, v233 = v51();
	local v234 = v231[1];
	local v235 = math.huge;
	if v233 then
		for v986, v987 in ipairs(v231) do
			local v988 = v67(v22[v987].island);
			if v988 then
				local FlatIdent_347D3 = 0;
				local v1137;
				while true do
					if (FlatIdent_347D3 == 0) then
						v1137 = (v988.cf.Position - v233.Position).Magnitude;
						if (v1137 < v235) then
							local FlatIdent_1A233 = 0;
							while true do
								if (FlatIdent_1A233 == 0) then
									v234 = v987;
									v235 = v1137;
									break;
								end
							end
						end
						break;
					end
				end
			end
		end
	end
	return v234;
end
local function v72(v236, v237, v238)
	local FlatIdent_1B881 = 0;
	local v239;
	local v240;
	local v241;
	local v242;
	local v243;
	while true do
		if (FlatIdent_1B881 == 0) then
			v239 = false;
			v240 = false;
			FlatIdent_1B881 = 1;
		end
		if (FlatIdent_1B881 == 3) then
			while not v239 and (v243 < v238) do
				local FlatIdent_1CA5D = 0;
				while true do
					if (FlatIdent_1CA5D == 0) then
						task.wait(0.1);
						v243 = v243 + 0.1;
						break;
					end
				end
			end
			return v239, v240, v241, v242;
		end
		if (FlatIdent_1B881 == 1) then
			v241 = nil;
			v242 = nil;
			FlatIdent_1B881 = 2;
		end
		if (FlatIdent_1B881 == 2) then
			task.spawn(function()
				local v573, v574 = pcall(function()
					if v236:IsA("RemoteFunction") then
						v241 = table.pack(v236:InvokeServer(v10(v237, 1, #v237)));
					else
						v236:FireServer(v10(v237, 1, #v237));
					end
				end);
				v240 = v573;
				if not v573 then
					v242 = tostring(v574);
				end
				v239 = true;
			end);
			v243 = 0;
			FlatIdent_1B881 = 3;
		end
	end
end
local function v73(v244, v245)
	local FlatIdent_66BED = 0;
	local v246;
	local v247;
	local v248;
	local v249;
	local v250;
	local v251;
	local v252;
	while true do
		if (FlatIdent_66BED == 4) then
			return nil, nil;
		end
		if (FlatIdent_66BED == 0) then
			v246 = v1:FindFirstChild("Remotes");
			v247 = v246 and v246:FindFirstChild("QuestRequest");
			FlatIdent_66BED = 1;
		end
		if (FlatIdent_66BED == 2) then
			v249, v250, v251, v252 = v72(v247, v248, 5);
			if not v249 then
				return nil, "server không trả lời trong 5 giây";
			end
			FlatIdent_66BED = 3;
		end
		if (FlatIdent_66BED == 1) then
			if not v247 then
				return nil, "Không thấy Remotes.QuestRequest";
			end
			v248 = {"StartQuest",{Number=v245.number,Table=v244.quest}};
			FlatIdent_66BED = 2;
		end
		if (FlatIdent_66BED == 3) then
			if not v250 then
				return nil, v252;
			end
			if v251 then
				return v251[1], nil;
			end
			FlatIdent_66BED = 4;
		end
	end
end
local function v74(v253, v254, v255)
	local FlatIdent_324FE = 0;
	while true do
		if (FlatIdent_324FE == 1) then
			if (v254 == "LevelTooLow") then
				return "Level chưa đủ để nhận quest " .. v253.mob;
			end
			if ((v254 == false) or (v254 == nil)) then
				return "Server từ chối quest (false), vẫn farm " .. v253.mob;
			end
			FlatIdent_324FE = 2;
		end
		if (FlatIdent_324FE == 0) then
			if v255 then
				return "Không nhận được quest: " .. v255;
			end
			if (v254 == "Accepted") then
				return "Đã nhận quest " .. v253.mob;
			end
			FlatIdent_324FE = 1;
		end
		if (FlatIdent_324FE == 2) then
			return "Server trả về: " .. tostring(v254);
		end
	end
end
local function v75()
	local v256 = v9:FindFirstChild("Main");
	local v257 = v256 and v256:FindFirstChild("Quest");
	if not v257 then
		return nil;
	end
	local v258 = v257:FindFirstChild("Container");
	local v259 = v258 and v258:FindFirstChild("QuestTitle");
	local v260 = v259 and v259:FindFirstChild("Title");
	local v261 = "";
	local v262, v263 = nil, nil;
	if (v260 and v260:IsA("TextLabel")) then
		v261 = v260.Text;
		local v815, v816 = string.match(v261, "%((%d+)/(%d+)%)");
		v262, v263 = tonumber(v815), tonumber(v816);
	end
	return {visible=(v257.Visible == true),cur=v262,max=v263,text=v261};
end
local function v76(v264)
	local FlatIdent_272FB = 0;
	local v265;
	while true do
		if (FlatIdent_272FB == 2) then
			return string.lower(v265);
		end
		if (FlatIdent_272FB == 0) then
			v265 = string.gsub(v264, "%s*%[.-%]", "");
			v265 = string.gsub(v265, "%s*%(.-%)", "");
			FlatIdent_272FB = 1;
		end
		if (1 == FlatIdent_272FB) then
			v265 = string.gsub(v265, "^%s+", "");
			v265 = string.gsub(v265, "%s+$", "");
			FlatIdent_272FB = 2;
		end
	end
end
local function v77(v266)
	local FlatIdent_56891 = 0;
	local v267;
	local v268;
	while true do
		if (FlatIdent_56891 == 0) then
			if not v266:IsA("Model") then
				return nil;
			end
			v267 = v266:FindFirstChildOfClass("Humanoid");
			FlatIdent_56891 = 1;
		end
		if (FlatIdent_56891 == 2) then
			return nil;
		end
		if (1 == FlatIdent_56891) then
			v268 = v266:FindFirstChild("HumanoidRootPart");
			if (v267 and v268 and (v267.Health > 0)) then
				return v268;
			end
			FlatIdent_56891 = 2;
		end
	end
end
local function v78(v269)
	local FlatIdent_521D6 = 0;
	local v270;
	local v271;
	while true do
		if (FlatIdent_521D6 == 1) then
			if not v271 then
				return v270;
			end
			for v575, v576 in ipairs(v271:GetChildren()) do
				local FlatIdent_57078 = 0;
				local v577;
				while true do
					if (0 == FlatIdent_57078) then
						v577 = v77(v576);
						if (v577 and v269(v576, v577)) then
							table.insert(v270, {model=v576,hrp=v577});
						end
						break;
					end
				end
			end
			FlatIdent_521D6 = 2;
		end
		if (2 == FlatIdent_521D6) then
			return v270;
		end
		if (0 == FlatIdent_521D6) then
			v270 = {};
			v271 = workspace:FindFirstChild("Enemies");
			FlatIdent_521D6 = 1;
		end
	end
end
local function v79(v272)
	local FlatIdent_68856 = 0;
	local v273;
	while true do
		if (FlatIdent_68856 == 0) then
			v273 = v76(v272);
			return v78(function(v578)
				return v76(v578.Name) == v273;
			end);
		end
	end
end
local function v80(v274, v275)
	return v78(function(v579, v580)
		return (v580.Position - v274).Magnitude <= v275;
	end);
end
local function v81(v276)
	return #v79(v276) > 0;
end
local function v82(v277, v278)
	local v279, v280 = nil, math.huge;
	for v581, v582 in ipairs(v277) do
		local FlatIdent_42BD8 = 0;
		local v583;
		while true do
			if (FlatIdent_42BD8 == 0) then
				v583 = (v582.hrp.Position - v278).Magnitude;
				if (v583 < v280) then
					v279, v280 = v582, v583;
				end
				break;
			end
		end
	end
	return v279, v280;
end
local function v83(v281)
	local v282 = {};
	for v584, v585 in ipairs(v281) do
		local FlatIdent_8D07A = 0;
		local v586;
		local v587;
		while true do
			if (FlatIdent_8D07A == 1) then
				for v817, v818 in ipairs(v282) do
					if ((v818.center - v586).Magnitude <= v17.CLUSTER_DIST) then
						table.insert(v818.members, v585);
						v818.sum = v818.sum + v586;
						v818.center = v818.sum / #v818.members;
						v587 = true;
						break;
					end
				end
				if not v587 then
					table.insert(v282, {members={v585},sum=v586,center=v586});
				end
				break;
			end
			if (FlatIdent_8D07A == 0) then
				v586 = v585.hrp.Position;
				v587 = false;
				FlatIdent_8D07A = 1;
			end
		end
	end
	return v282;
end
local function v84(v283)
	local FlatIdent_44265 = 0;
	local v284;
	local v285;
	local v286;
	local v290;
	while true do
		if (FlatIdent_44265 == 0) then
			v284 = {workspace.CurrentCamera};
			v285 = workspace:FindFirstChild("Enemies");
			if v285 then
				table.insert(v284, v285);
			end
			FlatIdent_44265 = 1;
		end
		if (FlatIdent_44265 == 3) then
			if v290(v283) then
				return v283;
			end
			for v593 = 0, 8, 4 do
				for v821, v822 in ipairs({4,8,12}) do
					for v989 = 0, 7 do
						local FlatIdent_5D802 = 0;
						local v990;
						local v991;
						while true do
							if (FlatIdent_5D802 == 1) then
								if v290(v991) then
									return v991;
								end
								break;
							end
							if (FlatIdent_5D802 == 0) then
								v990 = (v989 * math.pi) / 4;
								v991 = v283 + Vector3.new(math.cos(v990) * v822, v593, math.sin(v990) * v822);
								FlatIdent_5D802 = 1;
							end
						end
					end
				end
			end
			return v283;
		end
		if (FlatIdent_44265 == 1) then
			for v588, v589 in ipairs(v0:GetPlayers()) do
				if v589.Character then
					table.insert(v284, v589.Character);
				end
			end
			v286 = OverlapParams.new();
			v286.FilterType = Enum.RaycastFilterType.Exclude;
			FlatIdent_44265 = 2;
		end
		if (FlatIdent_44265 == 2) then
			v286.FilterDescendantsInstances = v284;
			v290 = nil;
			function v290(v590)
				local FlatIdent_4A248 = 0;
				local v591;
				local v592;
				while true do
					if (0 == FlatIdent_4A248) then
						v591, v592 = pcall(function()
							return workspace:GetPartBoundsInBox(CFrame.new(v590), Vector3.new(5, 7, 5), v286);
						end);
						if not v591 then
							return true;
						end
						FlatIdent_4A248 = 1;
					end
					if (1 == FlatIdent_4A248) then
						for v819, v820 in ipairs(v592) do
							if v820.CanCollide then
								return false;
							end
						end
						return true;
					end
				end
			end
			FlatIdent_44265 = 3;
		end
	end
end
local function v85(v291, v292, v293)
	local FlatIdent_43337 = 0;
	local v294;
	local v295;
	local v296;
	local v297;
	while true do
		if (FlatIdent_43337 == 0) then
			v294, v295 = v82(v291, v292);
			if not v294 then
				return nil, nil;
			end
			FlatIdent_43337 = 1;
		end
		if (FlatIdent_43337 == 1) then
			v296 = nil;
			v297 = {};
			FlatIdent_43337 = 2;
		end
		if (FlatIdent_43337 == 2) then
			if (v295 <= v293) then
				v296 = v292;
				for v992, v993 in ipairs(v291) do
					if ((v993.hrp.Position - v292).Magnitude <= v293) then
						table.insert(v297, v993);
					end
				end
			else
				local v823, v824 = nil, math.huge;
				for v994, v995 in ipairs(v83(v291)) do
					local FlatIdent_6E549 = 0;
					local v996;
					while true do
						if (FlatIdent_6E549 == 0) then
							v996 = (v995.center - v292).Magnitude;
							if (v996 < v824) then
								v823, v824 = v995, v996;
							end
							break;
						end
					end
				end
				v296 = v84(v823.center + v17.HOVER_OFFSET);
				v297 = v823.members;
			end
			table.sort(v297, function(v594, v595)
				return (v594.hrp.Position - v296).Magnitude < (v595.hrp.Position - v296).Magnitude;
			end);
			FlatIdent_43337 = 3;
		end
		if (FlatIdent_43337 == 3) then
			while #v297 > v17.BRING_MAX do
				table.remove(v297);
			end
			return v296, v297;
		end
	end
end
local function v86(v298, v299)
	local FlatIdent_5881D = 0;
	local v301;
	local v302;
	while true do
		if (FlatIdent_5881D == 1) then
			v302 = {};
			for v596, v597 in ipairs(v299) do
				local v598 = Vector3.zero;
				if (#v299 > 1) then
					local FlatIdent_D14D = 0;
					local v997;
					while true do
						if (FlatIdent_D14D == 0) then
							v997 = v596 * 2.4;
							v598 = Vector3.new(math.cos(v997) * 2, 0, math.sin(v997) * 2);
							break;
						end
					end
				end
				local v599 = v597.hrp.CFrame - v597.hrp.Position;
				v60(v597.model, CFrame.new(v301 + v598) * v599);
				table.insert(v302, {model=v597.model,hum=v597.model:FindFirstChildOfClass("Humanoid")});
			end
			FlatIdent_5881D = 2;
		end
		if (FlatIdent_5881D == 2) then
			return v302;
		end
		if (FlatIdent_5881D == 0) then
			v26.hoverPos = v298;
			v301 = v298 - v17.HOVER_OFFSET;
			FlatIdent_5881D = 1;
		end
	end
end
local function v87(v303)
	local v304, v305, v306 = v52();
	if not v304 then
		return nil;
	end
	local v307 = string.lower(v303);
	for v600, v601 in ipairs(v304:GetChildren()) do
		if (v601:IsA("Tool") and (string.lower(v601.ToolTip) == v307)) then
			return v601;
		end
	end
	local v308 = v8:FindFirstChildOfClass("Backpack");
	if v308 then
		for v998, v999 in ipairs(v308:GetChildren()) do
			if (v999:IsA("Tool") and (string.lower(v999.ToolTip) == v307)) then
				local FlatIdent_803FB = 0;
				while true do
					if (FlatIdent_803FB == 0) then
						v306:EquipTool(v999);
						return v999;
					end
				end
			end
		end
	end
	return nil;
end
local function v88()
	local v309 = v87(v25.weapon);
	v32 = v309;
	v25.weaponMissing = v309 == nil;
end
local v89 = ((typeof(fireg) == "function") and fireg) or firesignal or fire_signal;
local function v90(v311)
	if v89 then
		local v826 = pcall(v89, v311.Activated);
		if v826 then
			return;
		end
	end
	pcall(function()
		v311:Activate();
	end);
end
local function v91(v312)
	local FlatIdent_1ED9E = 0;
	local v313;
	local v314;
	local v315;
	while true do
		if (1 == FlatIdent_1ED9E) then
			v314 = v17.ATTACK_METHOD;
			v315 = v32;
			FlatIdent_1ED9E = 2;
		end
		if (FlatIdent_1ED9E == 2) then
			if (v314 == "click") then
				pcall(function()
					local v1000 = workspace.CurrentCamera;
					local v1001 = (v1000 and v1000.ViewportSize) or Vector2.new(1920, 1080);
					v4:CaptureController();
					v4:ClickButton1(Vector2.new(v1001.X / 2, v1001.Y * 0.2));
				end);
				return;
			end
			if (not v315 or (v315.Parent ~= v312)) then
				return;
			end
			FlatIdent_1ED9E = 3;
		end
		if (FlatIdent_1ED9E == 0) then
			v313 = os.clock();
			if ((v313 - v33) >= 0.3) then
				local FlatIdent_68B4A = 0;
				while true do
					if (FlatIdent_68B4A == 0) then
						v33 = v313;
						if (not v32 or (v32.Parent ~= v312)) then
							v88();
						end
						break;
					end
				end
			end
			FlatIdent_1ED9E = 1;
		end
		if (FlatIdent_1ED9E == 3) then
			if (v314 == "remote") then
				local FlatIdent_57334 = 0;
				local v827;
				while true do
					if (0 == FlatIdent_57334) then
						v827 = v315:FindFirstChild(v17.TOOL_REMOTE);
						if (v827 and v827:IsA("BaseRemoteEvent")) then
							local FlatIdent_55D83 = 0;
							while true do
								if (FlatIdent_55D83 == 0) then
									v34 = (v34 % v17.COMBO_MAX) + 1;
									pcall(function()
										v827:FireServer(v34);
									end);
									break;
								end
							end
						end
						break;
					end
				end
			elseif (v314 == "activate") then
				pcall(function()
					v315:Activate();
				end);
			else
				v90(v315);
			end
			break;
		end
	end
end
local function v92(v316)
	local v317 = 0;
	local v318 = v316.limit or math.huge;
	local v319 = {};
	local v320 = nil;
	local v321 = "stopped";
	while true do
		if not v50(v316.mode) then
			v321 = "stopped";
			break;
		end
		if (v317 >= v318) then
			v321 = "done";
			break;
		end
		while v26.paused and v50(v316.mode) do
			task.wait(0.1);
		end
		local v602, v603 = v51();
		if not v603 then
			v321 = "died";
			break;
		end
		if (v316.shouldStop and v316.shouldStop(v317)) then
			v321 = "changed";
			break;
		end
		for v828 = #v319, 1, -1 do
			local FlatIdent_5F3A6 = 0;
			local v829;
			while true do
				if (FlatIdent_5F3A6 == 0) then
					v829 = v319[v828];
					if not v829.model.Parent then
						local FlatIdent_145D2 = 0;
						while true do
							if (FlatIdent_145D2 == 0) then
								v61(v829.model);
								table.remove(v319, v828);
								break;
							end
						end
					elseif (v829.hum and (v829.hum.Health <= 0)) then
						local FlatIdent_6D884 = 0;
						while true do
							if (0 == FlatIdent_6D884) then
								v317 = v317 + 1;
								v61(v829.model);
								FlatIdent_6D884 = 1;
							end
							if (FlatIdent_6D884 == 1) then
								table.remove(v319, v828);
								break;
							end
						end
					end
					break;
				end
			end
		end
		if ((#v319 == 0) and (v317 < v318)) then
			local FlatIdent_33DE6 = 0;
			local v1002;
			while true do
				if (0 == FlatIdent_33DE6) then
					v1002 = v316.list();
					if (#v1002 > 0) then
						local v1138, v1139;
						if (v25.method == "Bring Mob") then
							v1138, v1139 = v85(v1002, v603.Position, v25.bringRadius);
						else
							local FlatIdent_3F15E = 0;
							local v1173;
							while true do
								if (FlatIdent_3F15E == 1) then
									v1139 = {v1173};
									break;
								end
								if (FlatIdent_3F15E == 0) then
									v1173 = v82(v1002, v603.Position);
									v1138 = v1173.hrp.Position + v17.HOVER_OFFSET;
									FlatIdent_3F15E = 1;
								end
							end
						end
						v319 = v86(v1138, v1139);
						v320 = nil;
					else
						local FlatIdent_215DD = 0;
						while true do
							if (1 == FlatIdent_215DD) then
								if (v316.onNoMob and v316.onNoMob(os.clock() - v320)) then
									v320 = os.clock();
								end
								break;
							end
							if (0 == FlatIdent_215DD) then
								if not v320 then
									v320 = os.clock();
								end
								v40(v316.noMobText(v317));
								FlatIdent_215DD = 1;
							end
						end
					end
					break;
				end
			end
		end
		if (#v319 > 0) then
			local FlatIdent_229D1 = 0;
			while true do
				if (FlatIdent_229D1 == 0) then
					v91(v602);
					v40(v316.statusText(v317));
					FlatIdent_229D1 = 1;
				end
				if (FlatIdent_229D1 == 1) then
					task.wait(v17.ATTACK_DELAY);
					break;
				end
			end
		else
			task.wait(0.5);
		end
	end
	for v604, v605 in ipairs(v319) do
		v61(v605.model);
	end
	return v321, v317;
end
local function v93(v322, v323)
	local FlatIdent_699E4 = 0;
	local v324;
	while true do
		if (FlatIdent_699E4 == 0) then
			v324 = {};
			for v606, v607 in ipairs(v322.options) do
				if (v323 >= v607.minLevel) then
					table.insert(v324, v607);
				end
			end
			FlatIdent_699E4 = 1;
		end
		if (FlatIdent_699E4 == 1) then
			return v324;
		end
	end
end
local function v94(v325)
	local FlatIdent_1A2FD = 0;
	local v326;
	local v327;
	while true do
		if (FlatIdent_1A2FD == 1) then
			for v608, v609 in ipairs(v325) do
				if v609.boss then
					if (v17.PREFER_BOSS and v81(v609.mob)) then
						if (not v326 or (v609.minLevel > v326.minLevel)) then
							v326 = v609;
						end
					end
				elseif (not v327 or (v609.minLevel > v327.minLevel)) then
					v327 = v609;
				end
			end
			return v326 or v327;
		end
		if (FlatIdent_1A2FD == 0) then
			v326 = nil;
			v327 = nil;
			FlatIdent_1A2FD = 1;
		end
	end
end
local function v95(v328, v329)
	local FlatIdent_3E900 = 0;
	local v330;
	while true do
		if (FlatIdent_3E900 == 0) then
			v330 = v71(v328);
			while (v330 >= 1) and v50(v329) do
				local FlatIdent_78AED = 0;
				local v610;
				local v611;
				while true do
					if (0 == FlatIdent_78AED) then
						v610 = v22[v330];
						v611 = v93(v610, v328);
						FlatIdent_78AED = 1;
					end
					if (1 == FlatIdent_78AED) then
						if (#v611 > 0) then
							v70(v610);
							task.wait(0.5);
							local v1003 = v94(v611);
							if v1003 then
								return v610, v1003;
							end
							v47("Đảo " .. v610.island .. " chưa có quest quái thường, lùi về đảo trước");
						end
						v330 = v330 - 1;
						break;
					end
				end
			end
			FlatIdent_3E900 = 1;
		end
		if (FlatIdent_3E900 == 1) then
			return nil;
		end
	end
end
local function v96(v331)
	return function(v612)
		local FlatIdent_1D701 = 0;
		local v613;
		while true do
			if (FlatIdent_1D701 == 0) then
				if (v612 <= v17.NO_MOB_TIMEOUT) then
					return false;
				end
				v613 = v69(v331);
				FlatIdent_1D701 = 1;
			end
			if (1 == FlatIdent_1D701) then
				if v613 then
					v64(v613);
				end
				return true;
			end
		end
	end;
end
local function v97()
	if not v51() then
		local FlatIdent_6066D = 0;
		while true do
			if (FlatIdent_6066D == 0) then
				v40("Đang chờ nhân vật hồi sinh...");
				task.wait(1);
				FlatIdent_6066D = 1;
			end
			if (FlatIdent_6066D == 1) then
				return;
			end
		end
	end
	local v332 = v53();
	if not v332 then
		v47("Không thấy Players." .. v8.Name .. ".Level");
		task.wait(3);
		return;
	end
	local v333, v334 = v95(v332, "level");
	if not v333 then
		local FlatIdent_64B9B = 0;
		while true do
			if (FlatIdent_64B9B == 0) then
				if v50("level") then
					v40("Chưa lập được kế hoạch farm, thử lại sau 3 giây");
					task.wait(3);
				end
				return;
			end
		end
	end
	local v335 = os.clock();
	local v336 = false;
	local v337 = v75();
	local v338 = v337 and v337.visible and v337.cur and v337.max and (v337.cur < v337.max) and (string.find(string.lower(v337.text), string.lower(v334.mob), 1, true) ~= nil);
	if v338 then
		local FlatIdent_3E230 = 0;
		while true do
			if (FlatIdent_3E230 == 0) then
				v336 = true;
				v47("Đang có quest " .. v334.mob .. " (" .. v337.cur .. "/" .. v337.max .. "), làm tiếp");
				break;
			end
		end
	else
		local FlatIdent_5471B = 0;
		local v830;
		local v831;
		while true do
			if (FlatIdent_5471B == 2) then
				task.wait(0.3);
				break;
			end
			if (FlatIdent_5471B == 0) then
				v830, v831 = v73(v333, v334);
				v47(v74(v334, v830, v831));
				FlatIdent_5471B = 1;
			end
			if (FlatIdent_5471B == 1) then
				v336 = (v830 == "Accepted") and (v75() ~= nil);
				v335 = os.clock();
				FlatIdent_5471B = 2;
			end
		end
	end
	local v339 = v334.count;
	local v340 = v92({mode="level",limit=((not v336 and v339) or nil),shouldStop=function()
		local FlatIdent_77529 = 0;
		local v614;
		while true do
			if (FlatIdent_77529 == 2) then
				if (not v614.visible and ((os.clock() - v335) > v17.QUEST_GRACE)) then
					return true;
				end
				return false;
			end
			if (0 == FlatIdent_77529) then
				if not v336 then
					return false;
				end
				v614 = v75();
				FlatIdent_77529 = 1;
			end
			if (1 == FlatIdent_77529) then
				if not v614 then
					return false;
				end
				if (v614.cur and v614.max and (v614.cur >= v614.max)) then
					return true;
				end
				FlatIdent_77529 = 2;
			end
		end
	end,list=function()
		return v79(v334.mob);
	end,onNoMob=v96(v333),statusText=function(v615)
		local FlatIdent_1FC72 = 0;
		local v616;
		local v617;
		while true do
			if (FlatIdent_1FC72 == 1) then
				return string.format("Lv %d | %s | %s | %s", v332, v333.island, v334.mob, v617);
			end
			if (FlatIdent_1FC72 == 0) then
				v616 = v75();
				v617 = (v616 and v616.cur and v616.max and (v616.cur .. "/" .. v616.max)) or (v615 .. "/" .. v339);
				FlatIdent_1FC72 = 1;
			end
		end
	end,noMobText=function()
		return string.format("Lv %d | chưa thấy %s", v332, v334.mob);
	end});
	if ((v340 == "done") or (v340 == "changed")) then
		v47("Xong quest " .. v334.mob .. ", kiểm tra level và nhận quest tiếp");
	elseif (v340 == "died") then
		v47("Nhân vật đã chết, chờ hồi sinh rồi lập kế hoạch lại");
	end
end
local function v98()
	local FlatIdent_A446 = 0;
	local v341;
	local v342;
	local v343;
	local v344;
	while true do
		if (FlatIdent_A446 == 1) then
			if not v341 then
				v47("Không thấy Players." .. v8.Name .. ".Level");
				task.wait(3);
				return;
			end
			v342, v343 = v95(v341, "noquest");
			FlatIdent_A446 = 2;
		end
		if (FlatIdent_A446 == 2) then
			if not v342 then
				local FlatIdent_7EC25 = 0;
				while true do
					if (0 == FlatIdent_7EC25) then
						if v50("noquest") then
							local FlatIdent_1F620 = 0;
							while true do
								if (FlatIdent_1F620 == 0) then
									v40("Chưa lập được kế hoạch farm, thử lại sau 3 giây");
									task.wait(3);
									break;
								end
							end
						end
						return;
					end
				end
			end
			v47("Farm " .. v343.mob .. " (không nhận quest)");
			FlatIdent_A446 = 3;
		end
		if (FlatIdent_A446 == 0) then
			if not v51() then
				local FlatIdent_38BFA = 0;
				while true do
					if (FlatIdent_38BFA == 1) then
						return;
					end
					if (FlatIdent_38BFA == 0) then
						v40("Đang chờ nhân vật hồi sinh...");
						task.wait(1);
						FlatIdent_38BFA = 1;
					end
				end
			end
			v341 = v53();
			FlatIdent_A446 = 1;
		end
		if (FlatIdent_A446 == 3) then
			v344 = v92({mode="noquest",shouldStop=function()
				return v53() ~= v341;
			end,list=function()
				return v79(v343.mob);
			end,onNoMob=v96(v342),statusText=function(v618)
				return string.format("Lv %d | %s | %s | đã hạ %d", v341, v342.island, v343.mob, v618);
			end,noMobText=function(v619)
				return string.format("Lv %d | chưa thấy %s | đã hạ %d", v341, v343.mob, v619);
			end});
			if (v344 == "died") then
				v47("Nhân vật đã chết, chờ hồi sinh rồi lập kế hoạch lại");
			end
			break;
		end
	end
end
local function v99()
	local FlatIdent_6346B = 0;
	local v345;
	local v346;
	while true do
		if (FlatIdent_6346B == 0) then
			v345, v346 = v51();
			if not v346 then
				local FlatIdent_8BE54 = 0;
				while true do
					if (FlatIdent_8BE54 == 1) then
						task.wait(1);
						return;
					end
					if (FlatIdent_8BE54 == 0) then
						v40("Đang chờ nhân vật hồi sinh...");
						v25.nearestCenter = nil;
						FlatIdent_8BE54 = 1;
					end
				end
			end
			FlatIdent_6346B = 1;
		end
		if (FlatIdent_6346B == 1) then
			if not v25.nearestCenter then
				v25.nearestCenter = v346.Position;
			end
			v92({mode="nearest",list=function()
				local FlatIdent_3556F = 0;
				local v620;
				local v621;
				local v622;
				while true do
					if (FlatIdent_3556F == 1) then
						if (v17.NEAREST_FOLLOW_CHARACTER and v621) then
							v622 = v621.Position;
						end
						return v80(v622, v25.nearestRange);
					end
					if (FlatIdent_3556F == 0) then
						v620, v621 = v51();
						v622 = v25.nearestCenter;
						FlatIdent_3556F = 1;
					end
				end
			end,statusText=function(v623)
				return string.format("Nearest | Range %d | đã hạ %d", v25.nearestRange, v623);
			end,noMobText=function(v624)
				return string.format("Nearest | không có quái trong %d studs | đã hạ %d", v25.nearestRange, v624);
			end});
			break;
		end
	end
end
local function v100(v347)
	local FlatIdent_669F5 = 0;
	local v348;
	local v349;
	while true do
		if (FlatIdent_669F5 == 0) then
			v348, v349 = pcall(v347);
			if not v348 then
				local FlatIdent_8A8EC = 0;
				while true do
					if (0 == FlatIdent_8A8EC) then
						v47("LỖI: " .. tostring(v349));
						task.wait(2);
						break;
					end
				end
			end
			break;
		end
	end
end
local function v101()
	local FlatIdent_253F0 = 0;
	local v350;
	while true do
		if (0 == FlatIdent_253F0) then
			v350 = false;
			while v14() do
				local v625 = v49();
				if (v625 == "level") then
					v350 = true;
					v100(v97);
				elseif (v625 == "noquest") then
					local FlatIdent_5969 = 0;
					while true do
						if (FlatIdent_5969 == 0) then
							v350 = true;
							v100(v98);
							break;
						end
					end
				elseif (v625 == "nearest") then
					v350 = true;
					v100(v99);
				else
					local FlatIdent_810B1 = 0;
					while true do
						if (FlatIdent_810B1 == 0) then
							if v350 then
								local FlatIdent_7878 = 0;
								while true do
									if (FlatIdent_7878 == 0) then
										v350 = false;
										v65();
										break;
									end
								end
							end
							task.wait(0.3);
							break;
						end
					end
				end
			end
			break;
		end
	end
end
local function v102(v351, v352)
	local FlatIdent_21445 = 0;
	local v353;
	local v354;
	while true do
		if (0 == FlatIdent_21445) then
			if (not v351 or (v351.Parent ~= v352)) then
				return false;
			end
			v353 = v351:FindFirstChild("HumanoidRootPart");
			FlatIdent_21445 = 1;
		end
		if (FlatIdent_21445 == 1) then
			v354 = v351:FindFirstChildOfClass("Humanoid");
			if not v353 then
				return false;
			end
			FlatIdent_21445 = 2;
		end
		if (FlatIdent_21445 == 2) then
			if (v354 and (v354.Health <= 0)) then
				return false;
			end
			return true;
		end
	end
end
local function v103(v355)
	local v356 = nil;
	for v626, v627 in ipairs(v355:GetChildren()) do
		if (v627:IsA("Model") and v17.CANDY_TARGETS[v627.Name] and v102(v627, v355)) then
			local FlatIdent_B038 = 0;
			while true do
				if (FlatIdent_B038 == 0) then
					if (v25.lastType and (v627.Name == v25.lastType)) then
						return v627;
					end
					if not v356 then
						v356 = v627;
					end
					break;
				end
			end
		end
	end
	return v356;
end
local function v104()
	if v26.paused then
		return;
	end
	local v357, v358, v359 = v52();
	if (not v358 or (v359.Health <= 0)) then
		local FlatIdent_84D9 = 0;
		while true do
			if (FlatIdent_84D9 == 0) then
				v42("Candy: chờ nhân vật hồi sinh...");
				return;
			end
		end
	end
	local v360 = os.clock();
	if (v360 < v25.pauseUntil) then
		local FlatIdent_322B4 = 0;
		while true do
			if (FlatIdent_322B4 == 1) then
				return;
			end
			if (FlatIdent_322B4 == 0) then
				if not v25.paused then
					local FlatIdent_1A6FD = 0;
					while true do
						if (FlatIdent_1A6FD == 0) then
							v25.paused = true;
							v58();
							break;
						end
					end
				end
				v42("Candy: không gây damage, tắt bay " .. tostring(v17.PAUSE_FLY_TIME) .. "s rồi bay lại...");
				FlatIdent_322B4 = 1;
			end
		end
	end
	v25.paused = false;
	v56(v357, v358, v359);
	local v362 = workspace:FindFirstChild("Enemies");
	if not v362 then
		local FlatIdent_983A4 = 0;
		while true do
			if (FlatIdent_983A4 == 0) then
				v42("Candy: không thấy Workspace/Enemies");
				return;
			end
		end
	end
	local v363 = v25.candy_target;
	if not v102(v363, v362) then
		local FlatIdent_2DF14 = 0;
		while true do
			if (FlatIdent_2DF14 == 1) then
				v25.candy_target = nil;
				if ((v360 - v25.lastScan) >= 0.15) then
					local FlatIdent_6ED36 = 0;
					while true do
						if (FlatIdent_6ED36 == 1) then
							v25.candy_target = v363;
							break;
						end
						if (FlatIdent_6ED36 == 0) then
							v25.lastScan = v360;
							v363 = v103(v362);
							FlatIdent_6ED36 = 1;
						end
					end
				end
				break;
			end
			if (0 == FlatIdent_2DF14) then
				if v363 then
					v61(v363);
				end
				v363 = nil;
				FlatIdent_2DF14 = 1;
			end
		end
	end
	if v363 then
		local v836 = v363:FindFirstChild("HumanoidRootPart");
		v25.lastType = v363.Name;
		v25.noTargetSince = nil;
		v60(v363);
		local v840 = v26.pinned[v363];
		local v841 = (v840 and v840.cf.Position) or v836.Position;
		v358.CFrame = CFrame.new(v841 + Vector3.new(0, v17.HEIGHT_OFFSET, 0)) * v28;
		v358.AssemblyLinearVelocity = Vector3.zero;
		v358.AssemblyAngularVelocity = Vector3.zero;
		if ((v360 - v25.lastAttack) >= v17.ATTACK_DELAY) then
			v25.lastAttack = v360;
			v91(v357);
		end
		local v846 = v363:FindFirstChildOfClass("Humanoid");
		if (v25.damageTarget ~= v363) then
			local FlatIdent_79729 = 0;
			while true do
				if (FlatIdent_79729 == 1) then
					v25.lastHealth = (v846 and v846.Health) or 0;
					break;
				end
				if (0 == FlatIdent_79729) then
					v25.damageTarget = v363;
					v25.damageAt = v360;
					FlatIdent_79729 = 1;
				end
			end
		elseif v846 then
			local FlatIdent_D70D = 0;
			local v1166;
			while true do
				if (FlatIdent_D70D == 1) then
					v25.lastHealth = v1166;
					break;
				end
				if (FlatIdent_D70D == 0) then
					v1166 = v846.Health;
					if ((v1166 < (v25.lastHealth - 0.001)) or v25.weaponMissing) then
						v25.damageAt = v360;
					end
					FlatIdent_D70D = 1;
				end
			end
		end
		if (v846 and ((v360 - v25.damageAt) >= v17.NO_DAMAGE_TIMEOUT)) then
			v25.pauseUntil = v360 + v17.PAUSE_FLY_TIME;
			v25.damageTarget = nil;
			return;
		end
		local v847 = "";
		if v25.weaponMissing then
			v847 = " | thiếu vũ khí đã chọn";
		end
		v42("Candy: đang đánh " .. v363.Name .. v847);
	else
		local FlatIdent_340E5 = 0;
		local v849;
		while true do
			if (FlatIdent_340E5 == 3) then
				v358.AssemblyAngularVelocity = Vector3.zero;
				v42("Candy: chờ quái " .. v849 .. " hồi sinh...");
				break;
			end
			if (FlatIdent_340E5 == 0) then
				v25.damageTarget = nil;
				if not v25.noTargetSince then
					v25.noTargetSince = v360;
				end
				FlatIdent_340E5 = 1;
			end
			if (FlatIdent_340E5 == 2) then
				v358.CFrame = CFrame.new(v17.SPAWN_POS[v849]) * v28;
				v358.AssemblyLinearVelocity = Vector3.zero;
				FlatIdent_340E5 = 3;
			end
			if (FlatIdent_340E5 == 1) then
				v849 = v25.lastType or "Trainee";
				if ((v360 - v25.noTargetSince) >= v17.SWITCH_AREA_AFTER) then
					local FlatIdent_2B986 = 0;
					while true do
						if (1 == FlatIdent_2B986) then
							v25.noTargetSince = v360;
							break;
						end
						if (FlatIdent_2B986 == 0) then
							if (v849 == "Trainee") then
								v849 = "Bandit";
							else
								v849 = "Trainee";
							end
							v25.lastType = v849;
							FlatIdent_2B986 = 1;
						end
					end
				end
				FlatIdent_340E5 = 2;
			end
		end
	end
end
local function v105()
	if v36 then
		return;
	end
	local v364, v365 = v52();
	if v365 then
		local FlatIdent_3416F = 0;
		while true do
			if (FlatIdent_3416F == 0) then
				v28 = v365.CFrame - v365.CFrame.Position;
				v29 = true;
				break;
			end
		end
	end
	v25.candy_running = true;
	v25.candy_target = nil;
	v25.noTargetSince = nil;
	v25.weaponMissing = false;
	v25.paused = false;
	v25.pauseUntil = 0;
	v25.damageTarget = nil;
	v32 = nil;
	v33 = 0;
	local v373 = 0;
	v36 = v2.Heartbeat:Connect(function()
		local FlatIdent_15354 = 0;
		local v628;
		local v629;
		while true do
			if (FlatIdent_15354 == 0) then
				v628, v629 = pcall(v104);
				if (not v628 and ((os.clock() - v373) > 2)) then
					local FlatIdent_1B5ED = 0;
					while true do
						if (FlatIdent_1B5ED == 0) then
							v373 = os.clock();
							print("[Hub] LỖI farm candy: " .. tostring(v629));
							break;
						end
					end
				end
				break;
			end
		end
	end);
end
local function v106()
	local FlatIdent_826F7 = 0;
	while true do
		if (FlatIdent_826F7 == 0) then
			v25.candy_running = false;
			if v25.candy_target then
				v61(v25.candy_target);
			end
			FlatIdent_826F7 = 1;
		end
		if (FlatIdent_826F7 == 1) then
			v25.candy_target = nil;
			v25.paused = false;
			FlatIdent_826F7 = 2;
		end
		if (2 == FlatIdent_826F7) then
			v25.pauseUntil = 0;
			v25.damageTarget = nil;
			FlatIdent_826F7 = 3;
		end
		if (FlatIdent_826F7 == 3) then
			if v36 then
				local FlatIdent_1B418 = 0;
				while true do
					if (FlatIdent_1B418 == 0) then
						v36:Disconnect();
						v36 = nil;
						break;
					end
				end
			end
			v58();
			FlatIdent_826F7 = 4;
		end
		if (4 == FlatIdent_826F7) then
			v42("Candy: đã dừng");
			break;
		end
	end
end
local function v107(v379)
	local FlatIdent_2BA7A = 0;
	while true do
		if (FlatIdent_2BA7A == 1) then
			return nil;
		end
		if (FlatIdent_2BA7A == 0) then
			if v379:IsA("BasePart") then
				return v379;
			end
			if v379:IsA("Model") then
				return v379.PrimaryPart or v379:FindFirstChildWhichIsA("BasePart", true);
			end
			FlatIdent_2BA7A = 1;
		end
	end
end
local function v108()
	local FlatIdent_2C195 = 0;
	local v380;
	local v381;
	while true do
		if (FlatIdent_2C195 == 0) then
			v380 = {};
			v381 = workspace:FindFirstChild(v17.CHESTS_FOLDER);
			FlatIdent_2C195 = 1;
		end
		if (FlatIdent_2C195 == 2) then
			return v380, true;
		end
		if (1 == FlatIdent_2C195) then
			if not v381 then
				return v380, false;
			end
			for v630, v631 in ipairs(v381:GetChildren()) do
				local FlatIdent_2B7E9 = 0;
				local v632;
				while true do
					if (FlatIdent_2B7E9 == 0) then
						v632 = v107(v631);
						if v632 then
							table.insert(v380, {chest=v631,part=v632});
						end
						break;
					end
				end
			end
			FlatIdent_2C195 = 2;
		end
	end
end
local function v109()
	local FlatIdent_2B4B0 = 0;
	local v382;
	local v383;
	while true do
		if (FlatIdent_2B4B0 == 1) then
			if v25.chest_running then
				local FlatIdent_19FC0 = 0;
				while true do
					if (FlatIdent_19FC0 == 1) then
						return "Chest: đang farm, còn " .. #v382 .. " rương";
					end
					if (0 == FlatIdent_19FC0) then
						if not firetouchinterest then
							return "Chest: công cụ chạy script không hỗ trợ firetouchinterest";
						end
						if (#v382 == 0) then
							return "Chest: hết rương, đang chờ rương mới...";
						end
						FlatIdent_19FC0 = 1;
					end
				end
			end
			return "Chest: còn " .. #v382 .. " rương";
		end
		if (FlatIdent_2B4B0 == 0) then
			v382, v383 = v108();
			if not v383 then
				return "Chest: không thấy Workspace/" .. v17.CHESTS_FOLDER;
			end
			FlatIdent_2B4B0 = 1;
		end
	end
end
local function v110(v384)
	local v385 = v8.Character;
	local v386 = v385 and v385:FindFirstChild("HumanoidRootPart");
	if not v386 then
		return;
	end
	pcall(function()
		firetouchinterest(v386, v384, 1);
	end);
	task.wait(v17.TOUCH_DELAY);
	pcall(function()
		firetouchinterest(v386, v384, 0);
	end);
	task.wait(v17.TOUCH_END_DELAY);
end
local function v111()
	local FlatIdent_76025 = 0;
	local v388;
	while true do
		if (FlatIdent_76025 == 1) then
			v35 = v35 + 1;
			v388 = v35;
			FlatIdent_76025 = 2;
		end
		if (FlatIdent_76025 == 0) then
			if v25.chest_running then
				return;
			end
			v25.chest_running = true;
			FlatIdent_76025 = 1;
		end
		if (FlatIdent_76025 == 2) then
			v41(v109());
			task.spawn(function()
				while v14() and v25.chest_running and (v35 == v388) do
					if not firetouchinterest then
						task.wait(2);
					else
						local FlatIdent_7FF2C = 0;
						local v1093;
						local v1094;
						while true do
							if (0 == FlatIdent_7FF2C) then
								v1093, v1094 = v108();
								if (not v1094 or (#v1093 == 0)) then
									task.wait(1);
								else
									for v1174, v1175 in ipairs(v1093) do
										if (not v25.chest_running or (v35 ~= v388)) then
											break;
										end
										if v1175.part.Parent then
											v110(v1175.part);
										end
									end
								end
								break;
							end
						end
					end
				end
			end);
			break;
		end
	end
end
local function v112()
	local FlatIdent_31791 = 0;
	while true do
		if (FlatIdent_31791 == 0) then
			v25.chest_running = false;
			v35 = v35 + 1;
			FlatIdent_31791 = 1;
		end
		if (1 == FlatIdent_31791) then
			v41(v109());
			break;
		end
	end
end
local function v113(v390, v391)
	task.spawn(function()
		local FlatIdent_79D23 = 0;
		local v633;
		local v634;
		local v635;
		local v636;
		local v637;
		local v638;
		while true do
			if (FlatIdent_79D23 == 0) then
				v633 = v1:FindFirstChild("Remotes");
				v634 = v633 and v633:WaitForChild(v390, 3);
				FlatIdent_79D23 = 1;
			end
			if (FlatIdent_79D23 == 2) then
				v635, v636, v637, v638 = v72(v634, {"Buy",v391}, 5);
				if not v635 then
					v48(v391 .. ": server không trả lời trong 5 giây");
				elseif not v636 then
					v48(v391 .. ": lỗi " .. tostring(v638));
				elseif v637 then
					local v1176 = {};
					for v1189 = 1, v637.n do
						table.insert(v1176, tostring(v637[v1189]));
					end
					v48(v391 .. ": server trả về " .. table.concat(v1176, ", "));
				else
					v48(v391 .. ": đã gửi lệnh mua");
				end
				break;
			end
			if (FlatIdent_79D23 == 1) then
				if not v634 then
					local FlatIdent_58A9D = 0;
					while true do
						if (0 == FlatIdent_58A9D) then
							v48("Không thấy Remotes." .. v390);
							return;
						end
					end
				end
				v48("Đang mua " .. v391 .. "...");
				FlatIdent_79D23 = 2;
			end
		end
	end);
end
local function v114(v392)
	task.spawn(function()
		local v639 = v1:FindFirstChild("Remotes");
		local v640 = v639 and v639:WaitForChild(v17.TESTING_EVENT, 3);
		if not v640 then
			local FlatIdent_862BD = 0;
			while true do
				if (FlatIdent_862BD == 0) then
					print("[Hub] Shop: không thấy Remotes." .. v17.TESTING_EVENT);
					return;
				end
			end
		end
		local v641, v642, v643, v644 = v72(v640, v392, 5);
		if not v641 then
			print("[Hub] Shop: server không trả lời trong 5 giây");
		elseif not v642 then
			print("[Hub] Shop: lỗi " .. tostring(v644));
		end
	end);
end
local function v115()
	local v393 = v0:FindFirstChild(v8.Name);
	if not v393 then
		return "chưa load Data";
	end
	local v394 = v393:FindFirstChild("Data");
	if not v394 then
		return "không có Data";
	end
	local v395 = v394:FindFirstChild("Candy");
	if (v395 and v395:IsA("ValueBase")) then
		return tostring(v395.Value);
	end
	return "N/A";
end
local function v116(v396)
	local FlatIdent_5EF9 = 0;
	local v397;
	while true do
		if (FlatIdent_5EF9 == 0) then
			v397 = tostring(v396 or ""):gsub("[%s,]", "");
			return tonumber(v397);
		end
	end
end
local function v117()
	local FlatIdent_8CF9A = 0;
	local v398;
	local v399;
	while true do
		if (FlatIdent_8CF9A == 1) then
			v399 = v8:FindFirstChild("Data");
			if v399 then
				for v1005, v1006 in ipairs(v398) do
					local v1007 = v399:FindFirstChild(v1006);
					if (v1007 and v1007:IsA("ValueBase")) then
						return v1007;
					end
				end
			end
			FlatIdent_8CF9A = 2;
		end
		if (FlatIdent_8CF9A == 2) then
			return nil;
		end
		if (0 == FlatIdent_8CF9A) then
			v398 = {v17.POINTS_NAME,"AvailablePoints"};
			for v645, v646 in ipairs(v398) do
				local v647 = v8:FindFirstChild(v646);
				if (v647 and v647:IsA("ValueBase")) then
					return v647;
				end
			end
			FlatIdent_8CF9A = 1;
		end
	end
end
local function v118()
	local FlatIdent_7735C = 0;
	local v400;
	while true do
		if (FlatIdent_7735C == 1) then
			return "Điểm còn lại: N/A";
		end
		if (FlatIdent_7735C == 0) then
			v400 = v117();
			if v400 then
				return "Điểm còn lại: " .. tostring(v400.Value);
			end
			FlatIdent_7735C = 1;
		end
	end
end
local function v119(v401, v402)
	local v403 = v116(v402);
	if not v403 then
		local FlatIdent_33F65 = 0;
		while true do
			if (FlatIdent_33F65 == 0) then
				print("[Hub] Stats " .. v401 .. ": số không hợp lệ");
				return;
			end
		end
	end
	v403 = math.floor(v403);
	if (v403 <= 0) then
		return;
	end
	local v404 = v117();
	if (v404 and (type(v404.Value) == "number")) then
		local FlatIdent_2C010 = 0;
		while true do
			if (FlatIdent_2C010 == 0) then
				if (v404.Value <= 0) then
					return;
				end
				v403 = math.min(v403, math.floor(v404.Value));
				break;
			end
		end
	end
	local v405 = v1:FindFirstChild("Remotes");
	local v406 = v405 and v405:WaitForChild(v17.STAT_REMOTE, 3);
	if not v406 then
		local FlatIdent_1BD19 = 0;
		while true do
			if (FlatIdent_1BD19 == 0) then
				print("[Hub] Stats: không thấy Remotes." .. v17.STAT_REMOTE);
				return;
			end
		end
	end
	local v407, v408 = pcall(function()
		v406:FireServer(v401, v403);
	end);
	if not v407 then
		print("[Hub] Stats: lỗi " .. tostring(v408));
	end
	v44(v118());
end
local function v120(v409)
	local FlatIdent_7DB9E = 0;
	local v410;
	local v411;
	local v412;
	local v413;
	while true do
		if (FlatIdent_7DB9E == 4) then
			return v411;
		end
		if (FlatIdent_7DB9E == 0) then
			v410 = string.lower(v409);
			v411 = {};
			FlatIdent_7DB9E = 1;
		end
		if (FlatIdent_7DB9E == 2) then
			v413 = v8:FindFirstChildOfClass("Backpack");
			v412(v413, false);
			FlatIdent_7DB9E = 3;
		end
		if (FlatIdent_7DB9E == 1) then
			v412 = nil;
			function v412(v648, v649)
				if not v648 then
					return;
				end
				for v854, v855 in ipairs(v648:GetChildren()) do
					if v855:IsA("Tool") then
						local FlatIdent_6A6C4 = 0;
						local v1095;
						while true do
							if (FlatIdent_6A6C4 == 0) then
								v1095 = (v649 and v855.Name) or v855.ToolTip;
								if (string.lower(v1095) == v410) then
									table.insert(v411, v855);
								end
								break;
							end
						end
					end
				end
			end
			FlatIdent_7DB9E = 2;
		end
		if (FlatIdent_7DB9E == 3) then
			v412(v8.Character, false);
			if (#v411 == 0) then
				local FlatIdent_6D8EC = 0;
				while true do
					if (FlatIdent_6D8EC == 0) then
						v412(v413, true);
						v412(v8.Character, true);
						break;
					end
				end
			end
			FlatIdent_7DB9E = 4;
		end
	end
end
local function v121(v414, v415)
	local FlatIdent_25061 = 0;
	local v416;
	while true do
		if (FlatIdent_25061 == 0) then
			v416 = 0;
			for v650, v651 in ipairs(v120(v414)) do
				local v652 = v651:FindFirstChild("Mastery");
				if (v652 and v652:IsA("ValueBase")) then
					local FlatIdent_39A50 = 0;
					while true do
						if (FlatIdent_39A50 == 0) then
							if (v652.Value ~= v415) then
								v652.Value = v415;
							end
							v416 = v416 + 1;
							break;
						end
					end
				end
			end
			FlatIdent_25061 = 1;
		end
		if (FlatIdent_25061 == 1) then
			return v416;
		end
	end
end
local function v122()
	for v653, v654 in pairs(v25.masteryValues) do
		pcall(v121, v653, v654);
	end
end
local function v123(v417, v418)
	local FlatIdent_1FA0 = 0;
	local v419;
	while true do
		if (0 == FlatIdent_1FA0) then
			v419 = v116(v418);
			if not v419 then
				local FlatIdent_6A71B = 0;
				while true do
					if (0 == FlatIdent_6A71B) then
						print("[Hub] Mastery " .. v417 .. ": số không hợp lệ");
						return;
					end
				end
			end
			FlatIdent_1FA0 = 1;
		end
		if (FlatIdent_1FA0 == 1) then
			v25.masteryValues[v417] = v419;
			pcall(v121, v417, v419);
			break;
		end
	end
end
local v124 = 0;
local v125 = 0;
local function v126(v421)
	v124 = v124 + 1;
	v25.autoRandom = v421;
	if not v421 then
		return;
	end
	local v423 = v124;
	task.spawn(function()
		while v14() and (v124 == v423) do
			local FlatIdent_86AD = 0;
			local v856;
			local v857;
			while true do
				if (FlatIdent_86AD == 1) then
					if v857 then
						v72(v857, {"Buy"}, 5);
					end
					task.wait(v17.RANDOM_FRUIT_INTERVAL);
					break;
				end
				if (FlatIdent_86AD == 0) then
					v856 = v1:FindFirstChild("Remotes");
					v857 = v856 and v856:FindFirstChild("BFRandom");
					FlatIdent_86AD = 1;
				end
			end
		end
	end);
end
local function v127(v424)
	local FlatIdent_90271 = 0;
	while true do
		if (FlatIdent_90271 == 1) then
			return string.find(string.lower(v424.Name), v17.FRUIT_PATTERN, 1, true) ~= nil;
		end
		if (FlatIdent_90271 == 0) then
			if not v424:IsA("Tool") then
				return false;
			end
			if (string.lower(v424.ToolTip) == "devil fruit") then
				return true;
			end
			FlatIdent_90271 = 1;
		end
	end
end
local function v128()
	local FlatIdent_5E6B6 = 0;
	while true do
		if (FlatIdent_5E6B6 == 0) then
			for v655, v656 in ipairs(workspace:GetChildren()) do
				if v127(v656) then
					return v656;
				end
			end
			return nil;
		end
	end
end
local function v129(v425)
	local FlatIdent_81F9 = 0;
	local v426;
	local v428;
	while true do
		if (FlatIdent_81F9 == 1) then
			v26.paused = true;
			v428 = os.clock();
			FlatIdent_81F9 = 2;
		end
		if (FlatIdent_81F9 == 2) then
			while v14() and (v425.Parent == workspace) and v426.Parent and ((os.clock() - v428) < 4) do
				local v657, v658 = v51();
				if not v658 then
					break;
				end
				v658.AssemblyLinearVelocity = Vector3.zero;
				v658.CFrame = CFrame.new(v426.Position);
				if firetouchinterest then
					local FlatIdent_727DA = 0;
					while true do
						if (0 == FlatIdent_727DA) then
							pcall(firetouchinterest, v658, v426, 0);
							pcall(firetouchinterest, v658, v426, 1);
							break;
						end
					end
				end
				task.wait(0.1);
			end
			v26.paused = false;
			break;
		end
		if (FlatIdent_81F9 == 0) then
			v426 = v425:FindFirstChild("Handle") or v55(v425);
			if (not v426 or not v51()) then
				return;
			end
			FlatIdent_81F9 = 1;
		end
	end
end
local function v130(v429)
	v125 = v125 + 1;
	v25.autoCollect = v429;
	if not v429 then
		return;
	end
	local v431 = v125;
	task.spawn(function()
		while v14() and (v125 == v431) do
			local FlatIdent_6FF03 = 0;
			local v858;
			while true do
				if (FlatIdent_6FF03 == 0) then
					v858 = v128();
					if v858 then
						local FlatIdent_23179 = 0;
						while true do
							if (FlatIdent_23179 == 0) then
								pcall(v129, v858);
								v26.paused = false;
								break;
							end
						end
					end
					FlatIdent_6FF03 = 1;
				end
				if (FlatIdent_6FF03 == 1) then
					task.wait(v17.FRUIT_SCAN_INTERVAL);
					break;
				end
			end
		end
	end);
end
local v131 = nil;
local function v132(v432)
	local FlatIdent_7C89 = 0;
	while true do
		if (FlatIdent_7C89 == 0) then
			if v131 then
				local FlatIdent_D895 = 0;
				while true do
					if (FlatIdent_D895 == 0) then
						v131:Disconnect();
						v131 = nil;
						break;
					end
				end
			end
			if v432 then
				v131 = v8.Idled:Connect(function()
					pcall(function()
						local FlatIdent_60344 = 0;
						while true do
							if (FlatIdent_60344 == 0) then
								v4:CaptureController();
								v4:ClickButton2(Vector2.new());
								break;
							end
						end
					end);
				end);
			end
			break;
		end
	end
end
local function v133(v433)
	if v37 then
		local FlatIdent_7268B = 0;
		local v859;
		while true do
			if (FlatIdent_7268B == 1) then
				v859 = v8.Character;
				if (v859 and not v57()) then
					for v1141, v1142 in ipairs({"HumanoidRootPart","Torso","UpperTorso","LowerTorso","Head"}) do
						local FlatIdent_15C34 = 0;
						local v1143;
						while true do
							if (FlatIdent_15C34 == 0) then
								v1143 = v859:FindFirstChild(v1142);
								if (v1143 and v1143:IsA("BasePart")) then
									v1143.CanCollide = true;
								end
								break;
							end
						end
					end
				end
				break;
			end
			if (FlatIdent_7268B == 0) then
				v37:Disconnect();
				v37 = nil;
				FlatIdent_7268B = 1;
			end
		end
	end
	if v433 then
		v37 = v2.Stepped:Connect(function()
			local FlatIdent_D6BD = 0;
			local v1008;
			while true do
				if (FlatIdent_D6BD == 0) then
					v1008 = v8.Character;
					if not v1008 then
						return;
					end
					FlatIdent_D6BD = 1;
				end
				if (FlatIdent_D6BD == 1) then
					for v1097, v1098 in ipairs(v1008:GetChildren()) do
						if (v1098:IsA("BasePart") and v1098.CanCollide) then
							v1098.CanCollide = false;
						end
					end
					break;
				end
			end
		end);
	end
end
local v134 = {};
local function v135()
	local FlatIdent_665A5 = 0;
	local v435;
	while true do
		if (FlatIdent_665A5 == 1) then
			if (queue_on_teleport and (v17.SCRIPT_URL ~= "")) then
				pcall(queue_on_teleport, 'loadstring(game:HttpGet("' .. v17.SCRIPT_URL .. '"))()');
			end
			task.wait(2);
			FlatIdent_665A5 = 2;
		end
		if (FlatIdent_665A5 == 2) then
			v435 = 0;
			while v14() and v25.autoReconnect do
				local FlatIdent_1DD0B = 0;
				while true do
					if (FlatIdent_1DD0B == 1) then
						task.wait(8);
						break;
					end
					if (FlatIdent_1DD0B == 0) then
						v435 = v435 + 1;
						pcall(function()
							if ((v435 == 1) and (#v0:GetPlayers() > 1)) then
								v5:TeleportToPlaceInstance(game.PlaceId, game.JobId, v8);
							else
								v5:Teleport(game.PlaceId, v8);
							end
						end);
						FlatIdent_1DD0B = 1;
					end
				end
			end
			FlatIdent_665A5 = 3;
		end
		if (FlatIdent_665A5 == 3) then
			v25.reconnecting = false;
			break;
		end
		if (FlatIdent_665A5 == 0) then
			if v25.reconnecting then
				return;
			end
			v25.reconnecting = true;
			FlatIdent_665A5 = 1;
		end
	end
end
local function v136(v436)
	local FlatIdent_37395 = 0;
	while true do
		if (FlatIdent_37395 == 2) then
			if (v17.SCRIPT_URL == "") then
				print("[Hub] Auto Reconnect: chưa điền SCRIPT_URL nên sẽ vào lại server nhưng không tự chạy lại script");
			elseif queue_on_teleport then
				pcall(queue_on_teleport, 'loadstring(game:HttpGet("' .. v17.SCRIPT_URL .. '"))()');
			end
			table.insert(v134, v6.ErrorMessageChanged:Connect(function()
				local FlatIdent_87F0A = 0;
				local v664;
				local v665;
				while true do
					if (FlatIdent_87F0A == 0) then
						v664, v665 = pcall(function()
							return v6:GetErrorMessage();
						end);
						if (v25.autoReconnect and v664 and (v665 ~= "")) then
							task.spawn(v135);
						end
						break;
					end
				end
			end));
			FlatIdent_37395 = 3;
		end
		if (1 == FlatIdent_37395) then
			v134 = {};
			if not v436 then
				return;
			end
			FlatIdent_37395 = 2;
		end
		if (FlatIdent_37395 == 3) then
			task.spawn(function()
				pcall(function()
					local FlatIdent_5D58D = 0;
					local v860;
					local v861;
					while true do
						if (FlatIdent_5D58D == 1) then
							if (v861 and v25.autoReconnect) then
								table.insert(v134, v861.ChildAdded:Connect(function(v1144)
									if (v1144.Name == "ErrorPrompt") then
										task.spawn(v135);
									end
								end));
							end
							break;
						end
						if (FlatIdent_5D58D == 0) then
							v860 = v7:WaitForChild("RobloxPromptGui", 5);
							v861 = v860 and v860:WaitForChild("promptOverlay", 5);
							FlatIdent_5D58D = 1;
						end
					end
				end);
			end);
			break;
		end
		if (FlatIdent_37395 == 0) then
			v25.autoReconnect = v436;
			for v662, v663 in ipairs(v134) do
				pcall(function()
					v663:Disconnect();
				end);
			end
			FlatIdent_37395 = 1;
		end
	end
end
local v137 = nil;
local function v138(v438)
	local FlatIdent_8D26F = 0;
	local v439;
	while true do
		if (FlatIdent_8D26F == 1) then
			if v439 then
				if v439:IsA("ScreenGui") then
					v439.Enabled = not v438;
				else
					pcall(function()
						v439.Visible = not v438;
					end);
				end
			end
			if v438 then
				v137 = v9.ChildAdded:Connect(function(v1009)
					if (v1009.Name == "Notifications") then
						task.defer(v138, true);
					end
				end);
			end
			break;
		end
		if (FlatIdent_8D26F == 0) then
			if v137 then
				v137:Disconnect();
				v137 = nil;
			end
			v439 = v9:FindFirstChild("Notifications");
			FlatIdent_8D26F = 1;
		end
	end
end
local function v139(v440)
	local FlatIdent_3370B = 0;
	local v441;
	local v442;
	local v443;
	while true do
		if (FlatIdent_3370B == 3) then
			v443.CFrame = CFrame.new(v441);
			v45("Đã tp tới " .. v440.island);
			break;
		end
		if (FlatIdent_3370B == 0) then
			if v49() then
				local FlatIdent_1D0A6 = 0;
				while true do
					if (FlatIdent_1D0A6 == 0) then
						v45("Hãy tắt Auto Farm trước khi teleport");
						return;
					end
				end
			end
			v441 = v69(v440);
			FlatIdent_3370B = 1;
		end
		if (FlatIdent_3370B == 1) then
			if not v441 then
				local FlatIdent_63284 = 0;
				while true do
					if (FlatIdent_63284 == 0) then
						v45("Không thấy Workspace/Map/" .. v440.island);
						return;
					end
				end
			end
			v442, v443 = v51();
			FlatIdent_3370B = 2;
		end
		if (FlatIdent_3370B == 2) then
			if not v443 then
				local FlatIdent_74EA4 = 0;
				while true do
					if (FlatIdent_74EA4 == 0) then
						v45("Nhân vật đang chết");
						return;
					end
				end
			end
			v443.AssemblyLinearVelocity = Vector3.zero;
			FlatIdent_3370B = 3;
		end
	end
end
local v140 = {};
for v447, v448 in ipairs(v22) do
	for v666, v667 in ipairs(v448.options) do
		if v667.boss then
			v140[v76(v667.mob)] = true;
		end
	end
end
local v141 = {[1]=Color3.fromRGB(255, 255, 255),[2]=Color3.fromRGB(255, 220, 60),[3]=Color3.fromRGB(60, 150, 255)};
local function v142()
	local FlatIdent_84C31 = 0;
	local v449;
	while true do
		if (0 == FlatIdent_84C31) then
			v449 = {};
			for v668, v669 in ipairs(workspace:GetChildren()) do
				if (not v669:FindFirstChildOfClass("Humanoid") and (v127(v669) or string.find(string.lower(v669.Name), v17.FRUIT_PATTERN, 1, true))) then
					local FlatIdent_2BAA2 = 0;
					local v1011;
					while true do
						if (FlatIdent_2BAA2 == 0) then
							v1011 = v55(v669);
							if v1011 then
								table.insert(v449, {key=v669,text=v669.Name,part=v1011});
							end
							break;
						end
					end
				end
			end
			FlatIdent_84C31 = 1;
		end
		if (FlatIdent_84C31 == 1) then
			return v449;
		end
	end
end
local function v143()
	local FlatIdent_4BEE8 = 0;
	local v450;
	local v451;
	local v452;
	while true do
		if (FlatIdent_4BEE8 == 0) then
			v450 = {};
			v451 = {};
			FlatIdent_4BEE8 = 1;
		end
		if (FlatIdent_4BEE8 == 2) then
			if v452 then
				for v1014, v1015 in ipairs(v452:GetChildren()) do
					local v1016 = v451[v1015.Name];
					if not v1016 then
						local FlatIdent_23A2C = 0;
						local v1146;
						while true do
							if (FlatIdent_23A2C == 0) then
								v1146 = v67(v1015.Name);
								if v1146 then
									v1016 = v1146.cf.Position;
								end
								break;
							end
						end
					end
					if v1016 then
						table.insert(v450, {key=v1015,text=v1015.Name,position=v1016});
					end
				end
			end
			return v450;
		end
		if (FlatIdent_4BEE8 == 1) then
			for v670, v671 in ipairs(v22) do
				if v671.position then
					v451[v671.island] = v671.position;
				end
			end
			v452 = workspace:FindFirstChild("Map");
			FlatIdent_4BEE8 = 2;
		end
	end
end
local function v144()
	local FlatIdent_23B4 = 0;
	local v453;
	while true do
		if (FlatIdent_23B4 == 0) then
			v453 = {};
			for v672, v673 in ipairs(v0:GetPlayers()) do
				if ((v673 ~= v8) and v673.Character) then
					local v1017 = v673.Character:FindFirstChild("HumanoidRootPart");
					if v1017 then
						table.insert(v453, {key=v673,text=v673.Name,part=v1017});
					end
				end
			end
			FlatIdent_23B4 = 1;
		end
		if (FlatIdent_23B4 == 1) then
			return v453;
		end
	end
end
local function v145()
	local FlatIdent_57219 = 0;
	local v454;
	local v455;
	while true do
		if (FlatIdent_57219 == 1) then
			if v455 then
				for v1018, v1019 in ipairs(v455:GetChildren()) do
					local v1020 = v55(v1019);
					if v1020 then
						local FlatIdent_929B3 = 0;
						local v1147;
						while true do
							if (FlatIdent_929B3 == 0) then
								v1147 = tonumber(string.match(v1019.Name, "%d+")) or 1;
								table.insert(v454, {key=v1019,text=v1019.Name,part=v1020,color=(v141[v1147] or v141[1])});
								break;
							end
						end
					end
				end
			end
			return v454;
		end
		if (FlatIdent_57219 == 0) then
			v454 = {};
			v455 = workspace:FindFirstChild(v17.CHESTS_FOLDER);
			FlatIdent_57219 = 1;
		end
	end
end
local function v146()
	local v456 = {};
	local v457 = workspace:FindFirstChild("Enemies");
	if v457 then
		for v1021, v1022 in ipairs(v457:GetChildren()) do
			if v140[v76(v1022.Name)] then
				local FlatIdent_86FD = 0;
				local v1148;
				while true do
					if (FlatIdent_86FD == 0) then
						v1148 = v77(v1022);
						if v1148 then
							table.insert(v456, {key=v1022,text=("BOSS " .. v1022.Name),part=v1148});
						end
						break;
					end
				end
			end
		end
	end
	return v456;
end
local v147 = {fruit={enabled=false,collect=v142,color=Color3.fromRGB(255, 105, 220),items={}},island={enabled=false,collect=v143,color=Color3.fromRGB(255, 255, 255),items={}},players={enabled=false,collect=v144,color=Color3.fromRGB(255, 80, 80),items={}},chest={enabled=false,collect=v145,color=Color3.fromRGB(255, 255, 255),items={}},boss={enabled=false,collect=v146,color=Color3.fromRGB(255, 150, 40),items={}}};
local function v148(v458, v459)
	local FlatIdent_32079 = 0;
	local v460;
	local v466;
	while true do
		if (1 == FlatIdent_32079) then
			v460.StudsOffset = Vector3.new(0, 3, 0);
			v460.Adornee = v458;
			v466 = Instance.new("TextLabel");
			v466.Name = "Label";
			FlatIdent_32079 = 2;
		end
		if (0 == FlatIdent_32079) then
			v460 = Instance.new("BillboardGui");
			v460.Name = "EspTag";
			v460.AlwaysOnTop = true;
			v460.Size = UDim2.fromOffset(190, 22);
			FlatIdent_32079 = 1;
		end
		if (FlatIdent_32079 == 2) then
			v466.BackgroundTransparency = 1;
			v466.Size = UDim2.fromScale(1, 1);
			v466.Font = Enum.Font.GothamBold;
			v466.TextSize = 13;
			FlatIdent_32079 = 3;
		end
		if (FlatIdent_32079 == 3) then
			v466.TextColor3 = v459;
			v466.TextStrokeTransparency = 0.3;
			v466.Parent = v460;
			v460.Parent = v9;
			FlatIdent_32079 = 4;
		end
		if (FlatIdent_32079 == 4) then
			return v460;
		end
	end
end
local function v149(v477)
	local FlatIdent_89311 = 0;
	local v478;
	while true do
		if (FlatIdent_89311 == 3) then
			v478.Size = Vector3.new(1, 1, 1);
			v478.Position = v477;
			FlatIdent_89311 = 4;
		end
		if (2 == FlatIdent_89311) then
			v478.CanQuery = false;
			v478.Transparency = 1;
			FlatIdent_89311 = 3;
		end
		if (FlatIdent_89311 == 4) then
			v478.Parent = workspace.CurrentCamera or workspace;
			return v478;
		end
		if (FlatIdent_89311 == 0) then
			v478 = Instance.new("Part");
			v478.Name = "EspAnchor";
			FlatIdent_89311 = 1;
		end
		if (FlatIdent_89311 == 1) then
			v478.Anchored = true;
			v478.CanCollide = false;
			FlatIdent_89311 = 2;
		end
	end
end
local function v150(v487)
	for v674, v675 in pairs(v487.items) do
		v675.gui:Destroy();
		if v675.anchor then
			v675.anchor:Destroy();
		end
		v487.items[v674] = nil;
	end
end
local function v151(v488)
	if not v488.enabled then
		if (next(v488.items) ~= nil) then
			v150(v488);
		end
		return;
	end
	local v489, v490 = v51();
	local v491 = {};
	for v677, v678 in ipairs(v488.collect()) do
		v491[v678.key] = v678;
	end
	for v680, v681 in pairs(v488.items) do
		if (not v491[v680] or not v681.gui.Parent) then
			v681.gui:Destroy();
			if v681.anchor then
				v681.anchor:Destroy();
			end
			v488.items[v680] = nil;
		end
	end
	for v682, v683 in pairs(v491) do
		local FlatIdent_30671 = 0;
		local v684;
		local v685;
		local v686;
		local v687;
		while true do
			if (FlatIdent_30671 == 0) then
				v684 = v488.items[v682];
				if not v684 then
					local FlatIdent_58DB0 = 0;
					local v1024;
					local v1025;
					while true do
						if (FlatIdent_58DB0 == 0) then
							v1024 = nil;
							v1025 = v683.part;
							FlatIdent_58DB0 = 1;
						end
						if (FlatIdent_58DB0 == 1) then
							if not v1025 then
								v1024 = v149(v683.position);
								v1025 = v1024;
							end
							v684 = {gui=v148(v1025, v683.color or v488.color),anchor=v1024};
							FlatIdent_58DB0 = 2;
						end
						if (FlatIdent_58DB0 == 2) then
							v488.items[v682] = v684;
							break;
						end
					end
				end
				FlatIdent_30671 = 1;
			end
			if (FlatIdent_30671 == 3) then
				v687 = v684.gui:FindFirstChild("Label");
				if v687 then
					local FlatIdent_3A655 = 0;
					while true do
						if (FlatIdent_3A655 == 0) then
							v687.Text = v686;
							if v683.color then
								v687.TextColor3 = v683.color;
							end
							break;
						end
					end
				end
				break;
			end
			if (FlatIdent_30671 == 2) then
				v686 = v683.text;
				if (v490 and v685) then
					local v1028 = math.max(0, math.floor((v685 - v490.Position).Magnitude + 0.5));
					v686 = string.format("%s [%dm]", v683.text, v1028);
				end
				FlatIdent_30671 = 3;
			end
			if (FlatIdent_30671 == 1) then
				v685 = v683.position;
				if v683.part then
					v685 = v683.part.Position;
				end
				FlatIdent_30671 = 2;
			end
		end
	end
end
local function v152()
	while v14() do
		local FlatIdent_2F94A = 0;
		while true do
			if (FlatIdent_2F94A == 0) then
				for v862, v863 in pairs(v147) do
					local v864, v865 = pcall(v151, v863);
					if not v864 then
						print("[Hub] LỖI ESP " .. v862 .. ": " .. tostring(v865));
					end
				end
				task.wait(v17.ESP_INTERVAL);
				break;
			end
		end
	end
end
local v153 = {bg=Color3.fromRGB(26, 26, 32),side=Color3.fromRGB(20, 20, 25),row=Color3.fromRGB(42, 42, 52),field=Color3.fromRGB(28, 28, 34),accent=Color3.fromRGB(60, 110, 200),accentText=Color3.fromRGB(130, 175, 255),on=Color3.fromRGB(46, 160, 90),off=Color3.fromRGB(85, 85, 100),text=Color3.new(1, 1, 1)};
local function v154(v492, v493, v494)
	local v495 = Instance.new(v492);
	for v688, v689 in pairs(v493) do
		v495[v688] = v689;
	end
	v495.Parent = v494;
	return v495;
end
local function v155(v497, v498)
	return v154("UICorner", {CornerRadius=UDim.new(0, v498 or 6)}, v497);
end
local function v156(v499)
	return (v499.UserInputType == Enum.UserInputType.MouseButton1) or (v499.UserInputType == Enum.UserInputType.Touch);
end
local function v157()
	local FlatIdent_771FD = 0;
	local v500;
	local v501;
	local v502;
	local v503;
	local v504;
	local v505;
	local v506;
	local v507;
	local v508;
	local v509;
	local v510;
	local v511;
	local v512;
	local v513;
	local v514;
	local v515;
	local v516;
	while true do
		if (0 == FlatIdent_771FD) then
			v500 = v154("ScreenGui", {Name="WAzuzuHub",ResetOnSpawn=false,DisplayOrder=999,ZIndexBehavior=Enum.ZIndexBehavior.Sibling});
			v501 = false;
			if gethui then
				v501 = pcall(function()
					v500.Parent = gethui();
				end);
			end
			FlatIdent_771FD = 1;
		end
		if (FlatIdent_771FD == 8) then
			function v514(v698)
				for v867, v868 in ipairs(v513) do
					if (v868 ~= v698) then
						v868.close();
					end
				end
			end
			v515 = nil;
			function v515(v699)
				local FlatIdent_1F538 = 0;
				while true do
					if (FlatIdent_1F538 == 0) then
						v514();
						for v869, v870 in ipairs(v512) do
							local FlatIdent_2B956 = 0;
							while true do
								if (FlatIdent_2B956 == 0) then
									v870.page.Visible = v870 == v699;
									v870.button.BackgroundColor3 = ((v870 == v699) and v153.accent) or v153.row;
									break;
								end
							end
						end
						break;
					end
				end
			end
			FlatIdent_771FD = 9;
		end
		if (FlatIdent_771FD == 1) then
			if not v501 then
				v501 = pcall(function()
					v500.Parent = v7;
				end);
			end
			if (not v501 or not v500.Parent) then
				v500.Parent = v9;
			end
			v502 = v154("Frame", {Name="Main",Size=UDim2.fromOffset(520, 350),Position=UDim2.new(0.5, -260, 0.5, -175),BackgroundColor3=v153.bg,BorderSizePixel=0,Active=true,ClipsDescendants=true}, v500);
			FlatIdent_771FD = 2;
		end
		if (FlatIdent_771FD == 4) then
			v154("UIPadding", {PaddingTop=UDim.new(0, 5),PaddingLeft=UDim.new(0, 5),PaddingRight=UDim.new(0, 5)}, v506);
			v507 = v154("Frame", {Position=UDim2.fromOffset(108, 0),Size=UDim2.new(1, -108, 1, 0),BackgroundTransparency=1}, v505);
			v508, v509, v510 = false, nil, nil;
			FlatIdent_771FD = 5;
		end
		if (3 == FlatIdent_771FD) then
			v505 = v154("Frame", {Position=UDim2.fromOffset(0, 30),Size=UDim2.new(1, 0, 1, -30),BackgroundTransparency=1}, v502);
			v506 = v154("ScrollingFrame", {Size=UDim2.new(0, 104, 1, 0),BackgroundColor3=v153.side,BorderSizePixel=0,ScrollBarThickness=0,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y}, v505);
			v154("UIListLayout", {Padding=UDim.new(0, 3),SortOrder=Enum.SortOrder.LayoutOrder}, v506);
			FlatIdent_771FD = 4;
		end
		if (6 == FlatIdent_771FD) then
			v511 = false;
			v504.Activated:Connect(function()
				local FlatIdent_37906 = 0;
				while true do
					if (FlatIdent_37906 == 0) then
						v511 = not v511;
						v505.Visible = not v511;
						FlatIdent_37906 = 1;
					end
					if (FlatIdent_37906 == 1) then
						v502.Size = (v511 and UDim2.fromOffset(520, 30)) or UDim2.fromOffset(520, 350);
						break;
					end
				end
			end);
			v16(v3.InputBegan:Connect(function(v696, v697)
				if (not v697 and (v696.KeyCode == Enum.KeyCode.RightShift)) then
					v502.Visible = not v502.Visible;
				end
			end));
			FlatIdent_771FD = 7;
		end
		if (2 == FlatIdent_771FD) then
			v155(v502, 8);
			v503 = v154("TextLabel", {Size=UDim2.new(1, 0, 0, 30),BackgroundColor3=v153.accent,BorderSizePixel=0,Font=Enum.Font.GothamBold,TextSize=13,TextColor3=v153.text,TextXAlignment=Enum.TextXAlignment.Left,Text=("  " .. v17.HUB_NAME)}, v502);
			v504 = v154("TextButton", {Size=UDim2.fromOffset(30, 30),Position=UDim2.new(1, -30, 0, 0),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=16,TextColor3=v153.text,Text="-"}, v503);
			FlatIdent_771FD = 3;
		end
		if (7 == FlatIdent_771FD) then
			v512 = {};
			v513 = {};
			v514 = nil;
			FlatIdent_771FD = 8;
		end
		if (FlatIdent_771FD == 5) then
			v503.InputBegan:Connect(function(v691)
				if v156(v691) then
					local FlatIdent_4A2C5 = 0;
					while true do
						if (FlatIdent_4A2C5 == 0) then
							v508 = true;
							v509 = v691.Position;
							FlatIdent_4A2C5 = 1;
						end
						if (FlatIdent_4A2C5 == 1) then
							v510 = v502.Position;
							break;
						end
					end
				end
			end);
			v16(v3.InputChanged:Connect(function(v692)
				if (v508 and ((v692.UserInputType == Enum.UserInputType.MouseMovement) or (v692.UserInputType == Enum.UserInputType.Touch))) then
					local FlatIdent_93540 = 0;
					local v1034;
					while true do
						if (FlatIdent_93540 == 0) then
							v1034 = v692.Position - v509;
							v502.Position = UDim2.new(v510.X.Scale, v510.X.Offset + v1034.X, v510.Y.Scale, v510.Y.Offset + v1034.Y);
							break;
						end
					end
				end
			end));
			v16(v3.InputEnded:Connect(function(v693)
				if v156(v693) then
					v508 = false;
				end
			end));
			FlatIdent_771FD = 6;
		end
		if (9 == FlatIdent_771FD) then
			v516 = {gui=v500};
			v516.tab = function(v700)
				local v701 = {};
				local v702 = v154("TextButton", {Size=UDim2.new(1, 0, 0, 28),BackgroundColor3=v153.row,BorderSizePixel=0,Font=Enum.Font.Gotham,TextSize=12,TextColor3=v153.text,Text=v700,AutoButtonColor=false,LayoutOrder=(#v512 + 1)}, v506);
				v155(v702, 6);
				local v703 = v154("ScrollingFrame", {Size=UDim2.new(1, 0, 1, 0),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=4,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,Visible=false}, v507);
				v154("UIListLayout", {Padding=UDim.new(0, 4),SortOrder=Enum.SortOrder.LayoutOrder}, v703);
				v154("UIPadding", {PaddingTop=UDim.new(0, 6),PaddingLeft=UDim.new(0, 4),PaddingBottom=UDim.new(0, 6)}, v703);
				v701.page = v703;
				v701.button = v702;
				table.insert(v512, v701);
				v702.Activated:Connect(function()
					v515(v701);
				end);
				if (#v512 == 1) then
					v515(v701);
				end
				local v706 = 0;
				local function v707()
					local FlatIdent_48A8C = 0;
					while true do
						if (FlatIdent_48A8C == 0) then
							v706 = v706 + 1;
							return v706;
						end
					end
				end
				local function v708(v873)
					local v874 = v154("Frame", {Size=UDim2.new(1, -10, 0, v873),BackgroundColor3=v153.row,BorderSizePixel=0,LayoutOrder=v707()}, v703);
					v155(v874, 6);
					return v874;
				end
				local function v709(v875, v876, v877)
					return v154("TextLabel", {Position=UDim2.fromOffset(8, 0),Size=UDim2.new(1, v877 or -16, 0, 28),BackgroundTransparency=1,Font=Enum.Font.Gotham,TextSize=12,TextColor3=v153.text,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,Text=v876}, v875);
				end
				v701.section = function(v878)
					v154("TextLabel", {Size=UDim2.new(1, -10, 0, 22),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=13,TextColor3=v153.accentText,TextXAlignment=Enum.TextXAlignment.Left,Text=v878,LayoutOrder=v707()}, v703);
				end;
				v701.label = function(v879)
					local FlatIdent_109CF = 0;
					local v880;
					local v881;
					while true do
						if (FlatIdent_109CF == 1) then
							v881.Size = UDim2.new(1, -16, 1, 0);
							return {row=v880,set=function(v1037)
								v881.Text = v1037;
							end};
						end
						if (FlatIdent_109CF == 0) then
							v880 = v708(26);
							v881 = v709(v880, v879);
							FlatIdent_109CF = 1;
						end
					end
				end;
				v701.toggle = function(v883, v884, v885)
					local FlatIdent_398FF = 0;
					local v886;
					local v887;
					local v888;
					local v889;
					local v890;
					local v891;
					local v892;
					while true do
						if (FlatIdent_398FF == 2) then
							function v890()
								v887.BackgroundColor3 = (v889 and v153.on) or v153.off;
								v888.Position = (v889 and UDim2.fromOffset(22, 2)) or UDim2.fromOffset(2, 2);
							end
							v891 = nil;
							function v891(v1041)
								local FlatIdent_44005 = 0;
								while true do
									if (FlatIdent_44005 == 1) then
										v885(v889);
										break;
									end
									if (FlatIdent_44005 == 0) then
										v889 = v1041;
										v890();
										FlatIdent_44005 = 1;
									end
								end
							end
							v892 = v154("TextButton", {Size=UDim2.fromScale(1, 1),BackgroundTransparency=1,Text=""}, v886);
							FlatIdent_398FF = 3;
						end
						if (FlatIdent_398FF == 1) then
							v888 = v154("Frame", {Size=UDim2.fromOffset(14, 14),Position=UDim2.fromOffset(2, 2),BackgroundColor3=v153.text,BorderSizePixel=0}, v887);
							v155(v888, 7);
							v889 = false;
							v890 = nil;
							FlatIdent_398FF = 2;
						end
						if (0 == FlatIdent_398FF) then
							v886 = v708(28);
							v709(v886, v883, -64);
							v887 = v154("Frame", {Size=UDim2.fromOffset(38, 18),Position=UDim2.new(1, -46, 0.5, -9),BackgroundColor3=v153.off,BorderSizePixel=0}, v886);
							v155(v887, 9);
							FlatIdent_398FF = 1;
						end
						if (FlatIdent_398FF == 3) then
							v892.Activated:Connect(function()
								local FlatIdent_58BB3 = 0;
								while true do
									if (FlatIdent_58BB3 == 0) then
										v514();
										v891(not v889);
										break;
									end
								end
							end);
							if v884 then
								v891(true);
							end
							return {set=v891};
						end
					end
				end;
				v701.button = function(v893, v894)
					local FlatIdent_2B908 = 0;
					local v895;
					while true do
						if (1 == FlatIdent_2B908) then
							v895.Activated:Connect(function()
								local FlatIdent_7F2A4 = 0;
								while true do
									if (FlatIdent_7F2A4 == 0) then
										v514();
										task.spawn(v894);
										break;
									end
								end
							end);
							break;
						end
						if (FlatIdent_2B908 == 0) then
							v895 = v154("TextButton", {Size=UDim2.new(1, -10, 0, 28),BackgroundColor3=v153.accent,BorderSizePixel=0,Font=Enum.Font.Gotham,TextSize=12,TextColor3=v153.text,Text=v893,LayoutOrder=v707()}, v703);
							v155(v895, 6);
							FlatIdent_2B908 = 1;
						end
					end
				end;
				v701.input = function(v896, v897)
					local FlatIdent_47DDA = 0;
					local v898;
					local v899;
					while true do
						if (FlatIdent_47DDA == 2) then
							v899.Focused:Connect(function()
								v514();
							end);
							v899.FocusLost:Connect(function()
								if (v899.Text ~= "") then
									task.spawn(v897, v899.Text);
								end
							end);
							break;
						end
						if (0 == FlatIdent_47DDA) then
							v898 = v708(28);
							v709(v898, v896, -100);
							FlatIdent_47DDA = 1;
						end
						if (FlatIdent_47DDA == 1) then
							v899 = v154("TextBox", {Position=UDim2.new(1, -92, 0.5, -10),Size=UDim2.fromOffset(84, 20),BackgroundColor3=v153.field,BorderSizePixel=0,Font=Enum.Font.Gotham,TextSize=12,TextColor3=v153.text,PlaceholderText="0",Text="",ClearTextOnFocus=false}, v898);
							v155(v899, 4);
							FlatIdent_47DDA = 2;
						end
					end
				end;
				v701.slider = function(v900, v901, v902, v903, v904)
					local FlatIdent_64015 = 0;
					local v905;
					local v907;
					local v908;
					local v909;
					local v910;
					local v911;
					local v912;
					local v913;
					local v914;
					local v915;
					while true do
						if (FlatIdent_64015 == 0) then
							v905 = v708(46);
							v709(v905, v900, -90).Size = UDim2.new(1, -90, 0, 26);
							v907 = v154("TextBox", {Position=UDim2.new(1, -68, 0, 4),Size=UDim2.fromOffset(60, 18),BackgroundColor3=v153.field,BorderSizePixel=0,Font=Enum.Font.Gotham,TextSize=12,TextColor3=v153.text,Text=tostring(v903),ClearTextOnFocus=false}, v905);
							FlatIdent_64015 = 1;
						end
						if (FlatIdent_64015 == 6) then
							v915.InputBegan:Connect(function(v1048)
								if v156(v1048) then
									local FlatIdent_36690 = 0;
									while true do
										if (FlatIdent_36690 == 0) then
											v514();
											v913 = true;
											FlatIdent_36690 = 1;
										end
										if (FlatIdent_36690 == 1) then
											v914(v1048);
											break;
										end
									end
								end
							end);
							v16(v3.InputChanged:Connect(function(v1049)
								if (v913 and ((v1049.UserInputType == Enum.UserInputType.MouseMovement) or (v1049.UserInputType == Enum.UserInputType.Touch))) then
									v914(v1049);
								end
							end));
							v16(v3.InputEnded:Connect(function(v1050)
								if v156(v1050) then
									v913 = false;
								end
							end));
							FlatIdent_64015 = 7;
						end
						if (FlatIdent_64015 == 2) then
							v909 = v154("Frame", {Size=UDim2.fromScale(0, 1),BackgroundColor3=v153.accent,BorderSizePixel=0}, v908);
							v155(v909, 3);
							v910 = v903;
							FlatIdent_64015 = 3;
						end
						if (FlatIdent_64015 == 4) then
							function v912(v1044, v1045)
								local FlatIdent_2ED78 = 0;
								while true do
									if (FlatIdent_2ED78 == 0) then
										v910 = math.floor(v1044 + 0.5);
										v911();
										FlatIdent_2ED78 = 1;
									end
									if (FlatIdent_2ED78 == 1) then
										if v1045 then
											v904(v910);
										end
										break;
									end
								end
							end
							v911();
							v913 = false;
							FlatIdent_64015 = 5;
						end
						if (FlatIdent_64015 == 5) then
							v914 = nil;
							function v914(v1046)
								local v1047 = math.clamp((v1046.Position.X - v908.AbsolutePosition.X) / math.max(v908.AbsoluteSize.X, 1), 0, 1);
								v912(v901 + (v1047 * (v902 - v901)), true);
							end
							v915 = v154("TextButton", {Position=UDim2.new(0, 0, 0, 24),Size=UDim2.new(1, 0, 0, 22),BackgroundTransparency=1,Text=""}, v905);
							FlatIdent_64015 = 6;
						end
						if (FlatIdent_64015 == 7) then
							v907.Focused:Connect(function()
								v514();
							end);
							v907.FocusLost:Connect(function()
								local FlatIdent_39734 = 0;
								local v1051;
								while true do
									if (FlatIdent_39734 == 0) then
										v1051 = tonumber(v907.Text);
										if v1051 then
											v912(math.clamp(v1051, 1, 5000), true);
										else
											v911();
										end
										break;
									end
								end
							end);
							return {row=v905,show=function(v1052)
								v905.Visible = v1052;
							end,set=function(v1054)
								v912(v1054, false);
							end};
						end
						if (FlatIdent_64015 == 3) then
							v911 = nil;
							function v911()
								local FlatIdent_19705 = 0;
								while true do
									if (0 == FlatIdent_19705) then
										v909.Size = UDim2.fromScale(math.clamp((v910 - v901) / (v902 - v901), 0, 1), 1);
										v907.Text = tostring(v910);
										break;
									end
								end
							end
							v912 = nil;
							FlatIdent_64015 = 4;
						end
						if (FlatIdent_64015 == 1) then
							v155(v907, 4);
							v908 = v154("Frame", {Position=UDim2.new(0, 8, 0, 33),Size=UDim2.new(1, -16, 0, 6),BackgroundColor3=v153.off,BorderSizePixel=0}, v905);
							v155(v908, 3);
							FlatIdent_64015 = 2;
						end
					end
				end;
				v701.dropdown = function(v916, v917, v918, v919)
					local FlatIdent_1A0B9 = 0;
					local v920;
					local v921;
					local v922;
					local v924;
					local v925;
					local v926;
					local v927;
					local v928;
					local v929;
					while true do
						if (FlatIdent_1A0B9 == 4) then
							v929 = nil;
							function v929()
								v922.Text = v916 .. ": " .. tostring(v926);
							end
							v929();
							FlatIdent_1A0B9 = 5;
						end
						if (FlatIdent_1A0B9 == 2) then
							v924 = v154("TextLabel", {AnchorPoint=Vector2.new(0.5, 0.5),Position=UDim2.new(1, -16, 0.5, 0),Size=UDim2.fromOffset(16, 16),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=14,TextColor3=v153.text,Text=">"}, v921);
							v925 = v154("Frame", {Size=UDim2.new(1, 0, 0, 0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Visible=false,LayoutOrder=2}, v920);
							v154("UIListLayout", {Padding=UDim.new(0, 2),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Right}, v925);
							FlatIdent_1A0B9 = 3;
						end
						if (FlatIdent_1A0B9 == 1) then
							v155(v921, 6);
							v922 = v709(v921, "", -40);
							v922.Size = UDim2.new(1, -40, 1, 0);
							FlatIdent_1A0B9 = 2;
						end
						if (FlatIdent_1A0B9 == 0) then
							v920 = v154("Frame", {Size=UDim2.new(1, -10, 0, 0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=v707()}, v703);
							v154("UIListLayout", {Padding=UDim.new(0, 2),SortOrder=Enum.SortOrder.LayoutOrder}, v920);
							v921 = v154("TextButton", {Size=UDim2.new(1, 0, 0, 28),BackgroundColor3=v153.row,BorderSizePixel=0,AutoButtonColor=false,Text="",LayoutOrder=1}, v920);
							FlatIdent_1A0B9 = 1;
						end
						if (FlatIdent_1A0B9 == 3) then
							v926 = v918;
							v927 = false;
							v928 = {};
							FlatIdent_1A0B9 = 4;
						end
						if (FlatIdent_1A0B9 == 6) then
							table.insert(v513, v928);
							return v928;
						end
						if (FlatIdent_1A0B9 == 5) then
							v928.close = function()
								if v927 then
									local FlatIdent_8B9DB = 0;
									while true do
										if (FlatIdent_8B9DB == 0) then
											v927 = false;
											v925.Visible = false;
											FlatIdent_8B9DB = 1;
										end
										if (FlatIdent_8B9DB == 1) then
											v924.Rotation = 0;
											break;
										end
									end
								end
							end;
							v921.Activated:Connect(function()
								if v927 then
									v928.close();
								else
									local FlatIdent_5D59E = 0;
									while true do
										if (FlatIdent_5D59E == 1) then
											v925.Visible = true;
											v924.Rotation = 90;
											break;
										end
										if (FlatIdent_5D59E == 0) then
											v514(v928);
											v927 = true;
											FlatIdent_5D59E = 1;
										end
									end
								end
							end);
							for v1056, v1057 in ipairs(v917) do
								local FlatIdent_45054 = 0;
								local v1058;
								while true do
									if (FlatIdent_45054 == 1) then
										v1058.Activated:Connect(function()
											local FlatIdent_9874B = 0;
											while true do
												if (FlatIdent_9874B == 0) then
													v926 = v1057.value;
													v929();
													FlatIdent_9874B = 1;
												end
												if (FlatIdent_9874B == 1) then
													v928.close();
													v919(v1057.value);
													break;
												end
											end
										end);
										break;
									end
									if (FlatIdent_45054 == 0) then
										v1058 = v154("TextButton", {Size=UDim2.new(1, -14, 0, 26),BackgroundColor3=v153.field,BorderSizePixel=0,Font=Enum.Font.Gotham,TextSize=12,TextColor3=v153.text,TextXAlignment=Enum.TextXAlignment.Left,Text=("  " .. (v1057.label or v1057.value)),LayoutOrder=v1056}, v925);
										v155(v1058, 5);
										FlatIdent_45054 = 1;
									end
								end
							end
							FlatIdent_1A0B9 = 6;
						end
					end
				end;
				return v701;
			end;
			return v516;
		end
	end
end
local v158 = "https://raw.githubusercontent.com/DarkNetworks/VanisUI/main/Source.lua";
local function v159()
	local v518 = hookfunction or hook_function or detour_function;
	local v519 = getnamecallmethod or get_namecall_method;
	local v520 = checkcaller or check_caller;
	local v521 = getconnections or get_connections;
	local v522 = request or http_request or (syn and syn.request) or (http and http.request);
	if not (v518 and v519 and v520 and v521 and v522) then
		return nil, "công cụ chạy script thiếu hookfunction / getconnections / checkcaller / request";
	end
	local v523, v524 = pcall(function()
		return game:HttpGet(v158);
	end);
	if (not v523 or (type(v524) ~= "string") or (v524 == "")) then
		return nil, "không tải được thư viện: " .. tostring(v524);
	end
	local v525 = "local UpdateToggle = {}";
	local v526, v527 = string.find(v524, v525, 1, true);
	if v526 then
		v524 = string.sub(v524, 1, v527) .. " local f = false" .. string.sub(v524, v527 + 1);
	end
	local v528, v529 = loadstring(v524);
	if not v528 then
		return nil, "thư viện lỗi cú pháp: " .. tostring(v529);
	end
	local v530, v531 = pcall(v528);
	if (not v530 or (type(v531) ~= "table")) then
		return nil, "thư viện báo lỗi khi chạy: " .. tostring(v531);
	end
	return v531, nil;
end
local function v160(v532)
	local FlatIdent_7CC7D = 0;
	local v533;
	local v534;
	local v535;
	local v536;
	local v537;
	local v538;
	while true do
		if (4 == FlatIdent_7CC7D) then
			v537.tab = function(v719)
				local v720 = v534:CreateFrame(v719);
				local v721 = v538(v720);
				local v722 = {};
				local v723 = {};
				local function v724(v935, v936)
					local FlatIdent_5EFB2 = 0;
					while true do
						if (FlatIdent_5EFB2 == 0) then
							v722[v935] = v936;
							v935.Visible = v936;
							break;
						end
					end
				end
				local function v725()
					local FlatIdent_24BE7 = 0;
					local v939;
					while true do
						if (FlatIdent_24BE7 == 1) then
							return v939;
						end
						if (FlatIdent_24BE7 == 0) then
							v939 = nil;
							if v721 then
								for v1155, v1156 in ipairs(v721:GetChildren()) do
									if v1156:IsA("Frame") then
										v939 = v1156;
									end
								end
							end
							FlatIdent_24BE7 = 1;
						end
					end
				end
				if v721 then
					local FlatIdent_4EA95 = 0;
					local v1059;
					local v1060;
					local v1061;
					local v1062;
					local v1063;
					local v1064;
					local v1065;
					while true do
						if (FlatIdent_4EA95 == 2) then
							if v1061 then
								v1061:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(v1062);
							end
							v1060:GetPropertyChangedSignal("Visible"):Connect(v1062);
							task.defer(v1062);
							FlatIdent_4EA95 = 3;
						end
						if (FlatIdent_4EA95 == 3) then
							v1063 = v1060:FindFirstChild("SearchBar");
							v1064 = v1063 and v1063:FindFirstChild("SearchBox");
							if v1064 then
								v1064.Changed:Connect(function()
									task.defer(function()
										for v1190, v1191 in pairs(v722) do
											if v1190.Parent then
												v1190.Visible = v1191;
											end
										end
									end);
								end);
							end
							FlatIdent_4EA95 = 4;
						end
						if (FlatIdent_4EA95 == 0) then
							if not v537.gui then
								v537.gui = v721:FindFirstAncestorOfClass("ScreenGui");
							end
							v1059 = v721.Parent;
							v1060 = v1059.Parent;
							FlatIdent_4EA95 = 1;
						end
						if (FlatIdent_4EA95 == 1) then
							v1061 = v721:FindFirstChildOfClass("UIListLayout");
							v1062 = nil;
							function v1062()
								if (v1061 and (v1061.AbsoluteContentSize.Y > 0)) then
									v1059.Size = UDim2.new(1, 0, 0, v1061.AbsoluteContentSize.Y + 12);
								end
							end
							FlatIdent_4EA95 = 2;
						end
						if (FlatIdent_4EA95 == 4) then
							v1065 = v1060.Parent;
							for v1103, v1104 in ipairs(v1065:GetChildren()) do
								if (v1104.Name == "Tabs") then
									for v1179, v1180 in ipairs(v1104:GetChildren()) do
										if (v1180:IsA("TextButton") and (v1180.Name == "PageButton") and (v1180.Text == v719)) then
											v1180.MouseButton1Down:Connect(function()
												v536();
											end);
											if not v537.firstButton then
												v537.firstButton = v1180;
											end
										end
									end
								end
							end
							break;
						end
					end
				end
				v723.section = function(v940)
					v720:CreateLabel("-- " .. v940 .. " --");
				end;
				v723.label = function(v941)
					local FlatIdent_1FCD6 = 0;
					local v942;
					while true do
						if (FlatIdent_1FCD6 == 0) then
							v942 = v720:CreateLabel(v941);
							return {row=v725(),set=function(v1066)
								v942:UpdateLabel(v1066);
							end};
						end
					end
				end;
				v723.toggle = function(v943, v944, v945, v946)
					local FlatIdent_27F9 = 0;
					while true do
						if (FlatIdent_27F9 == 0) then
							v720:CreateToggle(v943, v946 or "", function(v1067)
								local FlatIdent_67611 = 0;
								while true do
									if (FlatIdent_67611 == 0) then
										v536();
										v945(v1067);
										break;
									end
								end
							end);
							if v944 then
								local FlatIdent_5BFFE = 0;
								local v1105;
								local v1106;
								while true do
									if (FlatIdent_5BFFE == 1) then
										if (v1106 and firesignal) then
											pcall(firesignal, v1106.MouseButton1Click);
										end
										break;
									end
									if (FlatIdent_5BFFE == 0) then
										v1105 = v725();
										v1106 = v1105 and v1105:FindFirstChild("TButton");
										FlatIdent_5BFFE = 1;
									end
								end
							end
							FlatIdent_27F9 = 1;
						end
						if (FlatIdent_27F9 == 1) then
							return {set=function()
							end};
						end
					end
				end;
				v723.button = function(v947, v948)
					v720:CreateButton(v947, "", function()
						local FlatIdent_53778 = 0;
						while true do
							if (FlatIdent_53778 == 0) then
								v536();
								task.spawn(v948);
								break;
							end
						end
					end);
				end;
				v723.input = function(v949, v950)
					v720:CreateBox(v949, "Default", function(v1068)
						if (v1068 ~= "") then
							task.spawn(v950, v1068);
						end
					end);
				end;
				v723.slider = function(v951, v952, v953, v954, v955)
					local FlatIdent_65565 = 0;
					local v956;
					local v957;
					local v958;
					while true do
						if (FlatIdent_65565 == 1) then
							v957 = v956 and v956:FindFirstChild("Value") and v956.Value:FindFirstChild("ValueText");
							v958 = v956 and v956:FindFirstChild("Tracker") and v956.Tracker:FindFirstChild("Indicator");
							FlatIdent_65565 = 2;
						end
						if (FlatIdent_65565 == 0) then
							v720:CreateSlider(v951, v952, v953, function(v1069)
								local FlatIdent_53FA2 = 0;
								while true do
									if (FlatIdent_53FA2 == 0) then
										v536();
										v955(math.floor(v1069 + 0.5));
										break;
									end
								end
							end);
							v956 = v725();
							FlatIdent_65565 = 1;
						end
						if (FlatIdent_65565 == 2) then
							if (v957 and v958) then
								local FlatIdent_D7F6 = 0;
								local v1107;
								local v1108;
								while true do
									if (FlatIdent_D7F6 == 0) then
										v1107 = nil;
										function v1107(v1158)
											v958.Size = UDim2.new(math.clamp((v1158 - v952) / (v953 - v952), 0, 1), 0, 1, 0);
											v957.Text = tostring(v1158);
										end
										v1107(v954);
										v1108 = Instance.new("TextBox");
										FlatIdent_D7F6 = 1;
									end
									if (FlatIdent_D7F6 == 1) then
										v1108.BackgroundTransparency = 1;
										v1108.Size = UDim2.fromScale(1, 1);
										v1108.Font = Enum.Font.Gotham;
										v1108.TextSize = 12;
										FlatIdent_D7F6 = 2;
									end
									if (3 == FlatIdent_D7F6) then
										v1108.Parent = v957.Parent;
										v957.Visible = false;
										v957:GetPropertyChangedSignal("Text"):Connect(function()
											if not v1108:IsFocused() then
												v1108.Text = v957.Text;
											end
										end);
										v1108.Focused:Connect(function()
											v536();
										end);
										FlatIdent_D7F6 = 4;
									end
									if (FlatIdent_D7F6 == 4) then
										v1108.FocusLost:Connect(function()
											local FlatIdent_54109 = 0;
											local v1161;
											while true do
												if (FlatIdent_54109 == 0) then
													v1161 = tonumber(v1108.Text);
													if v1161 then
														v1161 = math.clamp(math.floor(v1161 + 0.5), 1, 5000);
														v1107(v1161);
														v955(v1161);
														v1108.Text = tostring(v1161);
													else
														v1108.Text = v957.Text;
													end
													break;
												end
											end
										end);
										break;
									end
									if (FlatIdent_D7F6 == 2) then
										v1108.TextColor3 = Color3.fromRGB(227, 225, 228);
										v1108.ClearTextOnFocus = false;
										v1108.Text = tostring(v954);
										v1108.ZIndex = v957.ZIndex + 1;
										FlatIdent_D7F6 = 3;
									end
								end
							end
							return {row=v956,show=function(v1070)
								if v956 then
									v724(v956, v1070);
								end
							end};
						end
					end
				end;
				v723.dropdown = function(v959, v960, v961, v962)
					local v963 = v961;
					local v964 = false;
					local v965 = {};
					local v966 = nil;
					local v967 = nil;
					local v968 = {};
					local function v969()
						if (v966 and v966:FindFirstChild("Title")) then
							v966.Title.Text = v959 .. ": " .. tostring(v963);
						end
					end
					v965.close = function()
						local FlatIdent_33E6D = 0;
						while true do
							if (1 == FlatIdent_33E6D) then
								for v1121, v1122 in ipairs(v968) do
									v724(v1122, false);
								end
								if v967 then
									v967.Rotation = 0;
								end
								break;
							end
							if (FlatIdent_33E6D == 0) then
								if not v964 then
									return;
								end
								v964 = false;
								FlatIdent_33E6D = 1;
							end
						end
					end;
					v720:CreateButton(v959 .. ": " .. tostring(v963), "", function()
						if v964 then
							v965.close();
						else
							local FlatIdent_6617B = 0;
							while true do
								if (FlatIdent_6617B == 1) then
									for v1170, v1171 in ipairs(v968) do
										v724(v1171, true);
									end
									if v967 then
										v967.Rotation = 90;
									end
									break;
								end
								if (FlatIdent_6617B == 0) then
									v536(v965);
									v964 = true;
									FlatIdent_6617B = 1;
								end
							end
						end
					end);
					v966 = v725();
					if v966 then
						local FlatIdent_4A7B7 = 0;
						local v1123;
						while true do
							if (FlatIdent_4A7B7 == 1) then
								v967.Position = UDim2.new(1, -18, 0.5, 0);
								v967.Size = UDim2.fromOffset(16, 16);
								v967.BackgroundTransparency = 1;
								v967.Font = Enum.Font.GothamBold;
								FlatIdent_4A7B7 = 2;
							end
							if (FlatIdent_4A7B7 == 2) then
								v967.TextSize = 14;
								v967.TextColor3 = Color3.new(1, 1, 1);
								v967.Text = ">";
								v967.Parent = v966;
								break;
							end
							if (0 == FlatIdent_4A7B7) then
								v1123 = v966:FindFirstChild("Title");
								if v1123 then
									v1123.Size = UDim2.new(1, -40, 1, 0);
								end
								v967 = Instance.new("TextLabel");
								v967.AnchorPoint = Vector2.new(0.5, 0.5);
								FlatIdent_4A7B7 = 1;
							end
						end
					end
					for v1071, v1072 in ipairs(v960) do
						local FlatIdent_8F0E4 = 0;
						local v1073;
						while true do
							if (FlatIdent_8F0E4 == 0) then
								v720:CreateButton(v1072.label or v1072.value, "", function()
									local FlatIdent_1548B = 0;
									while true do
										if (FlatIdent_1548B == 0) then
											v963 = v1072.value;
											v969();
											FlatIdent_1548B = 1;
										end
										if (FlatIdent_1548B == 1) then
											v965.close();
											v962(v1072.value);
											break;
										end
									end
								end);
								v1073 = v725();
								FlatIdent_8F0E4 = 1;
							end
							if (FlatIdent_8F0E4 == 1) then
								if v1073 then
									local FlatIdent_683D2 = 0;
									local v1165;
									while true do
										if (1 == FlatIdent_683D2) then
											if v1165 then
												v1165.Size = UDim2.new(1, -7, 1, 0);
											end
											v724(v1073, false);
											FlatIdent_683D2 = 2;
										end
										if (FlatIdent_683D2 == 2) then
											table.insert(v968, v1073);
											break;
										end
										if (FlatIdent_683D2 == 0) then
											v1073.Size = UDim2.new(1, -24, 0, 32);
											v1165 = v1073:FindFirstChild("Title");
											FlatIdent_683D2 = 1;
										end
									end
								end
								break;
							end
						end
					end
					table.insert(v535, v965);
					return v965;
				end;
				return v723;
			end;
			return v537;
		end
		if (2 == FlatIdent_7CC7D) then
			function v536(v716)
				for v931, v932 in ipairs(v535) do
					if (v932 ~= v716) then
						v932.close();
					end
				end
			end
			v537 = {gui=nil,firstButton=nil};
			FlatIdent_7CC7D = 3;
		end
		if (FlatIdent_7CC7D == 3) then
			v538 = nil;
			function v538(v717)
				local FlatIdent_97A1A = 0;
				local v718;
				while true do
					if (FlatIdent_97A1A == 0) then
						v718 = "hub_" .. tostring(math.random(1, 1000000000)) .. tostring(os.clock());
						v717:CreateLabel(v718);
						FlatIdent_97A1A = 1;
					end
					if (FlatIdent_97A1A == 1) then
						for v933, v934 in ipairs(v7:GetDescendants()) do
							if ((v934.Name == "LabelContent") and v934:IsA("TextLabel") and (v934.Text == v718)) then
								local FlatIdent_49DA6 = 0;
								local v1101;
								local v1102;
								while true do
									if (FlatIdent_49DA6 == 1) then
										v1101:Destroy();
										return v1102;
									end
									if (FlatIdent_49DA6 == 0) then
										v1101 = v934.Parent;
										v1102 = v1101.Parent;
										FlatIdent_49DA6 = 1;
									end
								end
							end
						end
						return nil;
					end
				end
			end
			FlatIdent_7CC7D = 4;
		end
		if (FlatIdent_7CC7D == 0) then
			v533 = v532:CreateWindow(v17.HUB_NAME, "v1");
			v534 = v533:CreateTab("Menu");
			FlatIdent_7CC7D = 1;
		end
		if (FlatIdent_7CC7D == 1) then
			v535 = {};
			v536 = nil;
			FlatIdent_7CC7D = 2;
		end
	end
end
local function v161(v540)
	local FlatIdent_57FA = 0;
	local v541;
	local v545;
	local v546;
	local v547;
	local v548;
	local v549;
	local v552;
	local v554;
	local v556;
	while true do
		if (FlatIdent_57FA == 9) then
			for v760, v761 in ipairs(v18) do
				v556.input(v761, function(v974)
					v123(v761, v974);
				end);
			end
			v556.section("ESP");
			v556.toggle("Fruit", false, function(v762)
				v147.fruit.enabled = v762;
			end);
			v556.toggle("Island", false, function(v764)
				v147.island.enabled = v764;
			end);
			v556.toggle("Chest", false, function(v766)
				v147.chest.enabled = v766;
			end);
			FlatIdent_57FA = 10;
		end
		if (FlatIdent_57FA == 0) then
			v541 = v540.tab("Farm");
			v38.farm = v541.label("Trạng thái: sẵn sàng");
			v38.chest = v541.label("Chest: chờ");
			v38.candy = v541.label("Candy: chờ");
			v545 = {};
			FlatIdent_57FA = 1;
		end
		if (FlatIdent_57FA == 6) then
			v549.button("Random Fruit", function()
				v114({"CandyFruit","Buy",1,1});
			end);
			v549.button("Buy x2 EXP", function()
				v114({"Candy","Buy",1,1});
			end);
			v549.button("Roll Race", function()
				v114({"Candy","Buy",1,3});
			end);
			v552 = v540.tab("Stats");
			v38.points = v552.label(v118());
			FlatIdent_57FA = 7;
		end
		if (FlatIdent_57FA == 10) then
			v556.toggle("Player", false, function(v768)
				v147.players.enabled = v768;
			end);
			v556.toggle("Boss", false, function(v770)
				v147.boss.enabled = v770;
			end);
			v556.section("Other");
			v556.toggle("Turn Off Notification", false, v138);
			v556.button("YTB Music", function()
				local FlatIdent_1A6D6 = 0;
				local v772;
				local v773;
				while true do
					if (FlatIdent_1A6D6 == 0) then
						v772, v773 = pcall(function()
							loadstring(game:HttpGet(v17.MUSIC_URL, true))();
						end);
						if not v772 then
							print("[Hub] LỖI YTB Music: " .. tostring(v773));
						end
						break;
					end
				end
			end);
			break;
		end
		if (FlatIdent_57FA == 8) then
			v556.section("Misc");
			v556.toggle("Anti AFK", true, v132);
			v556.toggle("Auto Reconnect", false, v136);
			v556.toggle("Noclip", false, v133);
			v556.label("Mastery");
			FlatIdent_57FA = 9;
		end
		if (FlatIdent_57FA == 2) then
			v546.show(v25.method == "Bring Mob");
			v541.toggle("Auto Level", false, function(v741)
				v23.level = v741;
				v47("Auto Level: " .. ((v741 and "BẬT") or "TẮT"));
			end);
			v541.toggle("Auto Farm (No Quest)", false, function(v743)
				local FlatIdent_7FF98 = 0;
				while true do
					if (FlatIdent_7FF98 == 0) then
						v23.noquest = v743;
						v47("Auto Farm (No Quest): " .. ((v743 and "BẬT") or "TẮT"));
						break;
					end
				end
			end);
			v541.toggle("Auto Farm Nearest", false, function(v745)
				local FlatIdent_4FF01 = 0;
				while true do
					if (FlatIdent_4FF01 == 1) then
						v47("Auto Farm Nearest: " .. ((v745 and "BẬT") or "TẮT"));
						break;
					end
					if (FlatIdent_4FF01 == 0) then
						v23.nearest = v745;
						v25.nearestCenter = nil;
						FlatIdent_4FF01 = 1;
					end
				end
			end);
			v541.slider("Range", 10, 500, v25.nearestRange, function(v748)
				v25.nearestRange = v748;
			end);
			FlatIdent_57FA = 3;
		end
		if (FlatIdent_57FA == 3) then
			v541.toggle("Farm Chest", false, function(v750)
				if v750 then
					v111();
				else
					v112();
				end
			end);
			v541.toggle("Farm Candy", false, function(v751)
				if v751 then
					v105();
				else
					v106();
				end
			end);
			v547 = v540.tab("Item");
			v547.toggle("Auto Saber", false, function()
				print("[Hub] Auto Saber chưa có chức năng");
			end);
			v548 = v540.tab("Fruit");
			FlatIdent_57FA = 4;
		end
		if (FlatIdent_57FA == 7) then
			for v756, v757 in ipairs(v19) do
				v552.input(v757, function(v973)
					v119(v757, v973);
				end);
			end
			v554 = v540.tab("Teleport");
			v38.teleport = v554.label("Chọn đảo để teleport");
			for v758, v759 in ipairs(v22) do
				v554.button(v759.island, function()
					v139(v759);
				end);
			end
			v556 = v540.tab("Misc");
			FlatIdent_57FA = 8;
		end
		if (FlatIdent_57FA == 1) then
			for v733, v734 in ipairs(v18) do
				table.insert(v545, {value=v734});
			end
			v541.dropdown("Select Item Farm", v545, v25.weapon, function(v735)
				local FlatIdent_2E949 = 0;
				while true do
					if (FlatIdent_2E949 == 1) then
						v33 = 0;
						break;
					end
					if (FlatIdent_2E949 == 0) then
						v25.weapon = v735;
						v32 = nil;
						FlatIdent_2E949 = 1;
					end
				end
			end);
			v546 = nil;
			v541.dropdown("Farm Method", {{value="Bring Mob",label="Bring Mob"},{value="No Bring Mob",label="No Bring Mob (recommend)"}}, v25.method, function(v737)
				v25.method = v737;
				v546.show(v737 == "Bring Mob");
			end);
			v546 = v541.slider("Bring Radius", 10, 300, v25.bringRadius, function(v739)
				v25.bringRadius = v739;
			end);
			FlatIdent_57FA = 2;
		end
		if (4 == FlatIdent_57FA) then
			v548.toggle("Auto Random Fruit", false, v126);
			v548.toggle("Auto Collect Fruit", false, v130);
			v549 = v540.tab("Shop");
			v38.shop = v549.label("Kết quả: chưa mua gì");
			v549.section("Item");
			FlatIdent_57FA = 5;
		end
		if (FlatIdent_57FA == 5) then
			for v752, v753 in ipairs(v20) do
				local FlatIdent_E2D0 = 0;
				while true do
					if (FlatIdent_E2D0 == 0) then
						v549.label("-- " .. v753.title .. " --");
						for v971, v972 in ipairs(v753.items) do
							v549.button("Buy " .. v972, function()
								v113(v753.remote, v972);
							end);
						end
						break;
					end
				end
			end
			v549.section("Skill");
			for v754, v755 in ipairs(v21.items) do
				v549.button("Buy " .. v755, function()
					v113(v21.remote, v755);
				end);
			end
			v549.section("Candy");
			v38.candyValue = v549.label("Current Candy: ...");
			FlatIdent_57FA = 6;
		end
	end
end
local v162 = nil;
local v163, v164 = v159();
if v163 then
	local FlatIdent_2421B = 0;
	local v774;
	local v775;
	while true do
		if (0 == FlatIdent_2421B) then
			v774, v775 = pcall(v160, v163);
			if v774 then
				v162 = v775;
				print("[Hub] Đang dùng thư viện VanisUI. Bấm tên trang ở cột bên trái để mở.");
			else
				print("[Hub] LỖI dựng GUI thư viện: " .. tostring(v775));
			end
			break;
		end
	end
else
	print("[Hub] Không dùng được thư viện GUI (" .. tostring(v164) .. ")");
end
if not v162 then
	print("[Hub] Chuyển sang GUI dự phòng có sẵn trong script");
	v162 = v157();
end
local v165, v166 = pcall(v161, v162);
if not v165 then
	print("[Hub] LỖI dựng menu: " .. tostring(v166));
end
if (v162.firstButton and firesignal) then
	pcall(firesignal, v162.firstButton.MouseButton1Down);
end
task.spawn(v101);
task.spawn(v152);
task.spawn(function()
	while v14() do
		local FlatIdent_245AA = 0;
		while true do
			if (0 == FlatIdent_245AA) then
				pcall(function()
					local FlatIdent_3AF69 = 0;
					while true do
						if (FlatIdent_3AF69 == 0) then
							v41(v109());
							v43("Current Candy: " .. v115());
							FlatIdent_3AF69 = 1;
						end
						if (FlatIdent_3AF69 == 1) then
							v44(v118());
							break;
						end
					end
				end);
				task.wait(0.5);
				break;
			end
		end
	end
end);
task.spawn(function()
	while v14() do
		local FlatIdent_2F821 = 0;
		while true do
			if (FlatIdent_2F821 == 0) then
				if (next(v25.masteryValues) ~= nil) then
					pcall(v122);
				end
				task.wait(v17.MISC_APPLY_INTERVAL);
				break;
			end
		end
	end
end);
v11.__WAZUZU_CLEANUP = function()
	local FlatIdent_8417D = 0;
	while true do
		if (FlatIdent_8417D == 1) then
			pcall(v106);
			pcall(v65);
			pcall(v132, false);
			pcall(v133, false);
			FlatIdent_8417D = 2;
		end
		if (0 == FlatIdent_8417D) then
			v11.__WAZUZU_TOKEN = nil;
			for v776, v777 in ipairs(v15) do
				pcall(function()
					v777:Disconnect();
				end);
			end
			v23.level, v23.noquest, v23.nearest = false, false, false;
			pcall(v112);
			FlatIdent_8417D = 1;
		end
		if (FlatIdent_8417D == 2) then
			pcall(v136, false);
			pcall(v138, false);
			for v778, v779 in pairs(v147) do
				v779.enabled = false;
				pcall(v150, v779);
			end
			pcall(function()
				if v162.gui then
					v162.gui:Destroy();
				end
			end);
			break;
		end
	end
end;
print("[Hub] Sẵn sàng: " .. v17.HUB_NAME .. " (RightShift: ẩn/hiện menu)");
print("[Hub] Level hiện tại: " .. tostring(v53()));