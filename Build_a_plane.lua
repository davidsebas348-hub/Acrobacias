if not game:IsLoaded() then game.Loaded:Wait() end

local _A=game:GetService(string.char(80,108,97,121,101,114,115))
local _B=game:GetService(string.char(82,117,110,83,101,114,118,105,99,101))
local _p=_A.LocalPlayer

local _r,_h

local function _sC()
	local _c=_p.Character or _p.CharacterAdded:Wait()
	_r=_c:WaitForChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
	_h=_c:WaitForChild(string.char(72,117,109,97,110,111,105,100))
end
_sC()
_p.CharacterAdded:Connect(_sC)

local _g=Instance.new(string.char(83,99,114,101,101,110,71,117,105))
_g.Name=string.char(83,112,105,110,70,108,105,112,71,117,105)
_g.ResetOnSpawn=false
_g.Parent=game.CoreGui

local _f=Instance.new(string.char(70,114,97,109,101),_g)
_f.Size=UDim2.new(0,400,0,200)
_f.Position=UDim2.new(.5,-200,.5,-100)
_f.BackgroundColor3=Color3.fromRGB(30,30,30)
_f.Active=true
_f.Draggable=true

local function _cB(t,p,c)
	local b=Instance.new(string.char(84,101,120,116,66,117,116,116,111,110),_f)
	b.Text=t
	b.Size=UDim2.new(0,120,0,40)
	b.Position=p
	b.BackgroundColor3=c
	b.TextColor3=Color3.new(1,1,1)
	b.TextSize=18
	return b
end

local function _cT(t,p)
	local x=Instance.new(string.char(84,101,120,116,66,111,120),_f)
	x.PlaceholderText=t
	x.Size=UDim2.new(0,120,0,30)
	x.Position=p
	x.ClearTextOnFocus=false
	x.Text=""
	x.TextColor3=Color3.new(1,1,1)
	x.BackgroundColor3=Color3.fromRGB(50,50,50)
	x.TextScaled=true
	return x
end

local _sB=_cB(string.char(83,80,73,78),UDim2.new(0,10,0,150),Color3.fromRGB(0,200,255))
local _fB=_cB(string.char(70,76,73,80),UDim2.new(0,160,0,150),Color3.fromRGB(200,0,200))

local _sT=_cT(string.char(83,112,105,110,32,86,117,101,108,116,97,115),UDim2.new(0,10,0,10))
local _sS=_cT(string.char(83,112,105,110,32,86,101,108,111,99,105,100,97,100),UDim2.new(0,160,0,10))
local _fT=_cT(string.char(70,108,105,112,32,86,117,101,108,116,97,115),UDim2.new(0,10,0,60))
local _fS=_cT(string.char(70,108,105,112,32,86,101,108,111,99,105,100,97,100),UDim2.new(0,160,0,60))

local function _gN(b,d)
	local n=tonumber(b.Text)
	return n or d
end

local _sCnn
_sB.MouseButton1Click:Connect(function()
	if not _h or not _h.Sit then return end
	if _sCnn then
		_sCnn:Disconnect()
		_sCnn=nil
	else
		local t=_gN(_sT,1)*360
		local s=_gN(_sS,10)
		local r=0
		_sCnn=_B.RenderStepped:Connect(function()
			if _r then
				local st=math.min(s,t-r)
				_r.CFrame=_r.CFrame*CFrame.Angles(0,math.rad(st),0)
				r+=st
				if r>=t then
					_sCnn:Disconnect()
					_sCnn=nil
				end
			end
		end)
	end
end)

local _fCnn
_fB.MouseButton1Click:Connect(function()
	if not _h or not _h.Sit then return end
	if _fCnn then
		_fCnn:Disconnect()
		_fCnn=nil
	else
		local t=_gN(_fT,1)*360
		local s=_gN(_fS,10)
		local r=0
		_fCnn=_B.RenderStepped:Connect(function()
			if _r then
				local st=math.min(s,t-r)
				_r.CFrame=_r.CFrame*CFrame.Angles(math.rad(st),0,0)
				r+=st
				if r>=t then
					_fCnn:Disconnect()
					_fCnn=nil
				end
			end
		end)
	end
end)
