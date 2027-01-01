-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDLevelSelector = {}
package.loaded["org.allbinary.game.layer.GDLevelSelector"] = GDLevelSelector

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

local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local Image = java_lazy("javax.microedition.lcdui.Image")
local GDWorldImage = java_lazy("org.allbinary.game.layer.GDWorldImage")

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

-- Grid and map buttons use the authored tile order, including snake layouts. 
-- class table GDLevelSelector is declared before the requires
GDLevelSelector.__index = GDLevelSelector
GDLevelSelector.className = "GDLevelSelector"
GDLevelSelector.javaClassName = "org.allbinary.game.layer.GDLevelSelector"

function GDLevelSelector:_init_fields()
    if self.positions_pGDLevelSelector == nil then self.positions_pGDLevelSelector = nil end
    if self.total_pGDLevelSelector == nil then self.total_pGDLevelSelector = 0 end
    if self.slots_pGDLevelSelector == nil then self.slots_pGDLevelSelector = 0 end
    if self.atlas_pGDLevelSelector == nil then self.atlas_pGDLevelSelector = nil end
    if self.showStars_pGDLevelSelector == nil then self.showStars_pGDLevelSelector = false end
    self.stars_pGDLevelSelector = java_new_array(nil, 0)
    if self.unlocked == nil then self.unlocked = 0 end
    if self.chosen == nil then self.chosen = 0 end
    if self.page == nil then self.page = 0 end
end

function GDLevelSelector._jinit(self, ...)
    local count = select("#", ...)
    if count == 0 then return GDLevelSelector._new0(self, ...)
    elseif count == 5 then return GDLevelSelector._new5(self, ...)
    end
    error("No constructor of GDLevelSelector takes " .. count .. " arguments")
end

function GDLevelSelector.new(...)
    local self = setmetatable({}, GDLevelSelector)
    GDLevelSelector._jinit(self, ...)
    return self
end


function GDLevelSelector._new0(self)
    GDLevelSelector._init_fields(self)
        self.positions_pGDLevelSelector = java_typed_array("I", java_new_array(0, 0))
        self.total_pGDLevelSelector = 0
        self.slots_pGDLevelSelector = 0
        self.atlas_pGDLevelSelector = java_new_array(nil, 0)
        self.showStars_pGDLevelSelector = false
    return self
end


function GDLevelSelector._new5(self, resource, count, available, showStars, positions)
    GDLevelSelector._init_fields(self)
        self.positions_pGDLevelSelector = positions
        self.total_pGDLevelSelector = count
        self.unlocked = available
        self.slots_pGDLevelSelector = java_idiv((positions.n or #positions), 2) - 3
        self.showStars_pGDLevelSelector = showStars
        self.atlas_pGDLevelSelector = {GDWorldImage.load(resource)}
    return self
end


function GDLevelSelector:setStars(values)
        self.stars_pGDLevelSelector = values
end


function GDLevelSelector:goToLevel(level)
        if self.slots_pGDLevelSelector > 0 then
            self.page = java_idiv(math.max(0, (((math.min(level, self.total_pGDLevelSelector) - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), self.slots_pGDLevelSelector)
        end
end


function GDLevelSelector:click(x, y)
        for i = 0, (((self.slots_pGDLevelSelector + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) - 1 do
            do
            local dx = (((x - self.positions_pGDLevelSelector[i * 2 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local dy = (((y - self.positions_pGDLevelSelector[i * 2 + 1 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local size = (function() if i < self.slots_pGDLevelSelector then return 96 else return 64 end end)()
            if dx < 0 or dy < 0 or dx >= size or dy >= size then
                goto continue_N66820
            end
            if rawequal(i, self.slots_pGDLevelSelector) then
                self.page = math.max(0, (((self.page - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            elseif i > self.slots_pGDLevelSelector then
                if ((((self.page + 1) * self.slots_pGDLevelSelector) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) < self.total_pGDLevelSelector then
                    self.page = (((self.page + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                end
            else
                local level = (((self.page * self.slots_pGDLevelSelector + i + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                if level <= self.unlocked and level <= self.total_pGDLevelSelector then
                    self.chosen = level
                end
            end
            return
            end
            ::continue_N66820::
        end
end


function GDLevelSelector:region(graphics, index, width, height, x, y)
        graphics:drawRegion(self.atlas_pGDLevelSelector[1], java_fmod(index, 10) * 96, (((java_idiv(index, 10) * 96) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), width, height, 0, x, y, Graphics.TOP | Graphics.LEFT)
end


function GDLevelSelector:paint(graphics, x, y)
        for i = 0, self.slots_pGDLevelSelector - 1 do
            local level = (((self.page * self.slots_pGDLevelSelector + i + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            if level > self.total_pGDLevelSelector then
                break
            end
            local left = (((x + self.positions_pGDLevelSelector[2 * i + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local top = (((y + self.positions_pGDLevelSelector[2 * i + 1 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            self:region(graphics, (function() if level <= self.unlocked then return level else return 0 end end)(), 96, 96, left, top)
            if self.showStars_pGDLevelSelector then
                local score = (function() if level <= (self.stars_pGDLevelSelector.n or #self.stars_pGDLevelSelector) and (type(self.stars_pGDLevelSelector[level - 1 + 1]) == "number") then return require("allbinary_java").number_value((self.stars_pGDLevelSelector[level - 1 + 1]), "intValue") else return 0 end end)()
                self:region(graphics, (((self.total_pGDLevelSelector + 1 + math.max(0, math.min(3, score))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 91, 35, (((left + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + 98) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            end
        end
        if self.total_pGDLevelSelector > self.slots_pGDLevelSelector then
            self:region(graphics, (((self.total_pGDLevelSelector + 7 + self.page) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 96, 40, (((x + self.positions_pGDLevelSelector[(self.positions_pGDLevelSelector.n or #self.positions_pGDLevelSelector) - 2 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + self.positions_pGDLevelSelector[(self.positions_pGDLevelSelector.n or #self.positions_pGDLevelSelector) - 1 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            for i = 0, 2 - 1 do
                local offset = (((2 * (self.slots_pGDLevelSelector + i)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                self:region(graphics, (((self.total_pGDLevelSelector + 5 + i) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 64, 64, (((x + self.positions_pGDLevelSelector[offset + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + self.positions_pGDLevelSelector[offset + 1 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            end
        end
end

GDLevelSelector.NONE = GDLevelSelector.new()

return GDLevelSelector

