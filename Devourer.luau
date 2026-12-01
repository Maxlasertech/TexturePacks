local Players: Players = game:GetService("Players")
local ReplicatedStorage: ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace: Workspace = game:GetService("Workspace")

local Objs: {Instance} = game:GetObjects("rbxassetid://14258977192")
local Import: Instance = Objs[1]
Import.Parent = ReplicatedStorage
for _, Part: Instance in Import:GetDescendants() do
    if Part:IsA("BasePart") then
        pcall(function(): ()
            Part.CanCollide = false
            Part.CanQuery = false
        end)
    end
end

local Index = {
    {
        name = "wood_sword",
        offset = CFrame.Angles(math.rad(0),math.rad(-100),math.rad(-90)),
        model = Import:WaitForChild("Wood_Sword")
    },
    {
        name = "stone_sword",
        offset = CFrame.Angles(math.rad(0),math.rad(-100),math.rad(-90)),
        model = Import:WaitForChild("Stone_Sword")
    },
    {
        name = "iron_sword",
        offset = CFrame.Angles(math.rad(0),math.rad(-100),math.rad(-90)),
        model = Import:WaitForChild("Iron_Sword")
    },
    {
        name = "diamond_sword",
        offset = CFrame.Angles(math.rad(0),math.rad(-100),math.rad(-90)),
        model = Import:WaitForChild("Diamond_Sword")
    },
    {
        name = "emerald_sword",
        offset = CFrame.Angles(math.rad(0),math.rad(-100),math.rad(-90)),
        model = Import:WaitForChild("Emerald_Sword")
    },
    {
        name = "rageblade",
        offset = CFrame.Angles(math.rad(0),math.rad(-100),math.rad(-90)),
        model = Import:WaitForChild("Rageblade")
    },
    {
        name = "wood_pickaxe",
        offset = CFrame.Angles(math.rad(0), math.rad(-180), math.rad(-95)),
        model = Import:WaitForChild("Wood_Pickaxe")
    },
    {
        name = "stone_pickaxe",
        offset = CFrame.Angles(math.rad(0), math.rad(-180), math.rad(-95)),
        model = Import:WaitForChild("Stone_Pickaxe")
    },
    {
        name = "iron_pickaxe",
        offset = CFrame.Angles(math.rad(0), math.rad(-18033), math.rad(-95)),
        model = Import:WaitForChild("Iron_Pickaxe")
    },
    {
        name = "diamond_pickaxe",
        offset = CFrame.Angles(math.rad(0), math.rad(80), math.rad(-95)),
        model = Import:WaitForChild("Diamond_Pickaxe")
    },
    {
        name = "wood_axe",
        offset = CFrame.Angles(math.rad(0), math.rad(-10), math.rad(-95)),
        model = Import:WaitForChild("Wood_Axe")
    },
    {
        name = "stone_axe",
        offset = CFrame.Angles(math.rad(0), math.rad(-10), math.rad(-95)),
        model = Import:WaitForChild("Stone_Axe")
    },
    {
        name = "iron_axe",
        offset = CFrame.Angles(math.rad(0), math.rad(-10), math.rad(-95)),
        model = Import:WaitForChild("Iron_Axe")
    },
    {
        name = "diamond_axe",
        offset = CFrame.Angles(math.rad(0), math.rad(-89), math.rad(-95)),
        model = Import:WaitForChild("Diamond_Axe")
    }
}

local Clones: {Instance} = {}
local Hidden: {[BasePart]: number} = {}

local Connection: RBXScriptConnection = Workspace:WaitForChild("Camera", 9e9).Viewmodel.ChildAdded:Connect(function(Tool: Instance): ()
    if not Tool:IsA("Accessory") then
        return
    end

    for _, Entry in Index do
        if Entry.name ~= Tool.Name then
            continue
        end

        for _, Part: Instance in Tool:GetDescendants() do
            if Part:IsA("BasePart") then
                if Hidden[Part] == nil then
                    Hidden[Part] = Part.Transparency
                end
                Part.Transparency = 1
                pcall(function(): ()
                    Part.CanCollide = false
                    Part.CanQuery = false
                end)
            end
        end

        local Model: any = Entry.model:Clone()
        for _, Part: Instance in Model:GetDescendants() do
            if Part:IsA("BasePart") then
                pcall(function(): ()
                    Part.CanCollide = false
                    Part.CanQuery = false
                end)
            end
        end
        local Handle: BasePart = Tool:WaitForChild("Handle") :: BasePart
        Model.CFrame = Handle.CFrame * Entry.offset * CFrame.Angles(0, math.rad(-50), 0)
        Model.Size *= Vector3.new(1.375, 1.375, 1.375)
        Model.Parent = Tool
        local Weld: WeldConstraint = Instance.new("WeldConstraint")
        Weld.Part0 = Model
        Weld.Part1 = Handle
        Weld.Parent = Model
        table.insert(Clones, Model)

        local Character: Model? = Players.LocalPlayer.Character
        local Tool2: Instance? = Character and Character:WaitForChild(Tool.Name) or nil
        if Tool2 then
            for _, Part: Instance in Tool2:GetDescendants() do
                if Part:IsA("BasePart") then
                    if Hidden[Part] == nil then
                        Hidden[Part] = Part.Transparency
                    end
                    Part.Transparency = 1
                    pcall(function(): ()
                        Part.CanCollide = false
                        Part.CanQuery = false
                    end)
                end
            end

            local Model2: any = Entry.model:Clone()
            for _, Part: Instance in Model2:GetDescendants() do
                if Part:IsA("BasePart") then
                    pcall(function(): ()
                        Part.CanCollide = false
                        Part.CanQuery = false
                    end)
                end
            end
            local Handle2: BasePart = Tool2:WaitForChild("Handle") :: BasePart
            Model2.Anchored = false
            Model2.CFrame = Handle2.CFrame * Entry.offset * CFrame.Angles(0, math.rad(-50), 0) * CFrame.new(0.7, 0, -0.8)
            Model2.Parent = Tool2
            local Weld2: WeldConstraint = Instance.new("WeldConstraint")
            Weld2.Part0 = Model2
            Weld2.Part1 = Handle2
            Weld2.Parent = Model2
            table.insert(Clones, Model2)
        end
    end
end)

getgenv().texturepack = Connection

return function(): ()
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