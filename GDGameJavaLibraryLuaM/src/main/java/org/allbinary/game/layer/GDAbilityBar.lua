-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDAbilityBar = {}
package.loaded["org.allbinary.game.layer.GDAbilityBar"] = GDAbilityBar

local Slot = {}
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
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local Image = java_lazy("javax.microedition.lcdui.Image")
local GDWorldImage = java_lazy("org.allbinary.game.layer.GDWorldImage")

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

-- Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. 
-- class table GDAbilityBar is declared before the requires
GDAbilityBar.__index = GDAbilityBar
GDAbilityBar.className = "GDAbilityBar"
GDAbilityBar.javaClassName = "org.allbinary.game.layer.GDAbilityBar"
-- class table Slot is declared before the requires
    Slot.__index = Slot
    Slot.className = "Slot"
    Slot.javaClassName = "org.allbinary.game.layer.GDAbilityBar$Slot"
    GDAbilityBar.Slot = Slot

    function Slot:_init_fields()
        self.id = ""
        self.name_f = ""
        self.key_f = ""
        if self.icon == nil then self.icon = 0 end
        if self.interval == nil then self.interval = 0 end
        if self.deadline == nil then self.deadline = 0 end
        if self.maximum == nil then self.maximum = 0 end
        if self.charges_f == nil then self.charges_f = 0 end
        if self.locked_f == nil then self.locked_f = false end
        if self.highlighted == nil then self.highlighted = false end
        if self.triggered_f == nil then self.triggered_f = false end
        if self.held == nil then self.held = false end
    end

    function Slot._jinit(self)
        Slot._init_fields(self)
        return self
    end

    function Slot.new()
        return Slot._jinit(setmetatable({}, Slot))
    end
    

    function Slot:reset()
            self.deadline = 0
            self.charges_f = self.maximum
    end
    

    function Slot:advance(now)
            self.triggered_f = false
            if rawequal(self.deadline, 0) or self.deadline > now then
                return
            end
            if self.maximum > 0 and self.charges_f < self.maximum then
                self.charges_f = (((self.charges_f + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
            self.deadline = (function() if self.charges_f < self.maximum then return now + self.interval else return 0 end end)()
    end
    

    function Slot:trigger(now)
            if self.locked_f or self.triggered_f or ((function() if rawequal(self.maximum, 0) then return self.deadline > now else return rawequal(self.charges_f, 0) end end)()) then
                return
            end
            if self.maximum > 0 then
                self.charges_f = (((self.charges_f - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
            if self.interval > 0 and rawequal(self.deadline, 0) then
                self.deadline = now + self.interval
            end
            self.triggered_f = true
    end


function GDAbilityBar:_init_fields()
    self.slots_pGDAbilityBar = ArrayList.new()
    self.icons_pGDAbilityBar = ArrayList.new()
    if self.startX_pGDAbilityBar == nil then self.startX_pGDAbilityBar = 0 end
    if self.startY_pGDAbilityBar == nil then self.startY_pGDAbilityBar = 0 end
    if self.stepX_pGDAbilityBar == nil then self.stepX_pGDAbilityBar = 0 end
    if self.stepY_pGDAbilityBar == nil then self.stepY_pGDAbilityBar = 0 end
    if self.size_f_pGDAbilityBar == nil then self.size_f_pGDAbilityBar = 0 end
    if self.width_pGDAbilityBar == nil then self.width_pGDAbilityBar = 0 end
    if self.height_pGDAbilityBar == nil then self.height_pGDAbilityBar = 0 end
    if self.stride_pGDAbilityBar == nil then self.stride_pGDAbilityBar = 0 end
    self.pixels_pGDAbilityBar = java_typed_array("I", java_new_array(0, 0))
    if self.useKeys_pGDAbilityBar == nil then self.useKeys_pGDAbilityBar = false end
    if self.time_pGDAbilityBar == nil then self.time_pGDAbilityBar = 0 end
end

function GDAbilityBar._jinit(self, ...)
    local count = select("#", ...)
    if count == 0 then return GDAbilityBar._new0(self, ...)
    elseif count == 10 then return GDAbilityBar._new10(self, ...)
    end
    error("No constructor of GDAbilityBar takes " .. count .. " arguments")
end

function GDAbilityBar.new(...)
    local self = setmetatable({}, GDAbilityBar)
    GDAbilityBar._jinit(self, ...)
    return self
end


function GDAbilityBar._new0(self)
    GDAbilityBar._init_fields(self)
    return self
end


function GDAbilityBar._new10(self, atlas, names, width, height, x, y, size, spacing, vertical, keys)
    GDAbilityBar._init_fields(self)
        self.width_pGDAbilityBar = width
        self.height_pGDAbilityBar = height
        self.startX_pGDAbilityBar = x
        self.startY_pGDAbilityBar = y
        self.size_f_pGDAbilityBar = size
        self.stepX_pGDAbilityBar = (function() if vertical then return 0 else return (((size + spacing) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
        self.stepY_pGDAbilityBar = (function() if vertical then return (((size + spacing) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return 0 end end)()
        self.useKeys_pGDAbilityBar = keys
        for java_i_N67415, icon in require("allbinary_java").each(names:split(",")) do
            self.icons_pGDAbilityBar:add(icon)
        end
        local image = GDWorldImage.load(atlas)
        self.stride_pGDAbilityBar = image:getWidth()
        self.pixels_pGDAbilityBar = java_typed_array("I", java_new_array(0, (((self.stride_pGDAbilityBar * image:getHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
        image:getRGB(self.pixels_pGDAbilityBar, 0, self.stride_pGDAbilityBar, 0, 0, self.stride_pGDAbilityBar, image:getHeight())
    return self
end


function GDAbilityBar:slot(id)
        for java_i_N68005, slot in require("allbinary_java").each(self.slots_pGDAbilityBar) do
            if (slot.id == id) then
                return slot
            end
        end
        error(require("java.lang.IllegalArgumentException").new("Unknown ability " .. require("allbinary_java").to_string(id)), 0)
end


function GDAbilityBar:add(id, name, icon, key, seconds, maximum)
        seconds = seconds + 0.0
        if rawequal(self, GDAbilityBar.EMPTY) then
            error(require("java.lang.IllegalStateException").new("Uninitialized ability bar"), 0)
        end
        local found = false
        for java_i_N68293, existing in require("allbinary_java").each(self.slots_pGDAbilityBar) do
            if (existing.id == id) then
                found = true
                break
            end
        end
        local slot = (function() if found then return self:slot(id) else return Slot.new() end end)()
        slot.id = id
        slot.name_f = name
        slot.key_f = key
        slot.icon = self.icons_pGDAbilityBar:indexOf(icon)
        if slot.icon < 0 then
            error(require("java.lang.IllegalArgumentException").new("Missing ability icon " .. require("allbinary_java").to_string(icon)), 0)
        end
        slot.interval = math.max(0, java_round_l(seconds * 1000.0))
        slot.maximum = math.max(0, maximum)
        slot:reset()
        if not (found) then
            self.slots_pGDAbilityBar:add(slot)
        end
end


function GDAbilityBar:reset()
        for java_i_N69103, item in require("allbinary_java").each(self.slots_pGDAbilityBar) do
            item:reset()
        end
end


function GDAbilityBar:lock(id, locked)
        do local java_o = self:slot(id) java_o.locked_f = locked end
end


function GDAbilityBar:highlight(id, active)
        do local java_o = self:slot(id) java_o.highlighted = active end
end


function GDAbilityBar:triggered(id)
        return self:slot(id).triggered_f
end


function GDAbilityBar:locked(id)
        return self:slot(id).locked_f
end


function GDAbilityBar:charges(id)
        return self:slot(id).charges_f
end


function GDAbilityBar:count()
        return self.slots_pGDAbilityBar:size()
end


function GDAbilityBar:key(index)
        return self.slots_pGDAbilityBar:get(index).key_f
end


function GDAbilityBar:keys()
        return self.useKeys_pGDAbilityBar
end


function GDAbilityBar:remaining(id)
        return math.max(0, self:slot(id).deadline - self.time_pGDAbilityBar)
end


function GDAbilityBar:begin(now)
        self.time_pGDAbilityBar = now
        for java_i_N70038, item in require("allbinary_java").each(self.slots_pGDAbilityBar) do
            item:advance(now)
        end
end


function GDAbilityBar:input(index, held, pressed)
        local slot = self.slots_pGDAbilityBar:get(index)
        if pressed or (held and not (slot.held)) then
            slot:trigger(self.time_pGDAbilityBar)
        end
        slot.held = held
end


function GDAbilityBar:at(x, y)
        for index = 0, self.slots_pGDAbilityBar:size() - 1 do
            local dx = (((x - self.startX_pGDAbilityBar - index * self.stepX_pGDAbilityBar) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local dy = (((y - self.startY_pGDAbilityBar - index * self.stepY_pGDAbilityBar) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            if dx >= 0 and dx < self.size_f_pGDAbilityBar and dy >= 0 and dy < self.size_f_pGDAbilityBar then
                return index
            end
        end
        return -(1)
end


function GDAbilityBar:click(x1, y1, x2, y2)
        local index = self:at(x1, y1)
        if index >= 0 and rawequal(index, self:at(x2, y2)) then
            self.slots_pGDAbilityBar:get(index):trigger(self.time_pGDAbilityBar)
        end
end


function GDAbilityBar:draw(graphics, index, x, y, rows)
        local start = (((self.size_f_pGDAbilityBar - rows) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if rows > 0 then
            local offset = ((((self.height_pGDAbilityBar + java_idiv(index, 4) * self.size_f_pGDAbilityBar + start) * self.stride_pGDAbilityBar + java_fmod(index, 4) * self.size_f_pGDAbilityBar) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            graphics:drawRGB(self.pixels_pGDAbilityBar, offset, self.stride_pGDAbilityBar, x, (((y + start) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.size_f_pGDAbilityBar, rows, true)
        end
end


function GDAbilityBar:label(graphics, value, kind, x, y)
        local first = (((self.height_pGDAbilityBar + self.size_f_pGDAbilityBar * (java_idiv(((((self.icons_pGDAbilityBar:size() + 6) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 4))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        for i = 0, #value - 1 do
            do
            local glyph = ((string.find(("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ"), string.upper(string.sub(value, (i) + 1, (i) + 1)), 1, true) or 0) - 1)
            if glyph < 0 then
                goto continue_N71779
            end
            local offset = ((((first + (kind + java_idiv(glyph, 10)) * 30) * self.stride_pGDAbilityBar + java_fmod(glyph, 10) * 28) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            graphics:drawRGB(self.pixels_pGDAbilityBar, offset, self.stride_pGDAbilityBar, (((x + i * 16) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), y, 28, 30, true)
            end
            ::continue_N71779::
        end
end


function GDAbilityBar:paint(graphics, x, y)
        graphics:drawRGB(self.pixels_pGDAbilityBar, 0, self.stride_pGDAbilityBar, x, y, self.width_pGDAbilityBar, self.height_pGDAbilityBar, true)
        for index = 0, self.slots_pGDAbilityBar:size() - 1 do
            local slot = self.slots_pGDAbilityBar:get(index)
            local left = (((x + self.startX_pGDAbilityBar + index * self.stepX_pGDAbilityBar) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local top = (((y + self.startY_pGDAbilityBar + index * self.stepY_pGDAbilityBar) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            self:draw(graphics, slot.icon, left, top, self.size_f_pGDAbilityBar)
            if slot.highlighted then
                self:draw(graphics, (((self.icons_pGDAbilityBar:size() + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), left, top, self.size_f_pGDAbilityBar)
            end
            if slot.locked_f then
                self:draw(graphics, self.icons_pGDAbilityBar:size(), left, top, self.size_f_pGDAbilityBar)
            end
            local remaining = math.max(0, slot.deadline - self.time_pGDAbilityBar)
            if remaining > 0 and slot.interval > 0 then
                self:draw(graphics, (((self.icons_pGDAbilityBar:size() + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), left, top, (((math.min(self.size_f_pGDAbilityBar, java_ldiv(remaining * self.size_f_pGDAbilityBar, slot.interval))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                self:label(graphics, require("java.lang.Long").toString(java_ldiv((remaining + 999), 1000)), 5, (((left + java_idiv(self.size_f_pGDAbilityBar, 2) - 14) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + java_idiv(self.size_f_pGDAbilityBar, 2) - 12) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            end
            if self.useKeys_pGDAbilityBar then
                self:label(graphics, slot.key_f, 0, left, (((top - 3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            end
            if slot.maximum > 0 then
                self:label(graphics, require("java.lang.Integer").toString(slot.charges_f), 4, (((left + self.size_f_pGDAbilityBar - 29) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + self.size_f_pGDAbilityBar - 31) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            end
        end
end

GDAbilityBar.EMPTY = GDAbilityBar.new()

return GDAbilityBar

