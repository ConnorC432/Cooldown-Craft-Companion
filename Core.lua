local ADDON_NAME, ns = ...

ns.ADDON_NAME = ADDON_NAME
ns.VERSION = "0.2.4"

local HOUR = 60 * 60
local DAY = 24 * HOUR
local DATABASE_VERSION = 11
local DEFAULT_ORDER = {
    [3577] = 1,    -- Gold Bar
    [6037] = 2,    -- Truesilver Bar
    [17967] = 3,   -- Refined Scale of Onyxia
    [12360] = 4,   -- Arcanite Bar
    [251290] = 5,  -- Legionite Bar
    [17559] = 6,   -- Transmute: Air to Fire
    [17560] = 7,   -- Transmute: Fire to Earth
    [17561] = 8,   -- Transmute: Earth to Water
    [17562] = 9,   -- Transmute: Water to Air
    [17563] = 10,  -- Transmute: Undeath to Water
    [17564] = 11,  -- Transmute: Water to Undeath
    [17565] = 12,  -- Transmute: Life to Earth
    [17566] = 13,  -- Transmute: Earth to Life
    [18567] = 14,  -- Salt Shaker / Refined Deeprock Salt
    [14342] = 15,  -- Mooncloth
    [1225469] = 16, -- Dedicated Study
}
local DEFAULT_ITEMS = {
    ["3577"] = {
        itemID = 3577,
        name = "Gold Bar",
        cooldownSeconds = 1 * HOUR,
        spellID = 11479,
        profession = "Alchemy",
        reagents = "1 Iron Bar",
        recipeSource = "Alchemist Pestlezugg in Gadgetzan, or the Auction House",
        icon = "Interface\\Icons\\INV_Ingot_03",
        enabled = true,
    },
    ["6037"] = {
        itemID = 6037,
        name = "Truesilver Bar",
        cooldownSeconds = 1 * HOUR,
        spellID = 11480,
        profession = "Alchemy",
        reagents = "1 Mithril Bar",
        recipeSource = "Alchemist Pestlezugg in Gadgetzan, or the Auction House",
        icon = "Interface\\Icons\\INV_Ingot_08",
        enabled = true,
    },
    ["12360"] = {
        itemID = 12360,
        name = "Arcanite Bar",
        cooldownSeconds = 47 * HOUR,
        spellID = 17187,
        profession = "Alchemy",
        reagents = "1 Thorium Bar + 1 Arcane Crystal",
        recipeSource = "Alchemist Pestlezugg in Gadgetzan, or the Auction House",
        cooldownGroup = "alchemy-transmute",
        icon = "Interface\\Icons\\INV_Misc_StoneTablet_05",
        enabled = true,
    },
    ["17559"] = {
        itemID = 17559,
        resultItemID = 7078,
        name = "Transmute: Air to Fire",
        cooldownSeconds = 23 * HOUR,
        spellID = 17559,
        profession = "Alchemy",
        reagents = "1 Essence of Air; requires Philosopher's Stone",
        recipeSource = "Argent Dawn Quartermaster (Honored), or the Auction House",
        cooldownGroup = "alchemy-transmute",
        spellOnly = true,
        icon = "Interface\\Icons\\Spell_Fire_Volcano",
        enabled = true,
    },
    ["17560"] = {
        itemID = 17560,
        resultItemID = 7076,
        name = "Transmute: Fire to Earth",
        cooldownSeconds = 23 * HOUR,
        spellID = 17560,
        profession = "Alchemy",
        reagents = "1 Essence of Fire; requires Philosopher's Stone",
        recipeSource = "Plugger Spazzring in Blackrock Depths, or the Auction House",
        cooldownGroup = "alchemy-transmute",
        spellOnly = true,
        icon = "Interface\\Icons\\Spell_Nature_StrengthOfEarthTotem02",
        enabled = true,
    },
    ["17561"] = {
        itemID = 17561,
        resultItemID = 7080,
        name = "Transmute: Earth to Water",
        cooldownSeconds = 23 * HOUR,
        spellID = 17561,
        profession = "Alchemy",
        reagents = "1 Essence of Earth; requires Philosopher's Stone",
        recipeSource = "Meilosh in Felwood (Timbermaw Hold - Friendly), or the Auction House",
        cooldownGroup = "alchemy-transmute",
        spellOnly = true,
        icon = "Interface\\Icons\\Spell_Nature_Acid_01",
        enabled = true,
    },
    ["17562"] = {
        itemID = 17562,
        resultItemID = 7082,
        name = "Transmute: Water to Air",
        cooldownSeconds = 23 * HOUR,
        spellID = 17562,
        profession = "Alchemy",
        reagents = "1 Essence of Water; requires Philosopher's Stone",
        recipeSource = "Magnus Frostwake in Western Plaguelands, or the Auction House",
        cooldownGroup = "alchemy-transmute",
        spellOnly = true,
        icon = "Interface\\Icons\\Spell_Nature_EarthBind",
        enabled = true,
    },
    ["17563"] = {
        itemID = 17563,
        resultItemID = 7080,
        name = "Transmute: Undeath to Water",
        cooldownSeconds = 23 * HOUR,
        spellID = 17563,
        profession = "Alchemy",
        reagents = "1 Essence of Undeath; requires Philosopher's Stone",
        recipeSource = "World drop, or the Auction House",
        cooldownGroup = "alchemy-transmute",
        spellOnly = true,
        icon = "Interface\\Icons\\Spell_Nature_Acid_01",
        enabled = true,
    },
    ["17564"] = {
        itemID = 17564,
        resultItemID = 12808,
        name = "Transmute: Water to Undeath",
        cooldownSeconds = 23 * HOUR,
        spellID = 17564,
        profession = "Alchemy",
        reagents = "1 Essence of Water; requires Philosopher's Stone",
        recipeSource = "World drop, or the Auction House",
        cooldownGroup = "alchemy-transmute",
        spellOnly = true,
        icon = "Interface\\Icons\\Spell_Shadow_ShadeTrueSight",
        enabled = true,
    },
    ["17565"] = {
        itemID = 17565,
        resultItemID = 7076,
        name = "Transmute: Life to Earth",
        cooldownSeconds = 23 * HOUR,
        spellID = 17565,
        profession = "Alchemy",
        reagents = "1 Living Essence; requires Philosopher's Stone",
        recipeSource = "World drop, or the Auction House",
        cooldownGroup = "alchemy-transmute",
        spellOnly = true,
        icon = "Interface\\Icons\\Spell_Nature_StrengthOfEarthTotem02",
        enabled = true,
    },
    ["17566"] = {
        itemID = 17566,
        resultItemID = 12803,
        name = "Transmute: Earth to Life",
        cooldownSeconds = 23 * HOUR,
        spellID = 17566,
        profession = "Alchemy",
        reagents = "1 Essence of Earth; requires Philosopher's Stone",
        recipeSource = "World drop, or the Auction House",
        cooldownGroup = "alchemy-transmute",
        spellOnly = true,
        icon = "Interface\\Icons\\Spell_Nature_AbolishMagic",
        enabled = true,
    },
    ["17967"] = {
        itemID = 17967,
        name = "Refined Scale of Onyxia",
        cooldownSeconds = 2 * HOUR,
        spellID = 22430,
        profession = "Alchemy",
        reagents = "1 Scale of Onyxia; requires Philosopher's Stone",
        recipeSource = "Alchemy Trainer",
        icon = "Interface\\Icons\\INV_Misc_MonsterScales_07",
        enabled = true,
    },
    ["18567"] = {
        itemID = 18567,
        resultItemID = 15844,
        name = "Salt Shaker",
        cooldownSeconds = 71 * HOUR,
        spellID = 19566,
        profession = "Leatherworking",
        reagents = "1 Deeprock Salt; requires a Salt Shaker device",
        recipeSource = "Obtain a Salt Shaker from an Engineer or the Auction House",
        spellOnly = true,
        icon = "Interface\\Icons\\INV_Egg_05",
        enabled = true,
    },
    ["14342"] = {
        itemID = 14342,
        name = "Mooncloth",
        cooldownSeconds = 95 * HOUR,
        spellID = 18560,
        profession = "Tailoring",
        reagents = "2 Felcloth at a moonwell",
        recipeSource = "Pattern: Mooncloth from Qia in Everlook, or the Auction House",
        icon = "Interface\\Icons\\INV_Fabric_MoonRag_01",
        enabled = true,
    },
    ["251290"] = {
        itemID = 251290,
        name = "Legionite Bar",
        cooldownSeconds = 47 * HOUR,
        spellID = 1317279,
        profession = "Alchemy",
        reagents = "1 Heavy Thorium Bar + 1 Fel Crystal",
        recipeSource = "Rare drop from Felguard Sentinel, or Mazzogore in Hyjal, or the Auction House",
        cooldownGroup = "alchemy-transmute",
        icon = "Interface\\Icons\\INV_Blacksmithing_70_DemonSteelBar",
        enabled = true,
    },
    ["1225469"] = {
        itemID = 1225469,
        name = "Dedicated Study",
        cooldownSeconds = 23 * HOUR,
        spellID = 1225469,
        profession = "Legacy",
        reagents = "None (25 sec cast)",
        recipeSource = "Legacy",
        spellOnly = true,
        icon = "Interface\\Icons\\INV_Misc_Book_08",
        enabled = true,
    },
}

local listeners = {}
local recentCrafts = {}
local eventFrame

local function copyTable(source)
    local target = {}
    for key, value in pairs(source) do
        if type(value) == "table" then
            target[key] = copyTable(value)
        else
            target[key] = value
        end
    end
    return target
end

local function printMessage(message)
    if DEFAULT_CHAT_FRAME then
        DEFAULT_CHAT_FRAME:AddMessage("|cff8fd3ffCooldown Craft|r " .. tostring(message))
    end
end

ns.Print = printMessage

local function notifyChanged()
    for index = 1, #listeners do
        pcall(listeners[index])
    end
end

function ns.Subscribe(callback)
    if type(callback) == "function" then
        listeners[#listeners + 1] = callback
    end
end

local function getCharacterKey()
    local guid = UnitGUID and UnitGUID("player")
    if type(guid) == "string" and guid ~= "" then
        return guid
    end

    local name, realm
    if UnitFullName then
        name, realm = UnitFullName("player")
    end
    name = name or (UnitName and UnitName("player")) or "unknown"
    realm = realm or (GetRealmName and GetRealmName()) or "unknown"
    return tostring(name) .. "-" .. tostring(realm)
end

local function getCharacterName()
    local name, realm
    if UnitFullName then
        local ok, n, r = pcall(UnitFullName, "player")
        if ok then
            name, realm = n, r
        end
    end
    if not name and UnitName then
        local ok, n = pcall(UnitName, "player")
        if ok then
            name = n
        end
    end
    if (not realm or realm == "") and GetRealmName then
        local ok, r = pcall(GetRealmName)
        if ok then
            realm = r
        end
    end

    if type(name) == "string" and name ~= "" then
        if type(realm) == "string" and realm ~= "" then
            return name .. "-" .. realm
        end
        return name
    end
    return "Unknown character"
end

ns.GetCharacterName = getCharacterName

local function ensureDatabase()
    if type(CooldownCraftDB) ~= "table" then
        CooldownCraftDB = {}
    end

    local db = CooldownCraftDB
    local previousVersion = tonumber(db.version) or 1
    db.version = DATABASE_VERSION
    db.items = type(db.items) == "table" and db.items or {}
    db.characters = type(db.characters) == "table" and db.characters or {}
    db.settings = type(db.settings) == "table" and db.settings or {}
    db.settings.eventDurationMinutes = tonumber(db.settings.eventDurationMinutes) or 15
    db.settings.titlePrefix = db.settings.titlePrefix or "WoW craft ready"

    local shouldSeedDefaults = not db.defaultsInitialized
    for itemKey, defaultItem in pairs(DEFAULT_ITEMS) do
        if type(db.items[itemKey]) ~= "table" then
            if shouldSeedDefaults or previousVersion < DATABASE_VERSION then
                db.items[itemKey] = copyTable(defaultItem)
            end
        else
            local item = db.items[itemKey]
            item.itemID = tonumber(item.itemID) or defaultItem.itemID
            item.name = item.name or defaultItem.name
            item.cooldownSeconds = tonumber(item.cooldownSeconds) or defaultItem.cooldownSeconds
            item.spellID = tonumber(item.spellID) or defaultItem.spellID
            item.profession = item.profession or defaultItem.profession
            item.reagents = item.reagents or defaultItem.reagents
            item.recipeSource = item.recipeSource or defaultItem.recipeSource
            item.cooldownGroup = item.cooldownGroup or defaultItem.cooldownGroup
            item.spellOnly = item.spellOnly or defaultItem.spellOnly
            item.testOnly = item.testOnly or defaultItem.testOnly
            item.resultItemID = item.resultItemID or defaultItem.resultItemID
            if defaultItem.icon and (not item.icon or previousVersion < DATABASE_VERSION or type(item.icon) == "number" or item.itemID == 14342 or item.itemID == 17564) then
                item.icon = defaultItem.icon
            end
            if previousVersion < 2 and (item.itemID == 14342 or item.itemID == 19726) and item.cooldownSeconds == 4 * DAY then
                item.cooldownSeconds = defaultItem.cooldownSeconds
            end
            if item.itemID == 18567 and item.profession and item.profession:find("Engineering") then
                item.profession = defaultItem.profession
            end
            if item.itemID == 1225469 and (not item.profession or item.profession == "Professions") then
                item.profession = defaultItem.profession
            end
            if item.enabled == nil then
                item.enabled = true
            end
        end
    end
    if db.items["2996"] and (db.items["2996"].testOnly or db.items["2996"].itemID == 2996) then
        db.items["2996"] = nil
    end
    for _, charData in pairs(db.characters) do
        if type(charData) == "table" and type(charData.cooldowns) == "table" and charData.cooldowns["2996"] then
            charData.cooldowns["2996"] = nil
        end
    end
    if shouldSeedDefaults then
        db.defaultsInitialized = true
    end

    ns.db = db
    ns.characterKey = getCharacterKey()
    if type(db.characters[ns.characterKey]) ~= "table" then
        db.characters[ns.characterKey] = {}
    end
    db.characters[ns.characterKey].cooldowns = type(db.characters[ns.characterKey].cooldowns) == "table"
        and db.characters[ns.characterKey].cooldowns
        or {}
    db.characters[ns.characterKey].cooldownGroups = type(db.characters[ns.characterKey].cooldownGroups) == "table"
        and db.characters[ns.characterKey].cooldownGroups
        or {}
    db.characters[ns.characterKey].name = getCharacterName()
    ns.character = db.characters[ns.characterKey]
    ns.initialized = true
end

local function itemKey(itemID)
    return tostring(tonumber(itemID) or itemID)
end

local function getItemName(itemID, fallback)
    if C_Item and C_Item.GetItemInfo then
        local ok, name = pcall(C_Item.GetItemInfo, itemID)
        if ok and type(name) == "string" and name ~= "" then
            return name
        end
    end
    if GetItemInfo then
        local ok, name = pcall(GetItemInfo, itemID)
        if ok and type(name) == "string" and name ~= "" then
            return name
        end
    end
    return fallback or ("Item " .. tostring(itemID))
end

local function getDefinition(itemID)
    if not ns.initialized then
        return nil
    end
    return ns.db.items[itemKey(itemID)]
end

ns.GetDefinition = getDefinition

local function getDefinitionOrder(definition)
    local itemID = tonumber(definition and definition.itemID)
    if itemID and DEFAULT_ORDER[itemID] then
        return DEFAULT_ORDER[itemID]
    end
    return 999
end

function ns.GetDefinitions()
    local definitions = {}
    if not ns.initialized then
        return definitions
    end

    for _, definition in pairs(ns.db.items) do
        if type(definition) == "table" and definition.itemID then
            definitions[#definitions + 1] = definition
        end
    end

    table.sort(definitions, function(left, right)
        local orderLeft = getDefinitionOrder(left)
        local orderRight = getDefinitionOrder(right)
        if orderLeft ~= orderRight then
            return orderLeft < orderRight
        end
        return tostring(left.name) < tostring(right.name)
    end)
    return definitions
end

function ns.GetCraftIcon(definition)
    if not definition then
        return "Interface\\Icons\\INV_Misc_QuestionMark"
    end

    local itemID = tonumber(definition.resultItemID or definition.itemID)
    local spellID = tonumber(definition.spellID)

    if itemID and not definition.spellOnly then
        if C_Item and C_Item.GetItemIconByID then
            local ok, icon = pcall(C_Item.GetItemIconByID, itemID)
            if ok and icon then return icon end
        end
        if GetItemIcon then
            local ok, icon = pcall(GetItemIcon, itemID)
            if ok and icon then return icon end
        end
        if GetItemInfo then
            local ok, _, _, _, _, _, _, _, _, _, icon = pcall(GetItemInfo, itemID)
            if ok and icon then return icon end
        end
    end

    if definition.icon and definition.icon ~= "" then
        return definition.icon
    end

    if itemID then
        if C_Item and C_Item.GetItemIconByID then
            local ok, icon = pcall(C_Item.GetItemIconByID, itemID)
            if ok and icon then return icon end
        end
        if GetItemIcon then
            local ok, icon = pcall(GetItemIcon, itemID)
            if ok and icon then return icon end
        end
    end

    if spellID then
        if C_Spell and C_Spell.GetSpellTexture then
            local ok, icon = pcall(C_Spell.GetSpellTexture, spellID)
            if ok and icon then return icon end
        end
        if GetSpellTexture then
            local ok, icon = pcall(GetSpellTexture, spellID)
            if ok and icon then return icon end
        end
        if GetSpellInfo then
            local ok, _, _, icon = pcall(GetSpellInfo, spellID)
            if ok and icon then return icon end
        end
    end

    return "Interface\\Icons\\INV_Misc_QuestionMark"
end

function ns.GetCooldown(itemID)
    if not ns.initialized then
        return nil
    end
    local definition = getDefinition(itemID)
    local ownCooldown = ns.character.cooldowns[itemKey(itemID)]
    if ownCooldown then
        return ownCooldown
    end
    if definition and definition.cooldownGroup then
        return ns.character.cooldownGroups[definition.cooldownGroup]
    end
    return nil
end

function ns.GetActiveCooldowns()
    local active = {}
    local now = time()
    for _, definition in ipairs(ns.GetDefinitions()) do
        local record = ns.GetCooldown(definition.itemID)
        if definition.enabled ~= false and record and tonumber(record.readyAt) then
            record.readyAt = tonumber(record.readyAt)
            record.craftedAt = tonumber(record.craftedAt) or record.readyAt - (definition.cooldownSeconds or 0)
            record.expired = record.readyAt <= now
            active[#active + 1] = {
                definition = definition,
                record = record,
            }
        end
    end

    table.sort(active, function(left, right)
        return left.record.readyAt < right.record.readyAt
    end)
    return active
end

function ns.GetAllCharactersCooldowns()
    local list = {}
    if not ns.initialized or not ns.db or type(ns.db.characters) ~= "table" then
        return list
    end

    local definitions = ns.GetDefinitions()
    local now = time()
    local seen = {}

    for charKey, charData in pairs(ns.db.characters) do
        if type(charData) == "table" and type(charData.cooldowns) == "table" then
            local charName = charData.name
            if not charName or charName == "" or charName == "Unknown character" then
                charName = tostring(charKey)
            end

            for _, definition in ipairs(definitions) do
                if definition.enabled ~= false then
                    local itemK = itemKey(definition.itemID)
                    local record = charData.cooldowns[itemK]
                    if not record and definition.cooldownGroup and type(charData.cooldownGroups) == "table" then
                        record = charData.cooldownGroups[definition.cooldownGroup]
                    end

                    if record and tonumber(record.readyAt) then
                        local readyAt = tonumber(record.readyAt)
                        local dedupeKey = tostring(charKey) .. ":" .. tostring(record.sourceItemID or record.itemID or itemK) .. ":" .. tostring(record.craftedAt or readyAt)
                        if not seen[dedupeKey] then
                            seen[dedupeKey] = true
                            list[#list + 1] = {
                                characterKey = charKey,
                                characterName = charName,
                                definition = definition,
                                record = record,
                                readyAt = readyAt,
                                isReady = (readyAt <= now),
                            }
                        end
                    end
                end
            end
        end
    end

    table.sort(list, function(left, right)
        return left.readyAt < right.readyAt
    end)
    return list
end

function ns.CheckLoginReady()
    if not ns.initialized then
        return
    end

    local cooldowns = ns.GetAllCharactersCooldowns()
    local readyList = {}

    for _, entry in ipairs(cooldowns) do
        if entry.isReady then
            entry.record.notifiedReady = true
            readyList[#readyList + 1] = entry
        else
            entry.record.notifiedReady = false
        end
    end

    if #readyList > 0 then
        printMessage("These crafts are ready:")
        for _, entry in ipairs(readyList) do
            local craftName = entry.record.name or entry.definition.name or ("Item " .. tostring(entry.definition.itemID))
            printMessage(string.format(" - %s: %s", entry.characterName, craftName))
        end
    end
end

function ns.CheckInGameReady()
    if not ns.initialized then
        return
    end

    local cooldowns = ns.GetAllCharactersCooldowns()
    local newlyReady = {}

    for _, entry in ipairs(cooldowns) do
        if entry.isReady and not entry.record.notifiedReady then
            entry.record.notifiedReady = true
            newlyReady[#newlyReady + 1] = entry
        end
    end

    if #newlyReady > 0 then
        for _, entry in ipairs(newlyReady) do
            local craftName = entry.record.name or entry.definition.name or ("Item " .. tostring(entry.definition.itemID))
            printMessage(string.format("Craft ready: %s (%s)", craftName, entry.characterName))
        end
        notifyChanged()
    end
end

function ns.FindItemID(value)
    if value == nil then
        return nil
    end

    local text = tostring(value)
    local linkedID = text:match("item:(%d+)")
    local numericID = tonumber(linkedID or text)
    if numericID then
        return numericID
    end

    local wanted = text:lower()
    for _, definition in ipairs(ns.GetDefinitions()) do
        if tostring(definition.name):lower() == wanted then
            return definition.itemID
        end
    end
    return nil
end

function ns.AddItem(itemID, cooldownHours, spellID, name)
    itemID = tonumber(itemID)
    cooldownHours = tonumber(cooldownHours)
    spellID = tonumber(spellID)
    if not itemID or not cooldownHours or cooldownHours <= 0 then
        return false, "Usage: /cc add <itemID> <cooldown hours> [spellID]"
    end

    local key = itemKey(itemID)
    local old = ns.db.items[key]
    local enabled = true
    if old and old.enabled ~= nil then
        enabled = old.enabled
    end
    ns.db.items[key] = {
        itemID = itemID,
        name = name or (old and old.name) or getItemName(itemID),
        cooldownSeconds = cooldownHours * HOUR,
        spellID = spellID or (old and old.spellID),
        enabled = enabled,
    }
    notifyChanged()
    return true, ns.db.items[key]
end

function ns.RemoveItem(itemID)
    itemID = tonumber(itemID)
    if not itemID then
        return false
    end

    local key = itemKey(itemID)
    local definition = ns.db.items[key]
    if not definition then
        return false
    end
    ns.db.items[key] = nil
    ns.character.cooldowns[key] = nil
    if definition.cooldownGroup then
        local groupStillTracked = false
        for _, otherDefinition in pairs(ns.db.items) do
            if otherDefinition.cooldownGroup == definition.cooldownGroup then
                groupStillTracked = true
                break
            end
        end
        if not groupStillTracked then
            ns.character.cooldownGroups[definition.cooldownGroup] = nil
        end
    end
    notifyChanged()
    return true
end

function ns.ResetCooldown(itemID)
    local definition = getDefinition(itemID)
    if not definition then
        return false
    end
    ns.character.cooldowns[itemKey(itemID)] = nil
    if definition.cooldownGroup then
        ns.character.cooldownGroups[definition.cooldownGroup] = nil
        for otherKey, otherDefinition in pairs(ns.db.items) do
            if otherDefinition.cooldownGroup == definition.cooldownGroup then
                ns.character.cooldowns[otherKey] = nil
            end
        end
    end
    notifyChanged()
    return true
end

function ns.ResetAllCooldowns()
    if not ns.initialized or not ns.character then
        return false
    end
    if type(ns.character.cooldowns) == "table" then
        for k in pairs(ns.character.cooldowns) do
            ns.character.cooldowns[k] = nil
        end
    end
    if type(ns.character.cooldownGroups) == "table" then
        for k in pairs(ns.character.cooldownGroups) do
            ns.character.cooldownGroups[k] = nil
        end
    end
    notifyChanged()
    return true
end

function ns.RecordCraft(itemID, source)
    itemID = tonumber(itemID)
    local definition = getDefinition(itemID)
    if not definition or definition.enabled == false then
        return false
    end

    local now = time()
    local key = itemKey(itemID)
    local previousDetection = recentCrafts[key]
    if previousDetection and now - previousDetection < 5 then
        return false
    end

    local oldRecord = ns.GetCooldown(itemID)
    if oldRecord and oldRecord.craftedAt and now - tonumber(oldRecord.craftedAt) < 5 then
        recentCrafts[key] = now
        return false
    end

    local duration = tonumber(definition.cooldownSeconds) or 0
    if duration <= 0 then
        return false
    end

    local record = {
        itemID = itemID,
        name = definition.name or getItemName(itemID),
        craftedAt = now,
        readyAt = now + duration,
        source = source or "craft-result",
        sourceItemID = itemID,
        notifiedReady = false,
    }
    ns.character.cooldowns[key] = record
    if definition.cooldownGroup then
        ns.character.cooldownGroups[definition.cooldownGroup] = record
    end
    recentCrafts[key] = now
    notifyChanged()

    printMessage(string.format(
        "%s tracked; ready in %s (%s). Use /cc google or /cc ics to create the reminder.",
        record.name,
        ns.FormatDuration(duration),
        ns.FormatDate(record.readyAt)
    ))
    return true, record
end

function ns.FormatDuration(seconds)
    seconds = math.max(0, tonumber(seconds) or 0)
    local days = math.floor(seconds / DAY)
    seconds = seconds - (days * DAY)
    local hours = math.floor(seconds / HOUR)
    seconds = seconds - (hours * HOUR)
    local minutes = math.floor(seconds / 60)

    if days > 0 then
        return string.format("%dd %02dh", days, hours)
    end
    if hours > 0 then
        return string.format("%dh %02dm", hours, minutes)
    end
    return string.format("%dm", minutes)
end

function ns.FormatDate(timestamp)
    local ok, value = pcall(date, "%Y-%m-%d %H:%M", timestamp)
    if ok and value then
        return value
    end
    return tostring(timestamp)
end

local function formatUTC(timestamp)
    local ok, value = pcall(date, "!%Y%m%dT%H%M%SZ", timestamp)
    if ok and value then
        return value
    end
    return tostring(timestamp)
end

local function urlEncode(value)
    value = tostring(value or "")
    return value:gsub("([^%w%-_%.~])", function(character)
        return string.format("%%%02X", string.byte(character))
    end)
end

local function icsEscape(value)
    value = tostring(value or "")
    value = value:gsub("\\", "\\\\")
    value = value:gsub("\r\n", "\n"):gsub("\r", "\n")
    value = value:gsub("\n", "\\n")
    value = value:gsub(";", "\\;"):gsub(",", "\\,")
    return value
end

function ns.GetCalendarEvent(itemID)
    local definition = getDefinition(itemID)
    local record = ns.GetCooldown(itemID)
    if not definition or not record or not record.readyAt then
        return nil
    end

    local sourceDefinition = definition
    if record.sourceItemID then
        sourceDefinition = getDefinition(record.sourceItemID) or definition
    end

    local startAt = tonumber(record.readyAt)
    local endAt = startAt + (tonumber(ns.db.settings.eventDurationMinutes) or 15) * 60
    local craftName = record.name or sourceDefinition.name
    if sourceDefinition.testOnly then
        craftName = "[TEST] " .. craftName
    end
    local title = string.format("%s: %s — %s", ns.db.settings.titlePrefix, craftName, getCharacterName())
    local details = string.format("%s is ready to craft on %s.", craftName, getCharacterName())

    return {
        itemID = sourceDefinition.itemID,
        title = title,
        details = details,
        startAt = startAt,
        endAt = endAt,
        startUTC = formatUTC(startAt),
        endUTC = formatUTC(endAt),
    }
end

function ns.GetGoogleURL(itemID)
    local event = ns.GetCalendarEvent(itemID)
    if not event then
        return nil
    end

    return table.concat({
        "https://calendar.google.com/calendar/render?action=TEMPLATE",
        "text=" .. urlEncode(event.title),
        "dates=" .. event.startUTC .. "/" .. event.endUTC,
        "details=" .. urlEncode(event.details),
    }, "&")
end

local function makeUID(event)
    local character = tostring(ns.characterKey or "character"):gsub("[^%w]", "")
    return string.format("%s-%s-%s@cooldowncraft", character, event.itemID, event.startAt)
end

local function makeICS(event)
    return table.concat({
        "BEGIN:VEVENT",
        "UID:" .. makeUID(event),
        "DTSTAMP:" .. formatUTC(time()),
        "DTSTART:" .. event.startUTC,
        "DTEND:" .. event.endUTC,
        "SUMMARY:" .. icsEscape(event.title),
        "DESCRIPTION:" .. icsEscape(event.details),
        "END:VEVENT",
    }, "\r\n")
end

function ns.GetICS(itemID)
    local event = ns.GetCalendarEvent(itemID)
    if not event then
        return nil
    end
    return table.concat({
        "BEGIN:VCALENDAR",
        "VERSION:2.0",
        "PRODID:-//Cooldown Craft Companion//WoW Forever//EN",
        "CALSCALE:GREGORIAN",
        makeICS(event),
        "END:VCALENDAR",
        "",
    }, "\r\n")
end

function ns.GetAllICS()
    local events = {}
    local seen = {}
    for _, active in ipairs(ns.GetActiveCooldowns()) do
        local event = ns.GetCalendarEvent(active.definition.itemID)
        local eventKey = event and (tostring(event.itemID) .. ":" .. tostring(event.startAt))
        if event and not seen[eventKey] then
            seen[eventKey] = true
            events[#events + 1] = makeICS(event)
        end
    end

    return table.concat({
        "BEGIN:VCALENDAR",
        "VERSION:2.0",
        "PRODID:-//Cooldown Craft Companion//WoW Forever//EN",
        "CALSCALE:GREGORIAN",
        table.concat(events, "\r\n"),
        "END:VCALENDAR",
        "",
    }, "\r\n")
end

local function tryRegister(frame, event)
    local ok = pcall(frame.RegisterEvent, frame, event)
    return ok
end

local function onCraftedResult(data)
    if type(data) == "table" then
        local definition = getDefinition(data.itemID)
        if definition and not definition.spellOnly then
            ns.RecordCraft(data.itemID, "craft-result")
        end
    end
end

local function onSpellSucceeded(...)
    local unit, _, third, _, fifth = ...
    if unit ~= "player" then
        return
    end

    local spellID = tonumber(fifth) or tonumber(third)
    if not spellID then
        return
    end

    for _, definition in ipairs(ns.GetDefinitions()) do
        if definition.enabled ~= false and tonumber(definition.spellID) == spellID then
            ns.RecordCraft(definition.itemID, "spellcast")
        end
    end
end

local function onSystemMessage(message)
    if type(message) ~= "string" then
        return
    end

    -- This is only a last-resort fallback for clients that do not emit the
    -- modern crafted-result event. Spell/result events remain authoritative.
    for _, definition in ipairs(ns.GetDefinitions()) do
        if definition.enabled ~= false and not definition.spellOnly and definition.name and message:find(definition.name, 1, true) then
            local lower = message:lower()
            if lower:find("create", 1, true) or lower:find("craft", 1, true) or lower:find("produce", 1, true) then
                ns.RecordCraft(definition.itemID, "system-message")
            end
        end
    end
end

local function onEvent(_, event, ...)
    if event == "ADDON_LOADED" then
        local loadedName = ...
        if loadedName == ADDON_NAME then
            ensureDatabase()
        end
    elseif event == "PLAYER_LOGIN" then
        -- Re-resolve the character key at login in case UnitGUID was not
        -- available when SavedVariables were initialized.
        ensureDatabase()
        printMessage("loaded. Type /cc help for commands.")
        ns.CheckLoginReady()
        notifyChanged()
    elseif event == "TRADE_SKILL_ITEM_CRAFTED_RESULT" then
        onCraftedResult(...)
    elseif event == "UNIT_SPELLCAST_SUCCEEDED" then
        onSpellSucceeded(...)
    elseif event == "CHAT_MSG_SYSTEM" then
        onSystemMessage(...)
    end
end

local tickerElapsed = 0
eventFrame = CreateFrame("Frame")
eventFrame:SetScript("OnEvent", onEvent)
eventFrame:SetScript("OnUpdate", function(self, elapsed)
    tickerElapsed = tickerElapsed + (elapsed or 0)
    if tickerElapsed >= 1 then
        tickerElapsed = 0
        ns.CheckInGameReady()
    end
end)
tryRegister(eventFrame, "ADDON_LOADED")
tryRegister(eventFrame, "PLAYER_LOGIN")
tryRegister(eventFrame, "TRADE_SKILL_ITEM_CRAFTED_RESULT")
tryRegister(eventFrame, "UNIT_SPELLCAST_SUCCEEDED")
tryRegister(eventFrame, "CHAT_MSG_SYSTEM")

