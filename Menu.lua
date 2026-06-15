-- All-in-One Movement & Troll Script
local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")
local root = char:WaitForChild("HumanoidRootPart")

-- Управление физикой
local flying = false
local noclip = false

-- Скорость и прыжки
hum.WalkSpeed = 16
hum.JumpPower = 50

-- 1. Ноуклип (отключает столкновения)
game:GetService("RunService").Stepped:Connect(function()
    if noclip then
        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
    end
end)

-- 2. Флинг (раскрутка)
local function Fling()
    local bv = Instance.new("BodyAngularVelocity", root)
    bv.AngularVelocity = Vector3.new(0, 9999, 0)
    task.wait(0.5); bv:Destroy()
end

-- 3. Айджамп (двойной прыжок)
local canDoubleJump = true
game:GetService("UserInputService").JumpRequest:Connect(function()
    if canDoubleJump then
        hum:ChangeState(Enum.HumanoidStateType.Jumping)
        canDoubleJump = false
        task.wait(0.5); canDoubleJump = true
    end
end)

-- Управление (Пример использования через консоль или GUI)
-- noclip = not noclip (Переключатель)
-- hum.WalkSpeed = hum.WalkSpeed + 10 (Плюс скорость)
-- hum.WalkSpeed = hum.WalkSpeed - 10 (Минус скорость)
-- hum.JumpPower = hum.JumpPower + 10 (Плюс прыжок)
-- hum.JumpPower = hum.JumpPower - 10 (Минус прыжок)
