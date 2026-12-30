--[[
    ╔══════════════════════════════════════════════════════════════════════╗
    ║  VFX PAINTER (WindUI Edition) — Client-side VFX recolor studio       ║
    ║                                                                      ║
    ║  • 100% Core Engine preserved (event-driven, lock colors, safe body) ║
    ║  • Powered by WindUI (Footagesus/WindUI)                             ║
    ║  • Per-category color & toggle config: Melee, Sword, Fruit, Gun      ║
    ╚══════════════════════════════════════════════════════════════════════╝
]]
--// https://dsc.gg/thncommunity
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then
    warn("[VFX Painter] LocalPlayer not found. Run this inside a Roblox game.")
    return
end

--=============================================================================
-- 1. CONFIG — Giữ nguyên 100% cấu hình lõi
--=============================================================================

local CONFIG = {
    TOGGLE_KEY = Enum.KeyCode.RightShift,
    START_ENABLED = true,

    SCAN_CHARACTER = true,
    SCAN_BACKPACK = true,
    WATCH_WORKSPACE = true,

    SCAN_PARTS = true,
    SCAN_LIGHTS = true,
    SCAN_HIGHLIGHTS = true,
    SCAN_FIRE = true,
    SCAN_SMOKE = true,
    SCAN_SPARKLES = true,

    SCAN_WEAPON_PARTS = true,
    LOCK_COLORS = true,
    WATCH_WORKSPACE_VFX = true,

    EFFECT_HUBS = { "_WorldOrigin" },

    HUB_EXCLUDE = {
        "PlayerAccessoriesProxy", "LightningCache", "WaterCFrame",
        "Posters", "Locations", "EnemySpawns", "EnemyRegions",
        "PermanentCampfires", "LightingZones", "BoatSpawns",
        "PlayerSpawns", "SubmarineLocations", "SafeZones",
        "InteractiveEffects", "Sounds", "FruitSpawns",
        "SkinnedCylinders", "Fireflies", "RespawnMarker",
        "CutParts", "WINDOW",
    },

    GLOW_MATERIALS = {
        [Enum.Material.Neon] = true,
        [Enum.Material.ForceField] = true,
    },

    EXTRA_WORKSPACE_ROOTS = {},

    EFFECT_KEYWORDS = {
        "effect", "vfx", "fx", "skill", "ability", "slash", "aura",
        "trail", "beam", "projectile", "explosion", "impact", "shockwave",
        "energy", "glow", "spark", "flash", "magic", "flame", "fire",
        "burn", "ice", "frost", "lightning", "thunder", "shock", "wind",
        "shadow", "void", "orb", "summon", "crescent", "claw", "kitsune",
        "dragon", "demon", "angel", "cosmic", "galaxy", "star", "burst",
        "wave", "smash", "punch", "kick", "muzzle", "hitbox",
        "weapon", "sword", "katana", "blade", "gun", "pistol", "rifle",
        "staff", "trident", "scythe", "dagger", "axe", "storm", "meteor",
        "tornado", "vortex", "ring", "portal", "spirit", "beast",
        "buddha", "godhuman", "superhuman", "sanguine", "sharkman",
        "leopard", "dough", "mochi", "venom", "rumble", "phoenix",
        "magma", "quake", "paw", "blizzard", "gravity", "barrier",
        "chop", "bomb", "spring", "sand", "falcon", "ghost", "revive",
        "awaken", "transform", "tail", "wing", "halo", "crown", "pulse",
    },

    SKIP_INVISIBLE_PARTS = false,
    DEBUG = false,
}

local GENERIC_EFFECT_ROOTS = {
    effects = true, effect = true, vfx = true, fx = true,
    visualeffects = true, ["skill effects"] = true, ["skilleffects"] = true,
    ["skill fx"] = true, skillfx = true, characters = true,
}

local function normalizeName(value)
    return string.lower(value):gsub("%s+", ""):gsub("_", "")
end

local EFFECT_HUBS = {}
for _, hubName in ipairs(CONFIG.EFFECT_HUBS) do
    EFFECT_HUBS[normalizeName(hubName)] = true
end

local HUB_EXCLUDE = {}
local HUB_EXCLUDE_SUBSTRINGS = {}
for _, excludedName in ipairs(CONFIG.HUB_EXCLUDE) do
    local key = normalizeName(excludedName)
    HUB_EXCLUDE[key] = true
    if #key >= 4 then
        table.insert(HUB_EXCLUDE_SUBSTRINGS, key)
    end
end

local function debugLog(...)
    if CONFIG.DEBUG then
        print("[VFX Painter]", ...)
    end
end

--=============================================================================
-- 2. PRESETS & STATE (Hỗ trợ cấu hình riêng từng nhóm Melee / Sword / Fruit / Gun)
--=============================================================================

local PRESETS = {
    {
        name = "Kitsune Đỏ",
        primary = Color3.fromRGB(255, 45, 85),
        secondary = Color3.fromRGB(255, 159, 199),
        core = Color3.fromRGB(255, 255, 255),
    },
    {
        name = "Galaxy",
        primary = Color3.fromRGB(27, 42, 110),
        secondary = Color3.fromRGB(91, 33, 182),
        core = Color3.fromRGB(255, 77, 240),
    },
    {
        name = "Lôi Tím",
        primary = Color3.fromRGB(91, 33, 182),
        secondary = Color3.fromRGB(192, 132, 252),
        core = Color3.fromRGB(255, 106, 213),
    },
    {
        name = "Super Pain",
        primary = Color3.fromRGB(56, 189, 248),
        secondary = Color3.fromRGB(255, 215, 0),
        core = Color3.fromRGB(255, 255, 255),
    },
    {
        name = "Ngọc Bích",
        primary = Color3.fromRGB(16, 185, 129),
        secondary = Color3.fromRGB(124, 255, 155),
        core = Color3.fromRGB(5, 6, 10),
    },
}

local PRESET_MAP = {}
local PRESET_NAMES = {}
for _, p in ipairs(PRESETS) do
    PRESET_MAP[p.name] = p
    table.insert(PRESET_NAMES, p.name)
end

local function clonePalette(p)
    return {
        primary = p.primary,
        secondary = p.secondary,
        core = p.core,
    }
end

local state = {
    enabled = false,
    -- Bảng màu chung (Global / Mặc định cho hiệu ứng khác)
    global = clonePalette(PRESETS[1]),

    -- Cấu hình riêng cho 4 hệ vũ khí / trái ác quỷ
    categories = {
        Melee = {
            enabled = true,
            useCustom = false, -- false = dùng theo màu chung, true = dùng màu riêng
            palette = clonePalette(PRESETS[1]),
        },
        Sword = {
            enabled = true,
            useCustom = false,
            palette = clonePalette(PRESETS[2]),
        },
        Fruit = {
            enabled = true,
            useCustom = false,
            palette = clonePalette(PRESETS[3]),
        },
        Gun = {
            enabled = true,
            useCustom = false,
            palette = clonePalette(PRESETS[4]),
        },
    },
}

local UI = nil

--=============================================================================
-- 3. NHẬN DIỆN LOẠI VŨ KHÍ (Melee / Sword / Fruit / Gun)
--=============================================================================

local MELEE_KEYWORDS = {
    "combat", "dark step", "electric", "water kung fu", "dragon breath",
    "superhuman", "death step", "sharkman karate", "electric claw",
    "dragon talon", "godhuman", "sanguine art", "melee", "fist", "kick", "punch",
}

local GUN_KEYWORDS = {
    "slingshot", "musket", "flintlock", "refined", "cannon", "kabucha",
    "bizarre", "acidum", "serpent bow", "soul guitar", "skull guitar",
    "dragonstorm", "gun", "rifle", "pistol", "bow", "bazooka",
}

local SWORD_KEYWORDS = {
    "katana", "cutlass", "dual", "iron mace", "shark saw", "triple",
    "pipe", "wardens", "jitte", "bisento", "pole", "soul cane",
    "saber", "rengoku", "buddy", "canvander", "yama", "tushita",
    "dark blade", "yoru", "true triple", "ttk", "cdk", "cursed dual",
    "hallow scythe", "spikey trident", "fox lamp", "shark anchor",
    "dragonheart", "sword", "blade", "scythe", "trident", "axe", "mace",
}

local function detectCategoryFromTool(tool)
    if not tool then
        return nil
    end

    -- Blox Fruits gán thuộc tính ToolTip trên mỗi Tool ("Melee", "Sword", "Blox Fruit", "Gun")
    local tip = ""
    pcall(function()
        tip = string.lower(tostring(tool.ToolTip or ""))
    end)

    if tip:find("melee", 1, true) then
        return "Melee"
    elseif tip:find("sword", 1, true) then
        return "Sword"
    elseif tip:find("fruit", 1, true) then
        return "Fruit"
    elseif tip:find("gun", 1, true) then
        return "Gun"
    end

    local name = string.lower(tool.Name)
    for _, kw in ipairs(MELEE_KEYWORDS) do
        if name:find(kw, 1, true) then return "Melee" end
    end
    for _, kw in ipairs(GUN_KEYWORDS) do
        if name:find(kw, 1, true) then return "Gun" end
    end
    for _, kw in ipairs(SWORD_KEYWORDS) do
        if name:find(kw, 1, true) then return "Sword" end
    end
    if name:find("fruit", 1, true) then
        return "Fruit"
    end

    return nil
end

local lastEquippedCategory = nil

local function getEquippedCategory()
    local char = LocalPlayer.Character
    if char then
        local tool = char:FindFirstChildOfClass("Tool")
        if tool then
            local cat = detectCategoryFromTool(tool)
            if cat then
                lastEquippedCategory = cat
                return cat
            end
        end
    end
    return lastEquippedCategory
end

local function resolveCategoryForInstance(instance)
    -- 1. Kiểm tra nếu hiệu ứng nằm trực tiếp bên trong một Tool
    local node = instance
    for _ = 1, 14 do
        if not node or node == Workspace then
            break
        end
        if node:IsA("Tool") then
            local cat = detectCategoryFromTool(node)
            if cat then
                return cat
            end
        end
        node = node.Parent
    end

    -- 2. Kiểm tra từ khóa tên của hiệu ứng / model
    local lower = string.lower(instance.Name)
    if instance.Parent then
        lower = lower .. " " .. string.lower(instance.Parent.Name)
    end

    for _, kw in ipairs(MELEE_KEYWORDS) do
        if lower:find(kw, 1, true) then return "Melee" end
    end
    for _, kw in ipairs(GUN_KEYWORDS) do
        if lower:find(kw, 1, true) then return "Gun" end
    end
    for _, kw in ipairs(SWORD_KEYWORDS) do
        if lower:find(kw, 1, true) then return "Sword" end
    end

    -- 3. Lấy theo vũ khí/trái người chơi đang cầm trên tay
    return getEquippedCategory()
end

local function getActivePaletteForCategory(category)
    if category and state.categories[category] then
        local catCfg = state.categories[category]
        if not catCfg.enabled then
            return nil -- Nhóm này đang tắt -> trả về nil để dùng màu gốc
        end
        if catCfg.useCustom then
            return catCfg.palette
        end
    end
    return state.global
end

--=============================================================================
-- 4. COLOR PIPELINE — Giữ nguyên thuật toán 3-layer ColorSequence
--=============================================================================

local function buildColorSequence(primary, secondary, core)
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, core),
        ColorSequenceKeypoint.new(0.10, core:Lerp(primary, 0.55)),
        ColorSequenceKeypoint.new(0.28, primary),
        ColorSequenceKeypoint.new(0.50, primary),
        ColorSequenceKeypoint.new(0.72, primary),
        ColorSequenceKeypoint.new(0.84, primary:Lerp(secondary, 0.75)),
        ColorSequenceKeypoint.new(0.93, secondary),
        ColorSequenceKeypoint.new(1.00, secondary:Lerp(core, 0.70)),
    })
end

--=============================================================================
-- 5. TRACKING ENGINE — Giữ nguyên 100% logic gốc + áp dụng bảng màu theo nhóm
--=============================================================================

local tracked = setmetatable({}, { __mode = "k" })

local activeConnections = {}
local watchedRoots = setmetatable({}, { __mode = "k" })
local watchedGenericFolders = setmetatable({}, { __mode = "k" })
local watchedEffectHubs = setmetatable({}, { __mode = "k" })

local scheduleApply

local function countTracked()
    local count = 0
    for _ in pairs(tracked) do
        count = count + 1
    end
    return count
end

------------ Scope helpers -----------------------------------------------------

local function lowerName(instance)
    return string.lower(instance.Name)
end

local function isEffectName(name)
    local lower = string.lower(name)
    for _, keyword in ipairs(CONFIG.EFFECT_KEYWORDS) do
        if string.find(lower, keyword, 1, true) then
            return true
        end
    end
    return false
end

local function isWordByte(byte)
    return (byte >= 48 and byte <= 57)
        or (byte >= 65 and byte <= 90)
        or (byte >= 97 and byte <= 122)
        or byte == 95
end

local function isWordCharAt(text, index)
    if index < 1 or index > #text then
        return false
    end
    return isWordByte(string.byte(text, index))
end

local function containsToken(rootName, token)
    if token == "" then
        return false
    end
    if rootName == token then
        return true
    end
    if #token >= 4 then
        return string.find(rootName, token, 1, true) ~= nil
    end

    local searchFrom = 1
    while searchFrom <= #rootName do
        local first, lastIndex = string.find(rootName, token, searchFrom, true)
        if not first then
            return false
        end
        if not isWordCharAt(rootName, first - 1) and not isWordCharAt(rootName, lastIndex + 1) then
            return true
        end
        searchFrom = first + 1
    end
    return false
end

local function isPlayerNamed(instance)
    local name = lowerName(instance)
    local username = string.lower(LocalPlayer.Name)

    if containsToken(name, username) then
        return true
    end

    local display = string.lower(LocalPlayer.DisplayName)
    if display ~= username and containsToken(name, display) then
        return true
    end

    local userId = tostring(LocalPlayer.UserId)
    if userId ~= "0" and containsToken(name, userId) then
        return true
    end

    return false
end

local function isExtraRoot(instance)
    for _, rootName in ipairs(CONFIG.EXTRA_WORKSPACE_ROOTS) do
        if instance.Name == rootName then
            return true
        end
    end
    return false
end

local function isGenericEffectRoot(instance)
    return GENERIC_EFFECT_ROOTS[string.lower(instance.Name)] == true
end

local BODY_PART_NAMES = {
    head = true, torso = true, humanoidrootpart = true,
    ["left arm"] = true, ["right arm"] = true, ["left leg"] = true, ["right leg"] = true,
    uppertorso = true, lowertorso = true,
    leftupperarm = true, leftlowerarm = true, lefthand = true,
    rightupperarm = true, rightlowerarm = true, righthand = true,
    leftupperleg = true, leftlowerleg = true, leftfoot = true,
    rightupperleg = true, rightlowerleg = true, rightfoot = true,
}

local BODY_NAME_TOKENS = {}
for bodyName in pairs(BODY_PART_NAMES) do
    BODY_NAME_TOKENS[normalizeName(bodyName)] = true
end

local function nameHasBodyToken(name)
    local normalized = normalizeName(name)
    for token in pairs(BODY_NAME_TOKENS) do
        if string.find(normalized, token, 1, true) then
            return true
        end
    end
    return false
end

local WEAPON_NAME_PARTS = {
    "weapon", "equipped", "unequipped", "sword", "katana", "blade", "gun",
}

local function isWeaponContainer(instance)
    local name = string.lower(instance.Name)
    for _, part in ipairs(WEAPON_NAME_PARTS) do
        if string.find(name, part, 1, true) then
            return true
        end
    end
    return false
end

local function isInsideWeapon(part)
    local node = part.Parent
    for _ = 1, 16 do
        if not node or node == Workspace then
            return false
        end
        if node:IsA("Tool") or isWeaponContainer(node) then
            return true
        end
        if node:IsA("Accessory") then
            return false
        end
        if node == LocalPlayer.Character then
            return false
        end
        node = node.Parent
    end
    return false
end

local function isBodyOrAccessory(part)
    local character = LocalPlayer.Character
    if not character or not part:IsDescendantOf(character) then
        return false
    end

    if isInsideWeapon(part) then
        return false
    end

    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if humanoid and part:IsDescendantOf(humanoid) then
        return true
    end

    if nameHasBodyToken(part.Name) then
        return true
    end

    local node = part.Parent
    for _ = 1, 16 do
        if not node or node == character then
            break
        end
        if node:IsA("Accessory") then
            return true
        end
        if node:IsA("Tool") then
            return false
        end
        if node:IsA("BasePart") and BODY_PART_NAMES[string.lower(node.Name)] then
            return true
        end
        node = node.Parent
    end

    if part.Parent == character then
        if not BODY_PART_NAMES[string.lower(part.Name)] and isEffectName(part.Name) then
            return false
        end
        return true
    end

    return false
end

local function hasEffectAncestor(instance)
    local node = instance
    for _ = 1, 10 do
        node = node.Parent
        if not node then
            return false
        end
        if node:IsA("Tool") then
            return false
        end
        if isEffectName(node.Name) then
            return true
        end
    end
    return false
end

local function isPartEligible(part, scope)
    if isBodyOrAccessory(part) then
        return false
    end

    if scope == "workspace" then
        return true
    end

    if CONFIG.SCAN_WEAPON_PARTS and isInsideWeapon(part) then
        return true
    end

    if scope == "player" then
        local character = LocalPlayer.Character
        local node = part.Parent
        for _ = 1, 10 do
            if not node or node == character then
                break
            end
            if node:IsA("Model") then
                return true
            end
            node = node.Parent
        end
    end

    if CONFIG.GLOW_MATERIALS[part.Material] then
        return true
    end
    if isEffectName(part.Name) then
        return true
    end
    if hasEffectAncestor(part) then
        return true
    end

    return false
end

------------ Class routing -----------------------------------------------------

local function classify(instance)
    if instance:IsA("ParticleEmitter") then
        return "emitter"
    end
    if instance:IsA("Trail") then
        return "trail"
    end
    if instance:IsA("Beam") then
        return "beam"
    end
    if instance:IsA("Fire") then
        return CONFIG.SCAN_FIRE and "fire" or nil
    end
    if instance:IsA("Smoke") then
        return CONFIG.SCAN_SMOKE and "smoke" or nil
    end
    if instance:IsA("Sparkles") then
        return CONFIG.SCAN_SPARKLES and "sparkles" or nil
    end
    if instance:IsA("PointLight") or instance:IsA("SurfaceLight") or instance:IsA("SpotLight") then
        return CONFIG.SCAN_LIGHTS and "light" or nil
    end
    if instance:IsA("Highlight") then
        return CONFIG.SCAN_HIGHLIGHTS and "highlight" or nil
    end
    if instance:IsA("BasePart") then
        return CONFIG.SCAN_PARTS and "part" or nil
    end
    return nil
end

------------ Apply / restore ---------------------------------------------------

local function restoreInstance(instance, data)
    if data.kind == "highlight" then
        instance.FillColor = data.originalFill
        instance.OutlineColor = data.originalOutline
        return
    end

    if data.kind == "fire" then
        instance.Color = data.originalColor
        instance.SecondaryColor = data.originalSecondary
        return
    end

    if data.kind == "sparkles" then
        instance.SparkleColor = data.originalSparkle
        return
    end

    instance.Color = data.originalColor
end

local function applyToInstance(instance, data)
    local palette = getActivePaletteForCategory(data.category)
    if not palette then
        -- Nếu nhóm vũ khí này đang bị tắt, trả về màu gốc
        restoreInstance(instance, data)
        return
    end

    local kind = data.kind

    if kind == "highlight" then
        instance.FillColor = palette.primary
        instance.OutlineColor = palette.core
        return
    end

    if kind == "fire" then
        instance.Color = palette.primary
        instance.SecondaryColor = palette.secondary
        return
    end

    if kind == "sparkles" then
        instance.SparkleColor = palette.primary
        return
    end

    if kind == "smoke" or kind == "part" or kind == "light" then
        instance.Color = palette.primary
        return
    end

    if data.originalType == "Color3" then
        instance.Color = palette.primary
    else
        instance.Color = buildColorSequence(palette.primary, palette.secondary, palette.core)
    end
end

local function disconnectLocks(data)
    if data.lockSignal then
        pcall(function() data.lockSignal:Disconnect() end)
        data.lockSignal = nil
    end
    if data.lockSignal2 then
        pcall(function() data.lockSignal2:Disconnect() end)
        data.lockSignal2 = nil
    end
end

local function applyOne(instance, data)
    data.applying = true
    local ok = pcall(applyToInstance, instance, data)
    data.applying = false
    return ok
end

local function lockColor(instance, data)
    if not CONFIG.LOCK_COLORS or data.lockSignal then
        return
    end

    local function relock()
        if not state.enabled or data.applying then
            return
        end
        if applyOne(instance, data) and instance.Parent == nil then
            disconnectLocks(data)
            tracked[instance] = nil
        end
    end

    pcall(function()
        if data.kind == "fire" then
            data.lockSignal = instance:GetPropertyChangedSignal("Color"):Connect(relock)
            data.lockSignal2 = instance:GetPropertyChangedSignal("SecondaryColor"):Connect(relock)
        elseif data.kind == "sparkles" then
            data.lockSignal = instance:GetPropertyChangedSignal("SparkleColor"):Connect(relock)
        elseif data.kind == "highlight" then
            data.lockSignal = instance:GetPropertyChangedSignal("FillColor"):Connect(relock)
            data.lockSignal2 = instance:GetPropertyChangedSignal("OutlineColor"):Connect(relock)
        else
            data.lockSignal = instance:GetPropertyChangedSignal("Color"):Connect(relock)
        end
    end)
end

local function applyAll()
    if not state.enabled then
        return
    end

    local alive = 0

    for instance, data in pairs(tracked) do
        if instance.Parent == nil then
            disconnectLocks(data)
            tracked[instance] = nil
        else
            local ok = applyOne(instance, data)
            if ok then
                alive = alive + 1
            else
                disconnectLocks(data)
                tracked[instance] = nil
            end
        end
    end

    if UI and UI.refreshCount then
        UI.refreshCount(alive)
    end
end

local function restoreAll()
    for instance, data in pairs(tracked) do
        disconnectLocks(data)
        pcall(restoreInstance, instance, data)
    end
    table.clear(tracked)

    if UI and UI.refreshCount then
        UI.refreshCount(0)
    end
end

local applyQueued = false
scheduleApply = function()
    if not state.enabled or applyQueued then
        return
    end

    applyQueued = true
    task.defer(function()
        applyQueued = false
        if state.enabled then
            applyAll()
        end
    end)
end

------------ Discovery ---------------------------------------------------------

local function processInstance(instance, scope)
    if not state.enabled or not instance or tracked[instance] then
        return
    end

    local kind = classify(instance)
    if not kind then
        return
    end

    if kind == "part" then
        if CONFIG.SKIP_INVISIBLE_PARTS and instance.Transparency >= 0.98 then
            return
        end
        if not isPartEligible(instance, scope) then
            return
        end
    end

    local data = {
        kind = kind,
        category = resolveCategoryForInstance(instance),
    }

    local ok = pcall(function()
        if kind == "highlight" then
            data.originalFill = instance.FillColor
            data.originalOutline = instance.OutlineColor
        elseif kind == "fire" then
            data.originalColor = instance.Color
            data.originalSecondary = instance.SecondaryColor
        elseif kind == "sparkles" then
            data.originalSparkle = instance.SparkleColor
        else
            data.originalColor = instance.Color
            data.originalType = typeof(instance.Color)
        end
    end)

    if not ok then
        return
    end

    tracked[instance] = data
    lockColor(instance, data)
    scheduleApply()
end

local function processSubtree(root, scope)
    if not root then
        return
    end

    processInstance(root, scope)
    for _, descendant in ipairs(root:GetDescendants()) do
        if not state.enabled then
            return
        end
        processInstance(descendant, scope)
    end
end

local function connectActive(signal, callback)
    local connection = signal:Connect(callback)
    if state.enabled then
        table.insert(activeConnections, connection)
    else
        connection:Disconnect()
    end
    return connection
end

local function watchRoot(root, scope)
    if not state.enabled or not root or watchedRoots[root] then
        return
    end

    watchedRoots[root] = true
    debugLog("watching root:", root:GetFullName(), "scope:", scope)

    connectActive(root.DescendantAdded, function(descendant)
        if state.enabled then
            processInstance(descendant, scope)
        end
    end)

    connectActive(root.ChildAdded, function(child)
        if state.enabled then
            if child:IsA("Tool") then
                local cat = detectCategoryFromTool(child)
                if cat then
                    lastEquippedCategory = cat
                end
            end
            processSubtree(child, scope)
            if child:IsA("Tool") or isWeaponContainer(child) then
                scheduleApply()
            end
        end
    end)

    processSubtree(root, scope)
end

local function attachGenericFolder(folder)
    if not state.enabled or watchedGenericFolders[folder] then
        return
    end

    watchedGenericFolders[folder] = true

    for _, child in ipairs(folder:GetChildren()) do
        if not child:FindFirstChildOfClass("Humanoid")
            and (isPlayerNamed(child) or isExtraRoot(child)) then
            watchRoot(child, "workspace")
        end
    end

    connectActive(folder.ChildAdded, function(child)
        if not state.enabled then
            return
        end
        if child:FindFirstChildOfClass("Humanoid") then
            return
        end
        if isPlayerNamed(child) or isExtraRoot(child) then
            watchRoot(child, "workspace")
        end
    end)
end

local function looksLikeEffectRoot(root)
    if isEffectName(root.Name) or isWeaponContainer(root) then
        return true
    end

    for _, descendant in ipairs(root:GetDescendants()) do
        if descendant:IsA("BasePart") and CONFIG.GLOW_MATERIALS[descendant.Material] then
            return true
        end
        local kind = classify(descendant)
        if kind and kind ~= "part" then
            return true
        end
    end

    return false
end

local function isEffectHub(instance)
    return EFFECT_HUBS[normalizeName(instance.Name)] == true
end

local function hubExcluded(instance, hub)
    local node = instance
    for _ = 1, 12 do
        if not node or node == hub then
            return false
        end
        local key = normalizeName(node.Name)
        if HUB_EXCLUDE[key] then
            return true
        end
        for _, token in ipairs(HUB_EXCLUDE_SUBSTRINGS) do
            if string.find(key, token, 1, true) then
                return true
            end
        end
        node = node.Parent
    end
    return false
end

local function attachEffectHub(hub)
    if not state.enabled or watchedEffectHubs[hub] then
        return
    end

    watchedEffectHubs[hub] = true

    connectActive(hub.ChildAdded, function(child)
        if not state.enabled or hubExcluded(child, hub) then
            return
        end
        if child:FindFirstChildOfClass("Humanoid") then
            return
        end

        local directPart = child:IsA("BasePart")
            and not (CONFIG.SKIP_INVISIBLE_PARTS and child.Transparency >= 0.98)
        if directPart or looksLikeEffectRoot(child) then
            processSubtree(child, "workspace")
            scheduleApply()
        end
    end)

    connectActive(hub.DescendantAdded, function(descendant)
        if not state.enabled or not classify(descendant) then
            return
        end
        if hubExcluded(descendant, hub) then
            return
        end
        processInstance(descendant, "workspace")
    end)
end

local function checkWorkspaceChild(child, allowGlobal)
    if child == LocalPlayer.Character or child:FindFirstChildOfClass("Humanoid") then
        return
    end

    if isEffectHub(child) then
        attachEffectHub(child)
    elseif isPlayerNamed(child) or isExtraRoot(child) then
        watchRoot(child, "workspace")
    elseif isGenericEffectRoot(child) then
        attachGenericFolder(child)
    elseif allowGlobal and CONFIG.WATCH_WORKSPACE_VFX and looksLikeEffectRoot(child) then
        watchRoot(child, "workspace")
    end
end

------------ Start / stop ------------------------------------------------------

local function stopWatching()
    for _, connection in ipairs(activeConnections) do
        pcall(function() connection:Disconnect() end)
    end
    table.clear(activeConnections)
    table.clear(watchedRoots)
    table.clear(watchedGenericFolders)
    table.clear(watchedEffectHubs)
end

local function startWatching()
    if not state.enabled then
        return
    end

    stopWatching()

    if CONFIG.SCAN_CHARACTER then
        local character = LocalPlayer.Character
        if character then
            watchRoot(character, "player")
        end
    end

    if CONFIG.SCAN_BACKPACK then
        local backpack = LocalPlayer:FindFirstChild("Backpack")
        if backpack then
            watchRoot(backpack, "player")
        end
    end

    if CONFIG.WATCH_WORKSPACE then
        for _, child in ipairs(Workspace:GetChildren()) do
            checkWorkspaceChild(child, false)
        end

        connectActive(Workspace.ChildAdded, function(child)
            if state.enabled then
                checkWorkspaceChild(child, true)
            end
        end)
    end

    connectActive(LocalPlayer.CharacterAdded, function(newCharacter)
        if state.enabled and CONFIG.SCAN_CHARACTER then
            watchRoot(newCharacter, "player")
        end
    end)

    connectActive(LocalPlayer.ChildAdded, function(child)
        if state.enabled and CONFIG.SCAN_BACKPACK and child.Name == "Backpack" then
            watchRoot(child, "player")
        end
    end)

    scheduleApply()
end

local function setFeatureEnabled(enabled)
    enabled = not not enabled
    if state.enabled == enabled then
        return
    end

    state.enabled = enabled

    if enabled then
        startWatching()
        scheduleApply()
    else
        stopWatching()
        restoreAll()
    end

    if UI and UI.refreshCount then
        UI.refreshCount(enabled and countTracked() or 0)
    end
end

--=============================================================================
-- 6. WINDUI GITHUB — Giao diện hiện đại + Config Melee / Sword / Fruit / Gun
--=============================================================================

local executorEnv = nil
do
    local ok, env = pcall(function() return getgenv() end)
    if ok and type(env) == "table" then
        executorEnv = env
    end
end
if executorEnv and type(executorEnv.VFXPainterCleanup) == "function" then
    pcall(executorEnv.VFXPainterCleanup)
end

local okLoad, WindUI = pcall(function()
    return loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
end)

if not okLoad or not WindUI then
    warn("[VFX Painter] Không thể tải WindUI từ GitHub:", WindUI)
    return
end

local Window = WindUI:CreateWindow({
    Title = "VFX Painter",
    Icon = "sparkles",
    Author = "Client-Side VFX Lab",
    Folder = "VFXPainterWindUI",
    Size = UDim2.fromOffset(560, 440),
    Transparent = true,
    Theme = "Dark",
    SideBarWidth = 175,
})

Window:EditOpenButton({
    Title = "VFX Painter",
    Icon = "sparkles",
    CornerRadius = UDim.new(0, 14),
    StrokeThickness = 1.5,
    Color = ColorSequence.new(
        Color3.fromHex("#FF2D55"),
        Color3.fromHex("#5B21B6")
    ),
    Draggable = true,
})

Window:SetToggleKey(CONFIG.TOGGLE_KEY)

-- Hàm tiện ích dựng nhóm chọn màu (Preset + Primary / Secondary / Core) cho từng Tab
local function buildPaletteControls(tab, paletteTable, sectionTitle)
    local section = tab:Section({
        Title = sectionTitle,
        Opened = true,
    })

    local primaryPicker, secondaryPicker, corePicker

    section:Dropdown({
        Title = "Preset Màu Nhanh",
        Values = PRESET_NAMES,
        Value = PRESET_NAMES[1],
        Callback = function(selectedName)
            local preset = PRESET_MAP[selectedName]
            if not preset then return end

            paletteTable.primary = preset.primary
            paletteTable.secondary = preset.secondary
            paletteTable.core = preset.core

            if primaryPicker and primaryPicker.Set then
                pcall(function() primaryPicker:Set(preset.primary) end)
            end
            if secondaryPicker and secondaryPicker.Set then
                pcall(function() secondaryPicker:Set(preset.secondary) end)
            end
            if corePicker and corePicker.Set then
                pcall(function() corePicker:Set(preset.core) end)
            end

            scheduleApply()
        end,
    })

    primaryPicker = section:Colorpicker({
        Title = "Primary (Màu chủ đạo)",
        Desc = "Chiếm phần lớn dải gradient của hiệu ứng",
        Default = paletteTable.primary,
        Callback = function(color)
            paletteTable.primary = color
            scheduleApply()
        end,
    })

    secondaryPicker = section:Colorpicker({
        Title = "Secondary (Màu phụ)",
        Desc = "Màu viền và vùng chuyển sắc",
        Default = paletteTable.secondary,
        Callback = function(color)
            paletteTable.secondary = color
            scheduleApply()
        end,
    })

    corePicker = section:Colorpicker({
        Title = "Core / Highlight (Màu lõi)",
        Desc = "Lõi sáng hoặc lõi tối tương phản ở tâm",
        Default = paletteTable.core,
        Callback = function(color)
            paletteTable.core = color
            scheduleApply()
        end,
    })
end

--=============================================================================
-- TAB 1: CHUNG (GLOBAL)
--=============================================================================

local GeneralTab = Window:Tab({
    Title = "Chung (Global)",
    Icon = "palette",
})

local PowerSection = GeneralTab:Section({
    Title = "Điều Khiển Chính",
    Opened = true,
})

local statusParagraph = PowerSection:Paragraph({
    Title = "Trạng Thái Hệ Thống",
    Desc = "Đang khởi tạo...",
})

local mainToggle = PowerSection:Toggle({
    Title = "Áp Dụng VFX (Bật / Tắt)",
    Desc = "Pha màu toàn bộ hiệu ứng của bạn (Client-side)",
    Value = CONFIG.START_ENABLED,
    Callback = function(val)
        setFeatureEnabled(val)
    end,
})

PowerSection:Button({
    Title = "Khôi Phục Màu Gốc",
    Desc = "Tắt bộ lọc và trả toàn bộ VFX về màu mặc định của game",
    Callback = function()
        setFeatureEnabled(false)
        if mainToggle and mainToggle.Set then
            pcall(function() mainToggle:Set(false) end)
        end
    end,
})

buildPaletteControls(GeneralTab, state.global, "Bảng Màu Mặc Định (Global)")

--=============================================================================
-- TAB 2 -> 5: MELEE, SWORD, FRUIT, GUN
--=============================================================================

local CATEGORY_TABS = {
    { key = "Melee", title = "Melee", icon = "flame", desc = "Võ thuật (Godhuman, Sanguine Art, Dragon Talon...)" },
    { key = "Sword", title = "Sword", icon = "sword", desc = "Kiếm (CDK, TTK, Dark Blade, Shark Anchor...)" },
    { key = "Fruit", title = "Fruit", icon = "sparkles", desc = "Trái Ác Quỷ (Kitsune, Dough, Dragon, Portal...)" },
    { key = "Gun", title = "Gun", icon = "crosshair", desc = "Súng (Soul Guitar, Kabucha, Dragonstorm...)" },
}

for _, info in ipairs(CATEGORY_TABS) do
    local catCfg = state.categories[info.key]
    local tab = Window:Tab({
        Title = info.title,
        Icon = info.icon,
    })

    local cfgSection = tab:Section({
        Title = "Cấu Hình " .. info.title,
        Opened = true,
    })

    cfgSection:Toggle({
        Title = "Đổi Màu " .. info.title,
        Desc = "Bật để nhuộm màu chiêu thức & vũ khí hệ " .. info.title,
        Value = catCfg.enabled,
        Callback = function(val)
            catCfg.enabled = val
            scheduleApply()
        end,
    })

    cfgSection:Toggle({
        Title = "Dùng Bảng Màu Riêng Cho " .. info.title,
        Desc = "Tắt = dùng màu Chung (Global) • Bật = dùng màu riêng bên dưới",
        Value = catCfg.useCustom,
        Callback = function(val)
            catCfg.useCustom = val
            scheduleApply()
        end,
    })

    buildPaletteControls(tab, catCfg.palette, "Bảng Màu Riêng — " .. info.title)
end

--=============================================================================
-- TAB 6: ENGINE SETTINGS (Tùy chỉnh quét nâng cao)
--=============================================================================

local SettingsTab = Window:Tab({
    Title = "Cài Đặt Quét",
    Icon = "settings",
})

local ScanSection = SettingsTab:Section({
    Title = "Bộ Lọc Đối Tượng VFX",
    Opened = true,
})

ScanSection:Toggle({
    Title = "Nhuộm Màu Thân Vũ Khí (Weapon Parts)",
    Desc = "Đổi màu lưỡi kiếm, nòng súng ngoài hiệu ứng hạt",
    Value = CONFIG.SCAN_WEAPON_PARTS,
    Callback = function(val)
        CONFIG.SCAN_WEAPON_PARTS = val
        if state.enabled then
            restoreAll()
            startWatching()
        end
    end,
})

ScanSection:Toggle({
    Title = "Khóa Màu Chống Ghi Đè (Lock Colors)",
    Desc = "Giữ màu không bị script game reset khi tung chiêu",
    Value = CONFIG.LOCK_COLORS,
    Callback = function(val)
        CONFIG.LOCK_COLORS = val
    end,
})

ScanSection:Toggle({
    Title = "Quét Ánh Sáng (Lights)",
    Desc = "Đổi màu PointLight, SpotLight, SurfaceLight",
    Value = CONFIG.SCAN_LIGHTS,
    Callback = function(val)
        CONFIG.SCAN_LIGHTS = val
    end,
})

ScanSection:Toggle({
    Title = "Quét Viền Sáng (Highlights)",
    Desc = "Đổi màu hiệu ứng Highlight trên chiêu thức",
    Value = CONFIG.SCAN_HIGHLIGHTS,
    Callback = function(val)
        CONFIG.SCAN_HIGHLIGHTS = val
    end,
})

--=============================================================================
-- 7. UI UPDATER & CLEANUP
--=============================================================================

UI = {
    refreshCount = function(count)
        count = count or 0
        if statusParagraph and statusParagraph.SetDesc then
            pcall(function()
                if state.enabled then
                    statusParagraph:SetDesc(string.format("Đang BẬT • Theo dõi %d đối tượng VFX (RightShift ẩn/hiện)", count))
                else
                    statusParagraph:SetDesc("Đang TẮT • Toàn bộ VFX dùng màu gốc của game")
                end
            end)
        end
    end,
}

setFeatureEnabled(CONFIG.START_ENABLED)

local function cleanup()
    UI = nil
    setFeatureEnabled(false)
    pcall(function()
        Window:Destroy()
    end)

    if executorEnv and executorEnv.VFXPainterCleanup == cleanup then
        pcall(function()
            executorEnv.VFXPainterCleanup = nil
        end)
    end
end

if executorEnv then
    pcall(function()
        executorEnv.VFXPainterCleanup = cleanup
    end)
end

print("[VFX Painter WindUI] Ready • RightShift to toggle • " .. countTracked() .. " VFX instance(s) tracked")