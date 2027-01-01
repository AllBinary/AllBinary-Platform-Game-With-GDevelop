--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDFieldPath = {}
JR.loaded["org.allbinary.game.canvas.GDFieldPath"] = GDFieldPath

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Math = JR.java_lazy("java.lang.Math")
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
        self.width_pGDFieldPath = math.max(1, width)
        self.height_pGDFieldPath = math.max(1, height)
        self.minimumLength_pGDFieldPath = minimumLength
    return self
end

function GDFieldPath.new(...)
    local self = setmetatable({}, GDFieldPath)
    GDFieldPath._jinit(self, ...)
    return self
end


function GDFieldPath:append(x, y)
        if self.count_pGDFieldPath == (self.x_pGDFieldPath.n or #self.x_pGDFieldPath) then
            self.x_pGDFieldPath = Arrays.copyOf(self.x_pGDFieldPath, (((self.count_pGDFieldPath * 2) + 2147483648) % 4294967296 - 2147483648))
            self.y_pGDFieldPath = Arrays.copyOf(self.y_pGDFieldPath, (((self.count_pGDFieldPath * 2) + 2147483648) % 4294967296 - 2147483648))
        end
        if self.count_pGDFieldPath > 0 then
            self.length_pGDFieldPath = self.length_pGDFieldPath + (require("java.lang.Math").hypot(self.x_pGDFieldPath[self.count_pGDFieldPath - 1 + 1] - x, self.y_pGDFieldPath[self.count_pGDFieldPath - 1 + 1] - y))
        end
        self.x_pGDFieldPath[self.count_pGDFieldPath + 1] = x
        self.y_pGDFieldPath[self.count_pGDFieldPath + 1] = y
        self.count_pGDFieldPath = (((self.count_pGDFieldPath + (1)) + 2147483648) % 4294967296 - 2147483648)
end


function GDFieldPath:reset(down, x, y)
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
        if self.frame_pGDFieldPath == frame then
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
            local last = (((self.count_pGDFieldPath - 1) + 2147483648) % 4294967296 - 2147483648)
            if math.floor(x / self.width_pGDFieldPath) ~= math.floor(self.x_pGDFieldPath[last + 1] / self.width_pGDFieldPath) or math.floor(y / self.height_pGDFieldPath) ~= math.floor(self.y_pGDFieldPath[last + 1] / self.height_pGDFieldPath) then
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
        local last = (((self.count_pGDFieldPath - 1) + 2147483648) % 4294967296 - 2147483648)
        if last < 3 then
            return false
        end
        local ax = self.x_pGDFieldPath[last - 1 + 1]
        local ay = self.y_pGDFieldPath[last - 1 + 1]
        local dx = self.x_pGDFieldPath[last + 1] - ax
        local dy = self.y_pGDFieldPath[last + 1] - ay
        for i = 1, (((last - 1) + 2147483648) % 4294967296 - 2147483648) - 1 do
            local ex = self.x_pGDFieldPath[i + 1] - self.x_pGDFieldPath[i - 1 + 1]
            local ey = self.y_pGDFieldPath[i + 1] - self.y_pGDFieldPath[i - 1 + 1]
            local divisor = dx * ey - dy * ex
            if divisor == 0.0 then
                continue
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
        return false
end


function GDFieldPath:intersects(field, x, y)
        do
            local i = 0
            while i <= self.count_pGDFieldPath do
            local px = (function() if i == self.count_pGDFieldPath then return x else return self.x_pGDFieldPath[i + 1] end end)()
            local py = (function() if i == self.count_pGDFieldPath then return y else return self.y_pGDFieldPath[i + 1] end end)()
            if field:contains(px, py) then
                self.hitX = px
                self.hitY = py
                return true
            end
            i = i + (1)
            end
        end
        return false
end


function GDFieldPath:deposit(field)
        do
            local i = 1
            while i < self.count_pGDFieldPath do
            field:stroke(self.x_pGDFieldPath[i - 1 + 1], self.y_pGDFieldPath[i - 1 + 1], self.x_pGDFieldPath[i + 1], self.y_pGDFieldPath[i + 1], 10, 1.5, false)
            i = i + (1)
            end
        end
end


function GDFieldPath:display(layer, x, y)
        if not (java_instanceof(layer.primitiveDrawing, GDPrimitiveDrawing)) then
            return
        end
        local painter = layer.primitiveDrawing
        painter:clearShapes()
        if not (self.drawing_pGDFieldPath) then
            return
        end
        do
            local i = 1
            while i <= self.count_pGDFieldPath do
            local px = (function() if i == self.count_pGDFieldPath then return x else return self.x_pGDFieldPath[i + 1] end end)()
            local py = (function() if i == self.count_pGDFieldPath then return y else return self.y_pGDFieldPath[i + 1] end end)()
            painter:draw(false, (((JR.d2i(self.x_pGDFieldPath[i - 1 + 1]) - layer:getXP()) + 2147483648) % 4294967296 - 2147483648), (((JR.d2i(self.y_pGDFieldPath[i - 1 + 1]) - layer:getYP()) + 2147483648) % 4294967296 - 2147483648), (((JR.d2i(px) - layer:getXP()) + 2147483648) % 4294967296 - 2147483648), (((JR.d2i(py) - layer:getYP()) + 2147483648) % 4294967296 - 2147483648), 4)
            i = i + (1)
            end
        end
end

return GDFieldPath

