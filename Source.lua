local player = game.Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")
local is_enabled = false
local action_service = game:GetService("ContextActionService")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "InfiniteJumpToggleGui"
ScreenGui.Parent = PlayerGui

local ToggleButton = Instance.new("TextButton")
ToggleButton.Name = "ToggleJumpButton"
ToggleButton.Size = UDim2.new(0, 150, 0, 50)
ToggleButton.Position = UDim2.new(0.8, -75, 0.9, -25) 
ToggleButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.Text = "ПРЫЖОК: ВЫКЛ"
ToggleButton.Font = Enum.Font.SourceSansBold
ToggleButton.TextSize = 20
ToggleButton.Parent = ScreenGui

local JUMP_ACTION_NAME = "InfiniteJumpOverride"

local function handle_custom_jump(actionName, inputState, inputObject)
 if actionName == JUMP_ACTION_NAME and is_enabled then
 local char = player.Character
 local humanoid = char and char:FindFirstChild("Humanoid")

 if not humanoid or humanoid.Health <= 0 then return Enum.ContextActionResult.Pass end

 if inputState == Enum.UserInputState.Begin then
  humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
  humanoid:ChangeState(Enum.HumanoidStateType.Landed)
  humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
 end

 return Enum.ContextActionResult.Sink 
 end
 return Enum.ContextActionResult.Pass
end

local function toggle_exploit_bindings(enabled)
 action_service:UnbindAction(JUMP_ACTION_NAME)
 action_service:UnbindAction(Enum.PlayerActions.Jump) 

 if enabled then
 action_service:BindAction(
  JUMP_ACTION_NAME,
  handle_custom_jump,
  false, 
  Enum.PlayerActions.Jump
 )
 else
 action_service:BindAction(
  Enum.PlayerActions.Jump,
  function(...) return Enum.ContextActionResult.Pass end,
  false,
  Enum.PlayerActions.Jump
 )
 end
end

local function update_button_state()
 if is_enabled then
 ToggleButton.Text = "ПРЫЖОК: ВКЛ"
 ToggleButton.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
 else
 ToggleButton.Text = "ПРЫЖОК: ВЫКЛ"
 ToggleButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
 end
end

ToggleButton.MouseButton1Click:Connect(function()
 is_enabled = not is_enabled
 update_button_state()
 toggle_exploit_bindings(is_enabled)
end)

toggle_exploit_bindings(false)
update_button_state()
