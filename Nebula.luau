local Players: Players = game:GetService("Players")
local ReplicatedStorage: ReplicatedStorage = game:GetService("ReplicatedStorage")

local TexturePack: {Instance} = game:GetObjects("rbxassetid://14654171957")
local Import: Instance = TexturePack[1]
Import.Parent = ReplicatedStorage
for _, Part: Instance in Import:GetDescendants() do
    if Part:IsA("BasePart") then
        pcall(function()
            Part.CanCollide = false
            Part.CanQuery = false
        end)
    end
end

local TexturePackTable = {
    {
        Name = "wood_sword",
        Offset = CFrame.Angles(0, math.rad(-89), math.rad(-90)),
        Model = Import:WaitForChild("Wood_Sword")
    },
    {
        Name = "stone_sword",
        Offset = CFrame.Angles(0, math.rad(-89), math.rad(-90)),
        Model = Import:WaitForChild("Stone_Sword")
    },
    {
        Name = "iron_sword",
        Offset = CFrame.Angles(0, math.rad(-89), math.rad(-90)),
        Model = Import:WaitForChild("Iron_Sword")
    },
    {
        Name = "diamond_sword",
        Offset = CFrame.Angles(0, math.rad(-89), math.rad(-90)),
        Model = Import:WaitForChild("Diamond_Sword")
    },
    {
        Name = "emerald_sword",
        Offset = CFrame.Angles(0, math.rad(-89), math.rad(-90)),
        Model = Import:WaitForChild("Emerald_Sword")
    },
    {
        Name = "rageblade",
        Offset = CFrame.Angles(0, math.rad(-89), math.rad(-90)),
        Model = Import:WaitForChild("Rageblade")
    },
    {
        Name = "wood_scythe",
        Offset = CFrame.Angles(0, math.rad(89), math.rad(-90)),
        Model = Import:WaitForChild("Wood_Scythe")
    },
    {
        Name = "stone_scythe",
        Offset = CFrame.Angles(0, math.rad(89), math.rad(-90)),
        Model = Import:WaitForChild("Stone_Scythe")
    },
    {
        Name = "iron_scythe",
        Offset = CFrame.Angles(0, math.rad(89), math.rad(-90)),
        Model = Import:WaitForChild("Iron_Scythe")
    },
    {
        Name = "diamond_scythe",
        Offset = CFrame.Angles(0, math.rad(89), math.rad(-90)),
        Model = Import:WaitForChild("Diamond_Scythe")
    },
    {
        Name = "wood_pickaxe",
        Offset = CFrame.Angles(0, math.rad(-10), math.rad(-95)),
        Model = Import:WaitForChild("Wood_Pickaxe")
    },
    {
        Name = "stone_pickaxe",
        Offset = CFrame.Angles(0, math.rad(-10), math.rad(-95)),
        Model = Import:WaitForChild("Stone_Pickaxe")
    },
    {
        Name = "iron_pickaxe",
        Offset = CFrame.Angles(0, math.rad(-10), math.rad(-95)),
        Model = Import:WaitForChild("Iron_Pickaxe")
    },
    {
        Name = "diamond_pickaxe",
        Offset = CFrame.Angles(0, math.rad(-89), math.rad(-95)),
        Model = Import:WaitForChild("Diamond_Pickaxe")
    },
    {
        Name = "diamond",
        Offset = CFrame.Angles(0, math.rad(-90), math.rad(90)),
        Model = Import:WaitForChild("Diamond")
    },
    {
        Name = "iron",
        Offset = CFrame.Angles(0, math.rad(-90), math.rad(90)),
        Model = Import:WaitForChild("Iron")
    },
    {
        Name = "emerald",
        Offset = CFrame.Angles(0, math.rad(-90), math.rad(90)),
        Model = Import:WaitForChild("Emerald")
    }
}

local Clones: {Instance} = {}
local Hidden: {[BasePart]: number} = {}

local Connection: RBXScriptConnection = workspace.CurrentCamera:WaitForChild("Viewmodel").ChildAdded:Connect(function(Tool: Instance)
    if not Tool:IsA("Accessory") then
        return
    end

    for _, Entry in TexturePackTable do
        if Entry.Name ~= Tool.Name then
            continue
        end

        for _, Part: Instance in Tool:GetDescendants() do
            if Part:IsA("BasePart") then
                if Hidden[Part] == nil then
                    Hidden[Part] = Part.Transparency
                end
                Part.Transparency = 1
                pcall(function()
                    Part.CanCollide = false
                    Part.CanQuery = false
                end)
            end
        end

        local Handle: BasePart = Tool:WaitForChild("Handle") :: BasePart
        local Model: any = Entry.Model:Clone()
        for _, Part: Instance in Model:GetDescendants() do
            if Part:IsA("BasePart") then
                pcall(function()
                    Part.CanCollide = false
                    Part.CanQuery = false
                end)
            end
        end
        Model.Name = Entry.Name
        Model.Size *= Vector3.new(1.375, 1.375, 1.375)
        Model.CFrame = Handle.CFrame * Entry.Offset * CFrame.Angles(0, math.rad(-50), 0)
        Model.Parent = Tool
        local Weld: WeldConstraint = Instance.new("WeldConstraint")
        Weld.Name = "WeldConstraint"
        Weld.Part0 = Model
        Weld.Part1 = Handle
        Weld.Parent = Model
        table.insert(Clones, Model)

        local Character: Model? = Players.LocalPlayer.Character
        local Tool2: Instance? = Character and Character:WaitForChild(Entry.Name) or nil
        if Tool2 then
            for _, Part: Instance in Tool2:GetDescendants() do
                if Part:IsA("BasePart") then
                    if Hidden[Part] == nil then
                        Hidden[Part] = Part.Transparency
                    end
                    Part.Transparency = 1
                end
            end

            local Handle2: BasePart = Tool2:WaitForChild("Handle") :: BasePart
            local Model2: any = Entry.Model:Clone()
            for _, Part: Instance in Model2:GetDescendants() do
                if Part:IsA("BasePart") then
                    pcall(function()
                        Part.CanCollide = false
                        Part.CanQuery = false
                    end)
                end
            end
            Model2.Name = Entry.Name
            Model2.Anchored = false
            Model2.CFrame = Handle2.CFrame * Entry.Offset * CFrame.Angles(0, math.rad(-50), 0)
            if Entry.Name == "iron" then
                Model2.CFrame *= CFrame.new(0, -0.24, 0)
            elseif Entry.Name == "diamond" then
                Model2.CFrame *= CFrame.new(0, 0.027, 0)
            elseif Entry.Name == "emerald" then
                Model2.CFrame *= CFrame.new(0, 0.001, 0)
            elseif Entry.Name:find("pickaxe") then
                Model2.CFrame = (Model2.CFrame * CFrame.new(-0.2, 0, -2.4)) + Vector3.new(0, 0, 2.12)
            elseif Entry.Name:find("scythe") then
                Model2.CFrame *= CFrame.new(-1.15, 0.2, -2.1)
            elseif Entry.Name == "rageblade" then
                Model2.CFrame *= CFrame.new(0.7, 0, -1)
            elseif Entry.Name:find("sword") then
                Model2.CFrame = (Model2.CFrame * CFrame.new(0.6, 0, -1.1)) + Vector3.new(0, 0, 0.3)
            end
            Model2.Parent = Tool2
            local Weld2: WeldConstraint = Instance.new("WeldConstraint")
            Weld2.Name = "WeldConstraint"
            Weld2.Part0 = Model2
            Weld2.Part1 = Handle2
            Weld2.Parent = Model2
            table.insert(Clones, Model2)
        end
    end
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