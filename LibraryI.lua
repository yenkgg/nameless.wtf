-- krypton.luau · profile:heavylocal
_0xV = function()
    do
        local _0xN = 0
        while false do
            _0xN = _0xN + 1
        end
    end
    local _0xJ = (function()
        local x = 0
        for i = 1, 10 do
            x = x + i
        end
        return x
    end)()
    if false then
        print(_0xJ)
    end
    local _0xK = "krypton"
    if false then
        warn(_0xK)
    end
    local _0x1000 = { Flags = {}, Objects = {}, Version = "6.0" }
    local _0x11f3 = game:GetService("TweenService")
    local _0x13e6 = game:GetService("UserInputService")
    local _0x15d9 = game:GetService("RunService")
    local _0x17cc = game:GetService("TextService")
    local _0x19bf = game:GetService("HttpService")
    local _0x1bb2 = game:GetService("CoreGui")
    local _0x1da5 = game:GetService("Players")
    local _0x1f98 = {
        Background = Color3.fromRGB(14, 14, 14),
        Surface = Color3.fromRGB(19, 19, 19),
        Element = Color3.fromRGB(26, 26, 26),
        ElementHi = Color3.fromRGB(34, 34, 34),
        Stroke = Color3.fromRGB(44, 44, 44),
        StrokeHi = Color3.fromRGB(74, 74, 74),
        Text = Color3.fromRGB(215, 215, 215),
        SubText = Color3.fromRGB(125, 125, 125),
        AccentA = Color3.fromRGB(232, 168, 56),
        AccentB = Color3.fromRGB(232, 168, 56),
        Success = Color3.fromRGB(96, 190, 120),
        Warn = Color3.fromRGB(240, 200, 80),
        Error = Color3.fromRGB(220, 80, 80),
        Font = Enum.Font.Code,
        FontBold = Enum.Font.Code,
        Radius = 3,
    }
    _0x1000.Theme = _0x1f98
    local _0x218b, _0x237e = 34, 140
    local _0x2571 = {}
    _0x1000.Presets = {
        ["Amber"] = { Color3.fromRGB(232, 168, 56), Color3.fromRGB(232, 168, 56) },
        ["Rust"] = { Color3.fromRGB(200, 90, 60), Color3.fromRGB(200, 90, 60) },
        ["Mint"] = { Color3.fromRGB(90, 190, 140), Color3.fromRGB(90, 190, 140) },
        ["Sky"] = { Color3.fromRGB(90, 150, 230), Color3.fromRGB(90, 150, 230) },
        ["Rose"] = { Color3.fromRGB(220, 110, 150), Color3.fromRGB(220, 110, 150) },
        ["White"] = { Color3.fromRGB(220, 220, 220), Color3.fromRGB(220, 220, 220) },
    }
    _0x1000.PresetNames = { "Amber", "Rust", "Mint", "Sky", "Rose", "White" }
    function _0x1000:SetTheme(_0xc354)
        for k, _0xcb20 in pairs(_0xc354) do
            _0x1f98[k] = _0xcb20
        end
    end
    local function _0x2764(class, props, children)
        local _0x2957 = Instance.new(class)
        for k, _0xcb20 in pairs(props or {}) do
            if k ~= "Parent" and k ~= "Accent" then
                _0x2957[k] = _0xcb20
            end
        end
        for _, _0x44a1 in ipairs(children or {}) do
            _0x44a1.Parent = _0x2957
        end
        if props and props.Accent then
            for _0x14db9, _0xdab8 in pairs(props.Accent) do
                table.insert(_0x2571, { inst = _0x2957, prop = _0x14db9, key = _0xdab8 })
            end
        end
        if props and props.Parent then
            _0x2957.Parent = props.Parent
        end
        return _0x2957
    end
    local function _0x2b4a(_0x2957, props, _0xc354, style, dir)
        local _0x2d3d = _0x11f3:Create(
            _0x2957,
            TweenInfo.new(
                _0xc354 or 0.12,
                style or Enum.EasingStyle.Quart,
                dir or Enum.EasingDirection.Out
            ),
            props
        )
        _0x2d3d:Play()
        return _0x2d3d
    end
    local function _0x2f30(r)
        return _0x2764("UICorner", { CornerRadius = UDim.new(0, math.min(r or 8, _0x1f98.Radius)) })
    end
    local function _0x3123(_0xe284, thickness, transparency, accentKey)
        return _0x2764(
            "UIStroke",
            {
                Color = _0xe284 or _0x1f98.Stroke,
                Thickness = thickness or 1,
                Transparency = transparency or 0,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Accent = accentKey and { Color = accentKey } or nil,
            }
        )
    end
    local function _0x3316(_0x84f4, _0xc354, r, _0xd0f9)
        return _0x2764(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, _0x84f4 or 0),
                PaddingTop = UDim.new(0, _0xc354 or 0),
                PaddingRight = UDim.new(0, r or 0),
                PaddingBottom = UDim.new(0, _0xd0f9 or 0),
            }
        )
    end
    local function _0x3509(rot)
        return _0x2764(
            "UIGradient",
            {
                Color = ColorSequence.new(_0x1f98.AccentA, _0x1f98.AccentB),
                Rotation = rot or 0,
                Accent = { Color = "grad" },
            }
        )
    end
    function _0x1000:SetAccent(_0x562c, _0xd0f9)
        _0x1f98.AccentA = _0x562c or _0x1f98.AccentA
        _0x1f98.AccentB = _0xd0f9 or _0x562c or _0x1f98.AccentB
        for _, r in ipairs(_0x2571) do
            if r.key == "grad" then
                r.inst[r.prop] = ColorSequence.new(_0x1f98.AccentA, _0x1f98.AccentB)
            else
                _0x2b4a(r.inst, { [r.prop] = _0x1f98[r.key] }, 0.3)
            end
        end
    end
    local function _0x36fc(container, _0x10b73)
        local _0x38ef = (container:GetAttribute("n") or 0) + 1
        container:SetAttribute("n", _0x38ef)
        _0x10b73.LayoutOrder = _0x38ef
    end
    local function _0x3ae2(_0x1133f)
        if syn and syn.protect_gui then
            pcall(syn.protect_gui, _0x1133f)
        end
        local _0x3cd5 = false
        if gethui then
            _0x3cd5 = pcall(function()
                _0x1133f.Parent = gethui()
            end)
        end
        if not _0x3cd5 then
            _0x3cd5 = pcall(function()
                _0x1133f.Parent = _0x1bb2
            end)
        end
        if not _0x3cd5 then
            _0x1133f.Parent = _0x1da5.LocalPlayer:WaitForChild("PlayerGui")
        end
    end
    local function _0x3ec8(i)
        return i.UserInputType == Enum.UserInputType.MouseButton1
            or i.UserInputType == Enum.UserInputType.Touch
    end
    local function _0x40bb(i)
        return i.UserInputType == Enum.UserInputType.MouseMovement
            or i.UserInputType == Enum.UserInputType.Touch
    end
    local function _0x42ae(_0x967f, signal, fn)
        local _0x44a1 = signal:Connect(fn)
        table.insert(_0x967f._conns, _0x44a1)
        return _0x44a1
    end
    local function _0x4694(_0x967f, handle, target)
        local _0x4887, _0x4a7a, _0x4c6d = false, nil, nil
        local _0x4e60 = target.Position
        local _0x5053
        local function _0x5246(dt)
            if not target.Parent then
                _0x5053:Disconnect()
                _0x5053 = nil
                return
            end
            local _0x5439 = target.Position
            local _0x562c = 1 - math.exp(-dt * 18)
            local _0x581f = _0x5439.X.Offset + (_0x4e60.X.Offset - _0x5439.X.Offset) * _0x562c
            local _0x5a12 = _0x5439.Y.Offset + (_0x4e60.Y.Offset - _0x5439.Y.Offset) * _0x562c
            if
                not _0x4887
                and math.abs(_0x4e60.X.Offset - _0x581f) < 0.25
                and math.abs(_0x4e60.Y.Offset - _0x5a12) < 0.25
            then
                target.Position = _0x4e60
                _0x5053:Disconnect()
                _0x5053 = nil
                return
            end
            target.Position = UDim2.new(_0x4e60.X.Scale, _0x581f, _0x4e60.Y.Scale, _0x5a12)
        end
        _0x42ae(_0x967f, handle.InputBegan, function(input)
            if _0x3ec8(input) then
                _0x4887 = true
                if not _0x5053 then
                    _0x4e60 = target.Position
                end
                _0x4a7a, _0x4c6d = input.Position, _0x4e60
                if not _0x5053 then
                    _0x5053 = _0x15d9.RenderStepped:Connect(_0x5246)
                end
                local _0x5c05
                _0x5c05 = input.Changed:Connect(function()
                    if input.UserInputState == Enum.UserInputState.End then
                        _0x4887 = false
                        _0x5c05:Disconnect()
                    end
                end)
            end
        end)
        _0x42ae(_0x967f, _0x13e6.InputChanged, function(input)
            if _0x4887 and _0x40bb(input) then
                local _0x5df8 = input.Position - _0x4a7a
                local _0x581f, _0x5a12 = _0x4c6d.X.Offset + _0x5df8.X, _0x4c6d.Y.Offset + _0x5df8.Y
                local _0x5feb = workspace.CurrentCamera
                if _0x5feb then
                    local _0x61de = _0x5feb.ViewportSize
                    local _0x63d1, _0x65c4 = target.AbsoluteSize.X, target.AbsoluteSize.Y
                    local _0x67b7, _0x69aa =
                        target.AnchorPoint.X * _0x63d1, target.AnchorPoint.Y * _0x65c4
                    _0x581f = math.clamp(
                        _0x581f,
                        _0x67b7 - _0x63d1 + 60 - _0x4c6d.X.Scale * _0x61de.X,
                        _0x61de.X - 60 + _0x67b7 - _0x4c6d.X.Scale * _0x61de.X
                    )
                    _0x5a12 = math.clamp(
                        _0x5a12,
                        _0x69aa - _0x4c6d.Y.Scale * _0x61de.Y,
                        _0x61de.Y - 40 + _0x69aa - _0x4c6d.Y.Scale * _0x61de.Y
                    )
                end
                _0x4e60 = UDim2.new(_0x4c6d.X.Scale, _0x581f, _0x4c6d.Y.Scale, _0x5a12)
            end
        end)
    end
    local function _0x6b9d(_0x967f, area, onUpdate, onState)
        local _0x6d90 = false
        _0x42ae(_0x967f, area.InputBegan, function(input)
            if _0x3ec8(input) then
                _0x6d90 = true
                if onState then
                    onState(true)
                end
                onUpdate(input.Position)
            end
        end)
        _0x42ae(_0x967f, _0x13e6.InputChanged, function(input)
            if _0x6d90 and _0x40bb(input) then
                onUpdate(input.Position)
            end
        end)
        _0x42ae(_0x967f, _0x13e6.InputEnded, function(input)
            if _0x6d90 and _0x3ec8(input) then
                _0x6d90 = false
                if onState then
                    onState(false)
                end
            end
        end)
    end
    local function _0x6f83(parent, height)
        local _0x7176 = _0x2764(
            "Frame",
            {
                Size = UDim2.new(1, 0, 0, height),
                BackgroundColor3 = _0x1f98.Element,
                BorderSizePixel = 0,
                ClipsDescendants = true,
                Parent = parent,
            },
            { _0x2f30(8) }
        )
        local _0x7369 = _0x3123(_0x1f98.Stroke, 1)
        _0x7369.Parent = _0x7176
        _0x36fc(parent, _0x7176)
        return _0x7176, _0x7369
    end
    local function _0x755c(_0x7176, _0x7369, _0x88da)
        _0x88da.MouseEnter:Connect(function()
            _0x2b4a(_0x7176, { BackgroundColor3 = _0x1f98.ElementHi }, 0.15)
            _0x2b4a(_0x7369, { Color = _0x1f98.StrokeHi }, 0.15)
        end)
        _0x88da.MouseLeave:Connect(function()
            _0x2b4a(_0x7176, { BackgroundColor3 = _0x1f98.Element }, 0.15)
            _0x2b4a(_0x7369, { Color = _0x1f98.Stroke }, 0.15)
        end)
    end
    local function _0x774f(parent, name, desc, rightPad)
        rightPad = rightPad or 14
        parent:SetAttribute("SearchName", name)
        local _0x7942 = _0x2764(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Text = name,
                TextColor3 = _0x1f98.Text,
                Font = _0x1f98.Font,
                TextSize = 13,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Size = UDim2.new(1, -(14 + rightPad), 0, desc and 18 or 30),
                Position = UDim2.new(0, 14, 0, desc and 6 or 0),
                Parent = parent,
            }
        )
        local _0x7b35
        if desc then
            _0x7b35 = _0x2764(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    Text = desc,
                    TextColor3 = _0x1f98.SubText,
                    Font = _0x1f98.Font,
                    TextSize = 11,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Size = UDim2.new(1, -(14 + rightPad), 0, 16),
                    Position = UDim2.new(0, 14, 0, 24),
                    Parent = parent,
                }
            )
        end
        return _0x7942, _0x7b35
    end
    local function _0x7d28(_0x8cc0, _0x2957)
        if _0x8cc0 then
            _0x1000.Objects[_0x8cc0] = _0x2957
        end
        return _0x2957
    end
    local _0x7f1b = {}
    _0x7f1b.__index = _0x7f1b
    function _0x7f1b:AddSection(name)
        local _0x810e = string.upper(name)
        local _0x63d1 = _0x17cc:GetTextSize(_0x810e, 11, _0x1f98.FontBold, Vector2.new(1000, 20)).X
        local _0x8301 = _0x2764(
            "Frame",
            { Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, Parent = self.Container }
        )
        _0x36fc(self.Container, _0x8301)
        _0x8301:SetAttribute("IsSection", true)
        _0x2764(
            "TextLabel",
            {
                Size = UDim2.new(0, _0x63d1 + 2, 1, 0),
                Position = UDim2.fromOffset(2, 0),
                BackgroundTransparency = 1,
                Text = _0x810e,
                Font = _0x1f98.FontBold,
                TextSize = 11,
                TextColor3 = _0x1f98.SubText,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = _0x8301,
            }
        )
        _0x2764(
            "Frame",
            {
                Size = UDim2.new(1, -(_0x63d1 + 14), 0, 1),
                Position = UDim2.new(0, _0x63d1 + 12, 0.5, 0),
                BackgroundColor3 = _0x1f98.Stroke,
                BorderSizePixel = 0,
                Parent = _0x8301,
            }
        )
        return _0x8301
    end
    function _0x7f1b:AddLabel(_0x18833)
        local _0x84f4 = _0x2764(
            "TextLabel",
            {
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Text = _0x18833,
                TextWrapped = true,
                TextColor3 = _0x1f98.SubText,
                Font = _0x1f98.Font,
                TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
                Parent = self.Container,
            },
            { _0x3316(2, 2, 2, 2) }
        )
        _0x36fc(self.Container, _0x84f4)
        return {
            Set = function(_, _0xc354)
                _0x84f4.Text = _0xc354
            end,
        }
    end
    function _0x7f1b:AddButton(opts)
        opts = opts or {}
        local _0x7176, _0x7369 = _0x6f83(self.Container, opts.Description and 42 or 30)
        local _0x7942 = _0x774f(_0x7176, opts.Name or "Button", opts.Description, 40)
        local _0x86e7 = _0x2764(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Text = ">",
                Font = _0x1f98.FontBold,
                TextSize = 13,
                TextColor3 = _0x1f98.SubText,
                Size = UDim2.fromOffset(20, 20),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(1, -22, 0.5, 0),
                Parent = _0x7176,
            }
        )
        local _0x88da = _0x2764(
            "TextButton",
            { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 3, Parent = _0x7176 }
        )
        _0x755c(_0x7176, _0x7369, _0x88da)
        _0x88da.MouseEnter:Connect(function()
            _0x2b4a(_0x86e7, { TextColor3 = _0x1f98.AccentB, Position = UDim2.new(1, -17, 0.5, 0) })
        end)
        _0x88da.MouseLeave:Connect(function()
            _0x2b4a(_0x86e7, { TextColor3 = _0x1f98.SubText, Position = UDim2.new(1, -22, 0.5, 0) })
        end)
        _0x88da.MouseButton1Click:Connect(function()
            _0x2b4a(_0x7369, { Color = _0x1f98.AccentA }, 0.04)
            task.delay(0.1, function()
                _0x2b4a(_0x7369, { Color = _0x1f98.StrokeHi }, 0.2)
            end)
            if opts.Callback then
                task.spawn(opts.Callback)
            end
        end)
        return {
            Kind = "button",
            Instance = _0x7176,
            SetText = function(_, _0xc354)
                _0x7942.Text = _0xc354
            end,
        }
    end
    function _0x7f1b:AddToggle(opts)
        opts = opts or {}
        local _0x8acd = opts.Default == true
        local _0x8cc0 = opts.Flag
        local _0x7176, _0x7369 = _0x6f83(self.Container, opts.Description and 42 or 30)
        _0x774f(_0x7176, opts.Name or "Toggle", opts.Description, 70)
        local _0x8eb3 = _0x2764(
            "Frame",
            {
                Size = UDim2.fromOffset(30, 16),
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -14, 0.5, 0),
                BackgroundColor3 = _0x1f98.ElementHi,
                BorderSizePixel = 0,
                Parent = _0x7176,
            },
            { _0x2f30(11) }
        )
        local _0x90a6 = _0x3123(_0x1f98.Stroke, 1)
        _0x90a6.Parent = _0x8eb3
        local _0x9299 = _0x2764(
            "Frame",
            {
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Parent = _0x8eb3,
            },
            { _0x2f30(11), _0x3509(0) }
        )
        local _0x948c = _0x2764(
            "Frame",
            {
                Size = UDim2.fromOffset(12, 12),
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 2, 0.5, 0),
                BackgroundColor3 = _0x1f98.SubText,
                BorderSizePixel = 0,
                Parent = _0x8eb3,
            },
            { _0x2f30(8) }
        )
        local _0x88da = _0x2764(
            "TextButton",
            { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 3, Parent = _0x7176 }
        )
        _0x755c(_0x7176, _0x7369, _0x88da)
        local _0x2957 = { Kind = "toggle", Instance = _0x7176 }
        function _0x2957:Set(_0xcb20, silent)
            _0x8acd = _0xcb20 and true or false
            _0x2b4a(_0x9299, { BackgroundTransparency = _0x8acd and 0 or 1 })
            _0x2b4a(_0x90a6, { Transparency = _0x8acd and 1 or 0 })
            _0x2b4a(
                _0x948c,
                {
                    Position = _0x8acd and UDim2.new(1, -14, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
                    BackgroundColor3 = _0x8acd and Color3.new(1, 1, 1) or _0x1f98.SubText,
                },
                0.2,
                Enum.EasingStyle.Quint
            )
            if _0x8cc0 then
                _0x1000.Flags[_0x8cc0] = _0x8acd
            end
            if not silent and opts.Callback then
                task.spawn(opts.Callback, _0x8acd)
            end
        end
        function _0x2957:Get()
            return _0x8acd
        end
        _0x88da.MouseButton1Click:Connect(function()
            _0x2957:Set(not _0x8acd)
        end)
        _0x2957:Set(_0x8acd, true)
        if _0x8acd and opts.Callback then
            task.spawn(opts.Callback, _0x8acd)
        end
        return _0x7d28(_0x8cc0, _0x2957)
    end
    function _0x7f1b:AddSlider(opts)
        opts = opts or {}
        local _0x967f = self.Window
        local _0x9872, _0x9a65 = opts.Min or 0, opts.Max or 100
        local _0x9c58 = opts.Increment or 1
        local _0x9e4b = opts.Suffix or ""
        local _0x8cc0 = opts.Flag
        local _0xa03e = #(tostring(_0x9c58):match("%.(%d+)") or "")
        local _0xa231 = math.clamp(opts.Default or _0x9872, _0x9872, _0x9a65)
        local _0xa424 = "%." .. _0xa03e .. "f"
        local _0x7176, _0x7369 = _0x6f83(self.Container, 46)
        _0x7176:SetAttribute("SearchName", opts.Name or "Slider")
        _0x2764(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Text = opts.Name or "Slider",
                TextColor3 = _0x1f98.Text,
                Font = _0x1f98.Font,
                TextSize = 13,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Size = UDim2.new(1, -110, 0, 24),
                Position = UDim2.fromOffset(14, 2),
                Parent = _0x7176,
            }
        )
        local _0xa617 = _0x2764(
            "TextBox",
            {
                BackgroundTransparency = 1,
                Text = "",
                TextColor3 = _0x1f98.AccentB,
                Font = _0x1f98.Font,
                Accent = { TextColor3 = "AccentB" },
                TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Right,
                ClearTextOnFocus = false,
                Size = UDim2.fromOffset(90, 24),
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -12, 0, 2),
                Parent = _0x7176,
            }
        )
        local _0xa80a = _0x2764(
            "Frame",
            {
                Size = UDim2.new(1, -28, 0, 4),
                Position = UDim2.fromOffset(14, 33),
                BackgroundColor3 = _0x1f98.ElementHi,
                BorderSizePixel = 0,
                Parent = _0x7176,
            },
            { _0x2f30(3) }
        )
        local _0x9299 = _0x2764(
            "Frame",
            {
                Size = UDim2.fromScale(0, 1),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0,
                Parent = _0xa80a,
            },
            { _0x2f30(3), _0x3509(0) }
        )
        local _0x948c = _0x2764(
            "Frame",
            {
                Size = UDim2.fromOffset(6, 14),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(1, 0.5),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0,
                Parent = _0x9299,
            },
            { _0x2f30(9) }
        )
        local _0xa9fd = _0x3123(_0x1f98.Background, 1)
        _0xa9fd.Parent = _0x948c
        local _0x2957 = { Kind = "slider", Instance = _0x7176 }
        function _0x2957:Set(_0xcb20, silent)
            _0xcb20 = math.floor(_0xcb20 / _0x9c58 + 0.5) * _0x9c58
            _0xcb20 = math.clamp(tonumber(string.format(_0xa424, _0xcb20)), _0x9872, _0x9a65)
            local _0xabf0 = _0xcb20 ~= _0xa231
            _0xa231 = _0xcb20
            local _0x562c = (_0x9a65 - _0x9872) == 0 and 0
                or (_0xcb20 - _0x9872) / (_0x9a65 - _0x9872)
            _0x2b4a(_0x9299, { Size = UDim2.fromScale(_0x562c, 1) }, 0.1, Enum.EasingStyle.Quad)
            _0xa617.Text = string.format(_0xa424, _0xcb20) .. _0x9e4b
            if _0x8cc0 then
                _0x1000.Flags[_0x8cc0] = _0xcb20
            end
            if _0xabf0 and not silent and opts.Callback then
                task.spawn(opts.Callback, _0xcb20)
            end
        end
        function _0x2957:Get()
            return _0xa231
        end
        local _0xade3 = _0x2764(
            "Frame",
            {
                Size = UDim2.new(1, 0, 0, 26),
                Position = UDim2.fromOffset(0, 20),
                BackgroundTransparency = 1,
                ZIndex = 3,
                Parent = _0x7176,
            }
        )
        _0x6b9d(_0x967f, _0xade3, function(pos)
            local _0x562c =
                math.clamp((pos.X - _0xa80a.AbsolutePosition.X) / _0xa80a.AbsoluteSize.X, 0, 1)
            _0x2957:Set(_0x9872 + (_0x9a65 - _0x9872) * _0x562c)
        end, function(_0x6d90)
            _0x2b4a(
                _0x948c,
                { Size = _0x6d90 and UDim2.fromOffset(8, 16) or UDim2.fromOffset(6, 14) },
                0.15,
                Enum.EasingStyle.Quint
            )
            _0x2b4a(_0x7369, { Color = _0x6d90 and _0x1f98.StrokeHi or _0x1f98.Stroke }, 0.15)
        end)
        _0xa617.FocusLost:Connect(function()
            local _0x38ef = tonumber(_0xa617.Text:match("%-?%d+%.?%d*"))
            _0x2957:Set(_0x38ef or _0xa231)
        end)
        _0x2957:Set(_0xa231, true)
        _0x9299.Size = UDim2.fromScale(
            (_0x9a65 - _0x9872) == 0 and 0 or (_0xa231 - _0x9872) / (_0x9a65 - _0x9872),
            1
        )
        return _0x7d28(_0x8cc0, _0x2957)
    end
    function _0x7f1b:AddDropdown(opts)
        opts = opts or {}
        local _0xafd6 = opts.Options or {}
        local _0xb1c9 = opts.Multi == true
        local _0x8cc0 = opts.Flag
        local _0xb3bc = 30
        local _0xb5af = false
        local _0xb7a2 = _0xb1c9 and {} or opts.Default
        if _0xb1c9 and type(opts.Default) == "table" then
            for _, o in ipairs(opts.Default) do
                _0xb7a2[o] = true
            end
        end
        local _0x7176, _0x7369 = _0x6f83(self.Container, _0xb3bc)
        _0x2764(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Text = opts.Name or "Dropdown",
                TextColor3 = _0x1f98.Text,
                Font = _0x1f98.Font,
                TextSize = 13,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Size = UDim2.new(0.5, -14, 0, _0xb3bc),
                Position = UDim2.fromOffset(14, 0),
                Parent = _0x7176,
            }
        )
        local _0xb995 = _0x2764(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Text = "",
                TextColor3 = _0x1f98.SubText,
                Font = _0x1f98.Font,
                TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Right,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Size = UDim2.new(0.5, -40, 0, _0xb3bc),
                Position = UDim2.fromScale(0.5, 0),
                Parent = _0x7176,
            }
        )
        local _0xbb88 = _0x2764(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Text = ">",
                Font = _0x1f98.FontBold,
                TextSize = 13,
                TextColor3 = _0x1f98.SubText,
                Rotation = 90,
                Size = UDim2.fromOffset(20, 20),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(1, -20, 0, _0xb3bc / 2),
                Parent = _0x7176,
            }
        )
        local _0xbd7b = _0x2764(
            "TextButton",
            {
                Size = UDim2.new(1, 0, 0, _0xb3bc),
                BackgroundTransparency = 1,
                Text = "",
                ZIndex = 3,
                Parent = _0x7176,
            }
        )
        _0x755c(_0x7176, _0x7369, _0xbd7b)
        _0x7176:SetAttribute("SearchName", opts.Name or "Dropdown")
        local _0xbf6e = _0x2764(
            "ScrollingFrame",
            {
                Position = UDim2.fromOffset(8, _0xb3bc + 2),
                Size = UDim2.new(1, -16, 0, 0),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ScrollBarThickness = 2,
                Accent = { ScrollBarImageColor3 = "AccentA" },
                ScrollBarImageColor3 = _0x1f98.AccentA,
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                CanvasSize = UDim2.new(),
                Parent = _0x7176,
            },
            { _0x2764(
                "UIListLayout",
                { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }
            ) }
        )
        local _0xc161 = {}
        local _0x2957 = { Kind = _0xb1c9 and "multidropdown" or "dropdown", Instance = _0x7176 }
        local function _0xa231()
            if _0xb1c9 then
                local _0xc354 = {}
                for _, o in ipairs(_0xafd6) do
                    if _0xb7a2[o] then
                        _0xc354[#_0xc354 + 1] = o
                    end
                end
                return _0xc354
            end
            return _0xb7a2
        end
        local function _0xc547()
            for o, _0xd0f9 in pairs(_0xc161) do
                local _0x562c = _0xb1c9 and _0xb7a2[o] == true or (not _0xb1c9 and _0xb7a2 == o)
                _0x2b4a(
                    _0xd0f9.label,
                    { TextColor3 = _0x562c and _0x1f98.Text or _0x1f98.SubText },
                    0.12
                )
                _0x2b4a(_0xd0f9.dot, { BackgroundTransparency = _0x562c and 0 or 1 }, 0.12)
            end
            if _0xb1c9 then
                local _0xc73a = {}
                for _, o in ipairs(_0xa231()) do
                    _0xc73a[#_0xc73a + 1] = tostring(o)
                end
                _0xb995.Text = #_0xc73a == 0 and "None" or table.concat(_0xc73a, ", ")
            else
                _0xb995.Text = _0xb7a2 ~= nil and tostring(_0xb7a2) or "Select..."
            end
        end
        local function _0xc92d(silent)
            _0xc547()
            local _0xcb20 = _0xa231()
            if _0x8cc0 then
                _0x1000.Flags[_0x8cc0] = _0xcb20
            end
            if not silent and opts.Callback then
                task.spawn(opts.Callback, _0xcb20)
            end
        end
        local function _0xcd13(_0xcb20)
            _0xb5af = _0xcb20
            local _0xcf06 = _0xcb20 and math.min(#_0xafd6 * 26, 156) or 0
            _0x2b4a(
                _0x7176,
                { Size = UDim2.new(1, 0, 0, _0xcb20 and (_0xb3bc + 2 + _0xcf06 + 8) or _0xb3bc) },
                0.25
            )
            _0x2b4a(_0xbf6e, { Size = UDim2.new(1, -16, 0, _0xcf06) }, 0.25)
            _0x2b4a(
                _0xbb88,
                {
                    Rotation = _0xcb20 and -90 or 90,
                    TextColor3 = _0xcb20 and _0x1f98.AccentB or _0x1f98.SubText,
                },
                0.25
            )
        end
        function _0x2957:Refresh(newOptions)
            _0xafd6 = newOptions or _0xafd6
            for _, _0xd0f9 in pairs(_0xc161) do
                _0xd0f9.btn:Destroy()
            end
            _0xc161 = {}
            for i, o in ipairs(_0xafd6) do
                local _0xd0f9 = _0x2764(
                    "TextButton",
                    {
                        Size = UDim2.new(1, 0, 0, 22),
                        BackgroundColor3 = _0x1f98.ElementHi,
                        BackgroundTransparency = 0.5,
                        Text = "",
                        AutoButtonColor = false,
                        LayoutOrder = i,
                        Parent = _0xbf6e,
                    },
                    { _0x2f30(6) }
                )
                local _0xd2ec = _0x2764(
                    "Frame",
                    {
                        Size = UDim2.fromOffset(6, 6),
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.new(0, 10, 0.5, 0),
                        BackgroundColor3 = _0x1f98.AccentB,
                        Accent = { BackgroundColor3 = "AccentB" },
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Parent = _0xd0f9,
                    },
                    { _0x2f30(3) }
                )
                local _0xd4df = _0x2764(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        Text = tostring(o),
                        Font = _0x1f98.Font,
                        TextSize = 12,
                        TextColor3 = _0x1f98.SubText,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Size = UDim2.new(1, -30, 1, 0),
                        Position = UDim2.fromOffset(26, 0),
                        Parent = _0xd0f9,
                    }
                )
                _0xd0f9.MouseEnter:Connect(function()
                    _0x2b4a(_0xd0f9, { BackgroundTransparency = 0 }, 0.1)
                end)
                _0xd0f9.MouseLeave:Connect(function()
                    _0x2b4a(_0xd0f9, { BackgroundTransparency = 0.5 }, 0.1)
                end)
                _0xd0f9.MouseButton1Click:Connect(function()
                    if _0xb1c9 then
                        _0xb7a2[o] = (not _0xb7a2[o]) or nil
                    else
                        _0xb7a2 = o
                    end
                    _0xc92d(false)
                    if not _0xb1c9 then
                        _0xcd13(false)
                    end
                end)
                _0xc161[o] = { btn = _0xd0f9, dot = _0xd2ec, label = _0xd4df }
            end
            _0xc547()
            if _0xb5af then
                _0xcd13(true)
            end
        end
        function _0x2957:Set(_0xcb20, silent)
            if _0xb1c9 then
                _0xb7a2 = {}
                for _, o in ipairs(_0xcb20 or {}) do
                    _0xb7a2[o] = true
                end
            else
                _0xb7a2 = _0xcb20
            end
            _0xc92d(silent)
        end
        function _0x2957:Get()
            return _0xa231()
        end
        _0xbd7b.MouseButton1Click:Connect(function()
            _0xcd13(not _0xb5af)
        end)
        _0x2957:Refresh(_0xafd6)
        _0xc92d(true)
        return _0x7d28(_0x8cc0, _0x2957)
    end
    function _0x7f1b:AddTextbox(opts)
        opts = opts or {}
        local _0x8cc0 = opts.Flag
        local _0x7176, _0x7369 = _0x6f83(self.Container, 30)
        _0x774f(_0x7176, opts.Name or "Textbox", nil, 0).Size = UDim2.new(0.5, -14, 0, 30)
        local _0xd6d2 = _0x2764(
            "TextBox",
            {
                Size = UDim2.new(0.5, -24, 0, 22),
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -12, 0.5, 0),
                BackgroundColor3 = _0x1f98.ElementHi,
                Text = opts.Default or "",
                PlaceholderText = opts.Placeholder or "...",
                PlaceholderColor3 = _0x1f98.SubText,
                TextColor3 = _0x1f98.Text,
                Font = _0x1f98.Font,
                TextSize = 12,
                ClearTextOnFocus = false,
                Parent = _0x7176,
            },
            { _0x2f30(6), _0x3316(8, 0, 8, 0) }
        )
        local _0xd8c5 = _0x3123(_0x1f98.Stroke, 1)
        _0xd8c5.Parent = _0xd6d2
        _0xd6d2.Focused:Connect(function()
            _0x2b4a(_0xd8c5, { Color = _0x1f98.AccentA }, 0.15)
        end)
        _0xd6d2.FocusLost:Connect(function(enter)
            _0x2b4a(_0xd8c5, { Color = _0x1f98.Stroke }, 0.15)
            if _0x8cc0 then
                _0x1000.Flags[_0x8cc0] = _0xd6d2.Text
            end
            if opts.Callback then
                task.spawn(opts.Callback, _0xd6d2.Text, enter)
            end
        end)
        local _0x2957 = { Kind = "textbox", Instance = _0x7176 }
        function _0x2957:Set(_0xc354, silent)
            _0xd6d2.Text = _0xc354
            if _0x8cc0 then
                _0x1000.Flags[_0x8cc0] = _0xc354
            end
            if not silent and opts.Callback then
                task.spawn(opts.Callback, _0xc354, false)
            end
        end
        function _0x2957:Get()
            return _0xd6d2.Text
        end
        if _0x8cc0 then
            _0x1000.Flags[_0x8cc0] = _0xd6d2.Text
        end
        return _0x7d28(_0x8cc0, _0x2957)
    end
    function _0x7f1b:AddKeybind(opts)
        opts = opts or {}
        local _0x967f = self.Window
        local _0x8cc0 = opts.Flag
        local _0xdab8 = opts.Default or Enum.KeyCode.E
        local _0xdcab = false
        _0x42ae(_0x967f, _0x13e6.InputEnded, function(input)
            if opts.Hold and not _0xdcab and input.KeyCode == _0xdab8 and opts.Callback then
                task.spawn(opts.Callback, false)
            end
        end)
        local _0x7176, _0x7369 = _0x6f83(self.Container, 30)
        _0x774f(_0x7176, opts.Name or "Keybind", nil, 110)
        local _0xde9e = _0x2764(
            "TextButton",
            {
                Size = UDim2.fromOffset(80, 22),
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -12, 0.5, 0),
                BackgroundColor3 = _0x1f98.ElementHi,
                Text = _0xdab8.Name,
                TextColor3 = _0x1f98.AccentB,
                Font = _0x1f98.Font,
                TextSize = 11,
                Accent = { TextColor3 = "AccentB" },
                AutoButtonColor = false,
                ZIndex = 3,
                Parent = _0x7176,
            },
            { _0x2f30(6) }
        )
        local _0xe091 = _0x3123(_0x1f98.Stroke, 1)
        _0xe091.Parent = _0xde9e
        _0x755c(_0x7176, _0x7369, _0xde9e)
        local _0x2957 = { Kind = "keybind", Instance = _0x7176 }
        function _0x2957:Set(k, silent)
            if type(k) == "string" then
                k = Enum.KeyCode[k]
            end
            if not k then
                return
            end
            _0xdab8 = k
            if opts.OnChange and not silent then
                task.spawn(opts.OnChange, k)
            end
            _0xde9e.Text = _0xdab8.Name
            if _0x8cc0 then
                _0x1000.Flags[_0x8cc0] = _0xdab8.Name
            end
        end
        function _0x2957:Get()
            return _0xdab8
        end
        _0xde9e.MouseButton1Click:Connect(function()
            _0xdcab = true
            _0xde9e.Text = "..."
            _0x2b4a(_0xe091, { Color = _0x1f98.AccentA }, 0.15)
        end)
        _0x42ae(_0x967f, _0x13e6.InputBegan, function(input, gpe)
            if _0xdcab then
                if input.UserInputType == Enum.UserInputType.Keyboard then
                    _0xdcab = false
                    if input.KeyCode ~= Enum.KeyCode.Escape then
                        _0x2957:Set(input.KeyCode)
                    else
                        _0xde9e.Text = _0xdab8.Name
                    end
                    _0x2b4a(_0xe091, { Color = _0x1f98.Stroke }, 0.15)
                end
            elseif not gpe and input.KeyCode == _0xdab8 and opts.Hold then
                if opts.Callback then
                    task.spawn(opts.Callback, true)
                end
            elseif not gpe and input.KeyCode == _0xdab8 then
                if opts.Callback then
                    task.spawn(opts.Callback)
                end
            end
        end)
        if _0x8cc0 then
            _0x1000.Flags[_0x8cc0] = _0xdab8.Name
        end
        return _0x7d28(_0x8cc0, _0x2957)
    end
    function _0x7f1b:AddColorPicker(opts)
        opts = opts or {}
        local _0x967f = self.Window
        local _0x8cc0 = opts.Flag
        local _0xe284 = opts.Default or _0x1f98.AccentA
        local _0x65c4, _0xe477, _0xe66a = _0xe284:ToHSV()
        local _0xb3bc, _0xe85d = 30, 100
        local _0xb5af = false
        local _0x7176, _0x7369 = _0x6f83(self.Container, _0xb3bc)
        _0x774f(_0x7176, opts.Name or "Color", nil, 60)
        local _0xea50 = _0x2764(
            "Frame",
            {
                Size = UDim2.fromOffset(30, 16),
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -12, 0, _0xb3bc / 2),
                BackgroundColor3 = _0xe284,
                BorderSizePixel = 0,
                Parent = _0x7176,
            },
            { _0x2f30(5) }
        )
        local _0xec43 = _0x3123(_0x1f98.Stroke, 1)
        _0xec43.Parent = _0xea50
        local _0xbd7b = _0x2764(
            "TextButton",
            {
                Size = UDim2.new(1, 0, 0, _0xb3bc),
                BackgroundTransparency = 1,
                Text = "",
                ZIndex = 3,
                Parent = _0x7176,
            }
        )
        _0x755c(_0x7176, _0x7369, _0xbd7b)
        local _0xee36 = _0x2764(
            "Frame",
            {
                Position = UDim2.new(0, 14, 0, _0xb3bc + 6),
                Size = UDim2.new(1, -60, 0, _0xe85d),
                BackgroundColor3 = Color3.fromHSV(_0x65c4, 1, 1),
                BorderSizePixel = 0,
                Parent = _0x7176,
            },
            { _0x2f30(6) }
        )
        _0x2764(
            "Frame",
            {
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0,
                Parent = _0xee36,
            },
            { _0x2f30(6), _0x2764("UIGradient", { Transparency = NumberSequence.new(0, 1) }) }
        )
        _0x2764(
            "Frame",
            {
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = Color3.new(0, 0, 0),
                BorderSizePixel = 0,
                Parent = _0xee36,
            },
            { _0x2f30(6), _0x2764(
                "UIGradient",
                { Rotation = 90, Transparency = NumberSequence.new(1, 0) }
            ) }
        )
        local _0xf029 = _0x2764(
            "Frame",
            {
                Size = UDim2.fromOffset(12, 12),
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundTransparency = 1,
                Parent = _0xee36,
            },
            { _0x2f30(6) }
        )
        _0x3123(Color3.new(1, 1, 1), 2).Parent = _0xf029
        local _0xf21c = {}
        for i = 0, 6 do
            _0xf21c[#_0xf21c + 1] =
                ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(math.min(i / 6, 0.999), 1, 1))
        end
        local _0xf40f = _0x2764(
            "Frame",
            {
                Position = UDim2.new(1, -38, 0, _0xb3bc + 6),
                Size = UDim2.fromOffset(24, _0xe85d),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0,
                Parent = _0x7176,
            },
            { _0x2f30(6), _0x2764(
                "UIGradient",
                { Rotation = 90, Color = ColorSequence.new(_0xf21c) }
            ) }
        )
        local _0xf602 = _0x2764(
            "Frame",
            {
                Size = UDim2.new(1, 6, 0, 4),
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundTransparency = 1,
                Parent = _0xf40f,
            },
            { _0x2f30(2) }
        )
        _0x3123(Color3.new(1, 1, 1), 2).Parent = _0xf602
        local _0x2957 = { Kind = "color", Instance = _0x7176 }
        local function _0xf7f5(silent)
            _0xe284 = Color3.fromHSV(_0x65c4, _0xe477, _0xe66a)
            _0xea50.BackgroundColor3 = _0xe284
            _0xee36.BackgroundColor3 = Color3.fromHSV(_0x65c4, 1, 1)
            _0xf029.Position = UDim2.fromScale(_0xe477, 1 - _0xe66a)
            _0xf602.Position = UDim2.fromScale(0.5, _0x65c4)
            if _0x8cc0 then
                _0x1000.Flags[_0x8cc0] = _0xe284
            end
            if not silent and opts.Callback then
                task.spawn(opts.Callback, _0xe284)
            end
        end
        function _0x2957:Set(_0x44a1, silent)
            _0x65c4, _0xe477, _0xe66a = _0x44a1:ToHSV()
            _0xf7f5(silent)
        end
        function _0x2957:Get()
            return _0xe284
        end
        _0x6b9d(_0x967f, _0xee36, function(pos)
            _0xe477 =
                math.clamp((pos.X - _0xee36.AbsolutePosition.X) / _0xee36.AbsoluteSize.X, 0, 1)
            _0xe66a = 1
                - math.clamp((pos.Y - _0xee36.AbsolutePosition.Y) / _0xee36.AbsoluteSize.Y, 0, 1)
            _0xf7f5(false)
        end)
        _0x6b9d(_0x967f, _0xf40f, function(pos)
            _0x65c4 =
                math.clamp((pos.Y - _0xf40f.AbsolutePosition.Y) / _0xf40f.AbsoluteSize.Y, 0, 0.999)
            _0xf7f5(false)
        end)
        _0xbd7b.MouseButton1Click:Connect(function()
            _0xb5af = not _0xb5af
            _0x2b4a(
                _0x7176,
                { Size = UDim2.new(1, 0, 0, _0xb5af and (_0xb3bc + _0xe85d + 18) or _0xb3bc) },
                0.25
            )
        end)
        _0xf7f5(true)
        return _0x7d28(_0x8cc0, _0x2957)
    end
    function _0x7f1b:AddParagraph(opts)
        opts = opts or {}
        local _0x7176 = _0x6f83(self.Container, 0)
        _0x7176.AutomaticSize = Enum.AutomaticSize.Y
        _0x7176:SetAttribute("SearchName", (opts.Title or "") .. " " .. (opts.Content or ""))
        _0x2764(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Text = opts.Title or "",
                TextColor3 = _0x1f98.Text,
                Font = _0x1f98.FontBold,
                TextSize = 13,
                TextXAlignment = Enum.TextXAlignment.Left,
                Size = UDim2.new(1, -28, 0, 18),
                Position = UDim2.fromOffset(14, 10),
                Parent = _0x7176,
            }
        )
        local _0xf9e8 = _0x2764(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Text = opts.Content or "",
                TextColor3 = _0x1f98.SubText,
                Font = _0x1f98.Font,
                TextSize = 12,
                TextWrapped = true,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.new(1, -28, 0, 0),
                Position = UDim2.fromOffset(14, 32),
                Parent = _0x7176,
            },
            { _0x3316(0, 0, 0, 12) }
        )
        return {
            Instance = _0x7176,
            Set = function(_, _0xc354)
                _0xf9e8.Text = _0xc354
            end,
        }
    end
    function _0x7f1b:AddProgress(opts)
        opts = opts or {}
        local _0x9872, _0x9a65 = opts.Min or 0, opts.Max or 100
        local _0x9e4b = opts.Suffix or "%"
        local _0xa231 = math.clamp(opts.Default or _0x9872, _0x9872, _0x9a65)
        local _0x7176 = _0x6f83(self.Container, 40)
        _0x7176:SetAttribute("SearchName", opts.Name or "Progress")
        _0x2764(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Text = opts.Name or "Progress",
                TextColor3 = _0x1f98.Text,
                Font = _0x1f98.Font,
                TextSize = 13,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Size = UDim2.new(1, -110, 0, 24),
                Position = UDim2.fromOffset(14, 2),
                Parent = _0x7176,
            }
        )
        local _0xfbdb = _0x2764(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Text = "",
                TextColor3 = _0x1f98.AccentB,
                Font = _0x1f98.Font,
                TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Right,
                Size = UDim2.fromOffset(90, 24),
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -14, 0, 2),
                Parent = _0x7176,
                Accent = { TextColor3 = "AccentB" },
            }
        )
        local _0xa80a = _0x2764(
            "Frame",
            {
                Size = UDim2.new(1, -28, 0, 4),
                Position = UDim2.fromOffset(14, 28),
                BackgroundColor3 = _0x1f98.ElementHi,
                BorderSizePixel = 0,
                Parent = _0x7176,
            },
            { _0x2f30(4) }
        )
        local _0x9299 = _0x2764(
            "Frame",
            {
                Size = UDim2.fromScale(0, 1),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0,
                Parent = _0xa80a,
            },
            { _0x2f30(4), _0x3509(0) }
        )
        local _0x2957 = { Kind = "progress", Instance = _0x7176 }
        function _0x2957:Set(_0xcb20)
            _0xa231 = math.clamp(_0xcb20, _0x9872, _0x9a65)
            local _0x562c = (_0x9a65 - _0x9872) == 0 and 0
                or (_0xa231 - _0x9872) / (_0x9a65 - _0x9872)
            _0x2b4a(_0x9299, { Size = UDim2.fromScale(_0x562c, 1) }, 0.35)
            _0xfbdb.Text = _0x9e4b == "%" and (math.floor(_0x562c * 100 + 0.5) .. "%")
                or (tostring(_0xa231) .. _0x9e4b)
        end
        function _0x2957:Get()
            return _0xa231
        end
        _0x2957:Set(_0xa231)
        return _0x2957
    end
    function _0x7f1b:AddCollapsible(name, startOpen)
        local _0xb3bc = 30
        local _0xb5af = startOpen == true
        local _0x7176, _0x7369 = _0x6f83(self.Container, _0xb3bc)
        _0x2764(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Text = name or "Group",
                TextColor3 = _0x1f98.Text,
                Font = _0x1f98.FontBold,
                TextSize = 13,
                TextXAlignment = Enum.TextXAlignment.Left,
                Size = UDim2.new(1, -50, 0, _0xb3bc),
                Position = UDim2.fromOffset(14, 0),
                Parent = _0x7176,
            }
        )
        local _0xbb88 = _0x2764(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Text = ">",
                Font = _0x1f98.FontBold,
                TextSize = 13,
                TextColor3 = _0xb5af and _0x1f98.AccentB or _0x1f98.SubText,
                Rotation = _0xb5af and -90 or 90,
                Size = UDim2.fromOffset(20, 20),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(1, -20, 0, _0xb3bc / 2),
                Parent = _0x7176,
            }
        )
        local _0xbd7b = _0x2764(
            "TextButton",
            {
                Size = UDim2.new(1, 0, 0, _0xb3bc),
                BackgroundTransparency = 1,
                Text = "",
                ZIndex = 3,
                Parent = _0x7176,
            }
        )
        _0x755c(_0x7176, _0x7369, _0xbd7b)
        local _0xfdce = _0x2764(
            "Frame",
            {
                Position = UDim2.fromOffset(8, _0xb3bc + 2),
                Size = UDim2.new(1, -16, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Parent = _0x7176,
            }
        )
        local _0xffc1 = _0x2764(
            "UIListLayout",
            { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _0xfdce }
        )
        local function _0x101b4(animate)
            local _0x65c4 = _0xb5af and (_0xb3bc + 2 + _0xffc1.AbsoluteContentSize.Y + 8) or _0xb3bc
            if animate then
                _0x2b4a(_0x7176, { Size = UDim2.new(1, 0, 0, _0x65c4) }, 0.25)
            else
                _0x7176.Size = UDim2.new(1, 0, 0, _0x65c4)
            end
        end
        _0xffc1:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            if _0xb5af then
                _0x101b4(false)
            end
        end)
        _0xbd7b.MouseButton1Click:Connect(function()
            _0xb5af = not _0xb5af
            _0x2b4a(
                _0xbb88,
                {
                    Rotation = _0xb5af and -90 or 90,
                    TextColor3 = _0xb5af and _0x1f98.AccentB or _0x1f98.SubText,
                },
                0.25
            )
            _0x101b4(true)
        end)
        _0x101b4(false)
        return setmetatable(
            { Window = self.Window, Container = _0xfdce, Instance = _0x7176 },
            _0x7f1b
        )
    end
    function _0x7f1b:AddDivider()
        local _0x8301 = _0x2764(
            "Frame",
            { Size = UDim2.new(1, 0, 0, 7), BackgroundTransparency = 1, Parent = self.Container }
        )
        _0x36fc(self.Container, _0x8301)
        _0x8301:SetAttribute("IsSection", true)
        _0x2764(
            "Frame",
            {
                Size = UDim2.new(1, 0, 0, 1),
                Position = UDim2.new(0, 0, 0.5, 0),
                BackgroundColor3 = _0x1f98.Stroke,
                BorderSizePixel = 0,
                Parent = _0x8301,
            }
        )
        return _0x8301
    end
    function _0x7f1b:AddGroupbox(name, side)
        if not self._cols then
            local _0x103a7 = _0x2764(
                "Frame",
                {
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    Parent = self.Container,
                }
            )
            _0x36fc(self.Container, _0x103a7)
            local function _0x1059a(xScale, xOff)
                return _0x2764(
                    "Frame",
                    {
                        Size = UDim2.new(0.5, -3, 0, 0),
                        Position = UDim2.new(xScale, xOff, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                        BackgroundTransparency = 1,
                        Parent = _0x103a7,
                    },
                    {
                        _0x2764(
                            "UIListLayout",
                            { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }
                        ),
                    }
                )
            end
            self._cols = { _0x1059a(0, 0), _0x1059a(0.5, 3) }
        end
        local _0x1078d = self._cols[(side == "Right" or side == 2) and 2 or 1]
        local _0xd6d2 = _0x2764(
            "Frame",
            {
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundColor3 = _0x1f98.Surface,
                BorderSizePixel = 0,
                Parent = _0x1078d,
            },
            { _0x2f30(3) }
        )
        _0x3123(_0x1f98.Stroke, 1).Parent = _0xd6d2
        _0x36fc(_0x1078d, _0xd6d2)
        _0x2764(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Text = string.upper(name or "Group"),
                TextColor3 = _0x1f98.SubText,
                Font = _0x1f98.FontBold,
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Size = UDim2.new(1, -20, 0, 20),
                Position = UDim2.fromOffset(10, 0),
                Parent = _0xd6d2,
            }
        )
        _0x2764(
            "Frame",
            {
                Size = UDim2.fromOffset(14, 2),
                Position = UDim2.fromOffset(10, 20),
                BackgroundColor3 = _0x1f98.AccentA,
                BorderSizePixel = 0,
                Parent = _0xd6d2,
                Accent = { BackgroundColor3 = "AccentA" },
            }
        )
        local _0xfdce = _0x2764(
            "Frame",
            {
                Position = UDim2.fromOffset(6, 28),
                Size = UDim2.new(1, -12, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Parent = _0xd6d2,
            },
            {
                _0x3316(0, 0, 0, 6),
                _0x2764(
                    "UIListLayout",
                    { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }
                ),
            }
        )
        return setmetatable(
            { Window = self.Window, Container = _0xfdce, Instance = _0xd6d2 },
            _0x7f1b
        )
    end
    for _, name in ipairs({
        "AddButton",
        "AddToggle",
        "AddSlider",
        "AddDropdown",
        "AddTextbox",
        "AddKeybind",
        "AddColorPicker",
        "AddProgress",
        "AddParagraph",
        "AddCollapsible",
    }) do
        local _0x10980 = _0x7f1b[name]
        _0x7f1b[name] = function(self, opts)
            local _0x2957 = _0x10980(self, opts)
            if type(_0x2957) == "table" and _0x2957.Instance then
                local _0x10b73 = _0x2957.Instance
                function _0x2957:SetVisible(_0xcb20)
                    _0x10b73.Visible = _0xcb20 and true or false
                end
                function _0x2957:Destroy()
                    _0x10b73:Destroy()
                end
                if type(opts) == "table" then
                    if opts.Visible == false then
                        _0x10b73.Visible = false
                    end
                    if opts.Tooltip and self.Window and self.Window._attachTip then
                        self.Window._attachTip(_0x10b73, opts.Tooltip)
                    end
                end
            end
            return _0x2957
        end
    end
    function _0x1000:CreateWindow(opts)
        opts = opts or {}
        local _0x10d66 =
            { Tabs = {}, Visible = true, _conns = {}, _closers = {}, _active = nil, _userScale = 1 }
        local _0x10f59 = opts.ToggleKey or Enum.KeyCode.RightShift
        local _0x1114c = opts.Size or UDim2.fromOffset(640, 400)
        local _0x1133f = _0x2764(
            "ScreenGui",
            {
                Name = opts.Name or "UILib",
                ResetOnSpawn = false,
                ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                IgnoreGuiInset = true,
            }
        )
        _0x3ae2(_0x1133f)
        _0x10d66.Gui = _0x1133f
        if opts.Replace ~= false then
            local _0x11532 = (getgenv and getgenv()) or _G
            _0x11532.__UILibWindows = _0x11532.__UILibWindows or {}
            local _0x11725 = _0x11532.__UILibWindows[_0x1133f.Name]
            if _0x11725 and _0x11725.Destroy and _0x11725 ~= _0x10d66 then
                pcall(_0x11725.Destroy, _0x11725)
            end
            _0x11532.__UILibWindows[_0x1133f.Name] = _0x10d66
        end
        local _0x11918 = _0x2764(
            "Frame",
            {
                Size = _0x1114c,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                BackgroundTransparency = 1,
                Parent = _0x1133f,
            }
        )
        local _0x11b0b = _0x2764("UIScale", { Scale = 0.97, Parent = _0x11918 })
        local _0x11cfe = _0x2764(
            "ImageLabel",
            {
                Size = UDim2.new(1, 70, 1, 70),
                Position = UDim2.fromOffset(-35, -30),
                BackgroundTransparency = 1,
                Image = "rbxassetid://6014261993",
                ImageColor3 = Color3.new(0, 0, 0),
                ImageTransparency = 1,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = Rect.new(49, 49, 450, 450),
                ZIndex = 0,
                Parent = _0x11918,
            }
        )
        local _0xf9e8 = _0x2764(
            "CanvasGroup",
            {
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = _0x1f98.Background,
                BorderSizePixel = 0,
                GroupTransparency = 1,
                Parent = _0x11918,
            },
            { _0x2f30(12) }
        )
        local _0x11ef1 = _0x2764(
            "Frame",
            { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 10, Parent = _0x11918 },
            { _0x2f30(12) }
        )
        local _0x120e4 = _0x3123(_0x1f98.Stroke, 1, 1)
        _0x120e4.Parent = _0x11ef1
        local _0x122d7 = _0x2764(
            "Frame",
            {
                Size = UDim2.new(1, 0, 0, _0x218b),
                BackgroundColor3 = _0x1f98.Surface,
                BorderSizePixel = 0,
                Parent = _0xf9e8,
            }
        )
        _0x2764(
            "Frame",
            {
                Size = UDim2.new(1, 0, 0, 1),
                Position = UDim2.new(0, 0, 1, -1),
                BackgroundColor3 = _0x1f98.Stroke,
                BorderSizePixel = 0,
                Parent = _0x122d7,
            }
        )
        local _0x124ca = _0x2764(
            "Frame",
            {
                Size = UDim2.new(1, 0, 0, 2),
                BackgroundColor3 = _0x1f98.AccentA,
                BorderSizePixel = 0,
                ZIndex = 5,
                Parent = _0x122d7,
                Accent = { BackgroundColor3 = "AccentA" },
            }
        )
        local _0x126bd = opts.Title or "UILib"
        local _0x128b0 =
            _0x17cc:GetTextSize(_0x126bd, 13, _0x1f98.FontBold, Vector2.new(1000, 20)).X
        _0x2764(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Text = _0x126bd,
                TextColor3 = _0x1f98.Text,
                Font = _0x1f98.FontBold,
                TextSize = 13,
                TextXAlignment = Enum.TextXAlignment.Left,
                Size = UDim2.fromOffset(_0x128b0 + 2, _0x218b),
                Position = UDim2.fromOffset(12, 1),
                Parent = _0x122d7,
            }
        )
        if opts.Subtitle then
            _0x2764(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    Text = opts.Subtitle,
                    TextColor3 = _0x1f98.SubText,
                    Font = _0x1f98.Font,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Size = UDim2.new(1, -330, 0, _0x218b),
                    Position = UDim2.fromOffset(_0x128b0 + 22, 1),
                    Parent = _0x122d7,
                }
            )
        end
        local function _0x12aa3(_0x18833, xOff, hoverColor)
            local _0xd0f9 = _0x2764(
                "TextButton",
                {
                    Size = UDim2.fromOffset(22, 22),
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, xOff, 0.5, 0),
                    BackgroundColor3 = hoverColor,
                    BackgroundTransparency = 1,
                    Text = _0x18833,
                    TextColor3 = _0x1f98.SubText,
                    Font = _0x1f98.FontBold,
                    TextSize = 15,
                    AutoButtonColor = false,
                    Parent = _0x122d7,
                },
                { _0x2f30(7) }
            )
            _0xd0f9.MouseEnter:Connect(function()
                _0x2b4a(_0xd0f9, { BackgroundTransparency = 0.8, TextColor3 = _0x1f98.Text }, 0.12)
            end)
            _0xd0f9.MouseLeave:Connect(function()
                _0x2b4a(_0xd0f9, { BackgroundTransparency = 1, TextColor3 = _0x1f98.SubText }, 0.12)
            end)
            return _0xd0f9
        end
        local _0x12c96 = _0x12aa3("\195\151", -6, _0x1f98.Error)
        local _0x12e89 = _0x12aa3("\226\128\147", -32, _0x1f98.AccentA)
        local _0x1307c = _0x2764(
            "TextBox",
            {
                Size = UDim2.fromOffset(140, 22),
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -64, 0.5, 0),
                BackgroundColor3 = _0x1f98.Element,
                Text = "",
                PlaceholderText = "Search...",
                PlaceholderColor3 = _0x1f98.SubText,
                Visible = opts.Search == true,
                TextColor3 = _0x1f98.Text,
                Font = _0x1f98.Font,
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Left,
                ClearTextOnFocus = false,
                Parent = _0x122d7,
            },
            { _0x2f30(13), _0x3316(12, 0, 12, 0) }
        )
        local _0x1326f = _0x3123(_0x1f98.Stroke, 1)
        _0x1326f.Parent = _0x1307c
        _0x1307c.Focused:Connect(function()
            _0x2b4a(_0x1326f, { Color = _0x1f98.AccentA }, 0.15)
        end)
        _0x1307c.FocusLost:Connect(function()
            _0x2b4a(_0x1326f, { Color = _0x1f98.Stroke }, 0.15)
        end)
        _0x1307c:GetPropertyChangedSignal("Text"):Connect(function()
            local _0x13462 = string.lower(_0x1307c.Text)
            local _0x6d90 = _0x10d66._active
            if not _0x6d90 then
                return
            end
            for _, _0x5df8 in ipairs(_0x6d90.page:GetDescendants()) do
                if _0x5df8:IsA("Frame") then
                    local _0x13655 = _0x5df8:GetAttribute("SearchName")
                    if _0x13655 ~= nil then
                        _0x5df8.Visible = (_0x13462 == "")
                            or (string.find(string.lower(_0x13655), _0x13462, 1, true) ~= nil)
                    elseif _0x5df8:GetAttribute("IsSection") then
                        _0x5df8.Visible = (_0x13462 == "")
                    end
                end
            end
        end)
        _0x4694(_0x10d66, _0x122d7, _0x11918)
        local _0x13848 = _0x2764(
            "TextButton",
            {
                Size = UDim2.fromOffset(22, 22),
                AnchorPoint = Vector2.new(1, 1),
                Position = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                Text = "",
                ZIndex = 20,
                Parent = _0x11918,
            }
        )
        for _, _0x14db9 in ipairs({ { 15, 15 }, { 9, 15 }, { 15, 9 } }) do
            _0x2764(
                "Frame",
                {
                    Size = UDim2.fromOffset(3, 3),
                    Position = UDim2.fromOffset(_0x14db9[1], _0x14db9[2]),
                    BackgroundColor3 = _0x1f98.SubText,
                    BackgroundTransparency = 0.45,
                    BorderSizePixel = 0,
                    ZIndex = 21,
                    Parent = _0x13848,
                },
                { _0x2f30(2) }
            )
        end
        local _0x13a3b = _0x2764(
            "Frame",
            {
                Size = UDim2.new(0, _0x237e, 1, -_0x218b),
                Position = UDim2.fromOffset(0, _0x218b),
                BackgroundColor3 = _0x1f98.Surface,
                BorderSizePixel = 0,
                Parent = _0xf9e8,
            }
        )
        _0x2764(
            "Frame",
            {
                Size = UDim2.new(0, 1, 1, 0),
                Position = UDim2.new(1, -1, 0, 0),
                BackgroundColor3 = _0x1f98.Stroke,
                BorderSizePixel = 0,
                Parent = _0x13a3b,
            }
        )
        local _0x13c2e = _0x2764(
            "Frame",
            { Size = UDim2.new(1, 0, 1, -32), BackgroundTransparency = 1, Parent = _0x13a3b },
            {
                _0x3316(6, 8, 7, 0),
                _0x2764(
                    "UIListLayout",
                    { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }
                ),
            }
        )
        local _0x13e21 = _0x2764(
            "Frame",
            {
                Size = UDim2.fromOffset(2, 16),
                Position = UDim2.fromOffset(0, 14),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0,
                Visible = false,
                ZIndex = 5,
                Parent = _0x13a3b,
            },
            { _0x2f30(2), _0x3509(90) }
        )
        local _0x14014 = _0x2764(
            "Frame",
            {
                Size = UDim2.new(1, 0, 0, 32),
                Position = UDim2.new(0, 0, 1, -32),
                BackgroundTransparency = 1,
                Parent = _0x13a3b,
            }
        )
        _0x2764(
            "Frame",
            {
                Size = UDim2.new(1, -1, 0, 1),
                BackgroundColor3 = _0x1f98.Stroke,
                BorderSizePixel = 0,
                Parent = _0x14014,
            }
        )
        _0x2764(
            "Frame",
            {
                Size = UDim2.fromOffset(8, 8),
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 16, 0.5, 1),
                BackgroundColor3 = _0x1f98.Success,
                BorderSizePixel = 0,
                Parent = _0x14014,
            },
            { _0x2f30(4) }
        )
        _0x2764(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Text = opts.Footer or _0x1da5.LocalPlayer.DisplayName,
                TextColor3 = _0x1f98.SubText,
                Font = _0x1f98.Font,
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Size = UDim2.new(1, -44, 1, 0),
                Position = UDim2.fromOffset(32, 1),
                Parent = _0x14014,
            }
        )
        local _0x14207 = _0x2764(
            "Frame",
            {
                Size = UDim2.new(1, -_0x237e, 1, -_0x218b),
                Position = UDim2.fromOffset(_0x237e, _0x218b),
                BackgroundTransparency = 1,
                ClipsDescendants = true,
                Parent = _0xf9e8,
            }
        )
        local _0x143fa = _0x2764(
            "Frame",
            {
                Size = UDim2.new(0, 300, 1, -24),
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -16, 0, 12),
                BackgroundTransparency = 1,
                Parent = _0x1133f,
            },
            {
                _0x2764(
                    "UIListLayout",
                    {
                        Padding = UDim.new(0, 8),
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        VerticalAlignment = Enum.VerticalAlignment.Bottom,
                    }
                ),
            }
        )
        local _0x145ed = {}
        local _0x147e0 = _0x2764(
            "Frame",
            {
                AutomaticSize = Enum.AutomaticSize.XY,
                Size = UDim2.fromOffset(0, 0),
                BackgroundColor3 = _0x1f98.Surface,
                BorderSizePixel = 0,
                Visible = false,
                ZIndex = 100,
                Parent = _0x1133f,
            },
            { _0x2f30(3), _0x3316(8, 5, 8, 5) }
        )
        _0x3123(_0x1f98.StrokeHi, 1).Parent = _0x147e0
        local _0x149d3 = _0x2764(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(0, 0),
                Text = "",
                TextColor3 = _0x1f98.Text,
                Font = _0x1f98.Font,
                TextSize = 12,
                TextWrapped = true,
                TextXAlignment = Enum.TextXAlignment.Left,
                ZIndex = 101,
                Parent = _0x147e0,
            }
        )
        local function _0x14bc6(_0x10b73)
            local _0x14db9 = _0x10b73
            while _0x14db9 and _0x14db9 ~= _0x1133f do
                if _0x14db9:IsA("GuiObject") and not _0x14db9.Visible then
                    return false
                end
                _0x14db9 = _0x14db9.Parent
            end
            return true
        end
        function _0x10d66._attachTip(_0x10b73, _0x18833)
            _0x145ed[#_0x145ed + 1] = { inst = _0x10b73, text = _0x18833 }
        end
        local _0x14fac, _0x1519f, _0x15392 = nil, 0, nil
        _0x42ae(_0x10d66, _0x15d9.RenderStepped, function()
            if not _0x10d66.Visible or #_0x145ed == 0 then
                _0x147e0.Visible = false
                return
            end
            local _0x15585 = _0x13e6:GetMouseLocation()
            local _0x15778, _0x1596b = _0x11918.AbsolutePosition, _0x11918.AbsoluteSize
            local _0x15b5e = _0x15585.X >= _0x15778.X
                and _0x15585.X <= _0x15778.X + _0x1596b.X
                and _0x15585.Y >= _0x15778.Y + _0x218b
                and _0x15585.Y <= _0x15778.Y + _0x1596b.Y
            local _0x15d51
            for _, _0xc354 in ipairs(_0x145ed) do
                local _0x10b73 = _0xc354.inst
                if _0x15b5e and _0x10b73.Parent then
                    local _0x14db9, _0x7369 = _0x10b73.AbsolutePosition, _0x10b73.AbsoluteSize
                    if
                        _0x15585.X >= _0x14db9.X
                        and _0x15585.X <= _0x14db9.X + _0x7369.X
                        and _0x15585.Y >= _0x14db9.Y
                        and _0x15585.Y <= _0x14db9.Y + _0x7369.Y
                        and _0x14bc6(_0x10b73)
                    then
                        _0x15d51 = _0xc354
                        break
                    end
                end
            end
            if _0x15d51 ~= _0x14fac then
                _0x14fac, _0x1519f, _0x15392 = _0x15d51, os.clock(), nil
                _0x147e0.Visible = false
            end
            if _0x14fac and os.clock() - _0x1519f > 0.4 then
                if _0x15392 ~= _0x14fac then
                    _0x15392 = _0x14fac
                    local _0x15f44 =
                        _0x17cc:GetTextSize(_0x14fac.text, 12, _0x1f98.Font, Vector2.new(260, 1000))
                    _0x149d3.Text = _0x14fac.text
                    _0x149d3.Size = UDim2.fromOffset(_0x15f44.X + 2, _0x15f44.Y)
                end
                local _0x5feb = workspace.CurrentCamera
                local _0x61de = _0x5feb and _0x5feb.ViewportSize or Vector2.new(1920, 1080)
                _0x147e0.Position = UDim2.fromOffset(
                    math.min(_0x15585.X + 14, _0x61de.X - _0x147e0.AbsoluteSize.X - 6),
                    math.min(_0x15585.Y + 18, _0x61de.Y - _0x147e0.AbsoluteSize.Y - 6)
                )
                _0x147e0.Visible = true
            end
        end)
        local _0x16137, _0x1632a = {}, 0
        local function _0x1651d(_0x2957, props, _0xc354, style, dir)
            local _0x2d3d = _0x2b4a(_0x2957, props, _0xc354, style, dir)
            _0x16137[#_0x16137 + 1] = _0x2d3d
            return _0x2d3d
        end
        local function _0x16710()
            for _, _0x2d3d in ipairs(_0x16137) do
                _0x2d3d:Cancel()
            end
            _0x16137 = {}
        end
        local _0x16903 = UDim2.fromScale(1, 1)
        local _0x16af6 = UDim2.new(1, 0, 0, _0x218b)
        local _0x16ce9 = UDim2.new(1, 70, 1, 70)
        local _0x16edc = UDim2.new(1, 70, 0, _0x218b + 60)
        local _0x170cf, _0x172c2 = Enum.EasingStyle.Quint, Enum.EasingDirection.In
        function _0x10d66:SetVisible(_0xcb20)
            _0x10d66.Visible = _0xcb20
            _0x1632a = _0x1632a + 1
            local _0x174b5 = _0x1632a
            _0x16710()
            local _0x176a8 = _0x10d66._userScale
            if _0xcb20 then
                if not _0x11918.Visible or _0xf9e8.GroupTransparency > 0.95 then
                    _0x11918.Visible = true
                    _0xf9e8.GroupTransparency = 1
                    _0xf9e8.Size, _0x11ef1.Size, _0x11cfe.Size = _0x16af6, _0x16af6, _0x16edc
                    _0x11b0b.Scale = 0.94 * _0x176a8
                    _0x124ca.Size = UDim2.new(0, 0, 0, 2)
                end
                _0x11918.Visible = true
                _0x13848.Visible = false
                _0x1651d(_0xf9e8, { GroupTransparency = 0 }, 0.22, Enum.EasingStyle.Quad)
                _0x1651d(_0xf9e8, { Size = _0x16903 }, 0.5, _0x170cf)
                _0x1651d(_0x11ef1, { Size = _0x16903 }, 0.5, _0x170cf)
                _0x1651d(_0x11cfe, { Size = _0x16ce9, ImageTransparency = 0.72 }, 0.5, _0x170cf)
                _0x1651d(_0x120e4, { Transparency = 0 }, 0.3)
                _0x1651d(_0x11b0b, { Scale = _0x176a8 }, 0.5, _0x170cf)
                _0x1651d(_0x124ca, { Size = UDim2.new(1, 0, 0, 2) }, 0.7, _0x170cf)
                task.delay(0.5, function()
                    if _0x174b5 == _0x1632a and _0x10d66.Visible then
                        _0x13848.Visible = not _0x10d66._minimized
                    end
                end)
            else
                _0x13848.Visible = false
                _0x1651d(_0x124ca, { Size = UDim2.new(0, 0, 0, 2) }, 0.25, _0x170cf, _0x172c2)
                _0x1651d(_0xf9e8, { Size = _0x16af6 }, 0.32, _0x170cf, _0x172c2)
                _0x1651d(_0x11ef1, { Size = _0x16af6 }, 0.32, _0x170cf, _0x172c2)
                _0x1651d(_0x11cfe, { Size = _0x16edc }, 0.32, _0x170cf, _0x172c2)
                _0x1651d(_0x11b0b, { Scale = 0.94 * _0x176a8 }, 0.34, _0x170cf, _0x172c2)
                task.delay(0.14, function()
                    if _0x174b5 ~= _0x1632a then
                        return
                    end
                    _0x1651d(_0xf9e8, { GroupTransparency = 1 }, 0.2, Enum.EasingStyle.Quad)
                    _0x1651d(_0x11cfe, { ImageTransparency = 1 }, 0.2)
                    _0x1651d(_0x120e4, { Transparency = 1 }, 0.2)
                end)
                task.delay(0.36, function()
                    if _0x174b5 == _0x1632a and not _0x10d66.Visible then
                        _0x11918.Visible = false
                        _0xf9e8.Size, _0x11ef1.Size, _0x11cfe.Size = _0x16903, _0x16903, _0x16ce9
                    end
                end)
            end
        end
        function _0x10d66:Close()
            if _0x10d66.Closing then
                return
            end
            _0x10d66.Closing = true
            _0x10d66:SetVisible(false)
            task.delay(0.4, function()
                _0x10d66:Destroy()
            end)
        end
        function _0x10d66:Toggle()
            _0x10d66:SetVisible(not _0x10d66.Visible)
        end
        function _0x10d66:SetToggleKey(_0xdab8)
            _0x10f59 = _0xdab8
        end
        function _0x10d66:Connect(signal, fn)
            return _0x42ae(_0x10d66, signal, fn)
        end
        function _0x10d66:OnClose(fn)
            table.insert(_0x10d66._closers, fn)
        end
        function _0x10d66:SetScale(_0xcb20)
            _0x10d66._userScale = _0xcb20
            if _0x10d66.Visible then
                _0x2b4a(_0x11b0b, { Scale = _0xcb20 }, 0.2)
            end
        end
        function _0x10d66:Destroy()
            if _0x10d66.Destroyed then
                return
            end
            _0x10d66.Destroyed = true
            for _, fn in ipairs(_0x10d66._closers) do
                pcall(fn)
            end
            for _, _0x44a1 in ipairs(_0x10d66._conns) do
                pcall(function()
                    _0x44a1:Disconnect()
                end)
            end
            for i = #_0x2571, 1, -1 do
                if _0x2571[i].inst:IsDescendantOf(_0x1133f) then
                    table.remove(_0x2571, i)
                end
            end
            _0x1133f:Destroy()
        end
        local _0x1789b = false
        _0x12e89.MouseButton1Click:Connect(function()
            _0x1789b = not _0x1789b
            _0x13848.Visible = not _0x1789b
            _0x10d66._minimized = _0x1789b
            _0x2b4a(
                _0x11918,
                {
                    Size = _0x1789b and UDim2.new(_0x1114c.X.Scale, _0x1114c.X.Offset, 0, _0x218b)
                        or _0x1114c,
                },
                0.3
            )
        end)
        _0x12c96.MouseButton1Click:Connect(function()
            _0x10d66:Close()
        end)
        local _0x17a8e, _0x17c81, _0x17e74, _0x18067 = false, nil, nil, nil
        _0x42ae(_0x10d66, _0x13848.InputBegan, function(input)
            if _0x3ec8(input) and not _0x1789b then
                _0x17a8e, _0x17c81, _0x17e74, _0x18067 =
                    true, input.Position, _0x1114c, _0x11918.Position
            end
        end)
        _0x42ae(_0x10d66, _0x13e6.InputChanged, function(input)
            if _0x17a8e and _0x40bb(input) then
                local _0x5feb = workspace.CurrentCamera
                local _0x61de = _0x5feb and _0x5feb.ViewportSize or Vector2.new(1920, 1080)
                local _0x1825a = _0x10d66._userScale
                local _0x5df8 = (input.Position - _0x17c81) / _0x1825a
                local _0x63d1 = math.clamp(_0x17e74.X.Offset + _0x5df8.X, 480, _0x61de.X - 40)
                local _0x65c4 = math.clamp(_0x17e74.Y.Offset + _0x5df8.Y, 320, _0x61de.Y - 40)
                _0x1114c = UDim2.fromOffset(_0x63d1, _0x65c4)
                _0x11918.Size = _0x1114c
                _0x11918.Position = UDim2.new(
                    _0x18067.X.Scale,
                    _0x18067.X.Offset + (_0x63d1 - _0x17e74.X.Offset) / 2 * _0x1825a,
                    _0x18067.Y.Scale,
                    _0x18067.Y.Offset + (_0x65c4 - _0x17e74.Y.Offset) / 2 * _0x1825a
                )
            end
        end)
        _0x42ae(_0x10d66, _0x13e6.InputEnded, function(input)
            if _0x17a8e and _0x3ec8(input) then
                _0x17a8e = false
            end
        end)
        _0x42ae(_0x10d66, _0x13e6.InputBegan, function(input, gpe)
            if not gpe and input.KeyCode == _0x10f59 then
                _0x10d66:Toggle()
            end
        end)
        if opts.MobileButton ~= false and _0x13e6.TouchEnabled and not _0x13e6.KeyboardEnabled then
            local _0x1844d = _0x2764(
                "TextButton",
                {
                    Size = UDim2.fromOffset(42, 42),
                    Position = UDim2.fromOffset(12, 64),
                    BackgroundColor3 = Color3.new(1, 1, 1),
                    Text = "UI",
                    TextColor3 = Color3.new(1, 1, 1),
                    Font = _0x1f98.FontBold,
                    TextSize = 13,
                    AutoButtonColor = false,
                    Parent = _0x1133f,
                },
                { _0x2f30(21), _0x3509(45) }
            )
            _0x1844d.MouseButton1Click:Connect(function()
                _0x10d66:Toggle()
            end)
        end
        function _0x10d66:Notify(_0x38ef)
            _0x38ef = _0x38ef or {}
            local _0x18640 = {
                info = _0x1f98.AccentA,
                success = _0x1f98.Success,
                warn = _0x1f98.Warn,
                error = _0x1f98.Error,
            }
            local _0x1078d = _0x18640[_0x38ef.Type or "info"] or _0x1f98.AccentA
            local _0x18833 = _0x38ef.Content or ""
            local _0x18a26 = _0x38ef.Duration or 4
            local _0x18c19 = _0x18833 ~= ""
                    and _0x17cc:GetTextSize(_0x18833, 12, _0x1f98.Font, Vector2.new(250, 1000)).Y
                or 0
            local _0x65c4 = 30 + (_0x18c19 > 0 and (_0x18c19 + 4) or 0) + 14
            local _0x18e0c = _0x2764(
                "Frame",
                { Size = UDim2.new(1, 0, 0, _0x65c4), BackgroundTransparency = 1, Parent = _0x143fa }
            )
            _0x36fc(_0x143fa, _0x18e0c)
            local _0x44a1 = _0x2764(
                "Frame",
                {
                    Size = UDim2.fromScale(1, 1),
                    Position = UDim2.fromScale(1.15, 0),
                    BackgroundColor3 = _0x1f98.Surface,
                    BorderSizePixel = 0,
                    ClipsDescendants = true,
                    Parent = _0x18e0c,
                },
                { _0x2f30(10) }
            )
            _0x3123(_0x1f98.Stroke, 1).Parent = _0x44a1
            _0x2764(
                "Frame",
                {
                    Size = UDim2.new(0, 3, 1, 0),
                    BackgroundColor3 = _0x1078d,
                    BorderSizePixel = 0,
                    Parent = _0x44a1,
                }
            )
            _0x2764(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    Text = _0x38ef.Title or "Notification",
                    TextColor3 = _0x1f98.Text,
                    Font = _0x1f98.FontBold,
                    TextSize = 13,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Size = UDim2.new(1, -30, 0, 20),
                    Position = UDim2.fromOffset(16, 10),
                    Parent = _0x44a1,
                }
            )
            if _0x18c19 > 0 then
                _0x2764(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        Text = _0x18833,
                        TextColor3 = _0x1f98.SubText,
                        Font = _0x1f98.Font,
                        TextSize = 12,
                        TextWrapped = true,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Top,
                        Size = UDim2.new(1, -30, 0, _0x18c19),
                        Position = UDim2.fromOffset(16, 30),
                        Parent = _0x44a1,
                    }
                )
            end
            local _0xa80a = _0x2764(
                "Frame",
                {
                    Size = UDim2.new(1, 0, 0, 2),
                    Position = UDim2.new(0, 0, 1, -2),
                    BackgroundColor3 = _0x1078d,
                    BackgroundTransparency = 0.3,
                    BorderSizePixel = 0,
                    Parent = _0x44a1,
                }
            )
            task.spawn(function()
                _0x2b4a(_0x44a1, { Position = UDim2.fromScale(0, 0) }, 0.4, Enum.EasingStyle.Quint)
                _0x2b4a(
                    _0xa80a,
                    { Size = UDim2.new(0, 0, 0, 2) },
                    _0x18a26,
                    Enum.EasingStyle.Linear
                )
                task.wait(_0x18a26)
                _0x2b4a(
                    _0x44a1,
                    { Position = UDim2.fromScale(1.15, 0) },
                    0.3,
                    Enum.EasingStyle.Quint,
                    Enum.EasingDirection.In
                ).Completed:Wait()
                _0x2b4a(_0x18e0c, { Size = UDim2.new(1, 0, 0, 0) }, 0.2).Completed:Wait()
                _0x18e0c:Destroy()
            end)
        end
        function _0x10d66:AddTab(name, _0x86e7)
            local _0x18fff = #_0x10d66.Tabs + 1
            local _0x191f2 = setmetatable({ Window = _0x10d66 }, _0x7f1b)
            local _0x193e5 = 8 + (_0x18fff - 1) * 32 + 6
            local _0x195d8 = _0x2764(
                "TextButton",
                {
                    Size = UDim2.new(1, 0, 0, 28),
                    BackgroundColor3 = _0x1f98.ElementHi,
                    BackgroundTransparency = 1,
                    Text = "",
                    AutoButtonColor = false,
                    Parent = _0x13c2e,
                },
                { _0x2f30(8) }
            )
            _0x36fc(_0x13c2e, _0x195d8)
            local _0x197cb = 14
            if _0x86e7 then
                _0x2764(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        Text = _0x86e7,
                        TextColor3 = _0x1f98.SubText,
                        Font = _0x1f98.Font,
                        TextSize = 14,
                        Size = UDim2.fromOffset(20, 28),
                        Position = UDim2.fromOffset(12, 0),
                        Parent = _0x195d8,
                    }
                )
                _0x197cb = 38
            end
            local _0xd4df = _0x2764(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    Text = name,
                    TextColor3 = _0x1f98.SubText,
                    Font = _0x1f98.Font,
                    TextSize = 13,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Size = UDim2.new(1, -(_0x197cb + 8), 1, 0),
                    Position = UDim2.fromOffset(_0x197cb, 0),
                    Parent = _0x195d8,
                }
            )
            local _0x199be = _0x2764(
                "ScrollingFrame",
                {
                    Size = UDim2.fromScale(1, 1),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ScrollBarThickness = 3,
                    ScrollBarImageColor3 = _0x1f98.AccentA,
                    Accent = { ScrollBarImageColor3 = "AccentA" },
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    CanvasSize = UDim2.new(),
                    Visible = false,
                    Parent = _0x14207,
                },
                {
                    _0x3316(10, 10, 10, 10),
                    _0x2764(
                        "UIListLayout",
                        { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }
                    ),
                }
            )
            _0x191f2.Container = _0x199be
            local _0x19bb1 = { btn = _0x195d8, label = _0xd4df, page = _0x199be, y = _0x193e5 }
            local function _0x19da4(first)
                if _0x10d66._active == _0x19bb1 then
                    return
                end
                local _0x11725 = _0x10d66._active
                if _0x11725 then
                    _0x11725.page.Visible = false
                    _0x2b4a(_0x11725.btn, { BackgroundTransparency = 1 })
                    _0x2b4a(_0x11725.label, { TextColor3 = _0x1f98.SubText })
                end
                _0x1307c.Text = ""
                _0x10d66._active = _0x19bb1
                _0x199be.Position = UDim2.fromOffset(0, first and 0 or 16)
                _0x199be.Visible = true
                if not first then
                    _0x2b4a(_0x199be, { Position = UDim2.fromOffset(0, 0) }, 0.3)
                end
                _0x2b4a(_0x195d8, { BackgroundTransparency = 0 })
                _0x2b4a(_0xd4df, { TextColor3 = _0x1f98.Text })
                if first then
                    _0x13e21.Position = UDim2.fromOffset(0, _0x193e5)
                    _0x13e21.Visible = true
                else
                    _0x2b4a(
                        _0x13e21,
                        { Position = UDim2.fromOffset(0, _0x193e5) },
                        0.3,
                        Enum.EasingStyle.Quint
                    )
                end
            end
            _0x195d8.MouseEnter:Connect(function()
                if _0x10d66._active ~= _0x19bb1 then
                    _0x2b4a(_0x195d8, { BackgroundTransparency = 0.6 }, 0.12)
                end
            end)
            _0x195d8.MouseLeave:Connect(function()
                if _0x10d66._active ~= _0x19bb1 then
                    _0x2b4a(_0x195d8, { BackgroundTransparency = 1 }, 0.12)
                end
            end)
            _0x195d8.MouseButton1Click:Connect(function()
                _0x19da4(false)
            end)
            _0x191f2.Name = name
            function _0x191f2:Select()
                _0x19da4(false)
            end
            if _0x18fff == 1 then
                _0x19da4(true)
            end
            _0x10d66.Tabs[_0x18fff] = _0x191f2
            return _0x191f2
        end
        local _0x19f97 = opts.ConfigFolder or "UILib"
        function _0x10d66:SaveConfig(name)
            if not writefile then
                return false, "writefile not available"
            end
            local _0x19bb1 = {}
            for _0x8cc0 in pairs(_0x1000.Objects) do
                local _0xcb20 = _0x1000.Flags[_0x8cc0]
                if _0xcb20 ~= nil then
                    if typeof(_0xcb20) == "Color3" then
                        _0x19bb1[_0x8cc0] = { _0xcb20.R, _0xcb20.G, _0xcb20.B }
                    else
                        _0x19bb1[_0x8cc0] = _0xcb20
                    end
                end
            end
            pcall(function()
                if makefolder and isfolder and not isfolder(_0x19f97) then
                    makefolder(_0x19f97)
                end
            end)
            return pcall(function()
                writefile(_0x19f97 .. "/" .. name .. ".json", _0x19bf:JSONEncode(_0x19bb1))
            end)
        end
        function _0x10d66:LoadConfig(name)
            if not (readfile and isfile) then
                return false, "readfile not available"
            end
            local _0x1a18a = _0x19f97 .. "/" .. name .. ".json"
            if not isfile(_0x1a18a) then
                return false, "config not found"
            end
            local _0x3cd5, _0x19bb1 = pcall(function()
                return _0x19bf:JSONDecode(readfile(_0x1a18a))
            end)
            if not _0x3cd5 then
                return false, "invalid config"
            end
            for _0x8cc0, _0xcb20 in pairs(_0x19bb1) do
                local _0x2957 = _0x1000.Objects[_0x8cc0]
                if _0x2957 then
                    if _0x2957.Kind == "color" and type(_0xcb20) == "table" then
                        _0xcb20 = Color3.new(_0xcb20[1], _0xcb20[2], _0xcb20[3])
                    end
                    pcall(_0x2957.Set, _0x2957, _0xcb20)
                end
            end
            return true
        end
        local function _0x1a37d(name)
            return _0x19f97 .. "/" .. name .. ".json"
        end
        function _0x10d66:ListConfigs()
            local _0x1a570 = {}
            pcall(function()
                if listfiles and isfolder and isfolder(_0x19f97) then
                    for _, _0x14db9 in ipairs(listfiles(_0x19f97)) do
                        local _0x38ef = _0x14db9:match("([^/\\]+)%.json$")
                        if _0x38ef then
                            _0x1a570[#_0x1a570 + 1] = _0x38ef
                        end
                    end
                end
            end)
            return _0x1a570
        end
        function _0x10d66:DeleteConfig(name)
            if not (delfile and isfile and isfile(_0x1a37d(name))) then
                return false
            end
            return pcall(delfile, _0x1a37d(name))
        end
        function _0x10d66:AddWatermark(_0x18833)
            _0x18833 = _0x18833 or (opts.Title or "UILib")
            local _0x1a763 = _0x2764(
                "Frame",
                {
                    Size = UDim2.fromOffset(0, 30),
                    AutomaticSize = Enum.AutomaticSize.X,
                    Position = UDim2.fromOffset(14, 14),
                    BackgroundColor3 = _0x1f98.Surface,
                    BorderSizePixel = 0,
                    Parent = _0x1133f,
                },
                {
                    _0x2f30(8),
                    _0x3316(10, 0, 12, 0),
                    _0x2764(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Horizontal,
                            Padding = UDim.new(0, 8),
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                }
            )
            _0x3123(_0x1f98.Stroke, 1).Parent = _0x1a763
            _0x2764(
                "Frame",
                {
                    Size = UDim2.fromOffset(3, 14),
                    BackgroundColor3 = Color3.new(1, 1, 1),
                    BorderSizePixel = 0,
                    LayoutOrder = 1,
                    Parent = _0x1a763,
                },
                { _0x2f30(2), _0x3509(90) }
            )
            local _0x1a956 = _0x2764(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2.fromOffset(0, 30),
                    Text = _0x18833,
                    TextColor3 = _0x1f98.Text,
                    Font = _0x1f98.Font,
                    TextSize = 11,
                    LayoutOrder = 2,
                    Parent = _0x1a763,
                }
            )
            _0x4694(_0x10d66, _0x1a763, _0x1a763)
            local _0x1ab49, _0x1ad3c = 0, os.clock()
            _0x42ae(_0x10d66, _0x15d9.RenderStepped, function()
                _0x1ab49 = _0x1ab49 + 1
            end)
            task.spawn(function()
                while _0x1133f.Parent do
                    task.wait(0.5)
                    local _0x1af2f = os.clock()
                    local _0x1b122 =
                        math.floor(_0x1ab49 / math.max(_0x1af2f - _0x1ad3c, 0.001) + 0.5)
                    _0x1ab49, _0x1ad3c = 0, _0x1af2f
                    local _0x1b315 = 0
                    pcall(function()
                        _0x1b315 = math.floor(
                            game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
                                + 0.5
                        )
                    end)
                    _0x1a956.Text =
                        string.format("%s  |  %d FPS  |  %d ms", _0x18833, _0x1b122, _0x1b315)
                end
            end)
            return _0x1a763
        end
        if opts.Intro ~= true then
            _0x10d66:SetVisible(true)
        else
            _0x11918.Visible = false
            _0x10d66.Visible = false
            task.spawn(function()
                local _0x1b508 = _0x2764(
                    "CanvasGroup",
                    {
                        Size = UDim2.fromOffset(300, 132),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                        BackgroundColor3 = _0x1f98.Surface,
                        BorderSizePixel = 0,
                        GroupTransparency = 1,
                        Parent = _0x1133f,
                    },
                    { _0x2f30(14) }
                )
                local _0x1825a = _0x2764("UIScale", { Scale = 0.9, Parent = _0x1b508 })
                local _0x1b6fb = _0x2764(
                    "Frame",
                    {
                        Size = UDim2.fromOffset(34, 34),
                        AnchorPoint = Vector2.new(0.5, 0),
                        Position = UDim2.new(0.5, 0, 0, 18),
                        BackgroundColor3 = Color3.new(1, 1, 1),
                        BorderSizePixel = 0,
                        Parent = _0x1b508,
                    },
                    { _0x2f30(10), _0x3509(45) }
                )
                _0x2764(
                    "Frame",
                    {
                        Size = UDim2.fromOffset(12, 12),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                        BackgroundColor3 = _0x1f98.Surface,
                        BorderSizePixel = 0,
                        Parent = _0x1b6fb,
                    },
                    { _0x2f30(6) }
                )
                _0x2764(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        Text = opts.Title or "UILib",
                        TextColor3 = _0x1f98.Text,
                        Font = _0x1f98.FontBold,
                        TextSize = 15,
                        Size = UDim2.new(1, 0, 0, 22),
                        Position = UDim2.fromOffset(0, 58),
                        Parent = _0x1b508,
                    }
                )
                local _0x1b8ee = _0x2764(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        Text = "",
                        TextColor3 = _0x1f98.SubText,
                        Font = _0x1f98.Font,
                        TextSize = 11,
                        Size = UDim2.new(1, 0, 0, 16),
                        Position = UDim2.fromOffset(0, 80),
                        Parent = _0x1b508,
                    }
                )
                local _0x8eb3 = _0x2764(
                    "Frame",
                    {
                        Size = UDim2.new(1, -60, 0, 4),
                        Position = UDim2.fromOffset(30, 106),
                        BackgroundColor3 = _0x1f98.ElementHi,
                        BorderSizePixel = 0,
                        Parent = _0x1b508,
                    },
                    { _0x2f30(2) }
                )
                local _0x9299 = _0x2764(
                    "Frame",
                    {
                        Size = UDim2.fromScale(0, 1),
                        BackgroundColor3 = Color3.new(1, 1, 1),
                        BorderSizePixel = 0,
                        Parent = _0x8eb3,
                    },
                    { _0x2f30(2), _0x3509(0) }
                )
                _0x2b4a(_0x1b508, { GroupTransparency = 0 }, 0.3)
                _0x2b4a(_0x1825a, { Scale = 1 }, 0.4, Enum.EasingStyle.Quint)
                local _0x1bae1 = { "Initializing...", "Loading modules...", "Ready!" }
                for i, msg in ipairs(_0x1bae1) do
                    _0x1b8ee.Text = msg
                    _0x2b4a(_0x9299, { Size = UDim2.fromScale(i / #_0x1bae1, 1) }, 0.35)
                    task.wait(0.4)
                end
                _0x2b4a(_0x1b508, { GroupTransparency = 1 }, 0.25)
                _0x2b4a(_0x1825a, { Scale = 0.95 }, 0.25)
                task.wait(0.27)
                _0x1b508:Destroy()
                if _0x1133f.Parent then
                    _0x10d66:SetVisible(true)
                end
            end)
        end
        return _0x10d66
    end
    return _0x1000
end
pcall(_0xV)
