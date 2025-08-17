-- UILibrary.lua
-- Roblox UI Library (Dark Theme)

local UILibrary = {}

-- ScreenGui контейнер
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "UILibrary"
ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

-- Общий стиль
local colors = {
    window = Color3.fromRGB(35, 35, 35),
    header = Color3.fromRGB(25, 25, 25),
    button = Color3.fromRGB(80, 80, 80),
    textbox = Color3.fromRGB(60, 60, 60),
    label = Color3.fromRGB(45, 45, 45),
    text = Color3.fromRGB(255, 255, 255)
}

-- Создание окна
function UILibrary:CreateWindow(title)
    local Window = {}
    
    -- Фрейм окна
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(0, 320, 0, 250)
    Frame.Position = UDim2.new(0.3, 0, 0.3, 0)
    Frame.BackgroundColor3 = colors.window
    Frame.Active = true
    Frame.Draggable = true
    Frame.Parent = ScreenGui
    
    -- Заголовок
    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, 0, 0, 30)
    Title.BackgroundColor3 = colors.header
    Title.Text = title or "Window"
    Title.TextColor3 = colors.text
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 16
    Title.Parent = Frame
    
    -- Контент
    local Content = Instance.new("Frame")
    Content.Size = UDim2.new(1, -10, 1, -40)
    Content.Position = UDim2.new(0, 5, 0, 35)
    Content.BackgroundTransparency = 1
    Content.Parent = Frame
    
    local layout = Instance.new("UIListLayout", Content)
    layout.Padding = UDim.new(0, 6)
    layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    
    -- ============= ЭЛЕМЕНТЫ =============

    function Window:AddLabel(text, attachToFrame)
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(0, 260, 0, 30)
        Label.Text = text or "Label"
        Label.BackgroundColor3 = colors.label
        Label.TextColor3 = colors.text
        Label.Font = Enum.Font.Gotham
        Label.TextSize = 14
        
        if attachToFrame == false then
            Label.Position = UDim2.new(0.5, -130, 0.9, 0)
            Label.Active = true
            Label.Draggable = true
            Label.Parent = ScreenGui
        else
            Label.Parent = Content
        end
        
        return Label
    end

    function Window:AddButton(text, callback, attachToFrame)
        local Btn = Instance.new("TextButton")
        Btn.Size = UDim2.new(0, 260, 0, 35)
        Btn.Text = text or "Button"
        Btn.BackgroundColor3 = colors.button
        Btn.TextColor3 = colors.text
        Btn.Font = Enum.Font.GothamBold
        Btn.TextSize = 14
        
        if attachToFrame == false then
            Btn.Position = UDim2.new(0.5, -130, 0.8, 0)
            Btn.Active = true
            Btn.Draggable = true
            Btn.Parent = ScreenGui
        else
            Btn.Parent = Content
        end
        
        Btn.MouseButton1Click:Connect(function()
            if callback then callback() end
        end)
        
        return Btn
    end

    function Window:AddTextbox(placeholder)
        local savedText = ""
        
        local Box = Instance.new("TextBox")
        Box.Size = UDim2.new(0, 260, 0, 35)
        Box.PlaceholderText = placeholder or "Enter text..."
        Box.Text = ""
        Box.BackgroundColor3 = colors.textbox
        Box.TextColor3 = colors.text
        Box.Font = Enum.Font.Gotham
        Box.TextSize = 14
        Box.Parent = Content
        
        Box.FocusLost:Connect(function()
            savedText = Box.Text
        end)
        
        function Box:GetText()
            return savedText
        end
        
        return Box
    end

    function Window:AddSlider(min, max, default, callback)
        local SliderFrame = Instance.new("Frame")
        SliderFrame.Size = UDim2.new(0, 260, 0, 40)
        SliderFrame.BackgroundColor3 = colors.label
        SliderFrame.Parent = Content

        local Bar = Instance.new("Frame")
        Bar.Size = UDim2.new(1, -20, 0, 6)
        Bar.Position = UDim2.new(0, 10, 0.5, -3)
        Bar.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
        Bar.Parent = SliderFrame

        local Knob = Instance.new("TextButton")
        Knob.Size = UDim2.new(0, 16, 0, 16)
        Knob.Position = UDim2.new(0, (default - min) / (max - min) * (Bar.AbsoluteSize.X), 0.5, -8)
        Knob.BackgroundColor3 = colors.button
        Knob.Text = ""
        Knob.Parent = Bar
        Knob.Active = true
        Knob.Draggable = true

        local ValueLabel = Instance.new("TextLabel")
        ValueLabel.Size = UDim2.new(1, 0, 0, 20)
        ValueLabel.Position = UDim2.new(0, 0, 0, -20)
        ValueLabel.Text = tostring(default)
        ValueLabel.TextColor3 = colors.text
        ValueLabel.BackgroundTransparency = 1
        ValueLabel.Font = Enum.Font.Gotham
        ValueLabel.TextSize = 14
        ValueLabel.Parent = SliderFrame

        Knob.Changed:Connect(function()
            local relativeX = math.clamp(Knob.Position.X.Offset / Bar.AbsoluteSize.X, 0, 1)
            local value = math.floor(min + (max - min) * relativeX)
            ValueLabel.Text = tostring(value)
            if callback then callback(value) end
        end)

        return SliderFrame
    end

    function Window:AddDropdown(options, callback)
        local DropFrame = Instance.new("Frame")
        DropFrame.Size = UDim2.new(0, 260, 0, 35)
        DropFrame.BackgroundColor3 = colors.label
        DropFrame.Parent = Content

        local DropButton = Instance.new("TextButton")
        DropButton.Size = UDim2.new(1, 0, 1, 0)
        DropButton.Text = "Select..."
        DropButton.BackgroundColor3 = colors.button
        DropButton.TextColor3 = colors.text
        DropButton.Font = Enum.Font.Gotham
        DropButton.TextSize = 14
        DropButton.Parent = DropFrame

        local ListFrame = Instance.new("Frame")
        ListFrame.Size = UDim2.new(1, 0, 0, #options * 30)
        ListFrame.Position = UDim2.new(0, 0, 1, 0)
        ListFrame.BackgroundColor3 = colors.window
        ListFrame.Visible = false
        ListFrame.Parent = DropFrame

        local layout = Instance.new("UIListLayout", ListFrame)
        layout.SortOrder = Enum.SortOrder.LayoutOrder

        for _, opt in ipairs(options) do
            local OptBtn = Instance.new("TextButton")
            OptBtn.Size = UDim2.new(1, 0, 0, 30)
            OptBtn.Text = opt
            OptBtn.BackgroundColor3 = colors.button
            OptBtn.TextColor3 = colors.text
            OptBtn.Font = Enum.Font.Gotham
            OptBtn.TextSize = 14
            OptBtn.Parent = ListFrame

            OptBtn.MouseButton1Click:Connect(function()
                DropButton.Text = opt
                ListFrame.Visible = false
                if callback then callback(opt) end
            end)
        end

        DropButton.MouseButton1Click:Connect(function()
            ListFrame.Visible = not ListFrame.Visible
        end)

        return DropFrame
    end

    return Window
end

return UILibrary
