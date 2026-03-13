-- ULTRA MAX FPS REDUCTION

local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local Terrain = Workspace:FindFirstChildOfClass("Terrain")

-- Disable lighting features
Lighting.GlobalShadows = false
Lighting.FogEnd = 9e9
Lighting.Brightness = 1

for _,v in pairs(Lighting:GetChildren()) do
    if v:IsA("PostEffect") then
        v.Enabled = false
    end
end

-- Function to simplify parts
local function optimize(obj)
    if obj:IsA("BasePart") then
        obj.Material = Enum.Material.SmoothPlastic
        obj.Reflectance = 0
        obj.CastShadow = false
    end
    
    if obj:IsA("Decal") or obj:IsA("Texture") then
        obj:Destroy()
    end
    
    if obj:IsA("ParticleEmitter") then
        obj.Rate = 0
    end
    
    if obj:IsA("Trail") then
        obj.Enabled = false
    end
    
    if obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") then
        obj.Enabled = false
    end
    
    if obj:IsA("Beam") then
        obj.Enabled = false
    end
    
    if obj:IsA("Explosion") then
        obj.BlastPressure = 0
        obj.BlastRadius = 0
    end
    
    if obj:IsA("PointLight") or obj:IsA("SpotLight") or obj:IsA("SurfaceLight") then
        obj.Enabled = false
    end
end

-- Optimize existing objects
for _,v in pairs(Workspace:GetDescendants()) do
    optimize(v)
end

-- Optimize new objects
Workspace.DescendantAdded:Connect(function(v)
    optimize(v)
end)

-- Reduce terrain effects
if Terrain then
    Terrain.WaterWaveSize = 0
    Terrain.WaterWaveSpeed = 0
    Terrain.WaterReflectance = 0
    Terrain.WaterTransparency = 1
end

print("MAX FPS MODE ENABLED")
