-- ULTRA FPS BOOST SCRIPT
-- LocalScript (StarterPlayerScripts)

local Lighting = game:GetService("Lighting")
local Terrain = workspace:FindFirstChildOfClass("Terrain")

-- Disable lighting effects
Lighting.GlobalShadows = false
Lighting.FogEnd = 9e9
Lighting.Brightness = 1

for _,v in pairs(Lighting:GetChildren()) do
    if v:IsA("PostEffect") then
        v.Enabled = false
    end
end

-- Remove textures & heavy materials
for _,v in pairs(workspace:GetDescendants()) do
    if v:IsA("BasePart") then
        v.Material = Enum.Material.SmoothPlastic
        v.Reflectance = 0
        v.CastShadow = false
    end
    
    if v:IsA("Decal") or v:IsA("Texture") then
        v:Destroy()
    end
    
    if v:IsA("ParticleEmitter") then
        v.Rate = 0
    end
    
    if v:IsA("Trail") then
        v.Enabled = false
    end
    
    if v:IsA("Fire") or v:IsA("Smoke") or v:IsA("Sparkles") then
        v.Enabled = false
    end
    
    if v:IsA("PointLight") or v:IsA("SpotLight") or v:IsA("SurfaceLight") then
        v.Enabled = false
    end
end

-- Disable terrain water effects
if Terrain then
    Terrain.WaterWaveSize = 0
    Terrain.WaterWaveSpeed = 0
    Terrain.WaterReflectance = 0
    Terrain.WaterTransparency = 1
end

print("ULTRA FPS BOOST ENABLED")
