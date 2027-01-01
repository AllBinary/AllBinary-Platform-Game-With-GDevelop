-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
--  
-- By agreeing to this license you and any business entity you represent are 
-- legally bound to the AllBinary Open License Version 1 legal agreement. 
--  
-- You may obtain the AllBinary Open License Version 1 legal agreement from 
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
--  
-- Created By: Travis Berthelot 
--   
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer

local GDPrimitiveDrawing = {}
package.loaded["org.allbinary.game.layer.GDPrimitiveDrawing"] = GDPrimitiveDrawing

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
local Arrays = java_lazy("java.util.Arrays")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local Animation = require("org.allbinary.animation.Animation")
local ARectangleFilledAnimation = java_lazy("org.allbinary.animation.vector.ARectangleFilledAnimation")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local CircularIndexUtil = java_lazy("org.allbinary.util.CircularIndexUtil")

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

local function java_super_init(base, self, ...)
    local proxy = getmetatable(base)
    if type(proxy) == "table" and rawget(proxy, "__jmodule") then base = require(proxy.__jmodule) end
    local init = rawget(base, "_jinit")
    if init ~= nil then return init(self, ...) end
    if base.new ~= nil then
        local object = base.new(...)
        if type(object) == "table" then
            for key, value in pairs(object) do if rawget(self, key) == nil then self[key] = value end end
        end
    end
end

local function java_overload(class, name, count, test, signature)
    local parent = getmetatable(class)
    local base = parent and parent.__index
    if type(base) ~= "table" or base == class then return end
    local override = rawget(class, name)
    local mangled = name .. "_j" .. count
    local signatureKey = mangled .. "__jsignature"
    -- an inherited overload with the same count and other parameter types (Control.drawBackground(hDC, rect, pixel, tx, ty)
    -- and Canvas.drawBackground(gc, x, y, width, height)) is called when the arguments do not match the override.
    -- The inherited method is found at the first call (the base class can still be loading at definition time) and kept:
    -- false when there is none or it has the same Java parameter types (an override, not an overload), then no type test
    local resolved = nil
    local function resolve()
        local inherited = base[mangled]
        if inherited == nil then local plain = base[name] if plain ~= nil and plain ~= base[name .. "__jdispatcher"] then inherited = plain end end
        if inherited == nil or inherited == override then return false end
        if signature ~= nil then
            local current = base
            while type(current) == "table" do
                if rawget(current, mangled) ~= nil then
                    if rawget(current, signatureKey) == signature then return false end
                    break
                end
                local up = getmetatable(current)
                up = up and up.__index
                if up == current then up = nil end
                current = up
            end
        end
        return inherited
    end
    local typed = function(self, ...)
        if resolved == nil then resolved = resolve() end
        if resolved == false or test == nil or test(...) then return override(self, ...) end
        return resolved(self, ...)
    end
    class[mangled] = typed
    if signature ~= nil then class[signatureKey] = signature end
    -- the inherited method is looked up at the call: the base class can still be loading (require cycle)
    local dispatcher = function(self, ...)
        if select("#", ...) == count then return typed(self, ...) end
        local inherited = base[name]
        if inherited == nil then return override(self, ...) end
        return inherited(self, ...)
    end
    class[name] = dispatcher
    class[name .. "__jdispatcher"] = dispatcher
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

-- class table GDPrimitiveDrawing is declared before the requires
GDPrimitiveDrawing.__index = GDPrimitiveDrawing
GDPrimitiveDrawing.className = "GDPrimitiveDrawing"
GDPrimitiveDrawing.javaClassName = "org.allbinary.game.layer.GDPrimitiveDrawing"
setmetatable(GDPrimitiveDrawing, {__index = Animation})
local Stroke = {}
    Stroke.__index = Stroke
    Stroke.className = "Stroke"
    Stroke.javaClassName = "org.allbinary.game.layer.GDPrimitiveDrawing$Stroke"
    setmetatable(Stroke, {__index = Animation})
    GDPrimitiveDrawing.Stroke = Stroke

    function Stroke:_init_fields()
        if self.x1 == nil then self.x1 = 0 end
        if self.y1 == nil then self.y1 = 0 end
        if self.x2 == nil then self.x2 = 0 end
        if self.y2 == nil then self.y2 = 0 end
        if self.size_f == nil then self.size_f = 0 end
        if self.fill_pGDPrimitiveDrawing == nil then self.fill_pGDPrimitiveDrawing = 0 end
        if self.outline_pGDPrimitiveDrawing == nil then self.outline_pGDPrimitiveDrawing = 0 end
        if self.thickness == nil then self.thickness = 0 end
        if self.opacity == nil then self.opacity = 0 end
        if self.circle == nil then self.circle = false end
        if self.rectangle_f == nil then self.rectangle_f = false end
        if self.outlineAlpha == nil then self.outlineAlpha = 0 end
        self.pixels_pStroke = java_typed_array("I", java_new_array(0, 0))
    end

    function Stroke._jinit(self)
        java_super_init(Animation, self)
        Stroke._init_fields(self)
        return self
    end

    function Stroke.new()
        return Stroke._jinit(setmetatable({}, Stroke))
    end
    

    function Stroke:paintWithOutline(graphics, ax, ay, bx, by)
            local sizeRadius = (function() if self.rectangle_f then return 0 else return ((function() if self.circle then return self.size_f else return (self.size_f + 0.0) * 0.5 end end)()) end end)()
            local extent = (((java_int(math.ceil(sizeRadius)) + self.thickness) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local minX = math.min(ax, bx)
            local minY = math.min(ay, by)
            local maxX = math.max(ax, bx)
            local maxY = math.max(ay, by)
            local left = math.max(graphics:getClipX(), (((minX - extent) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            local top = math.max(graphics:getClipY(), (((minY - extent) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            local right = math.min((((graphics:getClipX() + graphics:getClipWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((maxX + extent + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            local bottom = math.min((((graphics:getClipY() + graphics:getClipHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((maxY + extent + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            local width = (((right - left) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local height = (((bottom - top) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            if width <= 0 or height <= 0 then
                return
            end
            if (self.pixels_pStroke.n or #self.pixels_pStroke) < (((width * height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) then
                self.pixels_pStroke = java_typed_array("I", java_new_array(0, (((width * height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
            end
            local inside = (function() if self.fill_pGDPrimitiveDrawing < 0 then return 0 else return ((((((self.opacity) << ((24) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | (self.fill_pGDPrimitiveDrawing & 0xffffff) end end)()
            local outside = (function() if self.outline_pGDPrimitiveDrawing < 0 then return 0 else return ((((((self.outlineAlpha) << ((24) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | (self.outline_pGDPrimitiveDrawing & 0xffffff) end end)()
            local dx = ((((bx - ax) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
            local dy = ((((by - ay) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
            local length = dx * dx + dy * dy
            local edge = sizeRadius + (self.thickness + 0.0)
            local index = 0
            for row = top, bottom - 1 do
                for col = left, right - 1 do
                    if self.rectangle_f then
                        local distance = math.max(math.max((((minX - col) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((col - maxX + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), math.max((((minY - row) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((row - maxY + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
                        do local java_a, java_i = self.pixels_pStroke, (function() local java_v = index index = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)() java_a[java_i + 1] = (function() if distance <= 0 then return inside else return (function() if distance <= self.thickness then return outside else return 0 end end)() end end)() end
                    else
                        local s = (function() if rawequal(length, 0.0) then return 0 else return java_fmin(1, java_fmax(0, ((((((col - ax) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0) * dx + (((((row - ay) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0) * dy) / length)) end end)()
                        local x = ((((col - ax) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0) - s * dx
                        local y = ((((row - ay) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0) - s * dy
                        local square = x * x + y * y
                        do local java_a, java_i = self.pixels_pStroke, (function() local java_v = index index = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) return java_v end)() java_a[java_i + 1] = (function() if square <= sizeRadius * sizeRadius then return inside else return (function() if square <= edge * edge then return outside else return 0 end end)() end end)() end
                    end
                end
            end
            graphics:drawRGB(self.pixels_pStroke, 0, width, left, top, width, height, true)
    end
    java_overload(Stroke, "paintWithOutline", 5, function(java_a1, java_a2, java_a3, java_a4, java_a5) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "number" and type(java_a5) == "number" end, "ClassOrInterfaceType:Graphics,INT:,INT:,INT:,INT:")
    

    function Stroke:paintFill(graphics, ax, ay, bx, by)
            if rawequal(self.opacity, 0) or self.fill_pGDPrimitiveDrawing < 0 then
                return
            end
            local radius = (function() if self.circle then return self.size_f else return java_idiv(((((self.size_f + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2) end end)()
            local left = math.max(graphics:getClipX(), (((math.min(ax, bx) - radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            local top = math.max(graphics:getClipY(), (((math.min(ay, by) - radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            local right = math.min((((graphics:getClipX() + graphics:getClipWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((math.max(ax, bx) + radius + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            local bottom = math.min((((graphics:getClipY() + graphics:getClipHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((math.max(ay, by) + radius + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            local width = (((right - left) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local height = (((bottom - top) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            if width <= 0 or height <= 0 then
                return
            end
            if (self.pixels_pStroke.n or #self.pixels_pStroke) < (((width * height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) then
                self.pixels_pStroke = java_typed_array("I", java_new_array(0, (((width * height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
            end
            Arrays.fill(self.pixels_pStroke, 0, (((width * height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0)
            self:raster(self.pixels_pStroke, left, top, width, height, (((ax - self.x1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((ay - self.y1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            graphics:drawRGB(self.pixels_pStroke, 0, width, left, top, width, height, true)
    end
    java_overload(Stroke, "paintFill", 5, function(java_a1, java_a2, java_a3, java_a4, java_a5) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "number" and type(java_a5) == "number" end, "ClassOrInterfaceType:Graphics,INT:,INT:,INT:,INT:")
    

    function Stroke:raster(buffer, minX, minY, width, height, originX, originY)
            if rawequal(self.opacity, 0) or self.fill_pGDPrimitiveDrawing < 0 then
                return
            end
            local ax = (((originX + self.x1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local ay = (((originY + self.y1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local bx = (function() if self.circle then return ax else return (((originX + self.x2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
            local by = (function() if self.circle then return ay else return (((originY + self.y2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
            local radius = (function() if self.circle then return self.size_f else return java_idiv(((((self.size_f + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2) end end)()
            local left = math.max(minX, (((math.min(ax, bx) - radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            local top = math.max(minY, (((math.min(ay, by) - radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            local right = math.min((((minX + width) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((math.max(ax, bx) + radius + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            local bottom = math.min((((minY + height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((math.max(ay, by) + radius + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            local color = ((((((self.opacity) << ((24) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)) | (self.fill_pGDPrimitiveDrawing & 0xffffff)
            local dx = ((((bx - ax) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
            local dy = ((((by - ay) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0)
            local length = dx * dx + dy * dy
            local extent = (function() if self.circle then return self.size_f else return (self.size_f + 0.0) * 0.5 end end)()
            for row = top, bottom - 1 do
                local index = ((((row - minY) * width + left - minX) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                for col = left, right - 1 do
                    local t = (function() if rawequal(length, 0.0) then return 0 else return java_fmax(0, java_fmin(1, ((((((col - ax) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0) * dx + (((((row - ay) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0) * dy) / length)) end end)()
                    local x = ((((col - ax) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0) - t * dx
                    local y = ((((row - ay) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) + 0.0) - t * dy
                    if x * x + y * y <= extent * extent then
                        buffer[index + 1] = GDPrimitiveDrawing.over(color, buffer[index + 1])
                    end
                    index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                end
            end
    end
    java_overload(Stroke, "raster", 7, function(java_a1, java_a2, java_a3, java_a4, java_a5, java_a6, java_a7) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and (java_a1.jt == nil or java_a1.jt == "I") and (java_a1[1] == nil or math.type(java_a1[1]) == "integer"))) and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "number" and type(java_a5) == "number" and type(java_a6) == "number" and type(java_a7) == "number" end, "ArrayType:[INT:,INT:,INT:,INT:,INT:,INT:,INT:")
    

    function Stroke:paintXY(graphics, x, y)
            local ax = (((x + self.x1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local ay = (((y + self.y1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            if self.rectangle_f or self.outlineAlpha < 255 then
                self:paintWithOutline(graphics, ax, ay, (function() if self.circle then return ax else return (((x + self.x2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)(), (function() if self.circle then return ay else return (((y + self.y2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)())
                return
            end
            if self.opacity < 255 then
                self:paintFill(graphics, ax, ay, (function() if self.circle then return ax else return (((x + self.x2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)(), (function() if self.circle then return ay else return (((y + self.y2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)())
            end
            if self.circle then
                if self.fill_pGDPrimitiveDrawing >= 0 and rawequal(self.opacity, 255) then
                    graphics:setColor((0xff000000 - 0x100000000) | self.fill_pGDPrimitiveDrawing)
                    graphics:fillArc((((ax - self.size_f) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((ay - self.size_f) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((2 * self.size_f) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((2 * self.size_f) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0, 360)
                end
                if self.outline_pGDPrimitiveDrawing >= 0 then
                    graphics:setColor((0xff000000 - 0x100000000) | self.outline_pGDPrimitiveDrawing)
                    for i = 0, self.thickness - 1 do
                        local radius = (((self.size_f + i) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                        graphics:drawArc((((ax - radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((ay - radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((2 * radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((2 * radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0, 360)
                    end
                end
                return
            end
            local bx = (((x + self.x2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local by = (((y + self.y2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local horizontal = (((math.abs((((bx - ax) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) >= (((math.abs((((by - ay) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            local first = -(java_idiv(self.size_f, 2))
            for index = (((-(self.thickness)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((self.size_f + self.thickness) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) - 1 do
                do
                if index >= 0 and index < self.size_f and self.opacity < 255 then
                    goto continue_N74347
                end
                local color = (function() if index < 0 or index >= self.size_f then return self.outline_pGDPrimitiveDrawing else return self.fill_pGDPrimitiveDrawing end end)()
                if color < 0 then
                    goto continue_N74347
                end
                graphics:setColor((0xff000000 - 0x100000000) | color)
                local dx = (function() if horizontal then return 0 else return (((first + index) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) end end)()
                local dy = (function() if horizontal then return (((first + index) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) else return 0 end end)()
                graphics:drawLine((((ax + dx) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((ay + dy) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((bx + dx) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((by + dy) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                end
                ::continue_N74347::
            end
    end
    java_overload(Stroke, "paintXY", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:Graphics,INT:,INT:")

-- A filled strip between two sampled curves sharing ascending horizontal coordinates. 
    local Band = {}
    Band.__index = Band
    Band.className = "Band"
    Band.javaClassName = "org.allbinary.game.layer.GDPrimitiveDrawing$Band"
    setmetatable(Band, {__index = Animation})
    GDPrimitiveDrawing.Band = Band

    function Band:_init_fields()
        if self.x_pBand == nil then self.x_pBand = nil end
        if self.upper_pBand == nil then self.upper_pBand = nil end
        if self.lower_pBand == nil then self.lower_pBand = nil end
        if self.fill_pBand == nil then self.fill_pBand = 0 end
        if self.outline_pBand == nil then self.outline_pBand = 0 end
        if self.thickness_pBand == nil then self.thickness_pBand = 0 end
    end
    

    function Band._jinit(self, x, upper, lower, painter)
        java_super_init(Animation, self)
        Band._init_fields(self)
            self.x_pBand = x
            self.upper_pBand = upper
            self.lower_pBand = lower
            self.fill_pBand = (function() if painter.filled and painter.fillOpacity > 0 then return painter.fill_pGDPrimitiveDrawing else return -(1) end end)()
            self.outline_pBand = (function() if painter.outlineOpacity > 0 then return painter.outline_pGDPrimitiveDrawing else return -(1) end end)()
            self.thickness_pBand = painter.outlineSize
        return self
    end

    function Band.new(...)
        local self = setmetatable({}, Band)
        Band._jinit(self, ...)
        return self
    end
    

    function Band:paintXY(graphics, left, top)
            if self.fill_pBand >= 0 then
                graphics:setColor((0xff000000 - 0x100000000) | self.fill_pBand)
                local min = (((graphics:getClipX() - left) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                local max = (((min + graphics:getClipWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                for i = 1, (self.x_pBand.n or #self.x_pBand) - 1 do
                    local start = self.x_pBand[i - 1 + 1]
                    local width = (((self.x_pBand[i + 1] - start) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    local end_ = math.min(max, self.x_pBand[i + 1])
                    for column = math.max(min, start), end_ - 1 do
                        local fraction = (((((column - start) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0) / (width + 0.0)
                        local a = (((self.upper_pBand[i - 1 + 1] + (((java_round_l(fraction * (((((self.upper_pBand[i + 1] - self.upper_pBand[i - 1 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                        local b = (((self.lower_pBand[i - 1 + 1] + (((java_round_l(fraction * (((((self.lower_pBand[i + 1] - self.lower_pBand[i - 1 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0.0))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                        graphics:drawLine((((left + column) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + a) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((left + column) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + b) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                    end
                end
            end
            if self.outline_pBand < 0 then
                return
            end
            graphics:setColor((0xff000000 - 0x100000000) | self.outline_pBand)
            for offset = 0, self.thickness_pBand - 1 do
                for i = 1, (self.x_pBand.n or #self.x_pBand) - 1 do
                    graphics:drawLine((((left + self.x_pBand[i - 1 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + self.upper_pBand[i - 1 + 1] - offset) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((left + self.x_pBand[i + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + self.upper_pBand[i + 1] - offset) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                    graphics:drawLine((((left + self.x_pBand[i - 1 + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + self.lower_pBand[i - 1 + 1] + offset) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((left + self.x_pBand[i + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + self.lower_pBand[i + 1] + offset) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
                end
                local last = (self.x_pBand.n or #self.x_pBand) - 1
                graphics:drawLine((((left + self.x_pBand[last + 1] + offset) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + self.upper_pBand[last + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((left + self.x_pBand[last + 1] + offset) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((top + self.lower_pBand[last + 1]) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            end
    end
    java_overload(Band, "paintXY", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:Graphics,INT:,INT:")


function GDPrimitiveDrawing:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.animationListArray = {BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new()}
    self.circularIndexUtil_pGDPrimitiveDrawing = CircularIndexUtil.createInstance((self.animationListArray.n or #self.animationListArray))
    self.colorAnimationInUseList = BasicArrayListD.new()
    self.colorAnimationCacheList = BasicArrayListD.new()
    self.aRetangleFilledAnimationInUseList = BasicArrayListD.new()
    self.aRetangleFilledAnimationCacheList = BasicArrayListD.new()
    self.animationList = self.animationListArray[(self.animationListArray.n or #self.animationListArray) - 1 + 1]
    self.composite_pGDPrimitiveDrawing = java_typed_array("I", java_new_array(0, 0))
    self.fill_pGDPrimitiveDrawing = 0xffffff
    if self.outline_pGDPrimitiveDrawing == nil then self.outline_pGDPrimitiveDrawing = 0 end
    self.clearBetweenFrames = true
    self.strokes_pGDPrimitiveDrawing = ArrayList.new()
    if self.strokeIndex_pGDPrimitiveDrawing == nil then self.strokeIndex_pGDPrimitiveDrawing = 0 end
    if self.nextStroke_pGDPrimitiveDrawing == nil then self.nextStroke_pGDPrimitiveDrawing = 0 end
    if self.absolute == nil then self.absolute = false end
    self.filled = true
    self.fillOpacity = 255
    self.outlineSize = 1
    self.outlineOpacity = 255
end

function GDPrimitiveDrawing._jinit(self)
    java_super_init(Animation, self)
    GDPrimitiveDrawing._init_fields(self)
    return self
end

function GDPrimitiveDrawing.new()
    return GDPrimitiveDrawing._jinit(setmetatable({}, GDPrimitiveDrawing))
end


function GDPrimitiveDrawing.over(foreground, background)
        local front = (((foreground) & 0xFFFFFFFF) >> ((24) & 31))
        local back = java_idiv(((((background) & 0xFFFFFFFF) >> ((24) & 31))) * (255 - front), 255)
        if rawequal(back, 0) then
            return foreground
        end
        local alpha = front + back
        local result = (((((alpha) << ((24) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000)
        for shift = 0, 16, 8 do
            local channel = java_idiv(((((foreground) // (1 << ((shift) & 31))) & 255) * front + (((background) // (1 << ((shift) & 31))) & 255) * back), alpha)
            result = result | ((((((channel) << ((shift) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000))
        end
        return result
end


function GDPrimitiveDrawing:paintStrokes(graphics, list, start, x, y)
        local end_ = start
        local left = require("java.lang.Integer").MAX_VALUE
        local top = require("java.lang.Integer").MAX_VALUE
        local right = require("java.lang.Integer").MIN_VALUE
        local bottom = require("java.lang.Integer").MIN_VALUE
        while end_ < list:size() and java_instanceof(list:get(end_), Stroke) do
            local stroke = list:get(end_)
            if stroke.rectangle_f or stroke.outlineAlpha < 255 or (rawequal(stroke.opacity, 255) and self.clearBetweenFrames) or stroke.thickness > 0 or stroke.fill < 0 then
                break
            end
            local radius = (function() if stroke.circle then return stroke.size_f else return java_idiv(((((stroke.size_f + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), 2) end end)()
            local bx = (function() if stroke.circle then return stroke.x1 else return stroke.x2 end end)()
            local by = (function() if stroke.circle then return stroke.y1 else return stroke.y2 end end)()
            left = math.min(left, (((x + math.min(stroke.x1, bx) - radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            right = math.max(right, (((x + math.max(stroke.x1, bx) + radius + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            top = math.min(top, (((y + math.min(stroke.y1, by) - radius) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            bottom = math.max(bottom, (((y + math.max(stroke.y1, by) + radius + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            end_ = (((end_ + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        end
        if end_ <= (((start + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) then
            return start
        end
        left = math.max(left, graphics:getClipX())
        top = math.max(top, graphics:getClipY())
        right = math.min(right, (((graphics:getClipX() + graphics:getClipWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        bottom = math.min(bottom, (((graphics:getClipY() + graphics:getClipHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        local width = (((right - left) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        local height = (((bottom - top) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if width <= 0 or height <= 0 then
            return end_
        end
        if (self.composite_pGDPrimitiveDrawing.n or #self.composite_pGDPrimitiveDrawing) < (((width * height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) then
            self.composite_pGDPrimitiveDrawing = java_typed_array("I", java_new_array(0, (((width * height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
        end
        Arrays.fill(self.composite_pGDPrimitiveDrawing, 0, (((width * height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0)
        for i = start, end_ - 1 do
            local stroke = list:get(i)
            stroke:raster(self.composite_pGDPrimitiveDrawing, left, top, width, height, x, y)
        end
        graphics:drawRGB(self.composite_pGDPrimitiveDrawing, 0, width, left, top, width, height, true)
        return end_
end
java_overload(GDPrimitiveDrawing, "paintStrokes", 5, function(java_a1, java_a2, java_a3, java_a4, java_a5) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) and (java_a2 == nil or java_is(java_a2, "BasicArrayList")) and type(java_a3) == "number" and type(java_a4) == "number" and type(java_a5) == "number" end, "ClassOrInterfaceType:Graphics,ClassOrInterfaceType:BasicArrayList,INT:,INT:,INT:")


function GDPrimitiveDrawing:drawBand(x, upper, lower)
        if (x.n or #x) < 2 or not rawequal((x.n or #x), (upper.n or #upper)) or not rawequal((x.n or #x), (lower.n or #lower)) then
            return
        end
        self.animationListArray[self.circularIndexUtil_pGDPrimitiveDrawing:getIndex() + 1]:add(Band.new(x, upper, lower, self))
end
java_overload(GDPrimitiveDrawing, "drawBand", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and (java_a1.jt == nil or java_a1.jt == "I") and (java_a1[1] == nil or math.type(java_a1[1]) == "integer"))) and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and (java_a2.jt == nil or java_a2.jt == "I") and (java_a2[1] == nil or math.type(java_a2[1]) == "integer"))) and (java_a3 == nil or (type(java_a3) == "table" and getmetatable(java_a3) == nil and (java_a3.jt == nil or java_a3.jt == "I") and (java_a3[1] == nil or math.type(java_a3[1]) == "integer"))) end, "ArrayType:[INT:,ArrayType:[INT:,ArrayType:[INT:")


function GDPrimitiveDrawing:clearShapes()
        self.animationListArray[self.circularIndexUtil_pGDPrimitiveDrawing:getIndex() + 1]:clear()
        self.strokeIndex_pGDPrimitiveDrawing = self.nextStroke_pGDPrimitiveDrawing
end
java_overload(GDPrimitiveDrawing, "clearShapes", 0, nil, "")


function GDPrimitiveDrawing:rectangle(x, y, x2, y2)
        self:draw(false, x, y, x2, y2, 1)
        do local java_o = self.strokes_pGDPrimitiveDrawing:get((((self.strokeIndex_pGDPrimitiveDrawing - 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) java_o.rectangle_f = true end
end
java_overload(GDPrimitiveDrawing, "rectangle", 4, function(java_a1, java_a2, java_a3, java_a4) return true and type(java_a1) == "number" and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "number" end, "INT:,INT:,INT:,INT:")


function GDPrimitiveDrawing:color(changeFill, value)
        if changeFill then
            self.fill_pGDPrimitiveDrawing = value
        else
            self.outline_pGDPrimitiveDrawing = value
        end
end
java_overload(GDPrimitiveDrawing, "color", 2, function(java_a1, java_a2) return true and type(java_a1) == "boolean" and type(java_a2) == "number" end, "BOOLEAN:,INT:")


function GDPrimitiveDrawing:draw(circle, x, y, endX, endY, size)
        while self.strokes_pGDPrimitiveDrawing:size() <= self.strokeIndex_pGDPrimitiveDrawing do
            self.strokes_pGDPrimitiveDrawing:add(Stroke.new())
        end
        local stroke = self.strokes_pGDPrimitiveDrawing:get(self.strokeIndex_pGDPrimitiveDrawing)
        self.strokeIndex_pGDPrimitiveDrawing = (((self.strokeIndex_pGDPrimitiveDrawing + (2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        stroke.circle = circle
        stroke.rectangle_f = false
        stroke.outlineAlpha = self.outlineOpacity
        stroke.x1 = x
        stroke.y1 = y
        stroke.x2 = endX
        stroke.y2 = endY
        stroke.size_f = math.max(1, size)
        stroke.fill = (function() if self.filled then return self.fill_pGDPrimitiveDrawing else return -(1) end end)()
        stroke.opacity = self.fillOpacity
        stroke.outline = self.outline_pGDPrimitiveDrawing
        stroke.thickness = self.outlineSize
        self.animationListArray[self.circularIndexUtil_pGDPrimitiveDrawing:getIndex() + 1]:add(stroke)
end
java_overload(GDPrimitiveDrawing, "draw", 6, function(java_a1, java_a2, java_a3, java_a4, java_a5, java_a6) return true and type(java_a1) == "boolean" and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "number" and type(java_a5) == "number" and type(java_a6) == "number" end, "BOOLEAN:,INT:,INT:,INT:,INT:,INT:")


function GDPrimitiveDrawing:nextFrame()
        if not (self.clearBetweenFrames) then
            self.animationList = self.animationListArray[self.circularIndexUtil_pGDPrimitiveDrawing:getIndex() + 1]
            return
        end
        self.nextStroke_pGDPrimitiveDrawing = self.nextStroke_pGDPrimitiveDrawing ~ (1)
        self.strokeIndex_pGDPrimitiveDrawing = self.nextStroke_pGDPrimitiveDrawing
        self.animationList = self.animationListArray[self.circularIndexUtil_pGDPrimitiveDrawing:getIndex() + 1]
        self.circularIndexUtil_pGDPrimitiveDrawing:next()
        self.animationListArray[self.circularIndexUtil_pGDPrimitiveDrawing:getIndex() + 1]:clear()
        self.colorAnimationCacheList:addAllList(self.colorAnimationInUseList)
        self.colorAnimationInUseList:clear()
        self.aRetangleFilledAnimationCacheList:addAllList(self.aRetangleFilledAnimationInUseList)
        self.aRetangleFilledAnimationInUseList:clear()
end
java_overload(GDPrimitiveDrawing, "nextFrame", 0, nil, "")


function GDPrimitiveDrawing:addFillColor(basicColor)
        if rawequal(self.colorAnimationCacheList:size(), 0) then
            local colorAnimation = Animation.new()
            colorAnimation:setBasicColorP(basicColor)
            self.animationListArray[self.circularIndexUtil_pGDPrimitiveDrawing:getIndex() + 1]:add(colorAnimation)
            self.colorAnimationInUseList:add(colorAnimation)
        else
            local colorAnimation = self.colorAnimationCacheList:removeAt(self.colorAnimationCacheList:size() - 1)
            colorAnimation:setBasicColorP(basicColor)
            self.animationListArray[self.circularIndexUtil_pGDPrimitiveDrawing:getIndex() + 1]:add(colorAnimation)
            self.colorAnimationInUseList:add(colorAnimation)
        end
end
java_overload(GDPrimitiveDrawing, "addFillColor", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "BasicColor")) end, "ClassOrInterfaceType:BasicColor")


function GDPrimitiveDrawing:addFillRectangle(x, y, x2, y2)
        if rawequal(self.aRetangleFilledAnimationCacheList:size(), 0) then
            local rectangleFilledAnimation = ARectangleFilledAnimation.new()
            rectangleFilledAnimation.x = x
            rectangleFilledAnimation.y = y
            rectangleFilledAnimation:setWidth((((x2 - x) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            rectangleFilledAnimation:setHeight((((y2 - y) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            self.animationListArray[self.circularIndexUtil_pGDPrimitiveDrawing:getIndex() + 1]:add(rectangleFilledAnimation)
            self.aRetangleFilledAnimationInUseList:add(rectangleFilledAnimation)
        else
            local rectangleFilledAnimation = self.aRetangleFilledAnimationCacheList:removeAt(self.aRetangleFilledAnimationCacheList:size() - 1)
            rectangleFilledAnimation.x = x
            rectangleFilledAnimation.y = y
            rectangleFilledAnimation:setWidth((((x2 - x) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            rectangleFilledAnimation:setHeight((((y2 - y) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            self.animationListArray[self.circularIndexUtil_pGDPrimitiveDrawing:getIndex() + 1]:add(rectangleFilledAnimation)
            self.aRetangleFilledAnimationInUseList:add(rectangleFilledAnimation)
        end
end
java_overload(GDPrimitiveDrawing, "addFillRectangle", 4, function(java_a1, java_a2, java_a3, java_a4) return true and type(java_a1) == "number" and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "number" end, "INT:,INT:,INT:,INT:")


function GDPrimitiveDrawing:paintXY(graphics, x, y)
        local animationList = self.animationList
        local size = animationList:size()
        do
            local index = 0
            while index < size do
            do
            if java_instanceof(animationList:get(index), Stroke) then
                local end_ = self:paintStrokes(graphics, animationList, index, x, y)
                if end_ > index then
                    index = (((end_ - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
                    goto continue_N84663
                end
            end
            ;(animationList:get(index)):paintXY(graphics, x, y)
            end
            ::continue_N84663::
            index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            end
        end
end
java_overload(GDPrimitiveDrawing, "paintXY", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:Graphics,INT:,INT:")


function GDPrimitiveDrawing:paintThreedXYZ(graphics, x, y, z)
        local animationList = self.animationList
        local size = animationList:size()
        local animation = nil
        for index = 0, size - 1 do
            animation = animationList:get(index)
            animation:paintThreedXYZ(graphics, x, y, z)
        end
end
java_overload(GDPrimitiveDrawing, "paintThreedXYZ", 4, function(java_a1, java_a2, java_a3, java_a4) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "number" end, "ClassOrInterfaceType:Graphics,INT:,INT:,INT:")

return GDPrimitiveDrawing

