-- FunHub V5.3 (new GUI port)

local spilled7 = {}; local spilled6 = {}; local spilled4 = {}; local spilled3 = {}; 

if getgenv then
	spilled4.genv = getgenv() or {}
else
	spilled4.genv = {}
end

if spilled4.genv.FunHub and spilled4.genv.FunHub.Unload then
	pcall(spilled4.genv.FunHub.Unload)
end

spilled4.instance = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
spilled3.n6 = bit32.bxor(474636278, 469925794)

local spilled = {}; function spilled.fn20_0()
	spilled4.instance = gethui() or spilled4.instance
end

spilled3.n7 = bit32.bxor(474636278, 80303900)
pcall(spilled.fn20_0)
spilled6.tbl = { alive = true, cleanups = {}, conns = {} }
spilled6.tbl.connect = (function(arg) return function(F,N)local e=F:Connect(N); arg .conns[# arg .conns+1]=e;if# arg .conns>( arg .trim or 600)then N,F={},ipairs;for Q,Q in F( arg .conns)do if type(Q)=="function"then N[#N+1]=Q;elseif Q.Connected then N[#N+1]=Q;end;end; arg .conns, arg .trim=N,#N*2+600;end;return e;end end)(spilled6.tbl)
spilled6.tbl2 = {}
local HttpService = game:GetService("HttpService")
local tbl7 = {}
local flag = false

pcall(function()
	local data = isfile("FunHub_Settings.json") and HttpService:JSONDecode(readfile("FunHub_Settings.json"))
	if type(data) ~= "table" then
		return
	end
	tbl7 = data
end)

spilled6.tbl2.save = function()
	pcall(function()
		writefile("FunHub_Settings.json", HttpService:JSONEncode(tbl7))
	end)
end

spilled6.tbl2.get = function(F,N)if  tbl7 [F]==nil then return N;end;N= tbl7 ;return N[F];end

spilled6.tbl2.set = function(arg, arg2)
	tbl7[arg] = arg2
	if flag then
		return
	end
	flag = true

	task.delay(0.5, function()
		flag = false
		spilled6.tbl2.save()
	end)
end

spilled6.tbl.stop = function()
	if spilled6.tbl.alive then
		spilled6.tbl.alive = false
		spilled6.tbl2.save()

		for _, conn in ipairs(spilled6.tbl.conns) do
			if type(conn) ~= "function" then
				conn:Disconnect()
			else
				pcall(conn)
			end
		end

		for _, cleanup in ipairs(spilled6.tbl.cleanups) do
			pcall(cleanup)
		end

		spilled4.genv.FunHub = nil
		return
	end
end

spilled4.UserInputService = game:GetService("UserInputService")
spilled4.TweenService = game:GetService("TweenService")
spilled4.color = Color3.fromRGB
spilled7.n9 = bit32.bxor(474636278, 3722042233)

-- junk-number leftovers from the original are read but never matter: default them
for _, t in ipairs({spilled3, spilled4, spilled6, spilled7}) do
	setmetatable(t, {__index = function(_, k)
		if type(k) == "string" and k:match("^n[%d_]*$") then
			return 7
		end
	end})
end


-- ============================================================================
-- GUI CORE (new GUI): theme, window, tabs, rows, panels, option popups, toasts
-- ============================================================================
spilled4.n2, spilled4.n50, spilled7.n58 = 7, 11, 13 -- inert seeds, old script derives dummy ids from them

local UI = {}
spilled6.UI = UI

do
	local TweenService = spilled4.TweenService
	local UserInputService = spilled4.UserInputService
	local RunService = game:GetService("RunService")
	local Stats = game:GetService("Stats")
	local connect = spilled6.tbl.connect
	local cfg = spilled6.tbl2
	local rgb = Color3.fromRGB
	local guiParent = spilled4.instance

	-- config
	local kTitle = "FUNHUB V5.3"
	local kSubText = "FunHub"
	local kToggleKeys = { Enum.KeyCode.LeftControl, Enum.KeyCode.RightControl }

	for _, name in ipairs({ "FunHub", "FunHub_Banner", "FunHub_Toasts", "FunHub_Panels", "FunHub_Actions", "FunHub_ESP", "FunHub_Progress" }) do
		local old = guiParent:FindFirstChild(name)
		if old then
			old:Destroy()
		end
	end

	-- theme
	local C = {
		bg = rgb(12, 18, 45),
		hdr = rgb(6, 9, 24),
		row = rgb(18, 26, 62),
		text = rgb(210, 225, 255),
		title = rgb(230, 235, 255),
		mute = rgb(130, 145, 185),
		slate = rgb(40, 60, 140),
		sel = rgb(70, 100, 200),
		white = rgb(255, 255, 255),
		btn = rgb(8, 12, 32),
		close = rgb(10, 14, 34),
		track = rgb(20, 30, 80),
		fill = rgb(60, 90, 200),
		hover = rgb(28, 40, 95),
		soft = rgb(12, 18, 45),
		off = rgb(24, 34, 80),
		border = rgb(40, 60, 140),
		accentB = rgb(120, 150, 230),
		green = rgb(0, 200, 0),
		red = rgb(255, 90, 90),
		warn = rgb(255, 110, 110),
	}
	spilled6.theme = C

	local strokeGradient = ColorSequence.new({
		ColorSequenceKeypoint.new(0, C.slate),
		ColorSequenceKeypoint.new(1, C.white),
	})
	local fontBold = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
	local fontHeavy = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
	local fontMont = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
	spilled4.font, spilled4.font2, spilled4.font3 = fontBold, fontHeavy, fontBold
	local tweenFast = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

	local kMouse1 = Enum.UserInputType.MouseButton1
	local kTouch = Enum.UserInputType.Touch
	local kMouseMove = Enum.UserInputType.MouseMovement
	local alignLeft = Enum.TextXAlignment.Left
	local alignRight = Enum.TextXAlignment.Right
	local EN_DASH = "\226\128\147"
	local MULT = "\195\151"

	spilled4.mouseButton1, spilled4.touch, spilled4.mouseMovement = kMouse1, kTouch, kMouseMove

	-- compat table the old logic expects
	local mobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
	local baseScale = 1
	if mobile then
		local vp = workspace.CurrentCamera.ViewportSize
		baseScale = math.clamp((math.min(vp.X, vp.Y) - 60) / 420, 0.5, 0.9)
	end
	local T3 = {
		rows = {},
		open = true,
		mobile = mobile,
		size = baseScale,
		esp = mobile and 0.9 or 1,
		names = {},
		toasts = {},
		spot = function(u)
			return u
		end,
		tap = function(n)
			return n
		end,
	}
	spilled6.tbl3 = T3
	T3.fade = function(obj, t, props)
		TweenService:Create(obj, TweenInfo.new(t, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
	end

	-- helpers
	local function new(class, props, parent)
		local inst = Instance.new(class)
		if props then
			for k, v in pairs(props) do
				inst[k] = v
			end
		end
		if parent then
			inst.Parent = parent
		end
		return inst
	end
	spilled6.fn = new
	local function corner(inst, radius)
		return new("UICorner", { CornerRadius = radius }, inst)
	end
	spilled6.fn3 = corner
	local function stroke(inst, rotation)
		local s = new("UIStroke", { Color = C.white, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, inst)
		new("UIGradient", { Color = strokeGradient, Rotation = rotation or 205.421 }, s)
		return s
	end
	local layoutCounter = 0
	local function nextOrder()
		layoutCounter = layoutCounter + 1
		return layoutCounter
	end
	local function trackColor(on)
		local k = on and 0.9 or 0.4
		return Color3.new(C.slate.R * k, C.slate.G * k, C.slate.B * k)
	end
	local function setSelected(body, on)
		body:SetAttribute("sel", on and true or false)
		body.BackgroundColor3 = on and C.slate or C.row
	end
	UI.setSelected = setSelected

	local function makeDraggable(handle, target, saveKey)
		local dragging, startPos, startFramePos = false, nil, nil
		handle.Active = true
		if saveKey then
			local p = cfg.get(saveKey, nil)
			if type(p) == "table" and #p == 4 then
				target.Position = UDim2.new(p[1], p[2], p[3], p[4])
			end
		end
		handle.InputBegan:Connect(function(input)
			if input.UserInputType ~= kMouse1 and input.UserInputType ~= kTouch then
				return
			end
			dragging, startPos, startFramePos = true, input.Position, target.Position
			T3.dragMoved = false
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
					if saveKey and T3.dragMoved then
						local q = target.Position
						cfg.set(saveKey, { q.X.Scale, q.X.Offset, q.Y.Scale, q.Y.Offset })
					end
				end
			end)
		end)
		connect(UserInputService.InputChanged, function(input)
			if dragging and (input.UserInputType == kMouseMove or input.UserInputType == kTouch) then
				local d = input.Position - startPos
				if math.abs(d.X) + math.abs(d.Y) > 4 then
					T3.dragMoved = true
				end
				target.Position = UDim2.new(
					startFramePos.X.Scale, startFramePos.X.Offset + d.X,
					startFramePos.Y.Scale, startFramePos.Y.Offset + d.Y
				)
			end
		end)
	end

	-- fuzzy match used by the Hide GUI list
	local function lev(a, b)
		local la, lb = #a, #b
		local prev = {}
		for j = 0, lb do
			prev[j] = j
		end
		for i = 1, la do
			local cur = { [0] = i }
			for j = 1, lb do
				local cost = a:sub(i, i) == b:sub(j, j) and 0 or 1
				cur[j] = math.min(prev[j] + 1, cur[j - 1] + 1, prev[j - 1] + cost)
			end
			prev = cur
		end
		return prev[lb]
	end
	T3.guess = function(text, list)
		local q = tostring(text):lower():gsub("[^%w]", "")
		if q == "" then
			return nil
		end
		local best, bestScore = nil, 0.45
		for _, item in ipairs(list) do
			local s = item:lower():gsub("[^%w]", "")
			local score = lev(q, s) / math.max(#q, #s)
			if s:sub(1, #q) == q then
				score = math.min(score, 0.05)
			elseif s:find(q, 1, true) then
				score = math.min(score, 0.1)
			end
			if score < bestScore then
				best, bestScore = item, score
			end
		end
		return best
	end

	-- registry of rows (so linked toggles stay in sync)
	local rows = {}
	T3.rows = rows
	local function refreshAll()
		for _, r in ipairs(rows) do
			r.paint()
		end
	end
	T3.refresh = refreshAll
	UI.refresh = refreshAll

	-- =========================== toasts ===========================
	local toastGui = new("ScreenGui", {
		Name = "FunHub_Toasts",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		DisplayOrder = 1003,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	}, guiParent)
	T3.toastGui = toastGui
	local toastHost = new("Frame", {
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, 16, 1, -16),
		Size = UDim2.new(0, 230, 0, 240),
		BackgroundTransparency = 1,
	}, toastGui)
	new("UIListLayout", {
		VerticalAlignment = Enum.VerticalAlignment.Bottom,
		Padding = UDim.new(0, 6),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, toastHost)
	if mobile then
		toastHost.AnchorPoint = Vector2.new(0, 0)
		toastHost.Position = UDim2.new(0, 10, 0, 6)
		toastHost.UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Top
		new("UIScale", { Scale = baseScale }, toastHost)
	end
	local toastN = 0
	T3.toast = function(title, on, text)
		toastN = toastN + 1
		while #T3.toasts >= 4 do
			table.remove(T3.toasts, 1):Destroy()
		end
		local slot = new("Frame", { Size = UDim2.new(1, 0, 0, 44), BackgroundTransparency = 1, LayoutOrder = toastN }, toastHost)
		T3.toasts[#T3.toasts + 1] = slot
		local card = new("Frame", {
			Name = "Card",
			Size = UDim2.fromScale(1, 1),
			Position = UDim2.new(-1, -40, 0, 0),
			BackgroundColor3 = C.bg,
			BackgroundTransparency = 0.15,
			BorderSizePixel = 0,
		}, slot)
		corner(card, UDim.new(0, 10))
		stroke(card)
		corner(new("Frame", {
			Size = UDim2.fromOffset(8, 8),
			Position = UDim2.new(0, 14, 0.5, -4),
			BackgroundColor3 = on and C.white or C.mute,
			BorderSizePixel = 0,
		}, card), UDim.new(1, 0))
		new("TextLabel", {
			Size = UDim2.new(1, -44, 0, 16),
			Position = UDim2.fromOffset(32, 6),
			BackgroundTransparency = 1,
			Text = tostring(title),
			TextColor3 = C.white,
			TextSize = 15,
			FontFace = fontBold,
			TextXAlignment = alignLeft,
			TextTruncate = Enum.TextTruncate.AtEnd,
		}, card)
		new("TextLabel", {
			Size = UDim2.new(1, -44, 0, 14),
			Position = UDim2.fromOffset(32, 23),
			BackgroundTransparency = 1,
			Text = text or (on and "Enabled" or "Disabled"),
			TextColor3 = on and C.text or C.mute,
			TextSize = 12,
			FontFace = fontBold,
			TextXAlignment = alignLeft,
			TextTruncate = Enum.TextTruncate.AtEnd,
		}, card)
		TweenService:Create(card, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0, 0, 0, 0) }):Play()
		task.delay(1.8, function()
			if not card.Parent then
				return
			end
			TweenService:Create(card, TweenInfo.new(0.2, Enum.EasingStyle.Quad), { Position = UDim2.new(-1, -40, 0, 0) }):Play()
			task.delay(0.22, function()
				local i = table.find(T3.toasts, slot)
				if i then
					table.remove(T3.toasts, i)
				end
				slot:Destroy()
			end)
		end)
	end

	-- =========================== key binds (right click a row) ===========================
	local binds = {}
	local listening = nil
	local windowOpen = cfg.get("funhub:winOpen", true) ~= false
	local setWindowOpen

	local function keyOf(id)
		local k = cfg.get("funhub:key:" .. id, "")
		if type(k) == "string" and k ~= "" then
			return k
		end
		return nil
	end
	local function paintName(label, base, id, forced)
		local k = forced or keyOf(id)
		local name = T3.names[id] or base
		label.RichText = true
		label.Text = name .. (k and (' <font color="rgb(111,131,166)">(' .. k .. ")</font>") or "")
	end
	spilled4.fn7 = paintName
	local function bindKey(btn, label, base, id, action)
		binds[id] = action
		paintName(label, base, id)
		btn.MouseButton2Click:Connect(function()
			local same = listening and listening.id == id
			if listening then
				listening.stop()
				if same then
					return
				end
			end
			paintName(label, base, id, "...")
			local conn
			local me
			me = {
				id = id,
				stop = function()
					conn:Disconnect()
					if listening == me then
						listening = nil
					end
					paintName(label, base, id)
				end,
			}
			listening = me
			conn = UserInputService.InputBegan:Connect(function(input)
				if input.UserInputType ~= Enum.UserInputType.Keyboard then
					return
				end
				cfg.set("funhub:key:" .. id, input.KeyCode ~= Enum.KeyCode.Backspace and input.KeyCode.Name or "")
				T3.keySetAt = os.clock()
				me.stop()
			end)
		end)
	end

	connect(UserInputService.InputBegan, function(input, processed)
		if input.UserInputType ~= Enum.UserInputType.Keyboard then
			return
		end
		if processed or listening or UserInputService:GetFocusedTextBox() then
			return
		end
		if os.clock() - (T3.keySetAt or -9) < 0.15 then
			return
		end
		if table.find(kToggleKeys, input.KeyCode) then
			setWindowOpen(not windowOpen)
			return
		end
		local name = input.KeyCode.Name
		for id, fn in pairs(binds) do
			if keyOf(id) == name then
				task.spawn(fn)
			end
		end
	end)

	-- =========================== rows ===========================
	local attachOptions, kit

	local SWITCH_BIG = {
		rowHeight = 26,
		padded = true,
		labelProps = { TextSize = 16, FontFace = fontBold },
		trackSize = UDim2.new(0, 42, 0, 22),
		trackPos = UDim2.new(1, -56, 0.5, -11),
		knobSize = UDim2.new(0, 18, 0, 18),
		knobOff = UDim2.new(0, 2, 0.5, -9),
		knobOn = UDim2.new(1, -20, 0.5, -9),
		colorOff = trackColor(false),
		colorOn = trackColor(true),
		animate = true,
		dotsX = -86,
	}
	local SWITCH_SMALL = {
		rowHeight = 24,
		padded = false,
		labelProps = { TextSize = 14, Font = Enum.Font.GothamBold },
		trackSize = UDim2.new(0, 38, 0, 20),
		trackPos = UDim2.new(1, -52, 0.5, -10),
		knobSize = UDim2.new(0, 16, 0, 16),
		knobOff = UDim2.new(0, 2, 0.5, -8),
		knobOn = UDim2.new(1, -18, 0.5, -8),
		colorOff = C.row,
		colorOn = rgb(30, 50, 130),
		animate = false,
		dotsX = -82,
	}

	local function makeDots(parent, x)
		local dots = new("TextButton", {
			Size = UDim2.fromOffset(22, 22),
			Position = UDim2.new(1, x, 0.5, -11),
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			ZIndex = 5,
		}, parent)
		for i = -1, 1 do
			corner(new("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Size = UDim2.fromOffset(3, 3),
				Position = UDim2.new(0.5, 0, 0.5, i * 5),
				BackgroundColor3 = C.white,
				BorderSizePixel = 0,
				ZIndex = 6,
			}, dots), UDim.new(1, 0))
		end
		return dots
	end

	-- api = { get = fn -> bool, fire = fn }; extra = { id, opts(builder), title, quiet }
	local function makeSwitch(parent, text, api, spec, extra)
		api = api or {}
		spec = spec or SWITCH_BIG
		extra = extra or {}

		local row = new("Frame", {
			Size = UDim2.new(1, 0, 0, spec.rowHeight),
			BackgroundTransparency = 1,
			LayoutOrder = nextOrder(),
		}, parent)
		if spec.padded then
			new("UIPadding", { PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6) }, row)
		end
		local inner = new("Frame", { Size = UDim2.new(1, -8, 1, 0), BackgroundTransparency = 1 }, row)
		local label = new("TextLabel", {
			Size = UDim2.new(1, extra.opts and -102 or -70, 1, 0),
			Position = UDim2.new(0, 14, 0, 0),
			BackgroundTransparency = 1,
			Text = text,
			TextColor3 = C.text,
			TextXAlignment = alignLeft,
			TextTruncate = Enum.TextTruncate.AtEnd,
			RichText = true,
		}, inner)
		for k, v in pairs(spec.labelProps) do
			label[k] = v
		end
		local track = new("Frame", {
			Size = spec.trackSize,
			Position = spec.trackPos,
			BackgroundColor3 = spec.colorOff,
			BorderSizePixel = 0,
		}, inner)
		corner(track, UDim.new(1, 0))
		local knob = new("Frame", {
			Size = spec.knobSize,
			Position = spec.knobOff,
			BackgroundColor3 = C.text,
			BorderSizePixel = 0,
		}, track)
		corner(knob, UDim.new(1, 0))
		local button = new("TextButton", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
		}, inner)
		if extra.opts then
			local dots = makeDots(inner, spec.dotsX)
			attachOptions(dots, extra.optTitle or text, extra.opts)
		end

		local sw = { on = nil, state = false, label = label }
		function sw.paint()
			local on = sw.state
			if api.get then
				local ok, v = pcall(api.get)
				on = ok and v == true
			end
			if on == sw.on then
				return
			end
			local first = sw.on == nil
			sw.on = on
			local color = on and spec.colorOn or spec.colorOff
			local pos = on and spec.knobOn or spec.knobOff
			if spec.animate and not first then
				TweenService:Create(track, tweenFast, { BackgroundColor3 = color }):Play()
				TweenService:Create(knob, tweenFast, { Position = pos }):Play()
			else
				track.BackgroundColor3 = color
				knob.Position = pos
			end
		end

		local function activate(fromKey)
			local before = sw.on
			if api.fire then
				pcall(api.fire)
			else
				sw.state = not sw.state
			end
			refreshAll()
			sw.paint()
			if sw.on ~= before and (fromKey == true or not extra.quiet) then
				T3.toast(extra.title or text, sw.on)
			end
		end
		button.MouseButton1Click:Connect(function()
			activate(false)
		end)
		if extra.id then
			bindKey(button, label, text, extra.id, function()
				activate(true)
			end)
		end

		rows[#rows + 1] = sw
		sw.paint()
		return sw
	end

	-- slider (integer values). get() -> number, set(number)
	local function makeSlider(parent, text, min, max, get, set)
		local row = new("Frame", {
			Size = UDim2.new(1, 0, 0, 46),
			BackgroundTransparency = 1,
			LayoutOrder = nextOrder(),
		}, parent)
		new("UIPadding", { PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6) }, row)
		local inner = new("Frame", { Size = UDim2.new(1, -8, 1, 0), BackgroundTransparency = 1 }, row)
		new("TextLabel", {
			Size = UDim2.new(1, -70, 0, 18),
			Position = UDim2.new(0, 14, 0, 0),
			BackgroundTransparency = 1,
			Text = text,
			TextColor3 = C.text,
			TextSize = 16,
			FontFace = fontBold,
			TextXAlignment = alignLeft,
			TextTruncate = Enum.TextTruncate.AtEnd,
		}, inner)
		local valueLabel = new("TextLabel", {
			Size = UDim2.new(0, 40, 0, 18),
			Position = UDim2.new(1, -54, 0, 0),
			BackgroundTransparency = 1,
			Text = "",
			TextColor3 = C.mute,
			TextSize = 14,
			FontFace = fontBold,
		}, inner)
		local track = new("Frame", {
			Size = UDim2.new(1, -28, 0, 6),
			Position = UDim2.new(0, 14, 1, -10),
			BackgroundColor3 = C.track,
			BorderSizePixel = 0,
		}, inner)
		corner(track, UDim.new(1, 0))
		local fill = new("Frame", { Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = C.fill, BorderSizePixel = 0 }, track)
		corner(fill, UDim.new(1, 0))
		local knob = new("Frame", {
			Size = UDim2.new(0, 14, 0, 14),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0, 0, 0.5, 0),
			BackgroundColor3 = C.text,
			BorderSizePixel = 0,
			ZIndex = 2,
		}, track)
		corner(knob, UDim.new(1, 0))
		local hit = new("TextButton", {
			Size = UDim2.new(1, 0, 0, 24),
			Position = UDim2.new(0, 0, 0.5, -12),
			BackgroundTransparency = 1,
			Text = "",
			ZIndex = 3,
		}, track)

		local dragging = false
		local function show(v)
			local t = (v - min) / math.max(max - min, 1)
			fill.Size = UDim2.new(t, 0, 1, 0)
			knob.Position = UDim2.new(t, 0, 0.5, 0)
			valueLabel.Text = tostring(v)
		end
		local function clampInt(v)
			return math.clamp(math.floor((tonumber(v) or min) + 0.5), min, max)
		end
		local function fromX(x)
			local t = math.clamp((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
			local v = clampInt(min + t * (max - min))
			show(v)
			set(v)
		end
		hit.InputBegan:Connect(function(input)
			if input.UserInputType == kMouse1 or input.UserInputType == kTouch then
				dragging = true
				fromX(input.Position.X)
			end
		end)
		connect(UserInputService.InputChanged, function(input)
			if dragging and (input.UserInputType == kMouseMove or input.UserInputType == kTouch) then
				fromX(input.Position.X)
			end
		end)
		connect(UserInputService.InputEnded, function(input)
			if input.UserInputType == kMouse1 or input.UserInputType == kTouch then
				dragging = false
			end
		end)
		show(clampInt(get()))
		return row
	end

	local function makeBox(parent, text, min, max, get, set)
		local row = new("Frame", {
			Size = UDim2.new(1, 0, 0, 24),
			BackgroundTransparency = 1,
			LayoutOrder = nextOrder(),
		}, parent)
		new("UIPadding", { PaddingLeft = UDim.new(0, 6) }, row)
		local inner = new("Frame", { Size = UDim2.new(1, -8, 1, -1), BackgroundTransparency = 1 }, row)
		new("TextLabel", {
			Size = UDim2.new(0.5, 0, 1, 0),
			Position = UDim2.new(0, 10, 0, 0),
			BackgroundTransparency = 1,
			Text = text,
			TextColor3 = C.text,
			TextSize = 16,
			FontFace = fontBold,
			TextXAlignment = alignLeft,
			TextTruncate = Enum.TextTruncate.AtEnd,
		}, inner)
		local current = get()
		local box = new("TextBox", {
			Size = UDim2.new(0.3, -10, 0.7, 0),
			Position = UDim2.new(0.7, 6, 0.15, 0),
			BackgroundColor3 = rgb(6, 9, 26),
			Text = tostring(current),
			TextColor3 = C.text,
			TextSize = 16,
			FontFace = fontBold,
			ClearTextOnFocus = false,
			BorderSizePixel = 0,
		}, inner)
		corner(box, UDim.new(0, 6))
		box.FocusLost:Connect(function()
			local n = tonumber(box.Text)
			if n and n == n then
				current = math.clamp(n, min, max)
				set(current)
			end
			box.Text = tostring(current)
		end)
		return row
	end

	-- button row. cb(button, body, label). o = { id, h, flash, size }
	local function makeButton(parent, text, cb, o)
		o = o or {}
		local row = new("Frame", {
			Size = UDim2.new(1, 0, 0, o.h or 34),
			BackgroundTransparency = 1,
			LayoutOrder = nextOrder(),
		}, parent)
		new("UIPadding", { PaddingLeft = UDim.new(0, 6) }, row)
		local body = new("Frame", { Size = UDim2.new(1, -8, 1, -1), BackgroundColor3 = C.row, BorderSizePixel = 0 }, row)
		corner(body, UDim.new(0, 10))
		local label = new("TextLabel", {
			Size = UDim2.new(1, -20, 1, 0),
			Position = UDim2.new(0, 10, 0, 0),
			BackgroundTransparency = 1,
			Text = text,
			TextColor3 = C.text,
			TextSize = o.size or 16,
			FontFace = fontBold,
			RichText = true,
			TextTruncate = Enum.TextTruncate.AtEnd,
		}, body)
		local button = new("TextButton", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
		}, body)
		button.MouseButton1Click:Connect(function()
			if o.flash ~= false then
				local selected = body:GetAttribute("sel") == true
				body.BackgroundColor3 = selected and C.row or C.slate
				task.delay(0.15, function()
					if body.Parent then
						body.BackgroundColor3 = body:GetAttribute("sel") == true and C.slate or C.row
					end
				end)
			end
			cb(button, body, label)
		end)
		if o.id then
			bindKey(button, label, text, o.id, function()
				if not o.quiet then
					T3.toast(T3.names[o.id] or text, true, "Activated")
				end
				cb(button, body, label)
			end)
		end
		return button, body, label
	end

	local function makeInfo(parent, text, size)
		local row = new("Frame", {
			Size = UDim2.new(1, 0, 0, 24),
			BackgroundTransparency = 1,
			LayoutOrder = nextOrder(),
		}, parent)
		return new("TextLabel", {
			Size = UDim2.new(1, -16, 1, 0),
			Position = UDim2.new(0, 14, 0, 0),
			BackgroundTransparency = 1,
			Text = text,
			TextColor3 = C.mute,
			TextSize = size or 14,
			FontFace = fontBold,
			TextXAlignment = alignLeft,
			TextTruncate = Enum.TextTruncate.AtEnd,
		}, row)
	end

	local function makeStatus(parent, text)
		local row = new("Frame", {
			Size = UDim2.new(1, 0, 0, 26),
			BackgroundTransparency = 1,
			LayoutOrder = nextOrder(),
		}, parent)
		new("UIPadding", { PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6) }, row)
		local inner = new("Frame", { Size = UDim2.new(1, -8, 1, 0), BackgroundTransparency = 1 }, row)
		new("TextLabel", {
			Size = UDim2.new(1, -80, 1, 0),
			Position = UDim2.new(0, 14, 0, 0),
			BackgroundTransparency = 1,
			Text = text,
			TextColor3 = C.text,
			TextSize = 16,
			FontFace = fontBold,
			TextXAlignment = alignLeft,
		}, inner)
		return new("TextLabel", {
			Size = UDim2.new(0, 64, 1, 0),
			Position = UDim2.new(1, -70, 0, 0),
			BackgroundTransparency = 1,
			Text = "READY",
			TextColor3 = C.green,
			TextSize = 14,
			FontFace = fontBold,
			TextXAlignment = alignRight,
		}, inner)
	end

	-- =========================== panels ===========================
	local panelGui = new("ScreenGui", {
		Name = "FunHub_Panels",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		DisplayOrder = 1001,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	}, guiParent)
	local P = {}
	local optPanels = {}
	UI.panels = P
	spilled4.panels = {
		gui = panelGui,
		frames = {},
		isOpen = function(key)
			return P[key] ~= nil and P[key].open
		end,
		setOpen = function(key, open)
			if P[key] then
				P[key].setOpen(open)
			end
		end,
	}

	local function makePanel(key, title, width, offX, offY, strokeRotation, o)
		o = o or {}
		local panel = { key = key, open = false, collapsed = false }
		local frame = new("Frame", {
			Name = key,
			Size = UDim2.new(0, width, 0, 60),
			AnchorPoint = o.free and Vector2.new(0, 0) or Vector2.new(0.5, 0),
			Position = o.free and UDim2.fromOffset(offX or 0, offY or 0) or UDim2.new(0.5, offX or 0, 0.5, offY or 0),
			BackgroundColor3 = C.bg,
			BackgroundTransparency = 0.1,
			BorderSizePixel = 0,
			Active = true,
			Visible = false,
			ZIndex = o.free and 30 or 1,
		}, panelGui)
		corner(frame, UDim.new(0, 14))
		stroke(frame, strokeRotation or 196.03)
		if mobile then
			new("UIScale", { Scale = baseScale }, frame)
		end

		local head = new("Frame", { Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = C.hdr, BorderSizePixel = 0 }, frame)
		corner(head, UDim.new(0, 14))
		local titleLabel = new("TextLabel", {
			Size = UDim2.new(1, -66, 1, 0),
			Position = UDim2.new(0, 10, 0, 0),
			BackgroundTransparency = 1,
			Text = title,
			TextColor3 = C.white,
			TextSize = 13,
			FontFace = fontBold,
			TextXAlignment = alignLeft,
			TextTruncate = Enum.TextTruncate.AtEnd,
		}, head)
		local minBtn = new("TextButton", {
			Size = UDim2.new(0, 22, 0, 22),
			Position = UDim2.new(1, -52, 0.5, -11),
			BackgroundColor3 = C.btn,
			Text = EN_DASH,
			TextColor3 = C.white,
			TextSize = 16,
			FontFace = fontBold,
			AutoButtonColor = false,
			BorderSizePixel = 0,
		}, head)
		corner(minBtn, UDim.new(1, 0))
		local closeBtn = new("TextButton", {
			Size = UDim2.new(0, 22, 0, 22),
			Position = UDim2.new(1, -26, 0.5, -11),
			BackgroundColor3 = C.close,
			Text = MULT,
			TextColor3 = C.white,
			TextSize = 16,
			FontFace = fontBold,
			AutoButtonColor = false,
			BorderSizePixel = 0,
		}, head)
		corner(closeBtn, UDim.new(1, 0))

		local content = new("Frame", {
			Size = UDim2.new(1, 0, 0, 0),
			Position = UDim2.new(0, 0, 0, 30),
			BackgroundTransparency = 1,
		}, frame)
		new("UIPadding", {
			PaddingTop = UDim.new(0, 6),
			PaddingLeft = UDim.new(0, 6),
			PaddingRight = UDim.new(0, 6),
		}, content)
		local layout = new("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, content)

		function panel.height()
			return layout.AbsoluteContentSize.Y + 6 + 8
		end
		function panel.resize()
			local h = panel.height()
			content.Size = UDim2.new(1, 0, 0, h)
			frame.Size = UDim2.new(0, width, 0, panel.collapsed and 30 or 30 + h)
		end
		layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(panel.resize)
		minBtn.MouseButton1Click:Connect(function()
			panel.collapsed = not panel.collapsed
			content.Visible = not panel.collapsed
			minBtn.Text = panel.collapsed and "+" or EN_DASH
			panel.resize()
		end)
		makeDraggable(head, frame, (not o.free) and ("funhub:pos:" .. key) or nil)

		panel.frame, panel.content, panel.head, panel.title = frame, content, head, titleLabel
		function panel.setOpen(open)
			panel.open = open and true or false
			frame.Visible = panel.open
			if not o.free then
				cfg.set("open:" .. key, panel.open)
			end
			task.defer(panel.resize)
			refreshAll()
		end
		closeBtn.MouseButton1Click:Connect(function()
			panel.setOpen(false)
		end)

		if not o.free then
			P[key] = panel
			spilled4.panels.frames[key] = frame
			if cfg.get("open:" .. key, false) == true then
				panel.open = true
				frame.Visible = true
			end
		end
		task.defer(panel.resize)
		return panel
	end

	-- list of other players with action buttons. buttons = { { text, fn(player), w } }
	local function makePlayerList(panel, buttons, opts)
		opts = opts or {}
		local rowH = opts.rowH or 26
		local gap, maxRows = 3, opts.maxRows or 5
		local btnSize = opts.btn or 24
		local btnText = opts.btnText or 12

		local scroll = new("ScrollingFrame", {
			Size = UDim2.new(1, 0, 0, rowH),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 3,
			CanvasSize = UDim2.new(0, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			LayoutOrder = nextOrder(),
		}, panel.content)
		new("UIListLayout", { Padding = UDim.new(0, gap), SortOrder = Enum.SortOrder.Name }, scroll)
		local empty = new("TextLabel", {
			Name = "0_Empty",
			Size = UDim2.new(1, 0, 0, rowH),
			BackgroundTransparency = 1,
			Text = "No players found",
			TextColor3 = rgb(180, 180, 180),
			TextSize = 12,
			Font = Enum.Font.Gotham,
		}, scroll)

		local players = game:GetService("Players")
		local byPlayer = {}
		local function relayout()
			local n = 0
			for _ in pairs(byPlayer) do
				n = n + 1
			end
			empty.Visible = n == 0
			local visible = math.clamp(math.max(n, opts.minRows or 1, 1), 1, maxRows)
			scroll.Size = UDim2.new(1, 0, 0, visible * rowH + (visible - 1) * gap)
		end

		local function addPlayer(plr)
			if plr == players.LocalPlayer or byPlayer[plr] then
				return
			end
			local row = new("Frame", {
				Name = "P_" .. plr.DisplayName:lower() .. string.format("%020d", plr.UserId),
				Size = UDim2.new(1, -4, 0, rowH),
				BackgroundTransparency = 1,
			}, scroll)
			new("TextLabel", {
				Size = UDim2.new(1, -(#buttons * (btnSize + 4)) - 4, 1, 0),
				BackgroundTransparency = 1,
				Text = ("%s (@%s)"):format(plr.DisplayName, plr.Name),
				TextColor3 = rgb(220, 220, 220),
				TextSize = opts.nameText or 11,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Font = Enum.Font.Gotham,
				TextXAlignment = alignLeft,
			}, row)
			local right = new("Frame", {
				Size = UDim2.new(0, #buttons * (btnSize + 4), 1, 0),
				Position = UDim2.new(1, -(#buttons * (btnSize + 4)), 0, 0),
				BackgroundTransparency = 1,
			}, row)
			new("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalAlignment = Enum.HorizontalAlignment.Right,
				Padding = UDim.new(0, 4),
				VerticalAlignment = Enum.VerticalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder,
			}, right)
			for i, def in ipairs(buttons) do
				local b = new("TextButton", {
					Size = UDim2.fromOffset(btnSize, btnSize),
					BackgroundColor3 = C.row,
					Text = def.text,
					TextColor3 = rgb(230, 230, 230),
					TextSize = btnText,
					Font = Enum.Font.GothamBold,
					AutoButtonColor = false,
					LayoutOrder = i,
				}, right)
				if def.cmd then
					b:SetAttribute("cmd", def.cmd)
				end
				corner(b, UDim.new(0, 4))
				new("UIStroke", { Color = C.white, Thickness = 1 }, b)
				b.MouseButton1Click:Connect(function()
					b.BackgroundColor3 = C.slate
					task.delay(0.15, function()
						if b.Parent then
							b.BackgroundColor3 = b:GetAttribute("cd") and Color3.fromRGB(200, 40, 40) or C.row
						end
					end)
					if def.fn then
						def.fn(plr, b)
					end
				end)
			end
			byPlayer[plr] = row
			relayout()
		end

		for _, plr in ipairs(players:GetPlayers()) do
			addPlayer(plr)
		end
		connect(players.PlayerAdded, addPlayer)
		connect(players.PlayerRemoving, function(plr)
			if byPlayer[plr] then
				byPlayer[plr]:Destroy()
				byPlayer[plr] = nil
			end
			relayout()
		end)
		relayout()
	end

	-- panel content kit (same shape the old panels used)
	kit = function(panel)
		local content = panel.content
		local k = {}
		function k.Toggle(id, text, cb, optsBuilder)
			local key = "on:" .. id
			local sw = makeSwitch(content, text, {
				get = function()
					return cfg.get(key, false) == true
				end,
				fire = function()
					cfg.set(key, not cfg.get(key, false))
					task.spawn(cb, cfg.get(key))
				end,
			}, SWITCH_SMALL, { id = "panel:" .. id, quiet = true, opts = optsBuilder, optTitle = text })
			if cfg.get(key, false) then
				task.spawn(cb, true)
			end
			return function(v)
				if cfg.get(key, false) ~= v then
					cfg.set(key, v)
					task.spawn(cb, v)
					refreshAll()
				end
			end, sw
		end
		function k.Slider(id, text, min, max, default, cb)
			local key = "value:" .. id
			makeSlider(content, text, min, max, function()
				return cfg.get(key, default)
			end, function(v)
				cfg.set(key, v)
				task.spawn(cb, v)
			end)
			task.spawn(cb, cfg.get(key, default))
		end
		function k.Box(id, text, min, max, default, cb)
			local key = "value:" .. id
			makeBox(content, text, min, max, function()
				return cfg.get(key, default)
			end, function(v)
				cfg.set(key, v)
				task.spawn(cb, v)
			end)
			task.spawn(cb, cfg.get(key, default))
		end
		function k.Button(text, cb, h, id, quiet)
			return makeButton(content, text, cb, { h = h or 34, id = id, quiet = quiet })
		end
		function k.Info(text, size)
			return makeInfo(content, text, size)
		end
		function k.Pick(text, list, get, set)
			k.Button(text .. ": " .. tostring(get()), function(_, _, label)
				set(list[(table.find(list, get()) or 0) % #list + 1])
				label.Text = text .. ": " .. tostring(get())
			end, 28)
		end
		function k.Custom(h)
			return new("Frame", {
				Size = UDim2.new(1, 0, 0, h or 28),
				BackgroundTransparency = 1,
				LayoutOrder = nextOrder(),
			}, content)
		end
		function k.Live(seconds, cb)
			task.spawn(function()
				while spilled6.tbl.alive do
					if panel.frame.Visible then
						pcall(cb)
					end
					task.wait(seconds)
				end
			end)
			panel.frame:GetPropertyChangedSignal("Visible"):Connect(function()
				if panel.frame.Visible then
					pcall(cb)
				end
			end)
		end
		return k
	end
	UI.kit = kit

	-- small floating popup opened by the dots button (⋮) of a row
	attachOptions = function(anchorBtn, title, builder)
		local p = makePanel("opt:" .. title, title, 215, 0, 0, nil, { free = true })
		optPanels[#optPanels + 1] = p
		builder(kit(p))
		anchorBtn.MouseButton1Click:Connect(function()
			if p.open then
				p.setOpen(false)
				return
			end
			for _, o in ipairs(optPanels) do
				if o.open then
					o.setOpen(false)
				end
			end
			local rel = anchorBtn.AbsolutePosition - panelGui.AbsolutePosition
			local vp = workspace.CurrentCamera.ViewportSize
			local w, h = 215, 30 + p.height()
			p.frame.Position = UDim2.fromOffset(
				math.clamp(rel.X + 30, 0, math.max(vp.X - w, 0)),
				math.clamp(rel.Y - 10, 0, math.max(vp.Y - h, 0))
			)
			p.setOpen(true)
		end)
		return p
	end
	UI.attachOptions = attachOptions

	-- =========================== window ===========================
	local guiMain = new("ScreenGui", {
		Name = "FunHub",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		DisplayOrder = 1000,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	}, guiParent)
	spilled4.ScreenGui = guiMain

	local window = new("Frame", {
		Size = UDim2.new(0, 350, 0, 400),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = C.bg,
		BackgroundTransparency = 0.3,
		BorderSizePixel = 0,
	}, guiMain)
	corner(window, UDim.new(0, 14))
	stroke(window)
	spilled4.Frame = window
	local windowScale = new("UIScale", { Scale = windowOpen and baseScale or 1.0e-7 }, window)

	local header = new("Frame", { Size = UDim2.new(1, 0, 0, 42), BackgroundTransparency = 1 }, window)
	new("TextLabel", {
		Size = UDim2.new(1, -20, 1, 0),
		Position = UDim2.new(0, 10, 0, 0),
		BackgroundTransparency = 1,
		Text = kTitle,
		TextColor3 = C.title,
		TextSize = 18,
		FontFace = fontHeavy,
		TextXAlignment = alignLeft,
	}, header)
	local dots = new("Frame", {
		Size = UDim2.new(0, 56, 0, 22),
		Position = UDim2.new(1, -10, 0.5, 0),
		AnchorPoint = Vector2.new(1, 0.5),
		BackgroundTransparency = 1,
	}, header)
	new("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		VerticalAlignment = Enum.VerticalAlignment.Center,
		Padding = UDim.new(0, 6),
	}, dots)
	for _, color in ipairs({ C.slate, C.white }) do
		local dot = new("Frame", { Size = UDim2.new(0, 22, 0, 22), BackgroundColor3 = color, BorderSizePixel = 0 }, dots)
		corner(dot, UDim.new(1, 0))
		stroke(dot)
	end
	makeDraggable(header, window, "funhub:winpos")

	setWindowOpen = function(open)
		windowOpen = open and true or false
		cfg.set("funhub:winOpen", windowOpen)
		T3.open = windowOpen
		TweenService:Create(windowScale, TweenInfo.new(0.25, Enum.EasingStyle.Quad), {
			Scale = windowOpen and baseScale or 1.0e-7,
		}):Play()
		if not windowOpen then
			for _, p in ipairs(optPanels) do
				if p.open then
					p.setOpen(false)
				end
			end
		end
	end
	T3.setOpen = setWindowOpen

	-- tabs
	local tabBar = new("Frame", {
		Size = UDim2.new(1, -24, 0, 36),
		Position = UDim2.new(0, 12, 0, 48),
		BackgroundTransparency = 1,
	}, window)
	new("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		Padding = UDim.new(0, 7),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, tabBar)
	local tabHost = new("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1 }, window)
	local tabButtons, tabPages, tabByName = {}, {}, {}

	local function selectTab(index)
		for i, page in ipairs(tabPages) do
			page.Visible = i == index
		end
		for i, btn in ipairs(tabButtons) do
			btn.BackgroundColor3 = i == index and C.sel or C.row
		end
		cfg.set("funhub:tab", index)
	end

	local function makeTab(name)
		local index = #tabButtons + 1
		local btn = new("TextButton", {
			Size = UDim2.new(0.25, -5, 1, 0),
			BackgroundColor3 = C.row,
			BorderSizePixel = 0,
			Text = name,
			TextColor3 = C.text,
			TextSize = 14,
			FontFace = fontBold,
			AutoButtonColor = false,
			LayoutOrder = index,
		}, tabBar)
		corner(btn, UDim.new(0, 12))
		local page = new("ScrollingFrame", {
			Size = UDim2.new(1, -24, 1, -96),
			Position = UDim2.new(0, 12, 0, 84),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			CanvasSize = UDim2.new(0, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ScrollBarThickness = 4,
			ScrollBarImageTransparency = 0.2,
			ScrollBarImageColor3 = C.mute,
			Visible = false,
		}, tabHost)
		new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 4) }, page)
		tabButtons[index], tabPages[index] = btn, page
		tabByName[name] = page
		btn.MouseButton1Click:Connect(function()
			selectTab(index)
		end)
		return page
	end

	local function makeSection(page, title)
		local wrap = new("Frame", {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			LayoutOrder = nextOrder(),
		}, page)
		new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2) }, wrap)
		local titleLabel = new("TextLabel", {
			Size = UDim2.new(1, -12, 0, 22),
			BackgroundTransparency = 1,
			Text = title,
			TextColor3 = C.white,
			TextSize = 15,
			FontFace = fontBold,
			TextXAlignment = alignLeft,
			LayoutOrder = 0,
		}, wrap)
		new("UIPadding", { PaddingTop = UDim.new(0, 6), PaddingLeft = UDim.new(0, 6) }, titleLabel)
		local cardHost = new("Frame", {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			LayoutOrder = 1,
		}, wrap)
		local card = new("Frame", {
			Size = UDim2.new(1, -4, 0, 0),
			Position = UDim2.new(0, 2, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundColor3 = C.bg,
			BackgroundTransparency = 0.35,
			BorderSizePixel = 0,
		}, cardHost)
		corner(card, UDim.new(0, 10))
		stroke(card)
		new("UIPadding", {
			PaddingTop = UDim.new(0, 6),
			PaddingBottom = UDim.new(0, 6),
			PaddingLeft = UDim.new(0, 0),
			PaddingRight = UDim.new(0, 0),
		}, card)
		local list = new("Frame", {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
		}, card)
		new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 4) }, list)
		return list
	end

	for _, name in ipairs({ "Main", "Visual", "Player", "Utils" }) do
		makeTab(name)
	end

	-- "Fun" launcher button
	local funButton = new("TextButton", {
		Size = UDim2.new(0, 60, 0, 34),
		Position = UDim2.new(0, 15, 0, 120),
		BackgroundColor3 = C.btn,
		BackgroundTransparency = 0.1,
		Text = "Fun",
		TextColor3 = C.text,
		TextSize = 18,
		FontFace = fontBold,
		AutoButtonColor = false,
		BorderSizePixel = 0,
	}, guiMain)
	corner(funButton, UDim.new(0, 18))
	stroke(funButton)
	makeDraggable(funButton, funButton, "funhub:btnpos")
	do
		local downAt
		funButton.MouseButton1Down:Connect(function()
			downAt = UserInputService:GetMouseLocation()
		end)
		funButton.MouseButton1Click:Connect(function()
			local upAt = UserInputService:GetMouseLocation()
			if downAt and (upAt - downAt).Magnitude > 6 then
				return -- it was a drag
			end
			setWindowOpen(not windowOpen)
		end)
	end

	-- =========================== banner ===========================
	local bannerGui = new("ScreenGui", {
		Name = "FunHub_Banner",
		ResetOnSpawn = false,
		IgnoreGuiInset = false,
		DisplayOrder = 999,
	}, guiParent)
	spilled4.tbl4 = { gui = bannerGui, show = function() end }
	do
		local frame = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, 6),
			Size = UDim2.new(0, 330, 0, 84),
			BackgroundColor3 = rgb(10, 15, 40),
			BackgroundTransparency = 0.15,
			BorderSizePixel = 0,
		}, bannerGui)
		corner(frame, UDim.new(0, 14))
		new("UIStroke", { Color = C.white, Thickness = 1.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, frame)
		if mobile then
			new("UIScale", { Scale = baseScale }, frame)
		end

		local function line(y, h, text, size, class)
			return new(class or "TextLabel", {
				Size = UDim2.new(1, -12, 0, h),
				Position = UDim2.new(0, 6, 0, y),
				BackgroundTransparency = 1,
				Text = text,
				RichText = true,
				TextColor3 = C.white,
				TextSize = size,
				FontFace = fontMont,
				TextXAlignment = Enum.TextXAlignment.Center,
				TextTruncate = Enum.TextTruncate.AtEnd,
			}, frame)
		end
		line(5, 28, kTitle, 24)
		line(33, 22, kSubText, 17)
		local stats = line(57, 20, 'FPS: <font color="rgb(170,170,170)">0</font>  PING: <font color="rgb(170,170,170)">0ms</font>', 14)

		local frames, last = 0, os.clock()
		connect(RunService.RenderStepped, function()
			frames = frames + 1
			local now = os.clock()
			if now - last < 0.5 then
				return
			end
			local fps = math.floor(frames / (now - last) + 0.5)
			frames, last = 0, now
			local ping = 0
			pcall(function()
				ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue() + 0.5)
			end)
			stats.Text = ('FPS: <font color="rgb(170,170,170)">%d</font>  PING: <font color="rgb(170,170,170)">%dms</font>'):format(fps, ping)
		end)
	end

	-- keep switches that mirror outside state in sync
	do
		local acc = 0
		connect(RunService.Heartbeat, function(dt)
			acc = acc + dt
			if acc >= 0.3 then
				acc = 0
				if windowOpen then
					refreshAll()
				end
			end
		end)
	end

	spilled6.tbl.cleanups[#spilled6.tbl.cleanups + 1] = function()
		for _, g in ipairs({ guiMain, bannerGui, toastGui, panelGui }) do
			g:Destroy()
		end
	end

	-- =========================== section api (old funHub.Section shape) ===========================
	local function stateOnly(label, cb)
		local key = "on:" .. label
		if cfg.get(key, false) then
			task.spawn(cb, true)
		end
		return function(v)
			if cfg.get(key, false) ~= v then
				cfg.set(key, v)
				task.spawn(cb, v)
				refreshAll()
			end
		end
	end
	UI.state = stateOnly

	local function api(tab, title)
		local list = makeSection(tabByName[tab], title)
		local S = {}
		function S.Toggle(label, cb, opts)
			local key = "on:" .. label
			makeSwitch(list, label, {
				get = function()
					return cfg.get(key, false) == true
				end,
				fire = function()
					cfg.set(key, not cfg.get(key, false))
					task.spawn(cb, cfg.get(key))
				end,
			}, SWITCH_BIG, { id = label, opts = opts, optTitle = label })
			if cfg.get(key, false) then
				task.spawn(cb, true)
			end
			return function(v)
				if cfg.get(key, false) ~= v then
					cfg.set(key, v)
					task.spawn(cb, v)
					refreshAll()
				end
			end
		end
		-- label, panel key, optional options builder
		function S.Panel(label, key, opts)
			makeSwitch(list, label, {
				get = function()
					return P[key] ~= nil and P[key].open
				end,
				fire = function()
					if P[key] then
						P[key].setOpen(not P[key].open)
					end
				end,
			}, SWITCH_BIG, { id = label, quiet = true, opts = opts, optTitle = label })
		end
		-- custom switch: a = { get, fire }
		function S.Switch(label, a, opts, quiet)
			makeSwitch(list, label, a, SWITCH_BIG, { id = label, quiet = quiet, opts = opts, optTitle = label })
		end
		function S.Slider(name, min, max, default, cb)
			local key = "value:" .. name
			makeSlider(list, name, min, max, function()
				return cfg.get(key, default)
			end, function(v)
				cfg.set(key, v)
				task.spawn(cb, v)
			end)
			if cfg.get(key, nil) ~= nil then
				task.spawn(cb, cfg.get(key))
			end
		end
		function S.Choice(name, keys, getter, setter)
			local row = new("Frame", {
				Size = UDim2.new(1, 0, 0, 26),
				BackgroundTransparency = 1,
				LayoutOrder = nextOrder(),
			}, list)
			new("UIPadding", { PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6) }, row)
			local inner = new("Frame", { Size = UDim2.new(1, -8, 1, 0), BackgroundTransparency = 1 }, row)
			new("TextLabel", {
				Size = UDim2.new(0.45, 0, 1, 0),
				Position = UDim2.new(0, 14, 0, 0),
				BackgroundTransparency = 1,
				Text = name,
				TextColor3 = C.text,
				TextSize = 16,
				FontFace = fontBold,
				TextXAlignment = alignLeft,
				TextTruncate = Enum.TextTruncate.AtEnd,
			}, inner)
			local value = new("TextLabel", {
				Size = UDim2.new(0.55, -40, 1, 0),
				Position = UDim2.new(0.45, 0, 0, 0),
				BackgroundTransparency = 1,
				Text = tostring(getter()),
				TextColor3 = C.mute,
				TextSize = 14,
				FontFace = fontBold,
				TextXAlignment = alignRight,
				TextTruncate = Enum.TextTruncate.AtEnd,
			}, inner)
			local btn = new("TextButton", {
				Size = UDim2.new(1, 0, 1, 0),
				BackgroundTransparency = 1,
				Text = "",
				AutoButtonColor = false,
				ZIndex = 2,
			}, inner)
			new("TextLabel", {
				Size = UDim2.fromOffset(18, 22),
				Position = UDim2.new(1, -26, 0.5, -11),
				BackgroundTransparency = 1,
				Text = ">",
				TextColor3 = C.mute,
				TextSize = 16,
				FontFace = fontBold,
			}, inner)
			local popup
			local btns = {}
			local function paintAll()
				for k2, body in pairs(btns) do
					setSelected(body, k2 == getter())
				end
				value.Text = tostring(getter())
			end
			popup = attachOptions(btn, name, function(k)
				for _, key in ipairs(keys) do
					local _, body = k.Button(key, function()
						setter(key)
						paintAll()
						T3.toast(key, true, "Selected")
						popup.setOpen(false)
					end, 28)
					btns[key] = body
				end
			end)
			paintAll()
			rows[#rows + 1] = { paint = paintAll }
		end
		return S
	end
	UI.api = api
	UI.makeSwitch = makeSwitch
	UI.makeDots = makeDots
	UI.makeSlider = makeSlider
	UI.makeBox = makeBox
	UI.makeButton = makeButton
	UI.makeInfo = makeInfo
	UI.makeStatus = makeStatus
	UI.makePanel = makePanel
	UI.makePlayerList = makePlayerList
	UI.makeDraggable = makeDraggable
	UI.selectTab = selectTab
	UI.new, UI.corner, UI.stroke, UI.nextOrder = new, corner, stroke, nextOrder
	UI.C, UI.fontBold, UI.fontHeavy = C, fontBold, fontHeavy
	UI.SWITCH_SMALL, UI.SWITCH_BIG = SWITCH_SMALL, SWITCH_BIG
	UI.trackColor = trackColor
	UI.panelGui = panelGui
	UI.window = window
	UI.guiMain = guiMain
	UI.baseScale = baseScale
	UI.bindKey = bindKey
	UI.mobile = mobile
	UI.windowOpen = function()
		return windowOpen
	end

	spilled4.funHub = {
		Toast = T3.toast,
		Open = setWindowOpen,
		Unload = spilled6.tbl.stop,
		Section = api,
	}
end

spilled4.genv.FunHub = spilled4.funHub
spilled4.Players = game:GetService("Players")
spilled4.RunService = game:GetService("RunService")
spilled3.Lighting = game:GetService("Lighting")
spilled6.localPlayer = spilled4.Players.LocalPlayer
spilled4.humanoidStateType = Enum.HumanoidStateType
spilled4.ScreenGui2 = spilled6.fn("ScreenGui", { Name = "FunHub_ESP", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 990 }, spilled4.instance)
spilled4.n3 = bit32.bxor(spilled7.n58, spilled4.n50)

spilled6.tbl5 = {
	hits = setmetatable({}, { __mode = "k" }),
	resetting = false,
	jumpUntil = 0,
	fov = nil,
	stretched = false,
	own = setmetatable({}, { __mode = "k" }),
}

spilled6.tbl5.theirs = (function(arg) return function(F)local N,e,Q={},ipairs,getconnections and getconnections(F)or{};for F,s in e(Q)do F=s.Function;if F then if not( arg .own[F])then if isexecutorclosure then if not(isexecutorclosure(F))then N[#N+1]=F;end;else N[#N+1]=F;end;end;end;end;return N;end end)(spilled6.tbl5)
spilled6.tbl5.apart = function(F)local L,N,e=false,false;task.spawn(function()N,e=pcall(F);L=true;end);while true do local F=not L;if not F then break;end;task.wait();end;local F,L=N,e;return F,L;end

spilled6.tbl5.kick = function(arg)
	spilled6.tbl.leaving = true
	spilled6.localPlayer:Kick(arg)
end

spilled4.fn10 = function(F)if type(F)=="function"then F();elseif type(F)=="thread"then pcall(task.cancel,F);elseif typeof(F)=="RBXScriptConnection"then F:Disconnect();else F:Destroy();end;end
local list4 = {}

spilled4.fn11 = function(_, callback2)
	local v22

	local function fn31(arg2)
		local list5 = v22
		local tbl11

		if arg2 then
			tbl11 = {}
		else
			tbl11 = nil
		end

		v22 = tbl11
		local n

		if list5 then
			n = #list5
		else
			n = 0
		end

		for i = n, 1, -1 do
			pcall(spilled4.fn10, list5[i])
		end

		if arg2 then
			local list6 = v22
			local n59 = 300
			local _upv467 = spilled4.fn10
			local function fn32(F)if  v22 == list6  then  list6 [# list6 +1]=F;else  _upv467 (F);end;if# list6 > n59 then local L,e=# list6 ,0;for s=1,L,1 do local L= list6 [s]; list6 [s]=nil;if typeof(L)~="RBXScriptConnection"then s=e+1; list6 [s]=L;e=s;else if L.Connected then local s=e+1; list6 [s]=L;e=s;else end;end;end; n59 =e*2+300;end;return F;end
			local v23 = table.pack(task.spawn(callback2, fn32))
			fn32(table.unpack(v23, 1, v23.n))
			return
		end
	end

	local n = #list4 + 1

	list4[n] = function()
		fn31(false)
	end

	return fn31
end

spilled6.tbl.cleanups[#spilled6.tbl.cleanups + 1] = function()
	for _, v22 in ipairs(list4) do
		v22()
	end

	spilled4.ScreenGui2:Destroy()
end

spilled4.v = (function(arg) return function(F,N,e)local Q=N;F( arg .Heartbeat:Connect(function(F)Q+=F;if Q>=N then e(Q);Q=0;end;end));end end)(spilled4.RunService)
spilled4.fn12 = function(F)return F:GetDescendants();end
local tbl11 = {}
spilled4.callback = (function(value, value_2, callback2) return function(N,e,Q,s)local G,T,O= value [e],{fn=Q,done=s};if G then O=G;else O={live={},new={}}; value [e]=O;O.conn=e.DescendantAdded:Connect(function(Q)if#O.live==0 then return;end;local s=O.job;if if s then s.over else not s then s={root=e,list={},who={},at=1};O.job, tbl11 [# tbl11 +1]=s,s;else end;s.list[#s.list+1],s.who[#s.who+1]=Q,O.live; value_2 ();end);end;O.new[#O.new+1]=T;N(function()T.dead=true;local N={};for Q,Q in ipairs(O.live)do if not(Q.dead)then N[#N+1]=Q;end;end;O.live=N;for Q,Q in ipairs(O.new)do if not(Q.dead)then return;end;end;if#N==0 then if  value [e]==O then O.conn:Disconnect(); value [e]=nil;end;end;end);if#O.new>1 then return;end;task.defer(function()local L,N={},table.clone(O.live);for Q,Q in ipairs(O.new)do if not(Q.dead)then L[#L+1],N[#N+1]=Q,Q;end;end;O.new={};if#L==0 then return;end;O.live=N; tbl11 [# tbl11 +1]={root=e,list= callback2 (e),subs=L,at=1}; value_2 ();end);end end)({}, (function(arg) return function()if  tbl11 .busy then return;end; tbl11 .busy=true;task.spawn(function()while true do local N=# tbl11 ;if not(N>0)then break;end;local e,Q=os.clock(),0;while true do N= tbl11 [1];local s,G=N.list[N.at],N.subs or N.who[N.at];N.at,Q=N.at+1,Q+1;if s and s:IsDescendantOf(N.root)then for T,T in ipairs(G)do if not(T.dead)then pcall(T.fn,s);end;end;end;if N.at>#N.list then table.remove( tbl11 ,1);N.over=true;for G,G in ipairs(N.subs or{})do if G.done then if not(G.dead)then pcall(G.done);end;end;end;end;s=# tbl11 ==0 or Q%8==0 and os.clock()-e>0.003;if s then break;end;end;if# tbl11 >0 then  table.insert( tbl11 ,(table.remove( tbl11 ,1))); arg .Heartbeat:Wait();end;end; tbl11 .busy=false;end);end end)(spilled4.RunService), spilled4.fn12)
spilled3.fn13 = function(F)local L={};for N,e in ipairs(F and F:GetChildren()or{})do N=e:IsA("BasePart")and e or(e:IsA("Accessory")or e:IsA("Tool"))and e:FindFirstChild("Handle");if N then L[#L+1]=N;end;end;return L;end
spilled4.fn14 = (function(player) return function()local F= player .Character;return F,F and(F:FindFirstChildOfClass("Humanoid")),F and(F:FindFirstChild("HumanoidRootPart"));end end)(spilled6.localPlayer)
spilled4.fn15 = function(F)return F:IsA("BasePart")and F or F:IsA("Model")and F.PrimaryPart or(F:FindFirstChildWhichIsA("BasePart",true));end
spilled4.fn16 = function()return workspace:WaitForChild("Plots",15);end

spilled4.fn31 = (function(player) return function(L)local Q,s=ipairs, table.pack (L:GetChildren());for G,T in Q( (function(L)return  unpack (L,1,L.n);end) (s))do if T:IsA("TextLabel")or T:IsA("TextButton")or T:IsA("TextBox")then L,G=tostring(T.Text or""), player .Name;if L:find(G,1,true)then return true;else local F= player .DisplayName;if L:find(F,1,true)then return true;end;end;end;if  spilled4.fn31 (T)then return true;end;end;end end)(spilled6.localPlayer)
spilled4.fn17 = (function(callback2) return function()local F=workspace:FindFirstChild("Plots");for N,N in ipairs(F and F:GetChildren()or{})do local e=N:FindFirstChild("PlotSign")and N.PlotSign:FindFirstChild("YourBase");local Q,s=pcall(function()return e:IsA("ValueBase")and e.Value or e.Enabled;end);if e and Q then if s==true then return N;end;end;end;local N,e=ipairs,F and F:GetChildren()or{};for Q,Q in N(e)do F=Q:FindFirstChild("PlotSign");if F then if  callback2 (F)then return Q;end;end;end;end end)(spilled4.fn31)

spilled4.tbl6 = {
	flyingcarpet = true,
	witchsbroom = true,
	santassleigh = true,
	cupidswings = true,
	waverider = true,
	flyingbee = true,
}

spilled3.v2 = (function(tbl12) return function(F)local N=F:FindFirstChildOfClass("Tool");F=N and  tbl12 [N.Name:lower():gsub("[%s'_%-]","")]or false;return F;end end)(spilled4.tbl6)
spilled4.v3 = (function(callback2, arg, arg2, arg3) return function(F,s,G,T,O)local D,K= callback2 ("BillboardGui",{Adornee=F,Size=UDim2.fromOffset(260* arg .esp,40* arg .esp),StudsOffset=Vector3.new(0,O or 2.5,0),AlwaysOnTop=true,LightInfluence=0}, arg2 ),{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text=s,TextColor3=G,TextSize=math.floor((T or 15)* arg .esp+0.5),FontFace= arg3 ,TextStrokeTransparency=0.25};return D,( callback2 ("TextLabel",K,D));end end)(spilled6.fn, spilled6.tbl3, spilled4.ScreenGui2, spilled4.font)
spilled4.v4 = (function(callback2, arg) return function(F,e,Q,s)local G={Adornee=F,FillColor=e,OutlineColor=Q,FillTransparency=s,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop};return  callback2 ("Highlight",G, arg );end end)(spilled6.fn, spilled4.ScreenGui2)
local fn32 = (function(callback2, arg) return function(F,e)local Q={Adornee=F,Color3=e,LineThickness=0.05,SurfaceTransparency=1};return  callback2 ("SelectionBox",Q, arg );end end)(spilled6.fn, spilled4.ScreenGui2)
spilled4.fn18 = function(F)local L={};local function N(e)for Q,Q in ipairs(L[e]or{})do Q:Destroy();end;L[e]=nil;end;F(function()for F in pairs(L)do N(F);end;end);return L,N;end
spilled7.v22 = (function(callback2, arg, callback3, callback4, arg2, arg3, callback5, tbl12, arg4, arg5, arg6, arg7, callback6, arg8) return function(G)local T= callback2 (120,150,255);local O= callback2 (255,160,60);local D= callback2 (200,120,255);local K,k,w= callback2 (90,220,140),{["Flash Teleport"]=true,Flash=true,["Flash Item"]=true},{};local function n(c,R,f,g)local o={LayoutOrder=R,AutomaticSize=Enum.AutomaticSize.XY,BackgroundTransparency=1,Text="",TextSize=f,TextColor3=g,FontFace= arg ,TextStrokeTransparency=0.6};return  callback3 ("TextLabel",o,c);end;local function c(R,f,g)local o={LayoutOrder=f,Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,Image=g,ScaleType=Enum.ScaleType.Fit,Visible=false};return  callback3 ("ImageLabel",o,R);end;local function R()local f={away=0,glow= callback4 (nil,T,T,0.85)};f.glow.OutlineTransparency=0.15;f.frame= callback3 ("Frame",{AutomaticSize=Enum.AutomaticSize.XY,AnchorPoint=Vector2.new(0.5,1),BackgroundTransparency=1,Visible=false}, arg2 );local g=f.frame;f.scale= callback3 ("UIScale",{},g); callback3 ("UIListLayout",{HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,2)},f.frame);f.info=n(f.frame,1,12, callback2 (190,200,225));f.pill= callback3 ("Frame",{LayoutOrder=2,AutomaticSize=Enum.AutomaticSize.XY,BackgroundColor3= arg3 .bg,BackgroundTransparency=0.2},f.frame); callback5 (f.pill,UDim.new(0,6));f.line= callback3 ("UIStroke",{Color=T,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},f.pill); callback3 ("UIPadding",{PaddingLeft=UDim.new(0,6),PaddingRight=UDim.new(0,6),PaddingTop=UDim.new(0,2),PaddingBottom=UDim.new(0,2)},f.pill); callback3 ("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,4)},f.pill);f.dot= callback3 ("Frame",{LayoutOrder=1,Size=UDim2.fromOffset(6,6),BorderSizePixel=0},f.pill); callback5 (f.dot,UDim.new(1,0));f.name=n(f.pill,2,14, callback2 (255,255,255));f.admin=c(f.pill,3,"rbxassetid://95529031547606");f.carpet=c(f.pill,4,"rbxassetid://223080070");f.flash=c(f.pill,5,"rbxassetid://80101424917516");f.tool=c(f.pill,6,"");f.steal=n(f.pill,7,11,O);f.steal.Text="STEALING";f.far=n(f.pill,8,12, callback2 (150,160,185));f.time=n(f.frame,3,13, callback2 (255,205,90));return f;end;local function N(n)local c=w[n];if not c then return;end;if c.hum then if c.hum.Parent then c.hum.DisplayDistanceType=c.oldNames;end;end;c.glow:Destroy();c.frame:Destroy();w[n]=nil;end;local function n(c,f)local g=c.Character;return c:GetAttribute(f)or g:GetAttribute(f)or g.Head:GetAttribute(f);end;local function c(f)local g={"ragdoll","ragdolled","Ragdoll","Ragdolled","isRagdolled","IsRagdolled","isRagdoll","IsRagdoll"};for o,v22 in ipairs(g)do o=f:GetAttribute(v22);o=if o==nil then f.Character:GetAttribute(v22)else o;if o then if o~=0 then return true;end;end;end;end;local function f(g,o)o.admin.Visible=n(g,"AdminCommands")and true or false;o.carpet.Visible=o.carpet.Visible or n(g,"HasFlyingCarpet")==true;local n,list5=ipairs,{g.Character,g:FindFirstChildOfClass("Backpack")};for E,u in n(list5)do g,E=ipairs, table.pack (u:GetChildren());for n,n in g( (function(L)return  unpack (L,1,L.n);end) (E))do if n:IsA("Tool")then if  tbl12 [n.Name:lower():gsub("[%s'_%-]","")]then o.carpet.Visible=true;end;if k[n.Name]then o.flash.Visible=true;end;end;end;end;end;local function k(n)local g,o,tbl13=n.Character,{}, arg4 .hits[n]or{};local E=math.max(tonumber(n:GetAttribute("RagdollEndTime"))or 0,tonumber(g:GetAttribute("RagdollEndTime"))or 0)-workspace:GetServerTimeNow();if E>0 then o[1]=string.format("\240\159\164\184 Ragdolled %.1fs",E);end;n=tbl13.balloon;if n then if n.char==g then if n.ends>os.clock()then o[#o+1]=string.format("\240\159\142\136 Ballooned %.1fs",n.ends-os.clock());end;end;end;return table.concat(o,"   ");end;local function n(g)local o=g.Character;local head,E=o and(o:FindFirstChild("Head")),o and(o:FindFirstChildOfClass("Humanoid"));if head then if not E then N(g);return;end;else N(g);return;end;local u=w[g];if u then if u.hum~=E then N(g);u=nil;else end;else end;if u then else u=R();w[g]=u;u.hum,u.oldNames,u.glow.Adornee,u.name.Text=E,E.DisplayDistanceType,o,g.DisplayName;end;E.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None;u.head=head;if os.clock()-(u.checked or 0)>2 then u.checked=os.clock();f(g,u);end;E,head=g:GetAttribute("Stealing")==true,c(g);local c=E and O or head and D or T;u.glow.FillColor,u.glow.OutlineColor,u.line.Color=c,c,c;u.glow.FillTransparency=0.85;u.dot.BackgroundColor3=c==T and K or c;u.steal.Visible=E;u.time.Text=k(g);u.time.Visible=u.time.Text~="";head=o:FindFirstChildOfClass("Tool");u.tool.Image=head and head.TextureId or"";u.tool.Visible=u.tool.Image~=""and u.away<300;E=g:FindFirstChild("leaderstats");c=E and(E:FindFirstChild("Rebirths"));u.info.Text="@"..g.Name..(c and"  \194\183  R"..c.Value or"")..(head and"  \194\183  "..head.Name or"");u.info.Visible=u.away<90;u.far.Text=math.floor(u.away).."m";end;G(function()for T in pairs(w)do N(T);end;end);G( arg5 .PlayerRemoving:Connect(N));G( arg6 .RenderStepped:Connect(function()local N,Q=workspace.CurrentCamera,pairs;for T,T in Q(w)do if T.head then if T.head.Parent then local Q,O=N:WorldToViewportPoint(T.head.Position+Vector3.new(0,1.6,0));T.away=(N.CFrame.Position-T.head.Position).Magnitude;T.frame.Visible=O;T.frame.Position=UDim2.fromOffset(math.floor(Q.X),math.floor(Q.Y));T.frame.ZIndex=math.clamp(2000-math.floor(T.away),1,2000);T.scale.Scale=math.clamp(1.1-T.away/700,0.72,1)* arg7 .esp;else T.frame.Visible=false;end;else T.frame.Visible=false;end;end;end)); callback6 (G,0.1,function()local N,Q=ipairs, table.pack ( arg5 :GetPlayers());for e,e in N( (function(L)return  unpack (L,1,L.n);end) (Q))do if e~= arg8 then n(e);end;end;end);end end)(spilled4.color, spilled4.font, spilled6.fn, spilled4.v4, spilled4.ScreenGui2, spilled6.theme, spilled6.fn3, spilled4.tbl6, spilled6.tbl5, spilled4.Players, spilled4.RunService, spilled6.tbl3, spilled4.v, spilled6.localPlayer)
spilled3.v5 = spilled4.fn11(bit32.bxor(spilled4.n2, 20819844), spilled7.v22)
spilled7.v23 = (function(callback2, callback3, callback4, callback5, arg, callback6, callback7) return function(s)local G,T= callback2 (s);local L={}; callback3 (s,0.1,function()local N=pairs;for O in N(L)do local N=workspace;if O:IsDescendantOf(N)then local N,D=O:FindFirstAncestorWhichIsA("BasePart")or O:FindFirstAncestorOfClass("Model")and  callback4 (O:FindFirstAncestorOfClass("Model")),O.ContentText~=""and O.ContentText or O.Text;if N and D~=""and not G[O]then local K,k= callback5 (N,D, arg .white,22,2.2);G[O]={K,k};elseif G[O]then G[O][1].Enabled,G[O][2].Text=D~="",D;end;else L[O]=nil;T(O);end;end;end); callback6 (s, callback7 (),function(F)if F.Name=="RemainingTime"then if F:IsA("TextLabel")then L[F]=true;end;end;end);end end)(spilled4.fn18, spilled4.v, spilled4.fn15, spilled4.v3, spilled6.theme, spilled4.callback, spilled4.fn16)
spilled7.n59 = spilled4.n50 - 4274147452
spilled4.giant = spilled4.fn11(spilled7.n59 % 4294967296 - spilled7.n59 % 4294967296 % 1, spilled7.v23)
spilled7.v24 = (function(callback2, callback3, callback4, callback5, callback6, arg, arg2, callback7, callback8) return function(Q)local s= callback2 (Q); callback3 (Q,0.1,function()local N,e=ipairs, table.pack ( callback4 ():GetChildren());for Q,G in N( (function(L)return  unpack (L,1,L.n);end) (e))do Q=G:FindFirstChild("FriendPanel");local F=Q and( callback5 (Q));if F then if not(s[G])then local N,e= callback6 (F,"", arg .white,28,2.4);N.Size=UDim2.fromOffset(36* arg2 .esp,36* arg2 .esp);e.BackgroundTransparency=0; callback7 (e,UDim.new(1,0));s[G]={N,e};end;local F,N=s[G][2],Q:FindFirstChildWhichIsA("ImageLabel",true);local e=N and N.Image=="rbxassetid://110783679426495";F.Text=e and"X"or"\226\156\147";F.TextColor3=e and  callback8 (240,60,60)or  callback8 (60,230,110);F.BackgroundColor3=e and  callback8 (30,0,0)or  callback8 (0,30,10);end;end;end);end end)(spilled4.fn18, spilled4.v, spilled4.fn16, spilled4.fn15, spilled4.v3, spilled6.theme, spilled6.tbl3, spilled6.fn3, spilled4.color)
spilled3.v6 = spilled4.fn11(spilled4.n3 - 2441258553, spilled7.v24)
spilled7.v25 = (function(callback2, callback3, callback4, callback5, callback6) return function(Q)local s,G= callback2 (Q); callback3 (Q,0.5,function()for N in pairs(s)do if not(N.Parent)then G(N);end;end;local N,e=ipairs, table.pack (workspace:GetChildren());for Q,G in N( (function(L)return  unpack (L,1,L.n);end) (e))do Q=s[G];local N=(if Q then not Q else G:IsA("Model"))and G.Name:find("_Clone")and G:FindFirstChild("Head");if N then local e,Q,T,O={}, callback4 (G, callback5 (255,0,0), callback5 (0,0,0),0.4),G.Name:gsub("_Clone.*","").."'s clone", callback5 (255,255,255); (function(L,N,...)local e= table.pack (...); table.move (e,1,e.n,N+1,L);end) (e,0,Q,( callback6 (N,T,O,16,3)));s[G]=e;end;end;end);end end)(spilled4.fn18, spilled4.v, spilled4.v4, spilled4.color, spilled4.v3)
spilled3.v7 = spilled4.fn11(bit32.bxor(spilled4.n2, 20819844), spilled7.v25)
spilled7.v26 = (function(callback2, callback3, callback4, instance2, callback5) return function(s)local G,T= callback2 (s);local N= callback3 (255,80,80); callback4 (s,0.2,function()for e in pairs(G)do if not(e.Parent)then T(e);end;end;local e,Q=workspace:FindFirstChild("ToolsAdds"),ipairs;local s=e and e:GetChildren()or{};for T,O in Q(s)do e=O:IsA("BasePart")and O.Name:match("^SubspaceTripmine(.*)");if e then if not(G[O])then local Q,s,D= instance2 :FindFirstChild(e),{}, fn32 (O,N);T=(Q and Q.DisplayName or e).." (@"..e..")'s Mine"; (function(L,N,...)local e= table.pack (...); table.move (e,1,e.n,N+1,L);end) (s,0,D,( callback5 (O,T,N)));G[O]=s;end;end;end;end);end end)(spilled4.fn18, spilled4.color, spilled4.v, spilled4.Players, spilled4.v3)
spilled3.v8 = spilled4.fn11(bit32.bxor(spilled4.n50, 20819844), spilled7.v26)
spilled7.v27 = (function(callback2, callback3, arg, callback4, callback5, callback6, callback7, callback8) return function(s)local G,T= callback2 (s);local N= callback3 (157,207,255);local O= callback3 (194,155,255);local function e(D)local K,k=D:FindFirstChild("PlotSign"),ipairs;D=K and K:GetChildren()or{};for w,n in k(D)do w=n:FindFirstChildWhichIsA("TextLabel",true);n,K=w and w.Text:gsub("<[^>]+>",""):match("^(.-)'s Base"),ipairs;w=n and  arg :GetPlayers()or{};for D,D in K(w)do if D.Name==n then return true;elseif D.DisplayName==n then return true;end;end;end;end; callback4 (s,2,function()for Q in pairs(G)do local s=workspace;if not(Q:IsDescendantOf(s))then T(Q);end;end;local Q,s=ipairs, table.pack ( callback5 ():GetChildren());for D,K in Q( (function(L)return  unpack (L,1,L.n);end) (s))do D=K:FindFirstChild("DeliveryHitbox",true);if D and not e(K)then T(D);elseif D then if not(G[D])then local e= callback6 (D);if e then local Q,s,T,K={}, callback7 (D,N,O,0.42), fn32 (D,N), table.pack (math.max(4,e.Size.Y/2+2)); (function(L,N,...)local e= table.pack (...); table.move (e,1,e.n,N+1,L);end) (Q,0,s,T,( callback8 (e,"DELIVERY",O,14, (function(L)return  unpack (L,1,L.n);end) (K))));G[D]=Q;end;end;end;end;end);end end)(spilled4.fn18, spilled4.color, spilled4.Players, spilled4.v, spilled4.fn16, spilled4.fn15, spilled4.v4, spilled4.v3)
spilled7.n60 = spilled4.n3 + 1853708743
spilled4.giant2 = spilled4.fn11(spilled7.n60 % 4294967296 - spilled7.n60 % 4294967296 % 1, spilled7.v27)
local fn33 = (function(player) return function(F)local N=F.Name:lower();if N:find("bullet")then return;elseif F:FindFirstAncestorOfClass("Tool")then return;elseif F:IsA("Model")or F:IsA("BasePart")then if F:IsA("Tool")then return;end;else return;end;local e=tonumber(N:match("sentry_?(%d+)")or N:match("doge?_?(%d+)"))or tonumber(F:GetAttribute("OwnerUserId"))or tonumber(F:GetAttribute("Owner"));if e== player .UserId then return;end;return N:find("sentry")and"Sentry"or N:find("dog")and"Attack Dog"or nil;end end)(spilled6.localPlayer)
local fn34 = (function(callback2) return function(N)local e={}; callback2 (N,workspace,function(L)if  fn33 (L)then e[L]=true;end;if L.Parent==workspace then N(L:GetPropertyChangedSignal("Name"):Connect(function()e[L]= fn33 (L)and true or nil;end));end;end);N(workspace.DescendantRemoving:Connect(function(F)e[F]=nil;end));return e;end end)(spilled4.callback)
spilled7.v28 = (function(callback2, callback3, callback4, callback5, callback6) return function(s)local G,T= callback2 (s);local N= fn34 (s); callback3 (s,0.2,function()for e in pairs(G)do if not(N[e])then T(e);end;end;local e=pairs;for Q in e(N)do local N=G[Q];local e=if N then not N else  callback4 (Q);if e then local s,T= fn33 (Q),{};N=s=="Sentry"and( callback5 (255,93,72))or( callback5 (255,193,73)); (function(L,N,...)local e= table.pack (...); table.move (e,1,e.n,N+1,L);end) (T,0,( callback6 (e,s,N,15,2)));G[Q]=T;end;end;end);end end)(spilled4.fn18, spilled4.v, spilled4.fn15, spilled4.color, spilled4.v3)
spilled3.v9 = spilled4.fn11(bit32.bxor(spilled4.n2, 20819844), spilled7.v28)
spilled4.n4 = spilled4.n50 - spilled4.n2
spilled7.v29 = (function(RunService, getChar, t5, player, partOf) return function(track)
	-- Anti Turret, logic taken from Aurora's "Auto Destroy Sentry":
	--  * a sentry is a Workspace child BasePart named Sentry_<userId> / SentryCandy_<userId> with someone else's id
	--  * it only counts once it is ACTIVE: SetupFrame.MainFrame.Time reads like "12s!" (the setup countdown is over)
	--  * not while I'm carrying a brainrot or flying
	--  * then: drop its collision, put it 4 studs in front of me (facing the way I face), swing the bat (Tool:Activate),
	--    re-pull, repeat up to 12 times with 0.09s between swings, only while it's within 220 studs
	local kMaxDist = 220
	local kTries = 12
	local kGap = 0.09
	local kFront = 4
	local kWatchS = 20 -- how long a new sentry is watched for becoming active
	local on, busy = true, false
	local done = setmetatable({}, { __mode = "k" })
	track(function() on = false end)

	local function isSentry(p)
		if not (p and p:IsA("BasePart")) then return false end
		local id = p.Name:match("^Sentry_(%d+)$") or p.Name:match("^SentryCandy_(%d+)$")
		return id ~= nil and id ~= tostring(player.UserId)
	end

	local function active(p)
		if player:GetAttribute("Stealing") ~= nil then return false end
		if t5.flying then return false end
		local setup = p:FindFirstChild("SetupFrame")
		local main = setup and setup:FindFirstChild("MainFrame")
		local label = main and main:FindFirstChild("Time")
		if not (label and label:IsA("TextLabel")) then return false end
		local txt = tostring(label.Text or ""):gsub("^%s+", ""):gsub("%s+$", "")
		return txt ~= "" and string.find(txt, "^%d+s!$") ~= nil
	end

	local function pull(p, root)
		local look = root.CFrame.LookVector
		local pos = root.Position + look * kFront + Vector3.new(0, 1.2, 0)
		p.AssemblyLinearVelocity = Vector3.zero
		p.CFrame = CFrame.lookAt(pos, pos + look)
	end

	-- returns the bat once it is really in my hands (equips it first if needed)
	local function getBat(char, hum)
		local bat = char:FindFirstChild("Bat") or player.Backpack:FindFirstChild("Bat")
		if not bat then return nil end
		if bat.Parent ~= char then
			hum:EquipTool(bat)
			local t0 = os.clock()
			while bat.Parent ~= char and os.clock() - t0 < 0.5 do task.wait() end
		end
		return bat.Parent == char and bat or nil
	end

	local function engage(p)
		if busy or done[p] or not active(p) then return false end
		busy, done[p] = true, true
		task.spawn(function()
			local tries = 0
			while on and tries < kTries and p.Parent and active(p) do
				local char, hum, root = getChar()
				if not (char and hum and root) or hum.Health <= 0 then break end
				if (p.Position - root.Position).Magnitude > kMaxDist then break end
				p.CanCollide = false
				pull(p, root)
				if not (p.Parent and active(p)) then break end
				local bat = getBat(char, hum)
				if bat and bat.Enabled then bat:Activate() end
				task.wait(0.03)
				if p.Parent and active(p) then
					p.CanCollide = false
					pull(p, root)
				end
				tries += 1
				task.wait(kGap)
			end
			done[p] = nil
			busy = false
		end)
		return true
	end

	local function watch(p)
		if not (on and isSentry(p)) then return end
		p.CanCollide = false
		task.spawn(function()
			local deadline = os.clock() + kWatchS
			while on and p.Parent and os.clock() < deadline do
				if active(p) and engage(p) then break end
				task.wait(0.3)
			end
		end)
	end

	for _, c in ipairs(workspace:GetChildren()) do watch(c) end
	track(workspace.ChildAdded:Connect(watch))
end end)(spilled4.RunService, spilled4.fn14, spilled6.tbl5, spilled6.localPlayer, spilled4.fn15)
spilled3.v10 = spilled4.fn11(spilled4.n4 + 20819844, spilled7.v29)
spilled3.n5 = 0.5
spilled4.fn19 = nil
spilled7.v30 = (function(callback2, arg, callback3) return function(Q)local s={Base=true,PlotSign=true,FriendPanel=true,Cash=true,Laser=true,Decorations=true,Skin=true,Unlock=true,Purchases=true};local G,T= callback2 (),{};local function L(O)local D={};while O and O~=G do table.insert(D,1,O);O=O.Parent;end;return D[2],D[4],D[5];end;local function O(D)local K,k,w=L(D);if not K then return false;end;if K.Name~="AnimalPodiums"then return s[K.Name];end;if not k then return false;end;if k.Name=="Base"then return w and w.Name=="Decorations";end;return k.Name=="Claim"or k:IsA("Model")and k.Name~="Decorations";end;local function L(s)s.Transparency=T[s]+(1-T[s])*( arg .hidden and 0 or  spilled3.n5 );end; spilled4.fn19 =function()for F in pairs(T)do L(F);end;end;Q(function() spilled4.fn19 =nil;for F,N in pairs(T)do F.Transparency=N;end;end);Q(G.DescendantRemoving:Connect(function(F)T[F]=nil;end)); callback3 (Q,G,function(F)if F:IsA("BasePart")then if F.Transparency<1 then if not(T[F])then if O(F)then T[F]=F.Transparency;L(F);end;end;end;end;end);end end)(spilled4.fn16, spilled6.tbl5, spilled4.callback)
spilled7.n61 = spilled4.n3 + 1853708743
spilled3.v11 = spilled4.fn11(spilled7.n61 % 4294967296 - spilled7.n61 % 4294967296 % 1, spilled7.v30)
spilled7.v31 = (function(instance2, instance3, callback2) return function(e)local Q,s={ParticleEmitter=true,Trail=true,Beam=true,Fire=true,Smoke=true,Sparkles=true,PointLight=true,SpotLight=true,SurfaceLight=true},{};local function G(T,O,D)local K,k=pcall(function()return T[O];end);if K then if k==D then return;end;else return;end;s[T]=s[T]or{};if s[T][O]==nil then s[T][O]=k;end;pcall(function()T[O]=D;end);end;e(function()for T,O in pairs(s)do for D,K in pairs(O)do pcall(function()T[D]=K;end);end;end;end);e(workspace.DescendantRemoving:Connect(function(T)s[T]=nil;end));if setfpscap then setfpscap(999);end;G( instance2 ,"GlobalShadows",false);G( instance2 ,"EnvironmentDiffuseScale",0);G( instance2 ,"EnvironmentSpecularScale",0);G( instance2 ,"FogEnd",1000000000);local s=ipairs;for T,O in s( instance2 :GetChildren())do if O:IsA("PostEffect")then G(O,"Enabled",false);end;if O:IsA("Atmosphere")then T={"Density","Haze","Glare"};for L,L in ipairs(T)do G(O,L,0);end;end;end;s=workspace:FindFirstChildOfClass("Terrain");G(s,"Decoration",false);local L={"WaterWaveSize","WaterWaveSpeed","WaterReflectance"};for T,T in ipairs(L)do G(s,T,0);end;pcall(function()G(settings().Rendering,"QualityLevel",Enum.QualityLevel.Level01);end);local function L(s)while s and s~=workspace do if s:IsA("Model")then if  instance3 :FindFirstChild(s.Name)then return true;end;end;s=s.Parent;end;end; callback2 (e,workspace,function(F)if Q[F.ClassName]then G(F,"Enabled",false);elseif F:IsA("Decal")then G(F,"Transparency",1);elseif F:IsA("Animator")and not L(F)then for N,N in ipairs(F:GetPlayingAnimationTracks())do N:Stop(0);end;e(F.AnimationPlayed:Connect(function(N)N:Stop(0);end));elseif F:IsA("BasePart")then if not(L(F))then if F:IsA("MeshPart")then G(F,"TextureID","");end;G(F,"Material",Enum.Material.SmoothPlastic);G(F,"Reflectance",0);G(F,"CastShadow",false);end;end;end);end end)(spilled3.Lighting, spilled4.Players, spilled4.callback)
spilled7.n62 = bit32.band(bit32.band(spilled4.n2, 20819844), 4294967295)
spilled7.n63 = bit32.band(spilled7.n62, 65535)
spilled7.n64 = bit32.band(65534 * spilled7.n63 + bit32.lshift(bit32.band(65534 * bit32.rshift(spilled7.n62, 16) + 65535 * spilled7.n63, 65535), 16), 4294967295)
spilled7.n65 = bit32.band(spilled3.n6, 4294967295)
spilled7.n66 = bit32.band(spilled7.n65, 65535)
spilled7.n67 = bit32.band(0 * spilled7.n66 + bit32.lshift(bit32.band(0 * bit32.rshift(spilled7.n65, 16) + 32768 * spilled7.n66, 65535), 16), 4294967295)
spilled7.n68 = bit32.band(spilled3.n7, 4294967295)
spilled7.n69__2 = bit32.band(spilled7.n68, 65535)
spilled7.n70 = bit32.band(0 * spilled7.n69__2 + bit32.lshift(bit32.band(0 * bit32.rshift(spilled7.n68, 16) + 32768 * spilled7.n69__2, 65535), 16), 4294967295)
spilled7.n71 = bit32.band(bit32.bxor(spilled3.n7, spilled3.n6), 4294967295)
spilled7.n72 = bit32.band(spilled7.n71, 65535)
spilled7.n73__2 = bit32.band(0 * spilled7.n72 + bit32.lshift(bit32.band(0 * bit32.rshift(spilled7.n71, 16) + 32768 * spilled7.n72, 65535), 16), 4294967295)
spilled7.n74 = spilled4.n2 + (20819844 + (spilled7.n64 % 4294967296 - spilled7.n64 % 4294967296 % 1)) + (spilled7.n67 % 4294967296 - spilled7.n67 % 4294967296 % 1 + (spilled7.n70 % 4294967296 - spilled7.n70 % 4294967296 % 1 + (spilled7.n73__2 % 4294967296 - spilled7.n73__2 % 4294967296 % 1)))
spilled3.v12 = spilled4.fn11(spilled7.n74 % 4294967296 - spilled7.n74 % 4294967296 % 1, spilled7.v31)
spilled7.v32 = (function(arg, arg2, player) return function(e)local Q=CFrame.new(0,0,0,1,0,0,0,0.7,0,0,0,1);local function s(G)return CFrame.lookAt(G.Position,G.Position+G.LookVector.Unit,G.UpVector.Unit);end;local G,T,O=workspace.CurrentCamera;local D=G.FieldOfView;local function K()if O then if G.CFrame==O then G.CFrame=T;end;end;O=nil;end;local k=false;local w=game:GetService("ReplicatedStorage"):FindFirstChild("FlashShared",true);local n,c=pcall(require,w);local w;if n and type(c)=="table"and c.BuildComputeParams then local n=c.BuildComputeParams;local function R(f)local g=isreadonly and isreadonly(c);if g then setreadonly(c,false);end;local o=pcall(function()c.BuildComputeParams=f;end);if g then setreadonly(c,true);end;return o;end;k=R(function(c,f,...)return n(c,typeof(f)=="CFrame"and s(f)or f,...);end);e(function()R(n);end);w=k;else w=k;end; arg .stretched=true; arg2 :BindToRenderStep("FunHub_StretchUndo",Enum.RenderPriority.Camera.Value-2,K); arg2 :BindToRenderStep("FunHub_Stretch",Enum.RenderPriority.Last.Value-2,function()G=workspace.CurrentCamera;if  arg .resetting then return;elseif not w then if  player .Character then if  player .Character:FindFirstChild("Flash Teleport")then return;end;end;end;T=s(G.CFrame);O=T*Q;local F=G;F.CFrame,F.FieldOfView=O,100;end);e(function() arg2 :UnbindFromRenderStep("FunHub_Stretch"); arg2 :UnbindFromRenderStep("FunHub_StretchUndo");K(); arg .stretched=false;local F=G;F.FieldOfView= arg .fov or D;end);end end)(spilled6.tbl5, spilled4.RunService, spilled6.localPlayer)
spilled3.v13 = spilled4.fn11(bit32.bxor(spilled4.n4, 20819844), spilled7.v32)
spilled7.v33 = (function(callback2, player, callback3, arg, instance2, callback4) return function(G)local T={"Inverse","inverse","Inverted","inverted","InverseControls","FlipControls","ReverseControls","IsInverted","isInverted","ControlsInverted","InvertMovement","FlipMovement","Reversed","reversed","Confused","confused","Confusion","Dizzy","dizzy","Drunk","drunk","Negative","negative"};local function O(D,K)local k=D.Name:lower();for D,D in ipairs(K)do if k:find(D,1,true)then return true;end;end;end;local D,K={"bee","hive","honey","buzz"},{"inverse","invert","flipcontrol","reversecontrol","confus"};local k,w,w=workspace.CurrentCamera, callback2 ();local n=k.FieldOfView;local k= player .CameraMinZoomDistance;local c= player .CameraMaxZoomDistance;local R=w and w.CameraOffset or Vector3.new(0.0,0.0,0.0);local w,f=pcall(function()local g=require( player .PlayerScripts.PlayerModule);return g:GetControls();end);local g=w and f.moveFunction;local function o(instance3)if instance3 and next(instance3:GetAttributes())then for E,E in ipairs(T)do if instance3:GetAttribute(E)~=nil then instance3:SetAttribute(E,nil);end;end;end;end;local function T(arg2)o(arg2);if arg2:IsA("LuaSourceContainer")and O(arg2,K)then arg2:Destroy();elseif O(arg2,D)then if arg2:IsA("Sound")then arg2:Stop();arg2.Volume=0;elseif arg2:IsA("ScreenGui")then arg2.Enabled=false;elseif arg2:IsA("GuiObject")then arg2.Visible=false;elseif arg2:IsA("PostEffect")then arg2:Destroy();end;else return;end;end;local function fn35(E)local u,V=E.Name:lower(),E:IsA("ColorCorrectionEffect")and E.TintColor;if u=="blue"or u=="discoeffect"or u:find("yellow")or O(E,D)or O(E,K)or V and(E.Saturation<=-0.9 or E.Contrast<=-0.9 or V.R>=0.8 and V.G>=0.65 and V.B<=0.55)then E:Destroy();end;end; callback3 (G,0.1,function()local e,O,D= callback2 ();local L={ player ,e,O,D};for e,e in ipairs(L)do o(e);end;if O then O.CameraOffset=R;end;if g then if f.moveFunction~=g then f.moveFunction=g;end;end;if not( arg .stretched)then workspace.CurrentCamera.FieldOfView= arg .fov or n;end; player .CameraMinZoomDistance=k; player .CameraMaxZoomDistance=c;end);w=ipairs;for F,F in w( instance2 :GetChildren())do fn35(F);end;G( instance2 .DescendantAdded:Connect(fn35));G( player .CharacterAdded:Connect(function(F) callback4 (G,F,T);end));if  player .Character then  callback4 (G, player .Character,T);end; callback4 (G, player ,T);end end)(spilled4.fn14, spilled6.localPlayer, spilled4.v, spilled6.tbl5, spilled3.Lighting, spilled4.callback)
spilled7.n75 = spilled4.n3 + 1853708743
spilled3.v14 = spilled4.fn11(spilled7.n75 % 4294967296 - spilled7.n75 % 4294967296 % 1, spilled7.v33)
spilled6.tbl5.stand = function(F)if F.CFrame.UpVector.Y>0.7 then return;end;local L=F.CFrame.LookVector*Vector3.new(1,0,1);L=if L.Magnitude<0.05 then workspace.CurrentCamera.CFrame.LookVector*Vector3.new(1,0,1)else L;F.CFrame=CFrame.lookAt(F.Position,F.Position+(L.Magnitude>0.05 and L.Unit or Vector3.new(0,0,-1)));end
-- ===== Anti Ragdoll (ported from Aurora Hub; replaces the old FunHub logic) =====
-- Runs through spilled4.fn11 while the "Anti Ragdoll" toggle is on; `e` registers cleanups.
--  * every Heartbeat: detects ragdoll (RagdollEndTime / Ragdoll attr / Physics-Ragdoll-FallingDown state /
--    disabled AnimationConstraints) and opens a cleanup window; cleanup restores AnimationConstraints,
--    un-anchors the rig, destroys foreign Ball/Hinge constraints (deep pass), forces GettingUp -> Running,
--    fixes camera + controls
--  * every 0.1s: zeroes a future RagdollEndTime attribute and keeps cleaning while the window is open
--  * every 2s: disables the RagdollController net handlers and stubs CombatController.ApplyImpulse
--    (both are restored when the toggle goes off)
spilled7.v34 = function(e)
	local localPlayer = spilled6.localPlayer
	local flags = spilled6.tbl5
	local stateType = spilled4.humanoidStateType
	local genv = getgenv and getgenv() or _G
	local keyOrig, keyStub = "__FunHubApplyImpulseOrig", "__FunHubApplyImpulseStub"
	local weak = { __mode = "k" }
	local alive = true

	local st = {
		rigBase = setmetatable({}, weak),
		rigBaseN = 0,
		rigBaseChar = nil,
		acBase = setmetatable({}, weak),
		acList = {},
		dirty = true,
		ragUntil = 0,
		ragWindow = nil,
		ragDeep = false,
		ragDeepT = 0,
		cleaned = false,
	}

	local controls
	local function getControls()
		if controls then
			return controls
		end
		local scripts = localPlayer:FindFirstChild("PlayerScripts")
		local module = scripts and scripts:FindFirstChild("PlayerModule")
		if not module then
			return nil
		end
		local ok, required = pcall(require, module)
		if not ok or not required then
			return nil
		end
		local ok2, result = pcall(function()
			return required:GetControls()
		end)
		if ok2 and result then
			controls = result
		end
		return controls
	end

	-- rig snapshot: which Ball/Hinge constraints belong to the normal rig, AnimationConstraint list
	local function snapshot(char)
		if not alive or not char or char ~= localPlayer.Character then
			return
		end
		local sameChar = st.rigBaseChar == char
		if sameChar and (not st.dirty or st.rigBaseN >= 10) then
			return
		end
		if not sameChar then
			st.acBase = setmetatable({}, weak)
		end
		local base, count, list = setmetatable({}, weak), 0, {}
		for _, descendant in ipairs(char:GetDescendants()) do
			local class = descendant.ClassName
			if class == "BallSocketConstraint" or class == "HingeConstraint" then
				base[descendant] = true
				count += 1
			elseif class == "AnimationConstraint" then
				list[#list + 1] = descendant
			end
		end
		st.rigBase, st.rigBaseN, st.rigBaseChar, st.acList, st.dirty = base, count, char, list, false
	end

	local function recordAC()
		for i = 1, #st.acList do
			local constraint = st.acList[i]
			if constraint.Parent and constraint.Enabled and constraint.MaxTorque > 0 then
				local saved = st.acBase[constraint]
				if not saved then
					saved = {}
					st.acBase[constraint] = saved
				end
				saved.t = constraint.MaxTorque
				saved.f = constraint.MaxForce
			end
		end
	end

	local function acBroken()
		for i = 1, #st.acList do
			local constraint = st.acList[i]
			if constraint.Parent and (not constraint.Enabled or constraint.MaxTorque == 0) then
				return true
			end
		end
		return false
	end

	local function restoreAC()
		for i = 1, #st.acList do
			local constraint = st.acList[i]
			if constraint.Parent then
				local saved = st.acBase[constraint]
				if not constraint.Enabled then
					constraint.Enabled = true
				end
				if constraint.MaxTorque == 0 then
					constraint.MaxTorque = saved and saved.t or 3000
				end
			end
		end
	end

	local function isRigConstraint(constraint)
		if st.rigBase[constraint] then
			return true
		end
		local name = constraint.Name
		return name:sub(-10) == "BallSocket" or name:sub(-6) == "Socket"
	end

	local function ragRemaining()
		local attr = tonumber(localPlayer:GetAttribute("RagdollEndTime")) or 0
		return math.max(0, math.max(st.ragUntil, attr) - workspace:GetServerTimeNow())
	end

	local function isRagdolled(humanoid)
		if ragRemaining() > 0 then
			return true
		end
		if localPlayer:GetAttribute("Ragdoll") == true then
			return true
		end
		local state = humanoid:GetState()
		if state == stateType.Physics or state == stateType.Ragdoll or state == stateType.FallingDown then
			return true
		end
		return acBroken()
	end

	local function cleanup(deep)
		if flags.resetting then
			return
		end
		local char = localPlayer.Character
		if not char then
			return
		end
		local humanoid = char:FindFirstChildOfClass("Humanoid")
		restoreAC()
		for _, part in ipairs(char:GetChildren()) do
			if part.ClassName ~= "Humanoid" and part:IsA("BasePart") and part.Anchored then
				part.Anchored = false
			end
		end
		if deep then
			for _, descendant in ipairs(char:GetDescendants()) do
				local class = descendant.ClassName
				if class == "BallSocketConstraint" or class == "HingeConstraint" then
					if not isRigConstraint(descendant) then
						descendant:Destroy()
					end
				elseif descendant:IsA("BasePart") and descendant.Anchored then
					descendant.Anchored = false
				end
			end
		end
		if humanoid then
			local state = humanoid:GetState()
			if
				humanoid.PlatformStand
				or state == stateType.Physics
				or state == stateType.Ragdoll
				or state == stateType.FallingDown
				or state == stateType.PlatformStanding
			then
				if humanoid.PlatformStand then
					humanoid.PlatformStand = false
				end
				pcall(function()
					humanoid:ChangeState(stateType.GettingUp)
				end)
				pcall(function()
					humanoid:ChangeState(stateType.Running)
				end)
			end
			local camera = workspace.CurrentCamera
			if camera then
				if camera.CameraType ~= Enum.CameraType.Custom then
					camera.CameraType = Enum.CameraType.Custom
				end
				if camera.CameraSubject ~= humanoid then
					camera.CameraSubject = humanoid
				end
			end
			if localPlayer.CameraMode == Enum.CameraMode.LockFirstPerson then
				localPlayer.CameraMode = Enum.CameraMode.Classic
			end
			local playerControls = getControls()
			if playerControls then
				pcall(function()
					playerControls:Enable()
				end)
			end
		end
	end

	-- net handlers of a named controller (RagdollController / CombatController)
	local connCache = {}
	local function findConnections(name)
		local cached = connCache[name]
		if cached and #cached > 0 then
			local valid = true
			for _, connection in ipairs(cached) do
				local ok, func = pcall(function()
					return connection.Function
				end)
				if not ok or not func then
					valid = false
					break
				end
			end
			if valid then
				return cached
			end
		end
		local found = {}
		local packages = game:GetService("ReplicatedStorage"):FindFirstChild("Packages")
		packages = packages and packages:FindFirstChild("Net")
		if not packages or type(getconnections) ~= "function" then
			return found
		end
		for _, remote in ipairs(packages:GetChildren()) do
			if remote:IsA("RemoteEvent") then
				local ok, list = pcall(getconnections, remote.OnClientEvent)
				if ok and type(list) == "table" then
					for _, connection in ipairs(list) do
						local func = connection.Function
						if func then
							local source = debug.info(func, "s")
							if type(source) == "string" and source:find(name, 1, true) then
								found[#found + 1] = connection
							end
						end
					end
				end
			end
		end
		connCache[name] = found
		return found
	end

	local function setConnections(name, enable)
		local list = findConnections(name)
		if #list == 0 then
			return false
		end
		for _, connection in ipairs(list) do
			pcall(function()
				if enable then
					connection:Enable()
				else
					connection:Disable()
				end
			end)
		end
		return true
	end

	local function combatController()
		local ok, module = pcall(function()
			return require(game:GetService("ReplicatedStorage").Controllers.CombatController)
		end)
		if ok and type(module) == "table" then
			return module
		end
	end

	-- fallback ApplyImpulse (used when the original was never captured)
	local function fallbackImpulse(_, scale, vector)
		local ok, controller = pcall(function()
			return require(game:GetService("ReplicatedStorage").Controllers.CharacterController)
		end)
		if not ok or type(controller) ~= "table" then
			return
		end
		local _, _, part = controller:GetCharacter()
		if not part then
			return
		end
		local deadline = os.clock() + 1
		while true do
			local ready
			if part.Anchored then
				ready = false
			else
				ready = not part:GetAttribute("NetworkOwnerSet")
			end
			if ready or os.clock() >= deadline then
				part:ApplyImpulse(vector * scale)
				return
			end
			task.wait()
		end
	end

	local function restoreCombat()
		setConnections("CombatController", true)
		local module = combatController()
		if not module then
			return
		end
		local current = module.ApplyImpulse
		if type(current) == "function" and current ~= genv[keyStub] and debug.info(current, "a") ~= 0 then
			return
		end
		module.ApplyImpulse = type(genv[keyOrig]) == "function" and genv[keyOrig] or fallbackImpulse
	end

	local function blockCombat()
		if setConnections("CombatController", false) then
			return
		end
		local module = combatController()
		if not module or type(module.ApplyImpulse) ~= "function" then
			return
		end
		if type(genv[keyOrig]) ~= "function" then
			local current = module.ApplyImpulse
			if current ~= genv[keyStub] and debug.info(current, "a") ~= 0 then
				genv[keyOrig] = current
			end
		end
		if not genv[keyStub] then
			genv[keyStub] = function() end
		end
		module.ApplyImpulse = genv[keyStub]
	end

	-- ragdoll signal (attribute / state change): open a deep cleanup window
	local function onRagdollSignal()
		if not alive then
			return
		end
		local char = localPlayer.Character
		local humanoid = char and char:FindFirstChildOfClass("Humanoid")
		local state = humanoid and humanoid:GetState()
		local endsAt = tonumber(localPlayer:GetAttribute("RagdollEndTime")) or 0
		local now = workspace:GetServerTimeNow()
		if now < endsAt then
			st.ragUntil = math.max(st.ragUntil, endsAt)
		end
		if
			not (
				endsAt > now
				or localPlayer:GetAttribute("Ragdoll") == true
				or state == stateType.Physics
				or state == stateType.Ragdoll
			)
		then
			return
		end
		st.ragWindow = tick() + 2
		st.cleaned = false
		st.ragDeep = true
		cleanup(true)
	end

	-- per-character hooks
	local charConns
	local function dropCharConns()
		if charConns then
			for _, connection in ipairs(charConns) do
				pcall(function()
					connection:Disconnect()
				end)
			end
		end
		charConns = nil
	end

	local hookedChar, hookedHum
	local function hookCharacter(char)
		if not alive or not char or char ~= localPlayer.Character then
			return
		end
		local humanoid = char:FindFirstChildOfClass("Humanoid")
		if not humanoid then
			return
		end
		if hookedChar == char and hookedHum == humanoid then
			return
		end
		dropCharConns()
		local mine = {}
		charConns = mine
		hookedChar, hookedHum = char, humanoid
		local function current()
			return alive and localPlayer.Character == char and charConns == mine
		end
		local queued = false
		st.cleaned = false
		st.dirty = true
		snapshot(char)
		task.delay(1, function()
			if current() then
				snapshot(char)
			end
		end)
		task.delay(3, function()
			if current() then
				snapshot(char)
			end
		end)
		mine[#mine + 1] = char.DescendantAdded:Connect(function(descendant)
			if not current() then
				return
			end
			local class = descendant.ClassName
			if class == "BallSocketConstraint" or class == "HingeConstraint" or class == "AnimationConstraint" then
				st.dirty = true
			end
			local foreign = class == "VectorForce"
				or ((class == "BallSocketConstraint" or class == "HingeConstraint") and not isRigConstraint(descendant))
			if foreign then
				st.ragWindow = tick() + 2
				st.ragDeep = true
				if not queued then
					queued = true
					task.defer(function()
						queued = false
						if current() then
							cleanup(true)
						end
					end)
				end
			end
		end)
		mine[#mine + 1] = char.DescendantRemoving:Connect(function(descendant)
			if not current() then
				return
			end
			local class = descendant.ClassName
			if class == "BallSocketConstraint" or class == "HingeConstraint" or class == "AnimationConstraint" then
				st.dirty = true
			end
		end)
		mine[#mine + 1] = humanoid.StateChanged:Connect(function(_, newState)
			if current() and (newState == stateType.Physics or newState == stateType.Ragdoll) then
				onRagdollSignal()
			end
		end)
	end

	local function hookLater(char)
		task.spawn(function()
			task.wait(0.2)
			if char.Parent then
				char:WaitForChild("Humanoid", 10)
			end
			hookCharacter(char)
		end)
	end

	e(function()
		alive = false
		dropCharConns()
		pcall(setConnections, "RagdollController", true)
		pcall(restoreCombat)
	end)

	e(localPlayer.CharacterAdded:Connect(hookLater))
	if localPlayer.Character then
		hookLater(localPlayer.Character)
	end
	e(localPlayer:GetAttributeChangedSignal("RagdollEndTime"):Connect(onRagdollSignal))
	e(localPlayer:GetAttributeChangedSignal("Ragdoll"):Connect(onRagdollSignal))

	-- every 2s: keep the game's ragdoll / knockback handlers disabled
	spilled4.v(e, 2, function()
		pcall(setConnections, "RagdollController", false)
		pcall(blockCombat)
	end)

	-- every 0.1s: swallow a future RagdollEndTime, keep cleaning while the window is open
	spilled4.v(e, 0.1, function()
		local endsAt = tonumber(localPlayer:GetAttribute("RagdollEndTime")) or 0
		if workspace:GetServerTimeNow() < endsAt then
			st.ragUntil = math.max(st.ragUntil, endsAt)
			localPlayer:SetAttribute("RagdollEndTime", 0)
			st.ragWindow = tick() + 2
		end
		if st.ragWindow and tick() < st.ragWindow then
			cleanup(false)
		end
	end)

	-- every frame: detect ragdoll, clean up inside the window, otherwise record healthy AnimationConstraints
	e(spilled4.RunService.Heartbeat:Connect(function()
		if not alive or flags.resetting then
			return
		end
		local char = localPlayer.Character
		local humanoid = char and char:FindFirstChildOfClass("Humanoid")
		if not (humanoid and char:FindFirstChild("HumanoidRootPart")) then
			return
		end
		local now = tick()
		if isRagdolled(humanoid) then
			st.ragWindow = now + 1
		end
		if st.ragWindow and now < st.ragWindow + 0.7 then
			local deep = st.ragDeep == true or now - st.ragDeepT > 0.5
			if deep then
				st.ragDeep = false
				st.ragDeepT = now
			end
			cleanup(deep)
		else
			recordAC()
			if not st.cleaned then
				st.cleaned = true
				snapshot(char)
			end
		end
	end))

	-- on enable: one deep pass right away
	task.defer(function()
		if alive then
			st.ragDeep = true
			cleanup(true)
		end
	end)
end
local fn35 = spilled4.fn11(bit32.bxor(spilled4.n2, 20819844), spilled7.v34)
spilled7.v35 = (function(arg, arg2, callback2, callback3) return function(N)local e;local function Q(s)if  arg .resetting then return;end;s.Health=s.MaxHealth;s:ChangeState( arg2 .GettingUp);end;N(function()if e then if e.Parent then local s=e;s:SetStateEnabled( arg2 .Dead,true);end;end;end); callback2 (N,0.1,function()local L,L= callback3 ();if not L or  arg .resetting then return;end;if L~=e then e=L;L.BreakJointsOnDeath=false;L.RequiresNeck=false;L:SetStateEnabled( arg2 .Dead,false);N(L.HealthChanged:Connect(function(e)if e<=0 then if not( arg .resetting)then L.Health=L.MaxHealth;end;end;end));N(L.Died:Connect(function()Q(L);end));N(L.StateChanged:Connect(function(N,N)if N== arg2 .Dead then Q(L);end;end));end;if L.Health<L.MaxHealth then L.Health=L.MaxHealth;end;end);end end)(spilled6.tbl5, spilled4.humanoidStateType, spilled4.v, spilled4.fn14)
spilled7.n76 = spilled4.n4 - 4274147452
spilled7.fn36 = spilled4.fn11(spilled7.n76 % 4294967296 - spilled7.n76 % 4294967296 % 1, spilled7.v35)
spilled7.v36 = (function(arg, callback2, callback3, arg2, humanoid) return function(e)local Q,s,G=0,0,false;e( arg .JumpRequest:Connect(function()Q=os.clock();end)); callback2 (e,0.05,function(L)local N,N,e= callback3 ();if e then if  arg2 .resetting then return;end;else return;end;local T,O,D=e.Velocity,N:GetState(),os.clock()-Q<0.5 or os.clock()< arg2 .jumpUntil;s=T.Y>0.5 and not D and s+L or 0;if s>2 then G=true;elseif O== humanoid .Flying then G=true;elseif T.Y<-1 then G=false;end;if T.Y>0.5 then if not D then if not G then e.Velocity=Vector3.new(T.X,0,T.Z);end;end;end;if G then if T.Y<-5 then e.Velocity=Vector3.new(T.X,-3,T.Z);end;end;if O== humanoid .GettingUp or O== humanoid .Physics then if e.CFrame.UpVector.Y>0.9 then N:ChangeState( humanoid .Running);end;end;O=N.MoveDirection;if O.Magnitude>0.01 then if Vector3.new(T.X,0,T.Z).Magnitude<8 then e.Velocity=Vector3.new(O.X*16,T.Y,O.Z*16);end;end;end);end end)(spilled4.UserInputService, spilled4.v, spilled4.fn14, spilled6.tbl5, spilled4.humanoidStateType)
spilled7.v37 = spilled4.fn11(bit32.bxor(spilled4.n3, 2482895417), spilled7.v36)
spilled7.v38 = (function(player, arg, callback2, arg2, humanoid, callback3) return function(Q)local s,G,T=0;Q( player .CharacterAdded:Connect(function()s=os.clock();end));local function O(D,K)local k={ player ,D};for D,D in ipairs(k)do if D:GetAttribute(K)then D:SetAttribute(K,nil);end;end;end;Q( arg .Heartbeat:Connect(function()local N,D,K= callback2 ();if K then if D.Health<=0 then return;elseif  arg2 .resetting then return;end;else return;end;if N:GetAttribute("InGummy")~=true then T=nil;if not( player :GetAttribute("Web"))then G=N:FindFirstChildOfClass("Tool")or G;if not(D.PlatformStand)then if not(N:FindFirstChildOfClass("Tool"))then G=nil;end;end;if os.clock()-s>1.5 then if not(K:FindFirstChild("WebTargetAttch"))then O(N,"BlockTools");end;end;end;return;end;O(N,"Web");O(N,"BlockTools");if D.PlatformStand then D.PlatformStand=false; arg2 .stand(K);D:ChangeState( humanoid .Running);end;if T==N then return;end;T=N;local F=G;task.delay(0.1,function()if  player .Character==N then if D.Health>0 then if F then if F.Parent== player .Backpack then if not(N:FindFirstChildOfClass("Tool"))then D:EquipTool(F);end;end;end;end;end;end);end)); callback3 (Q,workspace,function(F)if F.Name=="GummyBear"then task.defer(F.Destroy,F);end;end);end end)(spilled6.localPlayer, spilled4.RunService, spilled4.fn14, spilled6.tbl5, spilled4.humanoidStateType, spilled4.callback)
spilled7.v39 = spilled4.fn11(bit32.bxor(spilled4.n2, 20819844), spilled7.v38)
spilled7.v40 = (function(callback2, callback3, player, arg) return function(N)local e,Q; callback2 (N,0.1,function()local L,N,s= callback3 ();if s and L:GetAttribute("InGummy")~=true then if  player :GetAttribute("Web")==true then if not( player :GetAttribute("BlockTools")==true)then if not(s:FindFirstChild("WebTargetAttch"))then e,Q=nil,nil;return;end;end;else e,Q=nil,nil;return;end;else e,Q=nil,nil;return;end;e=e or os.clock();if Q==L then return;elseif N.Health<=0 then return;elseif  arg .resetting then return;elseif os.clock()-e<0.2 then return;end;Q=L;task.spawn(function()local e=workspace.CurrentCamera;local Q=e.CFrame;e.CameraType=Enum.CameraType.Scriptable;e.CFrame=Q;N.Sit=true;task.wait(0.05);if  player .Character==L then s.CFrame=CFrame.new(-99999,-99999,-99999);end;task.wait(0.05);N.Sit=false;task.wait(0.3);local L,L= callback3 ();if L then e.CameraSubject=L;end;e.CameraType=Enum.CameraType.Custom;end);end);end end)(spilled4.v, spilled4.fn14, spilled6.localPlayer, spilled6.tbl5)
spilled7.v41 = spilled4.fn11(spilled4.n4 + 20819844, spilled7.v40)
spilled7.v42 = (function(arg, player, part, arg2) return function(Q)local s={};s.W=Vector3.new(0,0,-1);s.S=Vector3.new(0,0,1);s.A=Vector3.new(-1,0,0);s.D=Vector3.new(1,0,0);s.E=Vector3.new(0,1,0);s.Q=Vector3.new(0,-1,0);local G=workspace.CurrentCamera;local T=G.CameraType;local O,D=G.CFrame:ToOrientation();G.CameraType=Enum.CameraType.Scriptable;Q(function()G.CameraType=T;end);local T,K;if  arg .mobile then pcall(function()T=require( player .PlayerScripts.PlayerModule):GetControls();end);Q( part .TouchStarted:Connect(function(F,L)if not L then if F.Position.X>G.ViewportSize.X*0.4 then K=F;end;end;end));Q( part .TouchEnded:Connect(function(F)if F==K then K=nil;end;end));Q( part .TouchMoved:Connect(function(F)if F==K then local L=D;local K,k,w=L-F.Delta.X*0.007,math.clamp,O;L=k(w-F.Delta.Y*0.007,-1.55,1.55);D,O=K,L;end;end));end;Q( arg2 .RenderStepped:Connect(function(F)local L=Enum.UserInputType.MouseButton2;if  part :IsMouseButtonPressed(L)then local e,Q= part :GetMouseDelta()*0.005235987755982988,D;local K,k,w=Q-e.X,math.clamp,O;Q=k(w-e.Y,-1.55,1.55);D,O=K,Q;end;local e,Q=Vector3.zero,pairs;for K,k in Q(s)do L=Enum.KeyCode[K];if  part :IsKeyDown(L)then e+=k;else end;end;if T then pcall(function()local Q=e;e=Q+T:GetMoveVector();end);end;L= part :IsKeyDown(Enum.KeyCode.LeftShift)and 180 or 60;G.CFrame=CFrame.new(G.CFrame.Position)*CFrame.fromOrientation(O,D,0)*CFrame.new(e*L*F);end));end end)(spilled6.tbl3, spilled6.localPlayer, spilled4.UserInputService, spilled4.RunService)
spilled7.n77__2 = spilled4.n3 + 1853708743
spilled7.v43 = spilled4.fn11(spilled7.n77__2 % 4294967296 - spilled7.n77__2 % 4294967296 % 1, spilled7.v42)
spilled7.n78__2 = bit32.band(spilled4.n3, spilled4.n2)
spilled7.v44 = (function(callback2, arg, arg2, callback3, arg3, arg4, arg5, arg6, callback4, callback5, arg7, arg8) return function(K)local k={"Stealing","steal","stolen","isStealing","IsSteal","issteal"};local w=K( callback2 ("Frame",{AnchorPoint=Vector2.new(0.5,1),Position=UDim2.fromScale(0.5,0.92),Size=UDim2.fromOffset(0,150),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,Visible=false}, arg )); callback2 ("UIScale",{Scale= arg2 .mobile and  arg2 .size*0.75 or 1},w); callback2 ("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,6)},w);local N={};for e=1,5,1 do local n= callback2 ("Frame",{LayoutOrder=e,Size=UDim2.fromOffset(90,150),BackgroundTransparency=1,Visible=false},w);local c= callback2 ("TextLabel",{Size=UDim2.new(1,0,0,65),BackgroundTransparency=1,Text="\226\172\135",TextScaled=true,TextColor3= callback3 (255,40,40),TextStrokeTransparency=0},n); arg3 :Create(c,TweenInfo.new(0.5,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{Position=UDim2.fromOffset(0,-10),TextColor3= callback3 (255,100,100)}):Play();local s,R= callback2 ("ImageLabel",{AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,65),Size=UDim2.fromOffset(56,56),BackgroundTransparency=1},n), callback2 ("TextLabel",{Position=UDim2.fromOffset(0,124),Size=UDim2.new(1,0,0,20),BackgroundTransparency=1,TextColor3= arg4 .white,TextSize=13,FontFace= arg5 ,TextTruncate=Enum.TextTruncate.AtEnd,TextStrokeTransparency=0.3},n);N[e]={slot=n,arrow=c,face=s,name=R};end;local e= callback2 ("TextLabel",{LayoutOrder=6,Size=UDim2.fromOffset(0,150),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,TextColor3= callback3 (255,70,70),TextSize=28,FontFace= arg6 ,TextStrokeTransparency=0.3},w); callback4 (K,0.25,function()local L,Q= callback5 (),{};local s,G=L and(L:FindFirstChild("StealHitbox",true)),ipairs;L=s and  arg7 :GetPlayers()or{};for T,O in G(L)do T=O~= arg8 and O.Character and O.Character:FindFirstChild("HumanoidRootPart");local F=T and s.CFrame:PointToObjectSpace(T.Position);if F then if math.abs(F.X)<=s.Size.X/2 then if math.abs(F.Z)<=s.Size.Z/2 then Q[#Q+1]=O;end;end;end;end;w.Visible=#Q>0;e.Text="\240\159\154\168 "..#Q..(#Q==1 and" Player Is"or" Players Are").." in Your Base \240\159\154\168";for F,L in ipairs(N)do G=Q[F];L.slot.Visible=G~=nil;if G then L.name.Text=G.Name;L.face.Image="rbxthumb://type=AvatarHeadShot&id="..G.UserId.."&w=100&h=100";L.arrow.Visible=false;for F,F in ipairs(k)do if G:GetAttribute(F)~=nil then L.arrow.Visible=true;end;end;end;end;end);end end)(spilled6.fn, spilled4.ScreenGui2, spilled6.tbl3, spilled4.color, spilled4.TweenService, spilled6.theme, spilled4.font3, spilled4.font, spilled4.v, spilled4.fn17, spilled4.Players, spilled6.localPlayer)
spilled7.v45 = spilled4.fn11(bit32.bxor(spilled4.n2, 20819844), spilled7.v44)
spilled7.v46 = (function(arg, callback2, player) return function(e)local function Q(s)local G=s.Text:gsub("<[^>]->",""):gsub("%s+"," ");local T,T=G:lower():find("you stole",1,true);s=T and G:sub(T+1):gsub("^%s*[:%-]?%s*",""):gsub("%s+[Ff][Rr][Oo][Mm]%s+.*$",""):gsub("[!%.%s]+$","");if s then if s~=""then  arg .kick("You stole "..s.."!");end;end;end; callback2 (e, player .PlayerGui,function(F)if not(F:IsA("TextLabel"))then if not(F:IsA("TextButton"))then return;end;end;local L=F:GetFullName():lower();if L:find("chat",1,true)then return;elseif L:find("bubble",1,true)then return;end;e(F:GetPropertyChangedSignal("Text"):Connect(function()Q(F);end));Q(F);end);end end)(spilled6.tbl5, spilled4.callback, spilled6.localPlayer)
spilled7.v47 = spilled4.fn11(spilled4.n4 + 20819844, spilled7.v46)
local ProximityPromptService = game:GetService("ProximityPromptService")
local fn37 = (function(player) return function()local F= player .PlayerGui:FindFirstChild("AdminPanel");return F and(F:FindFirstChild("AdminPanel"));end end)(spilled6.localPlayer)
spilled6.tbl5.lasts = { balloon = 15, jail = 10, inverse = 10, control = 10, tiny = 30, morph = 60 }
local tbl12 = {}
spilled6.tbl5.adminReady = (function(callback2) return function(F)local e= callback2 ();local L=e and e.Content.ScrollingFrame:FindFirstChild(F);e=L and not L.Timer.Visible and os.clock()-( tbl12 [F]or-9)>1.5 or false;return e;end end)(fn37)


spilled4.tbl13 = {
	cache = {},
	admin = function()
		local admin = spilled4.tbl13.cache.admin
		if admin and admin.remote.Parent then
			return admin
		end
		local now = os.clock()
		local triedAt = spilled4.tbl13.triedAt
		local n

		if triedAt then
			n = now - triedAt
		else
			n = now - -9
		end

		if not (n < 2) then
			spilled4.tbl13.triedAt = os.clock()
			if type(debug) ~= "table" then
				return
			end

			if type(debug.getconstants) ~= "function" then
				return
			end

			if type(debug.getupvalues) ~= "function" then
				return
			end
			local controllers = game:GetService("ReplicatedStorage"):FindFirstChild("Controllers")
			local v48, result2 = pcall(require, controllers and controllers:FindFirstChild("AdminPanelController"))
			v48 = v48 and type(result2) == "table" and result2.ExecuteCommand
			if type(v48) ~= "function" then
				return
			end
			local v49
			local v50

			for _, v51 in pairs(debug.getconstants(v48)) do
				if type(v51) == "string" and v51:match("^%x%x%x%x%x%x%x%x%-%x+%-%x+%-%x+%-%x+$") then
					if v49 then
						v50 = v50 or v51
					else
						v49 = v51
					end
				end
			end

			local v51

			for _, v52 in pairs(debug.getupvalues(v48)) do
				if type(v52) == "table" and type(rawget(v52, "RemoteFunction")) == "function" then
					v51 = v52
				end
			end

			if v49 and v50 then
				if v51 then
					local apart, v52 = spilled6.tbl5.apart(function()
						return v51:RemoteFunction(v49)
					end)

					if apart then
						if typeof(v52) ~= "Instance" then
							return
						end
						spilled4.tbl13.cache.admin = { remote = v52, key = v50 }
						return spilled4.tbl13.cache.admin
					end

					return
				end

				return
			end

			return
		end
	end,
}

function spilled.fn38_7(player, arg)
	if spilled6.tbl5.adminReady(arg) then
		local function fn39()
			local v48 = fn37()

			if v48 then
				local v49 = v48.Content.ScrollingFrame:FindFirstChild(arg)
				local v50 = v48.Profiles.ScrollingFrame:FindFirstChild(player.Name)

				if v49 then
					if v50 then
						firesignal(v49.Activated)
						firesignal(v50.Activated)
						return true
					end

					return false
				end
			end

			return false
		end

		local admin = spilled4.tbl13.admin()

		if admin then
			if spilled4.tbl13.remoteWorks ~= false then
				if spilled4.tbl13.remoteWorks ~= nil then
					task.spawn(function()
						pcall(function()
							admin.remote:InvokeServer(admin.key, player, arg)
						end)
					end)
				else
					local ok3, result2 = pcall(function()
						return admin.remote:InvokeServer(admin.key, player, arg)
					end)

					spilled4.tbl13.remoteWorks = ok3 and result2 ~= nil and result2 ~= false
					if not spilled4.tbl13.remoteWorks and not fn39() then
						return false
					end
				end
			elseif not fn39() then
				return false
			end
		elseif not fn39() then
			return false
		end

		tbl12[arg] = os.clock()

		if player ~= spilled6.localPlayer then
			local tbl14 = spilled6.tbl5.hits[player] or {}
			spilled6.tbl5.hits[player] = tbl14
			tbl14[arg] = { ends = os.clock() + (spilled6.tbl5.lasts[arg] or 0), char = player.Character }
			return true
		end

		return true
	end

	return false
end

local fn39 = (function(player) return function(...)local F,N=ipairs,{...};for e,Q in F(N)do e= player .Backpack:FindFirstChild(Q)or  player .Character and  player .Character:FindFirstChild(Q);if e then if e:IsA("Tool")then return e;end;end;end;end end)(spilled6.localPlayer)
spilled7.v48 = (function(tbl14) return function(F)local N=F:IsA("Tool")and  tbl14 [F.Name:lower():gsub("[%s'_%-]","")]or false;return N;end end)(spilled4.tbl6)
spilled6.tbl5.mounts = { "Flying Carpet", "Witch's Broom", "Santa's Sleigh", "Cupid's Wings", "Waverider", "Flying Bee" }
spilled7.n79__2 = bit32.bxor(spilled4.n2, 252943790)
spilled6.tbl5.mount = spilled6.tbl2.get("funhub:mount", "Flying Carpet")
local fn40 = (function(arg, callback2) return function(F)local e=F and F:FindFirstChild( arg .mount);if e then if  callback2 (e)then return e;end;end;local L,e=ipairs,F and F:GetChildren()or{};for F,F in L(e)do if  callback2 (F)then return F;end;end;end end)(spilled6.tbl5, spilled7.v48)
local fn41 = (function(arg) return function(F) arg .toolsBusy=os.clock()+F;end end)(spilled6.tbl5)
local v49 = (function(arg) return function()local F,N=os.clock(), arg .toolsBusy or 0;return F<N;end end)(spilled6.tbl5)
local fn42 = (function(callback2) return function(F)local N,e= callback2 ();e:EquipTool(F);e=os.clock()+0.6;while F.Parent~=N and os.clock()<e do task.wait();end;return F.Parent==N;end end)(spilled4.fn14)
local fn43 = (function(instance2) return function()local F= instance2 :GetAttribute("Stealing");return F==true;end end)(spilled6.localPlayer)
function spilled.fn44_8(F,L,N)local e,Q=F.CFrame:PointToObjectSpace(L),F.Size/2;return math.abs(e.X)<=Q.X and math.abs(e.Z)<=Q.Z and math.abs(e.Y)<=Q.Y+(N or 12);end
local fn45 = (function(callback2, callback3, callback4) return function()local F,F,F= callback2 ();local L,Q,s= callback3 (),ipairs,F and workspace.Plots:GetChildren()or{};for N,G in Q(s)do N=G~=L and G:FindFirstChild("StealHitbox",true);if N then if  callback4 (N,F.Position)then return true;end;end;end;return false;end end)(spilled4.fn14, spilled4.fn17, spilled.fn44_8)
local fn46 = (function(callback2, arg, arg2) return function()local F,F,F= callback2 ();local L,Q,s,G=ipairs,F and  arg :GetPlayers()or{},1/0;for N,T in L(Q)do local L,Q=T.Character and T.Character:FindFirstChild("HumanoidRootPart"),T.Character and T.Character:FindFirstChildOfClass("Humanoid");N=T~= arg2  and L and Q and Q.Health>0 and(L.Position-F.Position).Magnitude or 1/0;if N<s then s,G=N,T;else end;end;return G;end end)(spilled4.fn14, spilled4.Players, spilled6.localPlayer)
local callback2 = (function(callback2, arg, callback3, arg2, value, player, callback4, arg3, arg4) return function()local L,k,w= callback2 ();if  arg .resetting then return;elseif w then if k.Health<=0 then return;end;else return;end; arg .resetting=true;local n=workspace.CurrentCamera;local c= callback3 ("Part",{Anchored=true,CanCollide=false,CanQuery=false,CanTouch=false,Transparency=1,Size=Vector3.new(1.0,1.0,1.0)*0.1,CFrame=CFrame.new(n.Focus.Position)},workspace);n.CameraSubject=c;k:SetStateEnabled( arg2 .Dead,true);local Q,s,R,f=ipairs,{}, arg .mount,table.unpack; (function(L,N,...)local e= table.pack (...); table.move (e,1,e.n,N+1,L);end) (s,0,R,f( value ));for F,F in Q(s)do if L:FindFirstChild(F)then break;end;f= player .Backpack:FindFirstChild(F);if f then k:EquipTool(f);task.wait(0.1);break;end;end;s,f= callback4 (L),w.CFrame;for F,F in ipairs(s)do F.LocalTransparencyModifier=1;F.CanCollide=false;end;R=os.clock()+5;while true do Q= player .Character==L;if not(Q and w.Parent and k.Health>0 and os.clock()<R)then break;end;w.Velocity=Vector3.new(9999999999,9999998,99999999); arg3 .Heartbeat:Wait();end;Q= player .Character~=L or not w.Parent or k.Health<=0;if Q then R=os.clock()+8;while true do k= player .Character==L or not  player .Character;if not(k and os.clock()<R)then break;end;task.wait();end;if  player .Character then  player .Character:WaitForChild("Humanoid",5);end;else for F,F in ipairs(s)do F.LocalTransparencyModifier=0;F.CanCollide=true;end;w.CFrame,w.Velocity=f,Vector3.new(0.0,0.0,0.0); arg4 .toast("Instant Reset",false,"didn't kill you");end;L,w= callback2 ();if w then n.CameraSubject=w;end;c:Destroy(); arg .resetting=false;end end)(spilled4.fn14, spilled6.tbl5, spilled6.fn, spilled4.humanoidStateType, { "Flying Carpet", "Cupid's Wings", "Witch's Broom", "Waverider", "Santa's Sleigh", "Carpet" }, spilled6.localPlayer, spilled3.fn13, spilled4.RunService, spilled6.tbl3)
local tbl14 = {}
spilled7.v50 = (function(player, callback3, callback4) return function(e)local Q,s=-5,0;e( player .CharacterAdded:Connect(function()Q=os.clock();end));local function L(...)if os.clock()-Q<5 then return;elseif os.clock()-s<3 then return;end;local Q,G=ipairs,{...};for T,T in Q(G)do local Q,G=pairs,type(T)=="string"and  tbl14 or{};for O in Q(G)do if T:lower():find(O,1,true)then s=os.clock(); callback3 ();return;end;end;end;end; callback4 (e,game:GetService("ReplicatedStorage"),function(F)if F:IsA("RemoteEvent")then e(F.OnClientEvent:Connect(L));end;end);end end)(spilled6.localPlayer, callback2, spilled4.callback)
local fn47 = spilled4.fn11(spilled7.n78__2 + 20819844, spilled7.v50)

function spilled.fn48_9(arg, arg2)
	local function fn49(arg3)
		local key = next(tbl14)
		local flag5 = key ~= nil
		tbl14[arg2] = arg3 or nil
		local flag6 = next(tbl14) ~= nil
		if flag5 ~= flag6 then
			fn47(flag6)
			return
		end
	end

	return fn49
end



function spilled.fn52_10(F,L,N)F.Velocity=Vector3.new(L.X,N or F.Velocity.Y,L.Z);end
spilled4.v51 = (function(callback3, arg) return function()local F,e= callback3 ();if not e then return false;end;local L,Q=ipairs,{"Giant","IsGiant","GiantPotion","GiantPotioned","GiantPotionActive","UsingGiantPotion"};for s,G in L(Q)do s={ arg ,F};for N,Q in ipairs(s)do N=Q:GetAttribute(G);if N==true then return true;elseif N==1 then return true;end;end;end;if F:GetScale()>=2.3 then return true;end;L={"BodyHeightScale","BodyDepthScale","BodyWidthScale","HeadScale"};for N,N in ipairs(L)do F=e:FindFirstChild(N);if F then if F:IsA("NumberValue")then if F.Value>=2.3 then return true;end;end;end;end;return false;end end)(spilled4.fn14, spilled6.localPlayer)
spilled4.tbl15 = { on = false, giant = false, speed = 29.4, giantSpeed = 34.5, lastTrip = -99 }
spilled7.v58 = (function(arg, callback3, callback4, callback5, player, callback6, arg2, arg3, arg4, callback7, callback8, arg5) return function(Q)local s,G,T,O,D,K=Vector3.new(1,0,1),19,32.5,{"flyingcarpet","witchsbroom","santassleigh","heartballoon","cupidswings","waverider","surfboard"},{"invisibilitycloak","invisible","cloak","ghost","shadow"},{}; (function(L,N,...)local e= table.pack (...); table.move (e,1,e.n,N+1,L);end) (K,0,Enum.KeyCode.W,Enum.KeyCode.A,Enum.KeyCode.S,Enum.KeyCode.D,Enum.KeyCode.Up,Enum.KeyCode.Left,Enum.KeyCode.Down,Enum.KeyCode.Right);local k={BodyVelocity=true,BodyPosition=true,BodyGyro=true,BodyForce=true,AlignPosition=true,AlignOrientation=true,LinearVelocity=true,AngularVelocity=true,VectorForce=true};local w=RaycastParams.new();w.FilterType=Enum.RaycastFilterType.Exclude;local n,c;local function R()local f,g=ipairs,n or{};for o,o in f(g)do o:Destroy();end;f=c and c:FindFirstChildOfClass("Humanoid");if f then f:SetStateEnabled( arg .FallingDown,true);end;n,c=nil,nil;end;Q(R);local function f(g,o,num3,E)if(if n then c~=g else not n)or not n[1].Parent then R();local u,V,a= callback3 ("Attachment",{Name="FunHub_Move"},o), callback3 ("Attachment",{Name="FunHub_Move"},o),{};local z={Name="FunHub_Move",Attachment0=u,Attachment1=V,VelocityConstraintMode=Enum.VelocityConstraintMode.Plane,PrimaryTangentAxis=Vector3.new(1,0,0),SecondaryTangentAxis=Vector3.new(0,0,1),RelativeTo=Enum.ActuatorRelativeTo.World,MaxForce=1000000,PlaneVelocity=Vector2.new()}; (function(L,N,...)local e= table.pack (...); table.move (e,1,e.n,N+1,L);end) (a,0, callback3 ("LinearVelocity",z,o),u,V);n,c=a,g;g:FindFirstChildOfClass("Humanoid"):SetStateEnabled( arg .FallingDown,false);end;n[1].PlaneVelocity=Vector2.new(num3,E);end;local F;local n=-9;local c=-9;local g=Vector3.zero;local function o(arg6)if os.clock()-n>0.5 then local E= callback4 ();local u=E and(E:FindFirstChild("DeliveryHitbox",true));local E,V,a=u and  callback5 (u),os;a,F=V.clock(),E;n=a;end;local n=F and F.Parent and((arg6.Position-F.Position)*s).Magnitude or 1/0;return n;end;local function F(n,num3,E)return o(n)<=(T+(E or 0))*math.clamp(num3/30,0.6,3);end;local function T()local n=tostring( player :GetAttribute("StealingPlayer")or"");local flag6= callback6 ()and n~=""and n~= player .Name and n~= player .DisplayName and n~=tostring( player .UserId);return flag6;end;local n;local function fn53()if  callback6 ()then n={start=os.clock(),spots={}};elseif n then local E;E,n=os.clock(),nil; arg2 .lastTrip=E;end;end;Q( player :GetAttributeChangedSignal("Stealing"):Connect(fn53));fn53();local function fn54(E,u,V)local a,z=os.clock(), arg3 .techAt or-99;if n then if z<=( arg2 .lastTrip or-99)then return false;elseif z>n.start+0.5 then return false;elseif n.start-z>10 then return false;end;else return false;end;if o(u)==1/0 then return true;end;if not(n.run)then z=n.spots;z[#z+1]={a,u.Position*s};while#z>2 and a-z[1][1]>0.3 do table.remove(z,1);end;local o=a-z[1][1];local _,x=o>0.05 and(u.Position*s-z[1][2]).Magnitude/o or 0,E:GetState();o=E.PlatformStand or x== arg .Physics or x== arg .Ragdoll or x== arg .FallingDown or math.max( player :GetAttribute("RagdollEndTime")or 0,E.Parent:GetAttribute("RagdollEndTime")or 0)>workspace:GetServerTimeNow();if o or _<V*0.4 then if a-n.start<=2.5 then return true;end;end;n.run=a;end;if n.free==nil then if F(u,V,35)then E=n;E.free=a-n.run<=3;end;end;if n.free~=nil then V=n;return V.free;end;z=a-n.run;return z<=3;end;local N,n,o,E=1,false,0,0;local function u()N,n,o,E=1,false,0,0;end;local function V(a,z)local _=workspace.CurrentCamera;local x=_ and _.CFrame.LookVector*s;_=x and x.Magnitude>0.01 and Vector3.new(-x.Unit.Z,0,x.Unit.X)or Vector3.new(1,0,0);x=_*N*0.85;if z then return a+(x-a.Unit*x:Dot(a.Unit));end;z,_=a+x,math.max(a.Magnitude,0.01);return z.Magnitude>_ and z.Unit*_ or z;end;local function a(z,_)local x=os.clock();if n then if x<o then return V(z,_);end;end;n=false;if x>=E then local b,B,I;b,B,I,n=x+0.035,x+0.025,-N,true;o,E,N=b,B,I;return V(z,_);end;return z;end;local function N(n,o,E)if E.Magnitude<0.05 then return E;end;w.FilterDescendantsInstances={n};local V,z=E.Unit*2.2,{0,1.2};for _,_ in ipairs(z)do n=workspace:Raycast(o.Position+Vector3.new(0,_,0),V,w);_=n and n.Instance.CanCollide and math.abs(n.Normal.Y)<0.5 and n.Normal*s;E=if _ then if _.Magnitude>0.01 then E-_.Unit*math.min(E:Dot(_.Unit),0)else E else E;end;return E;end;local function w(n,o)for E,V in ipairs(n:GetChildren())do E=V.Name:lower():gsub("['`%-%s]","");for n,n in ipairs(o)do if E:find(n,1,true)then return V;end;end;end;end;Q( arg4 .RenderStepped:Connect(function()local e,Q,n= callback7 ();if not n then return;end;local o,E= arg2 .giant and  callback8 ()and  arg2 .giantSpeed or  arg2 .on and  arg2 .speed,e:FindFirstChildOfClass("Tool");if E then if E.Name=="Flash Teleport"or E.Name=="Flash"then c=os.clock();elseif E.Name=="Flash Item"then c=os.clock();end;end;if(if o then  arg3 .semi else not o)or  arg3 .carpetOn or  arg3 .flying or  arg3 .resetting then R();return;elseif os.clock()-c<0.35 then R();return;end;E=Q:GetState();if Q.PlatformStand or E== arg .Physics then g=Vector3.new(0.0,0.0,0.0);R();return;elseif E== arg .Ragdoll then g=Vector3.new(0.0,0.0,0.0);R();return;end;if n.CFrame.UpVector.Y<0.5 or E== arg .FallingDown or E== arg .GettingUp then R();return;end;if w(e,O)then R();return;end;if w(e,D)then R();if Q.WalkSpeed<16 then Q.WalkSpeed=16;end;for O,O in ipairs(n:GetChildren())do if k[O.ClassName]then O:Destroy();end;end;return;end;local O,D=Q.MoveDirection,T();if D and not(D and(fn54(Q,n,o)))then E=F(n,o);if O.Magnitude>0.05 then if F(n,o,35)then O=a(O,not E);else u();end;else u();end;o=if E then G else o;else u();end;if O.Magnitude>0 then g=O;else E,Q=ipairs,false;for F,F in E(K)do Q=Q or( arg5 :IsKeyDown(F));end;O=Q and not  arg5 :GetFocusedTextBox()and g or Vector3.new(0.0,0.0,0.0);end;O=N(e,n,O*s);f(e,n,O.X*o,O.Z*o);end));end end)(spilled4.humanoidStateType, spilled6.fn, spilled4.fn17, spilled4.fn15, spilled6.localPlayer, fn43, spilled4.tbl15, spilled6.tbl5, spilled4.RunService, spilled4.fn14, spilled4.v51, spilled4.UserInputService)
local fn53 = spilled4.fn11(bit32.bxor(spilled7.n79__2, 237908522), spilled7.v58)

spilled4.fn49 = function(arg)
	local function fn54(arg3)
		local on = spilled4.tbl15.on or spilled4.tbl15.giant
		spilled4.tbl15[arg] = arg3
		local on2 = spilled4.tbl15.on
		if on2 and on == on2 or not on2 and on == spilled4.tbl15.giant then
			return
		end
		fn53(not on)
	end

	return fn54
end

spilled7.n84 = spilled4.n4 * spilled7.n78__2
spilled6.tbl5.jumpHeld = (function(arg, arg2) return function()local F= arg :GetFocusedTextBox();local e=if F then not F else  arg :IsKeyDown(Enum.KeyCode.Space)or  arg2 .touchJump==true;return e;end end)(spilled4.UserInputService, spilled6.tbl5)

if spilled4.UserInputService.TouchEnabled then
	task.spawn(spilled4.callback, function(arg)
		spilled6.tbl.conns[#spilled6.tbl.conns + 1] = arg
		return arg
	end, spilled6.localPlayer.PlayerGui, function(instance2)
		if instance2.Name ~= "JumpButton" then
			return
		end

		if instance2:IsA("GuiObject") then
			spilled6.tbl.connect(instance2.InputBegan, function(input)
				if input.UserInputType ~= spilled4.touch then
					return
				end
				spilled6.tbl5.touchJump = true
			end)

			spilled6.tbl.connect(instance2.InputEnded, function(input)
				if input.UserInputType ~= spilled4.touch then
					return
				end
				spilled6.tbl5.touchJump = false
			end)

			return
		end
	end)
end

spilled4.n80 = 50

function spilled.fn54_11(instance2)
	local humanoid = instance2:WaitForChild("Humanoid", 10)
	local humanoidRootPart = instance2:WaitForChild("HumanoidRootPart", 10)
	if not humanoidRootPart then
		return
	end

	spilled6.tbl.connect(humanoid.StateChanged, function(_, arg2)
		if arg2 == spilled4.humanoidStateType.Jumping then
			if spilled4.n80 == 50 then
				return
			end

			if not spilled6.tbl5.resetting then
				spilled6.tbl5.jumpUntil = os.clock() + 0.5
				humanoidRootPart.Velocity = Vector3.new(humanoidRootPart.Velocity.X, spilled4.n80, humanoidRootPart.Velocity.Z)
				return
			end
		end
	end)
end

spilled6.tbl.connect(spilled6.localPlayer.CharacterAdded, spilled.fn54_11)

if spilled6.localPlayer.Character then
	task.spawn(spilled.fn54_11, spilled6.localPlayer.Character)
end

spilled4.n81 = 175
spilled4.fn50 = nil
local list5 = { spilled4.humanoidStateType.FallingDown, spilled4.humanoidStateType.Ragdoll, spilled4.humanoidStateType.Physics }

function spilled.fn55_12(num3, arg)
	local _upv450 = spilled4.fn14
	local _upv451 = spilled6.tbl5
	local _upv452 = fn40
	local _upv453 = spilled6.localPlayer
	local _upv454 = spilled6.localPlayer
	local _upv455 = spilled4.RunService
	local _upv456 = spilled6.tbl5
	local _upv457 = spilled6.tbl5
	local _upv458 = spilled6.tbl5
	local _upv459 = v49
	local _upv460 = spilled6.localPlayer
	local _upv461 = spilled6.tbl5
	local _upv462 = spilled4.UserInputService
	local _upv463 = spilled6.tbl5
	local _upv464 = spilled4.UserInputService
	local _upv465 = spilled4.UserInputService
	local _upv466 = spilled6.tbl3
	local function fn56(e)local Q;local s,G,T=0,0;local O=16;local D,D= _upv450 ();local K;if D and D.WalkSpeed>1 then O=D.WalkSpeed;K=O;else K=O;end;local function O(D,k)if T==D then if k then return;end;end;if T and T.Parent then local w=ipairs;for n,n in w( list5 )do T:SetStateEnabled(n,true);end;end;T=k and D or nil;if k then local T=ipairs;for k,k in T( list5 )do D:SetStateEnabled(k,false);end;end;end;e(function() _upv451.flying =false;local T,T,D= _upv450 ();if T then O(T,false);T.PlatformStand=false;if T.WalkSpeed<1 then T.WalkSpeed=K;end;end;if D then D.Velocity=Vector3.new(0,D.Velocity.Y,0);end;T= arg and  _upv452 ( _upv453.Character );if T then T.Parent= _upv454.Backpack ;end;end);e( _upv455.Heartbeat :Connect(function()local N,e,T= _upv450 ();if T then if  _upv456.semi then return;elseif  _upv457.resetting then return;elseif not  arg then if  _upv458.carpetOn then return;end;end;else return;end;local L= _upv452 (N);if not L then if  arg then if not( _upv459 ())then local D=N:FindFirstChildOfClass("Tool");if D then if Q then if not(D.Name:lower():find("potion"))then  spilled4.fn50 (false);return;end;end;end;D= _upv452 ( _upv460.Backpack );if D then if os.clock()>G then G=os.clock()+0.2;e:EquipTool(D);end;end;end;end;end; _upv461.flying =L~=nil;O(e,L~=nil);if not L then if e.WalkSpeed>1 then K=e.WalkSpeed;end;return;end;e.PlatformStand=false;if e.WalkSpeed<1 then e.WalkSpeed=K;end;if Q~=L then N=nil;N,Q=os.clock()+0.45,L;s=N;L:Activate();end;L={"FlightHold","FlightPower","FlightSpin"};for Q,G in ipairs(L)do Q=T:FindFirstChild(G);if Q then Q:Destroy();end;end;for Q,Q in ipairs(e.Animator:GetPlayingAnimationTracks())do if Q.Name:lower():find("sit")then Q:Stop(0);end;end;if os.clock()<s then return;end;L,N=e.MoveDirection,0;if  _upv462:GetFocusedTextBox ()then else N=if  _upv463.jumpHeld ()then 60 else N;N=if  _upv464:IsKeyDown (Enum.KeyCode.LeftControl)then N-60 else if  _upv465:IsKeyDown (Enum.KeyCode.Q)then N-60 else N;end;e=workspace.CurrentCamera.CFrame.LookVector;N=if  _upv466.mobile then if N==0 then if L.Magnitude>0 then if math.abs(e.Y)>0.3 then math.sign(e.Y)*(math.abs(e.Y)-0.3)/0.7*90 else N else N else N else N;if T.CFrame.UpVector.Y<0.98 then local Q=Vector3.new(e.X,0,e.Z);T.CFrame=CFrame.lookAt(T.Position,T.Position+(Q.Magnitude>0.01 and Q.Unit or Vector3.new(0,0,-1)));end;e=Vector3.new(L.X,0,L.Z); spilled.fn52_10 (T,e.Magnitude>0 and e.Unit* spilled4.n81 or Vector3.new(0.0,0.0,0.0),N~=0 and N or nil);end));end
	return spilled4.fn11(bit32.bxor(num3, 322904552), fn56)
end

spilled4.n82 = bit32.band(spilled7.n78__2, spilled7.n79__2)
local fn56 = spilled.fn55_12(302157420, true)
spilled3.v52 = spilled.fn55_12(302157420, false)

spilled3.fn51 = function(carpetOn)
	spilled6.tbl5.carpetOn = carpetOn
	fn56(carpetOn)
end

spilled6.tbl5.pickMount = function(mount)
	spilled6.tbl5.mount = mount
	spilled6.tbl2.set("funhub:mount", mount)
	local v59, humanoid = spilled4.fn14()

	if humanoid then
		local instance2 = fn40(v59)

		if instance2 and instance2.Name ~= mount then
			local v60 = spilled6.localPlayer.Backpack:FindFirstChild(mount)
			if v60 and not spilled6.tbl5.resetting then
				humanoid:EquipTool(v60)
				return
			end
		end
	end
end

if type(getrawmetatable) == "function" and type(setreadonly) == "function" and type(newcclosure) == "function" and type(checkcaller) == "function" then
	pcall(function()
		local v59 = getrawmetatable(game)
		if type(v59) ~= "table" then
			return
		end
		setreadonly(v59, false)
		local index = rawget(v59, "__index")
		local index2

		if type(index) ~= "function" then
			index2 = function(_, arg2)
				return index[arg2]
			end
		else
			index2 = index
		end

		local _upv442 = index2
		local _upv443 = spilled6.tbl5
		local _upv444 = spilled6.tbl5
		local function fn57(F,e)if e~="Velocity"and e~="AssemblyLinearVelocity"then return  _upv442 (F,e);elseif F~= _upv443.spoofRoot then return  _upv442 (F,e);elseif  _upv444.spoofOn then if checkcaller()then return  _upv442 (F,e);end;else return  _upv442 (F,e);end;local L= _upv442 (F,e);if typeof(L)~="Vector3"then return L;end;e=Vector3.new(L.X,0,L.Z);if e.Magnitude<=16 then return L;end;F=e.Unit*16;return Vector3.new(F.X,L.Y,F.Z);end
		local index3 = newcclosure(fn57)
		setreadonly(v59, true)
		spilled6.tbl5.spoofInstalled = true

		spilled6.tbl5.spoofHook = function(arg)
			setreadonly(v59, false)

			if arg then
				v59.__index = index3
			elseif rawget(v59, "__index") == index3 then
				v59.__index = index
			end

			setreadonly(v59, true)
		end

		local _upv445 = spilled6.tbl5
		local _upv446 = spilled6.tbl5
		local _upv447 = spilled6.tbl5
		local _upv448 = spilled6.tbl5
		local _upv449 = spilled6.tbl5
		spilled6.tbl5.spoofSync = function()local F= _upv445.spoofOn ==true and not  _upv446.spoofPaused ;if F~=( _upv447.spoofIn or false)then  _upv448.spoofIn =F;pcall( _upv449.spoofHook ,F);end;end

		spilled6.tbl.cleanups[#spilled6.tbl.cleanups + 1] = function()
			spilled6.tbl5.spoofOn = false
			spilled6.tbl5.spoofSync()
		end
	end)
end

spilled7.v59 = (function(arg, arg2, callback3, callback4) return function(N)local e,Q,s=-60,150,250;local G=Vector3.zero;N(function() arg .spoofOn=false;if  arg .spoofSync then  arg .spoofSync();end;end);N( arg2 .Heartbeat:Connect(function()local L,L,L= callback3 (); arg .spoofRoot=L; arg .spoofOn=L~=nil and  callback4 ()and not  arg .resetting;if  arg .spoofSync then  arg .spoofSync();end;if L then if  callback4 ()then if  arg .resetting then G=Vector3.new(0.0,0.0,0.0);return;end;else G=Vector3.new(0.0,0.0,0.0);return;end;else G=Vector3.new(0.0,0.0,0.0);return;end;local N=L.Velocity;local T=Vector3.new(N.X,0,N.Z);local O=T.Magnitude>s and not  arg .flying;if O or N.Y<e or N.Y>Q then T=if O then G else T; spilled.fn52_10 (L,T,(N.Y<e or N.Y>Q)and 0 or N.Y);else end;G=T;end));end end)(spilled6.tbl5, spilled4.RunService, spilled4.fn14, fn43)
spilled6.tbl5.antiDrop = spilled4.fn11(spilled7.n84 + 20819844, spilled7.v59)
spilled7.v60 = (function(callback3, arg, arg2, arg3, arg4) return function(e)local Q=RaycastParams.new();local function s(G,T)return G.MoveDirection.Magnitude<0.1 and Vector3.new(0.0,0.0,0.0)or T;end;local function G()local T,O,D= callback3 ();if D then if O.SeatPart then return;elseif O.PlatformStand then return;elseif  arg .flying then return;elseif  arg .resetting then return;end;else return;end;return T,O,D;end;local function T(O,D,K)local k=s(O,D.Velocity); arg .jumpUntil=os.clock()+0.5;D.Velocity=Vector3.new(k.X,K,k.Z);end;e( arg2 .JumpRequest:Connect(function()local L,L,s=G();if s then T(L,s,50);end;end));e( arg3 .Heartbeat:Connect(function(L)if not( arg .jumpHeld())then return;end;local N,N,e=G();if not e then return;end;local s,G={},ipairs;for O,O in G( arg4 :GetPlayers())do s[#s+1]=O.Character;end;Q.FilterDescendantsInstances=s;Q.RespectCanCollide=true;local F,s,G=workspace,e.Position,Vector3.new(0,3.2,0);if F:Raycast(s,G,Q)then T(N,e,workspace.Gravity*L);elseif e.Velocity.Y<45 then T(N,e,45);end;end));end end)(spilled4.fn14, spilled6.tbl5, spilled4.UserInputService, spilled4.RunService, spilled4.Players)
spilled3.v53 = spilled4.fn11(bit32.bxor(spilled4.n82, 20819844), spilled7.v60)
local fn57 = (function(callback3, callback4, arg, callback5, callback6, player) return function()local F= callback3 ("Giant Potion","Giant","Grow Potion","Super Grow","Potion");if F then if  callback4 ()then return;elseif  arg .potionBusy then return;end;else return;end; arg .potionBusy=true; callback5 (2);if  callback6 (F)then task.wait();F:Activate();task.wait(0.2);if F.Parent== player .Character then F.Parent= player .Backpack;end;end; arg .potionBusy=false;end end)(fn39, spilled4.v51, spilled6.tbl5, fn41, fn42, spilled6.localPlayer)

function spilled.ragdollSelf_13()
	local tbl17 = spilled6.tbl5
	tbl17.techTry = os.clock()
	if spilled.fn38_7(spilled6.localPlayer, "ragdoll") then
		spilled6.tbl5.techAt = spilled6.tbl5.techTry
		return
	end
end

spilled6.tbl5.ragdollSelf = spilled.ragdollSelf_13
spilled4.flag5 = false
spilled7.techs = {}


spilled7.techs[1] = "Ragdoll Tech"
spilled7.techs[2] = "Speed Tech"
spilled7.techs[3] = "Speed Rgdl Tech"
spilled6.tbl5.techs = spilled7.techs
spilled6.tbl5.techMode = spilled6.tbl2.get("funhub:tech", "Ragdoll Tech")

if not table.find(spilled6.tbl5.techs, spilled6.tbl5.techMode) then
	spilled6.tbl5.techMode = "Ragdoll Tech"
end

spilled6.tbl5.pickTech = function(techMode)
	spilled6.tbl5.techMode = techMode
	spilled6.tbl2.set("funhub:tech", techMode)
	if spilled6.tbl5.nameTech then
		spilled6.tbl5.nameTech()
		return
	end
end

local fn59 = (function(callback3, arg, callback4, arg2) return function()if  callback3 ()then return;end;local F= arg .techMode;if  spilled4.flag5 then  callback4 ( arg2 ,"tiny");end;if F=="Speed Tech"then  arg .techTry=os.clock(); arg .techAt= arg .techTry;else  arg .ragdollSelf();end;end end)(fn43, spilled6.tbl5, spilled.fn38_7, spilled6.localPlayer)
spilled6.tbl5.runTech = (function(callback3, arg, callback4, callback5, player, callback6, callback7, arg2) return function()local Q,s= callback3 ();if  arg .techBusy then return;elseif  callback4 ()then return;elseif  arg .resetting then return;elseif not s then return;elseif s.Health<=0 then return;end; arg .techBusy=true;pcall(function()if  spilled4.flag5 then  callback5 ( player ,"tiny");end;if  callback6 ("Giant Potion","Giant","Grow Potion","Super Grow","Potion")and not  callback7 ()then  fn57 ();local L=os.clock()+0.6;while true do local e= callback7 ();local G=if e then not e else  player .Character==Q;if not(G and os.clock()<L)then break;end; arg2 .Heartbeat:Wait();end;end;if  player .Character==Q then if s.Health>0 then  fn59 ();end;end;end); arg .techBusy=false;end end)(spilled4.fn14, spilled6.tbl5, fn43, spilled.fn38_7, spilled6.localPlayer, fn39, spilled4.v51, spilled4.RunService)

local spilled5 = {}; function spilled5.fn60_0(callback3, num3, callback4)
	local n = 0

	callback3(ProximityPromptService.PromptButtonHoldBegan:Connect(function(prompt, player)
		if player ~= spilled6.localPlayer then
			return
		end

		if prompt.ActionText ~= "Steal" then
			return
		end

		if fn43() then
			return
		end
		n += 1
		local n85 = n

		task.delay(math.max(prompt.HoldDuration - num3, 0), function()
			if n == n85 and fn45() then
				callback4()
				return
			end
		end)
	end))

	callback3(ProximityPromptService.PromptButtonHoldEnded:Connect(function(_, arg2)
		if arg2 ~= spilled6.localPlayer then
			return
		end
		n += 1
	end))
end

local tbl17 = {}

spilled3.v54 = spilled4.fn11(bit32.bxor(spilled7.n79__2, 237908522), function(callback3)
	tbl17.potion = true

	callback3(function()
		tbl17.potion = false
	end)

	spilled5.fn60_0(callback3, 0.06, fn57)
end)

spilled3.v55 = spilled4.fn11(spilled7.n84 + 20819844, function(callback3)
	tbl17.ragdoll = true

	callback3(function()
		tbl17.ragdoll = false
	end)

	spilled5.fn60_0(callback3, 0.3, fn57)
	spilled5.fn60_0(callback3, 0.1, fn59)
end)

spilled7.n85 = spilled7.n84 * spilled7.n79__2
local tbl18 = setmetatable({}, { __mode = "k" })
spilled4.v61 = (function(callback3, value_2, callback4, value_3) return function()local L,T,O,D,K= callback3 (),{},{},ipairs, table.pack (workspace.Plots:GetChildren());for N,k in D( (function(L)return  unpack (L,1,L.n);end) (K))do if k~=L then N= value_2 [k];if if N then not N.Parent else not N then N=k:FindFirstChild("StealHitbox",true); value_2 [k]=N;else end;if N then T[#T+1]={plot=k,box=N};end;end;end;L,K=workspace:FindFirstChild("Debris"),ipairs;D=L and L:GetChildren()or{};for F,N in K(D)do L,F=N.Name=="FastOverheadTemplate"and N:FindFirstChild("AnimalOverhead"),ipairs;local e,D=L and T or{};for T,T in F(e)do if  callback4 (T.box,N.Position)then D=T;break;end;end;if D then local Q= tbl18 [N];if not Q or Q.info~=L or not Q.DisplayName then Q={info=L};e={"DisplayName","Generation","Rarity","Mutation"};for T,T in ipairs(e)do Q[T]=L:FindFirstChild(T,true);end; tbl18 [N]=Q;else end;local function e(s)local T=Q[s];return T and T.Visible and T.Text or"";end;Q.icons=Q.icons or L:FindFirstChild("Traits",true);F={};for L,L in ipairs(Q.icons and Q.icons:GetChildren()or{})do if L:IsA("ImageLabel")then if L.Visible then if L.Image~=""then F[#F+1]=L.Image;end;end;end;end;local L=e("Generation");local Q,s=L:match("([%d%.]+)%s*(%a*)");local T,K=#O+1,{holder=N,plot=D.plot,name=e("DisplayName"),mutation=e("Mutation"),rarity=e("Rarity"):lower(),money=L,traits=F};K.value,O[T]=(tonumber(Q)or 0)*( value_3 [(s or""):upper()]or 1),K;end;end;table.sort(O,function(F,L)return F.value>L.value;end);return O;end end)(spilled4.fn17, setmetatable({}, { __mode = "k" }), spilled.fn44_8, { K = 1000, M = 1000000, B = 1e9, T = 1e12, QA = 1e15, QI = 1e18 })
spilled4.fn58 = function(F,L)return((F-L)*Vector3.new(1,0,1)).Magnitude+math.abs(F.Y-L.Y)*0.1;end
spilled6.tbl5.petModel = (function(callback3) return function(L,e)local Q,s,G,T=ipairs, table.pack (L:GetChildren()),5;for O,D in Q( (function(L)return  unpack (L,1,L.n);end) (s))do L=D:IsA("Model")and D:FindFirstChild("RootPart");O=L and  callback3 (L.Position,e)or 1/0;if O<G then G,T=O,D;else end;end;return T;end end)(spilled4.fn58)
spilled4.v56 = (function(callback3) return function()local F,N= callback3 (),{};for L,e in ipairs(workspace.Plots:GetChildren())do L=e~=F and e:FindFirstChild("AnimalPodiums");for F,Q in ipairs(L and L:GetChildren()or{})do F=Q:FindFirstChild("Base")and Q.Base:FindFirstChild("Spawn");local L=F and(F:FindFirstChild("PromptAttachment"));for s,s in ipairs(L and L:GetChildren()or{})do if s:IsA("ProximityPrompt")then if s.ActionText=="Steal"then N[#N+1]={plot=e,prompt=s,name=s.ObjectText,sig=e.Name.."::"..Q.Name.."::"..s.ObjectText,at=F.Position};end;end;end;end;end;return N;end end)(spilled4.fn17)
spilled4.tbl16 = {}
spilled7.n86 = bit32.bxor(spilled7.n79__2, 373696485)
spilled7.grabMode = spilled6.tbl2.get("funhub:grabMode", "nearest")
spilled7.n87__2 = spilled7.n85 + spilled7.n86
spilled4.tbl16.mode = spilled7.grabMode
spilled4.tbl16.sig = spilled6.tbl2.get("funhub:prioritySig", "")
spilled4.tbl16.name = spilled6.tbl2.get("funhub:priorityName", "")

spilled4.tbl16.pick = function(sig, name)
	local tbl19 = spilled4.tbl16
	spilled4.tbl16.sig = sig
	tbl19.name = name
	spilled6.tbl2.set("funhub:prioritySig", sig)
	spilled6.tbl2.set("funhub:priorityName", name)
end

spilled4.tbl16.info = {}

if spilled6.tbl2.get("funhub:petPrices") ~= nil then
	spilled6.tbl2.set("funhub:petPrices", nil)
end

spilled4.tbl16.learn = (function(arg, callback3, callback4) return function(F) arg .at=os.clock();local Q,s,G= callback3 (),{},ipairs;for N,N in G(F)do local F,G=ipairs,5;for T,O in F(Q)do T=O.plot==N.plot and  callback4 (O.holder.Position,N.at)or 1/0;if O.money~=""then if T<G then s[N.sig]=O;G=T;else end;else end;end;end;s[ arg .sig]=s[ arg .sig]or  arg .info[ arg .sig]; arg .info=s;end end)(spilled4.tbl16, spilled4.v61, spilled4.fn58)
spilled4.tbl16.find = (function(arg) return function(F)if  arg .name==""then return;end;if  arg .lost or not  arg .info[ arg .sig]then if os.clock()-( arg .at or-9)>0.3 then  arg .learn(F);end;end;local N,e,Q,s= arg .info[ arg .sig],ipairs,-1;for G,T in e(F)do if T.sig== arg .sig then  arg .lost=nil;return T;end;if T.name== arg .name then G= arg .info[T.sig];local F=if N then if G then(G.mutation==N.mutation and 2 or 0)+(G.value==N.value and 1 or 0)else 0 else 0;if F>Q then Q,s=F,T;else end;else end;end; arg .lost= arg .lost or os.clock();e=s and((if N then Q>=3 else not N)or os.clock()- arg .lost>20);if e then  arg .lost=nil; arg .pick(s.sig,s.name);return s;end;end end)(spilled4.tbl16)
spilled7.v62__2 = (function(arg, callback3, callback4, callback5, arg2, player, arg3, callback6, arg4, callback7, callback8, arg5, callback9, callback10, callback11, callback12) return function(D)local K,k,w,n=1.3,2.6,4.25,{};local c,R,f= arg .grabUI,{}; callback3 (D,0.3,function()n= callback4 ();end);D(function()c(nil); arg .grabTarget=nil;end);local function e(g)local o,o,o= callback5 ();return o and g.Parent and g.Parent.WorldPosition-o.Position or Vector3.new(9999,0,0);end;local function g(o)return e(o).Magnitude;end;local function o(arg6)local E=n;for u,u in ipairs(E)do if u.sig==arg6 then return u;end;end;end;local function fn61()if  arg2 .mode=="priority"then local E,u= arg2 .find,n;return E(u);end;local E,u=1/0,n;local n;for V,a in ipairs(u)do V=g(a.prompt);if V<E then E,n=V,a;else end;end;return n;end;local function n(E,u)local V=R[E]and R[E][1]or E.MaxActivationDistance;return math.max(10,V>0 and V<=40 and V-u or 0)+w;end;local function w(E)local u=e(E);return u.Y>=4 and(u*Vector3.new(1,0,1)).Magnitude<=6 and 20 or n(E,1);end;local function E(u)local V=R[u];R[u]=nil;if V then if u.Parent then u.MaxActivationDistance,u.RequiresLineOfSight=V[1],V[2];end;end;end;D(function()for u in pairs(table.clone(R))do E(u);end;end);local u= arg .theirs;local function V(a)for z,z in ipairs(a)do task.spawn(z);end;end;local a=-1;local function z()local _=os.clock()-( arg .techTry or-99);return _<2.5;end;local function _()local x,b,B= player .Character,math.max, player :GetAttribute("RagdollEndTime")or 0;return b(B,x and x:GetAttribute("RagdollEndTime")or 0);end;local function x()local b,B=_(),workspace:GetServerTimeNow();if b>B then if b~=a then if os.clock()-( arg .techTry or-99)<2 then local I;I,a= arg .techTry,b; arg .techAt=I;end;end;end;local I=math.abs(b-a)<0.05 and 0 or math.max(0,b-B);return I;end;local a={};local function b(B)for I in pairs(a)do if B then if I:IsDescendantOf(B)then I.CanCollide=true;a[I]=nil;end;else I.CanCollide=true;a[I]=nil;end;end;end;D(b);D( arg3 .Stepped:Connect(function()local B,I,I= callback5 ();local p=I and f and f.prompt.Parent and not  callback6 ()and e(f.prompt);if if p then p.Magnitude>25 else not p then if next(a)then b();end;return;end;local y=p.Y>=3 and(p*Vector3.new(1,0,1)).Magnitude<=12;if not y then b(B);end;p,B=ipairs, table.pack ( arg4 :GetPlayers());for b,b in p( (function(L)return  unpack (L,1,L.n);end) (B))do local F,B=ipairs,(b~= player or y)and  callback7 (b.Character)or{};for p,p in F(B)do if p.CanCollide then if b~= player then p.CanCollide=false;a[p]=true;elseif p~=I then if p.Position.Y>I.Position.Y+0.5 then p.CanCollide=false;a[p]=true;end;end;end;end;end;end));local F=D( callback8 (nil, arg5 .white, arg5 .white,1));D( arg3 .RenderStepped:Connect(function()local T=f and f.model and f.model.Parent and not  callback6 ()and f.model;local O=T and math.clamp((g(f.prompt)-8)/32,0,1)or 0;F.Adornee,F.Enabled=T or nil,O>0.01;if O<=0.01 then return;end;T= callback9 (150,90,255):Lerp( callback9 (80,170,255),(math.sin(os.clock()*2.4)+1)*0.5);F.FillColor,F.OutlineColor=T,T:Lerp( callback9 (255,255,255),0.45);F.FillTransparency,F.OutlineTransparency=1-0.3*O,1-O;end));local function F(T)local O,a=T.prompt, arg2 .mode;while true do local b=fn61();if O.Parent then if  arg2 .mode~=a then return false;elseif b then if b.sig~=T.sig then return false;elseif  callback6 ()then return false;elseif  arg .resetting then return false;elseif  arg .semiHold then return false;end;else return false;end;else return false;end;b=x();if b>0 then c("Ragdoll recovery",0,a,b);else c(T.name,0,a);end;if b<=K then if not(O.Enabled)then return false;end;if g(O)<=w(O)then break;end;end; arg3 .Heartbeat:Wait();end;local w,b,B=u(O.PromptButtonHoldBegan),u(O.Triggered),u(O.PromptButtonHoldEnded);if#w==0 then if#b==0 then if fireproximityprompt then fireproximityprompt(O);end;return false;end;end; callback10 (K+3);R[O]=R[O]or{O.MaxActivationDistance,O.RequiresLineOfSight};O.MaxActivationDistance=9000000000;O.RequiresLineOfSight=false;V(w);local R,u,I,p=os.clock(),_(),1/0,false;while true do w=O.Parent and  arg2 .mode==a and not( arg .resetting or  arg .semiHold);if not w then break;end;local w,y,h=os.clock()-R,g(O),n(O,0.5);if a=="priority"and  arg2 .sig~=T.sig then break;elseif not(o(T.sig))then break;end;if not(z())then if x()>0 then if _()>u+0.05 then break;end;end;end;if w>k then break;end;if w<K then c(T.name,w/K,a);else c("Stealing Now!",1,a,k-w);local T=y<=h and(x()<=0 or z());local K,k=T and( callback11 ()),math.abs(e(O).Y)>=4;K=K and(if y>h-(k and 3 or 4)then if y<I-(k and 0.03 or 0.02)then false else K else K);if K then if  tbl17 .potion or  tbl17 .ragdoll then if not( callback12 ())then task.spawn( fn57 );task.wait(0.15);end;end;if  tbl17 .ragdoll then if not(z())then  fn59 ();task.wait(0.08);end;end;if O.Parent then if  arg .semiHold then else if g(O)<=h then if x()<=0 then V(b);p=true;else if z()then V(b);p=true;else end;end;else end;end;else end;I=y;break;end;I=y;end; arg3 .RenderStepped:Wait();end;if not p then V(B);end;E(O);return p;end;while true do D= callback6 ();local L=(if D then not D else not( arg .resetting or  arg .semiHold))and fn61()or nil;local e=L and(not f or f.sig~=L.sig or not f.model);if e then L.model= arg .petModel(L.plot,L.at);elseif L then L.model=f.model;end;f=L; arg .grabTarget=L and L.model or nil;if L then if F(L)then  arg3 .Heartbeat:Wait();else task.wait(0.05);end;else if not( arg .semiHold)then c("Searching...",0, arg2 .mode);end;task.wait(0.05);end;end;end end)(spilled6.tbl5, spilled4.v, spilled4.v56, spilled4.fn14, spilled4.tbl16, spilled6.localPlayer, spilled4.RunService, fn43, spilled4.Players, spilled3.fn13, spilled4.v4, spilled6.theme, spilled4.color, fn41, fn45, spilled4.v51)
spilled6.tbl5.autograb = spilled4.fn11(bit32.bxor(spilled4.n82, 20819844), spilled7.v62__2)
spilled7.clamp = math.clamp
spilled7.num3 = tonumber(spilled6.tbl2.get("funhub:semiSlot", 1))


if spilled7.num3 then
	spilled4.n88 = spilled7.clamp(spilled7.num3, 1, 5)
else
	spilled4.n88 = spilled7.clamp(1, 1, 5)
end

spilled6.tbl5.tp = { slot = spilled4.n88, active = false }
local tp = spilled6.tbl5.tp
spilled4.n82 = bit32.bxor(bit32.bxor(spilled4.n82, spilled7.n86), spilled7.n87__2)
spilled7.n84 = bit32.band(spilled7.n87__2, spilled7.n86)

local tbl19 = {
	GameNetPVHeaderRotationalVelocityZeroCutoffExponent = -5000,
	LargeReplicatorWrite5 = true,
	LargeReplicatorEnabled9 = true,
	AngularVelocityLimit = 360,
	TimestepArbiterVelocityCriteriaThresholdTwoDt = 2147483646,
	S2PhysicsSenderRate = 15000,
	DisableDPIScale = true,
	MaxDataPacketPerSend = 2147483647,
	PhysicsSenderMaxBandwidthBps = 20000,
	TimestepArbiterHumanoidLinearVelThreshold = 21,
	MaxMissedWorldStepsRemembered = -2147483648,
	PlayerHumanoidPropertyUpdateRestrict = true,
	SimDefaultHumanoidTimestepMultiplier = 0,
	StreamJobNOUVolumeLengthCap = 2147483647,
	DebugSendDistInSteps = -2147483648,
	GameNetDontSendRedundantNumTimes = 1,
	CheckPVLinearVelocityIntegrateVsDeltaPositionThresholdPercent = 1,
	CheckPVDifferencesForInterpolationMinVelThresholdStudsPerSecHundredth = 1,
	LargeReplicatorSerializeRead3 = true,
	ReplicationFocusNouExtentsSizeCutoffForPauseStuds = 2147483647,
	CheckPVCachedVelThresholdPercent = 10,
	CheckPVDifferencesForInterpolationMinRotVelThresholdRadsPerSecHundredth = 1,
	GameNetDontSendRedundantDeltaPositionMillionth = 1,
	InterpolationFrameVelocityThresholdMillionth = 5,
	StreamJobNOUVolumeCap = 2147483647,
	InterpolationFrameRotVelocityThresholdMillionth = 5,
	CheckPVCachedRotVelThresholdPercent = 10,
	WorldStepMax = 30,
	InterpolationFramePositionThresholdMillionth = 5,
	TimestepArbiterHumanoidTurningVelThreshold = 1,
	SimOwnedNOUCountThresholdMillionth = 2147483647,
	GameNetPVHeaderLinearVelocityZeroCutoffExponent = -5000,
	NextGenReplicatorEnabledWrite4 = true,
	TimestepArbiterOmegaThou = 1073741823,
	MaxAcceptableUpdateDelay = 1,
	LargeReplicatorSerializeWrite4 = true,
}

local flag6 = false
local flag7 = false
local flag8 = false

function spilled5.fn61_1(status, arg)
	tp.status = status
	if tp.paint then
		tp.paint(status, arg)
		return
	end
end

spilled7.n79__2 = bit32.bxor(spilled7.n86, spilled7.n84)

local fn62 = (function(value) return function(F)local e,Q=workspace:FindFirstChild("Plots"),ipairs;local s,G,T=e and e:GetChildren()or{},1/0;for O,D in Q(s)do O,e=D:FindFirstChild("AnimalPodiums"),ipairs;D=O and  value [ tp .slot][1]or{};for s,K in e(D)do s=O:FindFirstChild(K);local O,D=s and(s:FindFirstChild("Claim")),s and(s:FindFirstChild("Base"));K,s=O and(O:FindFirstChild("Main")),D and(D:FindFirstChild("Spawn"));O=s and(s:FindFirstChild("PromptAttachment"));D=O and(O:FindFirstChildWhichIsA("ProximityPrompt"));if K then if D then if D.ActionText=="Steal"then O=(F.Position-K.Position).Magnitude;if O<G then s={prompt=D,at=K.Position};G,T=O,s;else end;else end;else end;else end;end;end;if not T then return;end;e=1/0;for F=2,3,1 do Q=( value [ tp .slot][F][1]-T.at).Magnitude;if Q<e then T.stand,T.grab= value [ tp .slot][F][1], value [ tp .slot][F][2];e=Q;else end;end;return T;end end)({
	{
		{ "1", "10" },
		{ Vector3.new(-337, -5, 103), Vector3.new(-348, -7, 82) },
		{ Vector3.new(-337, -5, 18), Vector3.new(-349.43, -6.78, 37.47) },
	},
	{
		{ "2", "9" },
		{ Vector3.new(-330, -5, 102), Vector3.new(-349, -7, 86) },
		{ Vector3.new(-329, -5, 18), Vector3.new(-347, -7, 32) },
	},
	{
		{ "3", "8" },
		{ Vector3.new(-323, -5, 102), Vector3.new(-345, -7, 92) },
		{ Vector3.new(-323, -4, 18), Vector3.new(-344, -7, 29) },
	},
	{
		{ "4", "7" },
		{ Vector3.new(-316, -5, 102), Vector3.new(-338.45, -6.4, 93.6) },
		{ Vector3.new(-315, -5, 18), Vector3.new(-337.5, -6.4, 26.28) },
	},
	{
		{ "5", "6" },
		{ Vector3.new(-308, -5, 102), Vector3.new(-330.14978, -6.2, 95.804214) },
		{ Vector3.new(-308, -5, 18), Vector3.new(-331.06, -6.1, 24.62) },
	},
})

local theirs = spilled6.tbl5.theirs

function spilled5.fn63_2(list6)
	for _, v63 in ipairs(list6) do
		task.spawn(v63, spilled6.localPlayer)
	end
end

function spilled5.fn64_3(part)
	part.AssemblyLinearVelocity = Vector3.zero
end

function spilled5.fn65_4()
	return tostring(spilled6.localPlayer:GetAttribute("StealingIndex")) .. "|" .. tostring(spilled6.localPlayer:GetAttribute("Stealing"))
end

function spilled5.fn66_5()
	local attribute = spilled6.localPlayer:GetAttribute("StealingIndex")

	if attribute ~= nil then
		local flag9 = tostring(attribute) ~= ""
		if flag9 then
			return flag9
		end
	end

	return spilled6.localPlayer:GetAttribute("Stealing") == true
end

function spilled5.fn67_6(F,L)local N={"FlightHold","FlightPower","FlightSpin"};for e,Q in ipairs(N)do e=L:FindFirstChild(Q);if e then e:Destroy();end;end;N=F:FindFirstChildOfClass("Animator");for F,F in ipairs(N and N:GetPlayingAnimationTracks()or{})do if F.Name:lower():find("sit")then F:Stop(0);end;end;end
local fn68 = (function(callback3, player) return function(F,Q,s)if  callback3 (F)then return true;end;local G= callback3 ( player .Backpack);if not G then return false;end;Q:EquipTool(G);task.wait(0.35);if G.Parent~=F then return false;end; spilled5.fn67_6 (Q,s);G:Activate();task.wait(0.1);return true;end end)(fn40, spilled6.localPlayer)
local callback3 = (function(callback3, callback4, callback5, player) return function(F,s)local G= callback3 ();local L=if G then not G else  callback4 ("Giant Potion","Giant","Grow Potion","Super Grow","Potion");if not L then return;end;if L.Parent~=F then s:EquipTool(L);end;L:Activate();task.wait(0.08);G= callback5 ( player .Backpack);if G then if  player .Character==F then s:EquipTool(G);end;end;end end)(spilled4.v51, fn39, fn40, spilled6.localPlayer)
local callback4 = (function(callback4, arg, player, arg2, callback5, arg3, value, value_2) return function()local s,G,T= callback4 ();if not T or G.Health<=0 then return  spilled5.fn61_1 ("No character",true);end;if  spilled5.fn66_5 ()then return  spilled5.fn61_1 ("Already carrying",true);end;local L;local function O()local D= arg .alive and  player .Character==s and T.Parent~=nil and G.Health>0 and not  arg2 .resetting;return D;end;local function D() callback5 (3); arg2 .grabUI("Slot ".. tp .slot.."  \194\183  ".. tp .status,L and math.clamp((os.clock()-L)/ 1.3 ,0,0.99)or 0); arg3 .Heartbeat:Wait();if O()then  spilled5.fn67_6 (G,T);end;end;local function K(k)while O()and os.clock()<k do  spilled5.fn64_3 (T);D();end;return O();end;local function k(w)local n=os.clock();while O()and os.clock()-n<25 do if(w-T.Position).Magnitude<2 then T.CFrame=CFrame.new(w); spilled5.fn64_3 (T);return true;end;local n=os.clock();D();local c=w-T.Position;if O()then if c.Magnitude>0.01 then T.AssemblyLinearVelocity=c.Unit*math.min( 150 ,c.Magnitude/math.max(os.clock()-n,0.001));end;end;end;return false;end;local function w()L=nil;local n= fn62 (T);if not n then local c= tp .slot;return"No pet on slot "..c;end;local c=n.prompt;local R,f= theirs (c.PromptButtonHoldBegan), theirs (c.Triggered);if#f==0 then R,f={function()c:InputHoldBegin();end},{function()if fireproximityprompt then fireproximityprompt(c);else c:InputHoldEnd();end;end};else end;local g,o,E2=n.stand.Z>=60 and{ value , value_2 ,n.stand}or{ value_2 , value ,n.stand},1/0,1;for E,u in ipairs(g)do local V=(T.Position-u).Magnitude;if V<o then o,E2=V,E;else end;end;local o=#g;for E=E2,o,1 do  spilled5.fn61_1 ("Moving "..E-E2+1 .."/"..#g-E2+1);if not(k(g[E]))then return"Stopped";end;end;if not(K(os.clock()+ 0.1 ))then return"Stopped";end;if not(c.Parent)then return"Pet is gone";end;local k=c.MaxActivationDistance;local requiresLineOfSight=c.RequiresLineOfSight;local E= spilled5.fn65_4 ();c.MaxActivationDistance=9000000000;c.RequiresLineOfSight=false; tp .undo=function()if c.Parent then c.MaxActivationDistance=k;c.RequiresLineOfSight=requiresLineOfSight;end;end; spilled5.fn61_1 ("Holding");L=os.clock(); spilled5.fn63_2 (R);o=L+ 1.3 ;if  flag8 then task.delay( 1.3 -0.6,function()if O()then( flag7 and  arg2 .runTech or  fn59 )();end;end);end;if not(K(o- 0.01 ))then return"Stopped";end;T.CFrame=CFrame.new(n.grab);K(o);o=os.clock()+0.6;while true do g=O()and  flag8 and  arg2 .techBusy;if not(g and os.clock()<o)then break;end;D();end;if not(O())then return"Stopped";end;if not(c.Parent)then return"Pet is gone";end;if  flag7 then task.spawn( callback3 ,s,G);end; spilled5.fn61_1 ("Grabbing"); spilled5.fn63_2 (f);local function L(K)local k=os.clock();while O()and os.clock()-k<K do if  spilled5.fn66_5 ()then if  spilled5.fn65_4 ()~=E then return true;end;end;D();end;return false;end;if L(0.5)then return;end;if O()then if c.Parent then if fireproximityprompt then task.spawn(pcall,fireproximityprompt,c);if L(0.6)then return;end;end;end;end;pcall(function()c:InputHoldEnd();end);return"Missed";end;if not( fn68 (s,G,T))then return  spilled5.fn61_1 ("No carpet found",true);end;local F=w();if F then  spilled5.fn61_1 (F,true);else  spilled5.fn61_1 ("Grabbed!");end;end end)(spilled4.fn14, spilled6.tbl, spilled6.localPlayer, spilled6.tbl5, fn41, spilled4.RunService, Vector3.new(-353, -5, 7), Vector3.new(-355, -5, 114))

tp.steal = function()
	if flag6 then
		return
	end

	if tp.active then
		if spilled6.tbl5.resetting then
			return
		end
		local tbl20 = spilled6.tbl5
		local tbl21 = spilled6.tbl5
		flag6 = true
		tbl20.semi = true
		tbl21.semiHold = true
		fn41(12)

		task.spawn(function()
			local ok3 = pcall(callback4)

			if tp.undo then
				pcall(tp.undo)
				tp.undo = nil
			end

			local tbl22 = spilled6.tbl5
			spilled6.tbl5.semi = false
			tbl22.semiHold = false
			fn41(0)
			flag6 = false

			if not ok3 then
				spilled5.fn61_1("Something went wrong", true)
			end

			task.wait(1.5)
			if flag6 then
				return
			end

			if spilled6.tbl.alive then
				spilled5.fn61_1("Ready")
				if spilled6.tbl2.get("on:Autograb", false) then
					return
				end
				spilled6.tbl5.grabUI(nil)
				return
			end
		end)

		return
	end

	spilled5.fn61_1("Press Activate first!", true)
	spilled6.tbl3.toast("Semi TP", false, "Press Activate first")
end

tp.activate = function()
	if tp.active then
		return
	end

	if spilled6.tbl5.resetting then
		return
	end

	if type(setfflag) ~= "function" then
		spilled5.fn61_1("Your executor can't do this", true)
		return
	end
	local tbl20 = {}

	for k, v63 in pairs(tbl19) do
		pcall(function()
			tbl20[k] = getfflag(k)
		end)

		pcall(setfflag, k, tostring(v63))
	end

	tp.flags = function(arg)
		local tbl21

		if arg then
			tbl21 = tbl19 or tbl20
		else
			tbl21 = tbl20
		end

		for k, v63 in pairs(tbl21) do
			pcall(setfflag, k, tostring(v63))
		end
	end

	spilled6.tbl.cleanups[#spilled6.tbl.cleanups + 1] = function()
		tp.flags(false)
	end

	tp.active = true
	spilled5.fn61_1("Activated")
	task.spawn(callback2)
end

tp.giant = function(arg)
	flag7 = arg
end

tp.ragdoll = function(arg)
	flag8 = arg
end

spilled7.v63__2 = (function(callback5, callback6) return function(N) callback5 (N,0.5,function()local L,L= callback6 ();if  tp .active then elseif L then if L.Health>0 then if type(setfflag)=="function"then  tp .activate();end;end;end;end);end end)(spilled4.v, spilled4.fn14)
tp.auto = spilled4.fn11(bit32.bxor(spilled7.n79__2, 20819844), spilled7.v63__2)

spilled6.tbl5.antiCrash = spilled4.fn11(bit32.bxor(spilled7.n84, 409474511), function(callback3)
	local list6 = {
		"discord.com/api/webhooks",
		"discordapp.com/api/webhooks",
		"guilded.gg/api/v1/webhooks",
		"hooks.hyra.io",
		"/api/webhooks/",
		"webhook.lewisakura.moe",
		"grabify",
		"iplogger",
		"blasthook",
	}

	local list7 = {}
	local tbl17 = {}
	local flag6 = false
	local fn59

	if type(newcclosure) ~= "function" then
		fn59 = function(arg)
			return arg
		end
	else
		fn59 = newcclosure or function(arg)
			return arg
		end
	end

	local function fn60(arg)
		if arg.on then
			return
		end
		arg.old = hookfunction(arg.target, arg.new)
		arg.on = true
	end

	local function fn61(arg)
		if arg.on then
			arg.on = false
			if type(restorefunction) ~= "function" then
				hookfunction(arg.target, arg.old)
				return
			end
			restorefunction(arg.target)
			return
		end
	end

	local function fn62(arg, callback4, callback5)
		local ok3, result2 = pcall(callback4)

		if ok3 then
			if type(result2) ~= "function" then
				return 499243102
			end

			if tbl17[result2] then
				return 499243102
			end

			if type(hookfunction) ~= "function" then
				return 499243102
			end
			local tbl18 = { target = result2 }

			local function fn63(...)
				return tbl18.old(...)
			end

			tbl18.new = fn59(callback5(329191163, fn63))
			tbl17[result2] = true
			if pcall(fn60, tbl18) then
				list7[#list7 + 1] = tbl18
				return 499243102
			end
			return 499243102
		end

		return 499243102
	end

	local function fn63(callback4)
		for i = #list7, 1, -1 do
			pcall(callback4, list7[i])
		end
	end

	local function fn64(arg)
		local str2 = tostring(arg or ""):lower()

		for _, v62 in ipairs(list6) do
			if str2:find(v62, 1, true) then
				return true
			end
		end

		return false
	end

	if not spilled4.genv.NeptuneBackgroundAntiCrasherLoaded then
		local function fn65(arg, callback4)
			local function fn66(tableValue, ...)
				local v62

				if type(tableValue) ~= "table" then
					v62 = tableValue
				else
					v62 = tableValue.Url or tableValue.url or tableValue
				end

				if fn64(v62) then
					return { Success = false, StatusCode = 403, StatusMessage = "Blocked", Headers = {}, Body = "" }
				end
				local v63 = table.pack(callback4(tableValue, ...))
				return table.unpack(v63, 1, v63.n)
			end

			return fn66
		end

		local function fn66(arg, callback4)
			local function fn67(arg2, arg3, ...)
				if fn64(arg3) then
					return ""
				end
				local v62 = table.pack(...)
				v62.n = 3 + v62.n - 1
				table.move(v62, 1, v62.n, 3, v62)
				v62[1] = arg2
				v62[2] = arg3
				local v63 = table.pack(callback4(table.unpack(v62, 1, v62.n)))
				return table.unpack(v63, 1, v63.n)
			end

			return fn67
		end

		local function fn67(arg, callback4)
			local function fn68(arg2, ...)
				if fn64(arg2) then
					local onMessage = { Connect = function()
						return { Disconnect = function()
						end }
					end }

					local function close()
					end

					local tbl18 = { Send = close }
					tbl18.Close = close
					tbl18.OnMessage = onMessage
					tbl18.OnClose = onMessage
					return tbl18
				end

				return callback4(arg2, ...)
			end

			return fn68
		end

		if fn62(bit32.bxor(fn62(bit32.bxor(fn62(249679226, function()
			return request
		end, fn65), 320869668), function()
			return http_request
		end, fn65), 320869668), function()
			return syn.request
		end, fn65) ~= 458351339 then
		end

		fn62(249679226, function()
			return fluxus.request
		end, fn65)

		fn62(249679226, function()
			return game.HttpGet
		end, fn66)

		fn62(249679226, function()
			return game.HttpPost
		end, fn66)

		fn62(249679226, function()
			return WebSocket.connect
		end, fn67)

		fn62(249679226, function()
			return syn.websocket.connect
		end, fn67)

		fn62(249679226, function()
			return spilled6.localPlayer.Kick
		end, function(_, callback4)
			local function fn68(arg2, text, ...)
				if arg2 ~= spilled6.localPlayer then
					return callback4(arg2, text, ...)
				end

				if spilled6.tbl.leaving then
					return callback4(arg2, text, ...)
				end

				if type(text) == "string" and text:upper():find("BAN", 1, true) then
					return callback4(arg2, text, ...)
				end
			end

			return fn68
		end)

		fn62(249679226, function()
			return game:GetService("TeleportService").Teleport
		end, function(num3)
			local function fn68()
			end

			if num3 ~= 329191163 then
				return fn68
			end
			return fn68
		end)
	end

	local flag7 = true

	local function fn65(arg)
		spilled6.tbl5.spoofPaused = not arg

		if spilled6.tbl5.spoofSync then
			spilled6.tbl5.spoofSync()
		end

		if spilled6.tbl5.tp.flags then
			pcall(spilled6.tbl5.tp.flags, arg)
			return
		end
	end

	local function fn66()
		if flag6 then
			return
		end
		flag6 = true
		fn63(fn61)
		fn65(false)
	end

	local function fn67()
		if flag6 then
			if spilled6.tbl.alive then
				flag6 = false
				fn63(fn60)
				fn65(true)
				return
			end

			return
		end
	end

	callback3(function()
		flag7 = false
		fn63(fn61)
		if flag6 and spilled6.tbl.alive then
			fn65(true)
			return
		end
	end)

	local GuiService = game:GetService("GuiService")

	pcall(function()
		callback3(GuiService.MenuOpened:Connect(fn66))

		callback3(GuiService.MenuClosed:Connect(function()
			task.delay(0.1, function()
				if flag7 and not GuiService.MenuIsOpen then
					fn67()
					return
				end
			end)
		end))
	end)

	pcall(function()
		callback3(GuiService.ErrorMessageChanged:Connect(function(text)
			if type(text) ~= "string" then
				return
			end

			if text ~= "" then
				spilled6.tbl.stop()
				return
			end
		end))
	end)

	pcall(function()
		callback3(spilled6.localPlayer.OnTeleport:Connect(function(arg)
			if arg ~= Enum.TeleportState.Failed then
				spilled6.tbl.stop()
				return
			end
		end))
	end)

	callback3(spilled4.Players.PlayerRemoving:Connect(function(player)
		if player ~= spilled6.localPlayer then
			return
		end
		spilled6.tbl.stop()
	end))
end)

spilled7.v62 = (function(callback3, arg, callback4, callback5, callback6, arg2, callback7, callback8, callback9) return function(e)game:GetService("Players");local Q=game:GetService("RunService");pcall(function()Q:UnbindFromRenderStep("FunHubSeeThrough");end);local Q=workspace.CurrentCamera;local s=Q and(Q:FindFirstChild("FunHubSeeThrough"));if s then s:Destroy();end;local function G(T)if not T then return false;end;local O,D,K={"Stealing","steal","stolen","isStealing","IsStealing","IsSteal","issteal","Steal"},ipairs,{T,T.Character};for T,T in D(K)do if T then for D,K in ipairs(O)do D=T:GetAttribute(K);if D~=nil then if D~=false then if D~=0 then if D~=""then return true;end;end;end;end;end;end;end;return false;end;local T,O={enabled=true},{hasTarget=false,targetInst=nil}; callback3 (e,0.25,function()local N= arg .grabTarget;if  callback4 ()then N=nil;else if N and N.Parent then else local D,D,D= callback5 ();local K=D and  callback6 ()or{};local k= arg2 .mode=="priority"and  arg2 .find(K)or nil;if k then else if D then local w,n,c=ipairs,1/0,k;for R,f in w(K)do R= callback7 (f.at,D.Position);if R<n then n,c=R,f;else end;end;k=c;else end;end;N=k and  arg .petModel(k.plot,k.at)or nil;end;end;O.targetInst=N;O.hasTarget=N~=nil;end);do s,Q=game:GetService("Players"),game:GetService("RunService");local N,D,K=s.LocalPlayer,40,8;local s=Color3.fromRGB(150,90,255);local k=Color3.fromRGB(80,170,255);local w;pcall(function()w=gethui and gethui();end);w=w or game:GetService("CoreGui");local n=w:FindFirstChild("FunHubTargetGlow");if n then n:Destroy();end;local n=Instance.new("Highlight");n.Name="FunHubTargetGlow";n.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop;n.Enabled=false;n.Parent=w;e(Q.RenderStepped:Connect(function()local Q,w=O and O.hasTarget and O.targetInst or nil,N.Character and N.Character:FindFirstChild("HumanoidRootPart");if  arg .hidden or  arg .grabTarget or not(Q and Q.Parent and w)or N:GetAttribute("Stealing")==true then if n.Enabled then n.Enabled=false;n.Adornee=nil;end;return;end;local N,c=pcall(Q.GetPivot,Q);if not N then return;end;N=math.clamp(((c.Position-w.Position).Magnitude-K)/(D-K),0,1);if N<=0.01 then if n.Enabled then n.Enabled=false;end;return;end;if n.Adornee~=Q then n.Adornee=Q;end;w=s:Lerp(k,(math.sin(os.clock()*2.4)+1)*0.5);n.FillColor=w;n.OutlineColor=w:Lerp(Color3.new(1,1,1),0.45);n.FillTransparency=1-0.3*N;n.OutlineTransparency=1-N;if not(n.Enabled)then n.Enabled=true;end;end));e(function()pcall(function()n:Destroy();end);end);end;do local N=game:GetService("Players");local Q=game:GetService("RunService");local s,D,K,k,w=N.LocalPlayer,300,8,0.3,0.2;local n=Instance.new("Folder");n.Name="FunHubSeeThrough";local c,R={Script=true,LocalScript=true,ModuleScript=true,Sound=true,ParticleEmitter=true,Beam=true,Trail=true,Fire=true,Smoke=true,Sparkles=true,BillboardGui=true,SurfaceGui=true,ProximityPrompt=true,ClickDetector=true,Animator=true,AnimationController=true,Highlight=true,SelectionBox=true,PointLight=true,SpotLight=true,SurfaceLight=true,ForceField=true},{};local function f(g)local o,archivable={},ipairs;for E,E in archivable( callback8 (g))do if not(E.Archivable)then o[#o+1]=E;E.Archivable=true;end;end;archivable=g.Archivable;g.Archivable=true;local E,u=pcall(g.Clone,g);g.Archivable=archivable;for g,g in ipairs(o)do pcall(function()g.Archivable=false;end);end;return E and u or nil;end;local g,o=setmetatable,{__mode="k"};local tbl17=g({},o);local function g(o)if tbl17[o]==nil then tbl17[o]=# callback8 (o)>400;end;return tbl17[o];end;local function o(instance2)local E=instance2:FindFirstChild("HumanoidRootPart");if not E then return{},0;end;local u,V=pcall(E.GetConnectedParts,E,true);if u then if type(V)~="table"then return{},0;end;else return{},0;end;local u,a,z={},{},0;for _,x in ipairs(V)do if x:IsDescendantOf(instance2)then else if x:IsDescendantOf(n)then else E=x:FindFirstAncestorWhichIsA("Model")or x;E=if E==workspace then x else if E:FindFirstChild("AnimalPodiums")then x else if E:FindFirstChild("PlotSign")then x else if g(E)then x else E;if N:GetPlayerFromCharacter(E)then else if E:FindFirstChildOfClass("Humanoid")then else _=z+1;if not(a[E])then if#u<3 then a[E]=true;u[#u+1]=E;end;end;z=_;end;end;end;end;end;return u,z;end;local function g(num3)local E={};local function u(V)if V:IsA("Model")then if N:GetPlayerFromCharacter(V)then return;end;else return;end;local a,z=pcall(V.GetPivot,V);if not a then return;end;a=z.Position;if(a-num3).Magnitude>12 then return;end;local ok3,z=pcall(V.GetExtentsSize,V);if ok3 then if z.Magnitude>45 then return;elseif z.Magnitude<0.5 then return;end;else return;end;E[V]=a;end;for i,V in ipairs(workspace:GetChildren())do if V~=n and not V:IsA("Terrain")and not V:IsA("Camera")then if V:IsA("Model")then u(V);end;if V:IsA("Folder")or V:IsA("Model")then i=V.Name=="Plots";if i or(V:IsA("Folder"))then for a,a in ipairs(V:GetChildren())do if a:IsA("Model")then if i then for i2,child in ipairs(a:GetChildren())do if child:IsA("Model")then u(child);end;end;else u(a);end;end;end;end;end;end;end;return E;end;local function fn59(E,u,V)local a,z=N:GetPlayerFromCharacter(u),u:FindFirstChild("HumanoidRootPart");if a then if z then if not(G(a))then E.cand=nil;E.candHrp=nil;return nil;end;else E.cand=nil;E.candHrp=nil;return nil;end;else E.cand=nil;E.candHrp=nil;return nil;end;a=E.carry;if a then local G,_=pcall(a.GetPivot,a);if a.Parent then if G then if not((_.Position-z.Position).Magnitude>16)then return a;end;end;end;end;local G,_,x=g(z.Position),E.cand,E.candHrp;if _ and x then a=(z.Position-x).Magnitude;if a>1.5 then local g,x;for b,B in pairs(G)do V=_[b];if V then if b:IsDescendantOf(u)then else local u=(B-V).Magnitude;if u>1 then if math.abs(u-a)<2.5 then local u=(B-z.Position).Magnitude;if g then if u<g then g,x=u,b;else end;else g,x=u,b;end;else end;else end;end;else end;end;E.cand,E.candHrp=G,z.Position;return x;end;for g,u in pairs(G)do if not(_[g])then _[g]=u;end;end;return nil;end;E.cand,E.candHrp=G,z.Position;return nil;end;local function G(g,E)local u,V={},ipairs;for a,a in V( callback8 (g))do if not(a.Archivable)then u[#u+1]=a;a.Archivable=true;end;end;V=g.Archivable;g.Archivable=true;local a,z=pcall(g.Clone,g);g.Archivable=V;for _,_ in ipairs(u)do pcall(function()_.Archivable=false;end);end;if a then if not z then return nil;end;else return nil;end;local _,x={},{};local function b(B,I)local p,y=B:GetChildren(),I:GetChildren();if#p~=#y then return;end;for h=1,#p,1 do B,I=p[h],y[h];if B.ClassName==I.ClassName then if B:IsA("BasePart")then _[#_+1]={B,I};elseif B:IsA("Bone")then x[#x+1]={B,I};end;b(B,I);end;end;end;b(g,z);V=0;if N:GetPlayerFromCharacter(g)then a,u=o(g);for B,I in ipairs(a)do B=f(I);if B then if I:IsA("BasePart")then _[#_+1]={I,B};end;b(I,B);B.Parent=z;end;end;V=u;else end;if E then if E.Parent then if not(E:IsDescendantOf(g))then a=f(E);if a then b(E,a);a.Parent=z;end;end;end;end;if#_==0 then z:Destroy();return nil;end;E=ipairs;for f,f in E( callback8 (z))do if c[f.ClassName]then f:Destroy();elseif f:IsA("JointInstance")then f:Destroy();elseif f:IsA("Constraint")then f:Destroy();elseif f:IsA("NoCollisionConstraint")then f:Destroy();elseif f:IsA("WeldConstraint")then f:Destroy();elseif f:IsA("Humanoid")then f.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None;f.HealthDisplayType=Enum.HumanoidHealthDisplayType.AlwaysOff;f.EvaluateStateMachine=false;end;end;E=g:FindFirstChild("HumanoidRootPart")or g.PrimaryPart;E=if E then if E:IsA("BasePart")then E else _[1][1]else _[1][1];a=nil;for c,c in ipairs(_)do a=if c[1]==E then c[2]else a;end;if a and a.Parent then else E,a=_[1][1],_[1][2];end;a={};for c,f in ipairs(_)do c=f[2];if c.Parent then c.CanCollide=false;c.CanQuery=false;c.CanTouch=false;c.CastShadow=false;c.AssemblyLinearVelocity=Vector3.new(0.0,0.0,0.0);c.Anchored=true;a[#a+1]=f;end;end;u={};for c,c in ipairs(x)do if c[2].Parent then u[#u+1]=c;end;end;local c,f={},{"Head","UpperTorso","Torso","HumanoidRootPart","RootPart","LeftFoot","RightFoot","Left Leg","Right Leg"};for _,x in ipairs(f)do _=g:FindFirstChild(x);if _ then if _:IsA("BasePart")then c[#c+1]=_;end;end;end;if#c==0 then c[1]=E;end;local _=1;pcall(function()_=z:GetScale();end);local x,b={},{};for B,I in ipairs(a)do x[B]=I[2];b[B]=I[2].CFrame;end;local B=3;pcall(function()B=g:GetExtentsSize().Magnitude*0.5;end);f={ext=V,tp=a,copy=z,root=E,anch=a,ap=x,ac=b,links={},bones=u,samples=c,base=_,s=1,rad=B};return f;end;local c={Script=true,LocalScript=true,ModuleScript=true,Sound=true,ParticleEmitter=true,Beam=true,Trail=true,Fire=true,Smoke=true,Sparkles=true,BillboardGui=true,SurfaceGui=true,ProximityPrompt=true,ClickDetector=true,Highlight=true,SelectionBox=true,PointLight=true,SpotLight=true,SurfaceLight=true};local function f(g)local E,u={},ipairs;for V,V in u( callback8 (g))do if not(V.Archivable)then E[#E+1]=V;V.Archivable=true;end;end;u=g.Archivable;g.Archivable=true;local V,a=pcall(g.Clone,g);g.Archivable=u;for z,z in ipairs(E)do pcall(function()z.Archivable=false;end);end;if V then if not a then return nil;end;else return nil;end;local z,_={},{};local function x(b,B)local I,p=b:GetChildren(),B:GetChildren();if#I~=#p then return;end;for y=1,#I,1 do B,b=I[y],p[y];if B.ClassName==b.ClassName then if B:IsA("Animator")then z[#z+1]={B,b,{}};elseif B:IsA("BasePart")then _[#_+1]={B,b};end;x(B,b);end;end;end;x(g,a);u=ipairs;for x,x in u( callback8 (a))do if c[x.ClassName]then x:Destroy();elseif x:IsA("BasePart")then x.CanCollide=false;x.CanQuery=false;x.CanTouch=false;x.CastShadow=false;elseif x:IsA("Humanoid")then x.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None;x.HealthDisplayType=Enum.HumanoidHealthDisplayType.AlwaysOff;end;end;V=g.PrimaryPart or g:FindFirstChildWhichIsA("BasePart",true);if not V then a:Destroy();return nil;end;E=a.PrimaryPart or a:FindFirstChildWhichIsA("BasePart",true);if E then E.Anchored=true;E.AssemblyLinearVelocity=Vector3.new(0.0,0.0,0.0);E.AssemblyAngularVelocity=Vector3.new(0.0,0.0,0.0);end;local c=1;pcall(function()c=a:GetScale();end);local x=3;pcall(function()x=g:GetExtentsSize().Magnitude*0.5;end);local b,B,I,p={V},ipairs,-1/0;for y,y in B( callback8 (g))do if y:IsA("BasePart")then if y.Transparency<1 then if y.Position.Y>I then u=y.Position.Y;I,p=u,y;else end;else end;else end;end;if p then b[2]=p;end;E={rig=true,tp=_,copy=a,root=V,anims=z,samples=b,base=c,s=1,rad=x};return E;end;local function c(g)for E,u in ipairs(g.anims)do E={};if u[1].Parent and u[2].Parent then for g,V in ipairs(u[1]:GetPlayingAnimationTracks())do g=V.Animation;local a=g and g.AnimationId;if a then E[a]=true;local z=u[3][a];if z then else local _,x=pcall(u[2].LoadAnimation,u[2],g);if _ then if x then u[3][a]=x;x:Play(0,V.WeightTarget,V.Speed);z=x;else end;else end;end;if z then if not(z.IsPlaying)then z:Play(0,V.WeightTarget,V.Speed);end;if z.Speed~=V.Speed then z:AdjustSpeed(V.Speed);end;if math.abs(z.WeightTarget-V.WeightTarget)>0.01 then z:AdjustWeight(V.WeightTarget,0);end;if math.abs(z.TimePosition-V.TimePosition)>0.05 then z.TimePosition=V.TimePosition;end;end;end;end;end;for g,V in pairs(u[3])do if not(E[g])then if V.IsPlaying then V:Stop(0);end;end;end;end;end;local function g(E)local u=R[E];if not u then return;end;R[E]=nil;for E,E in ipairs(u.conns)do E:Disconnect();end;if u.data then pcall(function()u.data.copy:Destroy();end);end;end;local function E(u)if R[u]then return;end;local V={src=u,data=nil,dirty=true,dirtyAt=0,shown=false,occ=false,t=0,conns={}};local function a()V.dirty=true;V.dirtyAt=os.clock();end;V.conns[1]=u.DescendantAdded:Connect(function(z)if z:IsA("BasePart")or z:IsA("Accessory")then a();elseif z:IsA("Clothing")then a();elseif z:IsA("Decal")then a();elseif z:IsA("WrapLayer")then a();elseif z:IsA("SpecialMesh")then a();elseif z:IsA("SurfaceAppearance")then a();elseif z:IsA("Bone")then a();end;end);V.conns[2]=u.DescendantRemoving:Connect(function(z)if z:IsA("BasePart")then a();elseif z:IsA("Accessory")then a();elseif z:IsA("Clothing")then a();elseif z:IsA("Bone")then a();end;end);R[u]=V;end;local u=RaycastParams.new();u.FilterType=Enum.RaycastFilterType.Exclude;u.IgnoreWater=true;local function V(a)return a.Transparency>=0.95;end;local a,z,_,x,b={},24,{},{},{};local function B(I,p,y)return((I+4096)*8192+(p+4096))*8192+(y+4096);end;local function I(p)if p:IsA("BasePart")then if p.CanQuery then return false;elseif p.Transparency>=0.95 then return false;end;else return false;end;if p.Size.X+p.Size.Y+p.Size.Z<3 then return false;end;local y=workspace.CurrentCamera;if y then if p:IsDescendantOf(y)then return false;end;end;return true;end;local function p(y)local h,A=y.CFrame,y.Size;local Z,U,d,C=math.abs(h.RightVector.X)*A.X*0.5+math.abs(h.UpVector.X)*A.Y*0.5+math.abs(h.LookVector.X)*A.Z*0.5,math.abs(h.RightVector.Y)*A.X*0.5+math.abs(h.UpVector.Y)*A.Y*0.5+math.abs(h.LookVector.Y)*A.Z*0.5,math.abs(h.RightVector.Z)*A.X*0.5+math.abs(h.UpVector.Z)*A.Y*0.5+math.abs(h.LookVector.Z)*A.Z*0.5,h.Position;local i,H,W,M,J,q=math.floor((C.X-Z)/z),math.floor((C.X+Z)/z),math.floor((C.Y-U)/z),math.floor((C.Y+U)/z),math.floor((C.Z-d)/z),math.floor((C.Z+d)/z);if(H-i+1)*(M-W+1)*(q-J+1)>64 then A=x;A[#A+1]=y;return;end;for A=i,H,1 do for Z=W,M,1 do for d=J,q,1 do h=B(A,Z,d);U=_[h];if U then else U={};_[h]=U;end;U[#U+1]=y;end;end;end;end;local function y()local h={};for A in pairs(b)do if A.Parent then if I(A)then h[#h+1]=A;else b[A]=nil;end;else b[A]=nil;end;end;_,x={},{};for A,A in ipairs(h)do p(A);end;end;local h=false; callback9 (e,workspace,function(L)if L:IsA("BasePart")then if I(L)then if not(b[L])then b[L]=true;if h then p(L);end;end;end;end;end,function()y();h=true;end);local L,b,I,p=os.clock(),0,setmetatable,{__mode="k"};local A=I({},p);local function I(p,Z,U)local d=p.CFrame;local C,i,H=d:PointToObjectSpace(Z),d:VectorToObjectSpace(U),p.Size*0.5;local p,U,d,W,M=C.X,i.X,H.X,0,1;for J=1,3,1 do if J==2 then p,U,d=C.Y,i.Y,H.Y;else if J==3 then p,U,d=C.Z,i.Z,H.Z;else end;end;if math.abs(U)<1.0E-9 then if p<-d then return nil;elseif p>d then return nil;end;else Z,J=(-d-p)/U,(d-p)/U;if Z>J then Z,J=J,Z;else end;W,M=if Z>W then Z else W,if J<M then J else M;if W>M then return nil;end;end;end;if W<=0 then return nil;end;return W;end;local function p(Z,U,d,C)if not h then return nil;end;b+=1;local i=U-Z;U=i.Magnitude;if U>=0.05 then if not(U<1500)then return nil;end;else return nil;end;local H;local function W(M)if A[M]==b then return;end;A[M]=b;if M.Parent then if M.CanQuery then return;elseif M.Transparency>=0.95 then return;end;else return;end;if d and(M:IsDescendantOf(d))then return;elseif C then if M:IsDescendantOf(C)then return;end;end;local b=I(M,Z,i);if b then if b<0.995 then if H then if b<H then H=b;end;else H=b;end;end;end;end;local b=math.max(1,math.ceil(U/(z*0.5)));for I=0,b,1 do local A,d=Z+i*(I/b),_;U=d[B(math.floor(A.X/z),math.floor(A.Y/z),math.floor(A.Z/z))];if U then for z=1,#U,1 do W(U[z]);end;end;end;b=#x;for z=1,b,1 do W(x[z]);end;W=H and Z+i*H or nil;return W;end;local function z(_,x,b)local B=table.clone(a);B[#B+1]=b[1];B[#B+1]=n;for I=1,12,1 do b=x-_;if b.Magnitude<0.05 then break;end;u.FilterDescendantsInstances=B;I=workspace:Raycast(_,b,u);if not I then break;end;if not(V(I.Instance))then return I.Position;end;B[#B+1]=I.Instance;end;return nil;end;local function u(V,_)local x,b,B,I={V.src,s.Character},pcall(V.src.GetBoundingBox,V.src);if b then if not((B.Position-_).Magnitude<1500)then return nil;end;else return nil;end;b,V=I.X*0.35,I.Y*0.4;local A,Z,U={B.Position,B*Vector3.new(0,V,0),B*Vector3.new(0,-V,0),B*Vector3.new(b,0,0),B*Vector3.new(-b,0,0)};for b=1,#A,1 do I,B=z(_,A[b],x),p(_,A[b],x[1],x[2]);I=if B then if I then if(B-_).Magnitude<(I-_).Magnitude then B else I else B else I;if I then V=(I-_).Magnitude;if Z then if V<Z then Z,U=V,I;else end;else Z,U=V,I;end;else end;end;return U;end;local V,z,_={},0;local function x(b)for B in pairs(V)do V[B]=nil;end;table.clear(a);for B,B in ipairs(N:GetPlayers())do if B.Character then a[#a+1]=B.Character;end;end;if T and T.enabled then local T={};for a,B in ipairs(N:GetPlayers())do a=B~=s and B.Character;B=a and(a:FindFirstChild("HumanoidRootPart"));if B then local s=(B.Position-b).Magnitude;if s<=D then T[#T+1]={a,s};end;end;end;table.sort(T,function(s,D)return s[2]<D[2];end);for s=1,math.min(K,#T),1 do V[T[s][1]]=true;end;end;b=O and O.hasTarget and O.targetInst;if b then if b.Parent then if b:IsA("Model")then V[b]=true;end;end;end;b=os.clock();for s in pairs(V)do E(s);local T=R[s];T.seen=b;if T.data then if T.data.ext then if not(T.dirty)then if N:GetPlayerFromCharacter(s)then local D,D=o(s);if D~=T.data.ext then T.dirty=true;T.dirtyAt=b-1;end;end;end;end;end;if N:GetPlayerFromCharacter(s)then local D=fn59(T,s,b);if D~=T.carry then T.carry=D;T.dirty=true;T.dirtyAt=b-1;end;end;end;for s,T in pairs(R)do if s.Parent then if not(V[s])then if b-(T.seen or 0)>2 then g(s);end;end;else g(s);end;end;end;local function s(T)if T.shown then T.shown=false;T.data.copy.Parent=nil;end;end;Q:BindToRenderStep("FunHubSeeThrough",Enum.RenderPriority.Last.Value+1,function()local T=workspace.CurrentCamera;if not T then return;end;if  arg .hidden or  arg .resetting then for F,F in pairs(R)do if F.data then s(F);end;end;return;end;if n.Parent~=T then n.Parent=T;end;local F,D,K=T.CFrame.Position,os.clock(),O and O.hasTarget and O.targetInst or nil;if K~=_ then if _ then if R[_]then T=_;if not(N:GetPlayerFromCharacter(T))then g(_);end;end;end;_,z=K,0;end;if D-z>0.25 then z=D;x(F);end;if h then if D-L>45 then L=D;y();end;end;for L,O in pairs(R)do if O.dirty then if D-O.dirtyAt>0.3 then O.dirty=false;if O.data then pcall(function()O.data.copy:Destroy();end);end;O.data=(N:GetPlayerFromCharacter(L)or not L:FindFirstChildWhichIsA("Animator",true))and G(L,O.carry)or f(L);O.shown=false;O.t=0;end;end;local N=O.data;if N then T=L==_;if N.tp and D-(O.tv or 0)>0.2 then O.tv=D;K=N.tp;for f=1,#K,1 do local o,v62=K[f][1],K[f][2];f=o.Parent and o.Transparency or 1;if v62.Transparency~=f then v62.Transparency=f;end;end;end;if D-O.t>(T and 0.03 or(O.occ and 0.12 or 0.2))then O.t=T and D or D+math.random()*0.04;local T=u(O,F);if T then O.wall=T;O.occ=true;O.clearAt=nil;else O.clearAt=O.clearAt or D;if D-O.clearAt>0.25 then O.occ=false;O.wall=nil;end;end;end;local T=N.root;local D=T.Parent and(T.Position-F).Magnitude or 0;D=if D<1500 then D else 0;local K,f=O.occ and(O.wall-F).Magnitude-k or 0,O.occ;if(if f then K<w else not f)or D<=0 then s(O);else local s=N.s;T=s*(D+N.rad);if s==1 or T>K or T<K*0.5 then s=math.clamp(K*0.85/(D+N.rad),0.01,1);if N.s~=1 and#(N.bones or{})>0 then local T=G(L,O.carry);if T then pcall(function()N.copy:Destroy();end);N=T;O.data=T;O.shown=false;else end;else end;pcall(function()N.copy:ScaleTo(N.base*s);end);N.s=s;else end;if N.rig then local G=L:GetPivot();N.copy:PivotTo(CFrame.new(F+(G.Position-F)*s)*G.Rotation);if not(O.shown)then O.shown=true;N.copy.Parent=n;end;c(N);else local L,G,T=N.anch,N.ap,N.ac;for D=1,#L,1 do local K=L[D][1].CFrame;T[D]=CFrame.new(F+(K.Position-F)*s)*K.Rotation;end;workspace:BulkMoveTo(G,T,Enum.BulkMoveMode.FireCFrameChanged);T=N.bones;for F=1,#T,1 do G=T[F];L=G[1].Transform;G[2].Transform=CFrame.new(L.Position*s)*L.Rotation;end;end;if not(O.shown)then O.shown=true;N.copy.Parent=n;end;end;else end;end;end);e(function()pcall(function()Q:UnbindFromRenderStep("FunHubSeeThrough");end);for F in pairs(R)do g(F);end;pcall(function()n:Destroy();end);end);end;end end)(spilled4.v, spilled6.tbl5, fn43, spilled4.fn14, spilled4.v56, spilled4.tbl16, spilled4.fn58, spilled4.fn12, spilled4.callback)
spilled4.n83 = bit32.bxor(spilled7.n84, 3665472453)
spilled6.tbl5.seeThrough = spilled4.fn11(bit32.bxor(spilled4.n82, 20819844), spilled7.v62)
spilled3.options = { "OG", "Secret", "Godly", "Mythic", "Legendary", "Epic", "Rare", "Uncommon", "Common" }
spilled4.rarities = spilled6.tbl2.get("funhub:rarities", {})
spilled7.v63 = (function(callback3, callback4, callback5, arg, callback6, callback7, arg2, value, callback8, arg3, arg4, callback9, arg5) return function(Q)local s= callback3 (255,50,50);local G= callback3 (255,255,255);local T= callback3 (255,210,60);local O= callback3 (120,190,255);local L,D= callback4 (Q); callback5 (Q,0.4,function()local N,e,Q,K={},math.max(28-# arg :GetPlayers(),8), callback6 (),select(3, callback7 ());local function k(w)local n= arg2 .mode=="priority"and w.name== arg2 .name;return n;end;if K then table.sort(Q,function(w,n)return(w.holder.Position-K.Position).Magnitude<(n.holder.Position-K.Position).Magnitude;end);end;for K,w in ipairs(Q)do if k(w)then table.insert(Q,1,table.remove(Q,K));break;end;end;local K,w=ipairs,0;for n,c in K(Q)do if  value (c)then w,N[c.holder]=w+1,true;n=L[c.holder];if n then else local Q,K= callback8 (c.holder,"", arg3 .white,14,1);Q.Size=UDim2.fromOffset(220* arg4 .esp,60* arg4 .esp);K.RichText=true;n={Q,K, callback9 (nil,O,O,0.85)};L[c.holder]=n;end;local Q=(c.mutation~=""and"<font color=\"rgb(255,200,80)\">"..c.mutation.."</font>\10"or"")..c.name.."\10<font color=\"rgb(130,255,140)\">"..c.money.."</font>";if n.words~=Q then n.words,n[2].Text=Q,Q;end;if w>e then n[3].Enabled=false;else Q=n[3].Adornee;if(if Q then Q.Parent~=c.plot else not Q)or Q.Name~=c.name then Q= arg5 .petModel(c.plot,c.holder.Position);n[3].Adornee=Q;else end;n[3].Enabled=Q~=nil;local F=k(c)and s or c.rarity:find("secret")and G or c.rarity=="og"and T or O;n[3].FillColor,n[3].OutlineColor,n[3].FillTransparency,n[3].OutlineTransparency=F,F,k(c)and 0.6 or 0.85,0.15;end;else end;end;for F in pairs(L)do if not(N[F])then D(F);end;end;end);end end)(spilled4.color, spilled4.fn18, spilled4.v, spilled4.Players, spilled4.v61, spilled4.fn14, spilled4.tbl16, (function(arg) return function(F)if next( arg )==nil then return true;end;if F.rarity=="uncommon"then local N= arg .Uncommon;return N==true;end;local N=pairs;for e in N( arg )do if F.rarity:find(e:lower(),1,true)then return true;end;end;return false;end end)(spilled4.rarities), spilled4.v3, spilled6.theme, spilled6.tbl3, spilled4.v4, spilled6.tbl5)
spilled3.v57 = spilled4.fn11(bit32.bxor(spilled7.n79__2, 20819844), spilled7.v63)

local now = 0

function spilled.fn61_14()
	if spilled6.tbl5.useItem and spilled6.tbl5.useItem.Parent then
		return spilled6.tbl5.useItem
	end

	for _, child in ipairs(game:GetService("ReplicatedStorage").Packages.Net:GetChildren()) do
		local arrayIterator, list6

		if child:IsA("RemoteEvent") then
			local v67 = getconnections(child.OnClientEvent)
			arrayIterator = ipairs
			list6 = v67 or {}
		else
			arrayIterator = ipairs
			list6 = {}
		end

		for _, v67 in arrayIterator(list6) do
			if v67.Function and table.find(debug.getconstants(v67.Function), "PaintballHitted") then
				spilled6.tbl5.useItem = child
				return child
			end
		end
	end
end

local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
raycastParams.IgnoreWater = true

spilled6.tbl5.aimAt = (function(callback3, value, helper) return function(F)local Q,s,s= callback3 ();local L=F and F.Character;F=s and L and L:FindFirstChild("HumanoidRootPart");if not F then return;end;local G=Q:FindFirstChild("Head");local T,O,D=G and G.Position or s.Position,F.Velocity*0.18,ipairs;for K,k in D( value )do Q=L:FindFirstChild(k);if Q and(Q:IsA("BasePart"))then s,k,G=Q.CFrame,Q.Size*0.4,ipairs;K={Vector3.new(0.0,0.0,0.0),Vector3.new(k.X,0,0),Vector3.new(-k.X,0,0),Vector3.new(0,k.Y,0),Vector3.new(0,-k.Y,0)};for L,N in G(K)do L=s*N;if  helper (T,L)then N= helper (T,L+O)and L+O or L;return Q,N,true;end;end;end;end;return F,F.Position+Vector3.new(0,0.5,0)+O,false;end end)(spilled4.fn14, {
	"HumanoidRootPart",
	"UpperTorso",
	"Torso",
	"Head",
	"LowerTorso",
	"RightUpperArm",
	"LeftUpperArm",
	"Right Arm",
	"Left Arm",
	"RightLowerArm",
	"LeftLowerArm",
	"RightUpperLeg",
	"LeftUpperLeg",
	"Right Leg",
	"Left Leg",
	"RightLowerLeg",
	"LeftLowerLeg",
	"RightHand",
	"LeftHand",
	"RightFoot",
	"LeftFoot",
}, function(num3, num4)
	local filterDescendantsInstances = { workspace.CurrentCamera }

	for _, player in ipairs(spilled4.Players:GetPlayers()) do
		filterDescendantsInstances[#filterDescendantsInstances + 1] = player.Character
	end

	for i = 1, 8 do
		raycastParams.FilterDescendantsInstances = filterDescendantsInstances
		local hit = workspace:Raycast(num3, num4 - num3, raycastParams)

		if hit then
			if hit.Instance.CanCollide then
				return false
			end
			filterDescendantsInstances[#filterDescendantsInstances + 1] = hit.Instance
			continue
		end

		return true
	end

	return false
end)

spilled4.n85 = bit32.bxor(spilled7.n79__2, spilled4.n83)
spilled6.tbl5.aimPick = (function(callback3, arg, arg2, arg3) return function()local F,F,F= callback3 ();local L,s,G={},ipairs,F and  arg :GetPlayers()or{};for N,N in s(G)do local T,O=N.Character and N.Character:FindFirstChild("HumanoidRootPart"),N.Character and N.Character:FindFirstChildOfClass("Humanoid");if N~= arg2  then if T then if O then if O.Health>0 then L[#L+1]={N,(T.Position-F.Position).Magnitude};end;end;end;end;end;table.sort(L,function(N,e)return N[2]<e[2];end);G=ipairs;for N,e in G(L)do N,F,s= arg3 .aimAt(e[1]);if s then return e[1];end;end;return L[1]and L[1][1];end end)(spilled4.fn14, spilled4.Players, spilled6.localPlayer, spilled6.tbl5)
spilled4.n86 = spilled4.n82 // 4

function spilled.fn62_15(arg, arg2)
	local remote = spilled.fn61_14()
	local aimAt, v67 = spilled6.tbl5.aimAt(arg2)

	if aimAt then
		if remote then
			if not (os.clock() - now < 0.04) then
				now = os.clock()
				remote:FireServer(v67, aimAt)
				return
			end

			return
		end

		return
	end
end

spilled7.v67 = (function(value, arg, callback3, player) return function(e)e(task.spawn( spilled.fn61_14 ));local function L(Q)if Q:IsA("Tool")then if  value [Q.Name]then e(Q.Activated:Connect(function() spilled.fn62_15 (Q, arg .aimPick());end));end;end;end;local Q,s=setmetatable,{__mode="k"};local G=Q({},s); callback3 (e,0.2,function()local N= player .Character and  player .Character:FindFirstChildOfClass("Tool");if N then if not(G[N])then G[N]=true;L(N);end;end;end);end end)({ ["Web Slinger"] = true, ["Laser Cape"] = true, ["Paintball Gun"] = true }, spilled6.tbl5, spilled4.v, spilled6.localPlayer)
spilled3.v64 = spilled4.fn11(spilled4.n83 - 3253821962, spilled7.v67)
spilled7.v68 = (function(callback3, player, callback4, callback5, callback6) return function(e)local Q,s; callback3 (e,0.12,function()local N= player .Character;if not N then return;end;if N~=Q then local G=N:FindFirstChildOfClass("Tool");Q,s=N,G;e(N.ChildAdded:Connect(function(e)if e:IsA("Tool")then if not( callback4 (e))then s=e;end;end;end));end;if  callback5 ()then return;elseif  callback6 ()then return;end;local e,Q=ipairs, table.pack (N:GetChildren());for N,N in e( (function(L)return  unpack (L,1,L.n);end) (Q))do if N:IsA("Tool")then if N~=s then if not( callback4 (N))then N.Parent= player .Backpack;end;end;end;end;end);end end)(spilled4.v, spilled6.localPlayer, spilled7.v48, fn43, v49)
spilled3.v65 = spilled4.fn11(spilled4.n86 + 20819844, spilled7.v68)

spilled3.v66 = spilled4.fn11(bit32.bxor(spilled4.n85, 3256008202), function(callback3)
	local v69

	callback3(ProximityPromptService.PromptButtonHoldEnded:Connect(function(_, arg2)
		if arg2 ~= spilled6.localPlayer then
			return
		end
		v69 = nil
	end))

	callback3(ProximityPromptService.PromptButtonHoldBegan:Connect(function(prompt, player)
		if player == spilled6.localPlayer then
			local v70 = spilled4.fn17()

			if v70 then
				if prompt:IsDescendantOf(v70) then
					if prompt.ActionText:find("Sell") then
						return
					end

					if prompt.ActionText ~= "Steal" then
						v69 = prompt
						task.wait(0.1)
						if v69 ~= prompt then
							return
						end

						for _, their in ipairs(spilled6.tbl5.theirs(prompt.Triggered)) do
							task.spawn(their, spilled6.localPlayer)
						end

						return
					end

					return
				end

				return
			end
		end
	end))
end)

spilled6.tbl5.hideItems = spilled6.tbl2.get("funhub:hideItems", { "Flying Carpet" })
spilled7.v69 = (function(arg, arg2, arg3, arg4, arg5, instance2, arg6, arg7, callback3, player) return function(N)local function e(Q)if Q==not  arg .hidden then return;end; arg .hidden=not Q; arg2 .Enabled, arg3 .gui.Enabled, arg4 .gui.Enabled, arg5 .toastGui.Enabled=Q,Q,Q,Q; instance2 .Parent=Q and  spilled4.instance or nil;if  spilled4.fn19 then  spilled4.fn19 ();end;if  arg6 .get("on:Console Look",false)then if  arg7 .alive then  arg .console.set(Q);end;end;end;N(function()e(true);end); callback3 (N,0.05,function()local L,N= player .Character and  player .Character:FindFirstChildOfClass("Tool"),ipairs;local Q,s=L and  arg .hideItems or{},false;for G,G in N(Q)do s=s or L.Name:lower()==G:lower();end;if s~=( arg .hidden or false)then e(not s);end;end);end end)(spilled6.tbl5, spilled4.ScreenGui, spilled4.tbl4, spilled4.panels, spilled6.tbl3, spilled4.ScreenGui2, spilled6.tbl2, spilled6.tbl, spilled4.v, spilled6.localPlayer)
spilled7.n87 = spilled4.n83 + 1041145334
spilled6.tbl5.hideGui = spilled4.fn11(spilled7.n87 % 4294967296 - spilled7.n87 % 4294967296 % 1, spilled7.v69)

spilled6.tbl5.logger = spilled4.fn11(bit32.bxor(spilled4.n86, 20819844), function(callback3)
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local settings_ = { TradePlayerList = true, TradePrompts = true, TradeLiveTrade = true }

	local function fn63(callback4)
		local function fn64()
			local v70 = table.pack(require(callback4()))
			return table.unpack(v70, 1, v70.n)
		end

		local ok3, result2 = pcall(fn64)
		if ok3 and type(result2) == "table" then
			return result2
		end
		return nil
	end

	local v70 = fn63(function()
		return ReplicatedStorage.Controllers.InterfaceController
	end)

	local v71 = fn63(function()
		return ReplicatedStorage.Packages.ReplicatorClient
	end)

	local tbl17

	if v70 then
		tbl17 = { Toggle = v70.Toggle, SetState = v70.SetState }
	else
		tbl17 = {}
	end

	local ok3, result2 = pcall(function()
		return v71.get("Trade_" .. spilled6.localPlayer.UserId)
	end)

	if not result2 or not pcall(function()
			result2:TryIndex({ "active", "data" })
		end) then
		result2 = nil
		spilled6.tbl3.toast("Logger Protector", false, "Limited: can't read trades")
	end

	local flag6 = false

	local function fn64(arg, arg2)
		if flag6 then
			return
		end
		flag6 = true
		local kick = spilled6.tbl5.kick
		local str2

		if arg2 then
			str2 = " (trade with " .. arg2 .. ")"
		else
			str2 = ""
		end

		kick("FunHub Logger Protector: " .. arg .. str2)

		task.delay(1, function()
			pcall(function()
				game:Shutdown()
			end)
		end)
	end

	local tbl18 = { TradePlayerList = -999, TradePrompts = -999, TradeLiveTrade = -999 }
	local function fn65(F)local N,e=os.clock(), tbl18 [F];return N-e;end
	local list6 = {}
	local function fn66()while true do local F= list6 [1]and os.clock()- list6 [1]>6;if not F then break;end;table.remove( list6 ,1);end;local F=table.remove( list6 ,1);return F~=nil;end

	callback3(spilled4.UserInputService.InputBegan:Connect(function(input)
		if input.Position then
			if input.UserInputType ~= spilled4.mouseButton1 and input.UserInputType ~= spilled4.touch then
				return
			end
			local GuiService = game:GetService("GuiService")
			local n = input.Position.Y + GuiService:GetGuiInset().Y
			local list7 = { input.Position.Y, n }
			local flag7 = false

			for _, v72 in ipairs(list7) do
				for _, instance2 in ipairs(spilled6.localPlayer.PlayerGui:GetGuiObjectsAtPosition(input.Position.X, v72)) do
					local screenGui = instance2:FindFirstAncestorWhichIsA("ScreenGui")

					if screenGui and settings_[screenGui.Name] then
						local name = screenGui.Name
						local now2 = os.clock()
						flag7 = flag7 or screenGui.Name == "TradeLiveTrade"
						tbl18[name] = now2
					end
				end
			end

			if flag7 then
				list6[#list6 + 1] = os.clock()
				return
			end
			return
		end
	end))

	local _upv383 = spilled6.localPlayer
	local function fn67()local F= _upv383.PlayerGui :FindFirstChild("TradeLiveTrade");local L=F and(F:FindFirstChild("TradeLiveTrade"));return L and F.Enabled and L.Visible or false;end
	local function fn68()if not  result2 then local F= fn67 ()and{}or nil;return F;end;local F,N=pcall(function()local e= result2 ;return e:TryIndex({"active","data"});end);return F and type(N)=="table"and N or nil;end
	local _upv384 = spilled6.localPlayer
	local _upv385 = spilled6.localPlayer
	local function fn69(F)local N,e,Q,s=pairs,type(F.players)=="table"and F.players or{};for G,T in N(e)do if type(T)=="table"then if tostring(G)==tostring( _upv384.UserId )then Q=T;else if T.username== _upv385.Name then Q=T;else F=T.username;s=F;end;end;else end;end;return Q or{},s;end
	local function fn70(F)local N,e,Q=pairs,type(F)=="table"and F or{},0;for F,F in N(e)do Q+=type(F)=="table"and  fn70 (F)or 1;end;return Q;end
	local tradeId = fn68()
	local flag7 = tradeId ~= nil

	if tradeId then
		tradeId = tradeId.tradeId
	end

	local tradeId2 = tradeId
	local n = 0
	local o2
	local now2 = -math.huge
	local tbl19 = {}
	local heartbeat = spilled4.RunService.Heartbeat
	local connect4 = heartbeat.Connect
	local _upv386 = tbl17
	local _upv387 = spilled6.localPlayer
	local function fn71(F)local o=pairs;for k,E in o( _upv386 )do if  v70 [k]~=E then  fn64 ("a script is hiding your trade window");return;elseif isexecutorclosure then if isexecutorclosure( v70 [k])then  fn64 ("a script is hiding your trade window");return;end;end;end;if  _upv387 :GetAttribute("__OrangefishScriptUser")then  fn64 ("a known trade logger is running");return;elseif type(rawget(_G,"orangefish"))=="table"then  fn64 ("a known trade logger is running");return;end;o= fn68 ();if if o then o.tradeId~= tradeId2 else not o then  flag7 , tradeId2 , n , o2 , tbl19 , list6 =false,o and o.tradeId,0,nil,{},{};end;if not o then return;end;local L,N= fn69 (o);if not  flag7 then if math.min( fn65 ("TradePlayerList"), fn65 ("TradePrompts"))>90 then  fn64 ("a trade you didn't start",N);return;end;end; flag7 =true; n = fn67 ()and 0 or  n +math.min(F,0.1);if  n >1.5 then  fn64 ("your trade window was hidden",N);return;end;o= fn70 (L.offer);if  o2 then if o> o2 then if os.clock()- now2 >0.3 then if not( fn66 ())then  fn64 ("something was added that you didn't pick",N);return;end;end; now2 =os.clock();end;end;local F,Q=ipairs,{"ready","accepted"};for s,s in F(Q)do if L[s]then if not( tbl19 [s])then if not( fn66 ())then  fn64 ("the trade was accepted without you",N);return;end;end;end; tbl19 [s]=L[s];end; o2 =o;end
	callback3(connect4(heartbeat, fn71))
	return
end)

spilled6.tbl5.console = { style = spilled6.tbl2.get("funhub:console", "PlayStation") }
spilled7.console = spilled6.tbl5.console
spilled7.v70 = (function(callback3, callback4, arg, arg2, callback5, arg3, arg4, arg5, arg6, callback6, player, callback7, callback8, callback9) return function(n)local c=game:GetService("StarterGui");local R,f,g,o=game:GetService("ProximityPromptService"),{ButtonA="ButtonCross",ButtonB="ButtonCircle",ButtonX="ButtonSquare",ButtonY="ButtonTriangle",ButtonStart="ButtonOptions",ButtonSelect="ButtonTouchpad"},{ButtonL1="ButtonLB",ButtonL2="ButtonLT",ButtonL3="ButtonLS",ButtonR1="ButtonRB",ButtonR2="ButtonRT",ButtonR3="ButtonRS"},{};o.ButtonX={"square", callback3 (224,134,187)};o.ButtonA={"cross", callback3 (124,178,232)};o.ButtonB={"circle", callback3 (255,102,102)};o.ButtonY={"triangle", callback3 (64,226,160)};local tbl17={};tbl17.ButtonX={"X", callback3 (51,133,222)};tbl17.ButtonA={"A", callback3 (107,190,69)};tbl17.ButtonB={"B", callback3 (226,61,52)};tbl17.ButtonY={"Y", callback3 (240,196,28)};local E=Vector2.new(0.5,0.5);local u=UDim2.fromScale(0.5,0.5);local V,a,z,_,x=n( callback4 ("ScreenGui",{Name="FunHub_Console",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=2147483647}, spilled4.instance )),{},{},setmetatable,{__mode="k"};local Q,b=_({},x),{};local function _(x) arg .own[x]=true;return x;end;local x=true;local B= callback4 ("Frame",{Size=UDim2.fromOffset(22,22),AnchorPoint=Vector2.new(0.5,0.5),BackgroundColor3= arg2 .white,BorderSizePixel=0},V); callback5 (B,UDim.new(1,0)); callback4 ("UIStroke",{Color= callback3 (0,0,0),Transparency=0.7,Thickness=1.5},B);local G= callback4 ("UIScale",{},B);n(function() arg3 .MouseIconEnabled=true;end);n( arg4 .RenderStepped:Connect(function() arg3 .MouseIconEnabled=false;local I= arg5 .mobile;B.Visible=if I then not I else  arg3 .MouseBehavior==Enum.MouseBehavior.Default;I= arg3 :GetMouseLocation();B.Position=UDim2.fromOffset(I.X,I.Y);G.Scale= arg3 :IsMouseButtonPressed( arg6 )and 0.8 or 1;end));local G= callback4 ("Frame",{Size=UDim2.fromOffset(350,36),Position= arg5 .spot(UDim2.new(1,-415,0,10)),BackgroundTransparency=1},V); callback4 ("UIScale",{Scale= arg5 .size},G);local function B(I,p)local y={Size=UDim2.new(0.5,0,1,0),Position=UDim2.fromScale(I,0),BackgroundTransparency=1,Font=Enum.Font.SourceSans,TextSize=36,TextColor3= callback3 (255,255,255),Text="",TextStrokeColor3= callback3 (104,104,104),TextStrokeTransparency=0,TextXAlignment=p,ClipsDescendants=true};return  callback4 ("TextLabel",y,G);end;local G=B(0,Enum.TextXAlignment.Left);local I=B(0.5,Enum.TextXAlignment.Right);local B=c:GetCoreGuiEnabled(Enum.CoreGuiType.PlayerList);n(function()c:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList,B);end); callback6 (n,0.25,function()local B= player :FindFirstChild("leaderstats");local p=B and(B:FindFirstChildWhichIsA("ValueBase"));G.Text,I.Text=p and" "..p.Name..":"or"",p and tostring(p.Value)or"";p=Enum.CoreGuiType.PlayerList;if c:GetCoreGuiEnabled(p)then c:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList,false);end;end);local function G(c)local B=z[c];z[c]=nil;if not B then return;end;local c,I=ipairs,B.bag;for B,B in c(I)do  callback7 (B);end;end;local function c(B,I)if B.Adornee~=I.Parent and B.Parent~=I.Parent then return false;elseif B:IsDescendantOf(V)then return false;end;local p,y=I.ActionText:lower(),ipairs;for I,I in y( callback8 (B))do if I:IsA("TextLabel")or I:IsA("TextButton")then if I.Text:lower()==p then return true;elseif(I.ContentText or""):lower()==p then return true;end;end;end;return false;end;local function L(B)local function I(p)if b[p]then return;elseif p.Parent then if not(c(p,B))then return;end;else return;end;local c,y,h={},p.Enabled,p:GetPropertyChangedSignal("Enabled");local function A()if x then if p.Enabled then p.Enabled=false;end;end;end; (function(L,N,...)local e= table.pack (...); table.move (e,1,e.n,N+1,L);end) (c,0,y,h:Connect(A));b[p]=c;p.Enabled=false;end;for c in pairs(Q)do I(c);end;for c,c in ipairs(B.Parent and B.Parent:GetChildren()or{})do if c:IsA("BillboardGui")then I(c);end;end;end;local function c(B,I,p)local y=p and o[I];if not y then p=tbl17[I]; callback4 ("TextLabel",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=p and 20 or 13,Text=p and p[1]or I:gsub("Button",""),TextColor3=p and p[2]or  callback3 (255,255,255)},B);return;end;local o,v70=y[1],y[2];local function p(y,h,A,Z) callback5 ( callback4 ("Frame",{Size=UDim2.fromOffset(y,3),AnchorPoint=E,Position=UDim2.new(0.5,A,0.5,Z),Rotation=h,BackgroundColor3=v70,BorderSizePixel=0},B),UDim.new(1,0));end;if o=="cross"then p(18,45,0,0);p(18,-45,0,0);elseif o=="triangle"then p(17,0,0,6);p(17,60,4,-1);p(17,-60,-4,-1);else I= callback4 ("Frame",{Size=UDim2.fromOffset(15,15),AnchorPoint=E,Position=u,BackgroundTransparency=1},B);if o=="circle"then  callback5 (I,UDim.new(1,0));end; callback4 ("UIStroke",{Thickness=3,Color=v70},I);end;end;local function o(prompt)G(prompt);local B={};local I=prompt.GamepadKeyCode.Name;local p= arg .console.style=="PlayStation";z[prompt]={bag=B};local y= callback4 ("BillboardGui",{Name="Prompt",Adornee=prompt.Parent,Size=UDim2.fromOffset(72,72),AlwaysOnTop=true,Active=true},V);B[1]=y;local V= callback4 ("Frame",{Size=UDim2.fromScale(0,1),AnchorPoint=Vector2.new(0.5,0),Position=UDim2.fromScale(0.5,0),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3= callback3 (18,18,18),BackgroundTransparency=1,BorderSizePixel=0},y); callback5 (V,UDim.new(0,8));local h= callback4 ("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder},V);local A= callback4 ("UIPadding",{},V);local Z= callback4 ("Frame",{Size=UDim2.fromScale(1,1),SizeConstraint=Enum.SizeConstraint.RelativeYY,BackgroundTransparency=1,LayoutOrder=1},V);local U= callback4 ("Frame",{Size=UDim2.fromScale(1,1),AnchorPoint=E,Position=u,BackgroundTransparency=1},Z);local d= callback4 ("UIScale",{},U);Z= callback4 ("Frame",{Size=UDim2.fromOffset(48,48),AnchorPoint=E,Position=u,BackgroundColor3= callback3 (163,162,165),BackgroundTransparency=1,BorderSizePixel=0},U); callback5 (Z,UDim.new(1,0));local T= callback4 ("ImageLabel",{Name="Icon",Size=UDim2.fromOffset(24,24),AnchorPoint=E,Position=u,BackgroundTransparency=1,ImageTransparency=1,Image="rbxasset://textures/ui/Controls/"..(p and"PlayStationController/"or"XboxController/")..((p and f or g)[I]or I).."@2x.png"},U);task.delay(0.5,function()if T.Parent then if T.IsLoaded then return;end;else return;end;T.Visible=false;c( callback4 ("Frame",{Name="Drawn",Size=UDim2.fromOffset(24,24),AnchorPoint=E,Position=u,BackgroundTransparency=1},U),I,p);end);local c= callback4 ("Frame",{Size=UDim2.fromScale(0,1),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,LayoutOrder=2},V);local function f(g,I)local p={Size=UDim2.fromScale(0,1),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,Font=Enum.Font.GothamMedium,TextSize=g,TextColor3=I,TextTransparency=1,TextXAlignment=Enum.TextXAlignment.Left};return  callback4 ("TextLabel",p,c);end;local c=f(19, callback3 (255,255,255));local g=f(14, callback3 (179,179,179));local function N()local I=prompt.ActionText~=""and prompt.ObjectText~="";c.Text,g.Text=prompt.ActionText,prompt.ObjectText;L(prompt);c.Position,g.Position=UDim2.fromOffset(0,I and 9 or 0),UDim2.fromOffset(0,I and-10 or 0);local I,p=UDim.new,prompt.ObjectText~=""and 15 or prompt.ActionText~=""and 24;A.PaddingRight=I(0,p or 0);task.spawn(function()for I=1,2,1 do  arg4 .RenderStepped:Wait();end;if not(y.Parent)then return;end;local I=math.max(72,V.AbsoluteSize.X);y.Size=UDim2.fromOffset(I,72);y.SizeOffset=Vector2.new(prompt.UIOffset.X/I,prompt.UIOffset.Y/72);end);end;N();f={"ActionText","ObjectText"};for I,I in ipairs(f)do B[#B+1]=prompt:GetPropertyChangedSignal(I):Connect(N);end;local I,p,A= callback4 ("NumberValue",{},y),{};N= callback4 ("Frame",{Name="Ring",Size=UDim2.fromOffset(58,58),AnchorPoint=E,Position=u,BackgroundTransparency=1},U);for E=1,2,1 do f= callback4 ("Frame",{Size=UDim2.fromScale(0.5,1),Position=UDim2.fromScale((E-1)*0.5,0),BackgroundTransparency=1,ClipsDescendants=true,Visible=false},N);local N,u,U= callback4 ("ImageLabel",{Size=UDim2.fromScale(2,1),Position=UDim2.fromScale(1-E,0),BackgroundTransparency=1,Image="rbxasset://textures/ui/Controls/RadialFill.png"},f),{},{Rotation=E==1 and 180 or 0,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.4999,0),NumberSequenceKeypoint.new(0.5,1),NumberSequenceKeypoint.new(1,1)})}; (function(L,N,...)local e= table.pack (...); table.move (e,1,e.n,N+1,L);end) (u,0,f, callback4 ("UIGradient",U,N));p[E]=u;end;B[#B+1]=I:GetPropertyChangedSignal("Value"):Connect(function()local F=math.clamp(I.Value*360,0,360);p[1][1].Visible,p[2][1].Visible=I.Value>0.5,I.Value>0.01;p[1][2].Rotation,p[2][2].Rotation=math.clamp(F,180,360),math.clamp(F,0,180);end);local function F(N)local E,u= arg5 .fade,{};u.Scale=N and 1.33 or 1;E(d,0.2,u);E,u= arg5 .fade,{};u.BackgroundTransparency=N and 1 or 0.2;E(V,0.2,u);E,u= arg5 .fade,{};u.TextTransparency=N and 1 or 0;E(c,0.2,u);E,u= arg5 .fade,{};u.TextTransparency=N and 1 or 0;E(g,0.2,u);u,E= arg5 .fade,{};E.Padding=UDim.new(N and-0.25 or 0,0);u(h,0.2,E);end;if prompt.HoldDuration>0 then B[#B+1]=prompt.PromptButtonHoldBegan:Connect(_(function()F(true);A=game:GetService("TweenService"):Create(I,TweenInfo.new(prompt.HoldDuration,Enum.EasingStyle.Linear),{Value=1});A:Play();end));B[#B+1]=prompt.PromptButtonHoldEnded:Connect(_(function()if A then A:Cancel();end;F(false); arg5 .fade(I,0.5,{Value=0});end));else B[#B+1]=prompt.Triggered:Connect(_(function()F(true);end));B[#B+1]=prompt.TriggerEnded:Connect(_(function()F(false);end));end;if prompt.ClickablePrompt or  arg5 .mobile then f= callback4 ("TextButton",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",ZIndex=10},y);local function N()prompt:InputHoldBegin();end;f.MouseButton1Down:Connect(N);local function N()prompt:InputHoldEnd();end;f.MouseButton1Up:Connect(N);end;F(false); arg5 .fade(Z,0.06,{BackgroundTransparency=0.5}); arg5 .fade(T,0.06,{ImageTransparency=0});task.spawn(function()for F=1,40,1 do local N=z[prompt];if N then if N.bag~=B then return;end;else return;end;if F<6 then L(prompt);elseif F%5==0 then L(prompt);end; arg4 .RenderStepped:Wait();end;end);end;local function F(L)if x then if L:IsA("ProximityPrompt")then if a[L]==nil then a[L]=L.Style;L.Style=Enum.ProximityPromptStyle.Custom;end;end;end;end;n(function()x, arg .console.redraw=false,nil;local L={};for N in pairs(z)do L[#L+1]=N;end;for N,N in ipairs(L)do G(N);end;for L,N in pairs(a)do L.Style=N;end;for L,N in pairs(b)do N[2]:Disconnect();if L.Parent then L.Enabled=N[1];end;end;end);local function L()local N={};for e in pairs(z)do N[#N+1]=e;end;for e,e in ipairs(N)do o(e);end;end; arg .console.redraw=L;n(R.PromptShown:Connect(function(L)F(L);o(L);end));n(R.PromptHidden:Connect(G));local function L(N)if N:IsA("BillboardGui")then Q[N]=true;end;end; callback9 (n, player .PlayerGui,L); callback6 (n,0.5,function()for L in pairs(table.clone(z))do if L.Enabled then local N=workspace;if not(L:IsDescendantOf(N))then G(L);end;else G(L);end;end;for L,N in pairs(b)do if not(L.Parent)then N[2]:Disconnect();b[L]=nil;end;end;for L in pairs(a)do if not(L.Parent)then a[L]=nil;end;end;end); callback9 (n,workspace,F);end end)(spilled4.color, spilled6.fn, spilled6.tbl5, spilled6.theme, spilled6.fn3, spilled4.UserInputService, spilled4.RunService, spilled6.tbl3, spilled4.mouseButton1, spilled4.v, spilled6.localPlayer, spilled4.fn10, spilled4.fn12, spilled4.callback)
spilled7.console.set = spilled4.fn11(bit32.bxor(spilled4.n85, 3256008202), spilled7.v70)
function spilled.fn63_16(F,...)local L={...};for N,N in ipairs(L)do F=F and(F:FindFirstChild(N));end;return F;end
spilled7.v71 = (function(callback3, callback4, value, value_2, callback5, callback6, player, callback7, value_3) return function(s)local G,T,O,D={},{},{};local function K(k)local w=G[k];G[k]=nil;for n,n in ipairs(w.pieces)do n:Destroy();end;k.BackgroundColor3,k.Active=w.color,w.active;if k:IsA("GuiButton")then k.AutoButtonColor=w.auto;end;if w.label then w.label.Text,w.label.TextColor3=w.text,w.ink;end;end;s(function()for k in pairs(table.clone(G))do pcall(K,k);end;for k,w in pairs(T)do pcall(function()k.Text,k.TextColor3=w[1],w[2];end);end;for k in pairs(O)do k.Visible=true;end;if D then D:Destroy();end;end);local function k(w,n,c,R)local f={AnchorPoint=Vector2.new(0.5,0),Position=R,Size=c,BackgroundTransparency=1,Text=n,Font=Enum.Font.Gotham,TextSize=10,TextColor3= callback3 (140,140,150),TextTransparency=0.25,TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=w.ZIndex+5};return  callback4 ("TextLabel",f,w);end;local function w(n,c,R)local f=G[n];if f then else local g=(n:IsA("TextButton")or n:IsA("TextLabel"))and n or n:FindFirstChildWhichIsA("TextLabel",true);f={label=g,text=g and g.Text,ink=g and g.TextColor3,color=n.BackgroundColor3,active=n.Active,auto=n:IsA("GuiButton")and n.AutoButtonColor};G[n]=f;local o,pieces,E=f.color:ToHSV();n.BackgroundColor3=Color3.fromHSV(o,pieces*0.15,math.min(E*0.55,0.32));n.Active=false;if n:IsA("GuiButton")then n.AutoButtonColor=false;end;pieces,E,g,o={}, callback4 ("TextButton",{Name="RegionCover",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",AutoButtonColor=false,ZIndex=n.ZIndex+50},n),UDim2.new(1,-4,0,12), table.pack (UDim2.new(0.5,0,1,2)); (function(L,N,...)local e= table.pack (...); table.move (e,1,e.n,N+1,L);end) (pieces,0,E,k(c, value ,g, (function(L)return  unpack (L,1,L.n);end) (o)));f.pieces=pieces;end;if f.label then if f.label.Text~=R then f.label.Text,f.label.TextColor3=R, value_2 ;end;end;return f;end;local function k(n)local c= callback4 ("Frame",{Name="RegionBanner",Size=UDim2.new(1,-16,0,50),Position=UDim2.fromOffset(8,8),BackgroundColor3= callback3 (28,29,34),BackgroundTransparency=0.05,BorderSizePixel=0,ZIndex=n.ZIndex+10},n); callback5 (c,UDim.new(0,8)); callback4 ("UIStroke",{Color= callback3 (58,60,68),Transparency=0.2},c);local function n(R,f,g,o,num3,E,u,V) callback4 ("TextLabel",{Position=UDim2.fromOffset(num3,E),Size=UDim2.new(1,-num3-8,0,u),BackgroundTransparency=1,Text=R,Font=f,TextSize=g,TextColor3=o,TextWrapped=true,TextXAlignment=V,TextYAlignment=Enum.TextYAlignment.Top,ZIndex=c.ZIndex+1},c);end;n("\226\154\160",Enum.Font.GothamBold,18, callback3 (255,196,87),12,14,26,Enum.TextXAlignment.Left);n("Trade Unavailable",Enum.Font.GothamBold,13, callback3 (245,246,250),44,8,16,Enum.TextXAlignment.Left);n("Trading is unavailable in your region due to local restrictions. (Error Code: 280)",Enum.Font.Gotham,10, callback3 (170,173,184),44,24,22,Enum.TextXAlignment.Left);return c;end; callback6 (s, player .PlayerGui,function(N)if not(N:IsA("TextLabel"))then if not(N:IsA("TextButton"))then return;end;end;if N.Text=="Trade Machine"then T[N]={N.Text,N.TextColor3};elseif N.Text:lower()=="receive trades from"then if N.Parent:IsA("GuiObject")then if N.Parent.Visible then O[N.Parent]=true;N.Parent.Visible=false;end;end;end;end); callback7 (s,0.2,function()local N,Q=pairs, table.pack (table.clone(G));for s in N( (function(L)return  unpack (L,1,L.n);end) (Q))do local F= player .PlayerGui;if not(s:IsDescendantOf(F))then pcall(K,s);end;end;Q=pairs;for F in Q(T)do if F.Parent then F.Text,F.TextColor3="Currently not available in your region", callback3 (255,70,95);else T[F]=nil;end;end;N,Q= spilled.fn63_16 ( player .PlayerGui,"TradePlayerList","TradePlayerList","Sections","Players","List"),ipairs;local F,s=N and N:GetChildren()or{};for G,T in Q(F)do N= spilled.fn63_16 (T,"Fill","Send");if N then w(N,T, value_3 );end;G=T:IsA("GuiObject")and T:FindFirstChildWhichIsA("TextLabel",true);s=if G then if G.Text== player .Name then T else if G.Text== player .DisplayName then T else s else s;end;if D then if D.Parent~=s then D:Destroy();D=nil;end;end;if s then if not D then D= callback4 ("TextLabel",{Name="RegionBadge",Size=UDim2.fromOffset(116,18),Position=UDim2.new(1,4,0.5,-9),BackgroundColor3= callback3 (42,45,54),BackgroundTransparency=0.15,Text="Region Restricted",TextSize=10,TextColor3= callback3 (190,194,205),Font=Enum.Font.GothamMedium,ZIndex=s.ZIndex+10},s); callback5 (D,UDim.new(0,4));end;end;Q= spilled.fn63_16 ( player .PlayerGui,"TradePrompts","Prompt","Yes");if Q then N=w(Q,Q,"\240\159\148\146 Unavailable");if not(N.pieces[3])then N.pieces[3]=k(Q.Parent);end;end;end);end end)(spilled4.color, spilled6.fn, "Trading is not available in your region.", Color3.new(0.62745100259780884, 0.62745100259780884, 0.66666668653488159), spilled6.fn3, spilled4.callback, spilled6.localPlayer, spilled4.v, "Unavailable")
spilled6.tbl5.tradeBlock = spilled4.fn11(bit32.bxor(spilled4.n83, 3256008202), spilled7.v71)
spilled7.v72 = (function(callback3, callback4, callback5) return function(e)local Q="Trading Plaza Isnt Available In Your Current Region, Please try again later";local s,G,T= callback3 (255,0,0),{};e(function()for L,O in pairs(G)do for D,K in pairs(O)do pcall(function()L[D]=K;end);end;end;end); callback4 (e,0.25,function()local L=workspace:FindFirstChild("TradePlazaPortal");if L then if L~=T then T=L; callback5 (e,L,function(F)if F:IsA("TextLabel")then G[F]={Text=F.Text,TextColor3=F.TextColor3};elseif F:IsA("UIGradient")then G[F]={Enabled=F.Enabled};elseif F:IsA("ProximityPrompt")then G[F]={Enabled=F.Enabled};end;end);end;end;for F,L in pairs(G)do if F.Parent then if L.Text~=nil then if F.Text~=Q then F.Text=Q;F.TextColor3=s;end;elseif F.Enabled then F.Enabled=false;end;else G[F]=nil;end;end;end);end end)(spilled4.color, spilled4.v, spilled4.callback)
spilled6.tbl5.hidePlaza = spilled4.fn11(spilled4.n86 + 20819844, spilled7.v72)
spilled7.v73 = (function(callback3, callback4, player) return function(N)local e,Q;N(function()if e then if Q then pcall(function()e.Parent=Q;end);end;end;end);local function s(G)if G.Name:lower():find("admin",1,true)then return true;end;local T=ipairs;for O,O in T( callback3 (G))do if O:IsA("TextLabel")then if O.Text:lower():find("admin",1,true)then return true;end;end;end;end; callback4 (N,0.5,function()local L= spilled.fn63_16 ( player .PlayerGui,"TopbarStandard","Holders","Left");if L then if e then if Q==L then return;end;end;else return;end;local F=L:GetChildren();local N;for G,G in ipairs(F)do if G:IsA("GuiObject")then if s(G)then N=G;break;end;end;end;N=N or F[4];if N then e,Q=N,L;N.Parent=nil;end;end);end end)(spilled4.fn12, spilled4.v, spilled6.localPlayer)
spilled6.tbl5.hideAdmin = spilled4.fn11(bit32.bxor(spilled4.n85, 3256008202), spilled7.v73)
local tbl17 = setmetatable({}, { __mode = "k" })

task.spawn(spilled4.callback, function(arg)
	spilled6.tbl.conns[#spilled6.tbl.conns + 1] = arg
	return arg
end, spilled4.fn16(), function(instance2)
	if instance2:IsA("ProximityPrompt") then
		tbl17[instance2] = true
		return
	end
end)

spilled3.fn59 = function(arg)
	local v74, v75, v76 = spilled4.fn14()
	local v77 = spilled4.fn17()
	local prompt
	local tbl18

	if v76 then
		tbl18 = tbl17 or {}
	else
		tbl18 = {}
	end

	local v78, v79, v80 = pairs(tbl18)
	local huge = math.huge

	for k in v78, v79, v80 do
		if k.Parent and k.Enabled and k.ActionText == "Unlock Base" and k:GetAttribute("Floor") == arg and not (v77 and k:IsDescendantOf(v77)) then
			local basePart = k:FindFirstAncestorWhichIsA("BasePart")
			local num3

			if basePart then
				num3 = (basePart.Position - v76.Position).Magnitude

				if num3 then
					if not (num3 < huge) then
						continue
					end
				else
					num3 = math.huge
					if not (num3 < huge) then
						continue
					end
				end
			else
				num3 = math.huge
				if not (num3 < huge) then
					continue
				end
			end

			prompt = k
			huge = num3
		end
	end

	if not prompt then
		return
	end
	prompt.MaxActivationDistance = 9999
	return nil, nil
end

spilled3.fn60 = function()
	local friendPanel = spilled4.fn17() and spilled4.fn17():FindFirstChild("FriendPanel", true)
	local tbl18

	if friendPanel then
		tbl18 = tbl17 or {}
	else
		tbl18 = {}
	end

	for k in pairs(tbl18) do
		if k.Parent and k:IsDescendantOf(friendPanel) then
			fireproximityprompt(k)
		end
	end
end

spilled4.waves = spilled6.tbl2.get("funhub:waves", { "balloon", "ragdoll" })
local fn64 = (function(callback3, callback4) return function(F)local e,Q= callback3 (),F.Character and F.Character:FindFirstChild("HumanoidRootPart");F=e and(e:FindFirstChild("StealHitbox",true));e=F and Q and  callback4 (F,Q.Position)or false;return e;end end)(spilled4.fn17, spilled.fn44_8)

function spilled.fn65_17(arg)
	local laserCape = fn39("Laser Cape")

	if laserCape then
		fn41(2)

		if laserCape.Parent ~= spilled6.localPlayer.Character then
			if fn42(laserCape) then
				spilled.fn62_15(laserCape, arg)
				return
			end
			return
		end

		spilled.fn62_15(laserCape, arg)
		return
	end
end

function spilled.fn66_18(player)
	if not (os.clock() - (tbl12[player] or 0) < 1) then
		tbl12[player] = os.clock()

		for _, wave in ipairs(spilled4.waves) do
			if spilled.fn38_7(player, wave) then
				spilled6.tbl3.toast(player.DisplayName, true, wave .. " sent")
				return
			end
		end

		spilled.fn65_17(player)
		spilled6.tbl3.toast(player.DisplayName, true, "laser cape")
		return
	end
end

function spilled.fn67_19(callback3)
	local function fn68(arg)
		if fn64(arg) then
			spilled.fn66_18(arg)
			return
		end
	end

	local function fn69(arg, instance2)
		local humanoid = instance2:WaitForChild("Humanoid", 10)

		if humanoid then
			local animator = humanoid:WaitForChild("Animator", 10)

			if animator then
				callback3(animator.AnimationPlayed:Connect(function(track2)
					if track2.Animation and track2.Animation.AnimationId:find("71186871415348", 1, true) then
						fn68(arg)
						return
					end
				end))

				return
			end
		end
	end

	local function fn70(player)
		if player ~= spilled6.localPlayer then
			callback3(player.CharacterAdded:Connect(function(character)
				fn69(player, character)
			end))

			callback3(player:GetAttributeChangedSignal("Stealing"):Connect(function()
				if player:GetAttribute("Stealing") then
					fn68(player)
					return
				end
			end))

			if player.Character then
				callback3(task.spawn(fn69, player, player.Character))
				return
			end
			return
		end
	end

	callback3(spilled4.Players.PlayerAdded:Connect(fn70))

	for _, player in ipairs(spilled4.Players:GetPlayers()) do
		fn70(player)
	end
end

spilled4.gui3 = spilled4.fn11(spilled4.n85 - 3253821962, spilled.fn67_19)
spilled7.v74 = (function(callback3, arg, arg2) return function(e) callback3 (e,0.1,function()local N,e=ipairs, table.pack ( arg :GetPlayers());for Q,s in N( (function(L)return  unpack (L,1,L.n);end) (e))do Q=s.Character and s.Character:FindFirstChildOfClass("Humanoid");if s~= arg2 then if Q then if Q.Health>0 then if  fn64 (s)then  spilled.fn66_18 (s);end;end;end;end;end;end);end end)(spilled4.v, spilled4.Players, spilled6.localPlayer)
spilled7.n88 = spilled4.n86 - 4274147452
spilled4.track = spilled4.fn11(spilled7.n88 % 4294967296 - spilled7.n88 % 4294967296 % 1, spilled7.v74)
spilled7.n89 = spilled4.n86 // spilled4.n85


-- ============================================================================
-- PANELS (new GUI style). Logic comes from the FunHub locals defined above.
-- ============================================================================
-- the old script reused these names for the GUI, so grab the logic values first
spilled7.timerESP, spilled7.deliveryESP = spilled4.giant, spilled4.giant2
spilled7.autoDefense, spilled7.antiIntruder = spilled4.gui3, spilled4.track
spilled4.gui3, spilled4.track = nil, nil


do
	local UI = spilled6.UI
	local C = UI.C
	local T3 = spilled6.tbl3
	local cfg = spilled6.tbl2
	local new, corner = UI.new, UI.corner
	local fontBold = UI.fontBold
	local tbl5 = spilled6.tbl5
	local tp = tbl5.tp

	local function headerDots(panel, title, builder)
		panel.title.Size = UDim2.new(1, -100, 1, 0)
		local b = UI.makeDots(panel.head, -80)
		UI.attachOptions(b, title, builder)
	end

	-- ------------------------------------------------------------------ Actions
	local actions = UI.makePanel("Actions", "Actions", 220, 0, -150)
	do
		local k = UI.kit(actions)
		k.Button("Rejoin", function()
			tbl5.kick("Kicked by FunHub")
		end, 34, "panel:Rejoin")
		k.Button("Kick Self", function()
			tbl5.kick("Kicked by FunHub")
		end, 34, "panel:Kick Self")
		k.Button("Ragdoll Self", function()
			tbl5.ragdollSelf()
		end, 34, "panel:Ragdoll Self")
		k.Button("Instant Reset", function()
			task.spawn(callback2)
		end, 34, "panel:Instant Reset")
		local _, _, techLabel = k.Button("Ragdoll Tech", function()
			task.spawn(tbl5.runTech)
		end, 34, "panel:Ragdoll Tech")
		-- dedicated one-press button: Giant Potion, then Ragdoll. Always "Ragdoll Tech" behaviour, ignores the picked mode.
		k.Button("Giant + Ragdoll", function()
			task.spawn(function()
				local prev = tbl5.techMode
				tbl5.techMode = "Ragdoll Tech"
				pcall(tbl5.runTech)
				tbl5.techMode = prev
			end)
		end, 34, "panel:Giant + Ragdoll")
		tbl5.nameTech = function()
			T3.names["panel:Ragdoll Tech"] = tbl5.techMode
			spilled4.fn7(techLabel, tbl5.techMode, "panel:Ragdoll Tech")
		end
		tbl5.nameTech()
	end

	-- ------------------------------------------------------------------ Booster
	local booster = UI.makePanel("booster", "Booster", 220, 245, 100, 12.251)
	do
		local k = UI.kit(booster)
		spilled7.on = spilled4.fn49("on")
		k.Toggle("Booster", "Booster", spilled7.on)
		k.Box("Walk Speed", "Walk Speed", 16, 200, 29.4, function(v)
			spilled4.tbl15.speed = v
		end)
		k.Box("Jump Power", "Jump Power", 20, 150, 50, function(v)
			spilled4.n80 = v
		end)
	end

	-- ------------------------------------------------------------------ Defense
	local defense = UI.makePanel("defense", "Defense", 250, -260, -40, 155.363)
	do
		local k = UI.kit(defense)
		local waveList = { "balloon", "ragdoll", "rocket", "inverse", "tiny", "jail", "jumpscare", "morph" }
		k.Toggle("Auto Defense", "Auto Defense", spilled7.autoDefense, function(opt)
			for i, name in ipairs({ "First", "Second" }) do
				opt.Pick(name, waveList, function()
					return spilled4.waves[i]
				end, function(v)
					spilled4.waves[i] = v
					cfg.set("funhub:waves", spilled4.waves)
				end)
			end
			opt.Info("Third: Laser Cape")
		end)
		k.Toggle("Anti Intruder", "Anti Intruder", spilled7.antiIntruder)
	end

	-- ------------------------------------------------------------------ Admin spammer
	spilled4.list7 = { "balloon", "tiny", "rocket", "inverse", "ragdoll", "jail", "morph", "jumpscare" }
	local semiFull = cfg.get("funhub:semiFull", {
		Semi = { balloon = true, tiny = true, rocket = true, inverse = true },
		Full = {
			balloon = true, tiny = true, rocket = true, inverse = true,
			ragdoll = true, jail = true, morph = true, jumpscare = true,
		},
	})
	local lastSpam = {}
	local function spamPlayer(player)
		local prev = lastSpam[player]
		local setName = "Semi"
		if prev and prev.set == "Semi" and prev.char == player.Character and os.clock() - prev.at < 30 then
			setName = "Full"
		end
		lastSpam[player] = { set = setName, at = os.clock(), char = player.Character }
		local sent, cooling = 0, 0
		for _, key in ipairs(spilled4.list7) do
			if semiFull[setName][key] then
				if tbl5.adminReady(key) and spilled.fn38_7(player, key) then
					sent = sent + 1
				else
					cooling = cooling + 1
				end
			end
		end
		local sub
		if sent ~= 0 then
			sub = "Sent " .. sent .. (cooling > 0 and (", " .. cooling .. " on cooldown") or "")
		else
			sub = "All on cooldown"
		end
		T3.toast(setName .. "  \194\183  " .. player.DisplayName, sent > 0, sub)
		return setName
	end

	local spammer = UI.makePanel("Admin Spammer", "Fun Admin Spammer", 300, 440, -230)
	do
		local BLACK = Color3.fromRGB(8, 12, 34)
		local ROW = Color3.fromRGB(16, 24, 58)
		local GREEN = Color3.fromRGB(40, 160, 70)
		local REDC = Color3.fromRGB(220, 80, 80)
		spammer.frame.BackgroundColor3 = BLACK
		spammer.frame.BackgroundTransparency = 0.02
		spammer.head.BackgroundColor3 = Color3.fromRGB(5, 8, 22)

		local list = new("ScrollingFrame", {
			Name = "Targets",
			Size = UDim2.new(1, 0, 0, 250),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 3,
			ScrollBarImageColor3 = C.slate,
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			LayoutOrder = UI.nextOrder(),
		}, spammer.content)
		new("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.Name }, list)
		local empty = new("TextLabel", {
			Name = "0_Empty",
			Size = UDim2.new(1, 0, 0, 30),
			BackgroundTransparency = 1,
			Text = "No targets found",
			TextColor3 = Color3.fromRGB(180, 180, 180),
			TextSize = 15,
			FontFace = spilled4.font3,
		}, list)

		local function flash(target, restore, hit, dur)
			T3.fade(target, dur or 0.1, { BackgroundColor3 = hit and GREEN or REDC })
			task.delay((dur or 0.1) + 0.08, function()
				if target.Parent then
					T3.fade(target, 0.15, { BackgroundColor3 = restore })
				end
			end)
		end

		local selectedStroke
		local rows, count = {}, 0
		local Players = game:GetService("Players")
		local function addTarget(plr)
			if plr == Players.LocalPlayer or rows[plr] then
				return
			end
			local row = new("TextButton", {
				Name = "P_" .. plr.DisplayName:lower() .. string.format("%020d", plr.UserId),
				Size = UDim2.new(1, -6, 0, 44),
				BackgroundColor3 = ROW,
				BackgroundTransparency = 0.1,
				BorderSizePixel = 0,
				Text = "",
				AutoButtonColor = false,
			}, list)
			corner(row, UDim.new(0, 8))
			local rs = new("UIStroke", {
				Color = C.slate,
				Thickness = 1.5,
				Transparency = 1,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			}, row)
			new("ImageLabel", {
				Size = UDim2.fromOffset(32, 32),
				Position = UDim2.new(0, 6, 0.5, -16),
				BackgroundTransparency = 1,
				Image = "rbxthumb://type=AvatarHeadShot&id=" .. plr.UserId .. "&w=100&h=100",
			}, row)
			new("TextLabel", {
				Size = UDim2.new(1, -50, 0, 20),
				Position = UDim2.new(0, 44, 0, 4),
				BackgroundTransparency = 1,
				Text = plr.DisplayName,
				TextColor3 = C.white,
				TextSize = 16,
				FontFace = fontBold,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
			}, row)
			new("TextLabel", {
				Size = UDim2.new(1, -50, 0, 16),
				Position = UDim2.new(0, 44, 0, 22),
				BackgroundTransparency = 1,
				Text = "(@" .. plr.Name .. ")",
				TextColor3 = Color3.fromRGB(160, 160, 160),
				TextSize = 14,
				FontFace = spilled4.font3,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
			}, row)
			row.MouseEnter:Connect(function()
				if selectedStroke ~= rs and not T3.mobile then
					rs.Transparency = 0.5
				end
			end)
			row.MouseLeave:Connect(function()
				if selectedStroke ~= rs then
					rs.Transparency = 1
				end
			end)
			row.MouseButton1Click:Connect(function()
				if selectedStroke then
					selectedStroke.Transparency = 1
				end
				selectedStroke = rs
				rs.Transparency = 0
				local set = spamPlayer(plr)
				flash(row, ROW, set == "Semi")
			end)
			rows[plr] = row
			count = count + 1
			empty.Visible = false
		end
		for _, plr in ipairs(Players:GetPlayers()) do
			addTarget(plr)
		end
		spilled6.tbl.connect(Players.PlayerAdded, addTarget)
		spilled6.tbl.connect(Players.PlayerRemoving, function(plr)
			if rows[plr] then
				rows[plr]:Destroy()
				rows[plr] = nil
				count = count - 1
				empty.Visible = count <= 0
			end
		end)

		local BTN = Color3.fromRGB(10, 16, 44)
		local btnHost = new("Frame", {
			Size = UDim2.new(1, 0, 0, 37),
			BackgroundTransparency = 1,
			LayoutOrder = UI.nextOrder(),
		}, spammer.content)
		local spamBtn = new("TextButton", {
			Name = "Spam",
			Size = UDim2.new(1, -6, 0, 33),
			BackgroundColor3 = BTN,
			BorderSizePixel = 0,
			Text = "Spam Closest",
			TextColor3 = Color3.fromRGB(210, 225, 255),
			TextSize = 18,
			FontFace = fontBold,
			AutoButtonColor = false,
			RichText = true,
		}, btnHost)
		corner(spamBtn, UDim.new(0, 10))
		spamBtn.MouseEnter:Connect(function()
			T3.fade(spamBtn, 0.15, { BackgroundColor3 = C.btn })
		end)
		spamBtn.MouseLeave:Connect(function()
			T3.fade(spamBtn, 0.2, { BackgroundColor3 = BTN })
		end)
		local function spamClosest()
			local target = fn46()
			if target then
				flash(spamBtn, BTN, spamPlayer(target) == "Semi", 0.08)
			else
				T3.toast("Spam Closest", false, "Nobody near you")
			end
		end
		spamBtn.MouseButton1Click:Connect(spamClosest)
		UI.bindKey(spamBtn, spamBtn, "Spam Closest", "panel:Spam Closest", spamClosest)

		headerDots(spammer, "Spammer Sets", function(opt)
			local head = opt.Custom(18)
			for i, name in ipairs({ "Semi", "Full" }) do
				new("TextLabel", {
					Size = UDim2.new(0, 44, 0, 18),
					Position = UDim2.new(1, i == 1 and -92 or -46, 0, 0),
					BackgroundTransparency = 1,
					Text = name,
					TextColor3 = i == 1 and Color3.fromRGB(255, 192, 67) or Color3.fromRGB(200, 95, 95),
					TextSize = 12,
					FontFace = fontBold,
				}, head)
			end
			new("TextLabel", {
				Size = UDim2.new(1, -100, 1, 0),
				Position = UDim2.new(0, 12, 0, 0),
				BackgroundTransparency = 1,
				Text = "Command",
				TextColor3 = C.mute,
				TextSize = 12,
				FontFace = fontBold,
				TextXAlignment = Enum.TextXAlignment.Left,
			}, head)
			for _, key in ipairs(spilled4.list7) do
				local row = opt.Custom(22)
				new("TextLabel", {
					Size = UDim2.new(1, -100, 1, 0),
					Position = UDim2.new(0, 12, 0, 0),
					BackgroundTransparency = 1,
					Text = key,
					TextColor3 = C.text,
					TextSize = 14,
					FontFace = fontBold,
					TextXAlignment = Enum.TextXAlignment.Left,
				}, row)
				for i, setName in ipairs({ "Semi", "Full" }) do
					local b = new("TextButton", {
						Name = setName,
						Size = UDim2.new(0, 18, 0, 18),
						Position = UDim2.new(1, i == 1 and -79 or -33, 0.5, -9),
						BorderSizePixel = 0,
						TextColor3 = C.white,
						TextSize = 12,
						FontFace = fontBold,
						AutoButtonColor = false,
					}, row)
					corner(b, UDim.new(0, 5))
					local function paint()
						local on = semiFull[setName][key]
						b.Text = on and "\226\156\147" or "X"
						b.BackgroundColor3 = on and Color3.fromRGB(40, 160, 40) or Color3.fromRGB(160, 40, 40)
					end
					b.MouseButton1Click:Connect(function()
						semiFull[setName][key] = not semiFull[setName][key]
						cfg.set("funhub:semiFull", semiFull)
						paint()
					end)
					paint()
				end
			end
		end)
	end

	-- ------------------------------------------------------------------ Quick admin
	local admin = UI.makePanel("admin", "Admin Panel", 380, 87, 120, 90)
	UI.makePlayerList(admin, {
		{ text = "\240\159\164\143", cmd = "tiny", fn = function(plr) spilled.fn38_7(plr, "tiny") end },
		{ text = "\240\159\148\146", cmd = "jail", fn = function(plr) spilled.fn38_7(plr, "jail") end },
		{ text = "\240\159\154\128", cmd = "rocket", fn = function(plr) spilled.fn38_7(plr, "rocket") end },
		{ text = "\240\159\164\184", cmd = "ragdoll", fn = function(plr) spilled.fn38_7(plr, "ragdoll") end },
		{ text = "\240\159\142\136", cmd = "balloon", fn = function(plr) spilled.fn38_7(plr, "balloon") end },
	}, { rowH = 34, btn = 32, btnText = 18, nameText = 13 })

	-- a command on cooldown glows red on every row
	task.spawn(function()
		local CD_RED = Color3.fromRGB(200, 40, 40)
		while spilled6.tbl.alive do
			if admin.frame.Visible then
				local state = {}
				local gui = fn37()
				local hasList = gui and gui:FindFirstChild("Content") and gui.Content:FindFirstChild("ScrollingFrame")
				for _, btn in ipairs(admin.frame:GetDescendants()) do
					if btn:IsA("TextButton") then
						local cmd = btn:GetAttribute("cmd")
						if cmd then
							if state[cmd] == nil then
								local ok, ready = pcall(tbl5.adminReady, cmd)
								state[cmd] = hasList and not (ok and ready) or false
							end
							local cd = state[cmd]
							if btn:GetAttribute("cd") ~= cd then
								btn:SetAttribute("cd", cd)
							end
							btn.BackgroundColor3 = cd and CD_RED or C.row
							local st = btn:FindFirstChildOfClass("UIStroke")
							if st then
								st.Color = cd and Color3.fromRGB(255, 90, 90) or C.white
							end
						end
					end
				end
			end
			task.wait(0.2)
		end
	end)

	-- ------------------------------------------------------------------ Command cooldowns
	local cooldowns = UI.makePanel("cooldowns", "Command Cooldowns", 220, -260, 60)
	do
		spilled4.tbl20 = {}
		for _, cmd in ipairs({ "rocket", "ragdoll", "balloon", "inverse", "nightvision", "jail", "control", "tiny", "jumpscare", "morph" }) do
			spilled4.tbl20[cmd] = UI.makeStatus(cooldowns.content, cmd:sub(1, 1):upper() .. cmd:sub(2))
		end
		task.spawn(function()
			while spilled6.tbl.alive do
				if cooldowns.frame.Visible then
					local gui = fn37()
					local list = gui and gui:FindFirstChild("Content") and gui.Content:FindFirstChild("ScrollingFrame")
					if list then
						for cmd, lbl in pairs(spilled4.tbl20) do
							local btn = list:FindFirstChild(cmd)
							local timer = btn and btn:FindFirstChild("Timer")
							if timer and timer.Visible then
								local m, s = timer.Text:match("(%d+):(%d+)")
								lbl.Text = m and (tostring(tonumber(m) * 60 + tonumber(s)) .. "s") or timer.Text
								lbl.TextColor3 = C.red
							else
								lbl.Text = "READY"
								lbl.TextColor3 = C.green
							end
						end
					end
				end
				task.wait(0.25)
			end
		end)
	end

	-- ------------------------------------------------------------------ Unlock base / Allow friends
	local unlock = UI.makePanel("unlock", "Unlock Base", 220, 0, 160)
	do
		local k = UI.kit(unlock)
		for floor = 1, 3 do
			k.Button("Floor " .. floor, function()
				spilled3.fn59(floor)
				T3.toast("Unlock Floor " .. floor, true)
			end, 34, "panel:Unlock Floor " .. floor, true)
		end
	end
	local allow = UI.makePanel("allow", "Allow Friends", 165, -260, 180)
	do
		local k = UI.kit(allow)
		k.Button("Allow Friends", function()
			spilled3.fn60()
			T3.toast("Allow Friends", true)
		end, 34, "panel:Allow Friends", true)
	end

	-- ------------------------------------------------------------------ Semi TP
	local semi = UI.makePanel("Semi TP", "Semi TP", 220, -500, -200)
	do
		local k = UI.kit(semi)
		local slotRow = k.Custom(38)
		local slotBody = new("Frame", { Size = UDim2.new(1, -8, 1, 0), BackgroundColor3 = C.row, BorderSizePixel = 0 }, slotRow)
		corner(slotBody, UDim.new(0, 10))
		local slotLabel = new("TextLabel", {
			Size = UDim2.new(1, -88, 1, 0),
			Position = UDim2.new(0, 44, 0, 0),
			BackgroundTransparency = 1,
			Text = "",
			TextColor3 = C.text,
			TextSize = 17,
			FontFace = UI.fontHeavy,
		}, slotBody)
		local function showSlot()
			slotLabel.Text = "Slot " .. tp.slot
		end
		for i, sym in ipairs({ "\226\136\146", "+" }) do
			local b = new("TextButton", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Size = UDim2.fromOffset(32, 28),
				Position = i == 1 and UDim2.new(0, 22, 0.5, 0) or UDim2.new(1, -22, 0.5, 0),
				BackgroundColor3 = C.btn,
				BorderSizePixel = 0,
				Text = sym,
				TextColor3 = C.white,
				TextSize = 19,
				FontFace = fontBold,
				AutoButtonColor = false,
			}, slotBody)
			corner(b, UDim.new(0, 8))
			UI.stroke(b).Transparency = 0.4
			b.MouseButton1Click:Connect(function()
				tp.slot = (tp.slot - 1 + (i == 1 and -1 or 1)) % 5 + 1
				cfg.set("funhub:semiSlot", tp.slot)
				showSlot()
			end)
		end
		showSlot()

		local _, _, stealLabel = k.Button("Steal Now", function()
			tp.steal()
		end, 34, "panel:Steal Now")
		local _, _, actLabel = k.Button("Activate", function()
			tp.activate()
		end, 34, "panel:Activate")

		local paintN = 0
		tp.paint = function(text, warn)
			if warn then
				paintN = paintN + 1
				local mine = paintN
				stealLabel.Text = text
				stealLabel.TextColor3 = C.warn
				task.delay(1.5, function()
					if paintN ~= mine then
						return
					end
					spilled4.fn7(stealLabel, "Steal Now", "panel:Steal Now")
					stealLabel.TextColor3 = C.text
				end)
			end
			if tp.active then
				if T3.names["panel:Activate"] ~= "Activated" then
					T3.names["panel:Activate"] = "Activated"
					spilled4.fn7(actLabel, "Activated", "panel:Activate")
				end
			end
		end

		headerDots(semi, "Semi TP Options", function(opt)
			opt.Toggle("Semi TP Auto Activate", "Auto activate", tp.auto)
			opt.Toggle("Semi TP Giant Potion", "Giant Potion", tp.giant)
			opt.Toggle("Semi TP Ragdoll Tech", "Auto Ragdoll Tech", tp.ragdoll)
		end)
	end

	-- ------------------------------------------------------------------ My base time
	local baseTime = UI.makePanel("My Base Time", "My Base Time", 220, 480, 200)
	do
		local k = UI.kit(baseTime)
		spilled3.info = k.Info("Base: -", 15)
		spilled4.myBaseTime = baseTime.frame
		spilled4.gui3 = cfg.get("funhub:kickAt", false)
		local picks = { "Off", "0s", "1s", "2s", "3s", "5s", "10s", "15s", "30s" }
		headerDots(baseTime, "Auto-kick", function(opt)
			opt.Pick("Auto-kick at", picks, function()
				if spilled4.gui3 then
					return spilled4.gui3 .. "s"
				end
				return "Off"
			end, function(text)
				spilled4.gui3 = tonumber(text:match("%d+")) or false
				cfg.set("funhub:kickAt", spilled4.gui3)
			end)
		end)
	end

	-- ------------------------------------------------------------------ Steal Priority (original FunHub pet list, new style)
	local priority = UI.makePanel("priority", "Steal Priority", 250, -280, -150)
	do
		local n100
		spilled.fn75_25 = function()
			return priority.frame, 7, priority.content
		end
		spilled4.fn2 = function(inst, prop, accent, fallback)
			inst[prop] = accent and C.slate or fallback
		end
		spilled4.fn70 = function(parent, h)
			return new("Frame", {
				Size = UDim2.new(1, 0, 0, h or 34),
				LayoutOrder = UI.nextOrder(),
				BackgroundColor3 = C.row,
				BackgroundTransparency = 0.35,
				BorderSizePixel = 0,
			}, parent)
		end
		local function fn81(parent, junk, size, pad)
			local sf = new("ScrollingFrame", {
				Name = "List",
				Size = size,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ScrollBarThickness = 3,
				ScrollBarImageColor3 = C.slate,
				CanvasSize = UDim2.new(),
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
			}, parent)
			new("UIListLayout", { Padding = UDim.new(0, pad), SortOrder = Enum.SortOrder.LayoutOrder }, sf)
			return sf, (bit32.bxor(junk, 353988120))
		end
	local function fn87(num3)
		local n101 = bit32.band(1167990891, num3)

		local tbl21 = {
			["Headless Horseman"] = 1,
			["Strawberry Elephant"] = 2,
			Meowl = 3,
			["Skibidi Toilet"] = 4,
			["John Pork"] = 5,
		}

		local n102 = num3 + 1053744979
		local n103 = n102 % 4294967296 - n102 % 4294967296 % 1
		local n104 = n101
		local function fn88(F,L)return string.format("<font color=\"rgb(%d,%d,%d)\">%s</font>",L.R*255,L.G*255,L.B*255,F);end

		local fn89 = (function(value, callback4) return function(L)local s=L:lower();if s:find("rainbow")then local G= table.pack (Color3.fromHSV(os.clock()*0.4%1,0.7,1));return  fn88 (L, (function(L)return  unpack (L,1,L.n);end) (G));end;local G=ipairs;for T,O in G( value )do if s:find(O[1])then local e,G=O[2],O[3];T= table.pack ( callback4 (e,G,O[4]));return  fn88 (L, (function(L)return  unpack (L,1,L.n);end) (T));end;end;s= table.pack ( callback4 (255,200,80));return  fn88 (L, (function(L)return  unpack (L,1,L.n);end) (s));end end)({
			{ "eclipse", 255, 212, 40 },
			{ "gold", 255, 215, 0 },
			{ "diamond", 100, 185, 255 },
			{ "cyber", 0, 220, 200 },
			{ "phantom", 210, 210, 230 },
			{ "cursed", 230, 60, 60 },
			{ "divine", 255, 240, 100 },
			{ "heaven", 180, 220, 255 },
			{ "galaxy", 170, 80, 255 },
			{ "bloodrot", 210, 50, 50 },
			{ "crystal", 255, 160, 200 },
			{ "lava", 255, 90, 20 },
			{ "candy", 255, 150, 200 },
			{ "ying", 240, 240, 240 },
			{ "pink", 255, 140, 180 },
		}, spilled4.color)

		local n105 = n101 - 4144972787
		local stealPriority, num4, v90 = spilled.fn75_25("Steal Priority", n105 % 4294967296 - n105 % 4294967296 % 1, 226, UDim2.new(0.5, -400, 0.5, -150))
		local F2 = "All"
		local tbl22 = {}
		local n106 = n103 + 3758096384
		local n107 = n106 % 4294967296 - n106 % 4294967296 % 1
		local list9 = {}

		local gui8 = {
			Name = "Tabs",
			Size = UDim2.new(1, 0, 0, 22),
			LayoutOrder = 1,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 0,
			CanvasSize = UDim2.new(),
		}

		gui8.AutomaticCanvasSize = Enum.AutomaticSize.X
		gui8.ScrollingDirection = Enum.ScrollingDirection.X
		local ScrollingFrame = spilled6.fn("ScrollingFrame", gui8, v90)

		spilled6.fn("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, 4),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}, ScrollingFrame)

		local gui9 = spilled4.fn70(v90, 26)
		local TextBox, gui10

		while true do
			gui9.LayoutOrder = 2
			spilled6.fn3(gui9, UDim.new(0, 10))
			local label4 = {}

			if spilled6.fn then
				label4.Name = "Search"
				label4.Size = UDim2.new(1, -20, 1, 0)
				label4.Position = UDim2.new(0, 10, 0, 0)
				label4.BackgroundTransparency = 1
				label4.Text = ""
				label4.PlaceholderText = "Search pets"
				label4.PlaceholderColor3 = spilled6.theme.mute
				label4.TextColor3 = spilled6.theme.text
				label4.TextSize = 13
				label4.FontFace = spilled4.font3
				label4.TextXAlignment = Enum.TextXAlignment.Left
				n104 = bit32.bxor(n104, num4)
			end

			label4.ClearTextOnFocus = false
			TextBox = spilled6.fn("TextBox", label4, gui9)
			gui10 = {}
			break
		end

		gui10.Name = "Holder"
		gui10.Size = UDim2.new(1, 0, 0, 250)
		gui10.LayoutOrder = 3
		gui10.BackgroundTransparency = 1
		local Frame16 = spilled6.fn("Frame", gui10, v90)
		local n108 = n107 + num4
		local n109 = n108 % 4294967296 - n108 % 4294967296 % 1
		local gui11, num5 = fn81(Frame16, bit32.bxor(num4, 530658803), UDim2.new(1, 0, 1, 0), 4)
		gui11.Name = "Pets"
		local n110 = n109 + num5
		local n111 = n110 % 4294967296 - n110 % 4294967296 % 1

		local TextLabel3 = spilled6.fn("TextLabel", {
			Size = UDim2.new(1, 0, 0, 42),
			BackgroundTransparency = 1,
			Text = "Nothing to steal right now",
			TextColor3 = spilled6.theme.mute,
			TextSize = 13,
			FontFace = spilled4.font3,
			LayoutOrder = -99999,
		}, gui11)

		local _upv331 = TextBox
		local function fn90()local F,s,G= _upv331 .Text:lower(),pairs,false;for L,T in s( tbl22 )do L=(F==""or T.pet.name:lower():find(F,1,true)~=nil)and( F2 =="All"or T.pet.plot.Name== F2 );G,T.tile.Visible=G or L,L;end; TextLabel3 .Visible=not G;end
		TextBox:GetPropertyChangedSignal("Text"):Connect(fn90)
		local _upv332 = spilled4.fn2
		local _upv333 = spilled6.theme
		local _upv334 = spilled4.color
		local _upv335 = spilled6.theme
		local function fn91(F) F2 =F;local L=pairs;for T,O in L( list9 )do  _upv332 (O,"BackgroundColor3",T==F, _upv333.row );O.TextColor3=T==F and  _upv334 (255,255,255)or  _upv335.mute ;end; fn90 ();end
		local _upv336 = spilled6.fn
		local _upv337 = spilled4.font
		local _upv338 = spilled6.fn3
		local function fn92(G,T,O)if not( list9 [G])then local D= _upv336 ("TextButton",{Name="Tab",Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,BorderSizePixel=0,TextSize=12,FontFace= _upv337 ,AutoButtonColor=false}, ScrollingFrame ); _upv338 (D,UDim.new(1,0)); _upv336 ("UIPadding",{PaddingLeft=UDim.new(0,10),PaddingRight=UDim.new(0,10)},D);D.MouseButton1Click:Connect(function() fn91 ( F2 ==G and"All"or G);end); list9 [G]=D;end; list9 [G].Text, list9 [G].LayoutOrder=T,O;end
		local _upv339 = spilled4.fn17
		local function fn93()local F,G,T= _upv339 (),{},{All=true};for L,O in ipairs(workspace.Plots:GetChildren())do L=O~=F and O:FindFirstChild("PlotSign");local D=L and(L:FindFirstChild("SurfaceGui"));L=D and(D:FindFirstChildWhichIsA("TextLabel",true));if L then if L.Text~=""then if L.Text~="Empty Base"then G[#G+1]={O.Name,(L.Text:gsub("'s [Bb]ase$",""))};end;end;end;end;table.sort(G,function(L,O)return L[2]<O[2];end); fn92 ("All","All",0);F=ipairs;for L,O in F(G)do T[O[1]]=true; fn92 (O[1],O[2],L);end;F=pairs;for L,N in F( list9 )do if not(T[L])then N:Destroy(); list9 [L]=nil;end;end; fn91 (T[ F2 ]and  F2 or"All");end
		local _upv340 = spilled6.tbl5
		local _upv341 = spilled4.fn12
		local _upv342 = spilled6.fn
		local function fn94(F)
			local Q = F.pet
			local models = game:GetService("ReplicatedStorage"):FindFirstChild("Models")
			local animals = models and models:FindFirstChild("Animals")
			local world = _upv340.petModel(Q.plot, Q.at)
			local src = (world and world.Name == Q.name and world) or (animals and animals:FindFirstChild(Q.name))
			if not src and world and (F.tries or 0) >= 3 then src = world end -- last resort after retries
			if not src then return false end
			local G = src:Clone()
			if not G then return false end
			for _, ch in ipairs(F.view:GetChildren()) do ch:Destroy() end -- wipe previous model/camera
			for _, L in ipairs(_upv341(G)) do
				if L:IsA("BasePart") then
					L.Anchored = true
				elseif L:IsA("LuaSourceContainer") or L:IsA("ParticleEmitter") or L:IsA("Trail") or L:IsA("Beam") or L:IsA("AnimationController") or L:IsA("Humanoid") then
					L:Destroy()
				end
			end
			G:PivotTo(CFrame.new())
			local cam = _upv342("Camera", { FieldOfView = 40 }, F.view)
			G.Parent, F.view.CurrentCamera = F.view, cam
			local cf, size = G:GetBoundingBox()
			local dist = math.max(size.Magnitude / 2, 1) / 0.36397023426620234 * 1.1
			cam.CFrame = CFrame.lookAt(cf.Position + Vector3.new(dist * 0.35, size.Y * 0.25, dist * 0.94), cf.Position)
			return true
		end
		local _upv343 = spilled4.tbl16
		local _upv344 = spilled6.tbl3
		local _upv345 = spilled6.theme
		local _upv346 = spilled6.theme
		local function fn95(F)local Q=F.pet.sig== _upv343.sig ;if F.on==Q then return;end;F.on=Q;F.mark.Visible=Q;F.name.Size=UDim2.new(1,Q and-76 or-54,0,16); _upv344.fade (F.tile,0.15,{BackgroundColor3=Q and  _upv345.hover or  _upv346.row ,BackgroundTransparency=Q and 0 or 0.35});end
		local _upv347 = spilled4.fn70
		local _upv348 = spilled6.fn3
		local _upv349 = spilled6.fn
		local _upv350 = spilled6.theme
		local _upv351 = spilled4.color
		local _upv352 = spilled6.theme
		local _upv353 = spilled4.font
		local _upv354 = spilled4.fn2
		local _upv355 = spilled6.theme
		local _upv356 = spilled6.tbl3
		local _upv357 = spilled6.tbl3
		local _upv358 = spilled6.tbl3
		local _upv359 = spilled4.tbl16
		local _upv360 = spilled4.tbl16
		local _upv361 = spilled4.tbl16
		local function fn96(k)local w={pet=k};w.tile= _upv347 ( gui11 , 42 );w.tile.Name,w.tile.Size="Pet",UDim2.new(1,-6,0, 42 ); _upv348 (w.tile,UDim.new(0,10));w.view= _upv349 ("ViewportFrame",{Size=UDim2.fromOffset(34,34),Position=UDim2.fromOffset(5,4),BackgroundColor3= _upv350.bg ,BackgroundTransparency=0.4,BorderSizePixel=0,Ambient= _upv351 (255,255,255),LightColor= _upv351 (255,255,255)},w.tile); _upv348 (w.view,UDim.new(0,8));local function L(N,e)local n,c={Size=UDim2.new(1,-54,0,16),Position=UDim2.fromOffset(46,N),BackgroundTransparency=1,Text="",RichText=true,TextColor3= _upv352.text ,TextSize=e,FontFace= _upv353 ,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd},w.tile;return  _upv349 ("TextLabel",n,c);end;w.name,w.info=L(5,13),L(21,11);w.icons= _upv349 ("Frame",{Name="Icons",AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-8,0,23),Size=UDim2.fromOffset(0,12),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1},w.tile); _upv349 ("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,2)},w.icons);w.mark= _upv349 ("TextLabel",{Name="Mark",AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-8,0,5),Size=UDim2.fromOffset(15,15),BorderSizePixel=0,Text="\226\156\147",TextColor3= _upv351 (255,255,255),TextSize=11,FontFace= _upv353 ,Visible=false},w.tile); _upv348 (w.mark,UDim.new(1,0)); _upv354 (w.mark,"BackgroundColor3",true, _upv355.row );L= _upv349 ("TextButton",{Name="Row",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",AutoButtonColor=false,ZIndex=4},w.tile);local function N()if not _upv356.mobile then  _upv357.fade (w.tile,0.15,{BackgroundTransparency=0});end;end;L.MouseEnter:Connect(N);local function N()local e,Q,s= _upv358.fade ,w.tile,{};s.BackgroundTransparency=w.on and 0 or 0.35;e(Q,0.2,s);end;L.MouseLeave:Connect(N);local function N()if w.pet.sig== _upv359.sig then  _upv360.pick ("","");else  _upv361.pick (w.pet.sig,w.pet.name);end;local e=pairs;for Q,Q in e( tbl22 )do  fn95 (Q);end;end;L.MouseButton1Click:Connect(N); tbl22 [k.sig]=w;return w;end

		local TextButton6 = spilled6.fn("TextButton", {
			Name = "Jump",
			AnchorPoint = Vector2.new(0.5, 1),
			Position = UDim2.new(0.5, 0, 1, -3),
			Size = UDim2.new(1, -20, 0, 20),
			BorderSizePixel = 0,
			Text = "",
			TextColor3 = Color3.new(1, 1, 1),
			TextSize = 12,
			FontFace = spilled4.font,
			AutoButtonColor = false,
			Visible = false,
			ZIndex = 5,
			TextTruncate = Enum.TextTruncate.AtEnd,
		}, Frame16)

		spilled6.fn3(TextButton6, UDim.new(1, 0))
		spilled4.fn2(TextButton6, "BackgroundColor3", true, spilled6.theme.row)
		local mouseButton1Click2 = TextButton6.MouseButton1Click
		local connect4 = mouseButton1Click2.Connect
		local _upv362 = spilled4.tbl16
		local _upv363 = spilled6.tbl3
		local function fn97()local F= tbl22 [ _upv362.sig ];if F then local L,N= _upv363.fade ,{};N.CanvasPosition=Vector2.new(0,math.max(0,F.tile.AbsolutePosition.Y- gui11 .AbsolutePosition.Y+ gui11 .CanvasPosition.Y-8));L( gui11 ,0.28,N);end;end
		connect4(mouseButton1Click2, fn97)
		local _upv364 = spilled4.v56
		local _upv365 = spilled4.tbl16
		local _upv366 = spilled4.tbl16
		local _upv367 = spilled4.tbl16
		local _upv368 = spilled4.tbl16
		local _upv369 = spilled4.tbl16
		local _upv370 = spilled6.tbl5
		local _upv371 = spilled4.color
		local _upv372 = spilled6.theme
		local _upv373 = spilled6.theme
		local _upv374 = spilled6.theme
		local _upv375 = spilled6.fn
		local stableInfo, mutCache = {}, {}
		local function fn98()
			local F, c = _upv364(), {}
			local now = os.clock()
			if now - (_upv365.at or -9) > 0.45 then _upv365.learn(F) end
			_upv366.find(F)
			local infoT = _upv369.info
			-- overhead info flickers; keep the last known info per sig so value/rarity (= sort key) never drops to 0
			local gi, vals = {}, {}
			for _, p in ipairs(F) do
				local g = infoT[p.sig]
				if g then stableInfo[p.sig] = g else g = stableInfo[p.sig] end
				gi[p.sig] = g
				vals[p.sig] = g and g.value or 0
			end
			-- total order (value, name, sig) -> table.sort can't shuffle equal values anymore
			table.sort(F, function(a, b)
				local va, vb = vals[a.sig], vals[b.sig]
				if va ~= vb then return va > vb end
				if a.name ~= b.name then return a.name < b.name end
				return a.sig < b.sig
			end)
			for R, f in ipairs(F) do
				local L = tbl22[f.sig] or fn96(f)
				local g = gi[f.sig]
				local rar = g and g.rarity or ""
				local mut = g and g.mutation or ""
				if not g then
					local mc = mutCache[f.sig]
					if not mc or now - mc.t > 3 then
						local model = _upv370.petModel(f.plot, f.at)
						mc = { t = now, v = model and tostring(model:GetAttribute("Mutation") or "") or "" }
						mutCache[f.sig] = mc
					end
					mut = mc.v
				end
				if mut == "None" or mut == "Default" then mut = "" end
				local isOg, isSecret = rar == "og", rar:find("secret") ~= nil
				c[f.sig] = true
				L.pet = f
				local col = isOg and _upv371(255, 216, 48) or isSecret and _upv371(255, 255, 255) or _upv372.text
				if L.name.Text ~= f.name then L.name.Text = f.name end
				if L.name.TextColor3 ~= col then L.name.TextColor3 = col end
				local infoTxt = (g and fn88(g.money, _upv371(130, 255, 140)) or fn88("...", _upv373.mute))
					.. (mut ~= "" and (fn88("  \194\183  ", _upv374.mute) .. fn89(mut)) or "")
				if L.infoTxt ~= infoTxt then L.infoTxt = infoTxt; L.info.Text = infoTxt end
				local traits = g and g.traits or {}
				local tkey = table.concat(traits, "|")
				if tkey ~= L.shown then
					L.shown = tkey
					for _, ch in ipairs(L.icons:GetChildren()) do
						if ch:IsA("ImageLabel") then ch:Destroy() end
					end
					for i, img in ipairs(traits) do
						if i <= 5 then
							_upv375("ImageLabel", { Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1, Image = img, ScaleType = Enum.ScaleType.Fit }, L.icons)
						end
					end
					L.info.Size = UDim2.new(1, -54 - math.min(#traits, 5) * 14, 0, 16)
				end
				local order = tbl21[f.name] and (tbl21[f.name] - 10000) or ((isOg and 0 or isSecret and 1 or 2) * 10000 + R)
				if L.tile.LayoutOrder ~= order then L.tile.LayoutOrder = order end
				fn95(L)
			end
			for sig, T in pairs(tbl22) do
				if not c[sig] then T.tile:Destroy(); tbl22[sig] = nil end
			end
			for sig in pairs(stableInfo) do if not c[sig] then stableInfo[sig] = nil end end
			for sig in pairs(mutCache) do if not c[sig] then mutCache[sig] = nil end end
			fn90()
		end
		local _upv376 = spilled6.tbl3
		local _upv377 = spilled4.tbl16
		local _upv378 = spilled6.tbl3
		local _upv379 = spilled4.tbl16
		local function fn99()
			local F = gui11.AbsolutePosition.Y
			local O = F + gui11.AbsoluteSize.Y
			local budget, k = 3, nil
			local tileH = 42 * _upv376.size
			local now = os.clock()
			for L, w in pairs(tbl22) do
				local N = w.tile.AbsolutePosition.Y
				local vis = w.tile.Visible and N + tileH > F and N < O
				if w.view.Visible ~= vis then w.view.Visible = vis end
				-- (re)draw avatar whenever the tile's pet changed or the last attempt failed; max 3 draws per pass
				if vis and w.drawnKey ~= w.pet.name and budget > 0 and now >= (w.retryAt or 0) then
					budget -= 1
					w.tries = (w.tries or 0) + 1
					local ok, res = pcall(fn94, w)
					if ok and res then w.drawnKey = w.pet.name; w.tries = 0 else w.retryAt = now + 1.5 end
				end
				if L == _upv377.sig and w.tile.Visible then
					local D = N + tileH < F + 4 and "\226\150\178" or N > O - 4 and "\226\150\188"
					k = D or nil
				end
			end
			TextButton6.Visible, TextButton6.Text = k ~= nil, (k or "") .. "  " .. _upv379.name
		end
		local function fn100() fn93 (); fn98 (); fn99 ();end
		local signal2 = stealPriority:GetPropertyChangedSignal("Visible")
		local connect5 = signal2.Connect
		local function fn101()if  stealPriority .Visible then if workspace:FindFirstChild("Plots")then  fn100 ();end;end;end
		connect5(signal2, fn101)
		local spawn2 = task.spawn
		local _upv380 = spilled6.tbl
		local function fn102()
			local tick = 0
			while _upv380.alive do
				if stealPriority.Visible and workspace:FindFirstChild("Plots") then
					if tick % 40 == 0 then pcall(fn93) end -- tabs, ~6s
					if tick % 3 == 0 then pcall(fn98) end -- pet list, ~0.45s
					pcall(fn99)
					tick += 1
				end
				task.wait(0.15)
			end
		end
		gui11:GetPropertyChangedSignal("CanvasPosition"):Connect(function() pcall(fn99) end)
		spawn2(fn102)
		n100 = bit32.bxor(n111, 1324651484)
	end


		fn87(74880174)
	end

	-- ------------------------------------------------------------------ Autograb progress bar
	do
		local grab = new("Frame", {
			Name = "AutograbProgress",
			Size = UDim2.new(0, 200, 0, 40),
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, 132),
			BackgroundColor3 = C.bg,
			BackgroundTransparency = 0.1,
			BorderSizePixel = 0,
			Active = true,
			Visible = false,
		}, UI.panelGui)
		corner(grab, UDim.new(0, 14))
		UI.stroke(grab, 196.03)
		local nameLbl = new("TextLabel", {
			Size = UDim2.new(1, -72, 0, 16),
			Position = UDim2.new(0, 12, 0, 7),
			BackgroundTransparency = 1,
			Text = "",
			TextColor3 = C.white,
			TextSize = 14,
			FontFace = fontBold,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
		}, grab)
		local pctLbl = new("TextLabel", {
			Size = UDim2.new(0, 44, 0, 16),
			Position = UDim2.new(1, -56, 0, 7),
			BackgroundTransparency = 1,
			Text = "",
			TextColor3 = C.white,
			TextSize = 13,
			FontFace = fontBold,
			TextXAlignment = Enum.TextXAlignment.Right,
		}, grab)
		local barTrack = new("Frame", {
			Size = UDim2.new(1, -24, 0, 6),
			Position = UDim2.new(0, 12, 1, -13),
			BackgroundColor3 = C.track,
			BorderSizePixel = 0,
		}, grab)
		corner(barTrack, UDim.new(1, 0))
		local fill = new("Frame", { Name = "Fill", Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = C.sel, BorderSizePixel = 0 }, barTrack)
		corner(fill, UDim.new(1, 0))
		UI.makeDraggable(grab, grab, "funhub:pos:Autograb Progress")

		local green = Color3.fromRGB(45, 190, 95)
		-- original signature: (text, progress, mode, secs). the 3rd arg is the grab mode string, not a number
		tbl5.grabUI = function(text, progress, _, secs)
			grab.Visible = text ~= nil
			if not text then
				return
			end
			progress = tonumber(progress) or 0
			local full = progress >= 1
			nameLbl.Text = text
			nameLbl.TextColor3 = full and green or (progress > 0 and C.white or C.mute)
			pctLbl.Text = secs and string.format("%.1fs", secs) or (progress > 0 and (math.floor(progress * 100) .. "%") or "")
			pctLbl.TextColor3 = full and green or C.mute
			fill.Size = UDim2.fromScale(progress, 1)
			if fill:GetAttribute("Taking") ~= full then
				fill:SetAttribute("Taking", full)
				fill.BackgroundColor3 = full and green or C.sel
			end
		end
	end
end

-- base-time watcher (old logic, verbatim): reads spilled4.myBaseTime / spilled3.info / spilled4.gui3
	spilled7.callback4 = (function(arg, callback4, gui8, label5, arg2) return function()local F,T;while  arg .alive do local L= callback4 ();local N=L and( gui8 .Visible or  spilled4.gui3 );if N then F=if if F then not F:IsDescendantOf(L)else not F then L:FindFirstChild("RemainingTime",true)else F;local L=F and F.Text:gsub("<[^>]*>","")or"";local F,N=L:match("(%d+):(%d+)");local e=F and F*60+N or tonumber(L:match("%d+")); label5 .Text="Base: "..(L~=""and L or"-");if  spilled4.gui3 then if e then if T then if T> spilled4.gui3 then if e<= spilled4.gui3 then  arg2 .kick("FunHub: your base timer reached ".. spilled4.gui3 .."s");end;end;end;end;end;T=e;else T=nil;end;task.wait(0.1);end;end end)(spilled6.tbl, spilled4.fn17, spilled4.myBaseTime, spilled3.info, spilled6.tbl5)
task.spawn(spilled7.callback4)


-- ============================================================================
-- REGISTRATION: wires every FunHub feature into the new GUI layout
-- ============================================================================
	spilled7.v99 = (function(callback5, arg, arg2) return function(N)local e,Q=game:GetService("CoreGui"),{};local function s(G,T)local O=Q[G];local D=O.group;if if D then O.group.Parent~=T else not D then O.group= callback5 ("CanvasGroup",{Name="FunHubFade",Size=UDim2.fromScale(1,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,GroupTransparency=0.5,ZIndex=2},T);end;for K,K in ipairs(T:GetChildren())do if K.ClassName=="Frame"then K.Parent=O.group;end;end;D=G:FindFirstChild("Backdrop",true);if D then if D.Visible then D.Visible=false;O.cover=D;end;end;G.DisplayOrder=900;O.open=true;local D=G:FindFirstChild("ShadowHost",true)or T;if O.host==D then return;end;O.host=D;if D.Position.Y.Offset<16 then return;end;local function G()if D.Position.Y.Offset~=0 then D.Position=UDim2.fromScale(0.5,0.5);end;if D:IsA("CanvasGroup")then if D.GroupTransparency~=0 then D.GroupTransparency=0;end;end;end;G();N(D:GetPropertyChangedSignal("Position"):Connect(G));if D:IsA("CanvasGroup")then N(D:GetPropertyChangedSignal("GroupTransparency"):Connect(G));end;end;local function G(T)local O=Q[T];if not(O.open)then return;end;local D=O.group;if D.Parent then for K,K in ipairs(D:GetChildren())do K.Parent=D.Parent;end;end;D:Destroy();if O.cover then if O.cover.Parent then O.cover.Visible=true;end;end;T.DisplayOrder=O.order;Q[T]={order=O.order};end;local function T(O)if O.Name=="FoundationOverlay"then if O:IsA("ScreenGui")then Q[O]={order=O.DisplayOrder};end;end;end;N(function() arg .Active=false;for O in pairs(Q)do pcall(G,O);end;end);N(e.ChildAdded:Connect(T));for O,O in ipairs(e:GetChildren())do T(O);end;N( arg2 .RenderStepped:Connect(function()local L=false;for N in pairs(Q)do local e=N:FindFirstChild("SheetContainer",true);if N.Parent then if e and(e:FindFirstChild("BuyButton",true)or e:FindFirstChild("ProductDetailsContainer",true))then s(N,e);L=true;else G(N);end;else Q[N]=nil;end;end;if  arg .Active~=L then  arg .Active=L;end;end));end end)(spilled6.fn, spilled4.Frame, spilled4.RunService)
spilled6.tbl5.buyPrompt = spilled4.fn11(0, spilled7.v99)

do
	local UI = spilled6.UI
	local api = UI.api
	local T3 = spilled6.tbl3
	local cfg = spilled6.tbl2
	local tbl5 = spilled6.tbl5
	local new, corner = UI.new, UI.corner
	local C, fontBold = UI.C, UI.fontBold

	-- ============================== Main ==============================
	local s = api("Main", "Instant Steal")
	s.Panel("Actions Panel", "Actions")
	s.Panel("Semi TP", "Semi TP")

	s = api("Main", "Stealing")

	-- autograb has no master row in the new GUI: Nearest drives it
	spilled4.tbl16.set = UI.state("Autograb", tbl5.autograb)
	spilled4.tbl16.fire = function(mode)
		local was = cfg.get("on:Autograb", false) and spilled4.tbl16.mode == mode
		local now = not was
		spilled4.tbl16.mode = mode
		cfg.set("funhub:grabMode", mode)
		spilled4.tbl16.set(now)
		local openPanel
		if was then
			openPanel = now
		else
			openPanel = mode == "priority"
		end
		if UI.panels.priority then
			UI.panels.priority.setOpen(openPanel)
		end
		T3.toast(mode == "nearest" and "Nearest" or "Priority", now)
	end
	s.Switch("Priority", {
		get = function()
			return cfg.get("on:Autograb", false) == true and spilled4.tbl16.mode == "priority"
		end,
		fire = function()
			spilled4.tbl16.fire("priority")
		end,
	}, nil, true)
	s.Switch("Nearest", {
		get = function()
			return cfg.get("on:Autograb", false) == true and spilled4.tbl16.mode == "nearest"
		end,
		fire = function()
			spilled4.tbl16.fire("nearest")
		end,
	}, nil, true)
	s.Panel("Unlock Base", "unlock")
	s.Toggle("Auto Giant Potion", spilled3.v54)
	s.Toggle("Auto Ragdoll Tech", spilled3.v55, function(opt)
		opt.Toggle("Ragdoll Tech Uses Tiny", "Also Use Tiny", function(v)
			spilled4.flag5 = v
		end)
	end)
	s.Toggle("Giant Potion Speed", spilled4.fn49("giant"), function(opt)
		opt.Box("Giant Speed Amount", "Speed", 10, 200, 34.5, function(v)
			spilled4.tbl15.giantSpeed = v
		end)
	end)

	s = api("Main", "Optimizer")
	s.Toggle("FPS Boost", spilled3.v12)
	s.Toggle("Game Stretcher", spilled3.v13)
	s.Slider("Camera FOV", 30, 120, 70, function(fov)
		tbl5.fov = fov
		if tbl5.stretched then
			return
		end
		workspace.CurrentCamera.FieldOfView = fov
	end)

	-- ============================== Visual ==============================
	s = api("Visual", "Visual")
	s.Toggle("X-Ray", spilled3.v11, function(opt)
		opt.Slider("X-Ray Amount", "Amount", 0, 100, 50, function(v)
			spilled3.n5 = v / 100
			if spilled4.fn19 then
				spilled4.fn19()
			end
		end)
	end)
	s.Toggle("See Through", tbl5.seeThrough)
	s.Toggle("Anti Bee", spilled3.v14)
	s.Toggle("Console Look", tbl5.console.set, function(opt)
		opt.Pick("Style", { "PlayStation", "Xbox" }, function()
			return tbl5.console.style
		end, function(style)
			tbl5.console.style = style
			cfg.set("funhub:console", style)
			if tbl5.console.redraw then
				tbl5.console.redraw()
			end
		end)
	end)
	s.Toggle("FreeCam", spilled7.v43)

	s = api("Visual", "ESP")
	s.Toggle("Player ESP", spilled3.v5)
	s.Toggle("Brainrot ESP", spilled3.v57, function(opt)
		for _, key in ipairs(spilled3.options) do
			local _, body = opt.Button(key, function(_, body)
				spilled4.rarities[key] = (not spilled4.rarities[key]) and true or nil
				cfg.set("funhub:rarities", spilled4.rarities)
				UI.setSelected(body, spilled4.rarities[key])
			end, 28)
			UI.setSelected(body, spilled4.rarities[key])
		end
	end)
	s.Toggle("Clone ESP", spilled3.v7)
	s.Toggle("Timer ESP", spilled7.timerESP)
	s.Toggle("Mine ESP", spilled3.v8)
	s.Toggle("Friend Panel ESP", spilled3.v6)
	s.Toggle("Delivery ESP", spilled7.deliveryESP)
	s.Toggle("Turrets ESP", spilled3.v9)

	-- ============================== Player ==============================
	s = api("Player", "Movement")
	s.Toggle("Anti Ragdoll", function(on)
		fn35(on)
	end)
	s.Panel("Booster Panel", "booster")
	spilled4.fn50 = s.Toggle("Carpet Speed", spilled3.fn51, function(opt)
		opt.Slider("Carpet Speed Amount", "Speed", 100, 210, 175, function(v)
			spilled4.n81 = v
		end)
	end)
	s.Toggle("Instant Carpet Speed", spilled3.v52)
	s.Toggle("Infinite Jump", spilled3.v53)

	s = api("Player", "Exploit")
	s.Toggle("Auto Reset On Balloon", spilled.fn48_9(0, "jump higher"))
	s.Toggle("Auto Reset On Jail", spilled.fn48_9(0, "trapped for 10 seconds"))
	s.Toggle("Anti Turret", spilled3.v10)
	s.Toggle("Aimbot", spilled3.v64)
	s.Toggle("Anti Websling", spilled7.v41)
	s.Toggle("Anti Admin Panel", spilled7.v37)
	s.Toggle("Anti Gummy Bear", spilled7.v39)
	s.Toggle("Backpack Lock", spilled3.v65)

	-- ============================== Utils ==============================
	s = api("Utils", "Admin Panel")
	s.Panel("Admin Spammer", "Admin Spammer")
	s.Panel("Quick Admin Panel", "admin")
	s.Panel("Command Cooldowns", "cooldowns")

	s = api("Utils", "Protection")
	s.Panel("Defense Panel", "defense")
	s.Toggle("Base Alarm", spilled7.v45)
	s.Panel("Allow Friends Panel", "allow")
	s.Panel("My Base Time", "My Base Time")
	s.Toggle("Auto Kick On Steal", spilled7.v47)
	s.Toggle("Quick Pickup", spilled3.v66)

	s = api("Utils", "Tech and Carpet")
	s.Choice("Tech", tbl5.techs, function()
		return tbl5.techMode
	end, tbl5.pickTech)
	s.Choice("Carpet Type", tbl5.mounts, function()
		return tbl5.mount
	end, tbl5.pickMount)

	s = api("Utils", "Hide")
	s.Toggle("Trade Region Block", tbl5.tradeBlock)
	s.Toggle("Hide Trade Plaza", tbl5.hidePlaza)
	s.Toggle("Hide Admin Panel", tbl5.hideAdmin)

	s = api("Utils", "Other")
	if cfg.get("on:Anti Crash") == nil then
		cfg.set("on:Anti Crash", true)
	end
	s.Toggle("Anti Crash", tbl5.antiCrash)
	s.Toggle("Logger Protector", tbl5.logger)
	s.Toggle("Hide GUI", tbl5.hideGui, function(opt)
		local row = opt.Custom(30)
		local body = new("Frame", { Size = UDim2.new(1, -8, 1, 0), BackgroundColor3 = C.row, BorderSizePixel = 0 }, row)
		corner(body, UDim.new(0, 10))
		local box = new("TextBox", {
			Name = "Item",
			Size = UDim2.new(1, -20, 1, 0),
			Position = UDim2.new(0, 10, 0, 0),
			BackgroundTransparency = 1,
			Text = "",
			PlaceholderText = "Type an item...",
			PlaceholderColor3 = C.mute,
			TextColor3 = C.text,
			TextSize = 14,
			FontFace = fontBold,
			TextXAlignment = Enum.TextXAlignment.Left,
			ClearTextOnFocus = false,
		}, body)
		local hint = opt.Info("Press Enter to add", 12)

		local known, rowFrames = {}, {}
		local function scanItems()
			local seen = {}
			known = {}
			local sources = {
				game:GetService("ReplicatedStorage"):FindFirstChild("Items") or false,
				spilled6.localPlayer:FindFirstChild("Backpack") or false,
				spilled6.localPlayer.Character or false,
			}
			for _, src in ipairs(sources) do
				for _, child in ipairs(src and src:GetChildren() or {}) do
					if child:IsA("Tool") and not seen[child.Name] then
						seen[child.Name] = true
						known[#known + 1] = child.Name
					end
				end
			end
		end

		local rebuild
		rebuild = function()
			for _, f in ipairs(rowFrames) do
				f:Destroy()
			end
			rowFrames = {}
			for i, item in ipairs(tbl5.hideItems) do
				local _, b = opt.Button(item .. "  \195\151", function()
					table.remove(tbl5.hideItems, i)
					cfg.set("funhub:hideItems", tbl5.hideItems)
					rebuild()
				end, 26)
				rowFrames[#rowFrames + 1] = b.Parent
			end
		end

		box.Focused:Connect(scanItems)
		box:GetPropertyChangedSignal("Text"):Connect(function()
			local guess = T3.guess(box.Text, known)
			hint.Text = box.Text ~= "" and ("Enter = " .. (guess or box.Text)) or "Press Enter to add"
		end)
		box.FocusLost:Connect(function(enter)
			if not enter then
				return
			end
			local text = box.Text:gsub("^%s+", ""):gsub("%s+$", "")
			if text == "" then
				return
			end
			local pick = T3.guess(text, known) or text
			if not table.find(tbl5.hideItems, pick) then
				tbl5.hideItems[#tbl5.hideItems + 1] = pick
				cfg.set("funhub:hideItems", tbl5.hideItems)
			end
			box.Text = ""
			rebuild()
		end)
		rebuild()
	end)

	-- always-on features
	spilled7.fn36(true)
	tbl5.antiDrop(true)
	tbl5.buyPrompt(true)

	UI.selectTab(math.clamp(tonumber(cfg.get("funhub:tab", 1)) or 1, 1, 4))
	UI.refresh()
end

return spilled4.funHub
