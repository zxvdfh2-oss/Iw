# Iw
iul -- [[ AI ROBOTIC AUTO-PLAY SYSTEM ]] --
-- Bản quyền logic bởi Ninja

local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")

_G.AI_Active = true -- Biến bật/tắt AI

-- Hàm tìm kiếm mục tiêu gần nhất (Quái vật hoặc Item)
function FindNearestTarget()
    local MaxDistance = 500 -- Khoảng cách quét
    local Target = nil
    
    -- Giả sử mục tiêu nằm trong Workspace.Enemies
    for _, v in pairs(game.Workspace:GetChildren()) do
        if v:FindFirstChild("Humanoid") and v.Name ~= Player.Name then
            local Distance = (HumanoidRootPart.Position - v.HumanoidRootPart.Position).Magnitude
            if Distance < MaxDistance then
                MaxDistance = Distance
                Target = v
            end
        end
    end
    return Target
end

-- Vòng lặp chính của AI
spawn(function()
    while _G.AI_Active do
        task.wait(0.1)
        
        local Target = FindNearestTarget()
        
        if Target and Target:FindFirstChild("HumanoidRootPart") then
            -- Logic AI di chuyển: Bay đến phía sau mục tiêu (Tránh bị đánh)
            HumanoidRootPart.CFrame = Target.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
            
            -- Logic AI hành động: Tự động nhấn chuột trái để tấn công
            local VirtualUser = game:GetService("VirtualUser")
            VirtualUser:CaptureController()
            VirtualUser:ClickButton1(Vector2.new(0,0))
            
            print("AI đang xử lý mục tiêu: " .. Target.Name)
        else
            print("AI đang quét tìm mục tiêu...")
        end
    end
end)

print("AI Executor đã được kích hoạt thành công!")
