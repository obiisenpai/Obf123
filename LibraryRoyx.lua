-- [[ SWROYX PREMIUM UI LIBRARY ]]
-- Tối ưu hóa và thiết kế chuẩn theo hình ảnh yêu cầu

local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")

local SwroyxLib = {}

function SwroyxLib:MakeWindow()
    -- Xóa UI cũ nếu có để chống trùng lặp
    if CoreGui:FindFirstChild("SwroyxPremiumUI") then
        CoreGui.SwroyxPremiumUI:Destroy()
    end

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "SwroyxPremiumUI"
    ScreenGui.Parent = CoreGui
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    -- ==========================================
    -- 1. HIỆU ỨNG INTRO (5 GIÂY)
    -- ==========================================
    local IntroFrame = Instance.new("Frame")
    IntroFrame.Size = UDim2.new(1, 0, 1, 0)
    IntroFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    IntroFrame.BackgroundTransparency = 0
    IntroFrame.Parent = ScreenGui

    -- Viền sáng xanh dương nhạt dần vào tâm
    local UIGradient = Instance.new("UIGradient")
    UIGradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(43, 228, 234)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 0, 0)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(43, 228, 234))
    }
    UIGradient.Transparency = NumberSequence.new{
        NumberSequenceKeypoint.new(0, 0.5),
        NumberSequenceKeypoint.new(0.5, 1),
        NumberSequenceKeypoint.new(1, 0.5)
    }
    UIGradient.Parent = IntroFrame

    -- Chữ Swroyx phát sáng
    local IntroText = Instance.new("TextLabel")
    IntroText.Size = UDim2.new(1, 0, 1, 0)
    IntroText.BackgroundTransparency = 1
    IntroText.Text = "[ Swroyx ]"
    IntroText.TextColor3 = Color3.fromRGB(255, 255, 255)
    IntroText.Font = Enum.Font.GothamBold
    IntroText.TextSize = 50
    IntroText.Parent = IntroFrame

    -- Text Stroke tạo hiệu ứng phát sáng
    local TextStroke = Instance.new("TextStroke")
    TextStroke.Color = Color3.fromRGB(255, 255, 255)
    TextStroke.Transparency = 0.8
    TextStroke.Thickness = 2
    TextStroke.Parent = IntroText

    -- ==========================================
    -- 2. MAIN UI (Được ẩn trong 5s đầu)
    -- ==========================================
    local MainFrame = Instance.new("Frame")
    MainFrame.Name = "MainFrame"
    MainFrame.Size = UDim2.new(0, 650, 0, 420)
    MainFrame.Position = UDim2.new(0.5, -325, 0.5, -210)
    MainFrame.BackgroundColor3 = Color3.fromRGB(28, 30, 36) -- Màu nền tối chính xác
    MainFrame.Visible = false
    MainFrame.ClipsDescendants = true
    MainFrame.Parent = ScreenGui

    local MainCorner = Instance.new("UICorner")
    MainCorner.CornerRadius = UDim.new(0, 8)
    MainCorner.Parent = MainFrame

    -- Sidebar Trái
    local Sidebar = Instance.new("Frame")
    Sidebar.Size = UDim2.new(0, 180, 1, 0)
    Sidebar.BackgroundColor3 = Color3.fromRGB(35, 38, 46)
    Sidebar.BorderSizePixel = 0
    Sidebar.Parent = MainFrame

    -- Avatar thay cho logo CK
    local AvatarImage = Instance.new("ImageLabel")
    AvatarImage.Size = UDim2.new(0, 50, 0, 50)
    AvatarImage.Position = UDim2.new(0, 15, 0, 15)
    AvatarImage.BackgroundTransparency = 1
    AvatarImage.Image = "rbxassetid://16060333448"
    AvatarImage.Parent = Sidebar

    local AvatarCorner = Instance.new("UICorner")
    AvatarCorner.CornerRadius = UDim.new(1, 0)
    AvatarCorner.Parent = AvatarImage

    -- Title Text
    local TitleText = Instance.new("TextLabel")
    TitleText.Size = UDim2.new(0, 100, 0, 20)
    TitleText.Position = UDim2.new(0, 75, 0, 20)
    TitleText.BackgroundTransparency = 1
    TitleText.Text = "[ Swroyx | Premium ]"
    TitleText.TextColor3 = Color3.fromRGB(43, 228, 234)
    TitleText.Font = Enum.Font.GothamBold
    TitleText.TextSize = 12
    TitleText.TextXAlignment = Enum.TextXAlignment.Left
    TitleText.Parent = Sidebar

    local AuthorText = Instance.new("TextLabel")
    AuthorText.Size = UDim2.new(0, 100, 0, 20)
    AuthorText.Position = UDim2.new(0, 75, 0, 35)
    AuthorText.BackgroundTransparency = 1
    AuthorText.Text = "[ By: pro ]"
    AuthorText.TextColor3 = Color3.fromRGB(150, 150, 150)
    AuthorText.Font = Enum.Font.Gotham
    AuthorText.TextSize = 11
    AuthorText.TextXAlignment = Enum.TextXAlignment.Left
    AuthorText.Parent = Sidebar

    -- Container chứa chức năng bên phải
    local ContentContainer = Instance.new("ScrollingFrame")
    ContentContainer.Size = UDim2.new(1, -190, 1, -20)
    ContentContainer.Position = UDim2.new(0, 190, 0, 10)
    ContentContainer.BackgroundTransparency = 1
    ContentContainer.ScrollBarThickness = 2
    ContentContainer.Parent = MainFrame

    local ContentLayout = Instance.new("UIListLayout")
    ContentLayout.SortOrder = Enum.SortOrder.LayoutOrder
    ContentLayout.Padding = UDim.new(0, 10)
    ContentLayout.Parent = ContentContainer

    -- ==========================================
    -- 3. NÚT SHOW/HIDE BÊN NGOÀI
    -- ==========================================
    local ToggleUIButton = Instance.new("TextButton")
    ToggleUIButton.Name = "ToggleUIButton"
    ToggleUIButton.Size = UDim2.new(0, 100, 0, 35)
    ToggleUIButton.Position = UDim2.new(0, 20, 0, 20)
    ToggleUIButton.BackgroundColor3 = Color3.fromRGB(43, 228, 234) -- Màu xanh dương nhạt
    ToggleUIButton.Text = "[ Show | Hide ]"
    ToggleUIButton.Font = Enum.Font.GothamBold
    ToggleUIButton.TextColor3 = Color3.fromRGB(20, 20, 20)
    ToggleUIButton.TextSize = 12
    ToggleUIButton.Visible = false -- Ẩn lúc intro
    ToggleUIButton.Parent = ScreenGui

    local ToggleUICorner = Instance.new("UICorner")
    ToggleUICorner.CornerRadius = UDim.new(0, 6)
    ToggleUICorner.Parent = ToggleUIButton

    -- Xử lý bật/tắt (Đã fix lỗi click không nhận)
    ToggleUIButton.MouseButton1Click:Connect(function()
        MainFrame.Visible = not MainFrame.Visible
    end)

    -- ==========================================
    -- 4. THÔNG BÁO "[ THÀNH CÔNG ]"
    -- ==========================================
    local function ShowNotification()
        local NotiFrame = Instance.new("Frame")
        NotiFrame.Size = UDim2.new(0, 200, 0, 40)
        NotiFrame.Position = UDim2.new(0.5, -100, 0, -50) -- Rớt từ trên xuống
        NotiFrame.BackgroundColor3 = Color3.fromRGB(43, 228, 234)
        NotiFrame.Parent = ScreenGui

        local NotiCorner = Instance.new("UICorner")
        NotiCorner.CornerRadius = UDim.new(0, 6)
        NotiCorner.Parent = NotiFrame

        local NotiText = Instance.new("TextLabel")
        NotiText.Size = UDim2.new(1, 0, 1, 0)
        NotiText.BackgroundTransparency = 1
        NotiText.Text = "[ Thành công ]"
        NotiText.Font = Enum.Font.GothamBold
        NotiText.TextColor3 = Color3.fromRGB(20, 20, 20)
        NotiText.TextSize = 14
        NotiText.Parent = NotiFrame

        -- Tween rớt xuống
        TweenService:Create(NotiFrame, TweenInfo.new(0.5, Enum.EasingStyle.Back), {Position = UDim2.new(0.5, -100, 0, 20)}):Play()
        
        -- Mất sau 5s
        task.delay(5, function()
            local fadeOut = TweenService:Create(NotiFrame, TweenInfo.new(0.5), {Position = UDim2.new(0.5, -100, 0, -50), BackgroundTransparency = 1})
            TweenService:Create(NotiText, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
            fadeOut:Play()
            fadeOut.Completed:Connect(function() NotiFrame:Destroy() end)
        end)
    end

    -- ==========================================
    -- 5. LOGIC CHẠY INTRO 5 GIÂY
    -- ==========================================
    task.spawn(function()
        -- Nhấp nháy chữ Swroyx
        local tweenInfo = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
        local glowTween = TweenService:Create(IntroText, tweenInfo, {TextTransparency = 0.5})
        glowTween:Play()

        task.wait(5) -- Đợi 5 giây

        -- Làm mờ Intro
        local fadeIntro = TweenService:Create(IntroFrame, TweenInfo.new(1), {BackgroundTransparency = 1})
        TweenService:Create(IntroText, TweenInfo.new(1), {TextTransparency = 1}):Play()
        TweenService:Create(TextStroke, TweenInfo.new(1), {Transparency = 1}):Play()
        fadeIntro:Play()
        
        fadeIntro.Completed:Connect(function()
            IntroFrame:Destroy()
            MainFrame.Visible = true
            ToggleUIButton.Visible = true
            ShowNotification()
        end)
    end)

    -- ==========================================
    -- 6. CÁC HÀM TẠO CHỨC NĂNG BÊN TRONG UI
    -- ==========================================
    local WindowAPI = {}
    
    function WindowAPI:AddToggle(text, callback)
        local ToggleFrame = Instance.new("Frame")
        ToggleFrame.Size = UDim2.new(1, -20, 0, 35)
        ToggleFrame.BackgroundColor3 = Color3.fromRGB(35, 38, 46)
        ToggleFrame.Parent = ContentContainer
        Instance.new("UICorner", ToggleFrame).CornerRadius = UDim.new(0, 6)

        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(1, -60, 1, 0)
        Label.Position = UDim2.new(0, 15, 0, 0)
        Label.BackgroundTransparency = 1
        Label.Text = text
        Label.TextColor3 = Color3.fromRGB(200, 200, 200)
        Label.Font = Enum.Font.Gotham
        Label.TextSize = 13
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.Parent = ToggleFrame

        local ToggleBtn = Instance.new("TextButton")
        ToggleBtn.Size = UDim2.new(0, 40, 0, 20)
        ToggleBtn.Position = UDim2.new(1, -50, 0.5, -10)
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        ToggleBtn.Text = ""
        ToggleBtn.Parent = ToggleFrame
        Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(1, 0)

        local Circle = Instance.new("Frame")
        Circle.Size = UDim2.new(0, 16, 0, 16)
        Circle.Position = UDim2.new(0, 2, 0.5, -8)
        Circle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        Circle.Parent = ToggleBtn
        Instance.new("UICorner", Circle).CornerRadius = UDim.new(1, 0)

        local Toggled = false
        ToggleBtn.MouseButton1Click:Connect(function()
            Toggled = not Toggled
            if Toggled then
                TweenService:Create(ToggleBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(43, 228, 234)}):Play()
                TweenService:Create(Circle, TweenInfo.new(0.2), {Position = UDim2.new(1, -18, 0.5, -8)}):Play()
            else
                TweenService:Create(ToggleBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(50, 50, 50)}):Play()
                TweenService:Create(Circle, TweenInfo.new(0.2), {Position = UDim2.new(0, 2, 0.5, -8)}):Play()
            end
            callback(Toggled)
        end)
    end

    function WindowAPI:AddButton(text, callback)
        local Button = Instance.new("TextButton")
        Button.Size = UDim2.new(1, -20, 0, 40)
        Button.BackgroundColor3 = Color3.fromRGB(43, 228, 234)
        Button.Text = text
        Button.Font = Enum.Font.GothamBold
        Button.TextColor3 = Color3.fromRGB(20, 20, 20)
        Button.TextSize = 14
        Button.Parent = ContentContainer
        Instance.new("UICorner", Button).CornerRadius = UDim.new(0, 6)

        Button.MouseButton1Click:Connect(function()
            callback()
        end)
    end

    -- Thêm chức năng kéo thả UI (Draggable)
    local UserInputService = game:GetService("UserInputService")
    local dragging, dragInput, dragStart, startPos
    local function update(input)
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
    Sidebar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = MainFrame.Position
            input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
        end
    end)
    Sidebar.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then update(input) end
    end)

    return WindowAPI
end

return SwroyxLib
