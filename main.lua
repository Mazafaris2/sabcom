loadstring([[function LPH_NO_VIRTUALIZE(f)return f end]])()
local _I,_U,_C,_TI,_Us,_tw,_ts,_td=Instance.new,UDim2.new,Color3.fromRGB,TweenInfo.new,UDim2.fromScale,task.wait,task.spawn,task.defer
local _mc,_mf,_ma,_mh,_mr,_mx,_mn,_msq,_mat,_mas,_msin,_mcos,_mpi=math.clamp,math.floor,math.abs,math.huge,math.random,math.max,math.min,math.sqrt,math.atan2,math.asin,math.sin,math.cos,math.pi
local _ti,_tr,_tf,_V3,_CF,_CSK,_UD=table.insert,table.remove,table.find,Vector3.new,CFrame.new,ColorSequenceKeypoint.new,UDim.new
local _EGB,_EGBK,_EGS,_EGN=Enum.Font.GothamBold,Enum.Font.GothamBlack,Enum.Font.GothamSemibold,Enum.Font.Gotham
local _ESQ,_ESB,_ESL,_ESS=Enum.EasingStyle.Quad,Enum.EasingStyle.Back,Enum.EasingStyle.Linear,Enum.EasingStyle.Sine
local _EDO,_EDI,_EDN=Enum.EasingDirection.Out,Enum.EasingDirection.InOut,Enum.EasingDirection.In
local _TXL,_TXC,_TXR=Enum.TextXAlignment.Left,Enum.TextXAlignment.Center,Enum.TextXAlignment.Right
local _UIT,_UIB,_UIM=Enum.UserInputType.Touch,Enum.UserInputType.MouseButton1,Enum.UserInputType.MouseMovement
local _KC,_HST,_CAP=Enum.KeyCode,Enum.HumanoidStateType,Enum.ContextActionResult.Pass
local _HR,_TB,_UCR,_USK="HumanoidRootPart","TextButton","UICorner","UIStroke"
local _TL,_IL,_FR,_SCF,_HM,_IB="TextLabel","ImageLabel","Frame","ScrollingFrame","Humanoid","ImageButton"
local _RBX="rbxassetid://"
local _BgT,_BgC,_BSP,_TC3="BackgroundTransparency","BackgroundColor3","BorderSizePixel","TextColor3"
local _CRad,_TXAl,_ABC,_TST="CornerRadius","TextXAlignment","AutoButtonColor","TextStrokeTransparency"
local _TSz,_ZI,_TSC="TextSize","ZIndex","TextStrokeColor3"
local _ClD,_AbS="ClipsDescendants","AbsoluteSize"
task.spawn(LPH_NO_VIRTUALIZE(function()
repeat _tw()until game:IsLoaded();local _PL=game:GetService("Players");local _RS=game:GetService("RunService");local UIS=game:GetService("UserInputService")
pcall(function()if setfpscap then setfpscap(99999)end end);pcall(function()if set_fps_cap then set_fps_cap(99999)end end);pcall(function()if setfflag then setfflag("DFIntTaskSchedulerTargetFps","99999")end end)
local _TS=game:GetService("TweenService");local _HS=game:GetService("HttpService");local _CP=game:GetService("ContentProvider");local _LT=game:GetService("Lighting");local LP=_PL.LocalPlayer;local _op=print;local _ow=warn;local _cbs=false
print=function(...) if _cbs then return end;_op(...) end;warn=function(...) if _cbs then return end;_ow(...) end
do local previous=_G._CRIMSON_CONFIG_AUTOSAVE;if type(previous)=="table"then previous.running=false;for _,conn in ipairs(previous.connections or{})do pcall(function()conn:Disconnect()end)end end end
local function _sack()
local cg=game:GetService("CoreGui");local _cbr=false;local function lockConsole() _cbs=true end
local _armed=false
local function lockClipboard()
if _cbr then return end;_cbr=true
_ts(function()
while true do
pcall(function()setclipboard("")end)
pcall(function()toclipboard("")end) _tw(0.01) end
end)
end
local function onDetect(inst)
lockConsole();lockClipboard()
pcall(function()
inst.ChildAdded:Connect(function(child)
pcall(function()child:Destroy()end)
end)
end)
pcall(function()
for _,child in ipairs(inst:GetChildren())do
pcall(function()child:Destroy()end)
end
end)
pcall(function()_PL.LocalPlayer:Kick("nice try lol")end)
_td(function()
pcall(function()inst:Destroy()end)
end)
end
local _whitelist={
RobloxGui=true,RobloxLoadingGui=true,RobloxPromptGui=true,
CoreScripts=true,VoiceChatInternal=true,
RobloxActivityHistory=true,PlayerList=true,Chat=true,
EmotesMenu=true,SettingsHub=true,BubbleChat=true,
TopBarApp=true,InGameMenu=true,PurchasePromptApp=true,
RobloxGuiBase=true,DevConsoleMaster=true,BuilderGui=true,
GraphicalConsole=true,ControlFrame=true,
}
local _knownFolders={}
local function _snapshot()
for _,inst in ipairs(cg:GetChildren())do if inst:IsA("Folder")then _knownFolders[inst]=true end end
end
_ts(function()
repeat _tw()until game:IsLoaded()
_tw(3)
_snapshot()
_tw(1);_snapshot()
_armed=true
cg.ChildAdded:Connect(function(child)
if not _armed then return end
if child:IsA("Folder")and not _knownFolders[child]and not _whitelist[child.Name]then onDetect(child) end
end)
_ts(function()
while true do _tw(0.5);if _armed then for _,inst in ipairs(cg:GetChildren())do if inst:IsA("Folder")and not _knownFolders[inst]and not _whitelist[inst.Name]then onDetect(inst) end end end end
end)
end)
_ts(function()
repeat _tw()until game:IsLoaded()
_tw(3)
pcall(function()setclipboard("")end)
pcall(function()toclipboard("")end)
while true do
_tw(0.2)
if _armed then
pcall(function()
local clip=getclipboard and getclipboard();if type(clip)=="string"and#clip>50 and(clip:find("Instance%.new",1,false)or clip:find("ScreenGui",1,true))
then
lockConsole();lockClipboard()
pcall(function()_PL.LocalPlayer:Kick("nice try lol")end)
end
end)
end
end
end)
end
-- Crimson build: anti-copy/clipboard/kick layer intentionally disabled.
_tw()
local _introSource=[[
local _I,_U,_C,_TI,_Us,_tw,_ts,_UD,_mc,_mf,_ma,_mh,_mx,_mn,_ti,_tr,_EGB,_ESQ,_ESB,_EDO,_EDI,_BgT,_BgC,_BSP,_TC3,_ZI,_TSz=Instance.new,UDim2.new,Color3.fromRGB,TweenInfo.new,UDim2.fromScale,task.wait,task.spawn,UDim.new,math.clamp,math.floor,math.abs,math.huge,math.max,math.min,table.insert,table.remove,Enum.Font.GothamBold,Enum.EasingStyle.Quad,Enum.EasingStyle.Back,Enum.EasingDirection.Out,Enum.EasingDirection.InOut,"BackgroundTransparency","BackgroundColor3","BorderSizePixel","TextColor3","ZIndex","TextSize"
local Players=game:GetService("Players")
local TweenService=game:GetService("TweenService")
local Lighting=game:GetService("Lighting")
local UserInputService=game:GetService("UserInputService")
local RunService=game:GetService("RunService")
local player=Players.LocalPlayer
local playerGui=player:WaitForChild("PlayerGui")

local screenGui=_I("ScreenGui")
screenGui.Name="BottegaSpaceIntro"
screenGui.IgnoreGuiInset=true
screenGui.ResetOnSpawn=false
screenGui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
screenGui.DisplayOrder=999999
screenGui.Parent=playerGui

local introSkipped=false
local skipConnection=nil
local starConnections={}
local shootingStars={}

-- Black space background
local bg=_I("Frame")
bg.Size=_Us(1,1)
bg[_BgC]=_C(0,0,0)
bg[_BgT]=0
bg[_BSP]=0
bg[_ZI]=1
bg.Parent=screenGui

-- Soft vignette
local vignette=_I("ImageLabel")
vignette.Size=_Us(1,1)
vignette[_BgT]=1
vignette.Image="rbxassetid://195611797"
vignette.ImageColor3=_C(0,0,0)
vignette.ImageTransparency=0.45
vignette[_ZI]=2
vignette.Parent=screenGui

-- Star field
local starContainer=_I("Frame")
starContainer.Size=_Us(1,1)
starContainer[_BgT]=1
starContainer[_ZI]=3
starContainer.Parent=screenGui

local function createStar()
	local star=_I("Frame")
	local size=math.random(1,3)
	star.Size=_U(0,size,0,size)
	star.Position=_U(math.random(),0,math.random(),0)
	star.AnchorPoint=Vector2.new(0.5,0.5)
	star[_BgC]=_C(255,255,255)
	star[_BgT]=math.random(20,70)/100
	star[_BSP]=0
	star[_ZI]=3
	star.Parent=starContainer
	local corner=_I("UICorner")
	corner.CornerRadius=_UD(1,0)
	corner.Parent=star
	return star
end

for i=1,120 do
	createStar()
end

-- Twinkle stars
_ts(function()
	while not introSkipped and screenGui.Parent do
		for _,child in ipairs(starContainer:GetChildren()) do
			if child:IsA("Frame") and math.random()<0.08 then
				local target=math.random(15,85)/100
				TweenService:Create(child,_TI(0.4+_mc(math.random()*0.6,0,1),_ESQ),{BackgroundTransparency=target}):Play()
			end
		end
		_tw(0.25)
	end
end)

-- Shooting stars
local function spawnShootingStar()
	if introSkipped then return end
	local trail=_I("Frame")
	local length=math.random(40,90)
	trail.Size=_U(0,length,0,2)
	trail.AnchorPoint=Vector2.new(0,0.5)
	local startX=math.random(-10,90)/100
	local startY=math.random(5,40)/100
	trail.Position=_U(startX,0,startY,0)
	trail.Rotation=math.random(-25,-8)
	trail[_BgC]=_C(220,235,255)
	trail[_BgT]=0.15
	trail[_BSP]=0
	trail[_ZI]=4
	trail.Parent=starContainer
	local corner=_I("UICorner")
	corner.CornerRadius=_UD(1,0)
	corner.Parent=trail

	local glow=_I("Frame")
	glow.Size=_U(0,length*1.3,0,6)
	glow.AnchorPoint=Vector2.new(0,0.5)
	glow.Position=_U(0,0,0.5,0)
	glow[_BgC]=_C(180,210,255)
	glow[_BgT]=0.7
	glow[_BSP]=0
	glow[_ZI]=3
	glow.Parent=trail
	local gCorner=_I("UICorner")
	gCorner.CornerRadius=_UD(1,0)
	gCorner.Parent=glow

	local duration=0.7+math.random()*0.5
	local endX=startX+0.35+math.random()*0.25
	local endY=startY+0.25+math.random()*0.2
	TweenService:Create(trail,_TI(duration,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
		Position=_U(endX,0,endY,0),
		BackgroundTransparency=1
	}):Play()
	TweenService:Create(glow,_TI(duration,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
		BackgroundTransparency=1
	}):Play()
	task.delay(duration+0.1,function()
		if trail then trail:Destroy() end
	end)
end

_ts(function()
	_tw(0.8)
	while not introSkipped and screenGui.Parent do
		spawnShootingStar()
		_tw(1.1+math.random()*1.8)
	end
end)

-- Main title container (centered upper area like the video)
local titleContainer=_I("Frame")
titleContainer.Size=_U(0,700,0,160)
titleContainer.AnchorPoint=Vector2.new(0.5,0.5)
titleContainer.Position=_U(0.5,0,0.38,0)
titleContainer[_BgT]=1
titleContainer[_BSP]=0
titleContainer[_ZI]=10
titleContainer.Parent=screenGui

-- "Bottega" main text (metallic silver)
local mainLabel=_I("TextLabel")
mainLabel.Size=_U(1,0,0,90)
mainLabel.Position=_U(0,0,0,0)
mainLabel[_BgT]=1
mainLabel.Text="Bottega"
mainLabel[_TC3]=_C(230,235,245)
mainLabel.Font=Enum.Font.GothamBlack
mainLabel[_TSz]=78
mainLabel.TextXAlignment=Enum.TextXAlignment.Center
mainLabel.TextTransparency=1
mainLabel.TextStrokeColor3=_C(140,160,190)
mainLabel.TextStrokeTransparency=0.65
mainLabel[_ZI]=11
mainLabel.Parent=titleContainer

-- Soft glow behind title
local titleGlow=_I("TextLabel")
titleGlow.Size=_U(1,0,0,90)
titleGlow.Position=_U(0,0,0,0)
titleGlow[_BgT]=1
titleGlow.Text="Bottega"
titleGlow[_TC3]=_C(180,200,230)
titleGlow.Font=Enum.Font.GothamBlack
titleGlow[_TSz]=78
titleGlow.TextXAlignment=Enum.TextXAlignment.Center
titleGlow.TextTransparency=1
titleGlow[_ZI]=10
titleGlow.Parent=titleContainer

-- "• Hub •" subtitle
local subLabel=_I("TextLabel")
subLabel.Size=_U(1,0,0,36)
subLabel.Position=_U(0,0,0,88)
subLabel[_BgT]=1
subLabel.Text="• Hub •"
subLabel[_TC3]=_C(200,210,225)
subLabel.Font=Enum.Font.Gotham
subLabel[_TSz]=22
subLabel.TextXAlignment=Enum.TextXAlignment.Center
subLabel.TextTransparency=1
subLabel[_ZI]=11
subLabel.Parent=titleContainer

-- Small sparkles around title
local function addSparkle(parent,xScale,yScale)
	local s=_I("TextLabel")
	s.Size=_U(0,18,0,18)
	s.AnchorPoint=Vector2.new(0.5,0.5)
	s.Position=_U(xScale,0,yScale,0)
	s[_BgT]=1
	s.Text="✦"
	s[_TC3]=_C(220,230,255)
	s.Font=Enum.Font.GothamBold
	s[_TSz]=14
	s.TextTransparency=1
	s[_ZI]=12
	s.Parent=parent
	return s
end

local spark1=addSparkle(titleContainer,0.18,0.15)
local spark2=addSparkle(titleContainer,0.82,0.22)
local spark3=addSparkle(titleContainer,0.72,0.08)

-- Skip button (bottom right, same style as video)
local skipBtnFrame=_I("Frame")
skipBtnFrame.Size=_U(0,88,0,34)
skipBtnFrame.AnchorPoint=Vector2.new(1,1)
skipBtnFrame.Position=_U(1,-18,1,-18)
skipBtnFrame[_BgC]=_C(25,28,35)
skipBtnFrame[_BgT]=0.35
skipBtnFrame[_BSP]=0
skipBtnFrame[_ZI]=20
skipBtnFrame.Parent=screenGui
local skipCorner=_I("UICorner")
skipCorner.CornerRadius=_UD(0,8)
skipCorner.Parent=skipBtnFrame
local skipStroke=_I("UIStroke")
skipStroke.Color=_C(160,175,200)
skipStroke.Thickness=1.2
skipStroke.Transparency=0.45
skipStroke.Parent=skipBtnFrame

local skipBtn=_I("TextButton")
skipBtn.Size=_Us(1,1)
skipBtn[_BgT]=1
skipBtn.Text="Skip"
skipBtn[_TC3]=_C(200,210,225)
skipBtn.Font=_EGB
skipBtn[_TSz]=14
skipBtn.TextXAlignment=Enum.TextXAlignment.Center
skipBtn[_ZI]=21
skipBtn.Parent=skipBtnFrame

local function skipIntro()
	if introSkipped then return end
	introSkipped=true
	if skipConnection then skipConnection:Disconnect() end

	local fadeInfo=_TI(0.45,_ESQ,Enum.EasingDirection.In)
	TweenService:Create(mainLabel,fadeInfo,{TextTransparency=1}):Play()
	TweenService:Create(titleGlow,fadeInfo,{TextTransparency=1}):Play()
	TweenService:Create(subLabel,fadeInfo,{TextTransparency=1}):Play()
	TweenService:Create(spark1,fadeInfo,{TextTransparency=1}):Play()
	TweenService:Create(spark2,fadeInfo,{TextTransparency=1}):Play()
	TweenService:Create(spark3,fadeInfo,{TextTransparency=1}):Play()
	TweenService:Create(bg,fadeInfo,{BackgroundTransparency=1}):Play()
	TweenService:Create(vignette,fadeInfo,{ImageTransparency=1}):Play()
	TweenService:Create(skipBtnFrame,fadeInfo,{BackgroundTransparency=1}):Play()
	TweenService:Create(skipBtn,fadeInfo,{TextTransparency=1}):Play()
	TweenService:Create(skipStroke,fadeInfo,{Transparency=1}):Play()

	for _,child in ipairs(starContainer:GetChildren()) do
		if child:IsA("Frame") then
			TweenService:Create(child,_TI(0.35),{BackgroundTransparency=1}):Play()
		end
	end

	_tw(0.5)
	screenGui:Destroy()
end

skipBtn.Activated:Connect(skipIntro)

-- Double-tap / click to skip
local lastTap=0
skipConnection=UserInputService.InputBegan:Connect(function(input,gp)
	if gp then return end
	if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1 then
		local now=tick()
		if now-lastTap<=0.35 then
			skipIntro()
		else
			lastTap=now
		end
	end
end)

-- Subtle pulse on skip button
_ts(function()
	while not introSkipped and skipBtnFrame.Parent do
		for t=0.35,0.55,0.04 do
			if introSkipped then break end
			skipBtnFrame[_BgT]=t
			_tw(0.05)
		end
		for t=0.55,0.35,-0.04 do
			if introSkipped then break end
			skipBtnFrame[_BgT]=t
			_tw(0.05)
		end
	end
end)

-- Play sequence
local function playIntro()
	-- Fade in background slightly softer
	bg[_BgT]=0
	_tw(0.15)

	-- Title appears with soft scale-ish effect via transparency + slight size pulse
	TweenService:Create(mainLabel,_TI(1.1,_ESQ,_EDO),{TextTransparency=0}):Play()
	TweenService:Create(titleGlow,_TI(1.1,_ESQ,_EDO),{TextTransparency=0.55}):Play()
	_tw(0.55)
	if introSkipped then return end

	TweenService:Create(subLabel,_TI(0.8,_ESQ,_EDO),{TextTransparency=0.1}):Play()
	_tw(0.35)
	if introSkipped then return end

	-- Sparkles pop in
	TweenService:Create(spark1,_TI(0.4),{TextTransparency=0.15}):Play()
	_tw(0.12)
	TweenService:Create(spark2,_TI(0.4),{TextTransparency=0.2}):Play()
	_tw(0.1)
	TweenService:Create(spark3,_TI(0.4),{TextTransparency=0.25}):Play()

	-- Hold the full look for a bit (like the video)
	_tw(3.8)
	if introSkipped then return end

	-- Slow elegant fade out
	local fadeInfo=_TI(1.1,_ESQ,Enum.EasingDirection.In)
	TweenService:Create(mainLabel,fadeInfo,{TextTransparency=1}):Play()
	TweenService:Create(titleGlow,fadeInfo,{TextTransparency=1}):Play()
	TweenService:Create(subLabel,fadeInfo,{TextTransparency=1}):Play()
	TweenService:Create(spark1,fadeInfo,{TextTransparency=1}):Play()
	TweenService:Create(spark2,fadeInfo,{TextTransparency=1}):Play()
	TweenService:Create(spark3,fadeInfo,{TextTransparency=1}):Play()
	TweenService:Create(bg,_TI(1.2),{BackgroundTransparency=1}):Play()
	TweenService:Create(vignette,_TI(1.2),{ImageTransparency=1}):Play()
	TweenService:Create(skipBtnFrame,fadeInfo,{BackgroundTransparency=1}):Play()
	TweenService:Create(skipBtn,fadeInfo,{TextTransparency=1}):Play()
	TweenService:Create(skipStroke,fadeInfo,{Transparency=1}):Play()

	for _,child in ipairs(starContainer:GetChildren()) do
		if child:IsA("Frame") then
			TweenService:Create(child,_TI(0.9),{BackgroundTransparency=1}):Play()
		end
	end

	_tw(1.3)
	if skipConnection then skipConnection:Disconnect() end
	screenGui:Destroy()
end

playIntro()
]]

local _introSkipOnLoad=true
do
local function _earlyRead(n)local c;pcall(function()if readfile then c=readfile(n)end end);return c end
local function _earlyExists(n)
local e=false
pcall(function()
if isfile then e=isfile(n)
elseif readfile then local c=readfile(n);e=(c~=nil)end
end)
return e
end
local _VALID_THEMES={
original=true,vampire=true,golden=true,
forest=true,jungle=true,ocean=true,
["79809183056960"]=true,["79455822331118"]=true,["16948826915"]=true,
["101793424727240"]=true,["123540425987418"]=true,["122195659108931"]=true,
["6457947928"]=true,["102609114992392"]=true,["8180153808"]=true,
["11761613059"]=true,["139546609567893"]=true,["14430330747"]=true,
["17256388271"]=true,["132372803152269"]=true,
}
_G._VH_introTheme="original"
if _earlyExists("CrimsonHubConfig.json")then
local raw=_earlyRead("CrimsonHubConfig.json")
if raw then
local ok,d=pcall(function()return game:GetService("HttpService"):JSONDecode(raw)end)
if ok and type(d)=="table"then
if d.showIntro==false then _introSkipOnLoad=true end;if type(d.activeBgImg)=="string"and _VALID_THEMES[d.activeBgImg]then _G._VH_introTheme=d.activeBgImg end;_G._VH_monoIntro=(_G._VH_introTheme~="original")
local favs={};if type(d.favoriteBackgrounds)=="table"then for k,v in pairs(d.favoriteBackgrounds)do local id=type(k)=="number"and v or k;local enabled=type(k)=="number"or v==true;if enabled and type(id)=="string"and _VALID_THEMES[id]then favs[id]=true end end end;_G._VH_bgFavorites=favs
end
end
end
local _introState=_earlyRead("CrimsonHubIntro.state")
if _introState=="off"then _introSkipOnLoad=true elseif _introState=="on"then _introSkipOnLoad=false end
end
local _introSongId=120267378058133;_G.__VioletteIntroSoundId=_introSongId
_introSkipOnLoad=false  -- space intro enabled (Bottega Hub)
-- Run the space-style Bottega Hub intro
if not _introSkipOnLoad and type(_introSource)=="string" and #_introSource > 50 then
	local fn, err = loadstring(_introSource)
	if fn then
		local ok, e = pcall(fn)
		if not ok then warn("[BOTTEGA] Intro runtime error:", e) end
	else
		warn("[BOTTEGA] Intro compile error:", err)
	end
end
_tw()
local function _isGamepadType(t)
return t==Enum.UserInputType.Gamepad1 or t==Enum.UserInputType.Gamepad2 or t==Enum.UserInputType.Gamepad3 or t==Enum.UserInputType.Gamepad4
end
local function _isBindableInput(i)
if i.UserInputType==Enum.UserInputType.Keyboard then return true end
if _isGamepadType(i.UserInputType)then
local kc=i.KeyCode;if kc==_KC.Thumbstick1 or kc==_KC.Thumbstick2 then return false end
return true
end
return false
end
local function _isTriggerInput(i)
return i.UserInputType==Enum.UserInputType.Keyboard or _isGamepadType(i.UserInputType)
end
local function _wfs(name,data)
local okWrite=false
pcall(function()if writefile then writefile(name,data);okWrite=true end end)
return okWrite
end
local function _rfs(name)
local content=nil
pcall(function()if readfile then content=readfile(name)end end)
return content
end
local function _isFileSafe(name)
local exists=false
pcall(function()
if isfile then exists=isfile(name)
elseif readfile then local c=readfile(name);exists=(c~=nil)end
end)
return exists
end
local _St={
normalSpeed=61,carrySpeed=29,
speedToggled=false,autoBatToggled=false,
autoBatVersion="v1",
speedChangeMethod="v2",
speedChangeMethodSaved="v2",
hittingCooldown=false,infJumpEnabled=false,infJumpMode="hold",
antiRagdollEnabled=false,
fpsBoostEnabled=false,
guiVisible=true,
safeModeEnabled=true,dropBrainrotMode=false,
stealBarPos=nil,
isStealing=false,stealStartTime=nil,lastStealTick=0,stealPausedUntil=0,
lastKnownHealth=100,
autoLeftEnabled=false,autoRightEnabled=false,
autoLeftPhase=1,autoRightPhase=1,
medusaLastUsed=0,medusaDebounce=false,medusaCounterEnabled=false,resetBeforeMedEnabled=false,
instantResetOnDeathEnabled=false,
_tpInProgress=false,
lastMoveDir=_V3(0,0,0),
unwalkEnabled=false,
bodyLockEnabled=false,
bodyLockRadius=48,
headlessEnabled=false,
korbloxEnabled=false,
dropEnabled=false,
dropType="Jump Drop",
holdInfJumpEnabled=true,
batCounterEnabled=false,
autoSwingEnabled=true,
burstNormalSpeed=45,burstCarrySpeed=15,
bypassNormalSpeed=45,bypassCarrySpeed=18,
laggerMode=0,_prevCarry=nil,_prevSpeed=false,burstPreset="lagger",
autoBatSpeed=58,
mirrorTPDownEnabled=false,
desyncAimbotEnabled=false,
disablePredictionAt180=true,
lockedFOV=workspace.CurrentCamera.FieldOfView,fovControlMode="normal",
stretchRezEnabled=false,stretchedResEnabled=false,stretchFOV=120,
activeSky="default",
activeBgImg="original",
bgFavorites=_G._VH_bgFavorites or{},
stealMode="semi",
semiVersion="v2",
animEnabled=false,
autoTpDownEnabled=false,tpDownHeight=20,
sideButtonsVisible=true,
guiScale=0.90,
progressBarSize=0.80,
showProgressBar=true,
stopOnHitEnabled=true,
showProgressFPS=true,
showProgressPing=true,
sideButtonPositions={},
sideButtonSizes={},
sideButtonScale=0.85,
sideButtonType="square",
sideButtonLook="black",
sideButtonDragMode="one",
sideButtonDragModeSaved="one",
sideButtonsLocked=false,
hiddenSideButtons={},
safetyLocked=false,
autoPlayMode="normal",
introEnabled=not _introSkipOnLoad,
lineEspEnabled=false,
lineEspColor="red",
selectedAnim="None",
espAuraEnabled=true,
espLineEnabled=true,
espProfileEnabled=true,
}
local setStopOnHit
local setMirrorTPDown
local applySideButtonLook
local setSideButtonDragModeUI
local setFOVControlModeUI,setNormalFOVVisual
local _pbPositioned=false
local function _apbl(forcePos)
if not pbFrame then return end;_St.showProgressBar=true;_St.showProgressFPS=true;_St.showProgressPing=true;local s=_mc(_St.progressBarSize or 1,0.6,1.4);local statsWidth=158;local frameWidth=352;local frameHeight=57;pbFrame.Size=_U(0,frameWidth*s,0,frameHeight*s)
if forcePos or not _pbPositioned then
if _St.stealBarPos then local a,b,c2,d=_St.stealBarPos:match("([^,]+),([^,]+),([^,]+),([^,]+)");if a then pbFrame.Position=_U(tonumber(a),tonumber(b),tonumber(c2),tonumber(d))else pbFrame.Position=_U(0.5,-(frameWidth*s)/2,1,-78)end else pbFrame.Position=_U(0.5,-(frameWidth*s)/2,1,-78)end
_pbPositioned=true
end
pbFrame.Visible=true
if pbBg then pbBg.Size=_U(0,328*s,0,18*s);pbBg.Position=_U(0,12*s,0,32*s) end;if stealLbl then stealLbl.Visible=false end;if progressPct then progressPct.Size=_U(0,90*s,0,25*s);progressPct.Position=_U(0,13*s,0,4*s);progressPct[_TSz]=16*s end;if _prl then _prl.Visible=true;_prl.Size=_U(0,statsWidth*s,0,24*s);_prl.Position=_U(1,-(statsWidth+13)*s,0,5*s);_prl[_TSz]=11*s end

end
local Keys={
autoBat=_KC.E,speed=_KC.V,lagger=_KC.Q,
guiHide=_KC.LeftControl,
autoLeft=_KC.Z,
autoRight=_KC.C,
dropBrainrot=_KC.H,tpDown=_KC.T,
desyncAimbot=_KC.G,
instaReset=_KC.Y,
burst=_KC.Q,
}
local SIDE_DEFS={
{key="drop",label="DROP"},
{key="autoLeft",label="AUTO\nL"},
{key="aimbot",label="BAT\nAIMBOT"},
{key="autoRight",label="AUTO\nR"},
{key="tpDown",label="TP\nDOWN"},
{key="carrySpeed",label="CARRY\nSPEED"},
{key="laggerCarry",label="LAGGER\nCARRY"},
{key="lagger",label="LAGGER\nSPEED"},
}
local SIDE_BUTTON_LAYOUT_VERSION=2
local _sbr={};local SIDE_BUTTON_BASE_SIZE=58;local SIDE_BUTTON_BASE_GAP=8;local SIDE_BUTTON_MIN_WIDTH=36;local SIDE_BUTTON_MAX_WIDTH=220;local SIDE_BUTTON_MIN_HEIGHT=32;local SIDE_BUTTON_MAX_HEIGHT=130
local function getSideButtonDefaultSize(def)
local scale=_mc(tonumber(_St.sideButtonScale)or 1,0.5,1.5);local height=_mf(SIDE_BUTTON_BASE_SIZE*scale+0.5);local width=height;if def and def.wide then width=_mf(SIDE_BUTTON_BASE_SIZE*2*scale+SIDE_BUTTON_BASE_GAP+0.5) end
return width,height
end
local function getSideButtonSize(def)
local defaultWidth,defaultHeight=getSideButtonDefaultSize(def)
local saved=def and _St.sideButtonSizes and _St.sideButtonSizes[def.key]
local width=type(saved)=="table"and tonumber(saved.width)or defaultWidth
local height=type(saved)=="table"and tonumber(saved.height)or defaultHeight

width=_mc(_mf((width or defaultWidth)+0.5),SIDE_BUTTON_MIN_WIDTH,SIDE_BUTTON_MAX_WIDTH)
height=_mc(_mf((height or defaultHeight)+0.5),SIDE_BUTTON_MIN_HEIGHT,SIDE_BUTTON_MAX_HEIGHT)

return width,height
end
local function applySideButtonSize(key)
local ref=_sbr[key];if not(ref and ref.frame)then return end
for _,def in ipairs(SIDE_DEFS)do
if def.key==key then
local width,height=getSideButtonSize(def);ref.frame.Size=_U(0,width,0,height)
return
end
end
end
local function applySideButtonType()
_St.sideButtonType="square"

for _,def in ipairs(SIDE_DEFS)do
applySideButtonSize(def.key)

local ref=_sbr[def.key]
if ref and ref.frame then
local buttonCorner=ref.frame:FindFirstChildOfClass(_UCR)
if buttonCorner then
buttonCorner[_CRad]=_UD(0,10)
end
end
end

if _G._VH_refreshMobileSizeUI then
pcall(_G._VH_refreshMobileSizeUI)
end
end
local function resetSideButtonSizes() _St.sideButtonSizes={};for _,def in ipairs(SIDE_DEFS)do applySideButtonSize(def.key) end;if _G._VH_refreshMobileSizeUI then pcall(_G._VH_refreshMobileSizeUI) end end
local Steal={
AutoStealEnabled=false,StealRadius=61,StealDuration=1.3,
NormalRadius=61,NormalDuration=1.3,SemiRadius=61,SemiDuration=1.3,
Data={},plotCache={},plotCacheTime={},
cachedPrompts={},promptCacheTime=0,
}
local MOVE_KEYS={
[_KC.W]=true,[_KC.A]=true,
[_KC.S]=true,[_KC.D]=true,
[_KC.Up]=true,[_KC.Left]=true,
[_KC.Down]=true,[_KC.Right]=true,
}
local PLOT_CACHE_DURATION=2;local PROMPT_CACHE_REFRESH=0.15;local STEAL_COOLDOWN=0.1;local AUTO_START_DELAY=0.7;local MEDUSA_COOLDOWN=25;local DROP_AUTO_OFF_DELAY=0.15;local POS={
L1=_V3(-476.48,-6.28,92.73),L2=_V3(-483.12,-4.95,94.80),
R1=_V3(-476.16,-6.52,25.62),R2=_V3(-483.04,-5.09,23.14),
}
local Conns={
autoSteal=nil,antiRag=nil,
autoLeft=nil,autoRight=nil,
anchor={},progress=nil,batAimbot=nil,autoTpDown=nil,desyncAimbot=nil,
}
local _moveCollisionParams=RaycastParams.new()
_moveCollisionParams.FilterType=Enum.RaycastFilterType.Exclude
_moveCollisionParams.IgnoreWater=true
pcall(function()_moveCollisionParams.RespectCanCollide=true end)
local _requestStepAssist=nil
local function _isWalkableStep(root,direction,travelDistance,collisionRadius,char)
local hum=char and char:FindFirstChildOfClass(_HM)
if not hum or direction.Magnitude<0.01 then return false end
local groundHit=workspace:Raycast(root.Position,_V3(0,-7,0),_moveCollisionParams)
if not groundHit or groundHit.Normal.Y<0.45 then return false end
local maxStepHeight=math.clamp((hum.HipHeight or 2)+0.25,1.35,2.35)
local ahead=root.Position+direction.Unit*(collisionRadius+math.min(travelDistance,0.65)+0.08)
local probeOrigin=_V3(ahead.X,groundHit.Position.Y+maxStepHeight+0.25,ahead.Z)
local topHit=workspace:Raycast(probeOrigin,_V3(0,-maxStepHeight-0.45,0),_moveCollisionParams)
if not topHit or topHit.Normal.Y<0.55 then return false end
local rise=topHit.Position.Y-groundHit.Position.Y
if rise>0.05 and rise<=maxStepHeight then
local rootGroundOffset=(hum.HipHeight or 2)+(root.Size.Y*0.5)
return true,topHit.Position.Y+rootGroundOffset+0.06
end
return false
end
local function _resolveCollisionHorizontal(root,desiredVelocity,dt)
local resolved=_V3(desiredVelocity.X,0,desiredVelocity.Z)
if not(root and root.Parent)or resolved.Magnitude<0.01 then return resolved,false end
local originalMagnitude=resolved.Magnitude
local char=LP.Character
_moveCollisionParams.FilterDescendantsInstances=char and{char}or{}
local frameTime=math.clamp(dt or(1/60),1/240,1/15)
local collisionRadius=math.clamp(math.max(root.Size.X,root.Size.Z)*0.5,0.90,1.02)
local collisionSkin=0.14
local blocked=false
local firstWallNormal=nil
local sharpCorner=false
local firstTravel=resolved.Magnitude*frameTime
local hasStep,stepTargetY=_isWalkableStep(root,resolved,firstTravel,collisionRadius,char)
if hasStep and _requestStepAssist then _requestStepAssist(root,stepTargetY)end
for _=1,2 do
if resolved.Magnitude<0.02 then break end
local travelDistance=resolved.Magnitude*frameTime
local castVector=resolved.Unit*(travelDistance+collisionSkin)
local hit=nil
local spherecastWorked=pcall(function()hit=workspace:Spherecast(root.Position,collisionRadius,castVector,_moveCollisionParams)end)
if not spherecastWorked then hit=workspace:Raycast(root.Position,resolved.Unit*(travelDistance+collisionRadius+collisionSkin),_moveCollisionParams)end
if not hit then break end
local hum=char and char:FindFirstChildOfClass(_HM)
local maxSlopeAngle=hum and hum.MaxSlopeAngle or 45
local walkableNormalY=math.cos(math.rad(math.clamp(maxSlopeAngle,0,89)))
if hit.Normal.Y>=walkableNormalY then break end
local isLowStep,lowStepTargetY=_isWalkableStep(root,resolved,travelDistance,collisionRadius,char)
if isLowStep then if _requestStepAssist then _requestStepAssist(root,lowStepTargetY)end;break end
local normal=_V3(hit.Normal.X,0,hit.Normal.Z)
if normal.Magnitude<0.05 then break end
normal=normal.Unit
local intoWall=resolved:Dot(normal)
if intoWall>=0 then break end
blocked=true
if firstWallNormal and firstWallNormal:Dot(normal)<0.55 then sharpCorner=true;resolved=Vector3.zero;break end
firstWallNormal=firstWallNormal or normal
resolved=resolved-normal*intoWall
end
if resolved.Magnitude<0.04 then resolved=Vector3.zero end
if resolved.Magnitude>originalMagnitude then resolved=resolved.Unit*originalMagnitude end
return resolved,blocked,sharpCorner
end
local _deadCharacters=setmetatable({},{__mode="k"})
local function _isAliveRoot(root)
if not(root and root.Parent)then return false end
local char=root.Parent
if char~=LP.Character or _deadCharacters[char]then return false end
local hum=char:FindFirstChildOfClass(_HM)
return hum~=nil and hum.Health>0 and hum:GetState()~=_HST.Dead
end
local function _cleanupDeadCharacterMotion(char)
if not char or _deadCharacters[char]then return end
_deadCharacters[char]=true
for _,obj in ipairs(char:GetDescendants())do
local scriptOwned=obj.Name:sub(1,7)=="Vampire"or obj.Name:sub(1,4)=="WAVE"
if obj:IsA("LinearVelocity")and scriptOwned then
pcall(function()obj.Enabled=false end);pcall(function()obj.VectorVelocity=Vector3.zero end);pcall(function()obj.PlaneVelocity=Vector2.zero end);pcall(function()obj.LineVelocity=0 end);pcall(function()obj:Destroy()end)
elseif obj:IsA("Attachment")and scriptOwned then
pcall(function()obj:Destroy()end)
elseif obj:IsA("BasePart")then
pcall(function()obj.AssemblyLinearVelocity=Vector3.zero;obj.AssemblyAngularVelocity=Vector3.zero;obj.Anchored=true end)
end
end
end
local _namedVectorPulseTokens=setmetatable({},{__mode="k"})
local function _getNamedVectorLinearVelocity(root,prefix)
if not _isAliveRoot(root)then return nil end
local attachmentName=prefix.."Attachment";local velocityName=prefix.."LinearVelocity"
local attachment=root:FindFirstChild(attachmentName)
if not(attachment and attachment:IsA("Attachment"))then attachment=_I("Attachment");attachment.Name=attachmentName;attachment.Parent=root end
local linearVelocity=root:FindFirstChild(velocityName)
if not(linearVelocity and linearVelocity:IsA("LinearVelocity"))then linearVelocity=_I("LinearVelocity");linearVelocity.Name=velocityName;linearVelocity.Parent=root end
linearVelocity.Attachment0=attachment;linearVelocity.RelativeTo=Enum.ActuatorRelativeTo.World
pcall(function()linearVelocity.VelocityConstraintMode=Enum.VelocityConstraintMode.Vector end)
pcall(function()linearVelocity.ForceLimitsEnabled=false end)
return linearVelocity
end
local function _setNamedVectorLinearVelocity(root,prefix,velocity)
local linearVelocity=_getNamedVectorLinearVelocity(root,prefix);if not linearVelocity then return nil end
_namedVectorPulseTokens[linearVelocity]=nil;linearVelocity.VectorVelocity=velocity or Vector3.zero;linearVelocity.Enabled=true
return linearVelocity
end
local function _stopNamedVectorLinearVelocity(root,prefix)
if not root then return end
local linearVelocity=root:FindFirstChild(prefix.."LinearVelocity")
if linearVelocity and linearVelocity:IsA("LinearVelocity")then _namedVectorPulseTokens[linearVelocity]=nil;pcall(function()linearVelocity.Enabled=false;linearVelocity.VectorVelocity=Vector3.zero;linearVelocity.LineVelocity=0;linearVelocity:Destroy()end)end
local attachment=root:FindFirstChild(prefix.."Attachment")
if attachment and attachment:IsA("Attachment")then pcall(function()attachment:Destroy()end)end
end
local function _pulseNamedVectorLinearVelocity(root,prefix,velocity,duration)
local linearVelocity=_getNamedVectorLinearVelocity(root,prefix);if not linearVelocity then return nil end
local token={};_namedVectorPulseTokens[linearVelocity]=token;linearVelocity.VectorVelocity=velocity or Vector3.zero;linearVelocity.Enabled=true
task.delay(duration or 0.1,function()
if _namedVectorPulseTokens[linearVelocity]~=token then return end;_namedVectorPulseTokens[linearVelocity]=nil
if linearVelocity.Parent then _stopNamedVectorLinearVelocity(root,prefix)end
end)
return linearVelocity
end
local function _getNamedVerticalLinearVelocity(root,prefix)
if not _isAliveRoot(root)then return nil end
local attachmentName=prefix.."Attachment";local velocityName=prefix.."LinearVelocity"
local attachment=root:FindFirstChild(attachmentName)
if not(attachment and attachment:IsA("Attachment"))then attachment=_I("Attachment");attachment.Name=attachmentName;attachment.Parent=root end
local linearVelocity=root:FindFirstChild(velocityName)
if not(linearVelocity and linearVelocity:IsA("LinearVelocity"))then linearVelocity=_I("LinearVelocity");linearVelocity.Name=velocityName;linearVelocity.Parent=root end
linearVelocity.Attachment0=attachment;linearVelocity.RelativeTo=Enum.ActuatorRelativeTo.World
linearVelocity.VelocityConstraintMode=Enum.VelocityConstraintMode.Line;linearVelocity.LineDirection=_V3(0,1,0)
pcall(function()linearVelocity.ForceLimitsEnabled=false end)
return linearVelocity
end
local function _pulseNamedVerticalLinearVelocity(root,prefix,verticalSpeed,duration)
local linearVelocity=_getNamedVerticalLinearVelocity(root,prefix);if not linearVelocity then return nil end
local token={};_namedVectorPulseTokens[linearVelocity]=token;linearVelocity.LineVelocity=verticalSpeed or 0;linearVelocity.Enabled=true
task.delay(duration or 0.1,function()
if _namedVectorPulseTokens[linearVelocity]~=token then return end;_namedVectorPulseTokens[linearVelocity]=nil
if linearVelocity.Parent then _stopNamedVectorLinearVelocity(root,prefix)end
end)
return linearVelocity
end
local function _readRootVelocity(root)
if not(root and root.Parent)then return Vector3.zero end
local ok,velocity=pcall(function()return root:GetVelocityAtPosition(root.Position)end)
return ok and velocity or Vector3.zero
end
local _stepAssistStates=setmetatable({},{__mode="k"})
_requestStepAssist=function(root,targetY)
if not _isAliveRoot(root)or type(targetY)~="number"or targetY<=root.Position.Y+0.05 then return end
local now=tick();local current=_stepAssistStates[root]
if current then current.targetY=math.max(current.targetY,targetY);current.expires=math.max(current.expires,now+0.32);return end
local state={targetY=targetY,expires=now+0.32};_stepAssistStates[root]=state
_ts(function()
while _stepAssistStates[root]==state and _isAliveRoot(root)and tick()<state.expires do
local remaining=state.targetY-root.Position.Y
if remaining<=0.05 then break end
local char=root.Parent;_moveCollisionParams.FilterDescendantsInstances={char}
if workspace:Raycast(root.Position,_V3(0,3.05+math.min(remaining,2.35),0),_moveCollisionParams)then break end
local stepLV=_getNamedVerticalLinearVelocity(root,"VampireStep");if not stepLV then break end
stepLV.LineVelocity=math.clamp(remaining*11,7,17);stepLV.Enabled=true
_RS.Heartbeat:Wait()
end
if _stepAssistStates[root]==state then _stepAssistStates[root]=nil end
_stopNamedVectorLinearVelocity(root,"VampireStep")
end)
end
batCounterDebounce=false;NORMAL_STRETCH_FOV=70;local LOGO_ID="rbxassetid://92955877858671";local IMG_BG="rbxassetid://92955877858671"
local Anims={
idle1=_RBX.."133806214992291",idle2=_RBX.."94970088341563",
walk=_RBX.."707897309",run=_RBX.."707861613",
jump=_RBX.."116936326516985",fall=_RBX.."116936326516985",
climb=_RBX.."116936326516985",swim=_RBX.."116936326516985",
swimidle=_RBX.."116936326516985",
}
local ANIM_PACKS={
["Tryhard"]=Anims,
["Adidas Community"]={idle1=_RBX.."122257458498464",idle2=_RBX.."102357151005774",walk=_RBX.."122150855457006",run=_RBX.."82598234841035",jump=_RBX.."75290611992385",fall=_RBX.."98600215928904",climb=_RBX.."88763136693023",swim=_RBX.."133308483266208",swimidle=_RBX.."109346520324160"},
["Vampire"]={idle1=_RBX.."10921315373",idle2=_RBX.."10921315373",walk=_RBX.."10921326949",run=_RBX.."10921320299",jump=_RBX.."10921322186",fall=_RBX.."10921321317",climb=_RBX.."10921314188",swim=_RBX.."10921324408",swimidle=_RBX.."10921325443"},
["Catwalk Glam"]={idle1=_RBX.."133806214992291",idle2=_RBX.."94970088341563",walk=_RBX.."109168724482748",run=_RBX.."81024476153754",jump=_RBX.."116936326516985",fall=_RBX.."92294537340807",climb=_RBX.."119377220967554",swim=_RBX.."134591743181628",swimidle=_RBX.."98854111361360"},
["Astronaut"]={idle1=_RBX.."10921034824",idle2=_RBX.."10921036806",walk=_RBX.."10921046031",run=_RBX.."10921039308",jump=_RBX.."10921042494",fall=_RBX.."10921040576",climb=_RBX.."10921032124",swim=_RBX.."10921044000",swimidle=_RBX.."10921045006"},
["Elder"]={idle1=_RBX.."10921101664",idle2=_RBX.."10921102574",walk=_RBX.."10921111375",run=_RBX.."10921104374",jump=_RBX.."10921107367",fall=_RBX.."10921105765",climb=_RBX.."10921100400",swim=_RBX.."10921108971",swimidle=_RBX.."10921110146"},
["Mage"]={idle1=_RBX.."10921144709",idle2=_RBX.."10921145797",walk=_RBX.."10921152678",run=_RBX.."10921148209",jump=_RBX.."10921149743",fall=_RBX.."10921148939",climb=_RBX.."10921143404",swim=_RBX.."10921150788",swimidle=_RBX.."10921151661"},
["Amazon Unboxed"]={idle1=_RBX.."98281136301627",idle2=_RBX.."98281136301627",walk=_RBX.."90478085024465",run=_RBX.."134824450619865",jump=_RBX.."121454505477205",fall=_RBX.."94788218468396",climb=_RBX.."121145883950231",swim=_RBX.."105962919001086",swimidle=_RBX.."129126268464847"},
}
local ANIM_ORDER={"None","Tryhard","Adidas Community","Vampire","Catwalk Glam","Astronaut","Elder","Mage","Amazon Unboxed"}
local savedAnimate=nil;local originalAnims=nil;local animHeartbeatConn=nil
do
local function isPackAnim(id)
if not id then return false end;for _,v in pairs(Anims)do if v==id then return true end end
return false
end
local function saveOriginalAnims(char)
local animate=char:FindFirstChild("Animate");if not animate then return end;local function g(o)return o and o.AnimationId or nil end;local ids={
idle1=g(animate.idle and animate.idle.Animation1),idle2=g(animate.idle and animate.idle.Animation2),
walk=g(animate.walk and animate.walk.WalkAnim),run=g(animate.run and animate.run.RunAnim),
jump=g(animate.jump and animate.jump.JumpAnim),fall=g(animate.fall and animate.fall.FallAnim),
climb=g(animate.climb and animate.climb.ClimbAnim),swim=g(animate.swim and animate.swim.Swim),
swimidle=g(animate.swimidle and animate.swimidle.SwimIdle),
}
if not isPackAnim(ids.walk)then originalAnims=ids end
end
local function applyAnimPack(char)
local animate=char:FindFirstChild("Animate");if not animate then return end;local function s(o,id)if o then o.AnimationId=id end end;s(animate.idle and animate.idle.Animation1,Anims.idle1);s(animate.idle and animate.idle.Animation2,Anims.idle2);s(animate.walk and animate.walk.WalkAnim,Anims.walk);s(animate.run and animate.run.RunAnim,Anims.run)
s(animate.jump and animate.jump.JumpAnim,Anims.jump);s(animate.fall and animate.fall.FallAnim,Anims.fall);s(animate.climb and animate.climb.ClimbAnim,Anims.climb);s(animate.swim and animate.swim.Swim,Anims.swim);s(animate.swimidle and animate.swimidle.SwimIdle,Anims.swimidle)
end
local function restoreOriginalAnims(char)
if not originalAnims then return end;local animate=char:FindFirstChild("Animate");if not animate then return end
local function s(o,id)if o and id then o.AnimationId=id end end;s(animate.idle and animate.idle.Animation1,originalAnims.idle1)
s(animate.idle and animate.idle.Animation2,originalAnims.idle2);s(animate.walk and animate.walk.WalkAnim,originalAnims.walk);s(animate.run and animate.run.RunAnim,originalAnims.run);s(animate.jump and animate.jump.JumpAnim,originalAnims.jump)
s(animate.fall and animate.fall.FallAnim,originalAnims.fall);s(animate.climb and animate.climb.ClimbAnim,originalAnims.climb);s(animate.swim and animate.swim.Swim,originalAnims.swim);s(animate.swimidle and animate.swimidle.SwimIdle,originalAnims.swimidle);local hum2=char:FindFirstChildOfClass(_HM)
if hum2 then for _,t in ipairs(hum2:GetPlayingAnimationTracks())do t:Stop(0)end;hum2:ChangeState(_HST.Running) end
end
startUnwalk=function()
if _St.unwalkEnabled then return end;_St.unwalkEnabled=true;local c=LP.Character;if not c then return end;local hum=c:FindFirstChildOfClass(_HM);if hum then for _,t in ipairs(hum:GetPlayingAnimationTracks())do t:Stop()end end;local anim=c:FindFirstChild("Animate");if anim then savedAnimate=anim:Clone();anim:Destroy()end
end
stopUnwalk=function()
if not _St.unwalkEnabled then return end;_St.unwalkEnabled=false;local c=LP.Character;if c and savedAnimate then savedAnimate.Parent=c;savedAnimate.Disabled=false;savedAnimate=nil end
_ts(function()
_tw(0.15);local char=LP.Character;if not char then return end;if _St.animEnabled then saveOriginalAnims(char);applyAnimPack(char)
else restoreOriginalAnims(char)end
end)
end
local bodyLockConn=nil
local function getNearestBodyLockTarget()
local char=LP.Character;local root=char and char:FindFirstChild(_HR);if not root then return nil end
local nearest,shortest=nil,_mh
for _,plr in ipairs(_PL:GetPlayers())do
if plr~=LP and plr.Character then
local tr=plr.Character:FindFirstChild(_HR);local hum=plr.Character:FindFirstChildOfClass(_HM)
if tr and hum and hum.Health>0 then
local d=(tr.Position-root.Position).Magnitude
if d<=_St.bodyLockRadius and d<shortest then shortest=d;nearest=plr end
end
end
end
return nearest
end
startBodyLock=function()
if bodyLockConn then return end;_St.bodyLockEnabled=true
bodyLockConn=_RS.Heartbeat:Connect(function()
if not _St.bodyLockEnabled then return end
local char=LP.Character;local myRoot=char and char:FindFirstChild(_HR);local hum=char and char:FindFirstChildOfClass(_HM)
if not myRoot or not hum or hum.Health<=0 then return end
local target=getNearestBodyLockTarget()
if target and target.Character and target.Character:FindFirstChild(_HR)then
local targetPos=target.Character[_HR].Position;local myPos=myRoot.Position;local offset=_V3(targetPos.X,myPos.Y,targetPos.Z)-myPos
if offset.Magnitude>0.1 then
hum.AutoRotate=false;local lookDir=offset.Unit;local currentDir=myRoot.CFrame.LookVector;local cross=currentDir:Cross(lookDir);local currentVel=myRoot.AssemblyAngularVelocity
myRoot.AssemblyAngularVelocity=_V3(currentVel.X,cross.Y*40,currentVel.Z)
end
else
hum.AutoRotate=true
end
end)
end
stopBodyLock=function()
_St.bodyLockEnabled=false;if bodyLockConn then bodyLockConn:Disconnect();bodyLockConn=nil end
local hum=LP.Character and LP.Character:FindFirstChildOfClass(_HM);if hum then hum.AutoRotate=true end
end
local HEADLESS_MESH_ID=_RBX.."1095708";local KORBLOX_MESH_ID=_RBX.."101851696";local KORBLOX_TEXTURE_ID=_RBX.."101851254";local DARK_GREY_COLOR=_C(64,64,64)
local function _removeFace(head)local face=head:FindFirstChild("face");if face then face:Destroy()end end
applyHeadlessToChar=function(char,enabled)
if not char then return end;local head=char:FindFirstChild("Head");if not head then return end
if enabled then
head.Transparency=1;head.CanCollide=false;_removeFace(head)
if head:FindFirstChild("HeadlessMesh")then return end
for _,child in ipairs(head:GetChildren())do if child:IsA("SpecialMesh")and child.MeshId==HEADLESS_MESH_ID then child:Destroy()end end
local mesh=_I("SpecialMesh");mesh.MeshType=Enum.MeshType.FileMesh;mesh.MeshId=HEADLESS_MESH_ID;mesh.Scale=_V3(0.001,0.001,0.001);mesh.Name="HeadlessMesh";mesh.Parent=head
head:GetPropertyChangedSignal("Transparency"):Connect(function()if _St.headlessEnabled and head.Transparency~=1 then head.Transparency=1 end end)
head.ChildAdded:Connect(function(child)if _St.headlessEnabled and child.Name=="face"and child:IsA("Decal")then child:Destroy()end end)
else
head.Transparency=0;head.CanCollide=true
for _,child in ipairs(head:GetChildren())do if child:IsA("SpecialMesh")and child.Name=="HeadlessMesh"then child:Destroy()end end
_removeFace(head)
end
end
applyKorbloxToChar=function(char,enabled)
if not char then return end;local humanoid=char:FindFirstChildOfClass(_HM);if not humanoid then return end
if enabled then
if humanoid.RigType==Enum.HumanoidRigType.R6 then
local rightLeg=char:FindFirstChild("Right Leg")
if rightLeg then
if rightLeg:FindFirstChild("KorbloxMesh")then return end
for _,child in ipairs(rightLeg:GetChildren())do if child:IsA("SpecialMesh")or child:IsA("CharacterMesh")then child:Destroy()end end
rightLeg.Color=DARK_GREY_COLOR
rightLeg:GetPropertyChangedSignal("Color"):Connect(function()if _St.korbloxEnabled and rightLeg.Color~=DARK_GREY_COLOR then rightLeg.Color=DARK_GREY_COLOR end end)
local mesh=_I("SpecialMesh");mesh.MeshType=Enum.MeshType.FileMesh;mesh.MeshId=KORBLOX_MESH_ID;mesh.TextureId=KORBLOX_TEXTURE_ID;mesh.Scale=_V3(1,1,1);mesh.Name="KorbloxMesh";mesh.Parent=rightLeg
end
elseif humanoid.RigType==Enum.HumanoidRigType.R15 then
local rightUpperLeg=char:FindFirstChild("RightUpperLeg")
if rightUpperLeg then
if char:FindFirstChild("KorbloxLeg")then return end
rightUpperLeg.Transparency=1;local rightLowerLeg=char:FindFirstChild("RightLowerLeg");local rightFoot=char:FindFirstChild("RightFoot");if rightLowerLeg then rightLowerLeg.Transparency=1 end;if rightFoot then rightFoot.Transparency=1 end
local oldK=char:FindFirstChild("KorbloxLeg");if oldK then oldK:Destroy()end
local korbloxLeg=_I("Part");korbloxLeg.Name="KorbloxLeg";korbloxLeg.Size=_V3(1,2,1);korbloxLeg.Anchored=false;korbloxLeg.CanCollide=false;korbloxLeg.Color=DARK_GREY_COLOR;korbloxLeg.Parent=char
local mesh=_I("SpecialMesh");mesh.MeshType=Enum.MeshType.FileMesh;mesh.MeshId=KORBLOX_MESH_ID;mesh.TextureId=KORBLOX_TEXTURE_ID;mesh.Scale=_V3(1,1,1);mesh.Name="KorbloxMesh";mesh.Parent=korbloxLeg
local weld=_I("Weld");weld.Part0=rightUpperLeg;weld.Part1=korbloxLeg;weld.C0=_CF(0,-0.8,0);weld.Name="KorbloxWeld";weld.Parent=korbloxLeg
end
end
else
if humanoid.RigType==Enum.HumanoidRigType.R6 then
local rightLeg=char:FindFirstChild("Right Leg")
if rightLeg then
for _,child in ipairs(rightLeg:GetChildren())do if child:IsA("SpecialMesh")and child.Name=="KorbloxMesh"then child:Destroy()end end
rightLeg.Color=_C(255,255,255)
end
elseif humanoid.RigType==Enum.HumanoidRigType.R15 then
local rightUpperLeg=char:FindFirstChild("RightUpperLeg")
if rightUpperLeg then
rightUpperLeg.Transparency=0;local rightLowerLeg=char:FindFirstChild("RightLowerLeg");local rightFoot=char:FindFirstChild("RightFoot");if rightLowerLeg then rightLowerLeg.Transparency=0 end;if rightFoot then rightFoot.Transparency=0 end
local korbloxLeg=char:FindFirstChild("KorbloxLeg");if korbloxLeg then korbloxLeg:Destroy()end
end
end
end
end
applyCharterToChar=function(char)
if not char then return end;applyHeadlessToChar(char,_St.headlessEnabled);applyKorbloxToChar(char,_St.korbloxEnabled)
end
startAnim=function()
if _St.animEnabled then return end;_St.animEnabled=true;if animHeartbeatConn then animHeartbeatConn:Disconnect();animHeartbeatConn=nil end;local char=LP.Character
if char then
saveOriginalAnims(char);applyAnimPack(char);local hum=char:FindFirstChildOfClass(_HM);if hum then for _,t in ipairs(hum:GetPlayingAnimationTracks())do t:Stop(0)end;hum:ChangeState(_HST.Running) end
end
animHeartbeatConn=game:GetService("RunService").Heartbeat:Connect(function()
if not _St.animEnabled then return end;local c=LP.Character;if c then applyAnimPack(c)end
end)
end
stopAnim=function() if not _St.animEnabled then return end;_St.animEnabled=false;if animHeartbeatConn then animHeartbeatConn:Disconnect();animHeartbeatConn=nil end;local char=LP.Character;if char then restoreOriginalAnims(char)end end
local function applySelectedAnimPack(char)
local pack=ANIM_PACKS[_St.selectedAnim];if not pack then return end;local animate=char:FindFirstChild("Animate");if not animate then return end;local function s(o,id)if o and id then o.AnimationId=id end end
s(animate.idle and animate.idle.Animation1,pack.idle1);s(animate.idle and animate.idle.Animation2,pack.idle2);s(animate.walk and animate.walk.WalkAnim,pack.walk);s(animate.run and animate.run.RunAnim,pack.run)
s(animate.jump and animate.jump.JumpAnim,pack.jump);s(animate.fall and animate.fall.FallAnim,pack.fall);s(animate.climb and animate.climb.ClimbAnim,pack.climb);s(animate.swim and animate.swim.Swim,pack.swim);s(animate.swimidle and animate.swimidle.SwimIdle,pack.swimidle)
end
setSelectedAnim=function(name)
_St.selectedAnim=name;local char=LP.Character
if name=="None"then
_St.animEnabled=false;if animHeartbeatConn then animHeartbeatConn:Disconnect();animHeartbeatConn=nil end;if char then restoreOriginalAnims(char)end
return
end
_St.animEnabled=true;if animHeartbeatConn then animHeartbeatConn:Disconnect();animHeartbeatConn=nil end
if char then
saveOriginalAnims(char);applySelectedAnimPack(char);local hum=char:FindFirstChildOfClass(_HM);if hum then for _,t in ipairs(hum:GetPlayingAnimationTracks())do t:Stop(0)end;hum:ChangeState(_HST.Running) end
end
animHeartbeatConn=game:GetService("RunService").Heartbeat:Connect(function()
if not _St.animEnabled then return end;local c=LP.Character;if c then applySelectedAnimPack(c)end
end)
end
end
for _,n in pairs({"VAMPIRE HUB","VampireHub","VHub","FROSTY HUB","FrostyHub","CRIMSON HUB","CrimsonHub"})do local o=game:GetService("CoreGui"):FindFirstChild(n);if o then o:Destroy()end end;if _G._VH_ESP and _G._VH_ESP.cleanup then pcall(_G._VH_ESP.cleanup)end;local C={
void=_C(0,0,0),
ink=_C(0,0,0),
card=_C(0,0,0),
row=_C(34,7,10),
purple=_C(235,35,55),
dpurple=_C(145,5,20),
lpurple=_C(255,100,115),
white=_C(255,255,255),
dim=_C(225,225,230),
gold=_C(255,65,80),
border=_C(0,0,0),
on=_C(235,35,55),
off=_C(0,0,0),
stkBg=_C(18,2,5),
stkBrd=_C(110,10,25),
stkAct=_C(185,20,40),
}
local _ARROW_CLOSED=utf8.char(0x276F);local _ARROW_OPEN=utf8.char(0x2304);local _treg={}
do
tw=function(o,t,p,s,d) _TS:Create(o,_TI(t,s or _ESQ,d or _EDO),p):Play() end;gui=_I("ScreenGui")
gui.Name="CrimsonHub";gui.ResetOnSpawn=false;gui.DisplayOrder=10;gui.IgnoreGuiInset=false;gui.Enabled=false
pcall(function()if syn and syn.protect_gui then syn.protect_gui(gui)end end)
if not pcall(function()gui.Parent=game:GetService("CoreGui")end)then gui.Parent=LP:WaitForChild("PlayerGui") end;root=_I("CanvasGroup",gui)
root.Name="CrimsonHub_Root";root.AnchorPoint=Vector2.new(0,0.5);root.Size=_U(0,356,0,566);root.Position=_U(0,20,0.5,0);root.Visible=false;root[_BgC]=C.ink;root[_BgT]=0;root[_BSP]=0;root.Active=true;root[_ClD]=false;_I(_UCR,root)[_CRad]=_UD(0,14);local rootStroke=_I(_USK,root);rootStroke.Color=_C(125,8,22);rootStroke.Transparency=0.22;rootStroke.Thickness=1.25;local uiScale=_I("UIScale",root);uiScale.Scale=_St.guiScale
local function _removeCrimsonOutline(obj)
if obj and obj:IsA(_USK)then pcall(function()obj.Enabled=false end);pcall(function()obj.Thickness=0 end)end
end
_removeCrimsonOutline(rootStroke);for _,obj in ipairs(root:GetDescendants())do _removeCrimsonOutline(obj)end
root.DescendantAdded:Connect(_removeCrimsonOutline)
makeDraggable=function(frame,sh,isMain)
local drag,inp2,ds,sp=false,nil,nil,nil;local ss,sc
frame.InputBegan:Connect(function(i)
if i.UserInputType==_UIB or i.UserInputType==_UIT then
drag=true;ds=i.Position;sp=frame.Position;if sh then ss=sh.Position end
i.Changed:Connect(function()if i.UserInputState==Enum.UserInputState.End then drag=false end end)
end
end)
frame.InputChanged:Connect(function(i)
if i.UserInputType==_UIM or i.UserInputType==_UIT then inp2=i end
end)
UIS.InputChanged:Connect(function(i)
if i==inp2 and drag then local dx=i.Position.X-ds.X;local dy=i.Position.Y-ds.Y;frame.Position=_U(sp.X.Scale,sp.X.Offset+dx,sp.Y.Scale,sp.Y.Offset+dy);if sh and ss then sh.Position=_U(ss.X.Scale,ss.X.Offset+dx,ss.Y.Scale,ss.Y.Offset+dy)end end
end)
end
makeDraggable(root,nil,true);local girlImg
girlImg=_I(_IL,root);girlImg.Size=_Us(1,1);girlImg.Position=_U(0,0,0,0);girlImg[_BgT]=1;girlImg.Image="rbxassetid://92955877858671";girlImg.ScaleType=Enum.ScaleType.Crop;girlImg.ImageTransparency=0;girlImg[_ZI]=1;girlImg[_BSP]=0;girlImg[_ClD]=true;_I(_UCR,girlImg)[_CRad]=_UD(0,14)
local bgShade=_I(_FR,root);bgShade.Size=_Us(1,1);bgShade.Position=_U(0,0,0,0);bgShade[_BgC]=_C(0,0,0);bgShade[_BgT]=1;bgShade[_BSP]=0;bgShade[_ZI]=1;_I(_UCR,bgShade)[_CRad]=_UD(0,14)
local portrait=_I(_FR,root);portrait.Size=_U(1,0,0,122);portrait.Position=_U(0,0,0,0);portrait[_BgT]=1;portrait[_BSP]=0;portrait[_ClD]=false;portrait[_ZI]=2
do
local crimsonTitle=_I(_TL,portrait);crimsonTitle.Size=_U(1,0,0,30);crimsonTitle.Position=_U(0,0,0,10);crimsonTitle[_BgT]=1;crimsonTitle.Text="BOTTEGA";crimsonTitle[_TC3]=_C(0,0,0);crimsonTitle[_TSC]=_C(0,0,0);crimsonTitle[_TST]=0.35;crimsonTitle.Font=Enum.Font.FredokaOne;crimsonTitle[_TSz]=27;crimsonTitle[_TXAl]=_TXC;crimsonTitle[_ZI]=6
local titleGrad=_I("UIGradient",crimsonTitle);titleGrad.Color=ColorSequence.new(_C(0,0,0));local crimsonGlow=_I(_USK,crimsonTitle);crimsonGlow.Color=_C(0,0,0);crimsonGlow.Transparency=0.08;crimsonGlow.Thickness=0.9
local profileImage="rbxthumb://type=AvatarHeadShot&id="..tostring(LP.UserId).."&w=150&h=150";pcall(function()local img=_PL:GetUserThumbnailAsync(LP.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size150x150);if img and img~=""then profileImage=img end end)
local halo=_I(_FR,portrait);halo.AnchorPoint=Vector2.new(0.5,0);halo.Position=_U(0.5,0,0,40);halo.Size=_U(0,80,0,80);halo[_BgC]=C.purple;halo[_BgT]=1;halo.Visible=false;halo[_BSP]=0;halo[_ZI]=4;_I(_UCR,halo)[_CRad]=_UD(0,40)
local profileBg=_I(_FR,portrait);profileBg.AnchorPoint=Vector2.new(0.5,0);profileBg.Position=_U(0.5,0,0,44);profileBg.Size=_U(0,72,0,72);profileBg[_BgC]=C.dpurple;profileBg[_BgT]=1;profileBg.Visible=false;profileBg[_BSP]=0;profileBg[_ZI]=5;_I(_UCR,profileBg)[_CRad]=_UD(0,36);local pbs=_I(_USK,profileBg);pbs.Color=C.lpurple;pbs.Transparency=1;pbs.Thickness=1.7;local pbg=_I("UIGradient",profileBg);pbg.Color=ColorSequence.new({_CSK(0,_C(5,0,1)),_CSK(0.4,_C(105,3,18)),_CSK(0.72,_C(230,25,48)),_CSK(1,_C(20,0,4))});pbg.Rotation=45
local avatar=_I(_IL,portrait);avatar.AnchorPoint=Vector2.new(0.5,0);avatar.Position=_U(0.5,0,0,48);avatar.Size=_U(0,64,0,64);avatar[_BgC]=C.void;avatar[_BgT]=0;avatar[_BSP]=0;avatar.Image=profileImage;avatar.ScaleType=Enum.ScaleType.Crop;avatar[_ZI]=6;_I(_UCR,avatar)[_CRad]=_UD(0,32);local avs=_I(_USK,avatar);avs.Color=C.border;avs.Transparency=1;avs.Thickness=0
end
local headerDivider=_I(_FR,root);headerDivider.Size=_U(1,-34,0,1);headerDivider.Position=_U(0,17,0,122);headerDivider[_BgC]=_C(135,8,25);headerDivider[_BgT]=1;headerDivider[_BSP]=0;headerDivider[_ZI]=6;headerDivider.Visible=false
ctrl=_I(_FR,root);ctrl.Size=_U(1,-26,1,-144);ctrl.Position=_U(0,13,0,132);ctrl[_BgT]=1;ctrl[_BSP]=0;ctrl[_ClD]=true;ctrl[_ZI]=2
local TAB_NAMES={"Main","Move","Custom","Config"};local tabBtns={};local activePage=nil;tabStack=_I(_FR,root);tabStack.Size=_U(1,0,0,122);tabStack.Position=_U(0,0,0,0)
tabStack[_BgT]=1;tabStack[_BSP]=0;tabStack[_ZI]=8;pageHost=_I(_FR,ctrl);pageHost.Size=_Us(1,1);pageHost.Position=_U(0,0,0,0);pageHost[_BgT]=1;pageHost[_BSP]=0;pageHost[_ClD]=true;pageHost[_ZI]=4
local function makePage()
local sf=_I(_SCF,pageHost);sf.Size=_U(1,0,1,0);sf[_BgT]=1;sf[_BSP]=0;sf.ScrollBarThickness=0;sf.ScrollBarImageColor3=C.purple;sf.AutomaticCanvasSize=Enum.AutomaticSize.Y;sf.CanvasSize=_U(0,0,0,0)
sf.Visible=false;sf[_ZI]=4;local ll=_I("UIListLayout",sf);ll.SortOrder=Enum.SortOrder.LayoutOrder;ll.Padding=_UD(0,4);local pp=_I("UIPadding",sf);pp.PaddingLeft=_UD(0,10);pp.PaddingRight=_UD(0,16);pp.PaddingTop=_UD(0,10);pp.PaddingBottom=_UD(0,52)
return sf
end
local pages={};for _,n in ipairs(TAB_NAMES)do pages[n]=makePage()end
local function switchTab(name)
if activePage then activePage.Visible=false end;activePage=pages[name];activePage.Visible=true
for n,btn in pairs(tabBtns)do
if n==name then
tw(btn,0.15,{BackgroundColor3=C.void,BackgroundTransparency=0});btn[_TC3]=C.white;local st=btn:FindFirstChildOfClass(_USK);if st then tw(st,0.15,{Color=C.border,Transparency=0.06,Thickness=1.5})end
else
tw(btn,0.15,{BackgroundColor3=C.void,BackgroundTransparency=0});btn[_TC3]=C.dim;local st=btn:FindFirstChildOfClass(_USK);if st then tw(st,0.15,{Color=C.border,Transparency=0.48,Thickness=1.15})end
end
end
end
_treg={}
local function _ibp(btn)
if not pages then return false end
for _,page in pairs(pages)do
if btn:IsDescendantOf(page)then
return page~=activePage
end
end
return false
end
pcall(function()
game:GetService("ContextActionService"):BindActionAtPriority(
"VH_GlobalTap",
function(_,state,inp)
if state~=Enum.UserInputState.Begin then return _CAP end;local x,y=inp.Position.X,inp.Position.Y;local tapInsideRoot=false;if root and root.Visible then local rp=root.AbsolutePosition;local rs=root[_AbS];tapInsideRoot=(x>=rp.X and x<=rp.X+rs.X and y>=rp.Y and y<=rp.Y+rs.Y) end
for _,e in ipairs(_treg)do
if not e.cd and not e.ibFired and e.btn[_AbS].X>0 and not _ibp(e.btn)then
if tapInsideRoot and not e.btn:IsDescendantOf(root)then
else
local ap=e.btn.AbsolutePosition;local as=e.btn[_AbS];if x>=ap.X and x<=ap.X+as.X and y>=ap.Y and y<=ap.Y+as.Y then if e.fire then _ts(e.fire)end end
end
end
end
return _CAP
end,
false,2001,_UIT
)
end)
local function _ppop(btn)
if not btn then return end
local ok,isGui=pcall(function()return btn:IsA("GuiObject")end)
if not ok or not isGui then return end;local okT,txt=pcall(function()return btn.Text end) if btn[_BgT]>=1 and(not okT or txt==nil or txt=="")then return end;local sc=btn:FindFirstChild("VHPop");if not sc then sc=_I("UIScale");sc.Name="VHPop";sc.Parent=btn end;sc.Scale=0.93;tw(sc,0.13,{Scale=1},_ESB) end
local function _tc(btn,cb)
local entry={btn=btn,cb=cb,cd=false,ibFired=false}
local function fire()
if entry.cd then return end;if _ibp(btn)then return end;if not(btn and btn.Parent)then return end;if btn[_AbS].X<=0 or btn[_AbS].Y<=0 then return end
entry.cd=true;task.delay(0.25,function()entry.cd=false;entry.ibFired=false end) _ppop(btn);pcall(cb) end;entry.fire=fire;_ti(_treg,entry)
local _pressedInside=false
btn.InputBegan:Connect(function(i)
if i.UserInputType==_UIB or i.UserInputType==_UIT then
local ap=btn.AbsolutePosition;local as=btn[_AbS];local px,py=i.Position.X,i.Position.Y
if px>=ap.X and px<=ap.X+as.X and py>=ap.Y and py<=ap.Y+as.Y then _pressedInside=true end
end
end)
btn.InputEnded:Connect(function(i)
if i.UserInputType==_UIB or i.UserInputType==_UIT then
if _pressedInside then
local ap=btn.AbsolutePosition;local as=btn[_AbS];local px,py=i.Position.X,i.Position.Y
if px>=ap.X and px<=ap.X+as.X and py>=ap.Y and py<=ap.Y+as.Y then entry.ibFired=true;fire() end
end
_pressedInside=false
end
end)
end
local _bindCaptureSeq=0;local _gpbk={
_KC.ButtonA,_KC.ButtonB,_KC.ButtonX,_KC.ButtonY,
_KC.ButtonL1,_KC.ButtonR1,_KC.ButtonL2,_KC.ButtonR2,
_KC.ButtonL3,_KC.ButtonR3,_KC.ButtonSelect,_KC.ButtonStart,
_KC.DPadLeft,_KC.DPadRight,_KC.DPadUp,_KC.DPadDown,
}
local function _bbc(onPicked,onCancel)
_bindCaptureSeq=_bindCaptureSeq+1;local casName="VH_Bind_".._bindCaptureSeq;local active=true;local conn
local function finish(kc,cancelled)
if not active then return end;active=false;if conn then conn:Disconnect();conn=nil end
pcall(function()game:GetService("ContextActionService"):UnbindAction(casName)end)
if cancelled then if onCancel then onCancel()end
elseif onPicked then onPicked(kc)end
end
local _captureOpenedAt=tick()
conn=UIS.InputBegan:Connect(function(i)
if not active then return end;if tick()-_captureOpenedAt<0.03 then return end
if i.UserInputType==Enum.UserInputType.Keyboard then
if i.KeyCode==_KC.Escape then finish(nil,true)else finish(i.KeyCode,false)end
elseif _isGamepadType(i.UserInputType)then local kc=i.KeyCode;if kc~=_KC.Thumbstick1 and kc~=_KC.Thumbstick2 then finish(kc,false)end end
end)
pcall(function()
game:GetService("ContextActionService"):BindActionAtPriority(casName,function(_,state,obj)
if active and state==Enum.UserInputState.Begin then finish(obj.KeyCode,false)end
return Enum.ContextActionResult.Sink
end,false,3000,table.unpack(_gpbk))
end)
return function()finish(nil,true)end
end
do
UIS.TouchStarted:Connect(function(touch)
local pos=touch.Position
for _,e in ipairs(_treg)do
if not e.cd and e.btn and e.btn.Parent and e.btn[_AbS].X>0 and e.btn[_AbS].Y>0 then
local ap=e.btn.AbsolutePosition;local as=e.btn[_AbS];if pos.X>=ap.X and pos.X<=ap.X+as.X and pos.Y>=ap.Y and pos.Y<=ap.Y+as.Y then if e.fire then _ts(e.fire)end;break end
end
end
end)
end
local TAB_DISPLAY={Main="MAIN",Move="COMBAT",Config="SETTINGS",Custom="CUSTOMIZE"};local TAB_POS={Main=_U(0,16,0,45),Move=_U(0,16,0,82),Custom=_U(1,-113,0,45),Config=_U(1,-113,0,82)}
for i,name in ipairs(TAB_NAMES)do
local btn=_I(_TB,tabStack);btn.Size=_U(0,97,0,34);btn.Position=TAB_POS[name];btn[_BgC]=_C(0,0,0);btn[_BgT]=0;btn[_BSP]=0
btn.Text=TAB_DISPLAY[name]or name;btn[_TC3]=name=="Main"and C.white or C.dim;btn[_TSC]=_C(0,0,0);btn[_TST]=0.42;btn.Font=_EGBK;btn[_TSz]=9;btn.LayoutOrder=i;btn[_ZI]=9;btn[_ABC]=false;_I(_UCR,btn)[_CRad]=_UD(0,7);local btnStroke=_I(_USK,btn);btnStroke.Color=name=="Main"and C.lpurple or C.stkBrd;btnStroke.Transparency=name=="Main"and 0.06 or 0.48;btnStroke.Thickness=name=="Main"and 1.5 or 1.15;tabBtns[name]=btn
_tc(btn,function()switchTab(name)end)
end
activePage=pages["Main"];activePage.Visible=true;local rowCounts={Main=0,Move=0,Config=0,Custom=0};local function nextLO(pg)rowCounts[pg]=rowCounts[pg]+1;return rowCounts[pg]end;local function gap(pg,h2) local f=_I(_FR,pages[pg]);f.Size=_U(1,0,0,h2 or 5);f[_BgT]=1;f[_BSP]=0;f.LayoutOrder=nextLO(pg) end
local function sect(pg,label)
local f=_I(_FR,pages[pg]);f.Size=_U(1,0,0,23);f[_BgT]=1;f[_BSP]=0;f.LayoutOrder=nextLO(pg);local bar=_I(_FR,f);bar.Size=_U(0,3,1,0);bar[_BgC]=C.border;bar[_BSP]=0;_I(_UCR,bar)[_CRad]=_UD(1,0);local lbl=_I(_TL,f);lbl.Size=_U(1,-12,1,0);lbl.Position=_U(0,10,0,0);lbl[_BgT]=1;lbl.Text=label:upper();lbl[_TC3]=C.border;lbl.Font=_EGB;lbl[_TSz]=11;lbl[_TXAl]=_TXL
return lbl
end
local function div(pg) local f=_I(_FR,pages[pg]);f.Size=_U(0.85,0,0,1);f.Position=_U(0.075,0,0,0);f[_BgT]=1;f[_BSP]=0;f.LayoutOrder=nextLO(pg) end
local function mkRow(pg,h2)
local f=_I(_FR,pages[pg]);f.Size=_U(1,0,0,h2 or 38);f[_BgC]=_C(35,3,8);f[_BgT]=1;f[_BSP]=0;f.LayoutOrder=nextLO(pg);_I(_UCR,f)[_CRad]=_UD(0,12);local rs=_I(_USK,f);rs.Color=C.border;rs.Transparency=0.32;rs.Thickness=1.15
f.MouseEnter:Connect(function()tw(f,0.1,{BackgroundTransparency=1});tw(rs,0.1,{Color=C.border,Transparency=0.04,Thickness=1.45})end)
f.MouseLeave:Connect(function()tw(f,0.1,{BackgroundTransparency=1});tw(rs,0.1,{Color=C.border,Transparency=0.32,Thickness=1.15})end)
return f,rs
end
local function mkLbl(parent,txt,x,y,w,h2,size,color,font,align) local l=_I(_TL,parent);l.Size=_U(w or 0.55,0,0,h2 or 42);l.Position=_U(0,x or 10,0,y or 0);l[_BgT]=1;l.Text=txt;l[_TC3]=color or C.white;l[_TSC]=_C(0,0,0);l[_TST]=0.32;l.Font=font or _EGB;l[_TSz]=size or 11;l[_TXAl]=align or _TXL;return l end
local function _mkt(pg,label,defKey,defOn,onToggle,onKeyChange)
local row,rs=mkRow(pg,42);mkLbl(row,label,10,0,0,42,10,C.white,_EGB);local keyBtn=nil
if defKey then
keyBtn=_I(_TB,row);keyBtn.Size=_U(0,54,0,25);keyBtn.Position=_U(1,-130,0.5,-12.5);keyBtn[_BgC]=C.void;keyBtn[_BgT]=1;keyBtn[_BSP]=0;keyBtn.Text=defKey.Name;keyBtn[_TC3]=C.dim;keyBtn.Font=_EGB;keyBtn[_TSz]=9;keyBtn[_ZI]=5;_I(_UCR,keyBtn)[_CRad]=_UD(0,7);local ks=_I(_USK,keyBtn);ks.Color=C.border;ks.Thickness=1.25;local kl=false;local kCancel;local function kReset()tw(ks,0.1,{Color=C.border});keyBtn[_TC3]=C.dim end
local function kStop(k) kl=false;if kCancel then local c=kCancel;kCancel=nil;c()end;kReset();if k then keyBtn.Text=k.Name;if onKeyChange then onKeyChange(k)end end end
local function kStartListening()
if kl then kStop(nil);return end;kl=true;keyBtn.Text="...";keyBtn[_TC3]=C.purple;tw(ks,0.1,{Color=C.purple});kCancel=_bbc(
function(k)kCancel=nil;kStop(k)end,
function()kCancel=nil;kl=false;kReset()end
)
end
_tc(keyBtn,kStartListening)
end
local pill=_I(_FR,row);pill.Size=_U(0,47,0,23);pill.Position=_U(1,-67,0.5,-13);pill[_BgC]=C.void;pill[_BgT]=defOn and 0 or 1;pill[_BSP]=0;pill[_ZI]=5;_I(_UCR,pill)[_CRad]=_UD(1,0);local ps=_I(_USK,pill);ps.Color=C.border;ps.Transparency=defOn and 1 or 0.28;ps.Thickness=1.5;local knob=_I(_FR,pill);knob.Size=_U(0,18,0,18)
knob.Position=defOn and _U(1,-23,0.5,-10)or _U(0,3,0.5,-9);knob[_BgC]=defOn and C.purple or C.dim;knob[_BSP]=0;knob[_ZI]=6;_I(_UCR,knob)[_CRad]=_UD(1,0);local isOn=defOn or false
local function setV(on) isOn=on;tw(pill,0.16,{BackgroundColor3=C.void,BackgroundTransparency=on and 0 or 1});tw(ps,0.16,{Color=C.border,Transparency=on and 1 or 0.28});tw(knob,0.18,{Position=on and _U(1,-23,0.5,-10)or _U(0,3,0.5,-9),BackgroundColor3=on and C.purple or C.dim},_ESB) end;local clk=_I(_TB,row);clk.Size=_U(0,47,0,23);clk.Position=_U(1,-67,0.5,-13);clk[_BgT]=1;clk.Text="";clk[_ZI]=7
_tc(clk,function()isOn=not isOn;setV(isOn);if onToggle then pcall(onToggle,isOn)end end)
if keyBtn then keyBtn[_ZI]=6 end;pill[_ZI]=5;knob[_ZI]=6
return setV,keyBtn,row
end
local function mkInput(pg,label,default,onChange)
local row=mkRow(pg,42);mkLbl(row,label,10,0,0,42,10,C.white,_EGB);local box=_I("TextBox",row);box.Size=_U(0,88,0,32);box.Position=_U(1,-96,0.5,-16)
box[_BgC]=C.void;box[_BgT]=1;box[_BSP]=0;box.Text=tostring(default);box[_TC3]=C.lpurple;box.Font=_EGB;box[_TSz]=12;box.ClearTextOnFocus=true;box.MultiLine=false;_I(_UCR,box)[_CRad]=_UD(0,8);local bs=_I(_USK,box);bs.Color=C.border;bs.Transparency=0.22;bs.Thickness=1.25;local currentVal=tostring(default)
box.Focused:Connect(function()tw(bs,0.1,{Color=C.purple})end)
box.FocusLost:Connect(function()
tw(bs,0.1,{Color=C.border})
if onChange then
local n=tonumber(box.Text);if n then onChange(box.Text);currentVal=box.Text
else box.Text=currentVal end
end
end)
box.TouchTap:Connect(function()box:CaptureFocus()end)
return box
end
local function mkStatus(pg,label,val)
local row=mkRow(pg,42);mkLbl(row,label,10,0,0.5,42,10,C.white,_EGB);local v=_I(_TL,row);v.Size=_U(0.45,-8,1,0);v.Position=_U(0.52,0,0,0);v[_BgT]=1;v.Text=val;v[_TC3]=C.purple;v.Font=_EGBK;v[_TSz]=12;v[_TXAl]=_TXR
return v
end
local function mkKeybind(pg,label,key,onChange)
local row=mkRow(pg,42);mkLbl(row,label,10,0,0.55,42,10,C.white,_EGB);local btn=_I(_TB,row);btn.Size=_U(0,76,0,25);btn.Position=_U(1,-84,0.5,-12.5)
btn[_BgC]=C.void;btn[_BgT]=1;btn[_BSP]=0;btn.Text=key.Name;btn[_TC3]=C.lpurple;btn.Font=_EGB;btn[_TSz]=10;_I(_UCR,btn)[_CRad]=_UD(0,8);local bs=_I(_USK,btn);bs.Color=C.border;bs.Transparency=0.18;bs.Thickness=1.25;local listening=false;local lCancel;local function lReset()tw(bs,0.1,{Color=C.border});btn[_TC3]=C.lpurple end
local function stop(k) listening=false;if lCancel then local c=lCancel;lCancel=nil;c()end;lReset();if k then btn.Text=k.Name;if onChange then onChange(k)end end end
local function startListening()
if listening then stop(nil);return end;listening=true;btn.Text="...";btn[_TC3]=C.purple;tw(bs,0.1,{Color=C.purple});lCancel=_bbc(
function(k)lCancel=nil;stop(k)end,
function()lCancel=nil;listening=false;lReset()end
)
end
_tc(btn,startListening)
return btn
end
local function mkBtn(pg,label,onClick)
local btn=_I(_TB,pages[pg]);btn:SetAttribute("CrimsonTransparentAction",true);btn.Size=_U(1,0,0,42);btn[_BSP]=0;btn.LayoutOrder=nextLO(pg);btn.Text=label;btn[_TC3]=C.lpurple;btn[_TSC]=_C(0,0,0);btn[_TST]=0.42;btn.Font=_EGBK;btn[_TSz]=12;btn[_BgC]=C.purple;btn[_BgT]=1;_I(_UCR,btn)[_CRad]=_UD(0,12);local bs=_I(_USK,btn);bs.Color=C.border;bs.Transparency=0.12;bs.Thickness=1.35
_tc(btn,function()
tw(bs,0.07,{Color=C.border,Transparency=0,Thickness=1.7});btn[_TC3]=C.white
task.delay(0.18,function()tw(bs,0.14,{Color=C.border,Transparency=0.12,Thickness=1.35});btn[_TC3]=C.lpurple end)
if onClick then pcall(onClick)end
end)
btn.MouseEnter:Connect(function()tw(bs,0.1,{Color=C.border,Transparency=0,Thickness=1.6});btn[_TC3]=C.white end)
btn.MouseLeave:Connect(function()tw(bs,0.1,{Color=C.border,Transparency=0.12,Thickness=1.35});btn[_TC3]=C.lpurple end)
return btn
end
_tw();sect("Main","Speed")
normalBox=mkInput("Main","Normal Speed",_St.normalSpeed,function(v)local n=tonumber(v);if n and n>0 and n<=500 then _St.normalSpeed=n end end)
carryBox=mkInput("Main","Carry Speed",_St.carrySpeed,function(v)local n=tonumber(v);if n and n>0 and n<=500 then _St.carrySpeed=n end end)
speedKeyBtn=mkKeybind("Main","Speed Key",Keys.speed,function(k)Keys.speed=k end)
modeValLbl=mkStatus("Main","Mode","Normal")
gap("Main",3);div("Main");gap("Main",3);laggerSectLbl=sect("Main","Lagger Speed")
do
setBurstPreset=function(mode) _St.burstPreset="lagger" end
local function _updateLaggerBtns()
if _sbr and _sbr.lagger then _sbr.lagger.setOn(_St.laggerMode==1)end;if _sbr and _sbr.laggerCarry then _sbr.laggerCarry.setOn(_St.laggerMode==2)end;if _sbr and _sbr.carrySpeed then _sbr.carrySpeed.setOn(_St.laggerMode==0 and _St.speedToggled)end
end
_VH_speedToNormal=function()
_St.speedToggled=false;_St._prevSpeed=false;_St._prevCarry=_St.carrySpeed;if _St.laggerMode~=0 then _St.laggerMode=0;_St.carrySpeed=_St._prevCarry or _St.carrySpeed end;if modeValLbl then modeValLbl.Text="Normal"end
if _sbr then if _sbr.lagger then _sbr.lagger.setOn(false)end;if _sbr.laggerCarry then _sbr.laggerCarry.setOn(false)end;if _sbr.carrySpeed then _sbr.carrySpeed.setOn(false)end end
end
setLaggerMode=function(mode)
if mode==_St.laggerMode then return end;local oldMode=_St.laggerMode
if mode==0 then
_St.carrySpeed=_St._prevCarry or 29;_St.speedToggled=_St._prevSpeed or false;if modeValLbl then modeValLbl.Text=_St.speedToggled and"Carry"or"Normal"end
elseif mode==1 then
if oldMode==0 then _St._prevCarry=_St.carrySpeed;_St._prevSpeed=_St.speedToggled end;_St.speedToggled=false;if modeValLbl then modeValLbl.Text="Lagger"end
elseif mode==2 then if oldMode==0 then _St._prevCarry=_St.carrySpeed;_St._prevSpeed=_St.speedToggled end;_St.speedToggled=false;if modeValLbl then modeValLbl.Text="Lagger Carry"end end
_St.laggerMode=mode;_updateLaggerBtns()
end
end
toggleLaggerMode=function()
if _St.laggerMode==0 then
if _St.speedToggled then setLaggerMode(2)else setLaggerMode(1)end
else
setLaggerMode(0)
end
end
burstNormalBox=mkInput("Main","Lagger Normal",_St.burstNormalSpeed,function(v)local n=tonumber(v);if n and n>0 and n<=500 then _St.burstNormalSpeed=n end end)
burstCarryBox=mkInput("Main","Lagger Carry",_St.burstCarrySpeed,function(v)local n=tonumber(v);if n and n>0 and n<=500 then _St.burstCarrySpeed=n end end)
_lkb=mkKeybind("Main","Lagger Key",Keys.lagger,function(k)
Keys.lagger=k;Keys.burst=k
end)
_lkr=_lkb.Parent;_bkb=_lkb;_bkr=_lkr
gap("Main",3);div("Main");gap("Main",3);sect("Main","Speed Change Method")
do
local scmRow=mkRow("Main",42);mkLbl(scmRow,"Speed Change Method",10,0,0,42,8,C.white,_EGB);local scmV1Btn=_I(_TB,scmRow);scmV1Btn.Size=_U(0,52,0,28);scmV1Btn.Position=_U(1,-132,0.5,-14);scmV1Btn[_BSP]=0;scmV1Btn.Text="V1";scmV1Btn.Font=_EGB;scmV1Btn[_TSz]=11;scmV1Btn[_ABC]=false;scmV1Btn[_ZI]=5;_I(_UCR,scmV1Btn)[_CRad]=_UD(0,9);local scmV1S=_I(_USK,scmV1Btn);scmV1S.Thickness=1.5
local scmV2Btn=_I(_TB,scmRow);scmV2Btn.Size=_U(0,52,0,28);scmV2Btn.Position=_U(1,-72,0.5,-14);scmV2Btn[_BSP]=0;scmV2Btn.Text="V2";scmV2Btn.Font=_EGB;scmV2Btn[_TSz]=11;scmV2Btn[_ABC]=false;scmV2Btn[_ZI]=5;_I(_UCR,scmV2Btn)[_CRad]=_UD(0,9);local scmV2S=_I(_USK,scmV2Btn);scmV2S.Thickness=1.5
local function _rscm()
local isV1=(_St.speedChangeMethod=="v1");tw(scmV1Btn,0.15,{BackgroundColor3=isV1 and C.purple or C.void});scmV1Btn[_TC3]=isV1 and C.white or C.dim;tw(scmV1S,0.15,{Color=isV1 and C.purple or C.border})
tw(scmV2Btn,0.15,{BackgroundColor3=(not isV1)and C.purple or C.void});scmV2Btn[_TC3]=(not isV1)and C.white or C.dim;tw(scmV2S,0.15,{Color=(not isV1)and C.purple or C.border});if _lkr then _lkr.Visible=true end
end
setSpeedChangeMethod=function(ver)
if ver=="v2"and burstActive then
_St.normalSpeed=savedNormalSpeed or _St.normalSpeed;_St.carrySpeed=savedCarrySpeed or _St.carrySpeed;if normalBox then normalBox.Text=tostring(_St.normalSpeed)end;if carryBox then carryBox.Text=tostring(_St.carrySpeed)end;burstActive=false;_G._VH_burstActive=false
elseif ver=="v1"and _St.laggerMode~=0 then setLaggerMode(0) end
_St.speedChangeMethod=ver;_rscm()
end
_tc(scmV1Btn,function()setSpeedChangeMethod("v1")end)
_tc(scmV2Btn,function()setSpeedChangeMethod("v2")end)
_rscm()
end
gap("Main",3);div("Main");gap("Main",3);sect("Main","Combat")
do
local vRow=mkRow("Main",42);mkLbl(vRow,"Aimbot Version",10,0,0,42,10,C.white,_EGB);local v1Btn=_I(_TB,vRow);v1Btn.Size=_U(0,46,0,28);v1Btn.Position=_U(1,-176,0.5,-14);v1Btn[_BSP]=0;v1Btn.Text="V1";v1Btn.Font=_EGB;v1Btn[_TSz]=11;v1Btn[_ABC]=false;v1Btn[_ZI]=5;_I(_UCR,v1Btn)[_CRad]=_UD(0,9);local v1S=_I(_USK,v1Btn);v1S.Thickness=1.5
local v2Btn=_I(_TB,vRow);v2Btn.Size=_U(0,46,0,28);v2Btn.Position=_U(1,-126,0.5,-14);v2Btn[_BSP]=0;v2Btn.Text="V2";v2Btn.Font=_EGB;v2Btn[_TSz]=11;v2Btn[_ABC]=false;v2Btn[_ZI]=5;_I(_UCR,v2Btn)[_CRad]=_UD(0,9);local v2S=_I(_USK,v2Btn);v2S.Thickness=1.5
local v3Btn=_I(_TB,vRow);v3Btn.Size=_U(0,46,0,28);v3Btn.Position=_U(1,-76,0.5,-14);v3Btn[_BSP]=0;v3Btn.Text="V3";v3Btn.Font=_EGB;v3Btn[_TSz]=11;v3Btn[_ABC]=false;v3Btn[_ZI]=5;_I(_UCR,v3Btn)[_CRad]=_UD(0,9);local v3S=_I(_USK,v3Btn);v3S.Thickness=1.5
local function refreshVersionUI()
local ver=_St.autoBatVersion;for _,e in ipairs({{v1Btn,v1S,"v1"},{v2Btn,v2S,"v2"},{v3Btn,v3S,"v3"}})do local on=(ver==e[3]);tw(e[1],0.15,{BackgroundColor3=on and C.purple or C.void});e[1][_TC3]=on and C.white or C.dim;tw(e[2],0.15,{Color=on and C.purple or C.border})end
end
setAimbotVersion=function(ver) if _St.autoBatToggled then stopBatAimbot()end;_St.autoBatVersion=ver;refreshVersionUI();if _St.autoBatToggled then startBatAimbot()end end;refreshVersionUI()
_tc(v1Btn,function()setAimbotVersion("v1")end)
_tc(v2Btn,function()setAimbotVersion("v2")end)
_tc(v3Btn,function()setAimbotVersion("v3")end)
end

setAutoSwingVisual=_mkt("Main","Auto Swing",nil,_St.autoSwingEnabled,function(on)
_St.autoSwingEnabled=on
end)

setMirrorTPDown,_=_mkt("Main","Mirror TP Down",nil,_St.mirrorTPDownEnabled,function(on)
_St.mirrorTPDownEnabled=on
end)

setAutoBat,autoBatKeyBtn=_mkt("Main","Auto Bat",Keys.autoBat,false,function(on)_St.autoBatToggled=on;if on then _VH_forceDesyncOff();startBatAimbot()else stopBatAimbot()end;if _sbr and _sbr.aimbot then _sbr.aimbot.setOn(on)end end,function(k)Keys.autoBat=k end)
autoBatSpeedBox=mkInput("Main","Aimbot Speed",_St.autoBatSpeed,function(v)local n=tonumber(v);if n and n>0 and n<=500 then _St.autoBatSpeed=n end end)
_St.disablePredictionAt180=true
setBatCounterVisual=_mkt("Main","Bat Counter",nil,false,function(on)_St.batCounterEnabled=on;if on then startBatCounter()else stopBatCounter()end end)
gap("Main",3);div("Main");gap("Main",3);sect("Main","Mechanics")
do
local jumpModeRow=mkRow("Main",42);mkLbl(jumpModeRow,"Inf Jump",10,0,0,42,10,C.white,_EGB);local holdBtn=_I(_TB,jumpModeRow);holdBtn.Size=_U(0,72,0,28);holdBtn.Position=_U(1,-156,0.5,-14);holdBtn[_BgC]=C.purple;holdBtn[_BgT]=0;holdBtn[_BSP]=0;holdBtn.Text="HOLD";holdBtn[_TC3]=C.white;holdBtn.Font=_EGB;holdBtn[_TSz]=10;holdBtn[_ABC]=false;holdBtn[_ZI]=5;_I(_UCR,holdBtn)[_CRad]=_UD(0,9);local holdStroke=_I(_USK,holdBtn);holdStroke.Color=C.border;holdStroke.Thickness=1.5
local clickBtn=_I(_TB,jumpModeRow);clickBtn.Size=_U(0,72,0,28);clickBtn.Position=_U(1,-80,0.5,-14);clickBtn[_BgC]=C.void;clickBtn[_BgT]=0;clickBtn[_BSP]=0;clickBtn.Text="CLICK";clickBtn[_TC3]=C.dim;clickBtn.Font=_EGB;clickBtn[_TSz]=10;clickBtn[_ABC]=false;clickBtn[_ZI]=5;_I(_UCR,clickBtn)[_CRad]=_UD(0,9);local clickStroke=_I(_USK,clickBtn);clickStroke.Color=C.border;clickStroke.Thickness=1.5
setInfJumpMode=function(mode)
mode=mode=="click"and"click"or"hold";local holdMode=mode=="hold";_St.infJumpMode=mode;_St.holdInfJumpEnabled=holdMode;_St.infJumpEnabled=not holdMode
if holdMode then if startHoldInfJump then startHoldInfJump()end else if stopHoldInfJump then stopHoldInfJump()end end
tw(holdBtn,0.15,{BackgroundColor3=holdMode and C.purple or C.void});holdBtn[_TC3]=holdMode and C.white or C.dim;tw(clickBtn,0.15,{BackgroundColor3=(not holdMode)and C.purple or C.void});clickBtn[_TC3]=(not holdMode)and C.white or C.dim
end
setInfJump=function(on)if on then setInfJumpMode("click")end end;setHoldInfJump=function(on)if on then setInfJumpMode("hold")end end
_tc(holdBtn,function()setInfJumpMode("hold")end);_tc(clickBtn,function()setInfJumpMode("click")end);_St.infJumpMode="hold";_St.holdInfJumpEnabled=true;_St.infJumpEnabled=false
end
setAntiRag=function(on) _St.antiRagdollEnabled=on;if on then startAntiRagdoll()else stopAntiRagdoll()end end
antiRagToggleSet,_=_mkt("Main","Anti Ragdoll",nil,false,function(on)setAntiRag(on)end)
setFps=_mkt("Main","FPS Boost",nil,false,function(on)_St.fpsBoostEnabled=on;if on then pcall(applyFPSBoost)else pcall(disableFPSBoost)end end)
setAntiLagVisual=_mkt("Main","Anti Lag",nil,false,function(on)if on then enableAntiLag()else disableAntiLag()end end)
setMedusaCounter=_mkt("Main","Medusa Counter",nil,false,function(on)_St.medusaCounterEnabled=on;if on then setupMedusaCounter(LP.Character)else stopMedusaCounter()end end)
setResetBeforeMed=_mkt("Main","Reset Before Med",nil,false,function(on)
_St.resetBeforeMedEnabled=on
if on then
setupMedusaCounter(LP.Character)
else
if not _St.medusaCounterEnabled then stopMedusaCounter()end
end
end)
setInstantResetOnDeath=_mkt("Main","Instant Reset on Death",nil,false,function(on)
_St.instantResetOnDeathEnabled=on
end)
setUnwalkToggle=_mkt("Main","Unwalk",nil,false,function(on)if on then startUnwalk()else stopUnwalk()end end)
setBodyLockToggle=_mkt("Main","Body Lock",nil,false,function(on)if on then startBodyLock()else stopBodyLock()end end)
do
local headerRow=mkRow("Main",42);mkLbl(headerRow,"Animations",10,0,0.6,42,10,C.white,_EGB);local valLbl=_I(_TL,headerRow);valLbl.Size=_U(0,100,1,0);valLbl.Position=_U(1,-158,0,0);valLbl[_BgT]=1;valLbl.Text=_St.selectedAnim;valLbl[_TC3]=C.purple;valLbl.Font=_EGB;valLbl[_TSz]=11;valLbl[_TXAl]=_TXR;valLbl[_ZI]=5;local arrow=_I(_TB,headerRow)
arrow.Size=_U(0,40,0,40);arrow.Position=_U(1,-48,0.5,-20);arrow[_BgC]=C.void;arrow[_BSP]=0;arrow.Text=_ARROW_CLOSED;arrow[_TC3]=C.lpurple;arrow.Font=_EGBK;arrow[_TSz]=18;arrow[_ABC]=false;arrow[_ZI]=5;_I(_UCR,arrow)[_CRad]=_UD(0,10);local arrowStk=_I(_USK,arrow);arrowStk.Color=C.border;arrowStk.Thickness=1.5;local optionRows={};local expanded=false
local function refreshHighlight() for name,r in pairs(optionRows)do local sel=(name==_St.selectedAnim);r.frame[_BgC]=sel and C.stkAct or C.void;local st=r.frame:FindFirstChildOfClass(_USK);if st then st.Color=sel and C.purple or C.border end end end
for _,name in ipairs(ANIM_ORDER)do
local optBtn=_I(_TB,pages["Main"]);optBtn.Size=_U(1,-14,0,32);optBtn.Position=_U(0,7,0,0);optBtn[_BgC]=C.void;optBtn[_BSP]=0;optBtn.Text=name;optBtn[_TC3]=C.white;optBtn.Font=_EGB
optBtn[_TSz]=10;optBtn[_ABC]=false;optBtn.LayoutOrder=nextLO("Main");optBtn.Visible=false;optBtn[_ZI]=8;_I(_UCR,optBtn)[_CRad]=_UD(0,9);local ostk=_I(_USK,optBtn);ostk.Color=C.border;ostk.Thickness=1.5;optionRows[name]={frame=optBtn}
_tc(optBtn,function()
setSelectedAnim(name);valLbl.Text=name;refreshHighlight();_scfg()
end)
end
setAnimDropdown=function(name) valLbl.Text=name;refreshHighlight() end;local function toggleExpand() expanded=not expanded;arrow.Text=expanded and _ARROW_OPEN or _ARROW_CLOSED;for _,r in pairs(optionRows)do r.frame.Visible=expanded end end;local clk=_I(_TB,headerRow);clk.Size=_U(1,0,1,0);clk[_BgT]=1;clk.Text="";clk[_ZI]=6;_tc(clk,toggleExpand);refreshHighlight()
end
_tw();sect("Move","Combat")
setInstaGrab=_mkt("Move","Insta Grab",nil,false,function(on)
if on then
Steal.AutoStealEnabled=true
pcall(function()if type(startAutoSteal)=="function"then startAutoSteal()end end)
else
Steal.AutoStealEnabled=false
pcall(function()if type(stopAutoSteal)=="function"then stopAutoSteal()end end)
end
end)
gap("Move",3);div("Move");gap("Move",3);sect("Move","Teleport")
tpDownKeyBtn=mkKeybind("Move","TP Down",Keys.tpDown,function(k)Keys.tpDown=k end)
setAutoTpDown=_mkt("Move","Auto TP Down",nil,false,function(on)_St.autoTpDownEnabled=on;if on then startAutoTpDown()else stopAutoTpDown()end end)
autoTpHeightBox=mkInput("Move","TP Down Height",_St.tpDownHeight,function(v)local n=tonumber(v);if n and n>=5 and n<=200 then _St.tpDownHeight=n end end)
dropBrainrotKeyBtn=mkKeybind("Move","Drop Brainrot",Keys.dropBrainrot,function(k)Keys.dropBrainrot=k end)
do
local row=mkRow("Move",42);mkLbl(row,"Drop Type",10,0,0,42,10,C.white,_EGB);local standBtn=_I(_TB,row);standBtn.Size=_U(0,72,0,28);standBtn.Position=_U(1,-156,0.5,-14);standBtn[_BSP]=0;standBtn.Text="Stand Drop";standBtn.Font=_EGB;standBtn[_TSz]=10;standBtn[_ABC]=false;standBtn[_ZI]=5;local sc=_I(_UCR,standBtn);sc[_CRad]=_UD(0,9);local ss=_I(_USK,standBtn);ss.Thickness=1.5
local jumpBtn=_I(_TB,row);jumpBtn.Size=_U(0,72,0,28);jumpBtn.Position=_U(1,-80,0.5,-14);jumpBtn[_BSP]=0;jumpBtn.Text="Jump Drop";jumpBtn.Font=_EGB;jumpBtn[_TSz]=10;jumpBtn[_ABC]=false;jumpBtn[_ZI]=5;local jc=_I(_UCR,jumpBtn);jc[_CRad]=_UD(0,9);local js=_I(_USK,jumpBtn);js.Thickness=1.5
setDropType=function(t)
_St.dropType=t;local standOn=(t=="Stand Drop");tw(standBtn,0.15,{BackgroundColor3=standOn and C.purple or C.void});standBtn[_TC3]=standOn and C.white or C.dim;tw(ss,0.15,{Color=standOn and C.purple or C.border});tw(jumpBtn,0.15,{BackgroundColor3=(not standOn)and C.purple or C.void});jumpBtn[_TC3]=(not standOn)and C.white or C.dim;tw(js,0.15,{Color=(not standOn)and C.purple or C.border})
end
_tc(standBtn,function()setDropType("Stand Drop")end)
_tc(jumpBtn,function()setDropType("Jump Drop")end)
end
gap("Move",3);div("Move");gap("Move",3);sect("Move","Auto L / R")
setAutoLeft,autoLeftKeyBtn=_mkt("Move","Auto L",Keys.autoLeft,false,
function(on)
_St.autoLeftEnabled=on
if on then
_VH_forceAimbotOff();_VH_forceDesyncOff();_St.autoRightEnabled=false;stopAutoRight();if _sbr and _sbr.autoRight then _sbr.autoRight.setOn(false)end;if setAutoRight then setAutoRight(false)end;startAutoLeft()
else
stopAutoLeft()
end
if _sbr and _sbr.autoLeft then _sbr.autoLeft.setOn(on)end
end,
function(k)Keys.autoLeft=k end)
setAutoRight,autoRightKeyBtn=_mkt("Move","Auto R",Keys.autoRight,false,
function(on)
_St.autoRightEnabled=on
if on then
_VH_forceAimbotOff();_VH_forceDesyncOff();_St.autoLeftEnabled=false;stopAutoLeft();if _sbr and _sbr.autoLeft then _sbr.autoLeft.setOn(false)end;if setAutoLeft then setAutoLeft(false)end;startAutoRight()
else
stopAutoRight()
end
if _sbr and _sbr.autoRight then _sbr.autoRight.setOn(on)end
end,
function(k)Keys.autoRight=k end)
do
local row=mkRow("Move",42);mkLbl(row,"Auto Play Mode",10,0,0,42,10,C.white,_EGB);local normalBtn=_I(_TB,row);normalBtn.Size=_U(0,72,0,28);normalBtn.Position=_U(1,-156,0.5,-14);normalBtn[_BSP]=0;normalBtn.Text="Normal";normalBtn.Font=_EGB;normalBtn[_TSz]=10;normalBtn[_ABC]=false;normalBtn[_ZI]=5;_I(_UCR,normalBtn)[_CRad]=_UD(0,9);local ns=_I(_USK,normalBtn);ns.Thickness=1.5;local fullBtn=_I(_TB,row)
fullBtn.Size=_U(0,72,0,28);fullBtn.Position=_U(1,-80,0.5,-14);fullBtn[_BSP]=0;fullBtn.Text="Full Auto";fullBtn.Font=_EGB;fullBtn[_TSz]=10;fullBtn[_ABC]=false;fullBtn[_ZI]=5;_I(_UCR,fullBtn)[_CRad]=_UD(0,9);local fs=_I(_USK,fullBtn);fs.Thickness=1.5
setAutoPlayModeUI=function(mode)
_St.autoPlayMode=mode;local normalOn=(mode=="normal");tw(normalBtn,0.15,{BackgroundColor3=normalOn and C.purple or C.void});normalBtn[_TC3]=normalOn and C.white or C.dim
tw(ns,0.15,{Color=normalOn and C.purple or C.border});tw(fullBtn,0.15,{BackgroundColor3=(not normalOn)and C.purple or C.void});fullBtn[_TC3]=(not normalOn)and C.white or C.dim;tw(fs,0.15,{Color=(not normalOn)and C.purple or C.border});if _St.autoLeftEnabled then stopAutoLeft();startAutoLeft() end;if _St.autoRightEnabled then stopAutoRight();startAutoRight() end
end
_tc(normalBtn,function()setAutoPlayModeUI("normal")end)
_tc(fullBtn,function()setAutoPlayModeUI("full")end) setAutoPlayModeUI(_St.autoPlayMode) end;gap("Move",3);div("Move");gap("Move",3)
sect("Move","Reset")
_tw();gap("Move",6);sect("Config","Interface")
guiHideKeyBtn=mkKeybind("Config","Hide GUI",Keys.guiHide,function(k)Keys.guiHide=k end)
local setSideToggle;local _setIntroToggle;_St.introEnabled=false
gap("Config",4);div("Config");gap("Config",4);sect("Config","Steal Mode")
do
local swRow=mkRow("Config",42);mkLbl(swRow,"Steal Mode",10,0,0.38,42,10,C.white,_EGB);local normBtn=_I(_TB,swRow);normBtn.Size=_U(0,50,0,28);normBtn.Position=_U(1,-230,0.5,-14);normBtn[_BSP]=0;normBtn.Text="Normal";normBtn.Font=_EGB;normBtn[_TSz]=8;normBtn[_ABC]=false;normBtn[_ZI]=5;_I(_UCR,normBtn)[_CRad]=_UD(0,9);local normS=_I(_USK,normBtn);normS.Thickness=1.5
local semiBtn=_I(_TB,swRow);semiBtn.Size=_U(0,44,0,28);semiBtn.Position=_U(1,-176,0.5,-14);semiBtn[_BSP]=0;semiBtn.Text="Semi";semiBtn.Font=_EGB;semiBtn[_TSz]=8;semiBtn[_ABC]=false;semiBtn[_ZI]=5;_I(_UCR,semiBtn)[_CRad]=_UD(0,9);local semiS=_I(_USK,semiBtn);semiS.Thickness=1.5
local normalV2Btn=_I(_TB,swRow);normalV2Btn.Size=_U(0,54,0,28);normalV2Btn.Position=_U(1,-128,0.5,-14);normalV2Btn[_BSP]=0;normalV2Btn.Text="Norm V2";normalV2Btn.Font=_EGB;normalV2Btn[_TSz]=8;normalV2Btn[_ABC]=false;normalV2Btn[_ZI]=5;_I(_UCR,normalV2Btn)[_CRad]=_UD(0,9);local normalV2S=_I(_USK,normalV2Btn);normalV2S.Thickness=1.5
local unpBtn=_I(_TB,swRow);unpBtn.Size=_U(0,54,0,28);unpBtn.Position=_U(1,-70,0.5,-14);unpBtn[_BSP]=0;unpBtn.Text="Unpatched";unpBtn.Font=_EGB;unpBtn[_TSz]=7;unpBtn[_ABC]=false;unpBtn[_ZI]=5;_I(_UCR,unpBtn)[_CRad]=_UD(0,9);local unpS=_I(_USK,unpBtn);unpS.Thickness=1.5;_St.semiVersion="v2";setSemiVersion=function(_)_St.semiVersion="v2"end;local radRow2=mkRow("Config",44);mkLbl(radRow2,"Radius",10,0,0,44,10,C.dim,_EGB);local radBtn=_I(_TB,radRow2);radBtn.Size=_U(0,100,0,30);radBtn.Position=_U(1,-108,0.5,-15)
radBtn[_BgC]=C.void;radBtn[_BSP]=0;radBtn.Text=tostring(Steal.StealRadius);radBtn[_TC3]=_C(255,100,100);radBtn.Font=_EGB;radBtn[_TSz]=13;_I(_UCR,radBtn)[_CRad]=_UD(0,10);_I(_USK,radBtn).Color=C.purple;stealRadBtn=radBtn;local typingRad=false
local function openRad()
if typingRad then return end;typingRad=true;local tb=_I("TextBox",radRow2);tb.Size=radBtn.Size;tb.Position=radBtn.Position;tb[_BgC]=C.void;tb[_BSP]=0;tb.Text=radBtn.Text;tb[_TC3]=C.purple;tb.Font=_EGBK;tb[_TSz]=13;tb.ClearTextOnFocus=false;_I(_UCR,tb)[_CRad]=_UD(0,10);_I(_USK,tb).Color=C.purple;tb:CaptureFocus()
tb.FocusLost:Connect(function()
local n=tonumber(tb.Text)
if n and n>=5 and n<=300 then
Steal.StealRadius=_mf(n);if _St.stealMode=="normal"or _St.stealMode=="normalv2"then Steal.NormalRadius=Steal.StealRadius
else Steal.SemiRadius=Steal.StealRadius end
radBtn.Text=tostring(Steal.StealRadius);Steal.cachedPrompts={};Steal.promptCacheTime=0;if _St.stealMode=="semi"then _G.AceStealRadii=_G.AceStealRadii or{Normal=62,Semi=9};_G.AceStealRadii.Semi=9;if _G.AceSemiAutoStealSetRadius then _G.AceSemiAutoStealSetRadius(9)end end
end
tb:Destroy();typingRad=false
end)
end
_tc(radBtn,openRad);local durRow2=mkRow("Config",44);mkLbl(durRow2,"Duration (s)",10,0,0,44,10,C.dim,_EGB);local durBtn=_I(_TB,durRow2)
durBtn.Size=_U(0,100,0,30);durBtn.Position=_U(1,-108,0.5,-15);durBtn[_BgC]=C.void;durBtn[_BSP]=0;durBtn.Text=tostring(Steal.StealDuration);durBtn[_TC3]=_C(255,100,100);durBtn.Font=_EGB;durBtn[_TSz]=13;_I(_UCR,durBtn)[_CRad]=_UD(0,10);_I(_USK,durBtn).Color=C.purple;stealDurBtn=durBtn;local typingDur=false
local function openDur()
if typingDur then return end;typingDur=true;local tb=_I("TextBox",durRow2);tb.Size=durBtn.Size;tb.Position=durBtn.Position;tb[_BgC]=C.void;tb[_BSP]=0;tb.Text=durBtn.Text;tb[_TC3]=C.purple;tb.Font=_EGBK;tb[_TSz]=13;tb.ClearTextOnFocus=false;_I(_UCR,tb)[_CRad]=_UD(0,10);_I(_USK,tb).Color=C.purple;tb:CaptureFocus()
tb.FocusLost:Connect(function()
local n=tonumber(tb.Text)
if n and n>=0.01 and n<=5 then
Steal.StealDuration=n;if _St.stealMode=="normal"or _St.stealMode=="normalv2"then Steal.NormalDuration=Steal.StealDuration
else Steal.SemiDuration=Steal.StealDuration end
durBtn.Text=tostring(Steal.StealDuration)
end
tb:Destroy();typingDur=false
end)
end
_tc(durBtn,openDur);refreshStealUI=function() if radBtn then radBtn.Text=tostring(Steal.StealRadius)end;if durBtn then durBtn.Text=tostring(Steal.StealDuration)end end
setStealModeUI=function(m,skipSaveCurrent)
if not skipSaveCurrent then
if _St.stealMode=="normal"or _St.stealMode=="normalv2"then
Steal.NormalRadius=Steal.StealRadius;Steal.NormalDuration=Steal.StealDuration
else
Steal.SemiRadius=Steal.StealRadius;Steal.SemiDuration=Steal.StealDuration
end
end
_St.stealMode=m
if m=="normal"or m=="normalv2"then
Steal.StealRadius=Steal.NormalRadius;Steal.StealDuration=Steal.NormalDuration
else
Steal.StealRadius=Steal.SemiRadius;Steal.StealDuration=Steal.SemiDuration
end
radBtn.Text=tostring(Steal.StealRadius);durBtn.Text=tostring(Steal.StealDuration)
local normOn=(m=="normal");local semiOn=(m=="semi");local normalV2On=(m=="normalv2");local unpOn=(m=="unpatched")
tw(normBtn,0.15,{BackgroundColor3=normOn and C.purple or C.void})
normBtn[_TC3]=normOn and C.white or C.dim;tw(normS,0.15,{Color=normOn and C.purple or C.border})
tw(semiBtn,0.15,{BackgroundColor3=semiOn and C.purple or C.void});semiBtn[_TC3]=semiOn and C.white or C.dim;tw(semiS,0.15,{Color=semiOn and C.purple or C.border})
tw(normalV2Btn,0.15,{BackgroundColor3=normalV2On and C.purple or C.void});normalV2Btn[_TC3]=normalV2On and C.white or C.dim;tw(normalV2S,0.15,{Color=normalV2On and C.purple or C.border})
tw(unpBtn,0.15,{BackgroundColor3=unpOn and C.purple or C.void});unpBtn[_TC3]=unpOn and C.white or C.dim;tw(unpS,0.15,{Color=unpOn and C.purple or C.border})
if Steal.AutoStealEnabled then stopAutoSteal();startAutoSteal()end
end
setStealModeUI(_St.stealMode,true)
_tc(normBtn,function()setStealModeUI("normal")end)
_tc(semiBtn,function()setStealModeUI("semi")end)
_tc(normalV2Btn,function()setStealModeUI("normalv2")end)
_tc(unpBtn,function()setStealModeUI("unpatched")end)
end
gap("Config",4);div("Config");gap("Config",4);sect("Config","FOV")
do
local modeRow=mkRow("Config",42);mkLbl(modeRow,"FOV",10,0,0,42,10,C.white,_EGB)
local normalModeBtn=_I(_TB,modeRow);normalModeBtn.Size=_U(0,62,0,28);normalModeBtn.Position=_U(1,-138,0.5,-14);normalModeBtn[_BSP]=0;normalModeBtn.Text="Normal";normalModeBtn.Font=_EGB;normalModeBtn[_TSz]=10;normalModeBtn[_ABC]=false;normalModeBtn[_ZI]=5;_I(_UCR,normalModeBtn)[_CRad]=_UD(0,9);local normalModeStroke=_I(_USK,normalModeBtn);normalModeStroke.Thickness=1.5
local stretchModeBtn=_I(_TB,modeRow);stretchModeBtn.Size=_U(0,62,0,28);stretchModeBtn.Position=_U(1,-70,0.5,-14);stretchModeBtn[_BSP]=0;stretchModeBtn.Text="Stretch";stretchModeBtn.Font=_EGB;stretchModeBtn[_TSz]=10;stretchModeBtn[_ABC]=false;stretchModeBtn[_ZI]=5;_I(_UCR,stretchModeBtn)[_CRad]=_UD(0,9);local stretchModeStroke=_I(_USK,stretchModeBtn);stretchModeStroke.Thickness=1.5

local STRETCH_CHOICES={"Normal",90,120};local stretchBtns={};local stretchStrokes={};local stretchRow=mkRow("Config",42);mkLbl(stretchRow,"Stretch FOV",10,0,0,42,10,C.white,_EGB);local STRETCH_W=40;local STRETCH_GAP=6
for i,choice in ipairs(STRETCH_CHOICES)do
local b=_I(_TB,stretchRow);b.Size=_U(0,STRETCH_W,0,28);local fromRight=(#STRETCH_CHOICES-i)*(STRETCH_W+STRETCH_GAP);b.Position=_U(1,-8-STRETCH_W-fromRight,0.5,-14);b[_BSP]=0;b.Text=(choice=="Normal")and"Norm"or tostring(choice);b.Font=_EGB;b[_TSz]=10;b[_ABC]=false;b[_ZI]=5;_I(_UCR,b)[_CRad]=_UD(0,9);local s=_I(_USK,b);s.Thickness=1.5;stretchBtns[i]=b;stretchStrokes[i]=s;_tc(b,function()setStretchFOV(choice)end)
end
setStretchFOVVisual=function(activeChoice)
for i,choice in ipairs(STRETCH_CHOICES)do local norm=choice=="Normal";local matches=norm and(activeChoice=="Normal"or activeChoice==NORMAL_STRETCH_FOV)or tonumber(activeChoice)==choice;tw(stretchBtns[i],0.15,{BackgroundColor3=matches and C.purple or C.void});stretchBtns[i][_TC3]=matches and C.white or C.dim;tw(stretchStrokes[i],0.15,{Color=matches and C.purple or C.border})end
end

local NORMAL_CHOICES={70,90,110,120};local normalBtns={};local normalStrokes={};local normalRow=mkRow("Config",42);mkLbl(normalRow,"Normal FOV",10,0,0,42,10,C.white,_EGB);local NORMAL_W=34;local NORMAL_GAP=3
for i,choice in ipairs(NORMAL_CHOICES)do
local b=_I(_TB,normalRow);b.Size=_U(0,NORMAL_W,0,28);local fromRight=(#NORMAL_CHOICES-i)*(NORMAL_W+NORMAL_GAP);b.Position=_U(1,-8-NORMAL_W-fromRight,0.5,-14);b[_BSP]=0;b.Text=tostring(choice);b.Font=_EGB;b[_TSz]=9;b[_ABC]=false;b[_ZI]=5;_I(_UCR,b)[_CRad]=_UD(0,9);local s=_I(_USK,b);s.Thickness=1.5;normalBtns[i]=b;normalStrokes[i]=s
_tc(b,function()_St.lockedFOV=choice;if not _St.stretchedResEnabled then pcall(function()workspace.CurrentCamera.FieldOfView=choice end)end;if fovBox then fovBox.Text=tostring(choice)end;if setNormalFOVVisual then setNormalFOVVisual(choice)end end)
end
setNormalFOVVisual=function(activeChoice)
for i,choice in ipairs(NORMAL_CHOICES)do local matches=tonumber(activeChoice)==choice;tw(normalBtns[i],0.15,{BackgroundColor3=matches and C.purple or C.void});normalBtns[i][_TC3]=matches and C.white or C.dim;tw(normalStrokes[i],0.15,{Color=matches and C.purple or C.border})end
end

setFOVControlModeUI=function(mode)
if mode~="stretch"then mode="normal"end;_St.fovControlMode=mode;local normalOn=mode=="normal";normalRow.Visible=normalOn;stretchRow.Visible=not normalOn
tw(normalModeBtn,0.15,{BackgroundColor3=normalOn and C.purple or C.void});normalModeBtn[_TC3]=normalOn and C.white or C.dim;tw(normalModeStroke,0.15,{Color=normalOn and C.purple or C.border})
tw(stretchModeBtn,0.15,{BackgroundColor3=(not normalOn)and C.purple or C.void});stretchModeBtn[_TC3]=(not normalOn)and C.white or C.dim;tw(stretchModeStroke,0.15,{Color=(not normalOn)and C.purple or C.border})
if normalOn then if disableStretchRez then disableStretchRez()end elseif enableStretchRez then enableStretchRez()end
end
_tc(normalModeBtn,function()setFOVControlModeUI("normal")end);_tc(stretchModeBtn,function()setFOVControlModeUI("stretch")end)
setStretchFOVVisual(_St.stretchFOV);setNormalFOVVisual(_St.lockedFOV);setFOVControlModeUI(_St.fovControlMode)
end
gap("Config",4);div("Config");gap("Config",4);local C_ORIG={purple=C.purple,dpurple=C.dpurple,lpurple=C.lpurple,on=C.on,stkBg=C.stkBg,stkBrd=C.stkBrd,stkAct=C.stkAct};local C_GRAY={purple=_C(155,155,155),dpurple=_C(100,100,100),lpurple=_C(195,195,195),on=_C(155,155,155),stkBg=_C(20,20,20),stkBrd=_C(60,60,60),stkAct=_C(120,120,120)}
local C_YELLOW={purple=_C(235,185,20),dpurple=_C(180,140,10),lpurple=_C(255,220,70),on=_C(235,185,20),stkBg=_C(18,15,4),stkBrd=_C(80,65,15),stkAct=_C(140,110,20)};local C_GREEN={purple=_C(50,195,80),dpurple=_C(30,145,55),lpurple=_C(100,230,125),on=_C(50,195,80),stkBg=_C(5,18,8),stkBrd=_C(20,70,30),stkAct=_C(30,120,50)}
local C_BLUE={purple=_C(235,35,55),dpurple=_C(145,5,20),lpurple=_C(255,100,115),on=_C(235,35,55),stkBg=_C(18,2,5),stkBrd=_C(110,10,25),stkAct=_C(185,20,40)};local C_BLACK={purple=_C(23,23,23),dpurple=_C(7,7,7),lpurple=_C(59,59,59),on=_C(23,23,23),stkBg=_C(5,5,5),stkBrd=_C(25,25,25),stkAct=_C(49,49,49)}
local C_PURPLE={purple=_C(165,75,235),dpurple=_C(110,40,180),lpurple=_C(210,140,255),on=_C(165,75,235),stkBg=_C(14,6,22),stkBrd=_C(65,28,95),stkAct=_C(120,50,175)};local C_BROWN={purple=_C(155,98,55),dpurple=_C(105,62,30),lpurple=_C(205,150,95),on=_C(155,98,55),stkBg=_C(18,10,5),stkBrd=_C(70,42,22),stkAct=_C(120,72,35)}
local C_PINK={purple=_C(235,85,165),dpurple=_C(180,45,120),lpurple=_C(255,145,205),on=_C(235,85,165),stkBg=_C(22,5,13),stkBrd=_C(90,25,60),stkAct=_C(165,45,105)};local setMonoTheme
do
local BG_CHOICES={
{id="original",img="rbxassetid://92955877858671"},
}
local bgThumbBtns={};local bgThumbStrokes={};local bgThumbStars={};local COL_COUNT=3;local THUMB_W,THUMB_H,THUMB_GAP=67,51,9;local ROW_COUNT=_mf((#BG_CHOICES+COL_COUNT-1)/COL_COUNT);local BG_CONTENT_H=ROW_COUNT*THUMB_H+(ROW_COUNT-1)*THUMB_GAP+10;local BG_POP_W,BG_POP_H=246,299;local bgPickerFrame=_I(_FR,gui)
bgPickerFrame.Name="VH_BgPicker";bgPickerFrame.AnchorPoint=Vector2.new(0.5,0.5);bgPickerFrame.Size=_U(0,BG_POP_W,0,BG_POP_H);bgPickerFrame.Position=_U(0.5,0,0.5,0);bgPickerFrame[_BgC]=_C(12,12,16);bgPickerFrame[_BgT]=0.04;bgPickerFrame[_BSP]=0;bgPickerFrame[_ZI]=50
bgPickerFrame.Visible=false;bgPickerFrame.Active=true;_I(_UCR,bgPickerFrame)[_CRad]=_UD(0,18);local _bpStroke=_I(_USK,bgPickerFrame);_bpStroke.Thickness=1.5;_bpStroke.Transparency=0.3;local _bpTitle=_I(_TL,bgPickerFrame);_bpTitle.Size=_U(1,-92,0,32);_bpTitle.Position=_U(0,16,0,6);_bpTitle[_BgT]=1;_bpTitle.Text="Change Background"
_bpTitle[_TC3]=C.white;_bpTitle.Font=_EGB;_bpTitle[_TSz]=15;_bpTitle[_TXAl]=_TXL;_bpTitle[_ZI]=51;local _bpLine=_I(_FR,bgPickerFrame);_bpLine.Size=_U(0,51,0,2);_bpLine.Position=_U(0,16,0,35)
_bpLine[_BSP]=0;_bpLine[_ZI]=51;_I(_UCR,_bpLine)[_CRad]=_UD(1,0);local _bpClose=_I(_TB,bgPickerFrame);_bpClose.Size=_U(0,67,0,28);_bpClose.Position=_U(1,-76,0,8);_bpClose[_BgC]=_C(22,6,6);_bpClose[_BSP]=0;_bpClose.Text="Close";_bpClose[_TC3]=C.white;_bpClose.Font=_EGB;_bpClose[_TSz]=13;_bpClose[_ABC]=false;_bpClose[_ZI]=51
_I(_UCR,_bpClose)[_CRad]=_UD(0,9);local _bpCloseStk=_I(_USK,_bpClose);_bpCloseStk.Thickness=1.5;local bgScroll=_I(_SCF,bgPickerFrame);bgScroll.Size=_U(1,-16,1,-52);bgScroll.Position=_U(0,7,0,44);bgScroll[_BgT]=1;bgScroll[_BSP]=0;bgScroll.Active=true;bgScroll.ScrollingEnabled=true;bgScroll.ScrollingDirection=Enum.ScrollingDirection.Y;bgScroll.ElasticBehavior=Enum.ElasticBehavior.Always;bgScroll.CanvasSize=_U(0,0,0,BG_CONTENT_H);bgScroll.ScrollBarThickness=8;bgScroll.ScrollBarImageColor3=C.purple;bgScroll.ScrollBarImageTransparency=0.05;bgScroll.VerticalScrollBarInset=Enum.ScrollBarInset.ScrollBar;bgScroll[_ZI]=51;local BG_GRID_W=COL_COUNT*THUMB_W+(COL_COUNT-1)*THUMB_GAP
local function refreshBgFavoriteLayout(resetScroll)
local ordered={};for i,opt in ipairs(BG_CHOICES)do if _St.bgFavorites[opt.id]then _ti(ordered,i)end end;for i,opt in ipairs(BG_CHOICES)do if not _St.bgFavorites[opt.id]then _ti(ordered,i)end end
for displayIndex,sourceIndex in ipairs(ordered)do local col=(displayIndex-1)%COL_COUNT;local row2=_mf((displayIndex-1)/COL_COUNT);local btn=bgThumbBtns[sourceIndex];if btn then btn.Position=_U(0.5,-BG_GRID_W/2+col*(THUMB_W+THUMB_GAP),0,row2*(THUMB_H+THUMB_GAP))end;local star=bgThumbStars[sourceIndex];if star then star[_TC3]=_St.bgFavorites[BG_CHOICES[sourceIndex].id]and _C(255,215,45)or _C(235,235,235)end end
if resetScroll then bgScroll.CanvasPosition=Vector2.new(0,0)end
end
_G._VH_refreshBgFavorites=refreshBgFavoriteLayout
for i,opt in ipairs(BG_CHOICES)do
local btn=_I(_IB,bgScroll);btn.Size=_U(0,THUMB_W,0,THUMB_H);btn.Image=opt.img;btn.ScaleType=Enum.ScaleType.Crop;btn[_BgC]=_C(0,0,0);btn[_BSP]=0;btn[_ABC]=false;btn[_ZI]=52;_I(_UCR,btn)[_CRad]=_UD(0,8);local s=_I(_USK,btn);s.Thickness=2;s.Color=C.border;bgThumbBtns[i]=btn;bgThumbStrokes[i]=s
local star=_I(_TB,btn);star.Name="FavoriteStar";star.AnchorPoint=Vector2.new(1,1);star.Size=_U(0,28,0,28);star.Position=_U(1,-3,1,-3);star[_BgC]=_C(0,0,0);star[_BgT]=0.22;star[_BSP]=0;star.Text="★";star[_TC3]=_C(235,235,235);star.Font=_EGBK;star[_TSz]=21;star[_ABC]=false;star[_ZI]=54;_I(_UCR,star)[_CRad]=_UD(1,0);local starStroke=_I(_USK,star);starStroke.Color=_C(0,0,0);starStroke.Thickness=1.5;starStroke.Transparency=0.15;bgThumbStars[i]=star
star.Activated:Connect(function()if _St.bgFavorites[opt.id]then _St.bgFavorites[opt.id]=nil else _St.bgFavorites[opt.id]=true end;refreshBgFavoriteLayout(true);if _scfg then _scfg(true)end end)
btn.Activated:Connect(function()
_St.activeBgImg=opt.id;if setBgImgVisual then setBgImgVisual(opt.id)end;_scfg()
end)
end
refreshBgFavoriteLayout(false)
local _bpAnimating=false
local function openBgPicker()
if _bpAnimating then return end;_bpAnimating=true;bgPickerFrame.Size=_U(0,BG_POP_W*0.82,0,BG_POP_H*0.82);bgPickerFrame[_BgT]=1;bgPickerFrame.Visible=true;_TS:Create(bgPickerFrame,_TI(0.26,_ESB,_EDO),{Size=_U(0,BG_POP_W,0,BG_POP_H)}):Play();_TS:Create(bgPickerFrame,_TI(0.18),{BackgroundTransparency=0.04}):Play()
task.delay(0.28,function()_bpAnimating=false end)
end
local function closeBgPicker()
if _bpAnimating then return end;_bpAnimating=true;_TS:Create(bgPickerFrame,_TI(0.16),{Size=_U(0,BG_POP_W*0.82,0,BG_POP_H*0.82),BackgroundTransparency=1}):Play()
task.delay(0.16,function()
bgPickerFrame.Visible=false;bgPickerFrame.Size=_U(0,BG_POP_W,0,BG_POP_H);bgPickerFrame[_BgT]=0.04;_bpAnimating=false
end)
end
_tc(_bpClose,closeBgPicker);_G._VH_openBgPicker=openBgPicker;local function _bpSetThemeColor(col) _bpStroke.Color=col;_bpLine[_BgC]=col;_bpCloseStk.Color=col;bgScroll.ScrollBarImageColor3=col end;_G._VH_bgPickerSetTheme=_bpSetThemeColor;_bpSetThemeColor(C.purple);local _curP={
purple=C_ORIG.purple,
dpurple=C_ORIG.dpurple,
lpurple=C_ORIG.lpurple,
on=C_ORIG.on,
stkBg=C_ORIG.stkBg,
stkBrd=C_ORIG.stkBrd,
stkAct=C_ORIG.stkAct,
}
local function _refreshTabs()
if not tabBtns then return end;for n,btn in pairs(tabBtns)do local isActive=pages and(pages[n]==activePage);btn[_BgC]=C.void;btn[_BgT]=0;btn[_TC3]=isActive and C.white or C.dim;local st=btn:FindFirstChildOfClass(_USK);if st then st.Color=C.border;st.Transparency=isActive and 0.06 or 0.48;st.Thickness=isActive and 1.5 or 1.15 end end
end
local _appliedMonoTheme="original";local _themeBindings=setmetatable({},{__mode="k"})
setMonoTheme=function(themeId)
if themeId==true then themeId="vampire"
elseif themeId==false then themeId="original"end
if themeId==_appliedMonoTheme then return end
local isGreen=(themeId=="forest"or themeId=="jungle"or themeId=="16948826915"or themeId=="102609114992392");local isBlue=(themeId=="ocean"or themeId=="79809183056960");local isBlack=(themeId=="79455822331118"or themeId=="8180153808"or themeId=="11761613059");local isGray=(themeId=="vampire"or themeId=="139546609567893");local isYellow=(themeId=="golden"or themeId=="132372803152269");local isPurple=(themeId=="123540425987418"or themeId=="122195659108931");local isBrown=(themeId=="6457947928");local isPink=(themeId=="14430330747"or themeId=="17256388271");local palette=isGray and C_GRAY or isYellow and C_YELLOW or isGreen and C_GREEN or isBlue and C_BLUE or isBlack and C_BLACK or isPurple and C_PURPLE or isBrown and C_BROWN or isPink and C_PINK or C_ORIG
local gradCol=palette.purple;local titleCol=isGray and _C(180,180,180)or palette.purple
local speedCol=isGray and _C(160,160,160)or palette.lpurple;local newP={
purple=palette.purple,
dpurple=palette.dpurple,
lpurple=palette.lpurple,
on=palette.on,
stkBg=palette.stkBg,
stkBrd=palette.stkBrd,
stkAct=palette.stkAct,
}
local wasBlack=(_appliedMonoTheme=="79455822331118"or _appliedMonoTheme=="8180153808"or _appliedMonoTheme=="11761613059");local matchTolerance=wasBlack and 0.001 or 0.05
local function _close(a,b)
return _ma(a.R-b.R)<matchTolerance and _ma(a.G-b.G)<matchTolerance and _ma(a.B-b.B)<matchTolerance
end
local function _colorKey(c)
for k,oc in pairs(_curP)do if _close(c,oc)then return k end end
return nil
end
local _themeObjects=gui:GetDescendants()
for _,obj in ipairs(_themeObjects)do
local binding=_themeBindings[obj]
local isStealBarThemeObject=pbFrame and(obj==pbFrame or obj:IsDescendantOf(pbFrame))
if isStealBarThemeObject then
_themeBindings[obj]=nil
elseif obj:IsA("UIGradient")then
if binding and binding.gradient then pcall(function()obj.Color=ColorSequence.new(gradCol)end)
else local ok,cs=pcall(function()return obj.Color end);if ok then for _,kp in ipairs(cs.Keypoints)do if _colorKey(kp.Value)then binding={gradient=true};_themeBindings[obj]=binding;pcall(function()obj.Color=ColorSequence.new(gradCol)end);break end end end end
else
binding=binding or{};for _,p in ipairs({"BackgroundColor3","TextColor3","Color","ImageColor3","ScrollBarImageColor3"})do local key=binding[p];if not key then local ok2,col=pcall(function()return obj[p]end);if ok2 and typeof(col)=="Color3"then key=_colorKey(col);if key then binding[p]=key end end end;if key then pcall(function()obj[p]=newP[key]end)end end;if next(binding)then _themeBindings[obj]=binding end
end
end
for k,v in pairs(palette)do C[k]=v end;_curP=newP;_appliedMonoTheme=themeId;if applyBillboardTheme then applyBillboardTheme()end;_refreshTabs();_St.sideButtonLook="black";if applySideButtonLook then applySideButtonLook(true)end
pcall(function()
for _,obj in ipairs(_themeObjects)do if obj:IsA(_SCF)then obj.ScrollBarImageColor3=C.purple end end
end)
pcall(function()
for _,player in ipairs(_PL:GetPlayers())do if player~=LP and player.Character then local hl=player.Character:FindFirstChild("VampireHighlight");if hl then hl.FillColor=C.purple;hl.OutlineColor=C.purple end;local head=player.Character:FindFirstChild("Head");local profile=head and head:FindFirstChild("CrimsonProfileESP");local profileStroke=profile and profile:FindFirstChild("CrimsonProfileStroke",true);if profileStroke then profileStroke.Color=C.purple end end end
end)
_themeObjects=nil
end
setBgImgVisual=function(activeId)
activeId="original";if girlImg then girlImg.Image="rbxassetid://92955877858671"end;_St.activeBgImg=activeId;if setMonoTheme then setMonoTheme(activeId)end
end
if bgPickerFrame then bgPickerFrame:Destroy();bgPickerFrame=nil end;bgThumbBtns={};bgThumbStrokes={};bgThumbStars={};_G._VH_openBgPicker=nil;_G._VH_bgPickerSetTheme=nil;_G._VH_refreshBgFavorites=function()end
end
gap("Custom",6);div("Custom");gap("Custom",6);sect("Custom","Sizes")
do
local hdrRow=mkRow("Custom",42);mkLbl(hdrRow,"GUI Scale",10,0,0.6,42,10,C.white,_EGB);local hdrVal=_I(_TL,hdrRow);hdrVal.Size=_U(0,50,0,28);hdrVal.Position=_U(1,-112,0.5,-14);hdrVal[_BgT]=1;hdrVal.Text=string.format("%.2f",_St.guiScale);hdrVal[_TC3]=C.purple;hdrVal.Font=_EGBK;hdrVal[_TSz]=13;hdrVal[_ZI]=5;hdrVal[_TXAl]=_TXR
local arrow=_I(_TB,hdrRow);arrow.Size=_U(0,40,0,40);arrow.Position=_U(1,-48,0.5,-20);arrow[_BgC]=C.void;arrow[_BSP]=0;arrow.Text=_ARROW_CLOSED;arrow[_TC3]=C.lpurple;arrow.Font=_EGBK;arrow[_TSz]=18;arrow[_ABC]=false;arrow[_ZI]=5;_I(_UCR,arrow)[_CRad]=_UD(0,10);local arrowStk=_I(_USK,arrow);arrowStk.Color=C.border;arrowStk.Thickness=1.5;local ctrlRow=mkRow("Custom",42)
ctrlRow.Visible=false;local minusBtn=_I(_TB,ctrlRow);minusBtn.Size=_U(0,28,0,28);minusBtn.Position=_U(1,-118,0.5,-14);minusBtn[_BgC]=C.void;minusBtn[_BSP]=0;minusBtn.Text="-";minusBtn[_TC3]=C.lpurple;minusBtn.Font=_EGBK;minusBtn[_TSz]=16;minusBtn[_ZI]=5;_I(_UCR,minusBtn)[_CRad]=_UD(0,8);_I(_USK,minusBtn).Color=C.border;local _cv=_I(_TL,ctrlRow)
_cv.Size=_U(0,42,0,28);_cv.Position=_U(1,-86,0.5,-14);_cv[_BgC]=C.void;_cv[_BSP]=0;_cv.Text=string.format("%.2f",_St.guiScale);_cv[_TC3]=C.purple;_cv.Font=_EGBK;_cv[_TSz]=13;_cv[_ZI]=5;_I(_UCR,_cv)[_CRad]=_UD(0,8);_I(_USK,_cv).Color=C.border;local _pb=_I(_TB,ctrlRow);_pb.Size=_U(0,28,0,28);_pb.Position=_U(1,-40,0.5,-14)
_pb[_BgC]=C.void;_pb[_BSP]=0;_pb.Text="+";_pb[_TC3]=C.lpurple;_pb.Font=_EGBK;_pb[_TSz]=16;_pb[_ZI]=5;_I(_UCR,_pb)[_CRad]=_UD(0,8);_I(_USK,_pb).Color=C.border;local expanded_gs=false
local function applyGUIScale() _St.guiScale=_mc(_St.guiScale,0.5,1.5);uiScale.Scale=_St.guiScale;_cv.Text=string.format("%.2f",_St.guiScale);hdrVal.Text=string.format("%.2f",_St.guiScale) end;local clk=_I(_TB,hdrRow);clk.Size=_U(1,0,1,0);clk[_BgT]=1;clk.Text="";clk[_ZI]=6
_tc(clk,function()
expanded_gs=not expanded_gs;arrow.Text=expanded_gs and _ARROW_OPEN or _ARROW_CLOSED;ctrlRow.Visible=expanded_gs
end)
_tc(minusBtn,function()_St.guiScale=_mc(_St.guiScale-0.05,0.5,1.5);applyGUIScale()end)
_tc(_pb,function()_St.guiScale=_mc(_St.guiScale+0.05,0.5,1.5);applyGUIScale()end)
_G._applyGUIScaleLabel=function() _cv.Text=string.format("%.2f",_St.guiScale);hdrVal.Text=string.format("%.2f",_St.guiScale) end;_G._applyGUIScale=applyGUIScale
end
local _pbsh
do
local hdrRow=mkRow("Custom",42);_pbsh=hdrRow;mkLbl(hdrRow,"Progress Bar Size",10,0,0.6,42,10,C.white,_EGB);local minusBtn=_I(_TB,hdrRow);minusBtn.Size=_U(0,28,0,28);minusBtn.Position=_U(1,-118,0.5,-14);minusBtn[_BgC]=C.void;minusBtn[_BSP]=0;minusBtn.Text="-";minusBtn[_TC3]=C.lpurple;minusBtn.Font=_EGBK;minusBtn[_TSz]=16;minusBtn[_ZI]=5
_I(_UCR,minusBtn)[_CRad]=_UD(0,8);_I(_USK,minusBtn).Color=C.border;local _cv=_I(_TL,hdrRow);_cv.Size=_U(0,42,0,28);_cv.Position=_U(1,-86,0.5,-14);_cv[_BgC]=C.void;_cv[_BSP]=0;_cv.Text=string.format("%.2f",_St.progressBarSize);_cv[_TC3]=C.purple;_cv.Font=_EGBK;_cv[_TSz]=13;_cv[_ZI]=5;_I(_UCR,_cv)[_CRad]=_UD(0,8)
_I(_USK,_cv).Color=C.border;local _pb=_I(_TB,hdrRow);_pb.Size=_U(0,28,0,28);_pb.Position=_U(1,-40,0.5,-14);_pb[_BgC]=C.void;_pb[_BSP]=0;_pb.Text="+";_pb[_TC3]=C.lpurple;_pb.Font=_EGBK;_pb[_TSz]=16;_pb[_ZI]=5;_I(_UCR,_pb)[_CRad]=_UD(0,8);_I(_USK,_pb).Color=C.border
local function applyProgressBarSize() _St.progressBarSize=_mc(_St.progressBarSize,0.6,1.4);_cv.Text=string.format("%.2f",_St.progressBarSize);_apbl() end
_tc(minusBtn,function()_St.progressBarSize=_mc(_St.progressBarSize-0.05,0.6,1.4);applyProgressBarSize()end)
_tc(_pb,function()_St.progressBarSize=_mc(_St.progressBarSize+0.05,0.6,1.4);applyProgressBarSize()end) _G._applyProgressBarSize=applyProgressBarSize end
local _sbsh
do
local hdrRow=mkRow("Custom",42);_sbsh=hdrRow;mkLbl(hdrRow,"Side Button Scale",10,0,0.6,42,10,C.white,_EGB);local minusBtn=_I(_TB,hdrRow)
minusBtn.Size=_U(0,28,0,28);minusBtn.Position=_U(1,-118,0.5,-14);minusBtn[_BgC]=C.void;minusBtn[_BSP]=0;minusBtn.Text="-";minusBtn[_TC3]=C.lpurple;minusBtn.Font=_EGBK;minusBtn[_TSz]=16;minusBtn[_ZI]=5;_I(_UCR,minusBtn)[_CRad]=_UD(0,8)
_I(_USK,minusBtn).Color=C.border;local _cv=_I(_TL,hdrRow);_cv.Size=_U(0,42,0,28);_cv.Position=_U(1,-86,0.5,-14);_cv[_BgC]=C.void;_cv[_BSP]=0;_cv.Text=string.format("%.2f",_St.sideButtonScale);_cv[_TC3]=C.purple;_cv.Font=_EGBK;_cv[_TSz]=13;_cv[_ZI]=5;_I(_UCR,_cv)[_CRad]=_UD(0,8);_I(_USK,_cv).Color=C.border
local _pb=_I(_TB,hdrRow);_pb.Size=_U(0,28,0,28);_pb.Position=_U(1,-40,0.5,-14);_pb[_BgC]=C.void;_pb[_BSP]=0;_pb.Text="+";_pb[_TC3]=C.lpurple;_pb.Font=_EGBK;_pb[_TSz]=16;_pb[_ZI]=5;_I(_UCR,_pb)[_CRad]=_UD(0,8);_I(_USK,_pb).Color=C.border
local function _asbs()
_St.sideButtonScale=_mc(_St.sideButtonScale,0.5,1.5);_cv.Text=string.format("%.2f",_St.sideButtonScale);if not SIDE_DEFS then return end;local hasCustom=_St.sideButtonPositions and next(_St.sideButtonPositions)~=nil
for i,def in ipairs(SIDE_DEFS)do
local ref=_sbr[def.key];if ref and ref.frame then local btn=ref.frame;applySideButtonSize(def.key);btn[_TSz]=def.wide and(14*_St.sideButtonScale)or(11*_St.sideButtonScale);if not hasCustom then btn.Position=sideDefaultPos(i) end end
end
end
_tc(minusBtn,function()
_St.sideButtonScale=_mc(_St.sideButtonScale-0.05,0.5,1.5);_asbs()
end)
_tc(_pb,function()
_St.sideButtonScale=_mc(_St.sideButtonScale+0.05,0.5,1.5);_asbs()
end)
_G._applySideButtonScale=_asbs
end
gap("Custom",2);div("Custom");gap("Custom",2);sect("Custom","Sky Colors")
do
local _SKY_OPTS={
{id="default",label="Def"},
{id="crimson",label="Crimson"},
{id="blue",label="Blue"},
{id="night",label="Night"},
{id="day",label="Day"},
}
local _skyLabels={default="Def",crimson="Crimson",blue="Blue",night="Night",day="Day"};local hdrRow=mkRow("Custom",42);mkLbl(hdrRow,"Sky Mode",10,0,0.6,42,10,C.white,_EGB);local hdrVal=_I(_TL,hdrRow);hdrVal.Size=_U(0,64,0,28);hdrVal.Position=_U(1,-126,0.5,-14);hdrVal[_BgT]=1;hdrVal.Text=_skyLabels[_St.activeSky]or"Def";hdrVal[_TC3]=C.purple;hdrVal.Font=_EGBK
hdrVal[_TSz]=12;hdrVal[_ZI]=5;hdrVal[_TXAl]=_TXR;local arrow=_I(_TB,hdrRow);arrow.Size=_U(0,40,0,40);arrow.Position=_U(1,-48,0.5,-20);arrow[_BgC]=C.void;arrow[_BSP]=0;arrow.Text=_ARROW_CLOSED;arrow[_TC3]=C.lpurple;arrow.Font=_EGBK;arrow[_TSz]=18;arrow[_ABC]=false;arrow[_ZI]=5
_I(_UCR,arrow)[_CRad]=_UD(0,10);local arrowStk=_I(_USK,arrow);arrowStk.Color=C.border;arrowStk.Thickness=1.5;local ctrlRow=mkRow("Custom",42);ctrlRow.Visible=false;local SKY_BTN_W=42;local SKY_BTN_GAP=3;local _custSkyBtns={};local _custSkyStrokes={}
for i,opt in ipairs(_SKY_OPTS)do
local b=_I(_TB,ctrlRow);b.Size=_U(0,SKY_BTN_W,0,28);local fromRight=(#_SKY_OPTS-i)*(SKY_BTN_W+SKY_BTN_GAP);b.Position=_U(1,-8-SKY_BTN_W-fromRight,0.5,-14);b[_BSP]=0;b.Text=opt.label;b.Font=_EGB;b[_TSz]=9;b[_ABC]=false;b[_ZI]=5;_I(_UCR,b)[_CRad]=_UD(0,9);local s=_I(_USK,b);s.Thickness=1.5;_custSkyBtns[i]=b;_custSkyStrokes[i]=s
_tc(b,function()applySky(opt.id)end)
end
local _prevSkyVisual=_ssv
_ssv=function(activeId)
if _prevSkyVisual then _prevSkyVisual(activeId)end;if activeId==nil then activeId="default"end;hdrVal.Text=_skyLabels[activeId]or"Def";for i,opt in ipairs(_SKY_OPTS)do local matches=(opt.id==activeId);tw(_custSkyBtns[i],0.15,{BackgroundColor3=matches and C.purple or C.void});_custSkyBtns[i][_TC3]=matches and C.white or C.dim;tw(_custSkyStrokes[i],0.15,{Color=matches and C.purple or C.border}) end
end
local expanded_sky=false;local clk=_I(_TB,hdrRow);clk.Size=_U(1,0,1,0);clk[_BgT]=1;clk.Text="";clk[_ZI]=6
_tc(clk,function()
expanded_sky=not expanded_sky;arrow.Text=expanded_sky and _ARROW_OPEN or _ARROW_CLOSED;ctrlRow.Visible=expanded_sky
end)
_ssv(_St.activeSky)
end
_tw();gap("Custom",2);div("Custom");gap("Custom",2);sect("Custom","Avatar Items")
setKorbloxToggle=_mkt("Custom","Korblox",nil,false,function(on)_St.korbloxEnabled=on;applyKorbloxToChar(LP.Character,on)end)
setHeadlessToggle=_mkt("Custom","Headless",nil,false,function(on)_St.headlessEnabled=on;applyHeadlessToChar(LP.Character,on)end)
_tw();gap("Custom",2);div("Custom");gap("Custom",2);sect("Custom","Safe Mode")
do
local hdrRow=mkRow("Custom",42);mkLbl(hdrRow,"Safe Mode",10,0,0.7,42,10,C.white,_EGB);local arrow=_I(_TB,hdrRow);arrow.Size=_U(0,40,0,40);arrow.Position=_U(1,-48,0.5,-20)
arrow[_BgC]=C.void;arrow[_BSP]=0;arrow.Text=_ARROW_CLOSED;arrow[_TC3]=C.lpurple;arrow.Font=_EGBK;arrow[_TSz]=18;arrow[_ABC]=false;arrow[_ZI]=5;_I(_UCR,arrow)[_CRad]=_UD(0,10);local arrowStroke=_I(_USK,arrow);arrowStroke.Color=C.border;arrowStroke.Thickness=1.5;local smRow,dbRow
setSafeMode,_,smRow=_mkt("Custom","Safe Mode",nil,_St.safeModeEnabled,function(on)
_St.safeModeEnabled=on;if on then _St.dropBrainrotMode=false;if setDropBrainrotMode then setDropBrainrotMode(false)end end
end)
setDropBrainrotMode,_,dbRow=_mkt("Custom","Drop Brainrot",nil,_St.dropBrainrotMode,function(on)
_St.dropBrainrotMode=on;if on then _St.safeModeEnabled=false;if setSafeMode then setSafeMode(false)end end
end)
smRow.LayoutOrder=nextLO("Custom");dbRow.LayoutOrder=nextLO("Custom");smRow.Visible=false;dbRow.Visible=false;local expanded=false
local function refreshSafeMode() smRow.Visible=expanded;dbRow.Visible=expanded end;refreshSafeMode();local clk=_I(_TB,hdrRow);clk.Size=_Us(1,1);clk[_BgT]=1;clk.Text="";clk[_ZI]=6
_tc(clk,function()expanded=not expanded;arrow.Text=expanded and _ARROW_OPEN or _ARROW_CLOSED;refreshSafeMode()end)
end
_tw();gap("Custom",2);gap("Custom",2);div("Custom");gap("Custom",2);sect("Custom","Mobile Buttons");_St.sideButtonType="square";_St.sideButtonLook="black";applySideButtonType();local setSideToggle;local sideButtonsRow
setSideToggle,_,sideButtonsRow=_mkt("Custom","Side Buttons",nil,true,function(on)
if type(setSideVisible)=="function"then setSideVisible(on)end
end)
local dragRow=mkRow("Custom",42);mkLbl(dragRow,"Drag",10,0,0,42,10,C.white,_EGB)
local dragOneBtn=_I(_TB,dragRow);dragOneBtn.Size=_U(0,62,0,28);dragOneBtn.Position=_U(1,-138,0.5,-14);dragOneBtn[_BSP]=0;dragOneBtn.Text="One";dragOneBtn.Font=_EGB;dragOneBtn[_TSz]=10;dragOneBtn[_ABC]=false;dragOneBtn[_ZI]=5;_I(_UCR,dragOneBtn)[_CRad]=_UD(0,9);local dragOneStroke=_I(_USK,dragOneBtn);dragOneStroke.Thickness=1.5
local dragAllBtn=_I(_TB,dragRow);dragAllBtn.Size=_U(0,62,0,28);dragAllBtn.Position=_U(1,-70,0.5,-14);dragAllBtn[_BSP]=0;dragAllBtn.Text="All";dragAllBtn.Font=_EGB;dragAllBtn[_TSz]=10;dragAllBtn[_ABC]=false;dragAllBtn[_ZI]=5;_I(_UCR,dragAllBtn)[_CRad]=_UD(0,9);local dragAllStroke=_I(_USK,dragAllBtn);dragAllStroke.Thickness=1.5
setSideButtonDragModeUI=function(mode)
if mode~="all"then mode="one"end;_St.sideButtonDragMode=mode;local oneOn=mode=="one"
tw(dragOneBtn,0.12,{BackgroundColor3=oneOn and C.purple or C.void});dragOneBtn[_TC3]=oneOn and C.white or C.dim;tw(dragOneStroke,0.12,{Color=oneOn and C.purple or C.border})
tw(dragAllBtn,0.12,{BackgroundColor3=(not oneOn)and C.purple or C.void});dragAllBtn[_TC3]=(not oneOn)and C.white or C.dim;tw(dragAllStroke,0.12,{Color=(not oneOn)and C.purple or C.border})
end
_tc(dragOneBtn,function()setSideButtonDragModeUI("one")end);_tc(dragAllBtn,function()setSideButtonDragModeUI("all")end);setSideButtonDragModeUI(_St.sideButtonDragMode)
if _sbsh then _sbsh.LayoutOrder=nextLO("Custom")end
mkBtn("Custom","Reset Button Positions",function()
for i,def in ipairs(SIDE_DEFS)do if _sbr[def.key]and _sbr[def.key].frame then _sbr[def.key].frame.Position=sideDefaultPos(i) end end;_St.sideButtonPositions={};_scfg()
end)
setLockButtons,_=_mkt("Custom","Lock Buttons",nil,false,function(on)
_St.sideButtonsLocked=on
end)
gap("Custom",4)
do
local _MOBILE_OPTS={
{key="autoLeft",label="Auto L"},
{key="autoRight",label="Auto R"},
{key="aimbot",label="Bat Aimbot"},
{key="lagger",label="Lagger Speed"},
{key="laggerCarry",label="Lagger Carry"},
{key="drop",label="Drop"},
{key="carrySpeed",label="Carry Speed"},
{key="tpDown",label="TP Down"},
}
local _sideVis={};local _mbToggleRows={};local hdrRow=mkRow("Custom",42);mkLbl(hdrRow,"Choose Mobile Buttons",10,0,0.75,42,10,C.white,_EGB)
local arrow=_I(_TB,hdrRow);arrow.Size=_U(0,40,0,40);arrow.Position=_U(1,-48,0.5,-20);arrow[_BgC]=C.void;arrow[_BSP]=0;arrow.Text=_ARROW_CLOSED;arrow[_TC3]=C.lpurple;arrow.Font=_EGBK;arrow[_TSz]=18;arrow[_ABC]=false;arrow[_ZI]=5;_I(_UCR,arrow)[_CRad]=_UD(0,10);local arrowStk=_I(_USK,arrow);arrowStk.Color=C.border;arrowStk.Thickness=1.5;if not _G._VH_mbSetVis then _G._VH_mbSetVis={}end
for i,opt in ipairs(_MOBILE_OPTS)do
local _isHidden=false;for _,hk in ipairs(_St.hiddenSideButtons or{})do if hk==opt.key then _isHidden=true;break end end;_sideVis[opt.key]=not _isHidden;local trow=mkRow("Custom",36);trow.Visible=false;_mbToggleRows[i]=trow;mkLbl(trow,opt.label,12,0,0.6,36,9,C.white,_EGN);local pill=_I(_TB,trow)
pill.Size=_U(0,66,0,24);pill.Position=_U(1,-76,0.5,-12);local _initOn=not _isHidden;pill[_BgC]=_initOn and C.purple or C.void;pill[_BSP]=0;pill.Text=_initOn and"ON"or"OFF"
pill[_TC3]=_initOn and C.white or C.dim;pill.Font=_EGB;pill[_TSz]=11;pill[_ABC]=false;pill[_ZI]=5;_I(_UCR,pill)[_CRad]=_UD(0,8);local pillStk=_I(_USK,pill);pillStk.Thickness=1.5;pillStk.Color=_initOn and C.purple or C.border;local _key=opt.key
local function _setPillOn(on)
_sideVis[_key]=on;local _hid=_St.hiddenSideButtons or{};local _found=false;for j,k in ipairs(_hid)do if k==_key then _found=j;break end end;if on and _found then _tr(_hid,_found)
elseif not on and not _found then _ti(_hid,_key)end
_St.hiddenSideButtons=_hid;tw(pill,0.12,{BackgroundColor3=on and C.purple or C.void});pill[_TC3]=on and C.white or C.dim;tw(pillStk,0.12,{Color=on and C.purple or C.border});pill.Text=on and"ON"or"OFF";if _sbr[_key]and _sbr[_key].frame then _sbr[_key].frame.Visible=on end
end
_G._VH_mbSetVis[_key]=_setPillOn
_tc(pill,function()_setPillOn(not _sideVis[_key])end)
end
local expanded_mb=false;local clk=_I(_TB,hdrRow);clk.Size=_U(1,0,1,0);clk[_BgT]=1;clk.Text="";clk[_ZI]=6
_tc(clk,function()
expanded_mb=not expanded_mb;arrow.Text=expanded_mb and _ARROW_OPEN or _ARROW_CLOSED;for _,r in ipairs(_mbToggleRows)do r.Visible=expanded_mb end
end)
end
gap("Custom",2)
do
local _RESIZE_OPTS={
{key="autoLeft",label="Auto L"},
{key="autoRight",label="Auto R"},
{key="aimbot",label="Bat Aimbot"},
{key="lagger",label="Lagger Speed"},
{key="laggerCarry",label="Lagger Carry"},
{key="drop",label="Drop"},
{key="carrySpeed",label="Carry Speed"},
{key="tpDown",label="TP Down"},
}
local expandedResize=false;local selectedKey=nil;local selectorRows={};local selectorButtons={};local selectorStrokes={};local hdrRow=mkRow("Custom",42);mkLbl(hdrRow,"Resize Mobile Buttons",10,0,0.72,42,10,C.white,_EGB);local arrow=_I(_TB,hdrRow)
arrow.Size=_U(0,40,0,40);arrow.Position=_U(1,-48,0.5,-20);arrow[_BgC]=C.void;arrow[_BSP]=0;arrow.Text=_ARROW_CLOSED;arrow[_TC3]=C.lpurple;arrow.Font=_EGBK;arrow[_TSz]=18;arrow[_ABC]=false;arrow[_ZI]=5;_I(_UCR,arrow)[_CRad]=_UD(0,10);local arrowStroke=_I(_USK,arrow);arrowStroke.Color=C.border;arrowStroke.Thickness=1.5;local selectButton
for i,opt in ipairs(_RESIZE_OPTS)do
local row,rowStroke=mkRow("Custom",36);row.Visible=false;selectorRows[i]=row;selectorStrokes[i]=rowStroke;local button=_I(_TB,row);button.Size=_Us(1,1);button[_BgT]=1;button[_BSP]=0;button.Text=opt.label;button[_TC3]=C.white;button.Font=_EGB;button[_TSz]=10;button[_TXAl]=_TXL;button[_ABC]=false;button[_ZI]=5;local inset=_I("UIPadding",button);inset.PaddingLeft=_UD(0,12);selectorButtons[i]=button
_tc(button,function()selectButton(opt)end)
end
local detailRow=mkRow("Custom",42);detailRow.Visible=false;local detailLabel=mkLbl(detailRow,"Select a mobile button above",10,0,0.8,42,10,C.lpurple,_EGB)
local function makeSizeSlider(row,label,minimum,maximum,onChanged)
mkLbl(row,label,10,0,0.25,42,10,C.white,_EGB);local valueLabel=_I(_TL,row);valueLabel.Size=_U(0,48,0,28);valueLabel.Position=_U(1,-56,0.5,-14);valueLabel[_BgT]=1;valueLabel[_TC3]=C.purple;valueLabel.Font=_EGBK;valueLabel[_TSz]=10;valueLabel[_TXAl]=_TXR;valueLabel[_ZI]=5;local track=_I(_FR,row);track.Size=_U(0,118,0,6);track.Position=_U(1,-182,0.5,-3)
track[_BgC]=C.void;track[_BSP]=0;track[_ZI]=5;_I(_UCR,track)[_CRad]=_UD(1,0);local trackStroke=_I(_USK,track);trackStroke.Color=C.border;trackStroke.Thickness=1;local fill=_I(_FR,track);fill.Size=_U(0,0,1,0);fill[_BgC]=C.purple;fill[_BSP]=0;fill[_ZI]=6;_I(_UCR,fill)[_CRad]=_UD(1,0);local knob=_I(_FR,track)
knob.Size=_U(0,14,0,14);knob.Position=_U(0,-7,0.5,-7);knob[_BgC]=C.white;knob[_BSP]=0;knob[_ZI]=7;_I(_UCR,knob)[_CRad]=_UD(1,0);local knobStroke=_I(_USK,knob)
knobStroke.Color=C.purple;knobStroke.Thickness=1.5;local hit=_I(_TB,track);hit.Size=_U(1,18,1,22);hit.Position=_U(0,-9,0.5,-11);hit[_BgT]=1;hit[_BSP]=0;hit.Text="";hit[_ABC]=false;hit[_ZI]=8;local value=minimum;local dragging=false;local dragInput=nil
local function setValue(raw,commit) value=_mc(_mf((tonumber(raw)or value)+0.5),minimum,maximum);local alpha=(value-minimum)/(maximum-minimum);fill.Size=_U(alpha,0,1,0);knob.Position=_U(alpha,-7,0.5,-7);valueLabel.Text=string.format("%d px",value);if commit and onChanged then onChanged(value)end end
local function setFromX(x) if track[_AbS].X<=0 then return end;local alpha=_mc((x-track.AbsolutePosition.X)/track[_AbS].X,0,1);setValue(minimum+(maximum-minimum)*alpha,true) end
hit.InputBegan:Connect(function(input)
if input.UserInputType~=_UIB and input.UserInputType~=_UIT then return end;dragging=true;dragInput=input;setFromX(input.Position.X)
input.Changed:Connect(function()
if input.UserInputState==Enum.UserInputState.End then dragging=false;dragInput=nil end
end)
end)
hit.InputEnded:Connect(function(input)
if input==dragInput then dragging=false;dragInput=nil end
end)
UIS.InputChanged:Connect(function(input)
if not dragging then return end;local isMouseDrag=dragInput and dragInput.UserInputType==_UIB and input.UserInputType==_UIM;if input==dragInput or isMouseDrag then setFromX(input.Position.X)end
end)
return{
getValue=function()return value end,
setVisual=function(newValue)setValue(newValue,false)end,
}
end
local widthRow=mkRow("Custom",42);widthRow.Visible=false;local heightRow=mkRow("Custom",42);heightRow.Visible=false;local widthSlider,heightSlider
local function applySelectedSize(changedAxis,newValue)
if not selectedKey or not widthSlider or not heightSlider then return end

local width=widthSlider.getValue()
local height=heightSlider.getValue()

_St.sideButtonSizes=_St.sideButtonSizes or{}
_St.sideButtonSizes[selectedKey]={
width=width,
height=height,
}

applySideButtonSize(selectedKey)
end

widthSlider=makeSizeSlider(
widthRow,
"Width",
SIDE_BUTTON_MIN_WIDTH,
SIDE_BUTTON_MAX_WIDTH,
function(value)
applySelectedSize("width",value)
end
)

heightSlider=makeSizeSlider(
heightRow,
"Height",
SIDE_BUTTON_MIN_HEIGHT,
SIDE_BUTTON_MAX_HEIGHT,
function(value)
applySelectedSize("height",value)
end
)
local resetSizeBtn=mkBtn("Custom","Reset Button Size",function()
resetSideButtonSizes();if selectedKey then for _,opt in ipairs(_RESIZE_OPTS)do if opt.key==selectedKey then selectButton(opt,true);break end end end;_scfg()
end)
resetSizeBtn.Visible=false
local function refreshResizeUI()
local hasSelection=selectedKey~=nil
for i,row in ipairs(selectorRows)do
local isSelected=_RESIZE_OPTS[i].key==selectedKey;row.Visible=expandedResize and(not hasSelection or isSelected);selectorButtons[i][_TC3]=isSelected and C.lpurple or C.white;selectorButtons[i].Text=isSelected and(_RESIZE_OPTS[i].label.."  (tap to change)") or _RESIZE_OPTS[i].label;selectorStrokes[i].Color=isSelected and C.purple or C.border
end
detailRow.Visible=expandedResize and hasSelection;widthRow.Visible=expandedResize and hasSelection;heightRow.Visible=expandedResize and hasSelection;resetSizeBtn.Visible=expandedResize
end
selectButton=function(opt,force)
if selectedKey==opt.key and not force then
selectedKey=nil;refreshResizeUI()
return
end
selectedKey=opt.key;local selectedDef;for _,def in ipairs(SIDE_DEFS)do if def.key==selectedKey then selectedDef=def;break end end;local width,height=getSideButtonSize(selectedDef);detailLabel.Text="Resize: "..opt.label;widthSlider.setVisual(width);heightSlider.setVisual(height);refreshResizeUI()
end
_G._VH_refreshMobileSizeUI=function() if not selectedKey then return end;for _,opt in ipairs(_RESIZE_OPTS)do if opt.key==selectedKey then selectButton(opt,true);return end end end;local clk=_I(_TB,hdrRow);clk.Size=_Us(1,1);clk[_BgT]=1;clk.Text="";clk[_ZI]=6
_tc(clk,function()
expandedResize=not expandedResize;arrow.Text=expandedResize and _ARROW_OPEN or _ARROW_CLOSED;refreshResizeUI()
end)
end
_tw();gap("Custom",4);div("Custom");gap("Custom",4);sect("Custom","Progress Bar")
setStopOnHit,_=_mkt("Custom","Stop On Hit",nil,_St.stopOnHitEnabled,function(on)
_St.stopOnHitEnabled=on
end)
_St.showProgressBar=true;_St.showProgressFPS=true;_St.showProgressPing=true;if _pbsh then _pbsh.LayoutOrder=nextLO("Custom");_pbsh.Visible=true end
gap("Custom",6);local function corner(parent,r)local c=_I(_UCR,parent);c[_CRad]=_UD(0,r);return c end;local function pcorner(parent)local c=_I(_UCR,parent);c[_CRad]=_UD(1,0);return c end;local function strokeFn(parent,col,th)local s=_I(_USK,parent);s.Color=col;s.Thickness=th;return s end;local _BAR_RED1=_C(248,58,78);local _BAR_RED2=_C(177,13,37);pbFrame=_I(_FR,gui);pbFrame.Visible=false
pbFrame.Size=_U(0,352,0,57);pbFrame.Position=_U(0.5,-176,1,-78);pbFrame[_BgC]=_C(2,3,5);pbFrame[_BSP]=0;pbFrame.Active=true;local grabArt=_I(_IL,pbFrame);grabArt.Name="BottegaGrabArtwork";grabArt.Size=_Us(1,1);grabArt.Position=_U(0,0,0,0);grabArt.Image="rbxassetid://92955877858671";grabArt.ScaleType=Enum.ScaleType.Crop;grabArt.ImageTransparency=0.42;grabArt[_ZI]=1;corner(pbFrame,18);local outerBarStroke=strokeFn(pbFrame,_C(105,24,38),1.5);outerBarStroke.Transparency=0.12
makeDraggable(pbFrame);pbBg=_I(_FR,pbFrame);pbBg.Size=_U(0,328,0,18);pbBg.Position=_U(0,12,0,32);pbBg[_BgC]=_C(7,8,10);pbBg[_BSP]=0;pbBg[_ClD]=true;corner(pbBg,9);local trackStroke=strokeFn(pbBg,_C(25,27,31),1);trackStroke.Transparency=0.18;progressFill=_I(_FR,pbBg);progressFill.Size=_U(0,0,1,0);progressFill[_BgC]=_BAR_RED1;progressFill[_BSP]=0;corner(progressFill,9)
do local g=_I("UIGradient",progressFill);g.Color=ColorSequence.new({_CSK(0,_BAR_RED1),_CSK(1,_BAR_RED2)}) end
do stealLbl=_I(_TL,pbFrame);stealLbl.Visible=false;stealLbl[_BgT]=1;stealLbl.Text="" end
progressPct=_I(_TL,pbFrame);progressPct.Size=_U(0,90,0,25);progressPct.Position=_U(0,13,0,4);progressPct[_BgT]=1;progressPct.Text="";progressPct[_TC3]=_C(248,248,250);progressPct.Font=_EGBK;progressPct[_TSz]=16;progressPct[_TXAl]=_TXL;progressPct[_ZI]=3;progressPct[_TST]=0.62;progressPct[_TSC]=Color3.new(0,0,0)
do
local _fillGradShim=progressFill and progressFill:FindFirstChildOfClass("UIGradient")
local function _fillColor(c1,c2)
if not progressFill then return end;c1=_BAR_RED1;c2=_BAR_RED2;progressFill[_BgC]=c1
if _fillGradShim then
_fillGradShim.Color=ColorSequence.new({
_CSK(0,c1),
_CSK(1,c2),
})
end
end
local function _themeC1()return _BAR_RED1 end
local function _themeC2()return _BAR_RED2 end
_G.StealBar={
SetProgress=function(p)
p=_mc(tonumber(p)or 0,0,1);if progressFill then progressFill.Size=_U(p,0,1,0)end;if progressPct then progressPct.Text=_mf(p*100+0.5).."%"end
if p>=1 then
_fillColor(_C(245,220,195),_C(220,190,160))
else
_fillColor(_themeC1(),_themeC2())
end
end,
SetState=function(s)
end,
Reset=function()
if progressFill then progressFill.Size=_U(0,0,1,0)end;if progressPct then progressPct.Text=""end;_fillColor(_themeC1(),_themeC2())
end,
}
end
_prl=_I(_TL,pbFrame);_prl.Size=_U(0,158,0,24);_prl.Position=_U(1,-171,0,5);_prl[_BgT]=1;_prl.Text="FPS --  |  PING -- ms";_prl[_TC3]=_C(184,184,193);_prl.Font=_EGB;_prl[_TSz]=11;_prl[_TXAl]=_TXR;_prl[_ZI]=3
_apbl();mini=_I(_TB,gui);mini.Name="CrimsonMini";mini.Size=_U(0,145,0,42);mini.Position=_U(0,26,0,26);mini[_BgC]=C.void;mini[_BgT]=0;mini[_BSP]=0;mini.Text="";mini[_ZI]=20;mini.Visible=true;_I(_UCR,mini)[_CRad]=_UD(0,15)
do
local ms1=_I(_USK,mini);ms1.Color=C.border;ms1.Transparency=0.08;ms1.Thickness=1.5;local miniDot=_I(_FR,mini);miniDot.Size=_U(0,0,0,0);miniDot.Position=_U(0,0,0,0);miniDot[_BgC]=C.void;miniDot[_BgT]=1;miniDot.Visible=false;miniDot[_BSP]=0;miniDot[_ZI]=21
_I(_UCR,miniDot)[_CRad]=_UD(1,0);local miniTxt=_I(_TL,mini);miniTxt.Size=_Us(1,1);miniTxt.Position=_U(0,0,0,0);miniTxt[_BgT]=1;miniTxt.Text="Bottega";miniTxt[_TC3]=C.white;miniTxt.Font=_EGB;miniTxt[_TSz]=12;miniTxt[_TXAl]=_TXC;miniTxt[_ZI]=21
end
_tc(mini,function()toggleGuiVis()end)
makeDraggable(mini);resetProgressBar=function()progressPct.Text="";progressFill.Size=_U(0,0,1,0)end
toggleGuiVis=function()
_St.guiVisible=not _St.guiVisible
if _St.guiVisible then
local saved=root:GetAttribute("_hiddenPos");if saved then local parts={};for v in saved:gmatch("[^,]+")do parts[#parts+1]=tonumber(v)end;if#parts==4 then root.Position=_U(parts[1],parts[2],parts[3],parts[4]) end end;root.Visible=true;root.Active=true;uiScale.Scale=_St.guiScale*0.85;root[_BgT]=1;tw(root,0.22,{BackgroundTransparency=0.02},_ESQ)
_TS:Create(uiScale,
_TI(0.28,_ESB,_EDO),
{Scale=_St.guiScale}
):Play()
else
local p=root.Position
root:SetAttribute("_hiddenPos",
string.format("%.4f,%.4f,%.4f,%.4f",
p.X.Scale,p.X.Offset,p.Y.Scale,p.Y.Offset))
root.Active=false;tw(root,0.16,{BackgroundTransparency=1},_ESQ)
local shrink=_TS:Create(uiScale,
_TI(0.18,_ESQ,_EDN),
{Scale=_St.guiScale*0.85}
)
shrink:Play()
shrink.Completed:Connect(function()
if not _St.guiVisible then root.Position=_U(0,-99999,0,-99999);root.Visible=false;uiScale.Scale=_St.guiScale end
end)
end
_apbl()
end
end
local BASE_BTN,BASE_GAP,COLS=SIDE_BUTTON_BASE_SIZE,SIDE_BUTTON_BASE_GAP,2;local sideStates={}
applySideButtonLook=function(instant)
_St.sideButtonLook="black";local inactiveBg=_C(67,17,25);local inactiveStroke=_C(210,82,98);local activeBg=_C(214,86,103);local activeStroke=_C(255,195,204);local buttonText=_C(255,255,255)
for _,def in ipairs(SIDE_DEFS)do local ref=_sbr[def.key];if ref and ref.frame then local on=sideStates[def.key]==true;local bg=on and activeBg or inactiveBg;local strokeColor=on and activeStroke or inactiveStroke;local stroke=ref.frame:FindFirstChildOfClass(_USK);local corner=ref.frame:FindFirstChildOfClass(_UCR);if corner then corner[_CRad]=_UD(0,10)end;ref.frame.Font=_EGBK;ref.frame[_TST]=1;if stroke then stroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border;stroke.LineJoinMode=Enum.LineJoinMode.Round;stroke.Enabled=true;stroke.Thickness=2 end;if instant then ref.frame[_BgC]=bg;ref.frame[_BgT]=0;ref.frame[_TC3]=buttonText;if stroke then stroke.Color=strokeColor;stroke.Transparency=0 end else tw(ref.frame,0.12,{BackgroundColor3=bg,BackgroundTransparency=0,TextColor3=buttonText});if stroke then tw(stroke,0.12,{Color=strokeColor,Transparency=0})end end end end
end
sideDefaultPos=function(i)
local s=_St.sideButtonScale or 1;local BTN_W=BASE_BTN*s;local BTN_H=BASE_BTN*s;local BTN_GAP=BASE_GAP;local EDGE=14*s;local DEFAULT_Y=0.43;local nonWideCount=0;for _,def in ipairs(SIDE_DEFS)do if not def.wide then nonWideCount=nonWideCount+1 end end;local rows=math.ceil(nonWideCount/COLS);local totalHeight=rows*(BTN_H+BTN_GAP)-BTN_GAP;local gridW=COLS*(BTN_W+BTN_GAP)-BTN_GAP;local def=SIDE_DEFS[i]
if def and def.wide and def.key=="tpDesync"then
local wideW=2*BTN_W+BTN_GAP;local yOffset=totalHeight/2+(4*s)
return _U(1,-(wideW+EDGE),DEFAULT_Y,yOffset)
end
local nonWideIdx=0;for j=1,i-1 do if not SIDE_DEFS[j].wide then nonWideIdx=nonWideIdx+1 end end
if def.wide then
return _U(1,-(2*BTN_W+BTN_GAP+EDGE),DEFAULT_Y,-BTN_H/2)
end
local col=nonWideIdx%COLS;local row=_mf(nonWideIdx/COLS)
return _U(1,-(gridW+EDGE)+col*(BTN_W+BTN_GAP),
DEFAULT_Y,-totalHeight/2+row*(BTN_H+BTN_GAP))
end
local sidePosSaveDebounce=nil
local function saveSidePositions()
if sidePosSaveDebounce then sidePosSaveDebounce:Disconnect()end
sidePosSaveDebounce=task.delay(0.5,function()
_St.sideButtonPositions={};for key,ref in pairs(_sbr)do if ref and ref.frame then local pos=ref.frame.Position;_St.sideButtonPositions[key]=string.format("%.3f,%.3f,%.3f,%.3f",pos.X.Scale,pos.X.Offset,pos.Y.Scale,pos.Y.Offset) end end;_scfg();sidePosSaveDebounce=nil
end)
end
for i,def in ipairs(SIDE_DEFS)do
local btn=_I(_TB,gui);btn.Name="SideBtn_"..def.key;local initialWidth,initialHeight=getSideButtonSize(def);btn.Size=_U(0,initialWidth,0,initialHeight)
btn.Position=sideDefaultPos(i);btn[_BgC]=_C(67,17,25);btn[_BgT]=1;btn[_BSP]=0;btn[_ABC]=false;local btnArt=_I(_IL,btn);btnArt.Name="BottegaButtonArtwork";btnArt.Size=_Us(1,1);btnArt.Position=_U(0,0,0,0);btnArt.Image="rbxassetid://92955877858671";btnArt.ScaleType=Enum.ScaleType.Crop;btnArt.ImageTransparency=0.28;btnArt[_ZI]=14;btn.Text=def.label;btn[_TC3]=_C(255,255,255);btn[_TSz]=def.wide and 14 or 11;btn.Font=_EGBK;btn.TextWrapped=true;btn.LineHeight=1.2;btn[_TST]=1;btn[_ZI]=15;btn.Visible=_St.sideButtonsVisible;local bCorner=_I(_UCR,btn);bCorner[_CRad]=_UD(0,10);local bStroke=_I(_USK,btn);bStroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border;bStroke.LineJoinMode=Enum.LineJoinMode.Round;bStroke.Color=_C(210,82,98);bStroke.Thickness=2;bStroke.Transparency=0;sideStates[def.key]=false
local function setOn(on)
sideStates[def.key]=on
if applySideButtonLook then applySideButtonLook(false)end
end
_sbr[def.key]={setOn=setOn,frame=btn};local ds,sp,dragging,moved=nil,nil,false,false;local _tpFired=false;local _actCd=false;local dragInput=nil;local dragAll=false;local groupStartPositions=nil;local momentaryColorToken=0
local function flashMomentaryColor()
momentaryColorToken=momentaryColorToken+1;local token=momentaryColorToken;setOn(true);task.delay(0.15,function()if token==momentaryColorToken then setOn(false)end end)
end
local function doAction()
if def.key=="tpDown"then if not _tpFired then flashMomentaryColor();doTpDown()end;return end
if def.key=="tpDesync"then
_St.desyncAimbotEnabled=not _St.desyncAimbotEnabled;if setDesyncAimbot then setDesyncAimbot(_St.desyncAimbotEnabled)end;if _St.desyncAimbotEnabled then _VH_forceAimbotOff();startDesyncAimbot()else stopDesyncAimbot()end;setOn(_St.desyncAimbotEnabled)
return
end
if def.key=="instaReset"then flashMomentaryColor();instaReset();return end
if def.key=="drop"then setOn(true);runDropBrainrot();_tw(0.15);setOn(false);return end
if def.key=="lagger"then
if _St.laggerMode==1 then
_VH_speedToNormal()
else
_VH_speedToNormal();setLaggerMode(1)
end
return
end
if def.key=="laggerCarry"then
if _St.laggerMode==2 then
_VH_speedToNormal()
else
_VH_speedToNormal();setLaggerMode(2)
end
return
end
local ns=not sideStates[def.key];setOn(ns)
if def.key=="autoLeft"then
if ns then _VH_forceAimbotOff();_VH_forceDesyncOff()end;_St.autoLeftEnabled=ns;if setAutoLeft then setAutoLeft(ns)end;if ns then startAutoLeft()else stopAutoLeft()end
elseif def.key=="autoRight"then
if ns then _VH_forceAimbotOff();_VH_forceDesyncOff()end;_St.autoRightEnabled=ns;if setAutoRight then setAutoRight(ns)end;if ns then startAutoRight()else stopAutoRight()end
elseif def.key=="aimbot"then
_St.autoBatToggled=ns;if setAutoBat then setAutoBat(ns)end;if ns then _VH_forceDesyncOff();startBatAimbot()else stopBatAimbot()end
elseif def.key=="carrySpeed"then
if _St.laggerMode==0 and _St.speedToggled then
_VH_speedToNormal()
return
end
_VH_speedToNormal();_St.speedToggled=true;if modeValLbl then modeValLbl.Text="Carry"end;if _sbr and _sbr.carrySpeed then _sbr.carrySpeed.setOn(true)end
end
end
local _sideEntry={btn=btn,cd=false,ibFired=false}
_sideEntry.fire=function()
if _sideEntry.cd then return end;if not(btn and btn.Parent)then return end;if btn[_AbS].X<=0 or btn[_AbS].Y<=0 then return end
_sideEntry.cd=true;task.delay(0.3,function()_sideEntry.cd=false;_sideEntry.ibFired=false end)
_ppop(btn)
if def.key=="tpDown"then
flashMomentaryColor();doTpDown();_tpFired=true
else
if not _actCd then _actCd=true;task.delay(0.25,function()_actCd=false end) _ts(doAction) end end
end
_ti(_treg,_sideEntry)
btn.InputBegan:Connect(function(inp)
if inp.UserInputType~=_UIB and inp.UserInputType~=_UIT then return end
local bp=btn.AbsolutePosition;local bs=btn[_AbS];local bx,by=inp.Position.X,inp.Position.Y
if not(bx>=bp.X and bx<=bp.X+bs.X and by>=bp.Y and by<=bp.Y+bs.Y)then return end
if root and root.Visible then
local rp=root.AbsolutePosition;local rs=root[_AbS];local px,py=inp.Position.X,inp.Position.Y
if px>=rp.X and px<=rp.X+rs.X and py>=rp.Y and py<=rp.Y+rs.Y then
return
end
end
dragInput=inp;ds=inp.Position;sp=btn.Position;dragging=true;moved=false;_tpFired=false;dragAll=_St.sideButtonDragMode=="all";groupStartPositions=nil
if dragAll then groupStartPositions={};for key,ref in pairs(_sbr)do if ref and ref.frame then groupStartPositions[key]=ref.frame.Position end end end
end)
UIS.InputChanged:Connect(function(inp)
if not dragging or not dragInput then return end;local mouseMove=dragInput.UserInputType==_UIB and inp.UserInputType==_UIM;local touchMove=dragInput.UserInputType==_UIT and inp==dragInput;if not(mouseMove or touchMove)then return end;local d=inp.Position-ds;if d.Magnitude>20 then moved=true end;if moved and not _St.sideButtonsLocked then
if dragAll and groupStartPositions then for key,startPos in pairs(groupStartPositions)do local ref=_sbr[key];if ref and ref.frame then ref.frame.Position=_U(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y)end end
else btn.Position=_U(sp.X.Scale,sp.X.Offset+d.X,sp.Y.Scale,sp.Y.Offset+d.Y)end
end
end)
local function finishSideDrag(inp)
if not dragging or not dragInput then return end;local mouseEnd=dragInput.UserInputType==_UIB and inp.UserInputType==_UIB;local touchEnd=dragInput.UserInputType==_UIT and inp==dragInput;if not(mouseEnd or touchEnd)then return end
dragging=false;dragInput=nil;dragAll=false;groupStartPositions=nil;if moved then saveSidePositions();return end
local ep=btn.AbsolutePosition;local es=btn[_AbS];local ex,ey=inp.Position.X,inp.Position.Y
if not(ex>=ep.X and ex<=ep.X+es.X and ey>=ep.Y and ey<=ep.Y+es.Y)then return end
if _actCd then return end
_actCd=true;task.delay(0.25,function()_actCd=false end)
if def.key=="tpDown"then flashMomentaryColor();doTpDown();_tpFired=true else doAction()end
end
btn.InputEnded:Connect(finishSideDrag)
UIS.InputEnded:Connect(finishSideDrag)
end
setSideVisible=function(on)
_St.sideButtonsVisible=on;for _svKey,ref in pairs(_sbr)do if ref and ref.frame then local _hidIndiv=false;for _,hk in ipairs(_St.hiddenSideButtons or{})do if hk==_svKey then _hidIndiv=true;break end end;ref.frame.Visible=on and not _hidIndiv end end
end
setSideVisible(_St.sideButtonsVisible);if applySideButtonLook then applySideButtonLook(true)end;if _G._applySideButtonScale then _G._applySideButtonScale() end;local _arv={
Enabled=false,
Connection=nil,
ResetCooldown=0,
}
startAntiRagdoll=function()
if _arv.Connection then return end;_arv.Enabled=true
_arv.Connection=game:GetService("RunService").Heartbeat:Connect(function()
if not _arv.Enabled then return end;local char=LP.Character;if not char then return end;local hum=char:FindFirstChildOfClass(_HM);local root=char:FindFirstChild(_HR);if not hum or not root or hum.Health<=0 then return end;local state=hum:GetState();local now=tick()
if state==_HST.Physics or state==_HST.Ragdoll or state==_HST.FallingDown then
if now-_arv.ResetCooldown>0.15 then
_arv.ResetCooldown=now
pcall(function()
hum:ChangeState(_HST.GettingUp);_pulseNamedVectorLinearVelocity(root,"VampireBrake",Vector3.zero,0.12);root.AssemblyAngularVelocity=Vector3.zero;for _,obj in ipairs(char:GetDescendants())do if obj:IsA("Motor6D")then obj.Enabled=true end;if obj:IsA("Constraint")then obj.Enabled=true end end
workspace.CurrentCamera.CameraSubject=hum;local PM=LP.PlayerScripts:FindFirstChild("PlayerModule");if PM then local CM=require(PM:FindFirstChild("ControlModule"));if CM then CM:Enable()end end;hum.AutoRotate=true;hum.PlatformStand=false;hum.Sit=false
end)
end
end
end)
end
stopAntiRagdoll=function()
_arv.Enabled=false;if _arv.Connection then _arv.Connection:Disconnect();_arv.Connection=nil end
end
local _batHitNames={bat=true,slap=true,["iron slap"]=true,["gold slap"]=true,["diamond slap"]=true,["emerald slap"]=true,["ruby slap"]=true,["dark matter slap"]=true,["flame slap"]=true,["nuclear slap"]=true,["galaxy slap"]=true,["glitched slap"]=true}
local _batHitSequence=0;local _batHitTime=0;local _batHitLastTouch=0;local _batHitLastImpact=0;local _batHitLastVelocity=nil;local _batHitConns={};local _batHitBoundParts={}
local function _isBatHitTool(tool)
if not(tool and tool:IsA("Tool"))then return false end;local n=tool.Name:lower();return _batHitNames[n]==true or n:find("bat",1,true)~=nil or n:find("slap",1,true)~=nil
end
local function _nearbyBatAttacker(root)
if not root then return false end
for _,p in ipairs(_PL:GetPlayers())do if p~=LP and p.Character then local enemyRoot=p.Character:FindFirstChild(_HR);if enemyRoot and(enemyRoot.Position-root.Position).Magnitude<=24 then for _,obj in ipairs(p.Character:GetChildren())do if _isBatHitTool(obj)then return true end end end end end
return false
end
local function _recordConfirmedBatHit()
local now=tick();if now-_batHitTime<0.55 then return end;_batHitTime=now;_batHitSequence=_batHitSequence+1
if not _St.stopOnHitEnabled then return end
_St.stealPausedUntil=tick()+1.27
_St.isStealing=false;_St.stealStartTime=nil;pcall(function()if Conns.progress then Conns.progress:Disconnect();Conns.progress=nil end end);if progressFill then progressFill.Size=_U(0,0,1,0)end;if progressPct then progressPct.Text=""end
if _G._VH_abortSteal then pcall(_G._VH_abortSteal)end
end
local function _clearBatHitCharacterConns()
for _,conn in ipairs(_batHitConns)do pcall(function()conn:Disconnect()end)end;_batHitConns={};_batHitBoundParts={}
end
local function _watchBatHitPart(part,char)
if not part:IsA("BasePart")or _batHitBoundParts[part]then return end;_batHitBoundParts[part]=true
_ti(_batHitConns,part.Touched:Connect(function(other)local tool=other and other:FindFirstAncestorOfClass("Tool");if tool and not tool:IsDescendantOf(char)and _isBatHitTool(tool)then _batHitLastTouch=tick()end end))
end
local function _bindBatHitDetector(char)
_clearBatHitCharacterConns();_batHitLastTouch=0;_batHitLastImpact=0;_batHitLastVelocity=nil
for _,obj in ipairs(char:GetDescendants())do _watchBatHitPart(obj,char)end
_ti(_batHitConns,char.DescendantAdded:Connect(function(obj)_watchBatHitPart(obj,char)end));local hum=char:FindFirstChildOfClass(_HM)or char:WaitForChild(_HM,5)
if hum then _ti(_batHitConns,hum.StateChanged:Connect(function(_,newState)
if newState~=_HST.Physics and newState~=_HST.Ragdoll and newState~=_HST.FallingDown then return end
_td(function()_tw(0.05);if not hum.Parent then return end;local root=char:FindFirstChild(_HR);local now=tick();local directContact=now-_batHitLastTouch<=0.75;local impact=now-_batHitLastImpact<=0.4 or(root and _readRootVelocity(root).Magnitude>=20);if directContact or(impact and _nearbyBatAttacker(root))then _recordConfirmedBatHit()end end)
end))end
end
if LP.Character then _bindBatHitDetector(LP.Character)end;LP.CharacterAdded:Connect(function(char)_bindBatHitDetector(char)end)
_RS.Heartbeat:Connect(function()
local char=LP.Character;local root=char and char:FindFirstChild(_HR);if not root then _batHitLastVelocity=nil;return end;local velocity=_readRootVelocity(root);if _batHitLastVelocity and(velocity-_batHitLastVelocity).Magnitude>=18 then _batHitLastImpact=tick()end;_batHitLastVelocity=velocity
end)
do
local _ragCountdownRunning=false
local function _getRagBillboard()
local char=LP.Character;if not char then return nil,nil end;local head=char:FindFirstChild("Head");if not head then return nil,nil end;local pGui=LP.PlayerGui;local existing=pGui:FindFirstChild("RagCountdownBillboard");if existing then existing:Destroy()end;local bb=_I("BillboardGui");bb.Name="RagCountdownBillboard";bb.Size=_U(0,84,0,42);bb.StudsOffset=_V3(0,0.5,0);bb.AlwaysOnTop=true
bb.Adornee=head;bb.Parent=pGui;local lbl=_I(_TL);lbl.Size=_U(1,0,1,0);lbl.AnchorPoint=Vector2.new(0.5,0.5);lbl.Position=_U(0.5,0,0.5,0);lbl[_BgT]=1;lbl.Font=_EGBK;lbl.TextScaled=true;lbl[_TC3]=C.purple;lbl[_TSC]=_C(0,0,0);lbl[_TST]=0;lbl.Text="";lbl.Parent=bb
return bb,lbl
end
local function _ragPunch(lbl,text) if not(lbl and lbl.Parent)then return end;lbl.Text=text end
local function _startRagCountdown()
if _ragCountdownRunning then return end;_ragCountdownRunning=true
_ts(function()
local bb,lbl=_getRagBillboard();if not bb then _ragCountdownRunning=false;return end;local timeLeft=2.5;local step=0.1;while timeLeft>0 and bb.Parent do _ragPunch(lbl,string.format("%.1f",timeLeft));_tw(step);timeLeft=timeLeft-step end;if bb and bb.Parent then _ragPunch(lbl,"READY!");_tw(0.5);if bb and bb.Parent then bb:Destroy()end end;_ragCountdownRunning=false
end)
end
local _ragSeenBatHit=_batHitSequence
game:GetService("RunService").Heartbeat:Connect(function()
if _batHitSequence==_ragSeenBatHit then return end;_ragSeenBatHit=_batHitSequence;_startRagCountdown()
end)
end
local _hic={};local _holdingSpace=false;local _holdingMobile=false;local _jumpTouch=nil
startHoldInfJump=function()
if _hic.loop then _hic.loop:Disconnect()end
_hic.loop=_RS.Heartbeat:Connect(function()
if not _St.holdInfJumpEnabled then return end
local char=LP.Character;if not char then return end
local root=char:FindFirstChild(_HR);local hum=char:FindFirstChildOfClass(_HM);if not root or not hum then return end
local jumpHeld=UIS:IsKeyDown(_KC.Space)or hum.Jump==true
local velocity=root.AssemblyLinearVelocity
if jumpHeld and velocity.Y<35 then root.AssemblyLinearVelocity=_V3(velocity.X,55,velocity.Z)end
if root.AssemblyLinearVelocity.Y<-120 then local v=root.AssemblyLinearVelocity;root.AssemblyLinearVelocity=_V3(v.X,-120,v.Z)end
end)
end
stopHoldInfJump=function()
if _hic.loop then _hic.loop:Disconnect();_hic.loop=nil end
_hic={};_holdingSpace=false;_holdingMobile=false;_jumpTouch=nil
end
if _St.infJumpMode=="hold"and _St.holdInfJumpEnabled then startHoldInfJump()end
do
local _szc,_stretchFovConn=nil,nil;local function applyStretchFOV(val) local cam=workspace.CurrentCamera;if cam then pcall(function()cam.FieldOfView=val end)end end
enableStretchRez=function()
_St.stretchRezEnabled=true;_St.stretchedResEnabled=true;local cam=workspace.CurrentCamera;if not cam then return end;if _szc then _szc:Disconnect()end;if _stretchFovConn then _stretchFovConn:Disconnect()end
_stretchFovConn=_RS.RenderStepped:Connect(function()
if _St.stretchRezEnabled then applyStretchFOV(_St.stretchFOV)end
end)
_szc=_RS.RenderStepped:Connect(function()
if not _St.stretchRezEnabled then
if _szc then _szc:Disconnect();_szc=nil end
return
end
local c=workspace.CurrentCamera;if c then c.CFrame=c.CFrame*_CF(0,0,0,1,0,0,0,0.7,0,0,0,1)end
end)
end
disableStretchRez=function()
_St.stretchRezEnabled=false;_St.stretchedResEnabled=false;if _szc then _szc:Disconnect();_szc=nil end;if _stretchFovConn then _stretchFovConn:Disconnect();_stretchFovConn=nil end
pcall(function()workspace.CurrentCamera.FieldOfView=_St.lockedFOV or NORMAL_STRETCH_FOV end)
end
setStretchFOV=function(choice) local val;if choice=="Normal"or choice==nil then val=NORMAL_STRETCH_FOV else val=tonumber(choice)end;if not val then return end;_St.stretchFOV=val;if _St.stretchedResEnabled then applyStretchFOV(val)end;if setStretchFOVVisual then setStretchFOVVisual(choice)end end
end
do
local _origLighting={
Ambient=_LT.Ambient,Brightness=_LT.Brightness,ClockTime=_LT.ClockTime,
FogColor=_LT.FogColor,FogEnd=_LT.FogEnd,GlobalShadows=_LT.GlobalShadows,
EnvironmentDiffuseScale=_LT.EnvironmentDiffuseScale,
EnvironmentSpecularScale=_LT.EnvironmentSpecularScale,
}
local _activeColorCorr=nil;local function _clearColorCorr() if _activeColorCorr then pcall(function()_activeColorCorr:Destroy()end);_activeColorCorr=nil end end
local function _restoreLighting()
_clearColorCorr()
pcall(function()
_LT.Ambient=_origLighting.Ambient;_LT.Brightness=_origLighting.Brightness;_LT.ClockTime=_origLighting.ClockTime;_LT.FogColor=_origLighting.FogColor;_LT.FogEnd=_origLighting.FogEnd;_LT.GlobalShadows=_origLighting.GlobalShadows;_LT.EnvironmentDiffuseScale=_origLighting.EnvironmentDiffuseScale;_LT.EnvironmentSpecularScale=_origLighting.EnvironmentSpecularScale
end)
end
applySky=function(kind)
if kind==nil or kind=="default"then
_restoreLighting();_St.activeSky="default";if _ssv then _ssv("default")end
return
end
_clearColorCorr();local cc=_I("ColorCorrectionEffect");cc.Parent=_LT;_activeColorCorr=cc
if kind=="crimson"then
_LT.Ambient=_C(105,12,18);_LT.FogColor=_C(135,18,26);cc.TintColor=_C(255,105,115);cc.Saturation=0.35;cc.Contrast=0.12
elseif kind=="blue"then
_LT.Ambient=_C(30,60,120);_LT.FogColor=_C(40,80,160);cc.TintColor=_C(140,180,255);cc.Saturation=0.4;cc.Contrast=0.1
elseif kind=="night"then
_LT.ClockTime=0;_LT.Brightness=0.2;_LT.Ambient=_C(20,20,35);cc.TintColor=_C(180,180,220);cc.Saturation=-0.2;cc.Contrast=0.1
elseif kind=="day"then _LT.ClockTime=14;_LT.Brightness=2;_LT.Ambient=_C(140,140,140);cc.TintColor=_C(255,255,255);cc.Saturation=0.1;cc.Contrast=0 end
_St.activeSky=kind;if _ssv then _ssv(kind)end
end
end
do
local removeAccessoriesEnabled=false;local antiLagDescConn=nil;local _al={defB=nil,defC=nil,defA=nil}
local function applyAntiLagDerender(obj)
pcall(function()
if obj:IsA("Accessory")or obj:IsA("Hat")then obj:Destroy()
elseif obj:IsA("BasePart")then obj.Material=Enum.Material.Plastic;obj.Reflectance=0;obj.CastShadow=false
elseif obj:IsA("Decal")or obj:IsA("Texture")then obj.Transparency=1
elseif obj:IsA("ParticleEmitter")or obj:IsA("Trail")or obj:IsA("Beam")or obj:IsA("Fire")or obj:IsA("Smoke")or obj:IsA("Sparkles")then obj.Enabled=false
elseif obj:IsA("AnimationController")or obj:IsA("Animator")then for _,t in ipairs(obj:GetPlayingAnimationTracks())do pcall(function()t:Stop(0)end)end end
end)
end
enableAntiLag=function()
removeAccessoriesEnabled=true;_G._VH_antiLag=true;_al.defB=_al.defB or 2;_al.defC=_al.defC or 14;_al.defA=_al.defA or _C(70,70,70);_LT.GlobalShadows=false;_LT.FogEnd=1e10;_LT.Brightness=1;_LT.EnvironmentDiffuseScale=0;_LT.EnvironmentSpecularScale=0
for _,e in pairs(_LT:GetChildren())do
pcall(function()
if e:IsA("BlurEffect")or e:IsA("SunRaysEffect")or e:IsA("ColorCorrectionEffect")or e:IsA("BloomEffect")or e:IsA("DepthOfFieldEffect")then e.Enabled=false end
end)
end
local _antiLagObjects=workspace:GetDescendants();for i,obj in ipairs(_antiLagObjects)do applyAntiLagDerender(obj);if i%180==0 then _tw()end end;_antiLagObjects=nil;if antiLagDescConn then antiLagDescConn:Disconnect()end
antiLagDescConn=workspace.DescendantAdded:Connect(function(obj)
if removeAccessoriesEnabled then applyAntiLagDerender(obj)end
end)
end
disableAntiLag=function()
removeAccessoriesEnabled=false;_G._VH_antiLag=false;if antiLagDescConn then antiLagDescConn:Disconnect();antiLagDescConn=nil end
pcall(function()
if _al.defB then _LT.Brightness=_al.defB end;if _al.defC then _LT.ClockTime=_al.defC end;if _al.defA then _LT.OutdoorAmbient=_al.defA end;_LT.ExposureCompensation=0
end)
end
end
do
-- K7 Anti Drop: local root-velocity filtering; replaces the old teleporting void guard.
do
 if _G._VH_AntiDropCleanup then pcall(_G._VH_AntiDropCleanup)end
 local bridge={closed=false}
-- Anti Drop: local root-velocity filtering, sharing the original engine and Drop BR.
;(function()
 local state={enabled=false,installed=false,spoofed=Vector3.zero,authorizedUntil=0,lastRequest=-math.huge,error=nil}
 bridge.AntiDropState=state
 _G._SecretAuthorizedDropUntil=0;_G._YZNAuthorizedDropUntil=0
 function bridge.IsDropAuthorized() return _St.dropEnabled or tick()<state.authorizedUntil end
 function bridge.AuthorizeDrop(source)
  if source~='keybind' and source~='mobile' and source~='gui' then return false end
  if _St.dropEnabled or tick()-state.lastRequest<.45 then return false end
  local ok,jumping=pcall(function()
   if UIS:IsKeyDown(Enum.KeyCode.Space) or UIS:IsKeyDown(Enum.KeyCode.ButtonA) then return true end
   local character=LP.Character;local humanoid=character and character:FindFirstChildOfClass('Humanoid')
   return humanoid and humanoid.Jump==true
  end)
  if ok and jumping then return false end
  local character=LP.Character
  local root=character and character:FindFirstChild('HumanoidRootPart')
  local humanoid=character and character:FindFirstChildOfClass('Humanoid')
  if not root or not humanoid or root.Anchored or (humanoid.Health and humanoid.Health<=0) or bridge.closed then return false end
  state.lastRequest=tick();state.authorizedUntil=tick()+2.5
  _G._SecretAuthorizedDropUntil=state.authorizedUntil;_G._YZNAuthorizedDropUntil=state.authorizedUntil
  return true
 end
 local function target(object,key)
  if key~='AssemblyLinearVelocity' and key~='Velocity' then return false end
  if not state.enabled or bridge.closed or checkcaller() or bridge.IsDropAuthorized() then return false end
  return typeof(object)=='Instance' and object:IsA('BasePart') and object.Name=='HumanoidRootPart' and LP.Character~=nil and object:IsDescendantOf(LP.Character)
 end
 function bridge.StartAntiDrop()
  if state.installed then state.enabled=true;state.error=nil;return true end
  for _,name in ipairs({'getrawmetatable','setreadonly','newcclosure','checkcaller'}) do
   local available=name=='getrawmetatable' and getrawmetatable or name=='setreadonly' and setreadonly or name=='newcclosure' and newcclosure or name=='checkcaller' and checkcaller
   if type(available)~='function' then state.error='Anti Drop requires '..name..' support';state.enabled=false;return false,state.error end
  end
  local ok,result=pcall(function()
   local mt=getrawmetatable(game)
   local previousIndex,previousNewIndex=mt.__index,mt.__newindex
   assert(type(previousIndex)=='function' or type(previousIndex)=='table','Unsupported index hook')
   assert(type(previousNewIndex)=='function' or type(previousNewIndex)=='table','Unsupported newindex hook')
   local readHook=newcclosure(function(object,key)
    if (key=='AssemblyLinearVelocity' or key=='Velocity') and target(object,key) then return state.spoofed end
    if type(previousIndex)=='function' then return previousIndex(object,key) end
    return previousIndex[key]
   end)
   local writeHook=newcclosure(function(object,key,value)
    if (key=='AssemblyLinearVelocity' or key=='Velocity') and target(object,key) then state.spoofed=value;return end
    if type(previousNewIndex)=='function' then return previousNewIndex(object,key,value) end
    previousNewIndex[key]=value
   end)
   local changed,err=pcall(function()
    setreadonly(mt,false);mt.__index=readHook;mt.__newindex=writeHook;setreadonly(mt,true)
   end)
   if not changed then
    pcall(function()
     setreadonly(mt,false)
     if mt.__index==readHook then mt.__index=previousIndex end
     if mt.__newindex==writeHook then mt.__newindex=previousNewIndex end
     setreadonly(mt,true)
    end)
    error(err)
   end
   state.mt=mt;state.oldIndex=previousIndex;state.oldNewIndex=previousNewIndex;state.readHook=readHook;state.writeHook=writeHook
  end)
  state.installed=ok;state.enabled=ok;state.error=not ok and tostring(result) or nil
  return ok,state.error
 end
 function bridge.StopAntiDrop()
  -- Soft-disable: never rip out a newer speed/game hook that chained over this one.
  state.enabled=false
 end
 function bridge.DestroyAntiDrop()
  state.enabled=false;state.authorizedUntil=0
  _G._SecretAuthorizedDropUntil=0;_G._YZNAuthorizedDropUntil=0
  if not state.installed then return end
  pcall(function()
   setreadonly(state.mt,false)
   if state.mt.__index==state.readHook then state.mt.__index=state.oldIndex end
   if state.mt.__newindex==state.writeHook then state.mt.__newindex=state.oldNewIndex end
   setreadonly(state.mt,true)
  end)
 end
end)();


 _G._VH_AntiDrop=bridge
 _G._VH_AntiDropCleanup=function()
  bridge.closed=true;bridge.DestroyAntiDrop()
 end
 local ok,err=bridge.StartAntiDrop()
 if not ok then warn("[CRIMSON / K7 Anti Drop] "..tostring(err))end
end

local _wfConns={};local _dropConn=nil;local function disableOtherCollisions() for _,plr in ipairs(_PL:GetPlayers())do if plr~=LP and plr.Character then for _,part in ipairs(plr.Character:GetChildren())do if part:IsA("BasePart")then part.CanCollide=false end end end end end
local function runStandDrop()
if _St.dropEnabled then return end;_St.dropEnabled=true
local _dropSafe=nil
do local c=LP.Character;local root=c and c:FindFirstChild(_HR);if root and root.Position.Y>-50 then _dropSafe=root.CFrame end end
local colConn=_RS.Stepped:Connect(function()
if not _St.dropEnabled then return end;disableOtherCollisions()
end)
_ti(_wfConns,colConn)
local flingThread=coroutine.create(function()
while _St.dropEnabled do
_RS.Heartbeat:Wait();local c=LP.Character;local root=c and c:FindFirstChild(_HR);if not root then break end;local vel=_readRootVelocity(root);_setNamedVectorLinearVelocity(root,"VampireStandDrop",vel*10000+_V3(0,10000,0));_RS.RenderStepped:Wait();if root and root.Parent then _setNamedVectorLinearVelocity(root,"VampireStandDrop",vel)end;_RS.Stepped:Wait();if root and root.Parent then _setNamedVectorLinearVelocity(root,"VampireStandDrop",vel+_V3(0,0.1,0))end
end
end)
_ti(_wfConns,flingThread);coroutine.resume(flingThread)
task.delay(0.1,function()
_St.dropEnabled=false
for _,c in ipairs(_wfConns)do
if typeof(c)=="RBXScriptConnection"then c:Disconnect()
elseif type(c)=="thread"then pcall(coroutine.close,c)end
end
_wfConns={}
_td(function()
local c=LP.Character;local root=c and c:FindFirstChild(_HR)
if root then _stopNamedVectorLinearVelocity(root,"VampireStandDrop")end
if root and _dropSafe and root.Position.Y<-80 then
root.CFrame=_dropSafe+_V3(0,5,0);_pulseNamedVectorLinearVelocity(root,"VampireBrake",Vector3.zero,0.12)
end
end)
end)
end
local _jumpDropState={active=false}
local JUMP_HOLD_TIME=0.18
local JUMP_VELOCITY=155
local function finishJumpDrop()
if _dropConn then _dropConn:Disconnect();_dropConn=nil end
_jumpDropState.active=false;_St.dropEnabled=false;if _sbr.drop then _sbr.drop.setOn(false)end
end
local function runJumpDrop()
if _jumpDropState.active then return end
_jumpDropState.active=true;_St.dropEnabled=true;if _sbr.drop then _sbr.drop.setOn(true)end
_G._RaVeDropToken=(_G._RaVeDropToken or 0)+1
local dropToken=_G._RaVeDropToken
local char=LP.Character
local root=char and char:FindFirstChild("HumanoidRootPart")
if not char or not root then finishJumpDrop();return end
local rayParams=_G._RaVeDropRayParams
if not rayParams then
rayParams=RaycastParams.new();rayParams.FilterType=Enum.RaycastFilterType.Exclude;rayParams.RespectCanCollide=true;_G._RaVeDropRayParams=rayParams
end
rayParams.FilterDescendantsInstances={char}
local initialFloor=workspace:Raycast(root.Position+Vector3.new(0,0.35,0),Vector3.new(0,-2000,0),rayParams)
if not initialFloor then finishJumpDrop();return end
local savedRotation=root.CFrame.Rotation
local savedX,savedZ=root.Position.X,root.Position.Z
local startedAt=tick()
_dropConn=_RS.Heartbeat:Connect(function()
local currentRoot=char and char:FindFirstChild("HumanoidRootPart")
local humanoid=char and char:FindFirstChildOfClass("Humanoid")
if dropToken~=_G._RaVeDropToken or not currentRoot or not humanoid or humanoid.Health<=0 then finishJumpDrop();return end
if tick()-startedAt>=JUMP_HOLD_TIME then
if _dropConn then _dropConn:Disconnect();_dropConn=nil end
rayParams.FilterDescendantsInstances={char}
local rayResult=workspace:Raycast(currentRoot.Position+Vector3.new(0,0.35,0),Vector3.new(0,-2000,0),rayParams)
local surface=rayResult or initialFloor
if surface then
local offset=humanoid.HipHeight+(currentRoot.Size.Y*0.5)+0.20
currentRoot.CFrame=CFrame.new(savedX,surface.Position.Y+offset,savedZ)*savedRotation
currentRoot.AssemblyLinearVelocity=Vector3.zero
currentRoot.AssemblyAngularVelocity=Vector3.zero
end
_jumpDropState.active=false;_St.dropEnabled=false;if _sbr.drop then _sbr.drop.setOn(false)end
return
end
currentRoot.AssemblyLinearVelocity=Vector3.new(0,JUMP_VELOCITY,0)
end)
end
runDropBrainrot=function(source)
if _St.dropEnabled then return end
local anti=_G._VH_AntiDrop
if anti and anti.AntiDropState.enabled and not anti.AuthorizeDrop(source or "gui")then return end
local wasAutoTp=_St.autoTpDownEnabled==true
if wasAutoTp then _St.autoTpDownEnabled=false end
task.delay(0.35,function()if wasAutoTp then _St.autoTpDownEnabled=true end end)
if _St.dropType=="Jump Drop"then runJumpDrop()else runStandDrop()end
end
stopDropBrainrot=function()
_G._RaVeDropToken=(_G._RaVeDropToken or 0)+1;finishJumpDrop()
for _,c in ipairs(_wfConns)do
if typeof(c)=="RBXScriptConnection"then c:Disconnect()
elseif type(c)=="thread"then pcall(coroutine.close,c)end
end
_wfConns={};local char=LP.Character;local root=char and char:FindFirstChild(_HR);if root then _stopNamedVectorLinearVelocity(root,"VampireStandDrop")end
end
LP.CharacterRemoving:Connect(stopDropBrainrot)
do
local resetRemote=nil;local RESET_GUID="f888ee6e-c86d-46e1-93d7-0639d6635d42"
-- Re-run cleanup: disconnect stale connections and validate cached remote
if _G.__VR then for _,c in pairs(_G.__VR.conns or {})do pcall(function()c:Disconnect()end)end end
_G.__VR=_G.__VR or {};_G.__VR.conns={}
-- Validate any cached remote from a previous server
if _G.__VR.remote then
local ok=false
pcall(function()
local net=game:GetService("ReplicatedStorage"):FindFirstChild("Packages")
net=net and net:FindFirstChild("Net")
ok=net~=nil and _G.__VR.remote.Parent==net
end)
if ok then resetRemote=_G.__VR.remote
else _G.__VR.remote=nil;_G.__VR.hooked=false end
end
-- Hook once: unhook the moment we capture the remote to avoid taxing every FireServer call
if not resetRemote and not _G.__VR.hooked then
_G.__VR.hooked=true
pcall(function()
local target=_I("RemoteEvent").FireServer
local o;o=hookfunction(target,newcclosure(function(self,...)
if not _G.__VR.remote then
local nm;pcall(function()nm=self.Name end)
if type(nm)=="string"and nm:sub(1,3)=="RE/"then
_G.__VR.remote=self;resetRemote=self
task.defer(function()
local restore=restorefunction or(debug and debug.restorefunction)
if restore then pcall(restore,target)end
end)
end
end
return o(self,...)
end))
end)
end
-- Fallback: only search ReplicatedStorage.Packages.Net, not the full game tree
_ts(function()
_tw(2)
if resetRemote or _G.__VR.remote then if _G.__VR.remote then resetRemote=_G.__VR.remote end;return end
pcall(function()
local net=game:GetService("ReplicatedStorage"):FindFirstChild("Packages")
net=net and net:FindFirstChild("Net")
if not net then return end
for _,d in ipairs(net:GetChildren())do
if d:IsA("RemoteEvent")and d.Name:sub(1,3)=="RE/"then resetRemote=d;_G.__VR.remote=d;break end
end
end)
end)
-- instaReset: detects by character swap (not Health), fires sparingly, busy-guarded
local _resetBusy=false
function instaReset()
if _resetBusy then return end;_resetBusy=true
_ts(function()
if not resetRemote then
local w=0
while not resetRemote and w<1.5 do w=w+_tw();if _G.__VR.remote then resetRemote=_G.__VR.remote end end
end
if not resetRemote then _resetBusy=false;return end
local oldChar=LP.Character
local MAX_FIRES=_G.__VR.maxFires or 6
local GAP=_G.__VR.gap or 0.06
for _=1,MAX_FIRES do
if LP.Character~=oldChar then break end
pcall(function()resetRemote:FireServer(RESET_GUID,LP,"balloon")end)
local t=0;while LP.Character==oldChar and t<GAP do t=t+_tw()end
end
local t=0;while LP.Character==oldChar and t<5 do t=t+_tw()end
_resetBusy=false
end)
end
end
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

doTpDown=function()
    pcall(function()
        local character = LocalPlayer.Character
        if not character then return end

        local root = character:FindFirstChild("HumanoidRootPart")
        if not root then return end

        local _, yaw = root.CFrame:ToEulerAnglesYXZ()

        root.CFrame =
            CFrame.new(root.Position.X, -7, root.Position.Z)
            * CFrame.Angles(0, yaw, 0)

        root.Velocity = Vector3.zero
    end)
end
local MIRROR_TP_DROP_THRESHOLD=3
local mirrorTPPreviousY={}
local mirrorTPLastTeleport=0

local function mirrorTPAimbotActive()
return _St.autoBatToggled==true or _St.desyncAimbotEnabled==true
end

local function mirrorTPTeleportDown()
local character=LP.Character
local rootPart=character and character:FindFirstChild(_HR)
local humanoid=character and character:FindFirstChildOfClass(_HM)

if not rootPart or not humanoid or humanoid.Health<=0 then
return
end

local now=tick()
if now-mirrorTPLastTeleport<0.08 then
return
end

mirrorTPLastTeleport=now
pcall(function()
doTpDown()
end)
end

_RS.Heartbeat:Connect(function()
if not _St.mirrorTPDownEnabled or not mirrorTPAimbotActive()then
table.clear(mirrorTPPreviousY)
return
end

for _,player in ipairs(_PL:GetPlayers())do
if player~=LP and player.Character then
local enemyRoot=player.Character:FindFirstChild(_HR)

if enemyRoot then
local currentY=enemyRoot.Position.Y
local previousY=mirrorTPPreviousY[player.UserId]

if previousY and previousY-currentY>=MIRROR_TP_DROP_THRESHOLD then
pcall(mirrorTPTeleportDown)
table.clear(mirrorTPPreviousY)
return
end

mirrorTPPreviousY[player.UserId]=currentY
end
end
end
end)

startAutoTpDown=function()
if Conns.autoTpDown then
Conns.autoTpDown:Disconnect()
Conns.autoTpDown=nil
end
Conns.autoTpDown=_RS.Heartbeat:Connect(function()
if not _St.autoTpDownEnabled then return end
local c=LP.Character
local root=c and c:FindFirstChild("HumanoidRootPart")
if not root then return end
if root.Position.Y>=math.abs(_St.tpDownHeight)then
root.CFrame=CFrame.new(root.Position.X,-8.80,root.Position.Z)
_stopWalkLinearVelocity(root);_pulseNamedVectorLinearVelocity(root,"VampireBrake",Vector3.zero,0.12);root.AssemblyAngularVelocity=Vector3.zero
end
end)
end
stopAutoTpDown=function()
_St.autoTpDownEnabled=false
if Conns.autoTpDown then
Conns.autoTpDown:Disconnect()
Conns.autoTpDown=nil
end
end
end
do
local BAT_COUNTER_SLAP_LIST={"Bat","Slap","Iron Slap","Gold Slap","Diamond Slap","Emerald Slap","Ruby Slap","Dark Matter Slap","Flame Slap","Nuclear Slap","Galaxy Slap","Glitched Slap"}
local function findBatForCounter()
local c=LP.Character;if not c then return nil end;local bp=LP:FindFirstChildOfClass("Backpack");for _,name in ipairs(BAT_COUNTER_SLAP_LIST)do local t=c:FindFirstChild(name)or(bp and bp:FindFirstChild(name));if t then return t end end
for _,ch in ipairs(c:GetChildren())do if ch:IsA("Tool")and ch.Name:lower():find("bat")then return ch end end;if bp then for _,ch in ipairs(bp:GetChildren())do if ch:IsA("Tool")and ch.Name:lower():find("bat")then return ch end end end
return nil
end
local function swingBatForCounter(bat,char)
local hum2=char:FindFirstChildOfClass(_HM);if bat.Parent~=char then if hum2 then pcall(function()hum2:EquipTool(bat)end)end;_tw(0.05)end;local remote=bat:FindFirstChildOfClass("RemoteEvent")or bat:FindFirstChildOfClass("RemoteFunction")
if remote and remote:IsA("RemoteEvent")then
pcall(function()remote:FireServer()end);_tw(0.15);pcall(function()remote:FireServer()end)
else pcall(function()bat:Activate()end);_tw(0.15);pcall(function()bat:Activate()end)end
end
local Conns_batCounter=nil
startBatCounter=function()
if Conns_batCounter then return end
local seenHit=_batHitSequence
Conns_batCounter=game:GetService("RunService").Heartbeat:Connect(function()
if not _St.autoSwingEnabled or(not _St.autoBatToggled and not _St.desyncAimbotEnabled)or not _St.batCounterEnabled or _batHitSequence==seenHit then return end;seenHit=_batHitSequence;if batCounterDebounce then return end;local char=LP.Character;if not char then return end;batCounterDebounce=true
_ts(function()
local bat=findBatForCounter();if bat then swingBatForCounter(bat,char)end;_tw(0.5);batCounterDebounce=false
end)
end)
end
stopBatCounter=function() if Conns_batCounter then Conns_batCounter:Disconnect();Conns_batCounter=nil end;batCounterDebounce=false end
end
do
local BYPASS_SLAP_LIST={
"Bat","Slap","Iron Slap","Gold Slap","Diamond Slap",
"Emerald Slap","Ruby Slap","Dark Matter Slap","Flame Slap",
"Nuclear Slap","Galaxy Slap","Glitched Slap"
}
local bypassHitCD=false;local bypassSwingCD=0.35;local bypassHitDist=8
local function findBatV1()
local char=LP.Character;if not char then return nil end;for _,name in ipairs(BYPASS_SLAP_LIST)do local t=char:FindFirstChild(name);if t and t:IsA("Tool")then return t end end;local bp=LP:FindFirstChild("Backpack")
if bp then
for _,name in ipairs(BYPASS_SLAP_LIST)do
local t=bp:FindFirstChild(name)
if t and t:IsA("Tool")then
local hum=char:FindFirstChildOfClass(_HM);if hum then pcall(function()hum:EquipTool(t)end)end
return t
end
end
end
for _,ch in ipairs(char:GetChildren())do
if ch:IsA("Tool")and(ch.Name:lower():find("bat")or ch.Name:lower():find("slap"))then
return ch
end
end
return nil
end
local autoSwingLast=0

_RS.Heartbeat:Connect(function()
if not _St.autoSwingEnabled then return end
if not _St.autoBatToggled and not _St.desyncAimbotEnabled then return end

local now=tick()
if now-autoSwingLast<0.08 then return end

local character=LP.Character
local humanoid=character and character:FindFirstChildOfClass(_HM)
if not character or not humanoid or humanoid.Health<=0 then return end

local bat=findBatV1()
if not bat then return end

if bat.Parent~=character then
pcall(function()
humanoid:EquipTool(bat)
end)
end

autoSwingLast=now
pcall(function()
bat:Activate()
end)
end)

local function trySwingV1()
if bypassHitCD then return end;bypassHitCD=true
pcall(function()
local char=LP.Character
if char then
local bat=findBatV1()
if bat then
if bat.Parent~=char then local hum=char:FindFirstChildOfClass(_HM);if hum then pcall(function()hum:EquipTool(bat)end)end end
pcall(function()bat:Activate()end)
end
end
end)
task.delay(bypassSwingCD,function()bypassHitCD=false end)
end
local function getClosestTargetV1()
local root=LP.Character and LP.Character:FindFirstChild(_HR);if not root then return nil,_mh end;local closest,minDist=nil,_mh
for _,plr in ipairs(_PL:GetPlayers())do
if plr~=LP and plr.Character then
local tRoot=plr.Character:FindFirstChild(_HR);local hum=plr.Character:FindFirstChildOfClass(_HM);if tRoot and hum and hum.Health>0 then local dist=(tRoot.Position-root.Position).Magnitude;if dist<minDist then minDist=dist;closest=tRoot end end
end
end
return closest,minDist
end
local function startBatAimbotV1()
if Conns.batAimbot then Conns.batAimbot:Disconnect()end;local hum0=LP.Character and LP.Character:FindFirstChildOfClass(_HM);if hum0 then hum0.AutoRotate=false end
Conns.batAimbot=_RS.RenderStepped:Connect(function(dt)
if not _St.autoBatToggled then return end;local char=LP.Character;if not char then return end;local root=char:FindFirstChild(_HR);if not root then return end;local hum=char:FindFirstChildOfClass(_HM);if not hum then return end;if not char:FindFirstChildOfClass("Tool")then local bat=findBatV1();if bat then pcall(function()hum:EquipTool(bat)end)end end
local target,targetDist=getClosestTargetV1();if not target then _setNamedVectorLinearVelocity(root,"VampireBat",Vector3.zero);return end;local myPos=root.Position;local targetPos=target.Position;local direction=targetPos-myPos;local flatDir=_V3(direction.X,0,direction.Z);if flatDir.Magnitude>0 then flatDir=flatDir.Unit else flatDir=Vector3.zero end;local chaseSpeed=_St.autoBatSpeed
local desiredHeight=targetPos.Y+3.7;local yVel=(desiredHeight-myPos.Y)*19.5;if hum.FloorMaterial~=Enum.Material.Air then yVel=_mx(yVel,13)end;yVel=_mc(yVel,-70,110);local safeHorizontal,wallBlocked=_resolveCollisionHorizontal(root,_V3(flatDir.X*chaseSpeed,0,flatDir.Z*chaseSpeed),dt);local desiredVel=_V3(safeHorizontal.X,yVel,safeHorizontal.Z);local batLV=_getNamedVectorLinearVelocity(root,"VampireBat");if batLV then local nextVelocity=wallBlocked and desiredVel or batLV.VectorVelocity:Lerp(desiredVel,0.8);_setNamedVectorLinearVelocity(root,"VampireBat",nextVelocity)end;local toTarget=targetPos-myPos
if toTarget.Magnitude>0.1 then
local goalCF=CFrame.lookAt(myPos,targetPos);local diffCF=root.CFrame:Inverse()*goalCF;local rx,ry,rz=diffCF:ToEulerAnglesXYZ();rx=_mc(rx,-2.5,2.5);ry=_mc(ry,-2.5,2.5);rz=_mc(rz,-2.5,2.5);root.AssemblyAngularVelocity=root.CFrame:VectorToWorldSpace(wallBlocked and _V3(0,ry*42,0)or _V3(rx*42,ry*42,rz*42))
end
if _St.autoSwingEnabled and targetDist<=bypassHitDist then trySwingV1()end
end)
end
local function stopBatAimbotV1()
if Conns.batAimbot then Conns.batAimbot:Disconnect();Conns.batAimbot=nil end;local c=LP.Character;local root=c and c:FindFirstChild(_HR);if root then _stopNamedVectorLinearVelocity(root,"VampireBat");_pulseNamedVectorLinearVelocity(root,"VampireBrake",Vector3.zero,0.12);root.AssemblyAngularVelocity=Vector3.zero end;local hum2=c and c:FindFirstChildOfClass(_HM)
if hum2 then
hum2.AutoRotate=true;hum2.PlatformStand=false
pcall(function()hum2:ChangeState(_HST.GettingUp)end)
end
bypassHitCD=false
end
local circleLastTargetPos,circleTargetVel;local circleOrigWalkSpeed,circleOrigJumpPower;local circlePredSphere
local function circleGetNearest()
local char=LP.Character;if not char then return nil end;local root=char:FindFirstChild(_HR);if not root then return nil end;local myPos=root.Position;local nearest,bestDist=nil,_mh
for _,p in ipairs(_PL:GetPlayers())do
if p~=LP and p.Character then
local oRoot=p.Character:FindFirstChild(_HR);if oRoot then local d=(myPos-oRoot.Position).Magnitude;if d<bestDist then bestDist=d;nearest=p end end
end
end
return nearest
end
local function circleCreateSphere()
if circlePredSphere then circlePredSphere:Destroy()end;circlePredSphere=_I("Part");circlePredSphere.Shape=Enum.PartType.Ball;circlePredSphere.Size=_V3(2,2,2);circlePredSphere.Anchored=true;circlePredSphere.CanCollide=false;circlePredSphere.Material=Enum.Material.Neon;circlePredSphere.Color=_C(0,150,255);circlePredSphere.Transparency=1;circlePredSphere.Parent=workspace
return circlePredSphere
end
local function startBatAimbotV2()
if Conns.batAimbot then Conns.batAimbot:Disconnect()end;local char=LP.Character;if not char then return end;local hum=char:FindFirstChildOfClass(_HM);local root=char:FindFirstChild(_HR)
if not hum or not root then return end;circleOrigWalkSpeed=hum.WalkSpeed;circleOrigJumpPower=hum.JumpPower;hum.WalkSpeed=0;hum.JumpPower=0;if not circlePredSphere then circleCreateSphere()end;circleLastTargetPos=nil;circleTargetVel=nil
Conns.batAimbot=_RS.RenderStepped:Connect(function(dt)
if not _St.autoBatToggled then return end;local ch=LP.Character;if not ch then return end;local rt=ch:FindFirstChild(_HR);if not rt then return end;local hm=ch:FindFirstChildOfClass(_HM);if not hm then return end;local targetPlr=circleGetNearest();if not targetPlr or not targetPlr.Character then _setNamedVectorLinearVelocity(rt,"VampireBat",Vector3.zero);return end;local tRoot=targetPlr.Character:FindFirstChild(_HR);if not tRoot then _setNamedVectorLinearVelocity(rt,"VampireBat",Vector3.zero);return end
local tPos=tRoot.Position;local myPos=rt.Position;if circleLastTargetPos then circleTargetVel=(tPos-circleLastTargetPos)/dt end;circleLastTargetPos=tPos;local shiftLock=LP.CameraMode==Enum.CameraMode.LockFirstPerson;hm.AutoRotate=shiftLock;local predictionVelocity=circleTargetVel or Vector3.zero;local predictionAllowed=_readRootVelocity(tRoot).Magnitude<180;local predPos=tPos+(predictionAllowed and predictionVelocity*0.22 or Vector3.zero)
if not shiftLock then
local toTarget=predPos-myPos
if toTarget.Magnitude>0.1 then
local lookDir=toTarget.Unit;local curLook=rt.CFrame.LookVector;local axis=curLook:Cross(lookDir);local angle=_mas(_mc(axis.Magnitude,-1,1))
if axis.Magnitude>0.01 then
rt.AssemblyAngularVelocity=axis.Unit*angle*80
else
rt.AssemblyAngularVelocity=Vector3.zero
end
end
else
rt.AssemblyAngularVelocity=Vector3.zero
end
local dir=predPos-myPos
if dir.Magnitude>1 then
local wanted=dir.Unit*_St.autoBatSpeed;local safeHorizontal=_resolveCollisionHorizontal(rt,_V3(wanted.X,0,wanted.Z),dt);_setNamedVectorLinearVelocity(rt,"VampireBat",_V3(safeHorizontal.X,wanted.Y,safeHorizontal.Z))
else
local batLV=_getNamedVectorLinearVelocity(rt,"VampireBat");_setNamedVectorLinearVelocity(rt,"VampireBat",_V3(0,batLV and batLV.VectorVelocity.Y*0.5 or 0,0))
end
local swingDist=(tPos-myPos).Magnitude;if _St.autoSwingEnabled and swingDist<=bypassHitDist then trySwingV1()end
end)
end
local function stopBatAimbotV2()
if Conns.batAimbot then Conns.batAimbot:Disconnect();Conns.batAimbot=nil end;if circlePredSphere then circlePredSphere:Destroy();circlePredSphere=nil end;local c=LP.Character
if c then
local hm=c:FindFirstChildOfClass(_HM);if hm then hm.AutoRotate=true;if circleOrigWalkSpeed then hm.WalkSpeed=circleOrigWalkSpeed end;if circleOrigJumpPower then hm.JumpPower=circleOrigJumpPower end;circleOrigWalkSpeed=nil;circleOrigJumpPower=nil end;local rt=c:FindFirstChild(_HR);if rt then _stopNamedVectorLinearVelocity(rt,"VampireBat");_pulseNamedVectorLinearVelocity(rt,"VampireBrake",Vector3.zero,0.12);rt.AssemblyAngularVelocity=Vector3.zero end
end
circleLastTargetPos=nil;circleTargetVel=nil
end
local v3Aim={target=nil,lastPosition=nil,velocity=Vector3.zero,intended=Vector3.zero}
local function startBatAimbotV3()
if Conns.batAimbot then Conns.batAimbot:Disconnect();Conns.batAimbot=nil end;local char=LP.Character;if not char then return end;local hum=char:FindFirstChildOfClass(_HM);local root=char:FindFirstChild(_HR)
if not hum or not root then return end
v3Aim.target=nil;v3Aim.lastPosition=nil;v3Aim.velocity=Vector3.zero;v3Aim.intended=Vector3.zero;hum.AutoRotate=false
Conns.batAimbot=_RS.RenderStepped:Connect(function(dt)
if not _St.autoBatToggled then if Conns.batAimbot then Conns.batAimbot:Disconnect();Conns.batAimbot=nil end;return end
local ch=LP.Character;local rt=ch and ch:FindFirstChild(_HR);local hm=ch and ch:FindFirstChildOfClass(_HM);if not rt or not hm or hm.Health<=0 then return end
hm.AutoRotate=false
local targetPlr=circleGetNearest();local tCh=targetPlr and targetPlr.Character;local tRoot=tCh and tCh:FindFirstChild(_HR);local tHum=tCh and tCh:FindFirstChildOfClass(_HM)
if not tRoot or not tHum or tHum.Health<=0 then v3Aim.target=nil;v3Aim.lastPosition=nil;v3Aim.velocity=Vector3.zero;hm.AutoRotate=true;rt.AssemblyAngularVelocity=Vector3.zero;return end
if v3Aim.target~=tRoot then v3Aim.target=tRoot;v3Aim.lastPosition=tRoot.Position;v3Aim.velocity=Vector3.zero end
local safeDt=math.max(tonumber(dt)or 1/60,1/240);local tPos=tRoot.Position;local measured=(tPos-v3Aim.lastPosition)/safeDt
if measured.Magnitude>150 then measured=measured.Unit*150 end
local hv=Vector3.new(measured.X,0,measured.Z);if hv.Magnitude>80 then hv=hv.Unit*80;measured=Vector3.new(hv.X,measured.Y,hv.Z)end
v3Aim.velocity=v3Aim.velocity:Lerp(measured,0.35);v3Aim.lastPosition=tPos
local motion=v3Aim.velocity;local leadTime=math.clamp(motion.Magnitude/130,0.04,0.12);local hLead=Vector3.new(motion.X,0,motion.Z)*leadTime
if hLead.Magnitude>4 then hLead=hLead.Unit*4 end
local predicted=tPos+hLead+Vector3.new(0,math.clamp(motion.Y*leadTime,-2,2),0);local myPos=rt.Position;local toTarget=predicted-myPos
if toTarget.Magnitude>0.01 then
local look=rt.CFrame.LookVector;local axis=look:Cross(toTarget.Unit);local angle=math.acos(math.clamp(look:Dot(toTarget.Unit),-1,1))
if axis.Magnitude<=0.01 and angle>1 then axis=rt.CFrame.UpVector end
if axis.Magnitude>0.01 then rt.AssemblyAngularVelocity=axis.Unit*math.min(angle*80,120)else rt.AssemblyAngularVelocity=Vector3.zero end
end
if toTarget.Magnitude>1 then
local speed=math.clamp(tonumber(_St.autoBatSpeed)or 58,1,120);local desired=motion+toTarget*10;if desired.Magnitude>speed then desired=desired.Unit*speed end
rt.AssemblyLinearVelocity=desired;v3Aim.intended=desired
else
local y=rt.AssemblyLinearVelocity.Y*0.5;rt.AssemblyLinearVelocity=Vector3.new(0,y,0);v3Aim.intended=Vector3.new(0,y,0)
end
local vel=rt.AssemblyLinearVelocity;if math.abs(vel.X)>350 or math.abs(vel.Z)>350 then rt.AssemblyLinearVelocity=v3Aim.intended end
local swingDist=(tPos-myPos).Magnitude;if _St.autoSwingEnabled and swingDist<=bypassHitDist then trySwingV1()end
end)
end
local function stopBatAimbotV3()
if Conns.batAimbot then Conns.batAimbot:Disconnect();Conns.batAimbot=nil end
local function recover()
local c=LP.Character;if not c then return end;local hm=c:FindFirstChildOfClass(_HM);local rt=c:FindFirstChild(_HR)
if rt then pcall(function()local y=rt.AssemblyLinearVelocity.Y;if y>40 then y=20 elseif y<-80 then y=-40 end;rt.AssemblyLinearVelocity=Vector3.new(0,y*0.35,0);rt.AssemblyAngularVelocity=Vector3.zero end)end
if hm then pcall(function()hm.AutoRotate=true;hm.PlatformStand=false;local st=hm:GetState();if st==Enum.HumanoidStateType.Physics or st==Enum.HumanoidStateType.Ragdoll or st==Enum.HumanoidStateType.FallingDown or st==Enum.HumanoidStateType.Flying then hm:ChangeState(Enum.HumanoidStateType.GettingUp)end end)end
end
recover();_td(function()_tw();recover()end)
v3Aim.target=nil;v3Aim.lastPosition=nil;v3Aim.velocity=Vector3.zero;v3Aim.intended=Vector3.zero
end
startBatAimbot=function(_droppedAlready)
if not _droppedAlready and isHoldingBrainrot and isHoldingBrainrot()then
if _St.safeModeEnabled then _St.autoBatToggled=false;if setAutoBat then setAutoBat(false)end;if _sbr and _sbr.aimbot then _sbr.aimbot.setOn(false)end;return end
if _St.dropBrainrotMode then if runDropBrainrot then pcall(runDropBrainrot)end;_td(function()_tw(0.22);if _St.autoBatToggled then startBatAimbot(true)end end);return end
end
if _St.autoBatVersion=="v3"then
startBatAimbotV3()
elseif _St.autoBatVersion=="v2"then
startBatAimbotV2()
else
startBatAimbotV1()
end
end
stopBatAimbot=function()
if _St.autoBatVersion=="v3"then
stopBatAimbotV3()
elseif _St.autoBatVersion=="v2"then
stopBatAimbotV2()
else
stopBatAimbotV1()
end
end
end
do
local _desyncCooldown=false
local function desyncGetBat()
local char=LP.Character;if not char then return nil end;local tool=char:FindFirstChild("Bat");if tool then return tool end;local bp=LP:FindFirstChild("Backpack");if bp then tool=bp:FindFirstChild("Bat");if tool then tool.Parent=char;return tool end end
return nil
end
local function desyncTryHit()
if _desyncCooldown then return end;_desyncCooldown=true
pcall(function()
local bat=desyncGetBat();if bat then bat:Activate();local ev=bat:FindFirstChildWhichIsA("RemoteEvent");if ev then ev:FireServer()end end
end)
task.delay(0.08,function()_desyncCooldown=false end)
end
local function desyncGetClosest()
if not hrp then return nil,_mh end;local cp,cd=nil,_mh
for _,p in pairs(_PL:GetPlayers())do
if p~=LP and p.Character then
local tr=p.Character:FindFirstChild(_HR);if tr and tr.Position.Y>-30 then local d=(hrp.Position-tr.Position).Magnitude;if d<cd then cd=d;cp=p end end
end
end
return cp,cd
end
startDesyncAimbot=function(_droppedAlready)
if not _droppedAlready and isHoldingBrainrot and isHoldingBrainrot()then
if _St.safeModeEnabled then _St.desyncAimbotEnabled=false;if setDesyncAimbot then setDesyncAimbot(false)end;if _sbr and _sbr.tpDesync then _sbr.tpDesync.setOn(false)end;return end
if _St.dropBrainrotMode then if runDropBrainrot then pcall(runDropBrainrot)end;_td(function()_tw(0.22);if _St.desyncAimbotEnabled then startDesyncAimbot(true)end end);return end
end
if Conns.desyncAimbot then return end
Conns.desyncAimbot=game:GetService("RunService").Heartbeat:Connect(function()
if not(_St.desyncAimbotEnabled and h and hrp)then return end;local target=desyncGetClosest()
local locked=false
if target and target.Character then
local tr=target.Character:FindFirstChild(_HR)
if tr and tr.Position.Y>-30 then
locked=true
if sethiddenproperty then
pcall(function()sethiddenproperty(hrp,"PhysicsRepRootPart",tr)end)
end
local targetPos=tr.Position+_V3(0,0.9,0);if(hrp.Position-targetPos).Magnitude>8 then hrp.CFrame=_CF(targetPos)end;local cam=workspace.CurrentCamera;if cam then cam.CFrame=_CF(cam.CFrame.Position,tr.Position)end;desyncTryHit()
end
end
if not locked and sethiddenproperty then
pcall(function()sethiddenproperty(hrp,"PhysicsRepRootPart",hrp)end)
end
end)
end
stopDesyncAimbot=function() if Conns.desyncAimbot then Conns.desyncAimbot:Disconnect();Conns.desyncAimbot=nil end;_desyncCooldown=false;if sethiddenproperty and hrp then pcall(function()sethiddenproperty(hrp,"PhysicsRepRootPart",hrp)end)end end
end
function _VH_forceAimbotOff() if _St.autoBatToggled then _St.autoBatToggled=false;if setAutoBat then setAutoBat(false)end;if _sbr and _sbr.aimbot then _sbr.aimbot.setOn(false)end;stopBatAimbot() end end
function _VH_forceDesyncOff() if _St.desyncAimbotEnabled then _St.desyncAimbotEnabled=false;if setDesyncAimbot then setDesyncAimbot(false)end;if _sbr and _sbr.tpDesync then _sbr.tpDesync.setOn(false)end;stopDesyncAimbot() end end
do
local function findMedusa()
local char=LP.Character;if not char then return nil end;for _,tool in ipairs(char:GetChildren())do if tool:IsA("Tool")then local tn=tool.Name:lower();if tn:find("medusa")or tn:find("head")or tn:find("stone")then return tool end end end;local bp2=LP:FindFirstChild("Backpack")
if bp2 then for _,tool in ipairs(bp2:GetChildren())do
if tool:IsA("Tool")then local tn=tool.Name:lower();if tn:find("medusa")or tn:find("head")or tn:find("stone")then return tool end end
end end
return nil
end
local function useMedusaCounter()
if _St.medusaDebounce then return end;if tick()-_St.medusaLastUsed<MEDUSA_COOLDOWN then return end;local char=LP.Character;if not char then return end;_St.medusaDebounce=true
local med=findMedusa();if not med then _St.medusaDebounce=false;return end;if med.Parent~=char then local hum2=char:FindFirstChildOfClass(_HM);if hum2 then hum2:EquipTool(med)end end;pcall(function()med:Activate()end) _St.medusaLastUsed=tick();_St.medusaDebounce=false end
local function onAnchorChanged(part)
return part:GetPropertyChangedSignal("Anchored"):Connect(function()
if part.Anchored and part.Transparency==1 then if _St.medusaCounterEnabled then useMedusaCounter()end;if _St.resetBeforeMedEnabled then instaReset()end end
end)
end
setupMedusaCounter=function(char)
stopMedusaCounter();if not char then return end;for _,part in ipairs(char:GetDescendants())do if part:IsA("BasePart")then _ti(Conns.anchor,onAnchorChanged(part))end end
_ti(Conns.anchor,char.DescendantAdded:Connect(function(part)
if part:IsA("BasePart")then _ti(Conns.anchor,onAnchorChanged(part))end
end))
end
stopMedusaCounter=function() for _,c in pairs(Conns.anchor)do pcall(function()c:Disconnect()end)end;Conns.anchor={} end
end
local leftWaypoints={
_V3(-475.25999755859375,-9.140000343322754,92.94999694824219),
_V3(-485.0200134277344,-7.889999866485596,93.62000274658203),
_V3(-477.010009765625,-8.930000305175781,93.06999969482422),
_V3(-475.2699890136719,-6.579999923706055,21.549999237060547),
}
local rightWaypoints={
_V3(-475.2299865722656,-9.010000228881836,28.510000228881836),
_V3(-485.0299987792969,-7.889999866485596,27.790000915527344),
_V3(-476.9200134277344,-8.970000267028809,28.030000686645508),
_V3(-476.17999267578125,-6.099999904632568,97.7300033569336),
}
local ARRIVAL_DISTANCE=1;local CHECKPOINT_3_WAIT=0.1
local _autoFacingHum,_autoFacingRestore=nil,nil;local _autoFacingToken=0
local function _lockAutoFacing()
_autoFacingToken=_autoFacingToken+1;local char=LP.Character;local hum=char and char:FindFirstChildOfClass(_HM);if not hum then return end
if _autoFacingHum~=hum then if _autoFacingHum and _autoFacingHum.Parent and _autoFacingRestore~=nil then _autoFacingHum.AutoRotate=_autoFacingRestore end;_autoFacingHum=hum;_autoFacingRestore=hum.AutoRotate end;hum.AutoRotate=false
end
local function _releaseAutoFacing()
_autoFacingToken=_autoFacingToken+1;local token=_autoFacingToken;local hum=_autoFacingHum;local restore=_autoFacingRestore
_td(function()
if token~=_autoFacingToken or hum~=_autoFacingHum then return end
if hum and hum.Parent then local root=hum.Parent:FindFirstChild(_HR);if root then root.AssemblyAngularVelocity=Vector3.zero end;hum.AutoRotate=(restore==nil)and true or restore end;_autoFacingHum=nil;_autoFacingRestore=nil
end)
end
local _walkLV=nil;local _walkLVRoot=nil
local function _getWalkLinearVelocity(root)
    if not _isAliveRoot(root)then return nil end
    if _walkLVRoot~=root or not(_walkLV and _walkLV.Parent==root) then
        if _walkLV and _walkLV.Parent then pcall(function()_walkLV.Enabled=false;_walkLV:Destroy()end) end
        local watt=root:FindFirstChild("VampireWalkAttachment")
        if not(watt and watt:IsA("Attachment")) then watt=_I("Attachment");watt.Name="VampireWalkAttachment";watt.Parent=root end
        local wlv=root:FindFirstChild("VampireWalkLinearVelocity")
        if not(wlv and wlv:IsA("LinearVelocity")) then wlv=_I("LinearVelocity");wlv.Name="VampireWalkLinearVelocity";wlv.Parent=root end
        wlv.Attachment0=watt;wlv.RelativeTo=Enum.ActuatorRelativeTo.World;wlv.VelocityConstraintMode=Enum.VelocityConstraintMode.Plane;wlv.PrimaryTangentAxis=_V3(1,0,0);wlv.SecondaryTangentAxis=_V3(0,0,1);pcall(function()wlv.ForceLimitsEnabled=false end);wlv.PlaneVelocity=Vector2.zero;wlv.Enabled=true
        _walkLV=wlv;_walkLVRoot=root
    end
    return _walkLV
end
local function _checkRoofCollision(root,dt)
    local char=LP.Character;if not(char and root and root.Parent)then return false end
    local oldRoofLV=root:FindFirstChild("VampireRoofLinearVelocity");if oldRoofLV then pcall(function()oldRoofLV.Enabled=false;oldRoofLV:Destroy()end)end
    local oldRoofAttachment=root:FindFirstChild("VampireRoofAttachment");if oldRoofAttachment then pcall(function()oldRoofAttachment:Destroy()end)end
    _moveCollisionParams.FilterDescendantsInstances={char}
    local upwardSpeed=math.max(_readRootVelocity(root).Y,0)
    if upwardSpeed<=0.25 then return false end
    local frameTime=math.clamp(dt or(1/60),1/240,1/15)
    local roofDistance=3.05+math.min(upwardSpeed*frameTime,0.9)
    local roofHit=workspace:Raycast(root.Position,_V3(0,roofDistance,0),_moveCollisionParams)
    if not roofHit then return false end
    local hum=char:FindFirstChildOfClass(_HM)
    if hum then hum.Jump=false end
    if root:FindFirstChild("VampireInfJumpLinearVelocity")then _stopNamedVectorLinearVelocity(root,"VampireInfJump")end
    if root:FindFirstChild("VampireStepLinearVelocity")then _stopNamedVectorLinearVelocity(root,"VampireStep")end
    return true
end
local function _stopWalkLinearVelocity(root)
    if _walkLV and _walkLV.Parent then pcall(function()_walkLV.PlaneVelocity=Vector2.zero;_walkLV.Enabled=false;_walkLV:Destroy()end) end
    _walkLV=nil;_walkLVRoot=nil
    if root then local wlv=root:FindFirstChild("VampireWalkLinearVelocity");if wlv then pcall(function()wlv.Enabled=false;wlv:Destroy()end) end end
end
local function _resolveAutoWalkHorizontal(root,desiredVelocity,dt)
    _checkRoofCollision(root,dt)
    local safeVelocity=_resolveCollisionHorizontal(root,desiredVelocity,dt)
    return safeVelocity
end
local PathWalker={};PathWalker.__index=PathWalker
function PathWalker.new(waypoints,name)
local self=setmetatable({},PathWalker);self.waypoints=table.clone(waypoints);self.name=name or"path";self.active=false;self.index=1;self.useCarry=false;self.pauseTime=0;self.connection=nil;self.onComplete=nil
return self
end
function PathWalker:start()
if self.active then return end;if#self.waypoints==0 then return end;self.active=true;self.index=1;self.useCarry=false;self.pauseTime=0
self.connection=_RS.RenderStepped:Connect(function(dt)
if not self.active then return end;local char=LP.Character
if not char then
self:stop()
return
end
local root=char:FindFirstChild(_HR);if not root then return end
if self.index>#self.waypoints then
self:stop();if self.onComplete then self.onComplete() end
return
end
local target=self.waypoints[self.index];local pos=root.Position;local flatDist=(_V3(target.X-pos.X,0,target.Z-pos.Z)).Magnitude
if flatDist<=ARRIVAL_DISTANCE then
if self.index==2 then self.pauseTime=CHECKPOINT_3_WAIT end;self.index=self.index+1;if self.index>2 and not self.useCarry then self.useCarry=true end
return
end
if self.pauseTime>0 then
self.pauseTime=self.pauseTime-dt;local _pwlv=_getWalkLinearVelocity(root);if _pwlv then _pwlv.PlaneVelocity=Vector2.zero end
return
end
local dir=(target-pos)*_V3(1,0,1);dir=dir.Unit;local speed=(self.useCarry or _St.speedToggled)and _St.carrySpeed or _St.normalSpeed;local moveSpeed=_mn(speed,(flatDist/_mx(dt,1/240))*0.8);local safeVelocity=_resolveAutoWalkHorizontal(root,dir*moveSpeed,dt);local _pwlv=_getWalkLinearVelocity(root);if _pwlv then _pwlv.PlaneVelocity=Vector2.new(safeVelocity.X,safeVelocity.Z) end
end)
end
function PathWalker:stop()
self.active=false;if self.connection then self.connection:Disconnect();self.connection=nil end;self.index=1;self.useCarry=false;self.pauseTime=0;local char=LP.Character;if char then local root=char:FindFirstChild(_HR);if root then _stopWalkLinearVelocity(root);_pulseNamedVectorLinearVelocity(root,"VampireBrake",Vector3.zero,0.12);root.AssemblyAngularVelocity=Vector3.zero end end
end
local leftWalker=PathWalker.new(leftWaypoints,"left");leftWalker.onComplete=function() _St.autoLeftEnabled=false;if setAutoLeft then setAutoLeft(false)end;if _sbr and _sbr.autoLeft then _sbr.autoLeft.setOn(false)end;_releaseAutoFacing() end
local rightWalker=PathWalker.new(rightWaypoints,"right");rightWalker.onComplete=function() _St.autoRightEnabled=false;if setAutoRight then setAutoRight(false)end;if _sbr and _sbr.autoRight then _sbr.autoRight.setOn(false)end;_releaseAutoFacing() end
local function velocityWalkTo(targetPos,stopOnArrival,continueIntoNextSegment)
local conn=nil;local arrived=false
conn=_RS.RenderStepped:Connect(function(dt)
if arrived then
if conn then conn:Disconnect()end
return
end
local char=LP.Character
if not char then
if conn then conn:Disconnect()end
return
end
local root=char:FindFirstChild(_HR)
if not root then
if conn then conn:Disconnect()end
return
end
local pos=root.Position;local flatDist=(_V3(targetPos.X-pos.X,0,targetPos.Z-pos.Z)).Magnitude
if flatDist<=ARRIVAL_DISTANCE then
arrived=true;if continueIntoNextSegment then local transitionLV=_getWalkLinearVelocity(root);if transitionLV then transitionLV.PlaneVelocity=Vector2.zero end else _stopWalkLinearVelocity(root);_pulseNamedVectorLinearVelocity(root,"VampireBrake",Vector3.zero,0.12);root.AssemblyAngularVelocity=Vector3.zero end;if stopOnArrival then stopOnArrival()end;if conn then conn:Disconnect()end
return
end
local dir=(targetPos-pos)*_V3(1,0,1);dir=dir.Unit;local speed
if _St.laggerMode==2 then
speed=_St.burstCarrySpeed
elseif _St.laggerMode==1 then
speed=_St.burstNormalSpeed
else
speed=_St.normalSpeed
end
local moveSpeed=_mn(speed,(flatDist/_mx(dt,1/240))*0.8);local safeVelocity=_resolveAutoWalkHorizontal(root,dir*moveSpeed,dt);local _vwlv=_getWalkLinearVelocity(root);if _vwlv then _vwlv.PlaneVelocity=Vector2.new(safeVelocity.X,safeVelocity.Z) end
end)
return conn
end
local leftConn=nil;local rightConn=nil;local leftPhase=1;local rightPhase=1
local _savedWalkSpeed=nil
local function _lockWalk()
local c=LP.Character;local hum=c and c:FindFirstChildOfClass(_HM);if hum then if _savedWalkSpeed==nil then _savedWalkSpeed=hum.WalkSpeed end;hum.WalkSpeed=0 end
end
local function _unlockWalk() local c=LP.Character;local hum=c and c:FindFirstChildOfClass(_HM);if hum and _savedWalkSpeed~=nil then hum.WalkSpeed=_savedWalkSpeed end;_savedWalkSpeed=nil end
startAutoLeft=function(_droppedAlready)
if not _droppedAlready and isHoldingBrainrot and isHoldingBrainrot()then
if _St.safeModeEnabled then _St.autoLeftEnabled=false;if setAutoLeft then setAutoLeft(false)end;if _sbr and _sbr.autoLeft then _sbr.autoLeft.setOn(false)end;return end
if _St.dropBrainrotMode then if runDropBrainrot then pcall(runDropBrainrot)end;_td(function()_tw(0.22);if _St.autoLeftEnabled then startAutoLeft(true)end end);return end
end
_lockWalk();_lockAutoFacing()
if _St.autoPlayMode=="full"then
oldStopAutoLeft();if _St.autoRightEnabled then _St.autoRightEnabled=false;if setAutoRight then setAutoRight(false)end;if _sbr and _sbr.autoRight then _sbr.autoRight.setOn(false)end;stopAutoRight() end;leftWalker:start()
return
end
if leftConn then return end;leftPhase=1
local function stopLeft()
if leftConn then leftConn:Disconnect();leftConn=nil end;_St.autoLeftEnabled=false;leftPhase=1;if setAutoLeft then setAutoLeft(false)end;if _sbr and _sbr.autoLeft then _sbr.autoLeft.setOn(false)end;local char=LP.Character;if char then local root=char:FindFirstChild(_HR);if root then _stopWalkLinearVelocity(root);_pulseNamedVectorLinearVelocity(root,"VampireBrake",Vector3.zero,0.12);root.AssemblyAngularVelocity=Vector3.zero end end;_releaseAutoFacing()
end
local function startPhase1()
leftConn=velocityWalkTo(_V3(POS.L1.X,0,POS.L1.Z),function()
leftPhase=2;if leftConn then leftConn:Disconnect()end
leftConn=velocityWalkTo(_V3(POS.L2.X,0,POS.L2.Z),function()
stopLeft()
end)
end,true)
end
startPhase1()
end
stopAutoLeft=function()
if _St.autoPlayMode=="full"then
leftWalker:stop()
else
if leftConn then leftConn:Disconnect();leftConn=nil end;_St.autoLeftEnabled=false;leftPhase=1;local char=LP.Character;if char then local root=char:FindFirstChild(_HR);if root then _stopWalkLinearVelocity(root);_pulseNamedVectorLinearVelocity(root,"VampireBrake",Vector3.zero,0.12);root.AssemblyAngularVelocity=Vector3.zero end end
end
if not _St.autoRightEnabled then _unlockWalk();_releaseAutoFacing()end
end
startAutoRight=function(_droppedAlready)
if not _droppedAlready and isHoldingBrainrot and isHoldingBrainrot()then
if _St.safeModeEnabled then _St.autoRightEnabled=false;if setAutoRight then setAutoRight(false)end;if _sbr and _sbr.autoRight then _sbr.autoRight.setOn(false)end;return end
if _St.dropBrainrotMode then if runDropBrainrot then pcall(runDropBrainrot)end;_td(function()_tw(0.22);if _St.autoRightEnabled then startAutoRight(true)end end);return end
end
_lockWalk();_lockAutoFacing()
if _St.autoPlayMode=="full"then
oldStopAutoRight();if _St.autoLeftEnabled then _St.autoLeftEnabled=false;if setAutoLeft then setAutoLeft(false)end;if _sbr and _sbr.autoLeft then _sbr.autoLeft.setOn(false)end;stopAutoLeft() end;rightWalker:start()
return
end
if rightConn then return end;rightPhase=1
local function stopRight()
if rightConn then rightConn:Disconnect();rightConn=nil end;_St.autoRightEnabled=false;rightPhase=1;if setAutoRight then setAutoRight(false)end;if _sbr and _sbr.autoRight then _sbr.autoRight.setOn(false)end;local char=LP.Character;if char then local root=char:FindFirstChild(_HR);if root then _stopWalkLinearVelocity(root);_pulseNamedVectorLinearVelocity(root,"VampireBrake",Vector3.zero,0.12);root.AssemblyAngularVelocity=Vector3.zero end end;_releaseAutoFacing()
end
local function startPhase1()
rightConn=velocityWalkTo(_V3(POS.R1.X,0,POS.R1.Z),function()
rightPhase=2;if rightConn then rightConn:Disconnect()end
rightConn=velocityWalkTo(_V3(POS.R2.X,0,POS.R2.Z),function()
stopRight()
end)
end,true)
end
startPhase1()
end
stopAutoRight=function()
if _St.autoPlayMode=="full"then
rightWalker:stop()
else
if rightConn then rightConn:Disconnect();rightConn=nil end;_St.autoRightEnabled=false;rightPhase=1;local char=LP.Character;if char then local root=char:FindFirstChild(_HR);if root then _stopWalkLinearVelocity(root);_pulseNamedVectorLinearVelocity(root,"VampireBrake",Vector3.zero,0.12);root.AssemblyAngularVelocity=Vector3.zero end end
end
if not _St.autoLeftEnabled then _unlockWalk();_releaseAutoFacing()end
end
oldStartAutoLeft=function()end;oldStopAutoLeft=function()end;oldStartAutoRight=function()end;oldStopAutoRight=function()end
do
local _fps={descConn=nil,lightCache=nil,terrainCache=nil,baseParts={},effectsDisabled={}}
local function processFPSObj(v)
pcall(function()
if v:IsA("Model")then v.LevelOfDetail=Enum.ModelLevelOfDetail.Disabled;v.ModelStreamingMode=Enum.ModelStreamingMode.Nonatomic
elseif v:IsA("MeshPart")then
if _fps.baseParts[v]==nil then _fps.baseParts[v]={Material=v.Material,Reflectance=v.Reflectance,CastShadow=v.CastShadow}end;v.CastShadow=false;v.DoubleSided=false;v.RenderFidelity=Enum.RenderFidelity.Performance
elseif v:IsA("BasePart")then
if _fps.baseParts[v]==nil then _fps.baseParts[v]={Material=v.Material,Reflectance=v.Reflectance,CastShadow=v.CastShadow}end;v.CastShadow=false;v.Material=Enum.Material.Plastic;v.Reflectance=0
elseif v:IsA("Fire")or v:IsA("SpotLight")or v:IsA("Smoke")or v:IsA("Sparkles")or v:IsA("ParticleEmitter")or v:IsA("Trail")or v:IsA("Beam")then
if v.Enabled then _ti(_fps.effectsDisabled,v)end;v.Enabled=false
elseif v:IsA("Explosion")then v.BlastPressure=1;v.BlastRadius=1
elseif v:IsA("Attachment")then v.Visible=false end
end)
end
applyFPSBoost=function()
pcall(function()if setfpscap then setfpscap(99999)end end)
pcall(function()if set_fps_cap then set_fps_cap(99999)end end)
pcall(function()if setfflag then setfflag("DFIntTaskSchedulerTargetFps","99999")end end)
local _fpsObjects=workspace:GetDescendants();for i,v in ipairs(_fpsObjects)do processFPSObj(v);if i%180==0 then _tw()end end;_fpsObjects=nil
pcall(function()
local lighting=game:GetService("Lighting");if not _fps.lightCache then _fps.lightCache={GlobalShadows=lighting.GlobalShadows,FogEnd=lighting.FogEnd,Brightness=lighting.Brightness} end
for _,v in pairs(lighting:GetDescendants())do
pcall(function()
if v:IsA("BloomEffect")or v:IsA("BlurEffect")or v:IsA("SunRaysEffect")or v:IsA("DepthOfFieldEffect")or v:IsA("ColorCorrectionEffect")then if v.Enabled then _ti(_fps.effectsDisabled,v)end;v.Enabled=false end
end)
end
lighting.GlobalShadows=false;lighting.FogEnd=9e9;lighting.Brightness=0;local terrain=workspace:FindFirstChildOfClass("Terrain")
if terrain then
if not _fps.terrainCache then _fps.terrainCache={WaterReflectance=terrain.WaterReflectance,WaterTransparency=terrain.WaterTransparency,WaterWaveSize=terrain.WaterWaveSize,WaterWaveSpeed=terrain.WaterWaveSpeed} end;terrain.WaterReflectance=0;terrain.WaterTransparency=0.7;terrain.WaterWaveSize=0;terrain.WaterWaveSpeed=0
end
end)
if _fps.descConn then _fps.descConn:Disconnect()end
_fps.descConn=workspace.DescendantAdded:Connect(function(v)if _St.fpsBoostEnabled then _ts(processFPSObj,v)end end)
end
disableFPSBoost=function()
_St.fpsBoostEnabled=false;if _fps.descConn then _fps.descConn:Disconnect();_fps.descConn=nil end
for part,info in pairs(_fps.baseParts)do
pcall(function()
if part and part.Parent then part.Material=info.Material;part.Reflectance=info.Reflectance;part.CastShadow=info.CastShadow end
end)
end
_fps.baseParts={}
for _,v in ipairs(_fps.effectsDisabled)do
pcall(function()if v and v.Parent then v.Enabled=true end end)
end
_fps.effectsDisabled={}
pcall(function()
local lighting=game:GetService("Lighting");if _fps.lightCache then lighting.GlobalShadows=_fps.lightCache.GlobalShadows;lighting.FogEnd=_fps.lightCache.FogEnd;lighting.Brightness=_fps.lightCache.Brightness;_fps.lightCache=nil end;local terrain=workspace:FindFirstChildOfClass("Terrain")
if terrain and _fps.terrainCache then terrain.WaterReflectance=_fps.terrainCache.WaterReflectance;terrain.WaterTransparency=_fps.terrainCache.WaterTransparency;terrain.WaterWaveSize=_fps.terrainCache.WaterWaveSize;terrain.WaterWaveSpeed=_fps.terrainCache.WaterWaveSpeed;_fps.terrainCache=nil end
end)
end
end
_G.AceStealRadii=_G.AceStealRadii or{Normal=62,Semi=9};_G.AceStealRadii.Semi=9
do
_G.__AceSetupSemiAutoSteal=function()
_G.AceSemiSteal=_G.AceSemiSteal or{};local A=_G.AceSemiSteal;if A.conn then pcall(function()A.conn:Disconnect()end);A.conn=nil end;A.enabled=false;A.holdMin=1.3;A.holdMax=2.6;A.entryDelay=0.3;A.cooldown=0.05
A.primeRange=80;A.radius=9;A.conn=A.conn;A.scanThread=A.scanThread;A.plotSync=A.plotSync or{caches={},connections={}};A.animals=A.animals or{};A.promptCache=A.promptCache or{};A.internalCache=A.internalCache or{};A.state=A.state or{active=false,startTime=0,phase="idle",label="",lastResult="",lastResultTime=0}
local function barSet(p,label)
pcall(function()
if _G.StealBar then _G.StealBar.SetState(label or"STEALING");_G.StealBar.SetProgress(_mc(tonumber(p)or 0,0,1)) end
end)
end
local function barReset()
pcall(function()
if _G.StealBar then _G.StealBar.Reset()end
end)
end
local function rootPart()
local char=LP.Character
return char and(char:FindFirstChild(_HR)or char:FindFirstChild("UpperTorso"))or nil
end
local function splitPath(path)
if typeof(path)=="table"then return path end;local out={};for part in string.gmatch(tostring(path),"[^%.]+")do _ti(out,tonumber(part)or part) end
return out
end
local function resolvePath(path,root)
local current,parent,key=root,nil,nil;for _,part in ipairs(splitPath(path))do parent=current;key=part;current=current and current[part]or nil end
return current,parent,key
end
local function applySyncDiff(_chn,packet)
local cache=A.plotSync.caches[_chn];if typeof(cache)~="table"then return end;local path,action,a,b=packet[1],packet[2],packet[3],packet[4];local current,parent,key=resolvePath(path,cache)
if action=="Changed"then
if parent~=nil then parent[key]=a end
elseif action=="ArrayInsert"then
if current~=nil then _ti(current,b,a)end
elseif action=="ArrayRemoved"then
if current~=nil then _tr(current,b)end
elseif action=="DictionaryInsert"then
if current~=nil then current[b]=a end
elseif action=="DictionaryRemoved"then if current~=nil then current[b]=nil end end
end
local function attachPlotChannel(remote,plots,requestData)
if A.plotSync.connections[remote]then return end;local _chn=tostring(remote.Name);if not plots:FindFirstChild(_chn)then return end
if requestData and A.plotSync.caches[_chn]==nil then
local ok,data=pcall(function()return requestData:InvokeServer(_chn)end)
A.plotSync.caches[_chn]=(ok and typeof(data)=="table")and data or{}
elseif A.plotSync.caches[_chn]==nil then A.plotSync.caches[_chn]={} end
A.plotSync.connections[remote]=remote.OnClientEvent:Connect(function(queue)
for _,packet in ipairs(queue)do applySyncDiff(_chn,packet)end
end)
end
local function ensureSync()
if A.syncReady then return true end
local ok=pcall(function()
local rs=game:GetService("ReplicatedStorage");A.packages=rs:WaitForChild("Packages",10);A.datas=rs:WaitForChild("Datas",10);A.plots=workspace:WaitForChild("Plots",10);if not(A.packages and A.datas and A.plots)then return end;A.animalsData=require(A.datas:WaitForChild("Animals",10));local sync=A.packages:WaitForChild("Synchronizer",10);A.channelFolder=sync:WaitForChild("Channel",10)
A.routeRemote=sync:WaitForChild("CommunicationRoute",10);A.requestData=sync:FindFirstChild("RequestData");for _,child in ipairs(A.channelFolder:GetChildren())do if child:IsA("RemoteEvent")then attachPlotChannel(child,A.plots,A.requestData)end end
A.channelFolder.ChildAdded:Connect(function(child)
if child:IsA("RemoteEvent")then attachPlotChannel(child,A.plots,A.requestData)end
end)
A.routeRemote.OnClientEvent:Connect(function(actions)
for _,action in ipairs(actions)do
local kind,_chn=action[1],tostring(action[2])
if A.plots and A.plots:FindFirstChild(_chn)then
if kind=="ListenerAdded"then
local remote=A.channelFolder and A.channelFolder:FindFirstChild(_chn);if remote and remote:IsA("RemoteEvent")then attachPlotChannel(remote,A.plots,A.requestData)end
elseif kind=="ListenerRemoved"then for remote,conn in pairs(A.plotSync.connections)do if tostring(remote.Name)==_chn then pcall(function()conn:Disconnect()end) A.plotSync.connections[remote]=nil;A.plotSync.caches[_chn]=nil;break end end end end
end
end)
A.syncReady=true
end)
return ok and A.syncReady==true
end
local function getPlotOwner(plot)
local sign=plot and plot:FindFirstChild("PlotSign");local frame=sign and sign:FindFirstChild("SurfaceGui")and sign.SurfaceGui:FindFirstChild(_FR);local label=frame and frame:FindFirstChild(_TL);if not label or label.Text=="Empty Base"then return nil end
return label.Text:gsub("'s [Bb]ase$",""):gsub("%s+$","")
end
local function isMyBaseAnimal(animalData)
if not animalData or not animalData.plot or not A.plots then return false end;local plot=A.plots:FindFirstChild(animalData.plot);if not plot then return false end;local sign=plot:FindFirstChild("PlotSign");local yourBase=sign and sign:FindFirstChild("YourBase")
return yourBase and yourBase:IsA("BillboardGui")and yourBase.Enabled==true
end
local function podiumFor(animalData)
local plot=A.plots and A.plots:FindFirstChild(animalData.plot);local podiums=plot and plot:FindFirstChild("AnimalPodiums")
return podiums and podiums:FindFirstChild(animalData.slot)or nil
end
local function animalPos(animalData)
local podium=podiumFor(animalData)
return podium and podium:GetPivot().Position or nil
end
local function distToAnimal(animalData)
local root=rootPart();local pos=animalPos(animalData)
return root and pos and(root.Position-pos).Magnitude or _mh
end
local function findPromptForAnimal(animalData)
if not animalData then return nil end;local cached=A.promptCache[animalData.uid];if cached and cached.Parent then return cached end;local podium=podiumFor(animalData);local base=podium and podium:FindFirstChild("Base");local spawn=base and base:FindFirstChild("Spawn");local attach=spawn and spawn:FindFirstChild("PromptAttachment");if not attach then return nil end
for _,prompt in ipairs(attach:GetChildren())do
if prompt:IsA("ProximityPrompt")then
A.promptCache[animalData.uid]=prompt
return prompt
end
end
return nil
end
local function scanAllPlots()
if not ensureSync()then return 0 end;local newCache={}
for _,plot in ipairs(A.plots:GetChildren())do
local cache=A.plotSync.caches[plot.Name];local animalList=cache and cache.AnimalList
if typeof(animalList)=="table"then
for slot,animalData in pairs(animalList)do
if type(animalData)=="table"then
local animalName=animalData.Index;local info=A.animalsData and A.animalsData[animalName]
if info then
_ti(newCache,{
name=info.DisplayName or animalName,
plot=plot.Name,
slot=tostring(slot),
uid=plot.Name.."_"..tostring(slot),
})
end
end
end
end
end
A.animals=newCache
return#newCache
end
local function pickClosest()
local root=rootPart();if not root then return nil end;local best,bestDist=nil,_mh;for _,animalData in ipairs(A.animals)do if not isMyBaseAnimal(animalData)then local pos=animalPos(animalData);local dist=pos and(root.Position-pos).Magnitude or _mh;if dist<=(A.primeRange or 80)and dist<bestDist then best,bestDist=animalData,dist end end end
return best
end
local function buildCallbacks(prompt)
if A.internalCache[prompt]then return end;local data={holdCallbacks={},triggerCallbacks={},ready=true};local okHold,holds=pcall(getconnections,prompt.PromptButtonHoldBegan)
if okHold and type(holds)=="table"then for _,conn in ipairs(holds)do if type(conn.Function)=="function"then _ti(data.holdCallbacks,conn.Function)end end end;local okTrigger,triggers=pcall(getconnections,prompt.Triggered)
if okTrigger and type(triggers)=="table"then for _,conn in ipairs(triggers)do if type(conn.Function)=="function"then _ti(data.triggerCallbacks,conn.Function)end end end;if#data.holdCallbacks>0 or#data.triggerCallbacks>0 then A.internalCache[prompt]=data end
end
local function executeSemi(prompt,animalData)
if tick()<_St.stealPausedUntil then return false end
if not prompt or not prompt.Parent or not animalData then return false end;buildCallbacks(prompt);local data=A.internalCache[prompt];if not data or not data.ready then return false end;data.ready=false;A.state.active=true;A.state.startTime=tick();A.state.phase="holding";A.state.label=animalData.name or"Animal"
_ts(function()
local startTime=A.state.startTime;for _,fn in ipairs(data.holdCallbacks)do _ts(function()pcall(fn)end)end;while A.enabled and(A.run==true)and tick()>=_St.stealPausedUntil and tick()-startTime<(A.holdMin or 1.3)do barSet((tick()-startTime)/(A.holdMax or 2.6),"STEALING");_tw() end;A.state.phase="waitingRange";local alreadyInRange=distToAnimal(animalData)<=(tonumber(A.radius)or 10);local fired=false
while A.enabled and(A.run==true)and tick()>=_St.stealPausedUntil and prompt.Parent do
local elapsed=tick()-startTime;if elapsed>(A.holdMax or 2.6)then break end;barSet(elapsed/(A.holdMax or 2.6),"STEALING")
if distToAnimal(animalData)<=(tonumber(A.radius)or 10)then
if not alreadyInRange then _tw(A.entryDelay or 0.3)end
if A.enabled and(A.run==true)then for _,fn in ipairs(data.triggerCallbacks)do _ts(function()pcall(fn)end)end;pcall(function()if _G.AutoCarrySpeed and _G.AutoCarrySpeed.WatchPickup then _G.AutoCarrySpeed.WatchPickup(1.25)end end) fired=true end;break end;_tw()
end
A.state.lastResult=fired and("Stole "..tostring(A.state.label))or("Missed window: "..tostring(A.state.label));A.state.active=false;A.state.phase="idle";A.state.lastResultTime=tick();if fired then barSet(1,"STEALING")end;_tw(A.cooldown or 0.05);data.ready=true;barReset()
end)
return true
end
local function ensureScanThread()
if A.scanThread then return end
A.scanThread=_ts(function()
while _G.AceSemiSteal do if A.enabled or(A.run==true)then pcall(scanAllPlots)end;_tw(5) end
end)
end
_G.AceSemiAutoStealSetRadius=function() A.radius=9;_G.AceStealRadii.Semi=9 end;_G.AceSemiAutoStealStop=function() A.run=false;A.enabled=false;if A.conn then A.conn:Disconnect();A.conn=nil end;A.state.active=false;A.state.phase="idle";barReset() end
_G._VH_abortSteal=function() pcall(function()A.state.active=false;A.state.phase="idle";for _,d in pairs(A.internalCache or{})do if type(d)=="table"then d.ready=true end end;barReset()end);pcall(function()if StealState then StealState.active=false;StealState.phase="idle" end end)end
_G.AceSemiAutoStealStart=function()
A.run=true;_G.AceStealRadii.Semi=9;A.radius=9;A.enabled=true;ensureSync();ensureScanThread();pcall(scanAllPlots);if A.conn then A.conn:Disconnect();A.conn=nil end
A.conn=game:GetService("RunService").Heartbeat:Connect(function()
if not A.enabled then return end;if(A.run~=true)then _G.AceSemiAutoStealStop();return end;if A.state.active then return end;if tick()<_St.stealPausedUntil then return end;local target=pickClosest();if not target then return end;local prompt=findPromptForAnimal(target);if prompt then executeSemi(prompt,target)end
end)
end
_G.AceSemiAutoStealSync=function()
if(A.run==true)and Steal.AutoStealEnabled then
_G.AceSemiAutoStealStart()
else
_G.AceSemiAutoStealStop()
end
end
end
_G.__AceSetupSemiAutoSteal()
end
do
local _RS=game:GetService("ReplicatedStorage");local AnimalsData={};local _plots=workspace:FindFirstChild("Plots")or workspace:WaitForChild("Plots",10);local _syncRemotes=nil;local _plotAnimalSync={caches={},connections={}};local _syncReady=false
pcall(function()
local _Packages=_RS:WaitForChild("Packages",10);local _Datas=_RS:WaitForChild("Datas",10);if _Datas then local animMod=_Datas:FindFirstChild("Animals");if animMod then AnimalsData=require(animMod)end end
if _Packages then
local folder=_Packages:FindFirstChild("Synchronizer")
if folder then
_syncRemotes={
channelFolder=folder:WaitForChild("Channel",10),
routeRemote=folder:WaitForChild("CommunicationRoute",10),
requestData=folder:FindFirstChild("RequestData"),
}
if _syncRemotes.channelFolder and _syncRemotes.routeRemote then _syncReady=true end
end
end
end)
local function _splitSyncPath(path)
if typeof(path)=="table"then return path end;local out={};for part in string.gmatch(tostring(path),"[^%.]+")do _ti(out,tonumber(part)or part) end
return out
end
local function _resolveSyncPath(path,root)
local current,parent,key=root,nil,nil;for _,part in ipairs(_splitSyncPath(path))do parent=current;key=part;current=current and current[part]or nil end
return current,parent,key
end
local function _applyPlotSyncDiff(_chn,packet)
local cache=_plotAnimalSync.caches[_chn];if typeof(cache)~="table"then return end;local path,action,a,b=packet[1],packet[2],packet[3],packet[4];local current,parent,key=_resolveSyncPath(path,cache);if action=="Changed"then if parent~=nil then parent[key]=a end
elseif action=="ArrayInsert"then if current~=nil then _ti(current,b,a)end
elseif action=="ArrayRemoved"then if current~=nil then _tr(current,b)end
elseif action=="DictionaryInsert"then if current~=nil then current[b]=a end
elseif action=="DictionaryRemoved"then if current~=nil then current[b]=nil end end
end
local function _attachPlotChannel(remote)
if _plotAnimalSync.connections[remote]then return end;local _chn=tostring(remote.Name);if not _plots:FindFirstChild(_chn)then return end
if _syncRemotes.requestData and _plotAnimalSync.caches[_chn]==nil then
local ok,data=pcall(function()return _syncRemotes.requestData:InvokeServer(_chn)end)
_plotAnimalSync.caches[_chn]=(ok and typeof(data)=="table")and data or{}
elseif _plotAnimalSync.caches[_chn]==nil then _plotAnimalSync.caches[_chn]={} end
_plotAnimalSync.connections[remote]=remote.OnClientEvent:Connect(function(queue)
for _,packet in ipairs(queue)do _applyPlotSyncDiff(_chn,packet)end
end)
end
local function _detachPlotChannel(_chn) for remote,conn in pairs(_plotAnimalSync.connections)do if tostring(remote.Name)==tostring(_chn)then conn:Disconnect();_plotAnimalSync.connections[remote]=nil;_plotAnimalSync.caches[tostring(_chn)]=nil;break end end end
if _syncReady then
for _,child in ipairs(_syncRemotes.channelFolder:GetChildren())do if child:IsA("RemoteEvent")then _attachPlotChannel(child)end end
_syncRemotes.channelFolder.ChildAdded:Connect(function(child)
if child:IsA("RemoteEvent")then _attachPlotChannel(child)end
end)
_syncRemotes.routeRemote.OnClientEvent:Connect(function(actions)
for _,action in ipairs(actions)do
local kind,_chn=action[1],tostring(action[2]);if not _plots:FindFirstChild(_chn)then continue end
if kind=="ListenerAdded"then
local remote=_syncRemotes.channelFolder:FindFirstChild(_chn);if remote and remote:IsA("RemoteEvent")then _attachPlotChannel(remote)end
elseif kind=="ListenerRemoved"then _detachPlotChannel(_chn) end
end
end)
end
local function _gpcd(plotName)return _plotAnimalSync.caches[plotName]end;local _allAnimalsCache={};local _PromptMemCache={};local _StealCallbacks={};local StealState={
active=false,startTime=0,phase="idle",
label="",lastResult="",lastResultTime=0,
totalSteals=0,failedSteals=0,
}
local function _getPlotOwner(plot)
local sign=plot:FindFirstChild("PlotSign");local frame=sign and sign:FindFirstChild("SurfaceGui")and sign.SurfaceGui:FindFirstChild(_FR);local label=frame and frame:FindFirstChild(_TL);if not label or label.Text=="Empty Base"then return nil end
return label.Text:gsub("'s [Bb]ase$",""):gsub("%s+$","")
end
local function _imba(animalData)
if not animalData or not animalData.plot then return false end;local plot=_plots:FindFirstChild(animalData.plot);if not plot then return false end
return _getPlotOwner(plot)==LP.DisplayName
end
local function _findPromptForAnimal(animalData)
if not animalData then return nil end;local cached=_PromptMemCache[animalData.uid];if cached and cached.Parent then return cached end;local plot=workspace.Plots:FindFirstChild(animalData.plot);if not plot then return nil end;local podiums=plot:FindFirstChild("AnimalPodiums");if not podiums then return nil end;local podium=podiums:FindFirstChild(animalData.slot);if not podium then return nil end
local base=podium:FindFirstChild("Base");if not base then return nil end;local spawn=base:FindFirstChild("Spawn");if not spawn then return nil end;local attach=spawn:FindFirstChild("PromptAttachment");if not attach then return nil end;for _,p in ipairs(attach:GetChildren())do if p:IsA("ProximityPrompt")then _PromptMemCache[animalData.uid]=p;return p end end
return nil
end
local function _gap(animalData)
local plot=workspace.Plots:FindFirstChild(animalData.plot);if not plot then return nil end;local podiums=plot:FindFirstChild("AnimalPodiums");if not podiums then return nil end;local podium=podiums:FindFirstChild(animalData.slot);if not podium then return nil end
return podium:GetPivot().Position
end
local function _distToAnimal(animalData)
local char=LP.Character;if not char then return _mh end;local _hrp=char:FindFirstChild(_HR)or char:FindFirstChild("UpperTorso");if not _hrp then return _mh end;local pos=_gap(animalData)
return pos and(_hrp.Position-pos).Magnitude or _mh
end
local function _pickClosest()
local char=LP.Character;if not char then return nil end;local _hrp=char:FindFirstChild(_HR)or char:FindFirstChild("UpperTorso");if not _hrp then return nil end;local best,bestDist=nil,_mh
for _,animalData in ipairs(_allAnimalsCache)do
if _imba(animalData)then continue end;local pos=_gap(animalData);if not pos then continue end;local dist=(_hrp.Position-pos).Magnitude;if dist>Steal.StealRadius then continue end;if dist<bestDist then bestDist=dist;best=animalData end
end
return best
end
local function _buildStealCallbacks(prompt)
if _StealCallbacks[prompt]then return end;local data={holdCallbacks={},triggerCallbacks={},ready=true};local ok1,conns1=pcall(getconnections,prompt.PromptButtonHoldBegan)
if ok1 and type(conns1)=="table"then for _,conn in ipairs(conns1)do if type(conn.Function)=="function"then _ti(data.holdCallbacks,conn.Function)end end end;local ok2,conns2=pcall(getconnections,prompt.Triggered)
if ok2 and type(conns2)=="table"then for _,conn in ipairs(conns2)do if type(conn.Function)=="function"then _ti(data.triggerCallbacks,conn.Function)end end end;if(#data.holdCallbacks>0)or(#data.triggerCallbacks>0)then _StealCallbacks[prompt]=data end
end
local STEAL_TRIGGER_RANGE=9;local STEAL_ENTRY_DELAY=0.3
local function _executeStealAsync(prompt,animalData)
local data=_StealCallbacks[prompt];if not data or not data.ready then return false end;data.ready=false;local label=animalData.name or"Animal";StealState.active=true;StealState.startTime=tick();StealState.phase="holding";StealState.label=label
_ts(function()
for _,fn in ipairs(data.holdCallbacks)do _ts(fn)end;_tw(Steal.StealDuration);StealState.phase="waitingRange";local alreadyInRange=_distToAnimal(animalData)<=STEAL_TRIGGER_RANGE;local fired=false
while true do
if(tick()-StealState.startTime)>(Steal.StealDuration*2)then break end;if not prompt.Parent then break end;if _distToAnimal(animalData)<=STEAL_TRIGGER_RANGE then if not alreadyInRange then _tw(STEAL_ENTRY_DELAY)end;for _,fn in ipairs(data.triggerCallbacks)do _ts(fn)end;fired=true;break end;_tw()
end
if fired then
StealState.totalSteals = StealState.totalSteals + 1;StealState.lastResult="Stole "..label
else
StealState.failedSteals = StealState.failedSteals + 1;StealState.lastResult="Missed: "..label
end
StealState.active=false;StealState.phase="idle";StealState.lastResultTime=tick();_tw(0.05);data.ready=true
end)
return true
end
local function _attemptSteal(prompt,animalData)
if not prompt or not prompt.Parent then return false end;_buildStealCallbacks(prompt);if not _StealCallbacks[prompt]then return false end
return _executeStealAsync(prompt,animalData)
end
local function _scanAllPlots()
local newCache={}
for _,plot in ipairs(_plots:GetChildren())do
local cache=_gpcd(plot.Name);if not cache then continue end;local animalList=cache.AnimalList;if typeof(animalList)~="table"then continue end
for slot,animalData in pairs(animalList)do
if type(animalData)=="table"then
local animalInfo=AnimalsData[animalData.Index];if not animalInfo then continue end;_ti(newCache,{
name=animalInfo.DisplayName or animalData.Index,
plot=plot.Name,
slot=tostring(slot),
uid=plot.Name.."_"..tostring(slot),
})
end
end
end
_allAnimalsCache=newCache
end
local _fillGrad=progressFill and progressFill:FindFirstChildOfClass("UIGradient")
local function _setBarColor(c1,c2)
c1=_BAR_RED1;c2=_BAR_RED2;progressFill[_BgC]=c1
if _fillGrad then
_fillGrad.Color=ColorSequence.new({
_CSK(0,c1),
_CSK(1,c2),
})
end
end
local _pbLastState=nil
game:GetService("RunService").Heartbeat:Connect(function()
if not progressFill or not progressPct then return end;if _St.stealMode=="semi"then return end
if _St.stealMode=="normal"or _St.stealMode=="normalv2"then
if _St.isStealing and _St.stealStartTime then
local prog=_St.stealMode=="normalv2"and(_St.normalV2Progress or 0)or _mc((tick()-_St.stealStartTime)/_mx(Steal.StealDuration,0.01),0,1);progressFill.Size=_U(prog,0,1,0);progressPct.Text=_mf(prog*100).."%";_setBarColor(_C(255,80,80),_C(190,25,25));_pbLastState="active"
elseif _pbLastState~="idle"then
progressFill.Size=_U(0,0,1,0);progressPct.Text="";_pbLastState="idle"
end
return
end
local active=StealState.active;local justFinished=StealState.lastResultTime>0 and(tick()-StealState.lastResultTime)<1.4
if not active and not justFinished then
if _pbLastState~="idle"then progressFill.Size=_U(0,0,1,0);_setBarColor(_C(255,80,80),_C(190,25,25));progressPct.Text="";_pbLastState="idle"end
return
end
_pbLastState="busy"
if active then
local rawProg=(tick()-StealState.startTime)/_mx(Steal.StealDuration,0.01);local visualFill
if rawProg<=1 then
visualFill=rawProg*0.5;_setBarColor(_C(255,80,80),_C(190,25,25))
else
visualFill=_mc(0.5+(rawProg-1)*0.5,0.5,1);_setBarColor(_C(245,220,195),_C(220,190,160))
end
progressFill.Size=_U(visualFill,0,1,0);progressPct.Text=_mn(_mf(rawProg*100),100).."%"
elseif justFinished then
progressFill.Size=_U(1,0,1,0);local ok=string.find(StealState.lastResult,"Stole")~=nil;if ok then _setBarColor(_C(245,220,195),_C(220,190,160))
else _setBarColor(_C(255,80,80),_C(190,25,25))end
progressPct.Text=ok and"Got it!"or"Missed"
else
progressFill.Size=_U(0,0,1,0);_setBarColor(_C(255,80,80),_C(190,25,25));progressPct.Text=""
end
end)
_ts(function()while _tw(5)do _scanAllPlots()end end)
_scanAllPlots()
local function _nimp(plotName)
local ct=tick();if Steal.plotCache[plotName]and(ct-(Steal.plotCacheTime[plotName]or 0))<PLOT_CACHE_DURATION then return Steal.plotCache[plotName]end;local _p=workspace:FindFirstChild("Plots");if not _p then Steal.plotCache[plotName]=false;Steal.plotCacheTime[plotName]=ct;return false end
local plot=_p:FindFirstChild(plotName);if not plot then Steal.plotCache[plotName]=false;Steal.plotCacheTime[plotName]=ct;return false end;local sign=plot:FindFirstChild("PlotSign")
if sign then local yb=sign:FindFirstChild("YourBase");if yb and yb:IsA("BillboardGui")then local r=yb.Enabled==true;Steal.plotCache[plotName]=r;Steal.plotCacheTime[plotName]=ct;return r end end;Steal.plotCache[plotName]=false;Steal.plotCacheTime[plotName]=ct;return false
end
local function _normFindPrompt()
local char=LP.Character;if not char then return nil end;local _hrp2=char:FindFirstChild(_HR);if not _hrp2 then return nil end;local ct=tick()
if ct-Steal.promptCacheTime<PROMPT_CACHE_REFRESH and#Steal.cachedPrompts>0 then
local np,nd=nil,_mh;for _,data in ipairs(Steal.cachedPrompts)do if data.spawn then local dist=(data.spawn.Position-_hrp2.Position).Magnitude;if dist<=Steal.StealRadius and dist<nd then np=data.prompt;nd=dist end end end;if np then return np end
end
Steal.cachedPrompts={};Steal.promptCacheTime=ct;local plots2=workspace:FindFirstChild("Plots");if not plots2 then return nil end;local np,nd=nil,_mh
for _,plot in ipairs(plots2:GetChildren())do
if _nimp(plot.Name)then continue end;local pods=plot:FindFirstChild("AnimalPodiums");if not pods then continue end
for _,pod in ipairs(pods:GetChildren())do
pcall(function()
local base=pod:FindFirstChild("Base");local sp=base and base:FindFirstChild("Spawn")
if sp then
local att=sp:FindFirstChild("PromptAttachment");if att then for _,child in ipairs(att:GetChildren())do if child:IsA("ProximityPrompt")then local dist=(sp.Position-_hrp2.Position).Magnitude;_ti(Steal.cachedPrompts,{prompt=child,spawn=sp});if dist<=Steal.StealRadius and dist<nd then np=child;nd=dist end;break end end end
end
end)
end
end
return np
end
local function _normExecuteSteal(prompt)
if tick()<_St.stealPausedUntil then return end
local ct=tick();if ct-_St.lastStealTick<STEAL_COOLDOWN then return end;if _St.isStealing then return end
if not Steal.Data[prompt]then
Steal.Data[prompt]={hold={},trigger={},ready=true}
pcall(function()
if getconnections then
for _,c in ipairs(getconnections(prompt.PromptButtonHoldBegan))do if c.Function then _ti(Steal.Data[prompt].hold,c.Function)end end;for _,c in ipairs(getconnections(prompt.Triggered))do if c.Function then _ti(Steal.Data[prompt].trigger,c.Function)end end
else Steal.Data[prompt].useFallback=true end
end)
end
local data=Steal.Data[prompt];if not data.ready then return end;data.ready=false;_St.isStealing=true;_St.stealStartTime=ct;_St.lastStealTick=ct;if Conns.progress then Conns.progress:Disconnect()end
Conns.progress=game:GetService("RunService").Heartbeat:Connect(function()
if not _St.isStealing then Conns.progress:Disconnect();return end;local prog=_mc((tick()-_St.stealStartTime)/_mx(Steal.StealDuration,0.01),0,1);if progressFill then progressFill.Size=_U(prog,0,1,0)end;if progressPct then progressPct.Text=_mf(prog*100).."%"end;_setBarColor(_C(255,80,80),_C(190,25,25))
end)
_ts(function()
local ok=false
pcall(function()
if not data.useFallback then for _,fn in ipairs(data.hold)do _ts(fn)end;_tw(Steal.StealDuration);for _,fn in ipairs(data.trigger)do _ts(fn)end;ok=true end
end)
if not ok and fireproximityprompt then pcall(function()fireproximityprompt(prompt);ok=true end)end
if not ok then pcall(function()prompt:InputHoldBegin();_tw(Steal.StealDuration);prompt:InputHoldEnd()end)end;if progressFill then progressFill.Size=_U(1,0,1,0)end;if progressPct then progressPct.Text="100%"end;_tw(_mx(Steal.StealDuration*0.08,0.08))
if Conns.progress then Conns.progress:Disconnect()end;if progressFill then progressFill.Size=_U(0,0,1,0)end;if progressPct then progressPct.Text=""end;_tw(0.01);data.ready=true;_St.isStealing=false
end)
end
local function _normalV2Distance(prompt)
local char=LP.Character;local root=char and(char:FindFirstChild(_HR)or char:FindFirstChild("UpperTorso"));if not root or not prompt or not prompt.Parent then return _mh end
local spawn=prompt.Parent.Parent;if spawn and spawn:IsA("BasePart")then return(root.Position-spawn.Position).Magnitude end
return _mh
end
local function _normalV2ExecuteSteal(prompt)
if tick()<_St.stealPausedUntil then return end
local ct=tick();if ct-_St.lastStealTick<STEAL_COOLDOWN then return end;if _St.isStealing then return end
if not Steal.Data[prompt]then
Steal.Data[prompt]={hold={},trigger={},ready=true}
pcall(function()
if getconnections then
for _,c in ipairs(getconnections(prompt.PromptButtonHoldBegan))do if c.Function then _ti(Steal.Data[prompt].hold,c.Function)end end;for _,c in ipairs(getconnections(prompt.Triggered))do if c.Function then _ti(Steal.Data[prompt].trigger,c.Function)end end
else Steal.Data[prompt].useFallback=true end
end)
end
local data=Steal.Data[prompt];if not data.ready then return end;data.ready=false;_St.isStealing=true;_St.stealStartTime=ct;_St.lastStealTick=ct;_St.normalV2Progress=0
_ts(function()
local ok=false;local holdStarted=false;local duration=_mx(Steal.StealDuration,0.01);local firstDuration=duration*0.75;local finalDuration=duration*0.25
pcall(function()
if not data.useFallback then for _,fn in ipairs(data.hold)do _ts(fn)end else prompt:InputHoldBegin()end;holdStarted=true
end)
local phaseStart=tick()
while Steal.AutoStealEnabled and _St.stealMode=="normalv2"and prompt.Parent and tick()-phaseStart<firstDuration do
_St.normalV2Progress=_mc((tick()-phaseStart)/duration,0,0.75);game:GetService("RunService").Heartbeat:Wait()
end
_St.normalV2Progress=0.75
local pauseStart=tick();while Steal.AutoStealEnabled and _St.stealMode=="normalv2"and prompt.Parent and _normalV2Distance(prompt)>STEAL_TRIGGER_RANGE and tick()-pauseStart<1.5 do game:GetService("RunService").Heartbeat:Wait()end
if Steal.AutoStealEnabled and _St.stealMode=="normalv2"and prompt.Parent then
local resumeStart=tick()
while Steal.AutoStealEnabled and _St.stealMode=="normalv2"and prompt.Parent and tick()-resumeStart<finalDuration do
_St.normalV2Progress=_mc(0.75+((tick()-resumeStart)/duration),0.75,1);game:GetService("RunService").Heartbeat:Wait()
end
if Steal.AutoStealEnabled and _St.stealMode=="normalv2"and prompt.Parent then
pcall(function()if not data.useFallback then for _,fn in ipairs(data.trigger)do _ts(fn)end else prompt:InputHoldEnd()end;ok=true end)
if not ok and fireproximityprompt then pcall(function()fireproximityprompt(prompt);ok=true end)end
end
end
if not ok and data.useFallback and holdStarted then pcall(function()prompt:InputHoldEnd()end)end
if ok then _St.normalV2Progress=1;if progressFill then progressFill.Size=_U(1,0,1,0)end;if progressPct then progressPct.Text="100%"end;_tw(_mx(duration*0.08,0.08))end
if progressFill then progressFill.Size=_U(0,0,1,0)end;if progressPct then progressPct.Text=""end;_tw(0.01);data.ready=true;_St.isStealing=false;_St.normalV2Progress=nil
end)
end

-- ========== UNPATCHED SEMI AUTO GRAB (visual 75%, full duration fire + retry) ==========
local function _unpatchedFindPrompt()
	local char=LP.Character
	local root=char and(char:FindFirstChild(_HR)or char:FindFirstChild("UpperTorso")or char:FindFirstChild("Torso"))
	local plots=workspace:FindFirstChild("Plots")
	if not root or not plots then return nil end
	local nearest,distance=nil,_mh
	for _,plot in ipairs(plots:GetChildren())do
		if plot:IsA("Model")and not _nimp(plot.Name)then
			local podiums=plot:FindFirstChild("AnimalPodiums")
			if podiums then
				for _,podium in ipairs(podiums:GetChildren())do
					local base=podium:FindFirstChild("Base")
					local spawn=base and base:FindFirstChild("Spawn")
					if spawn then
						local d=(spawn.Position-root.Position).Magnitude
						if d<=Steal.StealRadius and d<distance then
							local found
							local attachment=spawn:FindFirstChild("PromptAttachment")
							local candidates=attachment and attachment:GetChildren()or spawn:GetDescendants()
							for _,prompt in ipairs(candidates)do
								if prompt:IsA("ProximityPrompt")and prompt.ActionText and tostring(prompt.ActionText):find("Steal")then
									found=prompt;break
								end
							end
							if found then nearest,distance=found,d end
						end
					end
				end
			end
		end
	end
	return nearest
end

local function _unpatchedExecuteSteal(prompt)
	if tick()<_St.stealPausedUntil then return end
	local ct=tick()
	if ct-_St.lastStealTick<STEAL_COOLDOWN then return end
	if _St.isStealing then return end
	if not Steal.Data[prompt]then
		Steal.Data[prompt]={hold={},trigger={},ready=true}
		pcall(function()
			if getconnections then
				for _,c in ipairs(getconnections(prompt.PromptButtonHoldBegan))do
					if c.Function then _ti(Steal.Data[prompt].hold,c.Function)end
				end
				for _,c in ipairs(getconnections(prompt.Triggered))do
					if c.Function then _ti(Steal.Data[prompt].trigger,c.Function)end
				end
			else
				Steal.Data[prompt].useFallback=true
			end
		end)
	end
	local data=Steal.Data[prompt]
	if not data.ready then return end
	data.ready=false
	_St.isStealing=true
	_St.stealStartTime=ct
	_St.lastStealTick=ct
	_St.unpatchedProgress=0

	if Conns.progress then Conns.progress:Disconnect()end
	Conns.progress=_RS.Heartbeat:Connect(function()
		if not _St.isStealing then
			if Conns.progress then Conns.progress:Disconnect()end
			return
		end
		-- Visual only goes to 75% (SemiPercent)
		local t=_mc((tick()-_St.stealStartTime)/_mx(Steal.StealDuration,0.01),0,1)
		local visual=t*0.75
		_St.unpatchedProgress=visual
		if progressFill then progressFill.Size=_U(visual,0,1,0)end
		if progressPct then progressPct.Text=_mf(visual*100).."%"end
		_setBarColor(_C(111,201,255),_C(73,166,255))
	end)

	_ts(function()
		-- 1) Start hold
		pcall(function()
			if not data.useFallback then
				for _,fn in ipairs(data.hold)do pcall(fn,prompt)end
			else
				prompt:InputHoldBegin()
			end
		end)

		-- 2) Wait full StealDuration
		_tw(Steal.StealDuration)

		-- 3) Fire trigger + fireproximityprompt
		pcall(function()
			if fireproximityprompt then fireproximityprompt(prompt)end
		end)
		pcall(function()
			if not data.useFallback then
				for _,fn in ipairs(data.trigger)do pcall(fn,prompt)end
			else
				prompt:InputHoldEnd()
			end
		end)

		-- 4) Retry pass
		_tw(0.12)
		pcall(function()
			if fireproximityprompt then fireproximityprompt(prompt)end
		end)
		pcall(function()
			if not data.useFallback then
				for _,fn in ipairs(data.trigger)do pcall(fn,prompt)end
			end
		end)

		-- Clear visual
		if Conns.progress then Conns.progress:Disconnect()end
		if progressFill then progressFill.Size=_U(0,0,1,0)end
		if progressPct then progressPct.Text=""end
		_St.unpatchedProgress=nil

		-- Cooldown
		_tw(0.45)
		isStealing=false -- legacy
		_St.isStealing=false
		data.ready=true
	end)
end

startAutoSteal=function()
if Conns.autoSteal then pcall(function()Conns.autoSteal:Disconnect()end);Conns.autoSteal=nil end;Steal.AutoStealEnabled=true
if _St.stealMode=="normal"or _St.stealMode=="normalv2"then
Conns.autoSteal=game:GetService("RunService").Heartbeat:Connect(function()
if not Steal.AutoStealEnabled or _St.isStealing then return end;if tick()<_St.stealPausedUntil then return end;local p=_normFindPrompt();if p then if _St.stealMode=="normalv2"then _normalV2ExecuteSteal(p)else _normExecuteSteal(p)end end
end)
elseif _St.stealMode=="unpatched"then
Conns.autoSteal=_RS.Heartbeat:Connect(function()
if not Steal.AutoStealEnabled or _St.isStealing then return end
if tick()<_St.stealPausedUntil then return end
local p=_unpatchedFindPrompt()
if p then _unpatchedExecuteSteal(p)end
end)
else
pcall(function()
if _G.AceSemiAutoStealStart then _G.AceSemiAutoStealStart()end
end)
Conns.autoSteal=_RS.Heartbeat:Connect(function()end)
end
end
stopAutoSteal=function()
pcall(function()if _G.AceSemiAutoStealStop then _G.AceSemiAutoStealStop()end end)
if Conns.autoSteal then Conns.autoSteal:Disconnect();Conns.autoSteal=nil end;Steal.AutoStealEnabled=false;_St.isStealing=false;_St.normalV2Progress=nil;_St.lastStealTick=0;Steal.plotCache={};Steal.plotCacheTime={};Steal.cachedPrompts={};StealState.active=false;StealState.phase="idle";_PromptMemCache={};_StealCallbacks={};if progressFill then progressFill.Size=_U(0,0,1,0)end;if progressPct then progressPct.Text=""end
end
end
local _configLoadInProgress=false
local _lastSavedConfig=nil
_scfg=function(silent,forceWrite,previewOnly)
if _configLoadInProgress and not forceWrite then return false end
_St.speedChangeMethodSaved=_St.speedChangeMethod;_St.sideButtonDragModeSaved=_St.sideButtonDragMode
_St.disablePredictionAt180=true;_St.showProgressBar=true;_St.showProgressFPS=true;_St.showProgressPing=true;_St.sideButtonType="square";_St.sideButtonLook="black"
if pbFrame then local p=pbFrame.Position;_St.stealBarPos=string.format("%.4f,%.1f,%.4f,%.1f",p.X.Scale,p.X.Offset,p.Y.Scale,p.Y.Offset)end
local cfg={
normalSpeed=_St.normalSpeed,carrySpeed=_St.carrySpeed,
burstNormalSpeed=_St.burstNormalSpeed,burstCarrySpeed=_St.burstCarrySpeed,
bypassNormalSpeed=_St.bypassNormalSpeed,bypassCarrySpeed=_St.bypassCarrySpeed,
laggerMode=_St.laggerMode,
burstPreset=_St.burstPreset,
autoBat=_St.autoBatToggled,
autoBatVersion=_St.autoBatVersion,
autoSwing=_St.autoSwingEnabled,
batCounter=_St.batCounterEnabled,
mirrorTPDownEnabled=_St.mirrorTPDownEnabled,
instaGrab=Steal.AutoStealEnabled,
infJump=_St.infJumpEnabled,
holdInfJump=_St.holdInfJumpEnabled,
infJumpMode=_St.infJumpMode,
antiRagdollEnabled=_St.antiRagdollEnabled,
fpsBoost=_St.fpsBoostEnabled,
antiLag=(_G._VH_antiLag==true),
medusaCounter=_St.medusaCounterEnabled,
resetBeforeMed=_St.resetBeforeMedEnabled,instantResetOnDeath=_St.instantResetOnDeathEnabled,
unwalkEnabled=_St.unwalkEnabled,
bodyLockEnabled=_St.bodyLockEnabled,
headlessEnabled=_St.headlessEnabled,
korbloxEnabled=_St.korbloxEnabled,
animEnabled=_St.animEnabled,
autoTpDown=_St.autoTpDownEnabled,
tpDownHeight=_St.tpDownHeight,
desyncAimbotEnabled=_St.desyncAimbotEnabled,
stretchFOV=_St.stretchFOV,
activeSky=_St.activeSky,
activeBgImg=_St.activeBgImg,
favoriteBackgrounds=_St.bgFavorites,
autoBatSpeed=_St.autoBatSpeed,
fov=_St.lockedFOV,
fovControlMode=_St.fovControlMode,
dropType=_St.dropType,
stealMode=_St.stealMode,
semiVersion=_St.semiVersion,
normalRadius=Steal.NormalRadius,normalDuration=Steal.NormalDuration,
semiRadius=Steal.SemiRadius,semiDuration=Steal.SemiDuration,
autoBatKey=Keys.autoBat.Name,speedKey=Keys.speed.Name,
autoLeftKey=Keys.autoLeft.Name,autoRightKey=Keys.autoRight.Name,
dropBrainrotKey=Keys.dropBrainrot.Name,tpDownKey=Keys.tpDown.Name,
guiHideKey=Keys.guiHide.Name,desyncAimbotKey=Keys.desyncAimbot.Name,
instaResetKey=Keys.instaReset.Name,
burstKey=Keys.burst.Name,
laggerKey=Keys.lagger.Name,
sideButtonsVisible=_St.sideButtonsVisible,
guiScale=_St.guiScale,
progressBarSize=_St.progressBarSize,
stopOnHitEnabled=_St.stopOnHitEnabled,
sideButtonPositions=_St.sideButtonPositions,
sideButtonLayoutVersion=SIDE_BUTTON_LAYOUT_VERSION,
sideButtonSizes=_St.sideButtonSizes,
sideButtonScale=_St.sideButtonScale,
sideButtonDragMode=_St.sideButtonDragModeSaved,
sideButtonsLocked=_St.sideButtonsLocked,
hiddenSideButtons=_St.hiddenSideButtons,
speedChangeMethod=_St.speedChangeMethodSaved,
stealBarPos=_St.stealBarPos,
safeModeEnabled=_St.safeModeEnabled,dropBrainrotMode=_St.dropBrainrotMode,
autoPlayMode=_St.autoPlayMode,
showIntro=_St.introEnabled,
lineEspEnabled=_St.lineEspEnabled,
lineEspColor=_St.lineEspColor,
selectedAnim=_St.selectedAnim,
}
if _St.stealMode=="normal"or _St.stealMode=="normalv2"then
cfg.normalRadius=Steal.StealRadius;cfg.normalDuration=Steal.StealDuration
else
cfg.semiRadius=Steal.StealRadius;cfg.semiDuration=Steal.StealDuration
end
local encoded
local okEnc=pcall(function()encoded=_HS:JSONEncode(cfg)end)
if not okEnc or not encoded then return previewOnly and nil or false end
if previewOnly then return encoded end
if not forceWrite and encoded==_lastSavedConfig then return true end
local saved=_wfs("CrimsonHubConfig.json",encoded)
if saved then _lastSavedConfig=encoded end
return saved
end
local function _lcfg()
if not _isFileSafe("CrimsonHubConfig.json")then return end;local raw=_rfs("CrimsonHubConfig.json");if not raw then return end
local ok,cfg=pcall(function()return _HS:JSONDecode(raw)end)
if not ok or type(cfg)~="table"then return end
if type(cfg.favoriteBackgrounds)=="table"then local favs={};for k,v in pairs(cfg.favoriteBackgrounds)do local id=type(k)=="number"and v or k;local enabled=type(k)=="number"or v==true;if enabled and type(id)=="string"then favs[id]=true end end;_St.bgFavorites=favs;if _G._VH_refreshBgFavorites then _G._VH_refreshBgFavorites(false)end end
if type(cfg.guiScale)=="number"then _St.guiScale=_mc(cfg.guiScale,0.5,1.5);if type(_G._applyGUIScale)=="function"then _G._applyGUIScale()end;if type(_G._applyGUIScaleLabel)=="function"then _G._applyGUIScaleLabel()end end
if type(cfg.stopOnHitEnabled)=="boolean"then
_St.stopOnHitEnabled=cfg.stopOnHitEnabled
end

if setStopOnHit then
setStopOnHit(_St.stopOnHitEnabled)
end

_St.showProgressBar=true;_St.showProgressFPS=true;_St.showProgressPing=true;_apbl();if type(cfg.progressBarSize)=="number"then _St.progressBarSize=_mc(cfg.progressBarSize,0.6,1.4);if type(_G._applyProgressBarSize)=="function"then _G._applyProgressBarSize() end end
_St.sideButtonType="square";_St.sideButtonLook="black";applySideButtonType();if applySideButtonLook then applySideButtonLook(true)end
if cfg.sideButtonDragMode=="one"or cfg.sideButtonDragMode=="all"then _St.sideButtonDragModeSaved=cfg.sideButtonDragMode;_St.sideButtonDragMode=cfg.sideButtonDragMode;if setSideButtonDragModeUI then setSideButtonDragModeUI(cfg.sideButtonDragMode)end end
if type(cfg.sideButtonScale)=="number"then _St.sideButtonScale=_mc(cfg.sideButtonScale,0.5,1.5);if type(_G._applySideButtonScale)=="function"then _G._applySideButtonScale() end end
if type(cfg.sideButtonSizes)=="table"then
_St.sideButtonSizes={}
for _,def in ipairs(SIDE_DEFS)do
local savedSize=cfg.sideButtonSizes[def.key]
if type(savedSize)=="table"then
local defaultWidth,defaultHeight=getSideButtonDefaultSize(def);local width=_mc(_mf((tonumber(savedSize.width)or defaultWidth)+0.5),SIDE_BUTTON_MIN_WIDTH,SIDE_BUTTON_MAX_WIDTH);local height=_mc(_mf((tonumber(savedSize.height)or defaultHeight)+0.5),SIDE_BUTTON_MIN_HEIGHT,SIDE_BUTTON_MAX_HEIGHT);_St.sideButtonSizes[def.key]={width=width,height=height}
end
end
for _,def in ipairs(SIDE_DEFS)do applySideButtonSize(def.key) end;if _G._VH_refreshMobileSizeUI then pcall(_G._VH_refreshMobileSizeUI) end
end
if cfg.sideButtonLayoutVersion==SIDE_BUTTON_LAYOUT_VERSION and type(cfg.sideButtonPositions)=="table"then
_St.sideButtonPositions=cfg.sideButtonPositions
for key,posStr in pairs(_St.sideButtonPositions)do
local ref=_sbr[key];if ref and ref.frame then local parts={};for token in string.gmatch(posStr,"[^,]+")do _ti(parts,tonumber(token)) end;if#parts==4 then ref.frame.Position=_U(parts[1],parts[2],parts[3],parts[4]) end end
end
else
_St.sideButtonPositions={};for i,def in ipairs(SIDE_DEFS)do local ref=_sbr[def.key];if ref and ref.frame then ref.frame.Position=sideDefaultPos(i)end end
end
if cfg.sideButtonsLocked~=nil then _St.sideButtonsLocked=cfg.sideButtonsLocked;if setLockButtons then setLockButtons(cfg.sideButtonsLocked)end end;if type(cfg.hiddenSideButtons)=="table"then _St.hiddenSideButtons=cfg.hiddenSideButtons;if _G._VH_mbSetVis then for _,_hbk in ipairs(cfg.hiddenSideButtons)do if _G._VH_mbSetVis[_hbk]then _G._VH_mbSetVis[_hbk](false)end end end end
local savedInfJumpMode=(cfg.infJumpMode=="click"and"click")or(cfg.infJumpMode=="hold"and"hold")or((cfg.infJump==true and cfg.holdInfJump~=true)and"click"or"hold");if setInfJumpMode then setInfJumpMode(savedInfJumpMode)end
if type(cfg.normalSpeed)=="number"then _St.normalSpeed=cfg.normalSpeed;if normalBox then normalBox.Text=tostring(cfg.normalSpeed)end end;if type(cfg.carrySpeed)=="number"then _St.carrySpeed=cfg.carrySpeed;if carryBox then carryBox.Text=tostring(cfg.carrySpeed)end end
if type(cfg.burstNormalSpeed)=="number"then _St.burstNormalSpeed=cfg.burstNormalSpeed;if burstNormalBox then burstNormalBox.Text=tostring(cfg.burstNormalSpeed)end end;if type(cfg.burstCarrySpeed)=="number"then _St.burstCarrySpeed=cfg.burstCarrySpeed;if burstCarryBox then burstCarryBox.Text=tostring(cfg.burstCarrySpeed)end end
if type(cfg.bypassNormalSpeed)=="number"then _St.bypassNormalSpeed=cfg.bypassNormalSpeed;if bypassNormalBox then bypassNormalBox.Text=tostring(cfg.bypassNormalSpeed)end end;if type(cfg.bypassCarrySpeed)=="number"then _St.bypassCarrySpeed=cfg.bypassCarrySpeed;if bypassCarryBox then bypassCarryBox.Text=tostring(cfg.bypassCarrySpeed)end end
if type(cfg.laggerMode)=="number"then _St.laggerMode=cfg.laggerMode;if cfg.laggerMode~=0 and setLaggerMode then setLaggerMode(cfg.laggerMode)end end;if cfg.burstPreset=="lagger"or cfg.burstPreset=="bypass"then _St.burstPreset=cfg.burstPreset;if setBurstPreset then setBurstPreset(cfg.burstPreset)end end
if cfg.autoBatKey and Enum.KeyCode[cfg.autoBatKey]then Keys.autoBat=Enum.KeyCode[cfg.autoBatKey];if autoBatKeyBtn then autoBatKeyBtn.Text=cfg.autoBatKey end end;if cfg.speedKey and Enum.KeyCode[cfg.speedKey]then Keys.speed=Enum.KeyCode[cfg.speedKey];if speedKeyBtn then speedKeyBtn.Text=cfg.speedKey end end
if cfg.autoLeftKey and Enum.KeyCode[cfg.autoLeftKey]then Keys.autoLeft=Enum.KeyCode[cfg.autoLeftKey];if autoLeftKeyBtn then autoLeftKeyBtn.Text=cfg.autoLeftKey end end;if cfg.autoRightKey and Enum.KeyCode[cfg.autoRightKey]then Keys.autoRight=Enum.KeyCode[cfg.autoRightKey];if autoRightKeyBtn then autoRightKeyBtn.Text=cfg.autoRightKey end end
if cfg.dropBrainrotKey and Enum.KeyCode[cfg.dropBrainrotKey]then Keys.dropBrainrot=Enum.KeyCode[cfg.dropBrainrotKey];if dropBrainrotKeyBtn then dropBrainrotKeyBtn.Text=cfg.dropBrainrotKey end end
if cfg.tpDownKey and Enum.KeyCode[cfg.tpDownKey]then Keys.tpDown=Enum.KeyCode[cfg.tpDownKey];if tpDownKeyBtn then tpDownKeyBtn.Text=cfg.tpDownKey end end;if cfg.guiHideKey and Enum.KeyCode[cfg.guiHideKey]then Keys.guiHide=Enum.KeyCode[cfg.guiHideKey];if guiHideKeyBtn then guiHideKeyBtn.Text=cfg.guiHideKey end end
if cfg.desyncAimbotKey and Enum.KeyCode[cfg.desyncAimbotKey]then Keys.desyncAimbot=Enum.KeyCode[cfg.desyncAimbotKey];if desyncAimbotKeyBtn then desyncAimbotKeyBtn.Text=cfg.desyncAimbotKey end end;if cfg.instaResetKey and Enum.KeyCode[cfg.instaResetKey]then Keys.instaReset=Enum.KeyCode[cfg.instaResetKey];if instaResetKeyBtn then instaResetKeyBtn.Text=cfg.instaResetKey end end;if cfg.burstKey and Enum.KeyCode[cfg.burstKey]then Keys.burst=Enum.KeyCode[cfg.burstKey];if _bkb then _bkb.Text=cfg.burstKey end end
if cfg.laggerKey and Enum.KeyCode[cfg.laggerKey]then Keys.lagger=Enum.KeyCode[cfg.laggerKey];Keys.burst=Enum.KeyCode[cfg.laggerKey];if _lkb then _lkb.Text=cfg.laggerKey end end
if type(cfg.autoBatSpeed)=="number"then _St.autoBatSpeed=cfg.autoBatSpeed;if autoBatSpeedBox then autoBatSpeedBox.Text=tostring(cfg.autoBatSpeed)end end;if type(cfg.tpDownHeight)=="number"and cfg.tpDownHeight>=5 and cfg.tpDownHeight<=200 then _St.tpDownHeight=cfg.tpDownHeight;if autoTpHeightBox then autoTpHeightBox.Text=tostring(cfg.tpDownHeight)end end
if type(cfg.fov)=="number"and cfg.fov>=70 and cfg.fov<=150 then
_St.lockedFOV=cfg.fov;pcall(function()workspace.CurrentCamera.FieldOfView=cfg.fov end) if fovBox then fovBox.Text=tostring(_mf(cfg.fov))end;if setNormalFOVVisual then setNormalFOVVisual(cfg.fov)end end;if cfg.fovControlMode=="normal"or cfg.fovControlMode=="stretch"then if setFOVControlModeUI then setFOVControlModeUI(cfg.fovControlMode)else _St.fovControlMode=cfg.fovControlMode end end;if cfg.dropType=="Stand Drop"or cfg.dropType=="Jump Drop"then _St.dropType=cfg.dropType;if setDropType then setDropType(cfg.dropType)end end;if type(cfg.normalRadius)=="number"then Steal.NormalRadius=_mf(cfg.normalRadius)end
if type(cfg.normalDuration)=="number"and cfg.normalDuration>=0.01 and cfg.normalDuration<=5 then Steal.NormalDuration=cfg.normalDuration end;if type(cfg.semiRadius)=="number"then Steal.SemiRadius=_mf(cfg.semiRadius)end;if type(cfg.semiDuration)=="number"and cfg.semiDuration>=0.01 and cfg.semiDuration<=5 then Steal.SemiDuration=cfg.semiDuration end
if type(cfg.grabRadius)=="number"then Steal.NormalRadius=_mf(cfg.grabRadius);Steal.SemiRadius=_mf(cfg.grabRadius)end;if type(cfg.stealDuration)=="number"then Steal.NormalDuration=cfg.stealDuration;Steal.SemiDuration=cfg.stealDuration end;local wantMode=(cfg.stealMode=="normal"or cfg.stealMode=="normalv2"or cfg.stealMode=="semi"or cfg.stealMode=="unpatched")and cfg.stealMode or _St.stealMode
if setStealModeUI then setStealModeUI(wantMode,true)else
_St.stealMode=wantMode;if wantMode=="normal"or wantMode=="normalv2"then Steal.StealRadius=Steal.NormalRadius;Steal.StealDuration=Steal.NormalDuration
else Steal.StealRadius=Steal.SemiRadius;Steal.StealDuration=Steal.SemiDuration end
end
_St.semiVersion="v2";if refreshStealUI then refreshStealUI()end;if cfg.antiRagdollEnabled then _St.antiRagdollEnabled=true;if antiRagToggleSet then antiRagToggleSet(true)end;startAntiRagdoll() end
if cfg.instaGrab or cfg.autoStealEnabled then Steal.AutoStealEnabled=true;if setInstaGrab then setInstaGrab(true)end;pcall(startAutoSteal)end;if cfg.fpsBoost then _St.fpsBoostEnabled=true;if setFps then setFps(true)end;pcall(applyFPSBoost)end
if cfg.antiLag then enableAntiLag();if setAntiLagVisual then setAntiLagVisual(true)end end;if cfg.medusaCounter then _St.medusaCounterEnabled=true;if setMedusaCounter then setMedusaCounter(true)end;setupMedusaCounter(LP.Character)end;if cfg.resetBeforeMed then _St.resetBeforeMedEnabled=true;if setResetBeforeMed then setResetBeforeMed(true)end;setupMedusaCounter(LP.Character)end
if cfg.instantResetOnDeath then _St.instantResetOnDeathEnabled=true;if setInstantResetOnDeath then setInstantResetOnDeath(true)end end
if type(cfg.mirrorTPDownEnabled)=="boolean"then
_St.mirrorTPDownEnabled=cfg.mirrorTPDownEnabled
if setMirrorTPDown then
setMirrorTPDown(_St.mirrorTPDownEnabled)
end
end

if cfg.autoBat then _St.autoBatToggled=true;if setAutoBat then setAutoBat(true)end;startBatAimbot()end;if cfg.autoBatVersion=="v1"or cfg.autoBatVersion=="v2"or cfg.autoBatVersion=="v3"then _St.autoBatVersion=cfg.autoBatVersion;if setAimbotVersion then setAimbotVersion(cfg.autoBatVersion)end end
if cfg.speedChangeMethod=="v1"or cfg.speedChangeMethod=="v2"then _St.speedChangeMethodSaved=cfg.speedChangeMethod;if setSpeedChangeMethod then setSpeedChangeMethod(cfg.speedChangeMethod)else _St.speedChangeMethod=cfg.speedChangeMethod end end
if type(cfg.stealBarPos)=="string"then _St.stealBarPos=cfg.stealBarPos;if _apbl then _apbl(true)end end
if cfg.safeModeEnabled~=nil then _St.safeModeEnabled=(cfg.safeModeEnabled==true);if setSafeMode then setSafeMode(_St.safeModeEnabled)end end
if cfg.dropBrainrotMode~=nil then _St.dropBrainrotMode=(cfg.dropBrainrotMode==true);if setDropBrainrotMode then setDropBrainrotMode(_St.dropBrainrotMode)end end
if cfg.batCounter then _St.batCounterEnabled=true;if setBatCounterVisual then setBatCounterVisual(true)end;startBatCounter()end;if type(cfg.autoSwing)=="boolean"then
_St.autoSwingEnabled=cfg.autoSwing
if setAutoSwingVisual then
setAutoSwingVisual(cfg.autoSwing)
end
end
_St.disablePredictionAt180=true;if cfg.autoTpDown then _St.autoTpDownEnabled=true;if setAutoTpDown then setAutoTpDown(true)end;startAutoTpDown()end
if cfg.desyncAimbotEnabled then _St.desyncAimbotEnabled=true;if setDesyncAimbot then setDesyncAimbot(true)end;startDesyncAimbot()end
if cfg.unwalkEnabled then
if setUnwalkToggle then setUnwalkToggle(true)end
_ts(function()_tw(0.5);_St.unwalkEnabled=false;startUnwalk()end)
end
if cfg.bodyLockEnabled then
if setBodyLockToggle then setBodyLockToggle(true)end
_St.bodyLockEnabled=false;if startBodyLock then startBodyLock()end
end
if cfg.headlessEnabled then _St.headlessEnabled=true;if setHeadlessToggle then setHeadlessToggle(true)end;if applyHeadlessToChar then applyHeadlessToChar(LP.Character,true)end end
if cfg.korbloxEnabled then _St.korbloxEnabled=true;if setKorbloxToggle then setKorbloxToggle(true)end;if applyKorbloxToChar then applyKorbloxToChar(LP.Character,true)end end
if type(cfg.selectedAnim)=="string"and ANIM_PACKS[cfg.selectedAnim]then
setSelectedAnim(cfg.selectedAnim);if setAnimDropdown then setAnimDropdown(cfg.selectedAnim)end
elseif cfg.selectedAnim=="None"then _St.selectedAnim="None";if setAnimDropdown then setAnimDropdown("None")end end
if type(cfg.stretchFOV)=="number"then setStretchFOV(cfg.stretchFOV)end
if type(cfg.activeSky)=="string"and(cfg.activeSky=="default"or cfg.activeSky=="crimson"or cfg.activeSky=="blue"or cfg.activeSky=="night"or cfg.activeSky=="day")then if applySky then applySky(cfg.activeSky)end end
_St.activeBgImg="original";if girlImg then girlImg.Image="rbxassetid://92955877858671"end;if setMonoTheme then setMonoTheme("original")end
if cfg.showIntro~=nil then _St.introEnabled=cfg.showIntro;if _G._VH_setIntroToggle then _G._VH_setIntroToggle(_St.introEnabled)end end;if type(cfg.sideButtonsVisible)=="boolean"then _St.sideButtonsVisible=cfg.sideButtonsVisible;if setSideToggle then setSideToggle(cfg.sideButtonsVisible)end;if type(setSideVisible)=="function"then setSideVisible(cfg.sideButtonsVisible)end end
if cfg.autoPlayMode=="normal"or cfg.autoPlayMode=="full"then _St.autoPlayMode=cfg.autoPlayMode;if type(setAutoPlayModeUI)=="function"then setAutoPlayModeUI(cfg.autoPlayMode)end end
_St.lineEspColor="red";if lineEspColorBtn then lineEspColorBtn[_BgC]=_C(235,35,55);lineEspColorBtn[_TC3]=_C(5,0,1);lineEspColorBtn.Text="RED"end
if cfg.lineEspEnabled==true then if setLineEsp then setLineEsp(true)end end
_St.espAuraEnabled=true;_St.espLineEnabled=true
if _seA then _seA(true)end;if _seL then _seL(true)end
end
local function _startConfigAutosave()
local old=_G._CRIMSON_CONFIG_AUTOSAVE;if type(old)=="table"then old.running=false;for _,conn in ipairs(old.connections or{})do pcall(function()conn:Disconnect()end)end end
local controller={running=true,connections={}};_G._CRIMSON_CONFIG_AUTOSAVE=controller
_scfg(true,true)
local observed=_scfg(true,false,true);local dirtyAt=nil
_ts(function()
while controller.running and _G._CRIMSON_CONFIG_AUTOSAVE==controller and gui and gui.Parent do
_tw(0.2);local snapshot=_scfg(true,false,true)
if snapshot and snapshot~=observed then observed=snapshot;dirtyAt=os.clock()
elseif dirtyAt and os.clock()-dirtyAt>=0.45 then if _scfg(true)then dirtyAt=nil else dirtyAt=os.clock()end end
end
end)
local function finalSave()if controller.running and _G._CRIMSON_CONFIG_AUTOSAVE==controller then _scfg(true,true)end end
_ti(controller.connections,_PL.PlayerRemoving:Connect(function(player)if player==LP then finalSave()end end))
pcall(function()_ti(controller.connections,LP.OnTeleport:Connect(function()finalSave()end))end)
pcall(function()game:BindToClose(function()finalSave()end)end)
end
local function _loadConfigAndStartAutosave()
_configLoadInProgress=true;local loadedOk=pcall(_lcfg);_configLoadInProgress=false;if loadedOk then _startConfigAutosave()end
end
function applyBillboardTheme()
local titleCol=_C(245,35,55);local speedCol=_C(255,105,120)
pcall(function()
if titleLbl and titleLbl.Parent then titleLbl[_TC3]=titleCol end;if speedLbl and speedLbl.Parent then speedLbl[_TC3]=speedCol end
end)
end
setupChar=function(char)
_tw(0.1);originalAnims=nil;h=char:WaitForChild(_HM,5);hrp=char:WaitForChild(_HR,5);if not h then h=char:FindFirstChildOfClass(_HM)end;if not hrp then hrp=char:FindFirstChild(_HR)end;if h then _St.lastKnownHealth=h.Health end
_ts(function()
_tw(0.5);local c=LP.Character;if not c or c~=char then return end;local head=c:WaitForChild("Head",5);if not head then return end;local oldBB=head:FindFirstChild("SpeedBillboard");if oldBB then oldBB:Destroy()end;local bb=_I("BillboardGui",head);bb.Name="SpeedBillboard";bb.Size=_U(0,220,0,58);bb.StudsOffset=_V3(0,2.2,0);bb.AlwaysOnTop=true
speedBB=bb;titleLbl=_I(_TL,bb);titleLbl.Size=_U(1,0,0.55,0);titleLbl.Position=_U(0,0,0,0);titleLbl[_BgT]=1;titleLbl.Text="discord.gg/bottegahub";titleLbl.Font=_EGBK;titleLbl.TextScaled=true;titleLbl[_TSC]=_C(0,0,0);titleLbl[_TST]=0.12;speedLbl=_I(_TL,bb);speedLbl.Size=_U(1,0,0.45,0);speedLbl.Position=_U(0,0,0.55,0)
speedLbl[_BgT]=1;speedLbl.Font=_EGB;speedLbl.TextScaled=true;speedLbl[_TST]=0;local modeSpeed;if _St.laggerMode==1 then modeSpeed=_St.burstNormalSpeed
elseif _St.laggerMode==2 then modeSpeed=_St.burstCarrySpeed
else modeSpeed=_St.speedToggled and _St.carrySpeed or _St.normalSpeed end
speedLbl.Text=string.format("%.1f",modeSpeed);applyBillboardTheme()
end)
if _St.antiRagdollEnabled then _tw(0.5);startAntiRagdoll()end;if _St.medusaCounterEnabled or _St.resetBeforeMedEnabled then setupMedusaCounter(char)end;if _St.unwalkEnabled then _St.unwalkEnabled=false;_tw(0.3);startUnwalk()end;if _St.selectedAnim~="None"then _St.animEnabled=false;_tw(0.3);setSelectedAnim(_St.selectedAnim)end
if _St.autoBatToggled then local hum2=char:FindFirstChildOfClass(_HM);if hum2 then hum2.AutoRotate=false end end;if _St.holdInfJumpEnabled then stopHoldInfJump();_tw(0.2);startHoldInfJump()end;if type(setSideVisible)=="function"then setSideVisible(_St.sideButtonsVisible) end
if _St.headlessEnabled or _St.korbloxEnabled then _tw(0.2);if applyCharterToChar then applyCharterToChar(char)end end
end
do
local _raw=_rfs("CrimsonHubConfig.json")
if _raw then
local _ok,_cfg=pcall(function()return _HS:JSONDecode(_raw)end)
if _ok and type(_cfg)=="table"then
_St.activeBgImg="original";if girlImg then girlImg.Image="rbxassetid://92955877858671"end
if type(_cfg.sideButtonsVisible)=="boolean"then _St.sideButtonsVisible=_cfg.sideButtonsVisible end
end
end
end
_St.activeBgImg="original";_St.lineEspColor="red";if girlImg then girlImg.Image="rbxassetid://92955877858671"end;if setMonoTheme then setMonoTheme("original")end
do
local function lockBlackOutline(obj)
local st=obj:FindFirstChildOfClass(_USK)
if not st then st=_I(_USK,obj);st.Thickness=1 end
st.Color=C.border
st:GetPropertyChangedSignal("Color"):Connect(function()if st.Parent and st.Color~=C.border then st.Color=C.border end end)
end
for _,obj in ipairs(root:GetDescendants())do
if obj:IsA("GuiButton")then
local hasText=obj:IsA(_TB)and obj.Text~=""
local isTab=obj.Parent==tabStack;local keepTransparent=(not hasText)or obj:GetAttribute("CrimsonTransparentAction")==true
if isTab then obj[_BgC]=C.void;obj[_BgT]=0 elseif keepTransparent then obj[_BgT]=1 else local bc=obj[_BgC];local selected=bc.R>0.45 and bc.R>bc.G*1.4 and bc.R>bc.B*1.3;obj[_BgC]=selected and C.purple or C.void;obj[_BgT]=0 end
if hasText then obj[_TSC]=_C(0,0,0);obj[_TST]=0.48;lockBlackOutline(obj)end
elseif obj:IsA("TextBox")then
obj[_BgC]=C.void;obj[_BgT]=0;obj[_TSC]=_C(0,0,0);obj[_TST]=0.5;lockBlackOutline(obj)
end
end
end
gui.Enabled=true;root.Visible=true;root.Active=true;_apbl();LP.CharacterAdded:Connect(setupChar)
if LP.Character then
_ts(function()setupChar(LP.Character);_loadConfigAndStartAutosave()end)
else
_loadConfigAndStartAutosave()
end
print("[BOTTEGA] Loaded!")
do
local _respawning=false
local function forceReset(char)
if _respawning then return end;_respawning=true
_ts(function()
-- new instaReset handles retries internally; call it once
if _St.instantResetOnDeathEnabled and LP.Character==char and char.Parent then pcall(instaReset)end
task.delay(0.5,function()_respawning=false end)
end)
end
local function hookHumanoid(char)
local hum=char:FindFirstChildOfClass(_HM)or char:WaitForChild(_HM,5);if not hum then return end
hum.Died:Connect(function()
_cleanupDeadCharacterMotion(char)
if _St.instantResetOnDeathEnabled then forceReset(char)end
end)
hum.HealthChanged:Connect(function(hp)
if hp<=0 then _cleanupDeadCharacterMotion(char);if _St.instantResetOnDeathEnabled then forceReset(char)end end
end)
hum.StateChanged:Connect(function(_,newState)
if newState==_HST.Dead then _cleanupDeadCharacterMotion(char);if _St.instantResetOnDeathEnabled then forceReset(char)end end
end)
end
if LP.Character then hookHumanoid(LP.Character)end
LP.CharacterAdded:Connect(function(char)
_respawning=false;_tw(0.2);hookHumanoid(char)
end)
end
do
if _G.VX7AntiCollision and type(_G.VX7AntiCollision.Destroy)=="function"then pcall(_G.VX7AntiCollision.Destroy)end
_G.VX7AntiCollision=nil
if _G.VHAlwaysOnAntiCollision then pcall(function()_G.VHAlwaysOnAntiCollision:Disconnect()end)end

local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local LP=Players.LocalPlayer

-- Anti Fling / Walk Through Players by Relapse (always on)
_G.VHAlwaysOnAntiCollision=RunService.Stepped:Connect(function()
for _,p in ipairs(Players:GetPlayers())do
if p~=LP and p.Character then
for _,part in ipairs(p.Character:GetChildren())do
if part:IsA("BasePart")then
part.CanCollide=false
end
end
end
end
end)
end
-- K7 Anti Drop is installed above; no teleporting void-recovery worker.
UIS.JumpRequest:Connect(function()
if not _St.infJumpEnabled or _St.holdInfJumpEnabled then return end;local char=LP.Character;if not char then return end;local root=char:FindFirstChild(_HR);local hum=char:FindFirstChildOfClass(_HM);if root and hum then _tryInfJumpPulse(root,hum,true)end
end)
game:GetService("RunService").Heartbeat:Connect(function()
if not _St.infJumpEnabled or _St.holdInfJumpEnabled then return end;local char=LP.Character;if not char then return end;local root=char:FindFirstChild(_HR);local hum=char:FindFirstChildOfClass(_HM);if root and hum then if hum.FloorMaterial~=Enum.Material.Air then _jumpWasGrounded=true;_lastJumpTime=0;return end;if _jumpWasGrounded then _jumpWasGrounded=false end;local currentY=_readRootVelocity(root).Y;if currentY<-120 then _pulseNamedVerticalLinearVelocity(root,"VampireInfJump",-120,0.08)end end
end)
-- K7 speed logic: RenderStepped, raw MoveDirection, Y preserved, no WalkSpeed suppression.
-- Uses this hub's existing Normal/Carry/Lagger values and ownership flags.
if _G._VH_speedControllerCleanup then pcall(_G._VH_speedControllerCleanup)end
local _speedControllerToken={}
_G._VH_speedControllerToken=_speedControllerToken
local _speedRenderConnection,_speedDestroyConnection
local _speedCleanedRoot=nil
local _lastDisplayedSpeed=nil
local function _k7CleanOldSpeedMotor(root)
 if not root or root==_speedCleanedRoot then return end
 _speedCleanedRoot=root
 _St.lastMoveDir=Vector3.zero
 for _,name in ipairs({"VampireSpeedLinearVelocity","VampireSpeedAttachment"})do
  local object=root:FindFirstChild(name)
  if object then pcall(function()object:Destroy()end)end
 end
end
local function _k7SpeedValue()
 if _St.laggerMode==1 then return _St.burstNormalSpeed end
 if _St.laggerMode==2 then return _St.burstCarrySpeed end
 return _St.speedToggled and _St.carrySpeed or _St.normalSpeed
end
local function _k7IsRagdoll(hum)
 local state=hum:GetState()
 return hum.PlatformStand or state==_HST.Physics or state==_HST.Ragdoll or state==_HST.FallingDown
end
_speedRenderConnection=_RS.RenderStepped:Connect(function()
 if _G._VH_speedControllerToken~=_speedControllerToken then return end
 local char=LP.Character
 local hum=char and char:FindFirstChildOfClass(_HM)
 local root=char and char:FindFirstChild(_HR)
 if not hum or not root or hum.Health<=0 or root.Anchored then return end
 _k7CleanOldSpeedMotor(root)
 local spd=_k7SpeedValue()
 if speedLbl and spd~=_lastDisplayedSpeed then _lastDisplayedSpeed=spd;speedLbl.Text=string.format("%.1f",spd)end
 if _k7IsRagdoll(hum)then _St.lastMoveDir=Vector3.zero;return end
 if _St.autoBatToggled or _St.desyncAimbotEnabled or _St.autoLeftEnabled or _St.autoRightEnabled or _St.dropEnabled or _St._tpInProgress then return end
 for _,name in ipairs({"VampireBrakeLinearVelocity","VampireBatLinearVelocity","VampireStandDropLinearVelocity"})do
  local other=root:FindFirstChild(name)
  if other and other.Enabled then return end
 end
 if type(spd)~="number" or spd~=spd or spd<=0 or spd==math.huge then return end
 local md=hum.MoveDirection
 if md.Magnitude>0 then
  _St.lastMoveDir=md
  root.Velocity=_V3(md.X*spd,root.Velocity.Y,md.Z*spd)
 elseif _St.antiRagdollEnabled and _St.lastMoveDir.Magnitude>0 then
  local held=false
  for key in pairs(MOVE_KEYS)do if UIS:IsKeyDown(key)then held=true;break end end
  if held then
   local last=_St.lastMoveDir
   root.Velocity=_V3(last.X*spd,root.Velocity.Y,last.Z*spd)
  end
 end
end)
_G._VH_speedControllerCleanup=function()
 if _speedRenderConnection then _speedRenderConnection:Disconnect();_speedRenderConnection=nil end
 if _speedDestroyConnection then _speedDestroyConnection:Disconnect();_speedDestroyConnection=nil end
 if _G._VH_speedControllerToken==_speedControllerToken then _G._VH_speedControllerToken=nil end
 _speedCleanedRoot=nil
end
_speedDestroyConnection=gui.Destroying:Connect(function()
 if _G._VH_speedControllerToken~=_speedControllerToken then return end
 _G._VH_speedControllerCleanup()
 if _G._VH_AntiDropCleanup then pcall(_G._VH_AntiDropCleanup)end
end)

_RS.RenderStepped:Connect(function()
if _St.stretchedResEnabled then return end;local cam=workspace.CurrentCamera;if cam and _ma(cam.FieldOfView-_St.lockedFOV)>0.01 then cam.FieldOfView=_St.lockedFOV end
end)
local _BB_BASE_H=58;local _BB_BASE_OFFSET=2.2;local _BB_STRETCH_FACTOR=1/0.7;local _bbStretched=false
_RS.RenderStepped:Connect(function()
if not(speedBB and speedBB.Parent)then return end
if _St.stretchedResEnabled then
if not _bbStretched then speedBB.Size=_U(0,220,0,_mf(_BB_BASE_H*_BB_STRETCH_FACTOR));speedBB.StudsOffset=_V3(0,_BB_BASE_OFFSET*_BB_STRETCH_FACTOR,0);_bbStretched=true end
elseif _bbStretched then speedBB.Size=_U(0,220,0,_BB_BASE_H);speedBB.StudsOffset=_V3(0,_BB_BASE_OFFSET,0);_bbStretched=false end
end)
local burstActive=false;local savedNormalSpeed=nil;local savedCarrySpeed=nil;if _St.laggerMode~=0 and setLaggerMode then setLaggerMode(_St.laggerMode)end;if setBurstPreset then setBurstPreset(_St.burstPreset)end;if setStretchFOVVisual then setStretchFOVVisual(_St.stretchFOV)end;if _ssv then _ssv(_St.activeSky)end
_St.activeBgImg="original";_St.lineEspColor="red";if girlImg then girlImg.Image="rbxassetid://92955877858671"end;if setMonoTheme then setMonoTheme("original")end
UIS.InputBegan:Connect(function(inp,gp)
if gp and inp.UserInputType==Enum.UserInputType.Keyboard then return end;if not _isTriggerInput(inp)then return end;local kc=inp.KeyCode;if kc==Keys.tpDown then doTpDown()
elseif kc==Keys.speed then
if _St.laggerMode~=0 then
setLaggerMode(0);_St.speedToggled=false;if _sbr and _sbr.carrySpeed then _sbr.carrySpeed.setOn(false)end;if modeValLbl then modeValLbl.Text="Normal"end
else
_St.speedToggled=not _St.speedToggled;if _sbr and _sbr.carrySpeed then _sbr.carrySpeed.setOn(_St.speedToggled)end;modeValLbl.Text=_St.speedToggled and"Carry"or"Normal"
end
elseif kc==Keys.autoBat then
_St.autoBatToggled=not _St.autoBatToggled;setAutoBat(_St.autoBatToggled);if _St.autoBatToggled then _VH_forceDesyncOff();startBatAimbot()else stopBatAimbot()end
elseif kc==Keys.autoLeft then
_St.autoLeftEnabled=not _St.autoLeftEnabled;if setAutoLeft then setAutoLeft(_St.autoLeftEnabled)end;if _St.autoLeftEnabled then _VH_forceAimbotOff();_VH_forceDesyncOff();startAutoLeft()else stopAutoLeft()end
elseif kc==Keys.autoRight then
_St.autoRightEnabled=not _St.autoRightEnabled;if setAutoRight then setAutoRight(_St.autoRightEnabled)end;if _St.autoRightEnabled then _VH_forceAimbotOff();_VH_forceDesyncOff();startAutoRight()else stopAutoRight()end
elseif kc==Keys.dropBrainrot then if not _St.dropEnabled then runDropBrainrot()end
elseif kc==Keys.desyncAimbot then
_St.desyncAimbotEnabled=not _St.desyncAimbotEnabled;if setDesyncAimbot then setDesyncAimbot(_St.desyncAimbotEnabled)end;if _St.desyncAimbotEnabled then _VH_forceAimbotOff();startDesyncAimbot()else stopDesyncAimbot()end;if _sbr and _sbr.tpDesync then _sbr.tpDesync.setOn(_St.desyncAimbotEnabled)end
elseif kc==Keys.instaReset then instaReset()
elseif kc==Keys.guiHide then toggleGuiVis()
elseif kc==Keys.lagger then
if _St.speedChangeMethod=="v2"then
if burstActive then _St.normalSpeed=savedNormalSpeed or _St.normalSpeed;_St.carrySpeed=savedCarrySpeed or _St.carrySpeed;if normalBox then normalBox.Text=tostring(_St.normalSpeed)end;if carryBox then carryBox.Text=tostring(_St.carrySpeed)end;burstActive=false;_G._VH_burstActive=false end;toggleLaggerMode()
else
if _St.laggerMode~=0 then setLaggerMode(0)end
if not burstActive then
savedNormalSpeed=_St.normalSpeed;savedCarrySpeed=_St.carrySpeed;_St.normalSpeed=_St.burstNormalSpeed;_St.carrySpeed=_St.burstCarrySpeed;if normalBox then normalBox.Text=tostring(savedNormalSpeed)end;if carryBox then carryBox.Text=tostring(savedCarrySpeed)end;burstActive=true;_G._VH_burstActive=true
else
_St.normalSpeed=savedNormalSpeed;_St.carrySpeed=savedCarrySpeed;if normalBox then normalBox.Text=tostring(savedNormalSpeed)end;if carryBox then carryBox.Text=tostring(savedCarrySpeed)end;burstActive=false;_G._VH_burstActive=false
end
end
end
end)
do
local CARRY_HOLD=0.3;local FLICKER_GRACE=0.12;local SCAN_EVERY=0.1;local lastCarryTrue=-_mh;local lastCdSeen=-_mh;local _accum=0;local SAFE_WEAPON_WORDS={"bat","slap","medusa","head","stone"}
local function safeIsWeaponName(n)
n=tostring(n):lower();for _,w in ipairs(SAFE_WEAPON_WORDS)do if n:find(w)then return true end end
return false
end
local SAFE_IGNORE_NAMES={
["animate"]=true,["animsaves"]=true,["health"]=true,["rig"]=true,
["body colors"]=true,["bodycolors"]=true,["humanoid"]=true,
["head"]=true,["torso"]=true,["uppertorso"]=true,["lowertorso"]=true,
["humanoidrootpart"]=true,
}
local function safeIsIgnoredModel(m)
local n=m.Name:lower();if SAFE_IGNORE_NAMES[n]then return true end;if safeIsWeaponName(n)then return true end;if m:FindFirstChildOfClass(_HM)then return true end;if m:FindFirstChildWhichIsA("Accoutrement",true)then return true end
return false
end
isHoldingBrainrot=function()
local char=LP.Character;if not char then return false end
for _,obj in ipairs(char:GetChildren())do
if obj:IsA("Tool")and not safeIsWeaponName(obj.Name)then
return true,"tool",obj.Name
end
end
for _,obj in ipairs(char:GetChildren())do
if obj:IsA("Model")and not safeIsIgnoredModel(obj)and obj:FindFirstChildWhichIsA("BasePart")then
return true,"model",obj.Name
end
end
local hum=char:FindFirstChildOfClass(_HM);local seated=hum and(hum.Sit or hum.SeatPart~=nil);local root=char:FindFirstChild(_HR)or char.PrimaryPart
if root and not seated then
local ok,parts=pcall(function()return root:GetConnectedParts(true)end)
if ok and parts then
for _,p in ipairs(parts)do
if not p:IsDescendantOf(char)and not p:IsA("Seat")and not p:IsA("VehicleSeat")then
local tool=p:FindFirstAncestorWhichIsA("Tool");local nameForFilter=(tool and tool.Name)or p.Name
if not safeIsWeaponName(nameForFilter)then
local om=p:FindFirstAncestorOfClass("Model")
if not(om and _PL:GetPlayerFromCharacter(om))then
local label=(om and om.Name)or(tool and tool.Name)or p.Name
return true,"weld",label
end
end
end
end
end
end
return false
end
local function safeIsTimer()
local pg=LP:FindFirstChild("PlayerGui");if not pg then return false end;local cam=workspace.CurrentCamera;local vp=(cam and cam.ViewportSize)or Vector2.new(1280,720)
for _,sg in ipairs(pg:GetChildren())do
if sg:IsA("ScreenGui")and sg.Enabled then
for _,d in ipairs(sg:GetDescendants())do
if(d:IsA(_TL)or d:IsA(_TB))and d.Visible and d.TextTransparency<0.5 then
local t=(d.Text or""):gsub("%s","")
if#t>=1 and#t<=5 then
local isClock=t:match("^0?0:%d%d$")~=nil;local digit=tonumber(t);local isDigit=digit~=nil and digit>=1 and digit<=9
if isClock or isDigit then
local sz=d[_AbS];local pos=d.AbsolutePosition;local cx=pos.X+sz.X/2;local cy=pos.Y+sz.Y/2;local centeredX=cx>vp.X*0.20 and cx<vp.X*0.80;local inBandY=cy>vp.Y*0.03 and cy<vp.Y*0.90;local bigEnough=(isClock and sz.Y>=20)or(sz.Y>=50)
if centeredX and inBandY and bigEnough then
return true,t
end
end
end
end
end
end
end
return false
end
_RS.Heartbeat:Connect(function(dt)
_accum = _accum + dt;if _accum<SCAN_EVERY then return end;_accum=0;local now=os.clock();local needSafety=_St.autoLeftEnabled or _St.autoRightEnabled or _St.autoBatToggled or _St.desyncAimbotEnabled;local holding,source,detail=false,nil,nil
if needSafety then
pcall(function()holding,source,detail=isHoldingBrainrot()end) if holding then lastCarryTrue=now end end;local carrying=needSafety and(now-lastCarryTrue)<CARRY_HOLD;local timerOn,timerText=false,nil
if needSafety then
pcall(function()timerOn,timerText=safeIsTimer()end) if timerOn then lastCdSeen=now end end;local countdownActive=needSafety and(now-lastCdSeen)<FLICKER_GRACE
_St.safetyLocked=needSafety and(countdownActive or carrying)
end)
end
_ts(function()
local joinSound=_I("Sound");joinSound.SoundId=_RBX.."77011934666860";joinSound.Volume=1;joinSound.Parent=game:GetService("SoundService");joinSound:Play();game:GetService("Debris"):AddItem(joinSound,30)
end)
local Stats=game:GetService("Stats");local _fpsData={lastTick=tick(),frameCount=0,fps=0,ping=0}
_RS.RenderStepped:Connect(function()
_fpsData.frameCount=_fpsData.frameCount+1
end)
_ts(function()
while _tw(0.5)do
local now=tick();local elapsed=now-_fpsData.lastTick
if elapsed>0 then
_fpsData.fps=_mf(_fpsData.frameCount/elapsed);_fpsData.frameCount=0;_fpsData.lastTick=now
pcall(function()
_fpsData.ping=_mf(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
end)
if statsLbl and statsLbl.Parent then
statsLbl.Text=string.format("FPS: %d  |  PING: %d",_fpsData.fps,_fpsData.ping);if _fpsData.fps>=55 then statsLbl[_TC3]=_C(200,60,60)
elseif _fpsData.fps>=35 then statsLbl[_TC3]=_C(170,40,40)
else statsLbl[_TC3]=_C(140,25,25)end
end
if _prl then _St.showProgressFPS=true;_St.showProgressPing=true;_prl.Visible=true;_prl.Text=string.format("FPS %d  |  PING %d ms",_fpsData.fps,_fpsData.ping)end
end
end
end)
if _G._VH_ESP and _G._VH_ESP.cleanup then pcall(_G._VH_ESP.cleanup)end;_G._VH_ESP={conns={},lineFrames={},profileImages={}};local _cam=workspace.CurrentCamera;local espConns=_G._VH_ESP.conns
local function _track(c)_ti(espConns,c);return c end;local espGui=_I("ScreenGui")
espGui.Name="VH_ESP_Layer";espGui.ResetOnSpawn=false;espGui.IgnoreGuiInset=true;espGui.DisplayOrder=999
pcall(function()espGui.ZIndexBehavior=Enum.ZIndexBehavior.Global end)
local espParent=(gethui and gethui())or(CoreGui)or game:GetService("CoreGui")
pcall(function()
local old=espParent:FindFirstChild("VH_ESP_Layer");if old then old:Destroy()end
end)
espGui.Parent=espParent;_G._VH_ESP.gui=espGui
local function createPlayerAura(player)
if player==LP then return end;local char=player.Character;if not char then return end;local oldHL=char:FindFirstChild("VampireHighlight")
if not _St.espAuraEnabled then
if oldHL then oldHL:Destroy()end
return
end
if oldHL then oldHL.FillColor=C.purple;oldHL.OutlineColor=C.purple;return end;local hl=_I("Highlight");hl.Name="VampireHighlight";hl.FillColor=C.purple;hl.FillTransparency=0.7;hl.OutlineColor=C.purple;hl.OutlineTransparency=0.3;hl.Parent=char
end
local function removePlayerAura(player) local char=player and player.Character;if not char then return end;local hl=char:FindFirstChild("VampireHighlight");if hl then hl:Destroy()end end;_seA=function(_) _St.espAuraEnabled=true;for _,pl in ipairs(_PL:GetPlayers())do if pl~=LP then createPlayerAura(pl)end end end
local profileImages=_G._VH_ESP.profileImages
local function createPlayerProfile(player)
if player==LP then return end;_St.espProfileEnabled=true;local char=player.Character;if not char then return end;local head=char:FindFirstChild("Head")or char:FindFirstChild(_HR);if not head then return end;local old=head:FindFirstChild("CrimsonProfileESP");if old then local oldStroke=old:FindFirstChild("CrimsonProfileStroke",true);if oldStroke then oldStroke.Color=C.purple end;return end
local bb=_I("BillboardGui",head);bb.Name="CrimsonProfileESP";bb.Size=_U(0,35,0,35);bb.StudsOffset=_V3(0,3.65,0);bb.AlwaysOnTop=true;bb.LightInfluence=0;bb.MaxDistance=1200;bb.Enabled=true
local card=_I(_FR,bb);card.Name="ProfileCard";card.Size=_Us(1,1);card[_BgC]=_C(0,0,0);card[_BgT]=0.08;card[_BSP]=0;card[_ZI]=3;_I(_UCR,card)[_CRad]=_UD(1,0);local profileStroke=_I(_USK,card);profileStroke.Name="CrimsonProfileStroke";profileStroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border;profileStroke.Color=C.purple;profileStroke.Thickness=1.5;profileStroke.Transparency=0.04
local portrait=_I(_IL,card);portrait.Name="EnemyProfilePicture";portrait.Size=_U(1,-4,1,-4);portrait.Position=_U(0,2,0,2);portrait[_BgT]=1;portrait[_BSP]=0;portrait.ScaleType=Enum.ScaleType.Crop;portrait[_ZI]=4;_I(_UCR,portrait)[_CRad]=_UD(1,0);local fallback="rbxthumb://type=AvatarHeadShot&id="..tostring(player.UserId).."&w=150&h=150";portrait.Image=profileImages[player.UserId]or fallback
if not profileImages[player.UserId]then _ts(function()local ok,img=pcall(function()return _PL:GetUserThumbnailAsync(player.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size150x150)end);if ok and img and img~=""then profileImages[player.UserId]=img;if portrait and portrait.Parent then portrait.Image=img end end end)end
end
local function removePlayerProfile(player)local char=player and player.Character;if not char then return end;local head=char:FindFirstChild("Head")or char:FindFirstChild(_HR);local profile=head and head:FindFirstChild("CrimsonProfileESP");if profile then profile:Destroy()end end
local function setupAura(player)
if player==LP then return end;if player.Character then _ts(function()createPlayerAura(player);createPlayerProfile(player)end)end
_track(player.CharacterAdded:Connect(function()_tw(0.3);createPlayerAura(player);createPlayerProfile(player)end))
end
for _,pl in ipairs(_PL:GetPlayers())do setupAura(pl)end;_track(_PL.PlayerAdded:Connect(setupAura))
_track(_PL.PlayerRemoving:Connect(function(pl)removePlayerAura(pl);removePlayerProfile(pl);profileImages[pl.UserId]=nil end))
_ts(function()
while _G._VH_ESP and _G._VH_ESP.gui==espGui and _tw(2)do
_St.espAuraEnabled=true
_St.espProfileEnabled=true;for _,pl in ipairs(_PL:GetPlayers())do if pl~=LP and pl.Character then if not pl.Character:FindFirstChild("VampireHighlight")then createPlayerAura(pl)end;local head=pl.Character:FindFirstChild("Head")or pl.Character:FindFirstChild(_HR);if head and not head:FindFirstChild("CrimsonProfileESP")then createPlayerProfile(pl)end end end
end
end)
local lineFrames=_G._VH_ESP.lineFrames
local function _mlf()
local f=_I(_FR);f.Name="ln";f[_BSP]=0;f.AnchorPoint=Vector2.new(0.5,0.5);f[_BgC]=_C(235,35,55);f.Visible=false;f[_ZI]=1;f.Parent=espGui;_ti(lineFrames,f)
return f
end
local function _hf(pool,n)for i=n+1,#pool do local fr=pool[i];if fr then fr.Visible=false end end end;_seL=function(_) _St.espLineEnabled=true end
_track(_RS.RenderStepped:Connect(function()
_St.espLineEnabled=true;_cam=workspace.CurrentCamera or _cam;if not _cam then _hf(lineFrames,0);return end
local myChar=LP.Character;local myRoot=myChar and myChar:FindFirstChild(_HR);if not myRoot then _hf(lineFrames,0);return end;local vp=_cam.ViewportSize;local mysp=_cam:WorldToViewportPoint(myRoot.Position);local fromX,fromY;if mysp.Z>0 then fromX,fromY=mysp.X,mysp.Y else fromX,fromY=vp.X/2,vp.Y end
local lineColor=_St.lineEspColor=="white"and _C(235,235,235)or C.purple;local lineIndex=0
for _,p in ipairs(_PL:GetPlayers())do
if p~=LP and p.Character then local hrp=p.Character:FindFirstChild(_HR)
if hrp then
local sp=_cam:WorldToViewportPoint(hrp.Position);local tx,ty=sp.X,sp.Y;if sp.Z<0 then tx=vp.X-tx;ty=vp.Y-ty end;lineIndex=lineIndex+1;local f=lineFrames[lineIndex]or _mlf();local dx,dy=tx-fromX,ty-fromY;local dist=_msq(dx*dx+dy*dy);if dist==dist and dist>0 then f.Size=_U(0,dist,0,2);f.Position=_U(0,(fromX+tx)/2,0,(fromY+ty)/2);f.Rotation=math.deg(_mat(dy,dx));f[_BgC]=lineColor;f[_BgT]=0;f.Visible=true else f.Visible=false end
end end end
_hf(lineFrames,lineIndex)
end))
_G._VH_ESP.cleanup=function()
for _,c in ipairs(_G._VH_ESP.conns or{})do pcall(function()c:Disconnect()end)end;if _G._VH_ESP.gui then pcall(function()_G._VH_ESP.gui:Destroy()end)end;for _,pl in ipairs(_PL:GetPlayers())do local ch=pl.Character;if ch then local hl=ch:FindFirstChild("VampireHighlight");if hl then hl:Destroy()end;local head=ch:FindFirstChild("Head")or ch:FindFirstChild(_HR);local profile=head and head:FindFirstChild("CrimsonProfileESP");if profile then profile:Destroy()end end end;_G._VH_ESP.conns={};_G._VH_ESP.lineFrames={};_G._VH_ESP.profileImages={}
end
_ts(function()
_tw(0.2);if _seA then _seA(true)end;if _seL then _seL(true)end
end)
end))
