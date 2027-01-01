-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDSettingsDialog = {}
package.loaded["org.allbinary.game.canvas.GDSettingsDialog"] = GDSettingsDialog

local Item = {}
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
local HashMap = java_lazy("java.util.HashMap")
local Font = java_lazy("javax.microedition.lcdui.Font")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local AbeClientInformationInterface = java_lazy("org.allbinary.logic.system.security.licensing.AbeClientInformationInterface")
local JSONObject = java_lazy("org.json.me.JSONObject")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")

-- Java library Throwable. tostring gives the message like Java getMessage.
local function java_exception(className, message, cause)
    if cause == nil and type(message) == "table" then
        cause = message
        message = tostring(message)
    end
    local exception = {className = className, message = message, cause = cause}
    function exception:getMessage() return self.message end
    function exception:getCause() return self.cause end
    function exception:printStackTrace() print(debug.traceback(tostring(self))) end
    return setmetatable(exception, {__tostring = function(self) if self.message ~= nil then return tostring(self.message) end return self.className end})
end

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

local function java_instanceof_interface(interface, wanted, depth)
    interface = java_real(interface)
    if interface == wanted then return true end
    if type(interface) ~= "table" or depth > 32 then return false end
    local interfaces = rawget(interface, "java_interfaces")
    if interfaces ~= nil then
        for _, each in pairs(interfaces()) do if java_instanceof_interface(each, wanted, depth + 1) then return true end end
    end
    return false
end

local function java_instanceof(object, class)
    class = java_real(class)
    local metatable = getmetatable(object)
    while metatable do
        if metatable == class then return true end
        local interfaces = rawget(metatable, "java_interfaces")
        if interfaces ~= nil then
            for _, each in pairs(interfaces()) do if java_instanceof_interface(each, class, 0) then return true end end
        end
        local parent = getmetatable(metatable)
        metatable = parent and java_real(parent.__index)
    end
    return false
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

local function java_round_i(value)
    value = value + 0.5
    if value ~= value then return 0 end
    if value >= 2147483647 then return 2147483647 end
    if value <= -2147483648 then return -2147483648 end
    return (value // 1) | 0
end

local function java_round_l(value)
    value = value + 0.5
    if value ~= value then return 0 end
    if value >= 9.2233720368547758e18 then return math.maxinteger end
    if value <= -9.2233720368547758e18 then return math.mininteger end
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

-- Original dialog bounds and labels, shared settings by storage name. 
-- class table GDSettingsDialog is declared before the requires
GDSettingsDialog.__index = GDSettingsDialog
GDSettingsDialog.className = "GDSettingsDialog"
GDSettingsDialog.javaClassName = "org.allbinary.game.canvas.GDSettingsDialog"
local Values = {}
    Values.__index = Values
    Values.className = "Values"
    Values.javaClassName = "org.allbinary.game.canvas.GDSettingsDialog$Values"
    GDSettingsDialog.Values = Values

    function Values:_init_fields()
        self.settings_pValues = HashMap.new()
        self.active_pValues = ""
        if self.client_pValues == nil then self.client_pValues = nil end
    end

    function Values._jinit(self)
        Values._init_fields(self)
        return self
    end

    function Values.new()
        return Values._jinit(setmetatable({}, Values))
    end
    

    function Values:bind(client)
            self.client_pValues = client
    end
    

    function Values:clear()
            self.settings_pValues:clear()
            self.active_pValues = ""
    end
    

    -- throws Exception
    function Values:register(state, dialog, item)
            self.active_pValues = dialog.storage_pGDSettingsDialog
            local key = require("allbinary_java").to_string(self.active_pValues) .. "/" .. require("allbinary_java").to_string(item.id)
            if self.settings_pValues:containsKey(key) then
                return self.settings_pValues:get(key)
            end
            if dialog.save_pGDSettingsDialog and not ((#self.active_pValues == 0)) then
                local record = state:load(self.active_pValues, self.client_pValues, true)
                if record:has(item.id) then
                    local entry = record:get(item.id)
                    local number = (function() if java_instanceof(entry, JSONObject) then return (entry):get("value") else return entry end end)()
                    item:assign(require("java.lang.Double").parseDouble(require("allbinary_java").to_string(number)))
                end
            end
            self.settings_pValues:put(key, item)
            return item
    end
    

    -- throws Exception
    function Values:write(state, dialog, item)
            self.active_pValues = dialog.storage_pGDSettingsDialog
            if dialog.save_pGDSettingsDialog and not ((#self.active_pValues == 0)) then
                state:storeValue(self.active_pValues, state:load(self.active_pValues, self.client_pValues, false), item.id, item.value, self.client_pValues)
            end
    end
    

    function Values:number(id)
            local key = require("allbinary_java").to_string(self.active_pValues) .. "/" .. require("allbinary_java").to_string(id)
            return ((function() if self.settings_pValues:containsKey(key) then return self.settings_pValues:get(key).value else return 0 end end)() + 0.0)
    end
    

    function Values:label(id)
            local key = require("allbinary_java").to_string(self.active_pValues) .. "/" .. require("allbinary_java").to_string(id)
            return (function() if self.settings_pValues:containsKey(key) then return self.settings_pValues:get(key):label() else return "" end end)()
    end

-- class table Item is declared before the requires
    Item.__index = Item
    Item.className = "Item"
    Item.javaClassName = "org.allbinary.game.canvas.GDSettingsDialog$Item"
    GDSettingsDialog.Item = Item

    function Item:_init_fields()
        if self.kind == nil then self.kind = 0 end
        if self.id == nil then self.id = nil end
        if self.low == nil then self.low = 0.0 end
        if self.high == nil then self.high = 0.0 end
        if self.step == nil then self.step = 0.0 end
        if self.initial == nil then self.initial = 0.0 end
        if self.choices == nil then self.choices = nil end
        if self.suffix == nil then self.suffix = nil end
        if self.value == nil then self.value = 0.0 end
    end
    

    function Item._jinit(self, kind, id, low, high, step, initial, choices, suffix)
        Item._init_fields(self)
            low = low + 0.0
            high = high + 0.0
            step = step + 0.0
            initial = initial + 0.0
            self.kind = kind
            self.id = id
            self.low = low
            self.high = java_fmax(low, high)
            self.step = (function() if step > 0.0 then return step else return 1 end end)()
            self.initial = initial
            self.choices = choices
            self.suffix = suffix
            self:assign(initial)
        return self
    end

    function Item.new(...)
        local self = setmetatable({}, Item)
        Item._jinit(self, ...)
        return self
    end
    

    function Item:assign(requested)
            requested = requested + 0.0
            local snapped = self.low + (java_round_l((requested - self.low) / self.step) + 0.0) * self.step
            self.value = java_fmax(self.low, java_fmin(self.high, (java_round_l(snapped * 1000000.0) + 0.0) / 1000000.0))
    end
    

    function Item:label()
            if rawequal(self.kind, GDSettingsDialog.TOGGLE) then
                return (function() if self.value >= 0.5 then return "On" else return "Off" end end)()
            end
            if rawequal(self.kind, GDSettingsDialog.CHOICE) and (self.choices.n or #self.choices) > 0 then
                return string.match(self.choices[java_int(self.value) + 1], "^%s*(.-)%s*$")
            end
            return require("allbinary_java").to_string(((function() if rawequal(self.value, (java_long(self.value) + 0.0)) then return require("java.lang.Long").toString(java_long(self.value)) else return require("java.lang.Double").toString(self.value) end end)())) .. require("allbinary_java").to_string(self.suffix)
    end

local Row = {}
    Row.__index = Row
    Row.className = "Row"
    Row.javaClassName = "org.allbinary.game.canvas.GDSettingsDialog$Row"
    GDSettingsDialog.Row = Row

    function Row:_init_fields()
        if self.item == nil then self.item = nil end
        if self.caption == nil then self.caption = nil end
        if self.category == nil then self.category = nil end
        self.description = ""
    end
    

    function Row._jinit(self, item, caption, category)
        Row._init_fields(self)
            self.item = item
            self.caption = caption
            self.category = category
        return self
    end

    function Row.new(...)
        local self = setmetatable({}, Row)
        Row._jinit(self, ...)
        return self
    end


function GDSettingsDialog:_init_fields()
    if self.pause_pGDSettingsDialog == nil then self.pause_pGDSettingsDialog = false end
    if self.freeze_pGDSettingsDialog == nil then self.freeze_pGDSettingsDialog = false end
    if self.save_pGDSettingsDialog == nil then self.save_pGDSettingsDialog = false end
    if self.closeOnEscape_pGDSettingsDialog == nil then self.closeOnEscape_pGDSettingsDialog = false end
    if self.title_pGDSettingsDialog == nil then self.title_pGDSettingsDialog = nil end
    if self.storage_pGDSettingsDialog == nil then self.storage_pGDSettingsDialog = nil end
    if self.resetLabel_pGDSettingsDialog == nil then self.resetLabel_pGDSettingsDialog = nil end
    if self.bounds_pGDSettingsDialog == nil then self.bounds_pGDSettingsDialog = nil end
    if self.buttons_pGDSettingsDialog == nil then self.buttons_pGDSettingsDialog = nil end
    self.rows_pGDSettingsDialog = ArrayList.new()
    self.categories_pGDSettingsDialog = ArrayList.new()
    if self.page_f_pGDSettingsDialog == nil then self.page_f_pGDSettingsDialog = 0 end
    if self.selection_pGDSettingsDialog == nil then self.selection_pGDSettingsDialog = 0 end
    if self.first_pGDSettingsDialog == nil then self.first_pGDSettingsDialog = 0 end
    self.previousScale_pGDSettingsDialog = 1.0
    self.lastInput_pGDSettingsDialog = -(1)
    self.changed_f_pGDSettingsDialog = -(1)
    self.moved_f_pGDSettingsDialog = -(1)
    self.closed_pGDSettingsDialog = -(1)
    self.clicked_f_pGDSettingsDialog = ""
end


function GDSettingsDialog._jinit(self, pause, freeze, save, closeOnEscape, title, storage, resetLabel, bounds, buttons)
    GDSettingsDialog._init_fields(self)
        self.pause_pGDSettingsDialog = pause
        self.freeze_pGDSettingsDialog = freeze
        self.save_pGDSettingsDialog = save
        self.closeOnEscape_pGDSettingsDialog = closeOnEscape
        self.title_pGDSettingsDialog = title
        self.storage_pGDSettingsDialog = storage
        self.resetLabel_pGDSettingsDialog = resetLabel
        self.bounds_pGDSettingsDialog = bounds
        self.buttons_pGDSettingsDialog = buttons
    return self
end

function GDSettingsDialog.new(...)
    local self = setmetatable({}, GDSettingsDialog)
    GDSettingsDialog._jinit(self, ...)
    return self
end


-- throws Exception
function GDSettingsDialog:add(state, item, caption, category)
        for java_i_N70718, row in require("allbinary_java").each(self.rows_pGDSettingsDialog) do
            if (row.item.id == item.id) then
                return
            end
        end
        local shared = state.dialogs:register(state, self, item)
        self.rows_pGDSettingsDialog:add(Row.new(shared, caption, category))
        if not (self.categories_pGDSettingsDialog:contains(category)) then
            self.categories_pGDSettingsDialog:add(category)
        end
end


-- throws Exception
function GDSettingsDialog:slider(state, id, label, low, high, initial, step, suffix, group)
        low = low + 0.0
        high = high + 0.0
        initial = initial + 0.0
        step = step + 0.0
        self:add(state, Item.new(GDSettingsDialog.SLIDER, id, low, high, step, initial, java_new_array(nil, 0), suffix), label, group)
end


-- throws Exception
function GDSettingsDialog:toggle(state, id, label, on, group)
        self:add(state, Item.new(GDSettingsDialog.TOGGLE, id, 0, 1, 1, (function() if on then return 1 else return 0 end end)(), java_new_array(nil, 0), ""), label, group)
end


-- throws Exception
function GDSettingsDialog:choice(state, id, label, values, initial, group)
        local options = values:split(",")
        self:add(state, Item.new(GDSettingsDialog.CHOICE, id, 0, (options.n or #options) - 1, 1, initial, options, ""), label, group)
end


function GDSettingsDialog:describe(id, text)
        for java_i_N72227, row in require("allbinary_java").each(self.rows_pGDSettingsDialog) do
            if (row.item.id == id) then
                row.description = text
            end
        end
end


function GDSettingsDialog:reset(layer)
        self.rows_pGDSettingsDialog:clear()
        self.categories_pGDSettingsDialog:clear()
        self.lastInput_pGDSettingsDialog = -(1)
        self.closed_pGDSettingsDialog = -(1)
        self.moved_f_pGDSettingsDialog = -(1)
        self.changed_f_pGDSettingsDialog = -(1)
        self.clicked_f_pGDSettingsDialog = ""
        layer:setVisible(false)
end


function GDSettingsDialog:open(state, layer)
        if not (layer:isVisible()) and self.freeze_pGDSettingsDialog then
            self.previousScale_pGDSettingsDialog = state.timeScale
            state.timeScale = 0.0
        end
        if not (self.pause_pGDSettingsDialog) then
            state.dialogs.active_pValues = self.storage_pGDSettingsDialog
        end
        self.page_f_pGDSettingsDialog = 0
        self.selection_pGDSettingsDialog = 0
        self.first_pGDSettingsDialog = 0
        self.lastInput_pGDSettingsDialog = state:frameIndex()
        self.closed_pGDSettingsDialog = -(1)
        self.clicked_f_pGDSettingsDialog = ""
        layer:setVisible(true)
end


function GDSettingsDialog:close(state, layer)
        if self.freeze_pGDSettingsDialog then
            state.timeScale = self.previousScale_pGDSettingsDialog
        end
        self.closed_pGDSettingsDialog = state:frameIndex()
        layer:setVisible(false)
end


function GDSettingsDialog:page()
        return self.page_f_pGDSettingsDialog
end


function GDSettingsDialog:rowCount()
        return self.rows_pGDSettingsDialog:size()
end


function GDSettingsDialog:wasClosed(frame)
        return rawequal(self.closed_pGDSettingsDialog, frame)
end


function GDSettingsDialog:moved(frame)
        return rawequal(self.moved_f_pGDSettingsDialog, frame)
end


function GDSettingsDialog:changed(frame)
        return rawequal(self.changed_f_pGDSettingsDialog, frame)
end


function GDSettingsDialog:clicked(name)
        return not ((#name == 0)) and (string.lower(self.clicked_f_pGDSettingsDialog) == string.lower(name))
end


function GDSettingsDialog:count()
        if self.pause_pGDSettingsDialog then
            return (self.buttons_pGDSettingsDialog.n or #self.buttons_pGDSettingsDialog)
        end
        if self.categories_pGDSettingsDialog:isEmpty() then
            return 0
        end
        local count = 0
        local category = self.categories_pGDSettingsDialog:get(self.page_f_pGDSettingsDialog)
        for java_i_N73949, row in require("allbinary_java").each(self.rows_pGDSettingsDialog) do
            if (row.category == category) then
                count = (((count + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
        end
        return count
end


function GDSettingsDialog:row(index)
        local category = self.categories_pGDSettingsDialog:get(self.page_f_pGDSettingsDialog)
        local current = 0
        for java_i_N74196, row in require("allbinary_java").each(self.rows_pGDSettingsDialog) do
            if (row.category == category) and rawequal((function() local java_v = current current = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)(), index) then
                return row
            end
        end
        error(require("java.lang.IndexOutOfBoundsException").new("Settings row " .. require("allbinary_java").to_string(index)), 0)
end


function GDSettingsDialog:capacity()
        if self.pause_pGDSettingsDialog then
            return (self.buttons_pGDSettingsDialog.n or #self.buttons_pGDSettingsDialog)
        end
        return math.max(1, java_idiv(((((self.bounds_pGDSettingsDialog[23] + self.bounds_pGDSettingsDialog[3]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), ((((self.bounds_pGDSettingsDialog[7] + self.bounds_pGDSettingsDialog[3]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))))
end


function GDSettingsDialog:top(index)
        return (((self.bounds_pGDSettingsDialog[5] + (index - self.first_pGDSettingsDialog) * (self.bounds_pGDSettingsDialog[7] + self.bounds_pGDSettingsDialog[3])) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDSettingsDialog.contains(bounds, offset, x, y)
        return x >= bounds[offset + 1] and y >= bounds[offset + 1 + 1] and x < (((bounds[offset + 1] + bounds[offset + 2 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) and y < (((bounds[offset + 1 + 1] + bounds[offset + 3 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


-- throws Exception
function GDSettingsDialog:adjust(state, item, desired)
        desired = desired + 0.0
        local previous = item.value
        item:assign(desired)
        if not rawequal(previous, item.value) then
            self.changed_f_pGDSettingsDialog = state:frameIndex()
            state.dialogs:write(state, self, item)
        end
end


function GDSettingsDialog:select(state, index)
        if not rawequal(self.selection_pGDSettingsDialog, index) then
            self.moved_f_pGDSettingsDialog = state:frameIndex()
        end
        self.selection_pGDSettingsDialog = index
        self.first_pGDSettingsDialog = math.max(0, math.min(self.first_pGDSettingsDialog, index))
        if index >= (((self.first_pGDSettingsDialog + self:capacity()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) then
            self.first_pGDSettingsDialog = (((index - self:capacity() + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        end
end


-- throws Exception
function GDSettingsDialog:input(state, layer)
        local frame = state:frameIndex()
        if rawequal(self.lastInput_pGDSettingsDialog, frame) then
            return
        end
        self.lastInput_pGDSettingsDialog = frame
        self.clicked_f_pGDSettingsDialog = ""
        if not (layer:isVisible()) then
            return
        end
        local px = state:dialogCoordinate(layer, true)
        local py = state:dialogCoordinate(layer, false)
        if (self.closeOnEscape_pGDSettingsDialog and state:justPressed("Escape")) or (not (self.pause_pGDSettingsDialog) and GDSettingsDialog.contains(self.bounds_pGDSettingsDialog, 11, px, py)) then
            self:close(state, layer)
            return
        end
        if not (self.pause_pGDSettingsDialog) then
            if GDSettingsDialog.contains(self.bounds_pGDSettingsDialog, 15, px, py) then
                for java_i_N76347, row in require("allbinary_java").each(self.rows_pGDSettingsDialog) do
                    self:adjust(state, row.item, row.item.initial)
                end
                return
            end
            if self.categories_pGDSettingsDialog:size() > 1 and py >= self.bounds_pGDSettingsDialog[9] and py < (((self.bounds_pGDSettingsDialog[9] + self.bounds_pGDSettingsDialog[11]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) and px >= self.bounds_pGDSettingsDialog[8] then
                local requested = java_idiv(((((px - self.bounds_pGDSettingsDialog[8]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), ((((self.bounds_pGDSettingsDialog[10] + self.bounds_pGDSettingsDialog[3]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
                if requested < self.categories_pGDSettingsDialog:size() and not rawequal(requested, self.page_f_pGDSettingsDialog) then
                    self.page_f_pGDSettingsDialog = requested
                    self.first_pGDSettingsDialog = 0
                    self.selection_pGDSettingsDialog = 0
                    self.moved_f_pGDSettingsDialog = frame
                end
                return
            end
        end
        local count = self:count()
        if rawequal(count, 0) then
            return
        end
        if state:justPressed("Up") or state:justPressed("w") then
            self:select(state, java_irem(((((self.selection_pGDSettingsDialog + count - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), count))
        end
        if state:justPressed("Down") or state:justPressed("s") then
            self:select(state, java_irem(((((self.selection_pGDSettingsDialog + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), count))
        end
        local left = self.bounds_pGDSettingsDialog[4]
        local width = self.bounds_pGDSettingsDialog[6]
        local hit = false
        if px >= left and px < (((left + width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) then
            for i = self.first_pGDSettingsDialog, math.min(count, (((self.first_pGDSettingsDialog + self:capacity()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) - 1 do
                if py >= self:top(i) and py < (((self:top(i) + self.bounds_pGDSettingsDialog[7]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) then
                    self:select(state, i)
                    hit = true
                    break
                end
            end
        end
        local confirm = state:justPressed("Return") or state:justPressed("Space")
        if self.pause_pGDSettingsDialog then
            if hit or confirm then
                self.clicked_f_pGDSettingsDialog = self.buttons_pGDSettingsDialog[self.selection_pGDSettingsDialog + 1]
                self:close(state, layer)
            end
            return
        end
        local previous = state:justPressed("Left") or state:justPressed("a")
        local next = state:justPressed("Right") or state:justPressed("d")
        if not (hit) and not (previous) and not (next) and not (confirm) then
            return
        end
        local item = self:row(self.selection_pGDSettingsDialog).item
        if rawequal(item.kind, GDSettingsDialog.TOGGLE) then
            self:adjust(state, item, (function() if item.value >= 0.5 then return 0 else return 1 end end)())
        elseif rawequal(item.kind, GDSettingsDialog.CHOICE) then
            local step = (function() if previous or hit and px < (((left + java_idiv((((width * 3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 5)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) then return -(1) else return 1 end end)()
            local size = (item.choices.n or #item.choices)
            if size > 0 then
                self:adjust(state, item, java_irem(((((java_int(item.value) + size + step) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), size))
            end
        elseif hit then
            local sliderLeft = (((left + java_idiv(width, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local fraction = (((((px - sliderLeft) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0) / (math.max(1, java_idiv(width, 2) - 100) + 0.0)
            self:adjust(state, item, item.low + (item.high - item.low) * java_fmax(0, java_fmin(1, fraction)))
        elseif not (confirm) then
            self:adjust(state, item, item.value + ((function() if previous then return -(item.step) else return item.step end end)()))
        end
end


function GDSettingsDialog.box(g, left, top, w, h, color)
        if w <= 0 or h <= 0 then
            return
        end
        g:setColor((0xff000000 - 0x100000000) | color)
        if w < 12 or h < 12 then
            g:fillRect(left, top, w, h)
            return
        end
        g:fillRect(left, (((top + 4) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), w, (((h - 8) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        g:fillRect((((left + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((w - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 2)
        g:fillRect((((left + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + h - 4) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((w - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 2)
        g:fillRect((((left + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((w - 4) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 1)
        g:fillRect((((left + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + h - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((w - 4) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 1)
        g:fillRect((((left + 4) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), top, (((w - 8) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 1)
        g:fillRect((((left + 4) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + h - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((w - 8) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 1)
end


function GDSettingsDialog.text(g, label, left, middle, color)
        g:setColor((0xff000000 - 0x100000000) | color)
        g:drawString(label, left, (((middle - java_idiv(g:getFont():getHeight(), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), Graphics.TOP | Graphics.LEFT)
end


function GDSettingsDialog.center(g, label, x, middle)
        GDSettingsDialog.text(g, label, (((x - java_idiv(g:getFont():stringWidth(label), 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), middle, 0xffffff)
end


function GDSettingsDialog:paint(graphics, x, y)
        local original = graphics:getFont()
        local color = graphics:getColor()
        local width = self.bounds_pGDSettingsDialog[1]
        local height = self.bounds_pGDSettingsDialog[2]
        local accent = (function() if self.pause_pGDSettingsDialog then return 0x9959ba else return 0x316eaf end end)()
        local try_ok, try_error, try_value = pcall(function()
            GDSettingsDialog.box(graphics, (((x + 16) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + 16) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((width - 32) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((height - 32) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0x172640)
            graphics:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 30))
            GDSettingsDialog.center(graphics, self.title_pGDSettingsDialog, (((x + java_idiv(width, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + 58) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            graphics:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22))
            if not (self.pause_pGDSettingsDialog) then
                GDSettingsDialog.box(graphics, (((x + self.bounds_pGDSettingsDialog[12]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + self.bounds_pGDSettingsDialog[13]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.bounds_pGDSettingsDialog[14], self.bounds_pGDSettingsDialog[15], 0x953a64)
                GDSettingsDialog.center(graphics, "X", (((x + self.bounds_pGDSettingsDialog[12] + java_idiv(self.bounds_pGDSettingsDialog[14], 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + self.bounds_pGDSettingsDialog[13] + java_idiv(self.bounds_pGDSettingsDialog[15], 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                if self.categories_pGDSettingsDialog:size() > 1 then
                    for i = 0, self.categories_pGDSettingsDialog:size() - 1 do
                        local left = (((x + self.bounds_pGDSettingsDialog[8] + i * (self.bounds_pGDSettingsDialog[10] + self.bounds_pGDSettingsDialog[3])) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                        GDSettingsDialog.box(graphics, left, (((y + self.bounds_pGDSettingsDialog[9]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.bounds_pGDSettingsDialog[10], self.bounds_pGDSettingsDialog[11], (function() if rawequal(i, self.page_f_pGDSettingsDialog) then return accent else return 0x324763 end end)())
                        GDSettingsDialog.center(graphics, self.categories_pGDSettingsDialog:get(i), (((left + java_idiv(self.bounds_pGDSettingsDialog[10], 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + self.bounds_pGDSettingsDialog[9] + java_idiv(self.bounds_pGDSettingsDialog[11], 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                    end
                end
                GDSettingsDialog.box(graphics, (((x + self.bounds_pGDSettingsDialog[16]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + self.bounds_pGDSettingsDialog[17]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.bounds_pGDSettingsDialog[18], self.bounds_pGDSettingsDialog[19], 0x804666)
                GDSettingsDialog.center(graphics, self.resetLabel_pGDSettingsDialog, (((x + self.bounds_pGDSettingsDialog[16] + java_idiv(self.bounds_pGDSettingsDialog[18], 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + self.bounds_pGDSettingsDialog[17] + java_idiv(self.bounds_pGDSettingsDialog[19], 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                if self:count() > 0 and not ((#self:row(self.selection_pGDSettingsDialog).description == 0)) and width > 700 then
                    graphics:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, 18))
                    GDSettingsDialog.text(graphics, self:row(self.selection_pGDSettingsDialog).description, (((x + self.bounds_pGDSettingsDialog[16] + self.bounds_pGDSettingsDialog[18] + 14) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + self.bounds_pGDSettingsDialog[17] + java_idiv(self.bounds_pGDSettingsDialog[19], 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0xbbcde4)
                    graphics:setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, 22))
                end
            end
            local left = (((x + self.bounds_pGDSettingsDialog[4]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local w = self.bounds_pGDSettingsDialog[6]
            local h = self.bounds_pGDSettingsDialog[7]
            for i = self.first_pGDSettingsDialog, math.min(self:count(), (((self.first_pGDSettingsDialog + self:capacity()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) - 1 do
                local top = (((y + self:top(i)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                local middle = (((top + java_idiv(h, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                GDSettingsDialog.box(graphics, left, top, w, h, (function() if rawequal(i, self.selection_pGDSettingsDialog) then return accent else return 0x2a415e end end)())
                if self.pause_pGDSettingsDialog then
                    GDSettingsDialog.center(graphics, self.buttons_pGDSettingsDialog[i + 1], (((left + java_idiv(w, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), middle)
                else
                    local row = self:row(i)
                    local item = row.item
                    GDSettingsDialog.text(graphics, row.caption, (((left + 16) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), middle, 0xffffff)
                    if rawequal(item.kind, GDSettingsDialog.SLIDER) then
                        local track = (((left + java_idiv(w, 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                        local range = java_idiv(w, 2) - 100
                        local fill = (((java_round_l((range + 0.0) * (item.value - item.low) / java_fmax(0.000001, item.high - item.low))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                        GDSettingsDialog.box(graphics, track, (((middle - 4) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), range, 8, 0x101c2b)
                        if fill > 0 then
                            GDSettingsDialog.box(graphics, track, (((middle - 4) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), fill, 8, 0x88d9ed)
                        end
                        graphics:setColor((0xffffffff - 0x100000000))
                        graphics:fillArc((((track + fill - 8) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((middle - 8) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 16, 16, 0, 360)
                        GDSettingsDialog.center(graphics, item:label(), (((left + w - 51) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), middle)
                    elseif rawequal(item.kind, GDSettingsDialog.TOGGLE) then
                        GDSettingsDialog.box(graphics, (((left + w - 108) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + 14) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 90, (((h - 28) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (function() if item.value >= 0.5 then return 0x267958 else return 0x536079 end end)())
                        GDSettingsDialog.center(graphics, item:label(), (((left + w - 63) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), middle)
                    else
                        GDSettingsDialog.center(graphics, "<  " .. require("allbinary_java").to_string(item:label()) .. "  >", (((left + java_idiv((((3 * w) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 4)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), middle)
                    end
                end
            end
        end)
        do -- finally
            graphics:setFont(original)
            graphics:setColor(color)
        end
        if not try_ok then error(try_error, 0) end
end

GDSettingsDialog.EMPTY = GDSettingsDialog.new(false, false, false, false, "", "", "", java_typed_array("I", java_new_array(0, 0)), java_new_array(nil, 0))
GDSettingsDialog.SLIDER = 0
GDSettingsDialog.TOGGLE = 1
GDSettingsDialog.CHOICE = 2

return GDSettingsDialog

