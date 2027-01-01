-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDPhysicsContacts = {}
package.loaded["org.allbinary.game.canvas.GDPhysicsContacts"] = GDPhysicsContacts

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

local IdentityHashMap = java_lazy("java.util.IdentityHashMap")
local Body = java_lazy("org.jbox2d.dynamics.Body")
local ContactEdge = java_lazy("org.jbox2d.dynamics.contacts.ContactEdge")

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

-- Preserve contacts that begin and end between two GDevelop event passes. 
-- class table GDPhysicsContacts is declared before the requires
GDPhysicsContacts.__index = GDPhysicsContacts
GDPhysicsContacts.className = "GDPhysicsContacts"
GDPhysicsContacts.javaClassName = "org.allbinary.game.canvas.GDPhysicsContacts"

function GDPhysicsContacts:_init_fields()
    self.previous_pGDPhysicsContacts = IdentityHashMap.new()
    self.current_pGDPhysicsContacts = IdentityHashMap.new()
end

function GDPhysicsContacts._jinit(self)
    GDPhysicsContacts._init_fields(self)
    return self
end

function GDPhysicsContacts.new()
    return GDPhysicsContacts._jinit(setmetatable({}, GDPhysicsContacts))
end


function GDPhysicsContacts:begin(body)
        self.previous_pGDPhysicsContacts:clear()
        do
            local edge = body:getContactList()
            while not rawequal(edge, nil) do
            if edge.contact:isTouching() then
                self.previous_pGDPhysicsContacts:put(edge.other, true)
            end
            edge = edge.next_f
            end
        end
        self.current_pGDPhysicsContacts:clear()
end


function GDPhysicsContacts:sample(body)
        do
            local edge = body:getContactList()
            while not rawequal(edge, nil) do
            if edge.contact:isTouching() then
                self.current_pGDPhysicsContacts:put(edge.other, true)
            end
            edge = edge.next_f
            end
        end
end


function GDPhysicsContacts:touching(other, started)
        return self.current_pGDPhysicsContacts:containsKey(other) and (not (started) or not (self.previous_pGDPhysicsContacts:containsKey(other)))
end

return GDPhysicsContacts

