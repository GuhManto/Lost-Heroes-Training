-- Apenas na cópia QA. Sem transporte, identificadores de usuário ou armazenamento.
if game.GameId ~= 10796703459 or game.PlaceId ~= 102104030378842 then return end
local p = game.Players.LocalPlayer
if p.UserId ~= game.CreatorId then return end
local gui = Instance.new("ScreenGui")
gui.Name = "QALocal"
gui.ResetOnSpawn = false
gui.Parent = p:WaitForChild("PlayerGui")
local button = Instance.new("TextButton")
button.AnchorPoint = Vector2.new(1,0)
button.Position = UDim2.new(1,-6,0,5)
button.Size = UDim2.fromOffset(46,36)
button.BackgroundColor3 = Color3.fromRGB(20,32,48)
button.BackgroundTransparency = .18
button.TextColor3 = Color3.new(1,1,1)
button.TextSize = 14
button.Text = "QA"
button.Parent = gui
local cp = game:GetService("ContentProvider")
local stats = game:GetService("Stats")
local samples, elapsed, active = {}, 0, false
local assets = "..."
local checked = false
button.Activated:Connect(function()
    active = not active
    elapsed = 0
    table.clear(samples)
    button.Size = UDim2.fromOffset(active and 274 or 46,active and 46 or 36)
    button.Text = active and "Medindo…" or "QA"
    if not active or checked then return end
    checked = true
    local ids = {
        "rbxassetid://100226088807266",
        "rbxassetid://101688261800433",
        "rbxassetid://104189718007863",
        "rbxassetid://104383332696190",
        "rbxassetid://105065164482112",
        "rbxassetid://106120972820036",
        "rbxassetid://107969921328480",
        "rbxassetid://110618827063665",
        "rbxassetid://112849133092142",
        "rbxassetid://114003268543059",
        "rbxassetid://115757258502817",
        "rbxassetid://116578120309850",
        "rbxassetid://117627323733063",
        "rbxassetid://117738625343238",
        "rbxassetid://119194795597059",
        "rbxassetid://119527542078999",
        "rbxassetid://120916033899279",
        "rbxassetid://121735476742956",
        "rbxassetid://122194393621083",
        "rbxassetid://122546119320167",
        "rbxassetid://123629174096476",
        "rbxassetid://124238870506972",
        "rbxassetid://129038691640728",
        "rbxassetid://129945883548251",
        "rbxassetid://130489077687928",
        "rbxassetid://133143793712309",
        "rbxassetid://134022041915529",
        "rbxassetid://134627214293682",
        "rbxassetid://134878988445571",
        "rbxassetid://135773113010394",
        "rbxassetid://136217185161786",
        "rbxassetid://138088652361306",
        "rbxassetid://138460869313767",
        "rbxassetid://72202988743245",
        "rbxassetid://73192654406635",
        "rbxassetid://74696332145337",
        "rbxassetid://76164445447448",
        "rbxassetid://80522963813752",
        "rbxassetid://80581860815611",
        "rbxassetid://81470813612852",
        "rbxassetid://82028279609648",
        "rbxassetid://84838095641573",
        "rbxassetid://87197936438664",
        "rbxassetid://87904884197474",
        "rbxassetid://88060629868321",
        "rbxassetid://89779677928846",
        "rbxassetid://90793401155993",
        "rbxassetid://92071098643801",
        "rbxassetid://94551636952245",
        "rbxassetid://94973338385986",
        "rbxassetid://97258317158516",
        "rbxassetid://99971895374352",
    }
    -- Os IDs em texto não identificam o tipo de recurso da malha.
    local parts, seen, status = {}, {}, {}
    for _,root in {workspace:FindFirstChild("World"),workspace:FindFirstChild("ActiveHeroes")} do
        for _,part in root:GetDescendants() do
            if part:IsA("MeshPart") and not seen[part.MeshId] then
                seen[part.MeshId] = true
                table.insert(parts,part)
            end
        end
    end
    local ok = pcall(function()
        cp:PreloadAsync(parts,function(id,result) status[id] = result end)
    end)
    local count = 0
    for _,id in ids do
        if (status[id] or cp:GetAssetFetchStatus(id)) == Enum.AssetFetchStatus.Success then count += 1 end
    end
    assets = ok and (count.."/"..#ids) or "erro"
    checked = ok and count == #ids
end)
game:GetService("RunService").RenderStepped:Connect(function(dt)
    if not active then return end
    table.insert(samples,dt)
    elapsed += dt
    if elapsed < 2 then return end
    table.sort(samples)
    button.Text = string.format("%.0f FPS · P95 %.1f ms · %.0f MB\nRefs %s · %s",
        #samples/elapsed,samples[math.ceil(#samples*.95)]*1000,stats:GetTotalMemoryUsageMb(),
        assets,tostring(p.PlayerGui:GetAttribute("CurrentRegion") or "—"))
    elapsed = 0
    table.clear(samples)
end)
