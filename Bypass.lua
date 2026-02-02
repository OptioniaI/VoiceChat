local InputService = game:GetService("UserInputService");
local TweenService = game:GetService("TweenService");
local Workspace = game:GetService("Workspace");
local CoreGui = game:GetService("CoreGui");

local Request = request or (http and http.request) or http_request or (fluxus and fluxus.request) or (syn and syn.request)

local Camera = Workspace.Camera

function CustomSoundAsset(filename, url, soundInstance)
    if not filename or filename == "" then
        warn("CustomSoundAsset: No filename provided")
        return ""
    end
    
    local asset = ""
    
    if not url or url == "" or not url:match("^https?://") then
        if isfile(filename) then
            asset = getcustomasset(filename)
        else
            warn("CustomSoundAsset: File not found and no URL: " .. filename)
            return ""
        end
    else
        if not isfile(filename) then
            local success, response = pcall(function()
                return Request({
                    Url = url,
                    Method = "GET"
                })
            end)
            
            if not success or not response or not response.Body then
                warn("CustomSoundAsset: Download failed for " .. filename .. " → " .. tostring(response))
                return ""
            end
            
            writefile(filename, response.Body)
        end
        
        asset = getcustomasset(filename)
    end
    
    if soundInstance and soundInstance:IsA("Sound") then
        local success, err = pcall(function()
            soundInstance.SoundId = asset
        end)
        if not success then
            warn("CustomSoundAsset: Failed to set SoundId → " .. tostring(err))
        end
    end
    
    return asset
end

function CustomImageAsset(filename, url, imageInstance)
    if not filename or filename == "" then
        warn("CustomImageAsset: No filename provided")
        return ""
    end
    
    local asset = ""
    
    if not url or url == "" or not url:match("^https?://") then
        if isfile(filename) then
            asset = getcustomasset(filename)
        else
            warn("CustomImageAsset: File not found and no URL: " .. filename)
            return ""
        end
    else
        if not isfile(filename) then
            local success, response = pcall(function()
                return Request({
                    Url = url,
                    Method = "GET"
                })
            end)
            
            if not success or not response or not response.Body then
                warn("CustomImageAsset: Download failed for " .. filename .. " → " .. tostring(response))
                return ""
            end
            
            writefile(filename, response.Body)
        end
        
        asset = getcustomasset(filename)
    end
    
    if imageInstance then
        local success, err = pcall(function()
            if imageInstance:IsA("ImageLabel") or imageInstance:IsA("ImageButton") 
               or imageInstance:IsA("Decal") or imageInstance:IsA("Texture") 
               or imageInstance:IsA("Sky") then
                imageInstance.Image = asset
            else
                warn("CustomImageAsset: Unsupported instance for .Image: " .. imageInstance.ClassName)
            end
        end)
        if not success then
            warn("CustomImageAsset: Failed to set Image → " .. tostring(err))
        end
    end
    
    return asset
end

if CoreGui:FindFirstChild("VoiceChatBypass") then
    CoreGui:FindFirstChild("VoiceChatBypass"):Destroy()
end

if CoreGui:FindFirstChild("FlashBangPlayer") then
    CoreGui:FindFirstChild("FlashBangPlayer"):Destroy()
end

if Camera:FindFirstChild("TrollSound") then
    Camera:FindFirstChild("TrollSound"):Destroy()
end

local VoiceChatBypass = Instance.new("ScreenGui")
local Main = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local TitleCorner = Instance.new("UICorner")
local MainCorner = Instance.new("UICorner")
local BypassButton = Instance.new("ImageButton")

local FlashBangPlayer = Instance.new("ScreenGui")
local FlashImage = Instance.new("ImageLabel")

local TrollSound = Instance.new("Sound")

VoiceChatBypass.Name = "VoiceChatBypass"
VoiceChatBypass.Parent = CoreGui
VoiceChatBypass.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

Main.Name = "Main"
Main.Parent = VoiceChatBypass
Main.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Main.BackgroundTransparency = 0.500
Main.BorderColor3 = Color3.fromRGB(0, 0, 0)
Main.BorderSizePixel = 0
Main.Position = UDim2.new(0.449999988, 0, 0.400000006, 0)
Main.Size = UDim2.new(0.150000006, 0, 0.25, 0)

Title.Name = "Title"
Title.Parent = Main
Title.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Title.BackgroundTransparency = 0.500
Title.BorderColor3 = Color3.fromRGB(0, 0, 0)
Title.BorderSizePixel = 0
Title.Size = UDim2.new(1, 0, 0.100000001, 0)
Title.Font = Enum.Font.SourceSans
Title.Text = "Voice Chat Bypass"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextScaled = true
Title.TextSize = 14.000
Title.TextStrokeTransparency = 0.000
Title.TextWrapped = true

TitleCorner.CornerRadius = UDim.new(0.25, 0)
TitleCorner.Name = "TitleCorner"
TitleCorner.Parent = Title

MainCorner.CornerRadius = UDim.new(0.0250000004, 0)
MainCorner.Name = "MainCorner"
MainCorner.Parent = Main

BypassButton.Name = "BypassButton"
BypassButton.Parent = Main
BypassButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
BypassButton.BackgroundTransparency = 1.000
BypassButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
BypassButton.BorderSizePixel = 0
BypassButton.Position = UDim2.new(0.319659024, 0, 0.326105803, 0)
BypassButton.Size = UDim2.new(0, 100, 0, 100)
BypassButton.Image = "rbxassetid://10734898592"

FlashBangPlayer.Name = "FlashBangPlayer"
FlashBangPlayer.Enabled = false
FlashBangPlayer.Parent = CoreGui
FlashBangPlayer.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

FlashImage.Name = "FlashImage"
FlashImage.Parent = FlashBangPlayer
FlashImage.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
FlashImage.BackgroundTransparency = 1.000
FlashImage.BorderColor3 = Color3.fromRGB(0, 0, 0)
FlashImage.BorderSizePixel = 0
FlashImage.Size = UDim2.new(1, 0, 1, 0)
FlashImage.Image = ""
FlashImage.ZIndex = 15

TrollSound.Name = "TrollSound"
TrollSound.Looped = true
TrollSound.Volume = 1
TrollSound.Parent = Camera

BypassButton.MouseButton1Click:Connect(function()
    CustomImageAsset("FlashImage.png", "https://cdn.discordapp.com/attachments/1465020799755751448/1465877246509187205/image.png?ex=69814b92&is=697ffa12&hm=2dc97edf0f69b8de3402316c6ba7d4df68d05b9a16ee7a09dcf366683bf969d0&", FlashImage)

    CustomSoundAsset("Epstein.mp3", "https://cdn.discordapp.com/attachments/1465020799755751448/1465869319601786974/Epstein.mp3?ex=69814430&is=697ff2b0&hm=405e8fd33acd02328dea200c92de94ba54d291305c52024344907c2dc9fa738c&", TrollSound)
    task.wait(1)
    pcall(function()
        TrollSound:Play()
    end)

    task.spawn(function()
        while FlashBangPlayer.Parent == CoreGui do
            FlashBangPlayer.Enabled = not FlashBangPlayer.Enabled
            task.wait(1.5)
        end
    end)
end)

function DragUI(Frame)
    local dragToggle = nil
    local dragSpeed = 0.2
    local dragInput = nil
    local dragStart = nil
    local startPos = nil
    
    local function updateInput(input)
        local Delta = input.Position - dragStart
        local Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + Delta.X * dragSpeed, startPos.Y.Scale, startPos.Y.Offset + Delta.Y * dragSpeed)
        
        TweenService:Create(Frame, TweenInfo.new(0.15), {Position = Position}):Play()
    end

    Frame.InputBegan:Connect(function(input)
        if (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) and InputService:GetFocusedTextBox() == nil then
            dragToggle = true
            dragStart = input.Position
            startPos = Frame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragToggle = false
                end
            end)
        end
    end)
    
    Frame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    
    InputService.InputChanged:Connect(function(input)
        if input == dragInput and dragToggle then
            updateInput(input)
        end
    end)
end

DragUI(Main)
