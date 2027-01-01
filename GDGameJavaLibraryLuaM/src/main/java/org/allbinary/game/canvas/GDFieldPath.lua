-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDFieldPath = {}
package.loaded["org.allbinary.game.canvas.GDFieldPath"] = GDFieldPath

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

local Arrays = java_lazy("java.util.Arrays")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDMarchingField = java_lazy("org.allbinary.game.layer.GDMarchingField")
local GDPrimitiveDrawing = java_lazy("org.allbinary.game.layer.GDPrimitiveDrawing")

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

-- A PathPainter stroke advances once per scene frame, even when several conditions inspect it. 
-- class table GDFieldPath is declared before the requires
GDFieldPath.__index = GDFieldPath
GDFieldPath.className = "GDFieldPath"
GDFieldPath.javaClassName = "org.allbinary.game.canvas.GDFieldPath"

function GDFieldPath:_init_fields()
    if self.width_pGDFieldPath == nil then self.width_pGDFieldPath = 0.0 end
    if self.height_pGDFieldPath == nil then self.height_pGDFieldPath = 0.0 end
    if self.minimumLength_pGDFieldPath == nil then self.minimumLength_pGDFieldPath = 0.0 end
    self.x_pGDFieldPath = java_typed_array("D", java_new_array(0.0, 32))
    self.y_pGDFieldPath = java_typed_array("D", java_new_array(0.0, 32))
    if self.count_pGDFieldPath == nil then self.count_pGDFieldPath = 0 end
    self.frame_pGDFieldPath = -(1)
    if self.length_pGDFieldPath == nil then self.length_pGDFieldPath = 0.0 end
    if self.start_pGDFieldPath == nil then self.start_pGDFieldPath = false end
    if self.vertex_pGDFieldPath == nil then self.vertex_pGDFieldPath = false end
    if self.done_pGDFieldPath == nil then self.done_pGDFieldPath = false end
    if self.drawing_pGDFieldPath == nil then self.drawing_pGDFieldPath = false end
    if self.hitX == nil then self.hitX = 0.0 end
    if self.hitY == nil then self.hitY = 0.0 end
end


function GDFieldPath._jinit(self, width, height, minimumLength)
    GDFieldPath._init_fields(self)
        width = width + 0.0
        height = height + 0.0
        minimumLength = minimumLength + 0.0
        self.width_pGDFieldPath = java_fmax(1, width)
        self.height_pGDFieldPath = java_fmax(1, height)
        self.minimumLength_pGDFieldPath = minimumLength
    return self
end

function GDFieldPath.new(...)
    local self = setmetatable({}, GDFieldPath)
    GDFieldPath._jinit(self, ...)
    return self
end


function GDFieldPath:append(x, y)
        x = x + 0.0
        y = y + 0.0
        if rawequal(self.count_pGDFieldPath, (self.x_pGDFieldPath.n or #self.x_pGDFieldPath)) then
            self.x_pGDFieldPath = Arrays.copyOf(self.x_pGDFieldPath, (((self.count_pGDFieldPath * 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            self.y_pGDFieldPath = Arrays.copyOf(self.y_pGDFieldPath, (((self.count_pGDFieldPath * 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        end
        if self.count_pGDFieldPath > 0 then
            self.length_pGDFieldPath = self.length_pGDFieldPath + (require("java.lang.Math").hypot(self.x_pGDFieldPath[self.count_pGDFieldPath - 1 + 1] - x, self.y_pGDFieldPath[self.count_pGDFieldPath - 1 + 1] - y))
        end
        self.x_pGDFieldPath[self.count_pGDFieldPath + 1] = x
        self.y_pGDFieldPath[self.count_pGDFieldPath + 1] = y
        self.count_pGDFieldPath = (((self.count_pGDFieldPath + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
end


function GDFieldPath:reset(down, x, y)
        x = x + 0.0
        y = y + 0.0
        self.start_pGDFieldPath = false
        self.vertex_pGDFieldPath = false
        self.done_pGDFieldPath = false
        self.drawing_pGDFieldPath = down
        self.count_pGDFieldPath = 0
        self.length_pGDFieldPath = 0.0
        if down then
            self:append(x, y)
        end
end


function GDFieldPath:step(frame, down, x, y)
        x = x + 0.0
        y = y + 0.0
        if rawequal(self.frame_pGDFieldPath, frame) then
            return false
        end
        self.frame_pGDFieldPath = frame
        self.start_pGDFieldPath = false
        self.vertex_pGDFieldPath = false
        self.done_pGDFieldPath = false
        if not (self.drawing_pGDFieldPath) and down then
            self:reset(true, x, y)
            self.start_pGDFieldPath = true
        elseif self.drawing_pGDFieldPath then
            local last = (((self.count_pGDFieldPath - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            if not rawequal(math.floor(x / self.width_pGDFieldPath), math.floor(self.x_pGDFieldPath[last + 1] / self.width_pGDFieldPath)) or not rawequal(math.floor(y / self.height_pGDFieldPath), math.floor(self.y_pGDFieldPath[last + 1] / self.height_pGDFieldPath)) then
                self:append(x, y)
                self.vertex_pGDFieldPath = true
            end
            if not (down) then
                self.drawing_pGDFieldPath = false
                self.done_pGDFieldPath = self.length_pGDFieldPath >= self.minimumLength_pGDFieldPath
                self.vertex_pGDFieldPath = false
            end
        end
        return true
end


function GDFieldPath:condition(type)
        if ("::PathIsStarted" == "" or string.sub(type, -#"::PathIsStarted") == "::PathIsStarted") then
            return self.start_pGDFieldPath
        end
        if ("::VertexIsAdded" == "" or string.sub(type, -#"::VertexIsAdded") == "::VertexIsAdded") then
            return self.vertex_pGDFieldPath
        end
        if ("::PathIsDone" == "" or string.sub(type, -#"::PathIsDone") == "::PathIsDone") then
            return self.done_pGDFieldPath
        end
        if ("::IsDrawingPath" == "" or string.sub(type, -#"::IsDrawingPath") == "::IsDrawingPath") then
            return self.drawing_pGDFieldPath
        end
        if ("::PathIsLongEnough" == "" or string.sub(type, -#"::PathIsLongEnough") == "::PathIsLongEnough") then
            return self.length_pGDFieldPath >= self.minimumLength_pGDFieldPath
        end
        if ("::HasIntersection" == "" or string.sub(type, -#"::HasIntersection") == "::HasIntersection") then
            return self:crossed()
        end
        return false
end


function GDFieldPath:crossed()
        local last = (((self.count_pGDFieldPath - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if last < 3 then
            return false
        end
        local ax = self.x_pGDFieldPath[last - 1 + 1]
        local ay = self.y_pGDFieldPath[last - 1 + 1]
        local dx = self.x_pGDFieldPath[last + 1] - ax
        local dy = self.y_pGDFieldPath[last + 1] - ay
        for i = 1, (((last - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) - 1 do
            do
            local ex = self.x_pGDFieldPath[i + 1] - self.x_pGDFieldPath[i - 1 + 1]
            local ey = self.y_pGDFieldPath[i + 1] - self.y_pGDFieldPath[i - 1 + 1]
            local divisor = dx * ey - dy * ex
            if rawequal(divisor, 0.0) then
                goto continue_N68674
            end
            local ux = self.x_pGDFieldPath[i - 1 + 1] - ax
            local uy = self.y_pGDFieldPath[i - 1 + 1] - ay
            local t = (ux * ey - uy * ex) / divisor
            local u = (ux * dy - uy * dx) / divisor
            if t >= 0.0 and t <= 1.0 and u >= 0.0 and u <= 1.0 then
                self.hitX = ax + t * dx
                self.hitY = ay + t * dy
                return true
            end
            end
            ::continue_N68674::
        end
        return false
end


function GDFieldPath:intersects(field, x, y)
        x = x + 0.0
        y = y + 0.0
        for i = 0, self.count_pGDFieldPath do
            local px = (function() if rawequal(i, self.count_pGDFieldPath) then return x else return self.x_pGDFieldPath[i + 1] end end)()
            local py = (function() if rawequal(i, self.count_pGDFieldPath) then return y else return self.y_pGDFieldPath[i + 1] end end)()
            if field:contains(px, py) then
                self.hitX = px
                self.hitY = py
                return true
            end
        end
        return false
end


function GDFieldPath:deposit(field)
        for i = 1, self.count_pGDFieldPath - 1 do
            field:stroke(self.x_pGDFieldPath[i - 1 + 1], self.y_pGDFieldPath[i - 1 + 1], self.x_pGDFieldPath[i + 1], self.y_pGDFieldPath[i + 1], 10, 1.5, false)
        end
end


function GDFieldPath:display(layer, x, y)
        x = x + 0.0
        y = y + 0.0
        if not (java_instanceof(layer.primitiveDrawing, GDPrimitiveDrawing)) then
            return
        end
        local painter = layer.primitiveDrawing
        painter:clearShapes()
        if not (self.drawing_pGDFieldPath) then
            return
        end
        for i = 1, self.count_pGDFieldPath do
            local px = (function() if rawequal(i, self.count_pGDFieldPath) then return x else return self.x_pGDFieldPath[i + 1] end end)()
            local py = (function() if rawequal(i, self.count_pGDFieldPath) then return y else return self.y_pGDFieldPath[i + 1] end end)()
            painter:draw(false, (((java_int(self.x_pGDFieldPath[i - 1 + 1]) - layer:getXP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((java_int(self.y_pGDFieldPath[i - 1 + 1]) - layer:getYP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((java_int(px) - layer:getXP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((java_int(py) - layer:getYP()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 4)
        end
end

return GDFieldPath

