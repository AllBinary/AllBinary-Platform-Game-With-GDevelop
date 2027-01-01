--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDShopDialog = {}
JR.loaded["org.allbinary.game.canvas.GDShopDialog"] = GDShopDialog

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Integer = JR.java_lazy("java.lang.Integer")
local Math = JR.java_lazy("java.lang.Math")
local Exception = JR.java_lazy("java.lang.Exception")
local ArrayList = java_lazy("java.util.ArrayList")
local HashMap = java_lazy("java.util.HashMap")
local Font = java_lazy("javax.microedition.lcdui.Font")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDWorldImage = java_lazy("org.allbinary.game.layer.GDWorldImage")
local JSONObject = java_lazy("org.json.me.JSONObject")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")
local GDSettingsDialog = java_lazy("org.allbinary.game.canvas.GDSettingsDialog")
local Item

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

local function java_idiv(a, b)
    local q = a / b
    if q < 0 then return math.ceil(q) end
    return math.floor(q)
end

local function java_div(a, b)
    if math.type(a) == "integer" and math.type(b) == "integer" then
        local q = a // b
        if q < 0 and q * b ~= a then q = q + 1 end
        return q
    end
    return a / b
end

local function java_int(value)
    -- a char (1 character string) whose type the converter did not know: (byte) name.charAt(i)
    if type(value) == "string" then
        local ok, code = pcall(utf8.codepoint, value)
        if ok and code ~= nil then return code end
        return string.byte(value) or 0
    end
    if value < 0 then return math.tointeger(math.ceil(value)) end
    return math.tointeger(math.floor(value))
end

local luau_idiv, luau_ldiv, luau_irem, luau_imul = JR.idiv, JR.ldiv, JR.irem, JR.imul

-- An in-memory inventory and dialog for game tokens, with no payment or network API. 
-- class table GDShopDialog is declared before the requires
GDShopDialog.__index = GDShopDialog
GDShopDialog.className = "GDShopDialog"
GDShopDialog.javaClassName = "org.allbinary.game.canvas.GDShopDialog"
Item = {}
    Item.__index = Item
    Item.className = "Item"
    Item.javaClassName = "org.allbinary.game.canvas.GDShopDialog$Item"
    GDShopDialog.Item = Item

    function Item:_init_fields()
        if self.id == nil then self.id = nil end
        if self.title_pGDShopDialog == nil then self.title_pGDShopDialog = nil end
        if self.description == nil then self.description = nil end
        if self.icon_f == nil then self.icon_f = nil end
        if self.category == nil then self.category = nil end
        if self.base == nil then self.base = 0 end
        self.currency = "Coins"
        self.lockReason = ""
        self.multiplier = 1.0
        if self.level_f == nil then self.level_f = 0 end
        self.max = 1
        if self.equip_f == nil then self.equip_f = false end
        if self.locked == nil then self.locked = false end
    end
    

    function Item._jinit(self, id, title, description, price, icon, category)
        Item._init_fields(self)
            self.id = id
            self.title_pGDShopDialog = title
            self.description = description
            self.base = math.max(0, price)
            self.icon_f = icon
            self.category = category
        return self
    end

    function Item.new(...)
        local self = setmetatable({}, Item)
        Item._jinit(self, ...)
        return self
    end
    

    function Item:price()
            return JR.toint(math.min(require("java.lang.Integer").MAX_VALUE, math.floor((self.base + 0.0) * ((self.multiplier) ^ (self.level_f)) + 0.5)))
    end
    

    function Item:maxed()
            return self.max > 0 and self.level_f >= self.max
    end


function GDShopDialog:_init_fields()
    self.items_pGDShopDialog = ArrayList.new()
    self.groups_pGDShopDialog = ArrayList.new()
    self.byId_pGDShopDialog = HashMap.new()
    self.equipped_f_pGDShopDialog = HashMap.new()
    self.balances_pGDShopDialog = HashMap.new()
    self.icons_pGDShopDialog = HashMap.new()
    if self.bounds_pGDShopDialog == nil then self.bounds_pGDShopDialog = nil end
    if self.title_pGDShopDialog == nil then self.title_pGDShopDialog = nil end
    if self.counter_pGDShopDialog == nil then self.counter_pGDShopDialog = false end
    if self.autoEquip_pGDShopDialog == nil then self.autoEquip_pGDShopDialog = false end
    if self.page_pGDShopDialog == nil then self.page_pGDShopDialog = 0 end
    if self.offset_pGDShopDialog == nil then self.offset_pGDShopDialog = 0 end
    if self.amount_f_pGDShopDialog == nil then self.amount_f_pGDShopDialog = 0 end
    self.last_pGDShopDialog = -(1)
    self.closed_f_pGDShopDialog = -(1)
    self.bought_f_pGDShopDialog = ""
    self.failure_f_pGDShopDialog = ""
end


function GDShopDialog._jinit(self, title, counter, autoEquip, bounds)
    GDShopDialog._init_fields(self)
        self.title_pGDShopDialog = title
        self.counter_pGDShopDialog = counter
        self.autoEquip_pGDShopDialog = autoEquip
        self.bounds_pGDShopDialog = bounds
    return self
end

function GDShopDialog.new(...)
    local self = setmetatable({}, GDShopDialog)
    GDShopDialog._jinit(self, ...)
    return self
end


function GDShopDialog:icon(key, texture)
        self.icons_pGDShopDialog:put(key, texture)
end


function GDShopDialog:money_j1(currency)
        return self.balances_pGDShopDialog:getOrDefault(currency, 0)
end


function GDShopDialog:amount_j0()
        return self.amount_f_pGDShopDialog
end


function GDShopDialog:count()
        return self.items_pGDShopDialog:size()
end


function GDShopDialog:level(id)
        return (function() if self.byId_pGDShopDialog:containsKey(id) then return self.byId_pGDShopDialog:get(id).level_f else return 0 end end)()
end


function GDShopDialog:image(id)
        return (function() if self.byId_pGDShopDialog:containsKey(id) then return self.byId_pGDShopDialog:get(id).icon_f else return "" end end)()
end


function GDShopDialog:equipped(group)
        return self.equipped_f_pGDShopDialog:getOrDefault(group, "")
end


function GDShopDialog:failure()
        return self.failure_f_pGDShopDialog
end


function GDShopDialog:bought()
        return self.bought_f_pGDShopDialog
end


function GDShopDialog:closed(frame)
        return self.closed_f_pGDShopDialog == frame
end


function GDShopDialog:known(id)
        return self.byId_pGDShopDialog:containsKey(id)
end


function GDShopDialog:item(id)
        return self.byId_pGDShopDialog:get(id)
end


function GDShopDialog:money_j2(currency, total)
        self.balances_pGDShopDialog:put(currency, math.max(0, total))
end
function GDShopDialog:money(...)
    local count = select("#", ...)
    if count == 1 then return self:money_j1(...) end
    if count == 2 then return self:money_j2(...) end
    error("No method money takes " .. count .. " arguments")
end
GDShopDialog.money__jdispatcher = GDShopDialog.money


function GDShopDialog:amount_j1(total)
        self.amount_f_pGDShopDialog = math.max(0, total)
end
function GDShopDialog:amount(...)
    local count = select("#", ...)
    if count == 0 then return self:amount_j0(...) end
    if count == 1 then return self:amount_j1(...) end
    error("No method amount takes " .. count .. " arguments")
end
GDShopDialog.amount__jdispatcher = GDShopDialog.amount


function GDShopDialog:reset(layer)
        self.items_pGDShopDialog:clear()
        self.groups_pGDShopDialog:clear()
        self.byId_pGDShopDialog:clear()
        self.equipped_f_pGDShopDialog:clear()
        self.balances_pGDShopDialog:clear()
        self.amount_f_pGDShopDialog = 0
        self.closed_f_pGDShopDialog = -(1)
        self.last_pGDShopDialog = -(1)
        self.bought_f_pGDShopDialog = ""
        self.failure_f_pGDShopDialog = ""
        layer:setVisible(self.counter_pGDShopDialog)
end


function GDShopDialog:add(id, title, description, price, icon, category)
        if (#id == 0) or self.byId_pGDShopDialog:containsKey(id) then
            return
        end
        local item = Item.new(id, title, description, price, icon, category)
        self.items_pGDShopDialog:add(item)
        self.byId_pGDShopDialog:put(id, item)
        if not (self.groups_pGDShopDialog:contains(category)) then
            self.groups_pGDShopDialog:add(category)
        end
end


function GDShopDialog:equip(item)
        if item.equip_f and item.level_f > 0 then
            self.equipped_f_pGDShopDialog:put(item.category, item.id)
        end
end


-- throws Exception
function GDShopDialog:save()
        local data = JSONObject.new()
        for java_i_N69969, item in JR.each(self.items_pGDShopDialog) do
            if item.level_f <= 0 then
                continue
            end
            local state = JSONObject.new()
            state:put("level", item.level_f)
            state:put("equipped", require("allbinary_java").equals(item.id, self:equipped(item.category)))
            data:put(item.id, state)
        end
        return tostring(data)
end


-- throws Exception
function GDShopDialog:load(saved)
        if (#saved == 0) then
            return
        end
        local data = JSONObject.new(saved)
        for java_i_N70421, item in JR.each(self.items_pGDShopDialog) do
            if not (data:has(item.id)) then
                continue
            end
            local fields = data:getJSONObject(item.id)
            item.level_f = math.max(0, fields:getInt("level"))
            if fields:getBoolean("equipped") then
                self:equip(item)
            end
        end
end


function GDShopDialog:open(layer, frame)
        self.page_pGDShopDialog = 0
        self.offset_pGDShopDialog = 0
        self.bought_f_pGDShopDialog = ""
        self.failure_f_pGDShopDialog = ""
        self.last_pGDShopDialog = frame
        self.closed_f_pGDShopDialog = -(1)
        layer:setVisible(true)
end


function GDShopDialog:spendTokens(item)
        if item.locked then
            self.failure_f_pGDShopDialog = "Locked"
            return
        end
        if item:maxed() then
            if item.equip_f then
                self:equip(item)
            else
                self.failure_f_pGDShopDialog = "MaxLevel"
            end
            return
        end
        local funds = self:money(item.currency)
        local price = item:price()
        if funds < price then
            self.failure_f_pGDShopDialog = "NotEnoughMoney"
            return
        end
        self:money(item.currency, (((funds - price) + 2147483648) % 4294967296 - 2147483648))
        item.level_f = (((item.level_f + (1)) + 2147483648) % 4294967296 - 2147483648)
        if self.autoEquip_pGDShopDialog then
            self:equip(item)
        end
        self.bought_f_pGDShopDialog = item.id
end


function GDShopDialog:current(item)
        return self.groups_pGDShopDialog:isEmpty() or require("allbinary_java").equals(self.groups_pGDShopDialog:get(self.page_pGDShopDialog), item.category)
end


function GDShopDialog:columns()
        return math.max(1, self.bounds_pGDShopDialog[3])
end


function GDShopDialog:rowHeight()
        return (function() if self:columns() > 1 then return math.min(self.bounds_pGDShopDialog[9], luau_idiv(((((self.bounds_pGDShopDialog[21] - self.bounds_pGDShopDialog[4]) + 2147483648) % 4294967296 - 2147483648)), 2)) else return self.bounds_pGDShopDialog[9] end end)()
end


function GDShopDialog:capacity()
        return self:columns() * math.max(1, luau_idiv(((((self.bounds_pGDShopDialog[21] + self.bounds_pGDShopDialog[4]) + 2147483648) % 4294967296 - 2147483648)), ((((self:rowHeight() + self.bounds_pGDShopDialog[4]) + 2147483648) % 4294967296 - 2147483648))))
end


function GDShopDialog:left(index)
        return (((self.bounds_pGDShopDialog[6] + luau_imul(luau_irem(index, self:columns()), (self.bounds_pGDShopDialog[8] + self.bounds_pGDShopDialog[5]))) + 2147483648) % 4294967296 - 2147483648)
end


function GDShopDialog:top(index)
        return (((self.bounds_pGDShopDialog[7] + luau_imul(luau_idiv(index, self:columns()), (self:rowHeight() + self.bounds_pGDShopDialog[4]))) + 2147483648) % 4294967296 - 2147483648)
end


function GDShopDialog:visibleCount()
        local size = 0
        for java_i_N72442, item in JR.each(self.items_pGDShopDialog) do
            if self:current(item) then
                size = (((size + (1)) + 2147483648) % 4294967296 - 2147483648)
            end
        end
        return size
end


function GDShopDialog:input(state, layer)
        if self.counter_pGDShopDialog or self.last_pGDShopDialog == state:frameIndex() then
            return
        end
        self.last_pGDShopDialog = state:frameIndex()
        self.bought_f_pGDShopDialog = ""
        self.failure_f_pGDShopDialog = ""
        if not (layer:isVisible()) then
            return
        end
        local x = state:dialogCoordinate(layer, true)
        local y = state:dialogCoordinate(layer, false)
        if state:justPressed("Escape") or (x >= self.bounds_pGDShopDialog[14] and x < (((self.bounds_pGDShopDialog[14] + self.bounds_pGDShopDialog[16]) + 2147483648) % 4294967296 - 2147483648) and y >= self.bounds_pGDShopDialog[15] and y < (((self.bounds_pGDShopDialog[15] + self.bounds_pGDShopDialog[17]) + 2147483648) % 4294967296 - 2147483648)) then
            self.closed_f_pGDShopDialog = self.last_pGDShopDialog
            layer:setVisible(false)
            return
        end
        if self.groups_pGDShopDialog:size() > 1 and x >= self.bounds_pGDShopDialog[10] and y >= self.bounds_pGDShopDialog[11] and y < (((self.bounds_pGDShopDialog[11] + self.bounds_pGDShopDialog[13]) + 2147483648) % 4294967296 - 2147483648) then
            local tab = luau_idiv(((((x - self.bounds_pGDShopDialog[10]) + 2147483648) % 4294967296 - 2147483648)), ((((self.bounds_pGDShopDialog[12] + self.bounds_pGDShopDialog[5]) + 2147483648) % 4294967296 - 2147483648)))
            if tab < self.groups_pGDShopDialog:size() then
                self.page_pGDShopDialog = tab
                self.offset_pGDShopDialog = 0
            end
            return
        end
        local size = self:visibleCount()
        if size > self:capacity() then
            local edge = x >= (((self.bounds_pGDShopDialog[1] - 66) + 2147483648) % 4294967296 - 2147483648) and x < self.bounds_pGDShopDialog[1] and y >= self.bounds_pGDShopDialog[7]
            if state:justPressed("Up") or (edge and y < luau_idiv(self.bounds_pGDShopDialog[2], 2)) then
                self.offset_pGDShopDialog = math.max(0, (((self.offset_pGDShopDialog - self:columns()) + 2147483648) % 4294967296 - 2147483648))
                return
            end
            if state:justPressed("Down") or edge then
                if (((self.offset_pGDShopDialog + self:capacity()) + 2147483648) % 4294967296 - 2147483648) < size then
                    self.offset_pGDShopDialog = (((self.offset_pGDShopDialog + (self:columns())) + 2147483648) % 4294967296 - 2147483648)
                end
                return
            end
        end
        if x < 0 or y < 0 then
            return
        end
        local available = 0
        for java_i_N74173, item in JR.each(self.items_pGDShopDialog) do
            if not (self:current(item)) then
                continue
            end
            local index = ((((function() local java_v = available available = (((java_v + (1)) + 2147483648) % 4294967296 - 2147483648) return java_v end)() - self.offset_pGDShopDialog) + 2147483648) % 4294967296 - 2147483648)
            if index < 0 then
                continue
            end
            if index >= self:capacity() then
                break
            end
            local left = self:left(index)
            local top = self:top(index)
            if x >= left and x < (((left + self.bounds_pGDShopDialog[8]) + 2147483648) % 4294967296 - 2147483648) and y >= top and y < (((top + self:rowHeight()) + 2147483648) % 4294967296 - 2147483648) then
                self:spendTokens(item)
                return
            end
        end
end


function GDShopDialog:glyph(g, key, x, y, size)
        if self.icons_pGDShopDialog:containsKey(key) then
            self.icons_pGDShopDialog:get(key)[1]:draw(g, x, y, 0, size, size)
        end
end


function GDShopDialog:paintRow(g, item, left, top)
        local w = self.bounds_pGDShopDialog[8]
        local h = self:rowHeight()
        GDSettingsDialog.box(g, left, top, w, h, (function() if item.locked then return 0x503b54 else return 0x283f5e end end)())
        local state = (function() if item.locked then return item.lockReason else return (function() if item:maxed() then return ((function() if require("allbinary_java").equals(item.id, self:equipped(item.category)) then return "Equipped" else return (function() if item.equip_f then return "Equip" else return "Owned" end end)() end end)()) else return JR.to_string(item:price()) .. " " .. JR.to_string(item.currency) end end)() end end)()
        if self:columns() == 1 then
            self:glyph(g, item.icon_f, (((left + 14) + 2147483648) % 4294967296 - 2147483648), (((top + luau_idiv(((((h - 54) + 2147483648) % 4294967296 - 2147483648)), 2)) + 2147483648) % 4294967296 - 2147483648), 54)
            GDSettingsDialog.text(g, JR.add(item.title, ((function() if item.max > 1 then return "   " .. tostring(item.level_f + 0) .. "/" .. tostring(item.max + 0) else return "" end end)())), (((left + 86) + 2147483648) % 4294967296 - 2147483648), (((top + luau_idiv(h, 3)) + 2147483648) % 4294967296 - 2147483648), 0xffffff)
            GDSettingsDialog.text(g, item.description, (((left + 86) + 2147483648) % 4294967296 - 2147483648), (((top + luau_idiv((((2 * h) + 2147483648) % 4294967296 - 2147483648), 3)) + 2147483648) % 4294967296 - 2147483648), 0x99c4ef)
            GDSettingsDialog.box(g, (((left + w - 177) + 2147483648) % 4294967296 - 2147483648), (((top + 16) + 2147483648) % 4294967296 - 2147483648), 158, (((h - 32) + 2147483648) % 4294967296 - 2147483648), (function() if item.locked then return 0x7e4863 else return 0x1b7260 end end)())
            GDSettingsDialog.center(g, state, (((left + w - 98) + 2147483648) % 4294967296 - 2147483648), (((top + luau_idiv(h, 2)) + 2147483648) % 4294967296 - 2147483648))
        else
            local center = (((left + luau_idiv(w, 2)) + 2147483648) % 4294967296 - 2147483648)
            self:glyph(g, item.icon_f, (((center - 40) + 2147483648) % 4294967296 - 2147483648), (((top + 22) + 2147483648) % 4294967296 - 2147483648), 80)
            GDSettingsDialog.center(g, item.title, center, (((top + 122) + 2147483648) % 4294967296 - 2147483648))
            GDSettingsDialog.box(g, (((left + 8) + 2147483648) % 4294967296 - 2147483648), (((top + h - 63) + 2147483648) % 4294967296 - 2147483648), (((w - 16) + 2147483648) % 4294967296 - 2147483648), 50, 0x1b7260)
            GDSettingsDialog.center(g, state, center, (((top + h - 38) + 2147483648) % 4294967296 - 2147483648))
        end
end


function GDShopDialog.paintNotice(g, x, y, message)
        local font = g:getFont()
        local color = g:getColor()
        local try_ok, try_error, try_value = pcall(function()
            g:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 26))
            local w = (((g:getFont():stringWidth(message) + 22) + 2147483648) % 4294967296 - 2147483648)
            GDSettingsDialog.box(g, (((x - luau_idiv(w, 2)) + 2147483648) % 4294967296 - 2147483648), (((y - 20) + 2147483648) % 4294967296 - 2147483648), w, 40, 0x18354e)
            GDSettingsDialog.center(g, message, x, y)
        end)
        do -- finally
            g:setFont(font)
            g:setColor(color)
        end
        if not try_ok then error(try_error, 0) end
end


function GDShopDialog:paint(g, x, y)
        local original = g:getFont()
        local color = g:getColor()
        local width = self.bounds_pGDShopDialog[1]
        local height = self.bounds_pGDShopDialog[2]
        local try_ok, try_error, try_value = pcall(function()
            g:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22))
            if self.counter_pGDShopDialog then
                GDSettingsDialog.box(g, (((x + 5) + 2147483648) % 4294967296 - 2147483648), (((y + 5) + 2147483648) % 4294967296 - 2147483648), (((width - 10) + 2147483648) % 4294967296 - 2147483648), (((height - 10) + 2147483648) % 4294967296 - 2147483648), 0x162944)
                self:glyph(g, self.title_pGDShopDialog, (((x + 13) + 2147483648) % 4294967296 - 2147483648), (((y + 7) + 2147483648) % 4294967296 - 2147483648), 32)
                GDSettingsDialog.text(g, tostring(self.amount_f_pGDShopDialog), (((x + 51) + 2147483648) % 4294967296 - 2147483648), (((y + luau_idiv(height, 2)) + 2147483648) % 4294967296 - 2147483648), 0xffffff)
                do return "__jreturn" end
            end
            GDSettingsDialog.box(g, (((x + 15) + 2147483648) % 4294967296 - 2147483648), (((y + 15) + 2147483648) % 4294967296 - 2147483648), (((width - 30) + 2147483648) % 4294967296 - 2147483648), (((height - 30) + 2147483648) % 4294967296 - 2147483648), 0x18263a)
            g:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 30))
            GDSettingsDialog.text(g, self.title_pGDShopDialog, (((x + self.bounds_pGDShopDialog[6]) + 2147483648) % 4294967296 - 2147483648), (((y + 64) + 2147483648) % 4294967296 - 2147483648), 0xffffff)
            g:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22))
            GDSettingsDialog.text(g, "Coins " .. JR.to_string(self:money("Coins")) .. "     Gems " .. JR.to_string(self:money("Gems")), (((x + luau_idiv(width, 2)) + 2147483648) % 4294967296 - 2147483648), (((y + 64) + 2147483648) % 4294967296 - 2147483648), 0xfadb77)
            GDSettingsDialog.box(g, (((x + self.bounds_pGDShopDialog[14]) + 2147483648) % 4294967296 - 2147483648), (((y + self.bounds_pGDShopDialog[15]) + 2147483648) % 4294967296 - 2147483648), self.bounds_pGDShopDialog[16], self.bounds_pGDShopDialog[17], 0x9b4564)
            GDSettingsDialog.center(g, "X", (((x + self.bounds_pGDShopDialog[14] + luau_idiv(self.bounds_pGDShopDialog[16], 2)) + 2147483648) % 4294967296 - 2147483648), (((y + self.bounds_pGDShopDialog[15] + luau_idiv(self.bounds_pGDShopDialog[17], 2)) + 2147483648) % 4294967296 - 2147483648))
            if self.groups_pGDShopDialog:size() > 1 then
                do
                    local i = 0
                    while i < self.groups_pGDShopDialog:size() do
                    local tab = (((x + self.bounds_pGDShopDialog[10] + luau_imul(i, (self.bounds_pGDShopDialog[12] + self.bounds_pGDShopDialog[5]))) + 2147483648) % 4294967296 - 2147483648)
                    GDSettingsDialog.box(g, tab, (((y + self.bounds_pGDShopDialog[11]) + 2147483648) % 4294967296 - 2147483648), self.bounds_pGDShopDialog[12], self.bounds_pGDShopDialog[13], (function() if self.page_pGDShopDialog == i then return 0x3574aa else return 0x324763 end end)())
                    GDSettingsDialog.center(g, self.groups_pGDShopDialog:get(i), (((tab + luau_idiv(self.bounds_pGDShopDialog[12], 2)) + 2147483648) % 4294967296 - 2147483648), (((y + self.bounds_pGDShopDialog[11] + luau_idiv(self.bounds_pGDShopDialog[13], 2)) + 2147483648) % 4294967296 - 2147483648))
                    i = i + (1)
                    end
                end
            end
            local available = 0
            for java_i_N79262, item in JR.each(self.items_pGDShopDialog) do
                if not (self:current(item)) then
                    continue
                end
                local index = ((((function() local java_v = available available = (((java_v + (1)) + 2147483648) % 4294967296 - 2147483648) return java_v end)() - self.offset_pGDShopDialog) + 2147483648) % 4294967296 - 2147483648)
                if index < 0 then
                    continue
                end
                if index >= self:capacity() then
                    break
                end
                self:paintRow(g, item, (((x + self:left(index)) + 2147483648) % 4294967296 - 2147483648), (((y + self:top(index)) + 2147483648) % 4294967296 - 2147483648))
            end
            local count = self:visibleCount()
            if count > self:capacity() then
                local edge = (((x + width - 61) + 2147483648) % 4294967296 - 2147483648)
                GDSettingsDialog.box(g, edge, (((y + self.bounds_pGDShopDialog[7]) + 2147483648) % 4294967296 - 2147483648), 39, 50, 0x316eaf)
                GDSettingsDialog.center(g, "^", (((edge + 20) + 2147483648) % 4294967296 - 2147483648), (((y + self.bounds_pGDShopDialog[7] + 25) + 2147483648) % 4294967296 - 2147483648))
                GDSettingsDialog.box(g, edge, (((y + height - 89) + 2147483648) % 4294967296 - 2147483648), 39, 50, 0x316eaf)
                GDSettingsDialog.center(g, "v", (((edge + 20) + 2147483648) % 4294967296 - 2147483648), (((y + height - 64) + 2147483648) % 4294967296 - 2147483648))
                GDSettingsDialog.text(g, tostring(((((self.offset_pGDShopDialog + 1) + 2147483648) % 4294967296 - 2147483648)) + 0) .. " - " .. JR.to_string(math.min(count, (((self.offset_pGDShopDialog + self:capacity()) + 2147483648) % 4294967296 - 2147483648))) .. " / " .. tostring(count + 0), (((x + self.bounds_pGDShopDialog[6]) + 2147483648) % 4294967296 - 2147483648), (((y + 139) + 2147483648) % 4294967296 - 2147483648), 0xb5deff)
            end
        end)
        do -- finally
            g:setFont(original)
            g:setColor(color)
        end
        if not try_ok then error(try_error, 0) end
        if try_ok and try_error == "__jreturn" then return try_value end
end

GDShopDialog.EMPTY = GDShopDialog.new("", false, false, java_typed_array("I", java_new_array(0, 0)))

return GDShopDialog

