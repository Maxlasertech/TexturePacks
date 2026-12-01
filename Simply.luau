local ReplicatedStorage: ReplicatedStorage = game:GetService("ReplicatedStorage")

if getgenv().texturepack then
    pcall(function()
        getgenv().texturepack:Disconnect()
    end)
end

local Pack: {Instance} = game:GetObjects("rbxassetid://117028342668949")
local Import: Instance = Pack[1]
Import.Parent = ReplicatedStorage
for _, Part: Instance in Import:GetDescendants() do
    if Part:IsA("BasePart") then
        pcall(function()
            Part.CanCollide = false
            Part.CanQuery = false
        end)
    end
end

local Items: {Instance} = Import:GetChildren()
local Clones: {Instance} = {}
local Hidden: {[BasePart]: number} = {}

local Connection: RBXScriptConnection = workspace.CurrentCamera.Viewmodel.DescendantAdded:Connect(function(Tool: Instance)
    local Item: Instance? = nil
    local Offset: CFrame? = nil
    for _, v: Instance in Items do
        if v.Name:lower() == Tool.Name then
            Item = v
            if v.Name:find("Sword") then
                Offset = CFrame.Angles(0, math.rad(-100), math.rad(-90))
            elseif v.Name:find("axe") then
                Offset = CFrame.new(0, 0.45, 0) * CFrame.Angles(0, math.rad(-10), math.rad(-95))
            end
            break
        end
    end

    if not Item or not Offset then
        return
    end

    local Handle: BasePart = Tool:WaitForChild("Handle") :: BasePart
    local Mesh: any = Item:Clone()
    for _, Part: Instance in Mesh:GetDescendants() do
        if Part:IsA("BasePart") then
            pcall(function()
                Part.CanCollide = false
                Part.CanQuery = false
            end)
        end
    end
    Mesh.Anchored = false
    Mesh.CFrame = Handle.CFrame * Offset * CFrame.Angles(0, math.rad(-50), 0)
    Mesh.Size *= Vector3.new(1.375, 1.375, 1.375)
    Mesh.Parent = Tool
    local Weld: WeldConstraint = Instance.new("WeldConstraint")
    Weld.Part0 = Mesh
    Weld.Part1 = Handle
    Weld.Parent = Mesh
    table.insert(Clones, Mesh)

    if Hidden[Handle] == nil then
        Hidden[Handle] = Handle.Transparency
    end
    Handle.Transparency = 1
end)

getgenv().texturepack = Connection

return function()
    if Connection and Connection.Connected then
        Connection:Disconnect()
    end
    if getgenv().texturepack == Connection then
        getgenv().texturepack = nil
    end

    for _, Clone: Instance in Clones do
        if Clone and Clone.Parent then
            Clone:Destroy()
        end
    end
    table.clear(Clones)

    for Part: BasePart, Transparency: number in Hidden do
        if Part and Part.Parent then
            Part.Transparency = Transparency
        end
    end
    table.clear(Hidden)

    if Import and Import.Parent then
        Import:Destroy()
    end
end