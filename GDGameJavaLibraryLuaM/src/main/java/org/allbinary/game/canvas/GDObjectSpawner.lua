-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDObjectSpawner = {}
package.loaded["org.allbinary.game.canvas.GDObjectSpawner"] = GDObjectSpawner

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
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDExtensionObjectList = java_lazy("org.allbinary.game.canvas.GDExtensionObjectList")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")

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

-- Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. 
-- class table GDObjectSpawner is declared before the requires
GDObjectSpawner.__index = GDObjectSpawner
GDObjectSpawner.className = "GDObjectSpawner"
GDObjectSpawner.javaClassName = "org.allbinary.game.canvas.GDObjectSpawner"

function GDObjectSpawner:_init_fields()
    self.children_pGDObjectSpawner = ArrayList.new()
    if self.maximum_pGDObjectSpawner == nil then self.maximum_pGDObjectSpawner = 0 end
    if self.offsetX_pGDObjectSpawner == nil then self.offsetX_pGDObjectSpawner = 0 end
    if self.offsetY_pGDObjectSpawner == nil then self.offsetY_pGDObjectSpawner = 0 end
    if self.last_pGDObjectSpawner == nil then self.last_pGDObjectSpawner = 0 end
    if self.full_pGDObjectSpawner == nil then self.full_pGDObjectSpawner = false end
    if self.unlimited_pGDObjectSpawner == nil then self.unlimited_pGDObjectSpawner = false end
    if self.capacity_f == nil then self.capacity_f = 0 end
    if self.period_f == nil then self.period_f = 0.0 end
    if self.spawned == nil then self.spawned = false end
end

function GDObjectSpawner._jinit(self)
    GDObjectSpawner._init_fields(self)
    return self
end

function GDObjectSpawner.new()
    return GDObjectSpawner._jinit(setmetatable({}, GDObjectSpawner))
end


function GDObjectSpawner:configure(period, capacity, maximum, offsetX, offsetY, unlimited)
        period = period + 0.0
        self.period_f = period
        self.capacity_f = capacity
        self.maximum_pGDObjectSpawner = maximum
        self.offsetX_pGDObjectSpawner = offsetX
        self.offsetY_pGDObjectSpawner = offsetY
        self.unlimited_pGDObjectSpawner = unlimited
end


function GDObjectSpawner:capacity()
        return self.capacity_f
end


function GDObjectSpawner:period()
        return self.period_f
end


function GDObjectSpawner:active()
        return self.children_pGDObjectSpawner:size()
end


-- throws Exception
function GDObjectSpawner:spawn(state, owner, target)
        self.spawned = false
        local now = state:sceneTime()
        for i = self.children_pGDObjectSpawner:size() - 1, 0, -1 do
            local child = self.children_pGDObjectSpawner:get(i)
            if child:isDestroyed() or not (target.instances:contains(child)) then
                self.children_pGDObjectSpawner:remove(i)
            end
        end
        if self.maximum_pGDObjectSpawner > 0 and self.children_pGDObjectSpawner:size() >= self.maximum_pGDObjectSpawner then
            self.full_pGDObjectSpawner = true
            return
        end
        if self.full_pGDObjectSpawner or now < self.last_pGDObjectSpawner then
            self.last_pGDObjectSpawner = now
            self.full_pGDObjectSpawner = false
        end
        if (not (self.unlimited_pGDObjectSpawner) and self.capacity_f <= 0) or (now - self.last_pGDObjectSpawner + 0.0) <= 1000.0 * self.period_f then
            return
        end
        local child = target:create(state, (((owner.gdObject:BoundingBoxCenterX() + self.offsetX_pGDObjectSpawner) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((owner.gdObject:BoundingBoxCenterY() + self.offsetY_pGDObjectSpawner) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), owner.gdObject.gdLayerName)
        child.linkedGDGameLayerList:add(owner)
        owner.linkedGDGameLayerList:add(child)
        self.children_pGDObjectSpawner:add(child)
        if not (self.unlimited_pGDObjectSpawner) then
            self.capacity_f = (((self.capacity_f - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        end
        self.last_pGDObjectSpawner = now
        self.spawned = true
end

return GDObjectSpawner

