local ADDON_NAME, ns = ...

local mainFrame
local exportFrame
local rows = {}
local skin

local function applySkinToButton(button)
    if skin and skin.Button and button then
        skin.Button(button)
    end
end

local function applySkinToIcon(icon, parent)
    if skin and skin.SquareIcon and icon then
        skin.SquareIcon(icon, parent)
    end
end

local function applySkinToFrame(frame, isExport)
    if not skin or not frame then return end
    if skin.Shell then
        skin.Shell(frame)
    end
    if frame.CloseButton and skin.CloseButton then
        skin.CloseButton(frame.CloseButton)
    elseif frame.Close and skin.CloseButton then
        skin.CloseButton(frame.Close)
    end
    if frame.Inset and skin.Inset then
        skin.Inset(frame.Inset)
    end
    if frame.scroll and skin.ScrollBar then
        local scrollBar = frame.scroll.ScrollBar or (frame.scroll.GetName and _G[frame.scroll:GetName() .. "ScrollBar"])
        if scrollBar then
            skin.ScrollBar(scrollBar)
        end
    end
    if frame.scrollBar and skin.ScrollBar then
        skin.ScrollBar(frame.scrollBar)
    end
end

local function registerEllesmereUISkin()
    if EllesmereUI and EllesmereUI.RegisterSkin then
        EllesmereUI.RegisterSkin(ADDON_NAME, function(S)
            skin = S
            if mainFrame then
                applySkinToFrame(mainFrame, false)
                if mainFrame.googleAll then applySkinToButton(mainFrame.googleAll) end
                if mainFrame.icsAll then applySkinToButton(mainFrame.icsAll) end
                if mainFrame.resetAll then applySkinToButton(mainFrame.resetAll) end
                if mainFrame.close then applySkinToButton(mainFrame.close) end
            end
            if exportFrame then
                applySkinToFrame(exportFrame, true)
                if exportFrame.editBox and skin.EditBox then
                    skin.EditBox(exportFrame.editBox)
                end
                if exportFrame.selectButton then applySkinToButton(exportFrame.selectButton) end
                if exportFrame.closeButton then applySkinToButton(exportFrame.closeButton) end
            end
            for _, row in ipairs(rows) do
                if row.google then applySkinToButton(row.google) end
                if row.ics then applySkinToButton(row.ics) end
                if row.reset then applySkinToButton(row.reset) end
                if row.icon and row.iconButton then applySkinToIcon(row.icon, row.iconButton) end
            end
        end)
    end
end

registerEllesmereUISkin()

local function setFrameTitle(frame, title)
    if frame.TitleText then
        frame.TitleText:SetText(title)
    end
end

local function createButton(parent, text, width)
    local button = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    button:SetSize(width or 90, 24)
    button:SetText(text)
    applySkinToButton(button)
    return button
end

local function formatStatus(active)
    local remaining = active.record.readyAt - time()
    if remaining <= 0 then
        return "|cff55ff55Ready now|r"
    end
    return string.format("Ready in |cffffd100%s|r (%s)", ns.FormatDuration(remaining), ns.FormatDate(active.record.readyAt))
end

local function showExport(title, content)
    if not content then
        ns.Print("There is no recorded cooldown for that item yet.")
        return
    end

    if not exportFrame then
        exportFrame = CreateFrame("Frame", "CooldownCraftCompanionExportFrame", UIParent, "BasicFrameTemplateWithInset")
        exportFrame:SetSize(620, 420)
        exportFrame:SetPoint("CENTER")
        exportFrame:SetFrameStrata("FULLSCREEN_DIALOG")
        exportFrame:SetToplevel(true)
        exportFrame:Hide()

        local help = exportFrame:CreateFontString(nil, "ARTWORK", "GameFontNormal")
        help:SetPoint("TOPLEFT", 16, -36)
        help:SetText("Select the text, press Ctrl+C, then paste it into your browser or a .ics file.")
        help:SetTextColor(0.8, 0.8, 0.8)

        local icon = exportFrame:CreateTexture(nil, "ARTWORK")
        icon:SetSize(18, 18)
        icon:SetPoint("TOPLEFT", 8, -6)
        icon:SetTexture("Interface\\AddOns\\CooldownCraftCompanion\\icon.png")
        exportFrame.icon = icon

        local scroll = CreateFrame("ScrollFrame", nil, exportFrame, "UIPanelScrollFrameTemplate")
        scroll:SetPoint("TOPLEFT", 16, -62)
        scroll:SetPoint("BOTTOMRIGHT", -34, 48)
        exportFrame.scroll = scroll

        local edit = CreateFrame("EditBox", nil, scroll)
        edit:SetMultiLine(true)
        edit:SetAutoFocus(false)
        edit:SetFontObject(ChatFontNormal)
        edit:SetWidth(550)
        edit:SetHeight(280)
        edit:SetJustifyH("LEFT")
        edit:SetJustifyV("TOP")
        edit:SetScript("OnEscapePressed", function()
            exportFrame:Hide()
        end)
        scroll:SetScrollChild(edit)
        exportFrame.editBox = edit

        local selectButton = createButton(exportFrame, "Select all", 90)
        selectButton:SetPoint("BOTTOMLEFT", 16, 16)
        selectButton:SetScript("OnClick", function()
            edit:SetFocus()
            edit:HighlightText()
        end)
        exportFrame.selectButton = selectButton

        local closeButton = createButton(exportFrame, "Close", 90)
        closeButton:SetPoint("BOTTOMRIGHT", -16, 16)
        closeButton:SetScript("OnClick", function()
            exportFrame:Hide()
        end)
        exportFrame.closeButton = closeButton

        applySkinToFrame(exportFrame, true)
        if skin and skin.EditBox then
            skin.EditBox(edit)
        end
    end

    setFrameTitle(exportFrame, title)
    exportFrame.editBox:SetText(content)
    exportFrame.editBox:SetCursorPosition(0)
    exportFrame:Show()
    exportFrame.editBox:SetFocus()
    exportFrame.editBox:HighlightText()
end

ns.ShowGoogle = function(itemID)
    showExport("Google Calendar link", ns.GetGoogleURL(itemID))
end

ns.ShowICS = function(itemID)
    showExport("iCalendar (.ics) export", ns.GetICS(itemID))
end

local function clearRows()
    for index = 1, #rows do
        rows[index]:Hide()
        rows[index]:SetParent(nil)
        rows[index] = nil
    end
end

local function setupRowTooltip(iconButton, getDefinition)
    if not iconButton then return end
    iconButton:EnableMouse(true)
    iconButton:SetScript("OnEnter", function(self)
        local def = getDefinition and getDefinition()
        if not def then return end
        if GameTooltip then
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            local handled = false
            if (def.spellOnly or not def.itemID) and def.spellID then
                if GameTooltip.SetSpellByID then
                    local ok = pcall(GameTooltip.SetSpellByID, GameTooltip, def.spellID)
                    if ok then handled = true end
                elseif GameTooltip.SetHyperlink then
                    local ok = pcall(GameTooltip.SetHyperlink, GameTooltip, "spell:" .. tostring(def.spellID))
                    if ok then handled = true end
                end
            elseif def.itemID and not def.spellOnly then
                if GameTooltip.SetItemByID then
                    local ok = pcall(GameTooltip.SetItemByID, GameTooltip, def.itemID)
                    if ok then handled = true end
                elseif GameTooltip.SetHyperlink then
                    local ok = pcall(GameTooltip.SetHyperlink, GameTooltip, "item:" .. tostring(def.itemID))
                    if ok then handled = true end
                end
            end
            if not handled then
                if GameTooltip.ClearLines then GameTooltip:ClearLines() end
                GameTooltip:SetText(def.name or "Craft")
                if def.profession then
                    GameTooltip:AddLine(def.profession, 1, 1, 1)
                end
                if def.reagents then
                    GameTooltip:AddLine("Reagents: " .. def.reagents, 0.8, 0.8, 0.8, true)
                end
            end
            GameTooltip:Show()
        end
    end)
    iconButton:SetScript("OnLeave", function()
        if GameTooltip and GameTooltip.Hide then
            GameTooltip:Hide()
        end
    end)
end

local function makeRow(parent, index)
    local row = CreateFrame("Frame", nil, parent)
    row:SetHeight(54)
    row:SetPoint("TOPLEFT", 0, -(index - 1) * 58)
    row:SetPoint("RIGHT", 0, 0)

    local iconButton = CreateFrame("Button", nil, row)
    iconButton:SetSize(36, 36)
    iconButton:SetPoint("TOPLEFT", 6, -9)
    row.iconButton = iconButton

    local icon = iconButton:CreateTexture(nil, "ARTWORK")
    icon:SetAllPoints(iconButton)
    if icon.SetTexCoord then
        icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    end
    row.icon = icon

    setupRowTooltip(iconButton, function()
        return row.definition
    end)

    row.name = row:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    row.name:SetPoint("TOPLEFT", 50, -8)
    row.name:SetWidth(270)
    row.name:SetJustifyH("LEFT")

    row.status = row:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    row.status:SetPoint("TOPLEFT", 50, -28)
    row.status:SetWidth(290)
    row.status:SetJustifyH("LEFT")

    row.google = createButton(row, "Google", 72)
    row.google:SetPoint("TOPRIGHT", -156, -15)
    row.google:SetScript("OnClick", function()
        ns.ShowGoogle(row.itemID)
    end)

    row.ics = createButton(row, "ICS", 58)
    row.ics:SetPoint("TOPRIGHT", -92, -15)
    row.ics:SetScript("OnClick", function()
        ns.ShowICS(row.itemID)
    end)

    row.reset = createButton(row, "Reset", 58)
    row.reset:SetPoint("TOPRIGHT", -28, -15)
    row.reset:SetScript("OnClick", function()
        ns.ResetCooldown(row.itemID)
        ns.RefreshUI()
    end)

    applySkinToIcon(row.icon, row.iconButton)

    rows[index] = row
    return row
end

local function refreshRows()
    if not mainFrame then
        return
    end

    if mainFrame.subtitle then
        mainFrame.subtitle:SetText(string.format(
            "Character: %s. Calendar exports are copied manually for safety.",
            ns.GetCharacterName()
        ))
    end

    clearRows()
    local definitions = ns.GetDefinitions()
    local activeByID = {}
    for _, active in ipairs(ns.GetActiveCooldowns()) do
        activeByID[active.definition.itemID] = active
    end

    local contentHeight = math.max(60, #definitions * 58)
    mainFrame.content:SetHeight(contentHeight)
    for index, definition in ipairs(definitions) do
        local row = makeRow(mainFrame.content, index)
        row.definition = definition
        row.itemID = definition.itemID
        if row.icon and ns.GetCraftIcon then
            local iconTexture = ns.GetCraftIcon(definition)
            if iconTexture and row.icon.SetTexture then
                row.icon:SetTexture(iconTexture)
            end
        end
        row.name:SetText(string.format(
            "%s%s |cffaaaaaa(%s)|r",
            definition.testOnly and "|cffffff00[TEST]|r " or "",
            definition.name or ("Item " .. tostring(definition.itemID)),
            definition.profession or "Profession"
        ))

        local active = activeByID[definition.itemID]
        if active then
            row.status:SetText(formatStatus(active))
            row.google:Enable()
            row.ics:Enable()
        else
            row.status:SetText("No cooldown recorded")
            row.google:Disable()
            row.ics:Disable()
        end
    end
end

function ns.RefreshUI()
    refreshRows()
end

local function createMainFrame()
    mainFrame = CreateFrame("Frame", "CooldownCraftCompanionFrame", UIParent, "BasicFrameTemplateWithInset")
    mainFrame:SetSize(640, 470)
    mainFrame:SetPoint("CENTER")
    mainFrame:SetFrameStrata("DIALOG")
    mainFrame:SetToplevel(true)
    mainFrame:SetMovable(true)
    mainFrame:EnableMouse(true)
    mainFrame:RegisterForDrag("LeftButton")
    mainFrame:SetScript("OnDragStart", mainFrame.StartMoving)
    mainFrame:SetScript("OnDragStop", mainFrame.StopMovingOrSizing)
    mainFrame:Hide()

    setFrameTitle(mainFrame, "Cooldown Craft Companion")

    local icon = mainFrame:CreateTexture(nil, "ARTWORK")
    icon:SetSize(18, 18)
    icon:SetPoint("TOPLEFT", 8, -6)
    icon:SetTexture("Interface\\AddOns\\CooldownCraftCompanion\\icon.png")
    mainFrame.icon = icon

    local subtitle = mainFrame:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    subtitle:SetPoint("TOPLEFT", 16, -38)
    subtitle:SetText(string.format(
        "Character: %s. Calendar exports are copied manually for safety.",
        ns.GetCharacterName()
    ))
    subtitle:SetTextColor(0.8, 0.8, 0.8)
    mainFrame.subtitle = subtitle

    local scroll = CreateFrame("ScrollFrame", nil, mainFrame, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", 16, -68)
    scroll:SetPoint("BOTTOMRIGHT", -34, 64)
    mainFrame.scroll = scroll

    local content = CreateFrame("Frame", nil, scroll)
    content:SetWidth(580)
    content:SetHeight(60)
    scroll:SetScrollChild(content)
    mainFrame.content = content

    local googleAll = createButton(mainFrame, "Google next", 100)
    googleAll:SetPoint("BOTTOMLEFT", 16, 22)
    googleAll:SetScript("OnClick", function()
        local active = ns.GetActiveCooldowns()[1]
        if active then
            ns.ShowGoogle(active.definition.itemID)
        else
            ns.Print("There are no recorded cooldowns to export.")
        end
    end)
    mainFrame.googleAll = googleAll

    local icsAll = createButton(mainFrame, "ICS all", 84)
    icsAll:SetPoint("LEFT", googleAll, "RIGHT", 8, 0)
    icsAll:SetScript("OnClick", function()
        showExport("iCalendar (.ics) export", ns.GetAllICS())
    end)
    mainFrame.icsAll = icsAll

    local resetAll = createButton(mainFrame, "Reset all", 84)
    resetAll:SetPoint("LEFT", icsAll, "RIGHT", 8, 0)
    resetAll:SetScript("OnClick", function()
        ns.ResetAllCooldowns()
        ns.RefreshUI()
    end)
    mainFrame.resetAll = resetAll

    local close = createButton(mainFrame, "Close", 84)
    close:SetPoint("BOTTOMRIGHT", -16, 22)
    close:SetScript("OnClick", function()
        mainFrame:Hide()
    end)
    mainFrame.close = close

    applySkinToFrame(mainFrame, false)

    mainFrame:SetScript("OnShow", refreshRows)
    mainFrame:SetScript("OnUpdate", function(self, elapsed)
        self.elapsed = (self.elapsed or 0) + elapsed
        if self.elapsed >= 1 then
            self.elapsed = 0
            for _, row in ipairs(rows) do
                local active = ns.GetCooldown(row.itemID)
                local definition = ns.GetDefinition(row.itemID)
                if active and definition then
                    row.status:SetText(formatStatus({ record = active, definition = definition }))
                end
            end
        end
    end)

    ns.Subscribe(refreshRows)
end

local function showMainFrame()
    if not mainFrame then
        createMainFrame()
    end
    mainFrame:Show()
    refreshRows()
end

local function toggleMainFrame()
    if mainFrame and mainFrame:IsShown() then
        mainFrame:Hide()
    else
        showMainFrame()
    end
end

ns.ShowUI = showMainFrame
ns.ToggleUI = toggleMainFrame
_G["CooldownCraftCompanion_ToggleUI"] = toggleMainFrame
CooldownCraftCompanion_ToggleUI = toggleMainFrame

_G["BINDING_HEADER_COOLDOWNCRAFT"] = "Cooldown Craft Companion"
_G["BINDING_NAME_COOLDOWNCRAFT_TOGGLE"] = "Toggle Window"
_G["BINDING_CATEGORY_COOLDOWNCRAFT"] = "Cooldown Craft Companion"
_G["HEADER_COOLDOWNCRAFT"] = "Cooldown Craft Companion"
_G["COOLDOWNCRAFT_TOGGLE"] = "Toggle Window"
BINDING_HEADER_COOLDOWNCRAFT = "Cooldown Craft Companion"
BINDING_NAME_COOLDOWNCRAFT_TOGGLE = "Toggle Window"
HEADER_COOLDOWNCRAFT = "Cooldown Craft Companion"

local function parseWords(message)
    local words = {}
    for word in tostring(message or ""):gmatch("%S+") do
        words[#words + 1] = word
    end
    return words
end

local function printHelp()
    ns.Print("/cc show - open the cooldown window")
    ns.Print("/cc toggle - toggle the cooldown window")
    ns.Print("/cc ready - list tracked cooldowns")
    ns.Print("/cc google [itemID] - show a Google Calendar link")
    ns.Print("/cc ics [itemID] - show an iCalendar export")
    ns.Print("/cc add <itemID> <hours> [spellID] - track another craft")
    ns.Print("/cc remove <itemID> | /cc reset <itemID> | /cc mark <itemID>")
end

local function chooseItem(argument)
    if argument then
        local itemID = ns.FindItemID(argument)
        if itemID then
            return itemID
        end
    end

    local active = ns.GetActiveCooldowns()[1]
    return active and active.definition.itemID
end

local function handleCommand(message)
    local words = parseWords(message)
    local command = (words[1] or "show"):lower()

    if command == "help" then
        printHelp()
    elseif command == "show" or command == "open" then
        showMainFrame()
    elseif command == "toggle" then
        toggleMainFrame()
    elseif command == "ready" or command == "list" then
        local active = ns.GetActiveCooldowns()
        if #active == 0 then
            ns.Print("No recorded cooldowns.")
            return
        end
        for _, entry in ipairs(active) do
            local remaining = entry.record.readyAt - time()
            local status = remaining > 0 and ("ready in " .. ns.FormatDuration(remaining)) or "ready now"
            ns.Print(string.format("%s: %s (%s)", entry.definition.name, status, ns.FormatDate(entry.record.readyAt)))
        end
    elseif command == "google" then
        local itemID = chooseItem(words[2])
        if itemID then
            ns.ShowGoogle(itemID)
        else
            ns.Print("No recorded cooldown. Craft a tracked item first.")
        end
    elseif command == "ics" then
        local itemID = chooseItem(words[2])
        if itemID then
            ns.ShowICS(itemID)
        else
            ns.Print("No recorded cooldown. Craft a tracked item first.")
        end
    elseif command == "add" then
        local ok, value = ns.AddItem(words[2], words[3], words[4])
        if ok then
            ns.Print(string.format("Tracking %s every %s hours.", value.name, words[3]))
        else
            ns.Print(value)
        end
    elseif command == "remove" then
        local itemID = ns.FindItemID(words[2])
        if itemID and ns.RemoveItem(itemID) then
            ns.Print("Stopped tracking item " .. tostring(itemID) .. ".")
        else
            ns.Print("That item is not tracked.")
        end
    elseif command == "reset" then
        if words[2] and words[2]:lower() == "all" then
            ns.ResetAllCooldowns()
            ns.Print("All cooldowns reset.")
        else
            local itemID = ns.FindItemID(words[2])
            if itemID and ns.ResetCooldown(itemID) then
                ns.Print("Cooldown reset for item " .. tostring(itemID) .. ".")
            else
                ns.Print("That item is not tracked.")
            end
        end
    elseif command == "mark" then
        local itemID = ns.FindItemID(words[2])
        if itemID and ns.RecordCraft(itemID, "manual") then
            ns.Print("Manual cooldown recorded.")
        else
            ns.Print("Usage: /cc mark <tracked itemID>")
        end
    else
        printHelp()
    end
end

SLASH_COOLDOWNCRAFT1 = "/cc"
SLASH_COOLDOWNCRAFT2 = "/cooldowncraft"
SlashCmdList.COOLDOWNCRAFT = handleCommand

