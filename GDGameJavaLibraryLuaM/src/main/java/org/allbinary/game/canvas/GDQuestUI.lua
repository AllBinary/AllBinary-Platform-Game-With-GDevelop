-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDQuestUI = {}
package.loaded["org.allbinary.game.canvas.GDQuestUI"] = GDQuestUI

require("java.lang.String")
local function java_lazy(name)
    local module
    return setmetatable({}, {__jmodule = name,
        __index = function(_, key) module = module or require(name) return module[key] end,
        __newindex = function(_, key, value) module = module or require(name) module[key] = value end})
end
local function java_real(class)
    local metatable = type(class) == "table" and getmetatable(class)
    if metatable and rawget(metatable, "__jmodule") then return require(metatable.__jmodule) end
    return class
end

local ArrayList = java_lazy("java.util.ArrayList")
local LinkedHashMap = java_lazy("java.util.LinkedHashMap")
local Font = java_lazy("javax.microedition.lcdui.Font")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDInstruction = java_lazy("org.allbinary.game.canvas.GDInstruction")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")
local GDSettingsDialog = java_lazy("org.allbinary.game.canvas.GDSettingsDialog")

local function java_new_array(default, size, ...)
    local array = {n = size}
    if select("#", ...) > 0 then
        for index = 1, size do array[index] = java_new_array(default, ...) end
    else
        for index = 1, size do array[index] = default end
    end
    return array
end

-- JNI element code (I, J, S, B, F, D) of a primitive array for the overload type dispatch
local function java_typed_array(code, array)
    array.jt = code
    return array
end

-- Sub interfaces: the interface tables a class implements (java_interfaces) and the interfaces they extend
local function java_is_interface(interface, name, depth)
    interface = java_real(interface)
    if type(interface) ~= "table" or depth > 32 then return false end
    if rawget(interface, "className") == name then return true end
    local interfaces = rawget(interface, "java_interfaces")
    if interfaces ~= nil then
        for _, each in pairs(interfaces()) do if java_is_interface(each, name, depth + 1) then return true end end
    end
    local parent = getmetatable(interface)
    return parent ~= nil and parent.__index ~= interface and java_is_interface(parent.__index, name, depth + 1)
end

local function java_class_matches(class, name)
    while type(class) == "table" do
        class = java_real(class)
        if rawget(class, "className") == name then return true end
        local implements = rawget(class, "java_implements")
        if implements ~= nil and string.find(implements, " " .. name .. " ", 1, true) then return true end
        local interfaces = rawget(class, "java_interfaces")
        if interfaces ~= nil then
            for _, each in pairs(interfaces()) do if java_is_interface(each, name, 0) then return true end end
        end
        local parent = getmetatable(class)
        if parent ~= nil then class = parent.__index
        else
            local index = rawget(class, "__index")
            if index ~= class then class = index else class = nil end
        end
    end
    return false
end
local java_type_matches = setmetatable({}, {__mode = "k"})
local function java_is(object, name)
    if type(object) ~= "table" then return false end
    local class = getmetatable(object)
    if type(class) ~= "table" then return false end
    local matches = java_type_matches[class]
    if matches and matches[name] then return true end
    if not java_class_matches(class, name) then return false end
    if not matches then matches = {}; java_type_matches[class] = matches end
    matches[name] = true
    return true
end

local java_fmod = math.fmod
local function java_div_zero()
    error(require("java.lang.ArithmeticException").new("/ by zero"), 0)
end

local function java_idiv(a, b)
    if b == 0 then java_div_zero() end
    local q = a // b
    if q < 0 and q * b ~= a then q = q + 1 end
    if q == 0x80000000 then return -0x80000000 end
    return q | 0
end

local function java_ldiv(a, b)
    if b == 0 then java_div_zero() end
    local q = a // b
    if q < 0 and q * b ~= a then q = q + 1 end
    return q | 0
end

local function java_irem(a, b)
    if b == 0 then java_div_zero() end
    return java_fmod(a, b)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        if b == 0 then java_div_zero() end
        local q = a // b
        if q < 0 and q * b ~= a then q = q + 1 end
        return q
    end
    return a / b
end

local function java_rem(a, b)
    if b == 0 and math.type(a) == "integer" and math.type(b) == "integer" then java_div_zero() end
    return java_fmod(a, b)
end

local function java_lsar(a, n)
    n = n & 63
    if n == 63 then if a < 0 then return -1 end return 0 end
    return a // (1 << n)
end

local function java_int(value)
    if math.type(value) == "integer" then return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000 end
    -- a char (1 character string) whose type the converter did not know: (byte) name.charAt(i)
    if type(value) == "string" then
        local ok, code = pcall(utf8.codepoint, value)
        if ok and code ~= nil then return code end
        return string.byte(value) or 0
    end
    if value ~= value then return 0 end
    if value >= 2147483647 then return 2147483647 end
    if value <= -2147483648 then return -2147483648 end
    if value < 0 then return (-((-value) // 1)) | 0 end
    return (value // 1) | 0
end

local function java_long(value)
    if math.type(value) == "integer" then return value end
    if type(value) == "string" then return java_int(value) end
    if value ~= value then return 0 end
    if value >= 9.2233720368547758e18 then return math.maxinteger end
    if value <= -9.2233720368547758e18 then return math.mininteger end
    if value < 0 then return (-((-value) // 1)) | 0 end
    return (value // 1) | 0
end

local function java_fmax(a, b)
    if a ~= a then return a end
    if b ~= b then return b end
    if a == 0 and b == 0 then if 1 / a < 0 then return b end return a end
    if a >= b then return a end
    return b
end

local function java_fmin(a, b)
    if a ~= a then return a end
    if b ~= b then return b end
    if a == 0 and b == 0 then if 1 / b < 0 then return b end return a end
    if a <= b then return a end
    return b
end

-- Shared state of the objective, inventory and pause panels in a scene. 
-- class table GDQuestUI is declared before the requires
GDQuestUI.__index = GDQuestUI
GDQuestUI.className = "GDQuestUI"
GDQuestUI.javaClassName = "org.allbinary.game.canvas.GDQuestUI"
local Task = {}
    Task.__index = Task
    Task.className = "Task"
    Task.javaClassName = "org.allbinary.game.canvas.GDQuestUI$Task"
    GDQuestUI.Task = Task

    function Task:_init_fields()
        if self.title == nil then self.title = nil end
        if self.target == nil then self.target = 0 end
        if self.reward == nil then self.reward = 0 end
        if self.progress == nil then self.progress = 0 end
        if self.claimed == nil then self.claimed = false end
    end
    

    function Task._jinit(self, title, target, reward)
        Task._init_fields(self)
            self.title = title
            self.target = math.max(1, target)
            self.reward = reward
        return self
    end

    function Task.new(...)
        local self = setmetatable({}, Task)
        Task._jinit(self, ...)
        return self
    end

local Item = {}
    Item.__index = Item
    Item.className = "Item"
    Item.javaClassName = "org.allbinary.game.canvas.GDQuestUI$Item"
    GDQuestUI.Item = Item

    function Item:_init_fields()
        if self.name_f == nil then self.name_f = nil end
        if self.consumable == nil then self.consumable = false end
        if self.count == nil then self.count = 0 end
        if self.equipped == nil then self.equipped = false end
    end
    

    function Item._jinit(self, name, consumable)
        Item._init_fields(self)
            self.name_f = name
            self.consumable = consumable
        return self
    end

    function Item.new(...)
        local self = setmetatable({}, Item)
        Item._jinit(self, ...)
        return self
    end

local Panel = {}
    Panel.__index = Panel
    Panel.className = "Panel"
    Panel.javaClassName = "org.allbinary.game.canvas.GDQuestUI$Panel"
    GDQuestUI.Panel = Panel

    function Panel:_init_fields()
        if self.ui_pPanel == nil then self.ui_pPanel = nil end
        if self.type_pPanel == nil then self.type_pPanel = nil end
        if self.title_pPanel == nil then self.title_pPanel = nil end
        if self.inventory_pPanel == nil then self.inventory_pPanel = nil end
        if self.width_pPanel == nil then self.width_pPanel = 0 end
        if self.height_pPanel == nil then self.height_pPanel = 0 end
        self.tasks_pPanel = LinkedHashMap.new()
        if self.opened_pPanel == nil then self.opened_pPanel = false end
        self.interactive_pPanel = true
        self.closed_pPanel = -(1)
        self.used_pPanel = -(1)
        self.claimed_pPanel = -(1)
        self.sampled_pPanel = -(1)
        self.banner_pPanel = ""
        if self.until__pPanel == nil then self.until__pPanel = 0 end
        self.previousScale_pPanel = 1.0
        if self.markerX_pPanel == nil then self.markerX_pPanel = 0 end
        if self.markerY_pPanel == nil then self.markerY_pPanel = 0 end
        if self.pointing_pPanel == nil then self.pointing_pPanel = false end
    end
    

    function Panel._jinit(self, ui, type, title, inventory, width, height)
        Panel._init_fields(self)
            self.ui_pPanel = ui
            self.type_pPanel = type
            self.title_pPanel = title
            self.inventory_pPanel = inventory
            self.width_pPanel = width
            self.height_pPanel = height
        return self
    end

    function Panel.new(...)
        local self = setmetatable({}, Panel)
        Panel._jinit(self, ...)
        return self
    end
    

    function Panel:show(state, open)
            if rawequal(self.opened_pPanel, open) then
                return
            end
            if (("PauseDialog") == self.type_pPanel) then
                if open then
                    self.previousScale_pPanel = state.timeScale
                end
                state.timeScale = (function() if open then return 0 else return self.previousScale_pPanel end end)()
            end
            self.opened_pPanel = open
            if not (open) then
                self.closed_pPanel = state:frameIndex()
            end
    end
    

    -- throws Exception
    function Panel:input(data, layer)
            local state = data.state
            local frame = state:frameIndex()
            if rawequal(frame, self.sampled_pPanel) then
                return
            end
            self.sampled_pPanel = frame
            if self.opened_pPanel and state:justPressed("Escape") and not ((("PauseDialog") == self.type_pPanel)) then
                self:show(state, false)
            end
            if not (self.opened_pPanel) and not ((("InventoryBar") == self.type_pPanel)) then
                return
            end
            if (("MissionsDialog") == self.type_pPanel) then
                local row = 0
                for java_i_N69097, task in require("allbinary_java").each(self.tasks_pPanel:values()) do
                    if not (task.claimed) and task.progress >= task.target and rawequal(state:titleHit(layer, {jt = "I", self.width_pPanel, self.height_pPanel, 12, (((54 + row * 44) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((self.width_pPanel - 24) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 40}), 0) then
                        self.claimed_pPanel = frame
                        task.claimed = true
                        data.variables:set(layer.gdObject, "ClaimedAmount", task.reward)
                    end
                    row = (((row + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                end
            elseif (("PauseDialog") == self.type_pPanel) then
                if rawequal(state:titleHit(layer, {jt = "I", self.width_pPanel, self.height_pPanel, 0, 50, self.width_pPanel, (((self.height_pPanel - 50) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)}), 0) then
                    self:show(state, false)
                end
            elseif self.interactive_pPanel then
                local slot = 0
                for java_i_N68120, key in require("allbinary_java").each(self.ui_pPanel.items_pGDQuestUI:keySet()) do
                    do
                    local item = self.ui_pPanel.items_pGDQuestUI:get(key)
                    if item.count < 1 then
                        goto continue_N68120
                    end
                    local bar = (("InventoryBar") == self.type_pPanel)
                    local x = (function() if bar then return (((slot * 84) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return 12 end end)()
                    local y = (function() if bar then return 8 else return (((54 + slot * 44) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
                    local w = (function() if bar then return 80 else return (((self.width_pPanel - 24) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
                    if item.consumable and (state:justPressed("Num" .. require("allbinary_java").to_string(((((slot + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))) or rawequal(state:titleHit(layer, {jt = "I", self.width_pPanel, self.height_pPanel, x, y, w, (function() if bar then return 88 else return 40 end end)()}), 0)) then
                        self.ui_pPanel:quantity(data, self.inventory_pPanel, key, (((item.count - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                        self.used_pPanel = frame
                        break
                    end
                    slot = (((slot + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    end
                    ::continue_N68120::
                end
            end
    end
    

    -- throws Exception
    function Panel:process(data, layer, op)
            local state = data.state
            self:input(data, layer)
            do
                local switch_value = op
                local mission
                local task
                local targets
                if switch_value == "IsOpen" then
                    return self.opened_pPanel
                elseif switch_value == "WasClosed" then
                    return rawequal(self.closed_pPanel, state:frameIndex())
                elseif switch_value == "WasItemUsed" then
                    return rawequal(self.used_pPanel, state:frameIndex())
                elseif switch_value == "WasRewardClaimed" then
                    return rawequal(self.claimed_pPanel, state:frameIndex())
                elseif switch_value == "Toggle" then
                    self:show(state, not (self.opened_pPanel))
                    
                elseif switch_value == "Open" then
                    self:show(state, true)
                    
                elseif switch_value == "Close" then
                    self:show(state, false)
                    
                elseif switch_value == "SetInteractive" then
                    self.interactive_pPanel = (string.lower(("yes")) == string.lower(data:p(1)))
                    
                elseif switch_value == "StartMission" then
                    self.banner_pPanel = require("allbinary_java").to_string(data:text(data:p(1))) .. "  -  " .. require("allbinary_java").to_string(data:text(data:p(2)))
                    self.until__pPanel = require("java.lang.System").currentTimeMillis() + 4000
                    
                elseif switch_value == "CompleteMission" then
                    self.banner_pPanel = "Mission complete!"
                    self.until__pPanel = require("java.lang.System").currentTimeMillis() + 4000
                    
                elseif switch_value == "AddMission" or switch_value == "AddObjective" then
                    mission = (op == "AddMission")
                    self.tasks_pPanel:put(data:text(data:p(1)), Task.new(data:text(data:p(2)), java_int(data:n((function() if mission then return 4 else return 3 end end)())), (function() if mission then return java_int(data:n(5)) else return 0 end end)()))
                    
                elseif switch_value == "AddObjectiveProgress" or switch_value == "CompleteObjective" or switch_value == "SetMissionProgress" or switch_value == "AddMissionProgress" then
                    task = self.tasks_pPanel:get(data:text(data:p(1)))
                    if rawequal(task, nil) then
                        return false
                    end
                    if (op == "CompleteObjective") then
                        task.progress = task.target
                    elseif (op == "SetMissionProgress") then
                        task.progress = java_int(data:n(2))
                    else
                        task.progress = (((task.progress + (java_int(data:n(2)))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    end
                    
                elseif switch_value == "PointToObject" then
                    targets = ArrayList.new()
                    data:collect(data:p(2), targets)
                    self.pointing_pPanel = not (targets:isEmpty())
                    if self.pointing_pPanel then
                        self.markerX_pPanel = targets:get(0).gdObject:CenterX()
                        self.markerY_pPanel = (((targets:get(0).gdObject:Y() - 16) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    end
                    
                elseif switch_value == "ClearTarget" then
                    self.pointing_pPanel = false
                    
                else
                    return false
                end
                ::switch_N69684::
            end
            return true
    end
    

    function Panel:paint(graphics, x, y)
            if ("Dialog" == "" or string.sub(self.type_pPanel, -#"Dialog") == "Dialog") and not (self.opened_pPanel) then
                return
            end
            local oldFont = graphics:getFont()
            local oldColor = graphics:getColor()
            local try_ok, try_error, try_value = pcall(function()
                graphics:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 16))
                if (self.type_pPanel == "ObjectiveMarker") then
                    if self.pointing_pPanel then
                        GDSettingsDialog.center(graphics, "V", self.markerX_pPanel, self.markerY_pPanel)
                    end
                    do return "__jreturn" end
                end
                if (self.type_pPanel == "MissionBanner") then
                    if require("java.lang.System").currentTimeMillis() < self.until__pPanel then
                        GDSettingsDialog.box(graphics, x, y, self.width_pPanel, 46, 0x263e5b)
                        GDSettingsDialog.center(graphics, self.banner_pPanel, (((x + java_idiv(self.width_pPanel, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + 23) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                    end
                    do return "__jreturn" end
                end
                GDSettingsDialog.box(graphics, x, y, self.width_pPanel, self.height_pPanel, 0x162840)
                GDSettingsDialog.center(graphics, self.title_pPanel, (((x + java_idiv(self.width_pPanel, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + 18) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                if (self.type_pPanel == "PauseDialog") then
                    GDSettingsDialog.center(graphics, "Resume", (((x + java_idiv(self.width_pPanel, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + java_idiv(self.height_pPanel, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                elseif (string.sub(self.type_pPanel, 1, #"Inventory") == "Inventory") then
                    local slot = 0
                    for java_i_N73162, item in require("allbinary_java").each(self.ui_pPanel.items_pGDQuestUI:values()) do
                        do
                        if item.count < 1 then
                            goto continue_N73162
                        end
                        local bar = (self.type_pPanel == "InventoryBar")
                        local left = (function() if bar then return (((x + slot * 84 + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return (((x + 12) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
                        local top = (function() if bar then return (((y + 10) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return (((y + 54 + slot * 44) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
                        local w = (function() if bar then return 80 else return (((self.width_pPanel - 24) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
                        GDSettingsDialog.box(graphics, left, top, w, (function() if bar then return 86 else return 40 end end)(), (function() if item.equipped then return 0x236e72 else return 0x34516c end end)())
                        GDSettingsDialog.center(graphics, item.name_f, (((left + java_idiv(w, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + ((function() if bar then return 26 else return 20 end end)())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                        if bar then
                            GDSettingsDialog.center(graphics, "x" .. require("allbinary_java").to_string(item.count), (((left + java_idiv(w, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + 60) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                        end
                        slot = (((slot + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                        end
                        ::continue_N73162::
                    end
                else
                    local row = 0
                    for java_i_N72544, task in require("allbinary_java").each(self.tasks_pPanel:values()) do
                        local progress = require("allbinary_java").to_string(math.min(task.progress, task.target)) .. " / " .. require("allbinary_java").to_string(task.target)
                        local done = task.progress >= task.target
                        local claim = not (task.claimed) and done and task.reward > 0
                        GDSettingsDialog.text(graphics, require("allbinary_java").to_string(task.title) .. "   " .. require("allbinary_java").to_string(((function() if claim then return "Claim " .. require("allbinary_java").to_string(task.reward) else return progress end end)())), (((x + 15) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + ((function() if self.opened_pPanel then return (((74 + 44 * row) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return (((45 + 25 * row) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (function() if done then return 0x8ce6aa else return 0xe4edf4 end end)())
                        row = (((row + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    end
                end
            end)
            do -- finally
                graphics:setFont(oldFont)
                graphics:setColor(oldColor)
            end
            if not try_ok then error(try_error, 0) end
            if try_ok and try_error == "__jreturn" then return try_value end
    end
require("allbinary_java").lazy_class_init(Panel, function()
    Panel.EMPTY = Panel.new(GDQuestUI.new(), "", "", "", 0, 0)
end)


function GDQuestUI:_init_fields()
    self.items_pGDQuestUI = LinkedHashMap.new()
    if self.enabled == nil then self.enabled = false end
end

function GDQuestUI._jinit(self)
    GDQuestUI._init_fields(self)
    return self
end

function GDQuestUI.new()
    return GDQuestUI._jinit(setmetatable({}, GDQuestUI))
end


function GDQuestUI:panel(type, title, inventory, w, h)
        self.enabled = true
        return Panel.new(self, type, title, inventory, w, h)
end


function GDQuestUI:reset()
        self.items_pGDQuestUI:clear()
        self.enabled = false
end


-- throws Exception
function GDQuestUI:quantity(data, inventory, id, count)
        if not (self.items_pGDQuestUI:containsKey(id)) then
            self.items_pGDQuestUI:put(id, Item.new(id, false))
        end
        local total = math.max(0, count)
        do local java_o = self.items_pGDQuestUI:get(id) java_o.count = total end
        data.variables:set(data.scene, "Inventories." .. require("allbinary_java").to_string(inventory) .. "." .. require("allbinary_java").to_string(id) .. ".Count", total)
end


-- throws Exception
function GDQuestUI:process(data, instruction)
        if (("InventoryUI::DefineItem") == instruction) then
            self.items_pGDQuestUI:put(data:text(data:p(1)), Item.new(data:text(data:p(2)), (("Consumable") == data:text(data:p(5)))))
            return true
        end
        if (("Inventories::SetItemCount") == instruction) then
            self:quantity(data, data:text(data:p(3)), data:text(data:p(4)), java_int(data:n(2)))
            return true
        end
        if (("InventoryUI::AddItems") == instruction) or (("Inventories::RemoveItem") == instruction) then
            local id = data:text(data:p(2))
            local current = (function() if self.items_pGDQuestUI:containsKey(id) then return self.items_pGDQuestUI:get(id).count else return 0 end end)()
            self:quantity(data, data:text(data:p(1)), id, (((current + ((function() if ("RemoveItem" == "" or string.sub(instruction, -#"RemoveItem") == "RemoveItem") then return -(1) else return java_int(data:n(3)) end end)())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            return true
        end
        if (("Inventories::SetIsItemEquipped") == instruction) then
            local item = self.items_pGDQuestUI:get(data:text(data:p(2)))
            if rawequal(item, nil) then
                return false
            end
            item.equipped = (string.lower(("yes")) == string.lower(data:p(3)))
            return true
        end
        data:collect(data:p(0), data.selection)
        local accepted = false
        local operation = string.sub(instruction, (instruction:lastIndexOf("::") + 2) + 1)
        for java_i_N76237, layer in require("allbinary_java").each(data.selection) do
            if not rawequal(layer.questPanel, Panel.EMPTY) then
                accepted = (function(a, b) return a or b end)(accepted, (layer.questPanel:process(data, layer, operation)))
            end
        end
        return accepted
end

return GDQuestUI

