-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDRelativePointer = {}
package.loaded["org.allbinary.game.canvas.GDRelativePointer"] = GDRelativePointer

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

local GPoint = java_lazy("org.allbinary.graphics.GPoint")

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

-- Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. 
-- class table GDRelativePointer is declared before the requires
GDRelativePointer.__index = GDRelativePointer
GDRelativePointer.className = "GDRelativePointer"
GDRelativePointer.javaClassName = "org.allbinary.game.canvas.GDRelativePointer"

function GDRelativePointer:_init_fields()
    if self.active_f_pGDRelativePointer == nil then self.active_f_pGDRelativePointer = false end
    if self.contact_pGDRelativePointer == nil then self.contact_pGDRelativePointer = false end
    if self.releaseWithContact_pGDRelativePointer == nil then self.releaseWithContact_pGDRelativePointer = false end
    if self.contactId_pGDRelativePointer == nil then self.contactId_pGDRelativePointer = 0 end
    if self.x_pGDRelativePointer == nil then self.x_pGDRelativePointer = 0 end
    if self.y_pGDRelativePointer == nil then self.y_pGDRelativePointer = 0 end
    if self.sampled_pGDRelativePointer == nil then self.sampled_pGDRelativePointer = false end
    if self.dx == nil then self.dx = 0.0 end
    if self.dy == nil then self.dy = 0.0 end
    self.touchSpeed = GDRelativePointer.DEFAULT_TOUCH_SPEED
end

function GDRelativePointer._jinit(self)
    GDRelativePointer._init_fields(self)
    return self
end

function GDRelativePointer.new()
    return GDRelativePointer._jinit(setmetatable({}, GDRelativePointer))
end


function GDRelativePointer:active()
        return self.active_f_pGDRelativePointer
end


function GDRelativePointer:request(mouseX, mouseY)
        if self.active_f_pGDRelativePointer then
            return
        end
        self.active_f_pGDRelativePointer = true
        self.releaseWithContact_pGDRelativePointer = self.contact_pGDRelativePointer
        if not (self.contact_pGDRelativePointer) then
            self.x_pGDRelativePointer = mouseX
            self.y_pGDRelativePointer = mouseY
        end
        self.sampled_pGDRelativePointer = true
        self.dx = 0.0
        self.dy = 0.0
end


function GDRelativePointer:exit()
        self.active_f_pGDRelativePointer = false
        self.releaseWithContact_pGDRelativePointer = false
        self.dx = 0.0
        self.dy = 0.0
end


function GDRelativePointer:reset()
        self:exit()
        self.contact_pGDRelativePointer = false
        self.sampled_pGDRelativePointer = false
        self.touchSpeed = GDRelativePointer.DEFAULT_TOUCH_SPEED
end


function GDRelativePointer:pressed(id, point)
        if self.contact_pGDRelativePointer and not rawequal(self.contactId_pGDRelativePointer, id) then
            return
        end
        self.contact_pGDRelativePointer = true
        self.contactId_pGDRelativePointer = id
        self.x_pGDRelativePointer = point:getX()
        self.y_pGDRelativePointer = point:getY()
        self.sampled_pGDRelativePointer = true
end


function GDRelativePointer:moved(id, point, ended)
        if not (self.contact_pGDRelativePointer) or not rawequal(id, self.contactId_pGDRelativePointer) then
            return
        end
        if self.active_f_pGDRelativePointer then
            self.dx = self.dx + ((((((point:getX() - self.x_pGDRelativePointer) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0) * self.touchSpeed)
            self.dy = self.dy + ((((((point:getY() - self.y_pGDRelativePointer) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0) * self.touchSpeed)
        end
        self.x_pGDRelativePointer = point:getX()
        self.y_pGDRelativePointer = point:getY()
        self.sampled_pGDRelativePointer = true
        if ended then
            self.contact_pGDRelativePointer = false
            if self.releaseWithContact_pGDRelativePointer then
                self:exit()
            end
        end
end


function GDRelativePointer:hover(mouseX, mouseY)
        if not (self.active_f_pGDRelativePointer) or self.contact_pGDRelativePointer or self.sampled_pGDRelativePointer then
            return
        end
        self.dx = self.dx + ((((mouseX - self.x_pGDRelativePointer) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        self.dy = self.dy + ((((mouseY - self.y_pGDRelativePointer) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        self.x_pGDRelativePointer = mouseX
        self.y_pGDRelativePointer = mouseY
        self.sampled_pGDRelativePointer = true
end


function GDRelativePointer:finishFrame()
        self.sampled_pGDRelativePointer = false
        self.dx = 0.0
        self.dy = 0.0
end

GDRelativePointer.DEFAULT_TOUCH_SPEED = 2.0

return GDRelativePointer

