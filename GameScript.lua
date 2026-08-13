-- Konfigurasi Akun Kamu
local LINK_PROFIL = "https://roblox.com.bz/users/8692078709/profile" -- Ganti dengan ID profilmu

-- Membuat ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "FollowUI"
ScreenGui.Parent = game.CoreGui -- Menampilkan di UI Roblox

-- Membuat Frame Utama
local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 300, 0, 150)
Frame.Position = UDim2.new(0.5, -150, 0.5, -75)
Frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
Frame.BorderSizePixel = 0
Frame.Parent = ScreenGui

-- Membuat Label Instruksi
local TextLabel = Instance.new("TextLabel")
TextLabel.Size = UDim2.new(1, 0, 0, 50)
TextLabel.Text = "Follow my account for this script!"
TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TextLabel.BackgroundTransparency = 1
TextLabel.Parent = Frame

-- Membuat Tombol Add Friend
local Button = Instance.new("TextButton")
Button.Size = UDim2.new(0.8, 0, 0, 40)
Button.Position = UDim2.new(0.1, 0, 0.6, 0)
Button.Text = "Add Friend / Follow"
Button.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
Button.TextColor3 = Color3.fromRGB(255, 255, 255)
Button.Parent = Frame

-- Fungsi saat tombol diklik
Button.MouseButton1Click:Connect(function()
    -- Cara membuka URL di executor
    if syn then
        syn.request({Url = LINK_PROFIL, Method = "GET"}) -- Synapse
    elseif setclipboard then
        setclipboard(LINK_PROFIL)
        Button.Text = "Link copied!"
        wait(2)
        Button.Text = "Add Friend / Follow"
    else
        -- Jika tidak ada fitur browser otomatis, kita copy ke clipboard
        setclipboard(LINK_PROFIL)
        TextLabel.Text = "Link copied to clipboard!"
    end
end)

-- Membuat Tombol Tutup (Opsional)
local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(0.9, 0, 0, 0)
CloseButton.Text = "X"
CloseButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
CloseButton.Parent = Frame

CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)
