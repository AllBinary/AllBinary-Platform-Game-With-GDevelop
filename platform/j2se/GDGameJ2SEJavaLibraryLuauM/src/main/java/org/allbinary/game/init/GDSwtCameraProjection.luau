--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.init

local GDSwtCameraProjection = {}
JR.loaded["org.allbinary.game.init.GDSwtCameraProjection"] = GDSwtCameraProjection

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local Integer = JR.java_lazy("java.lang.Integer")
local Math = JR.java_lazy("java.lang.Math")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local Image = java_lazy("javax.microedition.lcdui.Image")
local GDCameraProjection = require("org.allbinary.game.layer.GDCameraProjection")
local GDUtil = java_lazy("org.allbinary.game.layout.GDUtil")
local Transform = java_lazy("org.eclipse.swt.graphics.Transform")
local ImageData = java_lazy("org.eclipse.swt.graphics.ImageData")
local SwtMutableImage = java_lazy("org.microemu.device.swt.SwtMutableImage")
local Display = java_lazy("org.eclipse.swt.widgets.Display")
local SwtDisplayGraphics = require("org.microemu.device.swt.SwtDisplayGraphics")
local WidthGraphics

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

-- class table GDSwtCameraProjection is declared before the requires
GDSwtCameraProjection.__index = GDSwtCameraProjection
GDSwtCameraProjection.className = "GDSwtCameraProjection"
GDSwtCameraProjection.javaClassName = "org.allbinary.game.init.GDSwtCameraProjection"
setmetatable(GDSwtCameraProjection, {__index = GDCameraProjection})
WidthGraphics = {}
    WidthGraphics.__index = WidthGraphics
    WidthGraphics.className = "WidthGraphics"
    WidthGraphics.javaClassName = "org.allbinary.game.init.GDSwtCameraProjection$WidthGraphics"
    setmetatable(WidthGraphics, {__index = SwtDisplayGraphics})
    GDSwtCameraProjection.WidthGraphics = WidthGraphics

    function WidthGraphics:_init_fields()
        if self.scale_pWidthGraphics == nil then self.scale_pWidthGraphics = 0.0 end
        if self.origin_pWidthGraphics == nil then self.origin_pWidthGraphics = 0 end
    end
    

    function WidthGraphics._jinit(self, graphics, scale, origin)
        java_super_init(SwtDisplayGraphics, self, graphics.g, graphics:getImage())
        WidthGraphics._init_fields(self)
            -- super(...) made self above
            self.scale_pWidthGraphics = scale
            self.origin_pWidthGraphics = origin
        return self
    end

    function WidthGraphics.new(...)
        local self = setmetatable({}, WidthGraphics)
        WidthGraphics._jinit(self, ...)
        return self
    end
    

    function WidthGraphics:drawImage(image, x, y, anchor)
            local sourceWidth = image:getWidth()
            local height = image:getHeight()
            local width = math.floor((sourceWidth + 0.0) * self.scale_pWidthGraphics + 0.5)
            if width <= 0 then
                return
            end
            local left = (((JR.add(self.origin_pWidthGraphics, math.floor((((((x - self.origin_pWidthGraphics) + 2147483648) % 4294967296 - 2147483648)) + 0.0) * self.scale_pWidthGraphics + 0.5))) + 2147483648) % 4294967296 - 2147483648)
            local dx = (function() if (JR.band(anchor, Graphics.RIGHT)) ~= 0 then return width else return (function() if (JR.band(anchor, Graphics.HCENTER)) ~= 0 then return luau_idiv(width, 2) else return 0 end end)() end end)()
            local dy = (function() if (JR.band(anchor, Graphics.BOTTOM)) ~= 0 then return height else return (function() if (JR.band(anchor, Graphics.VCENTER)) ~= 0 then return luau_idiv(height, 2) else return 0 end end)() end end)()
            self.g:drawImage(image:getImage(), 0, 0, sourceWidth, height, (((left - dx) + 2147483648) % 4294967296 - 2147483648), (((y - dy) + 2147483648) % 4294967296 - 2147483648), width, height)
    end
    java_overload(WidthGraphics, "drawImage", 4, function(java_a1, java_a2, java_a3, java_a4) return true and (java_a1 == nil or java_is(java_a1, "Image")) and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "number" end, "ClassOrInterfaceType:Image,INT:,INT:,INT:")


function GDSwtCameraProjection._jinit(self)
    java_super_init(GDCameraProjection, self)
    return self
end

function GDSwtCameraProjection.new()
    return GDSwtCameraProjection._jinit(setmetatable({}, GDSwtCameraProjection))
end


function GDSwtCameraProjection:readFrame(graphics, pixels, width, height)
        if not (java_instanceof(graphics, SwtDisplayGraphics)) then
            return false
        end
        local display = graphics
        if not (java_instanceof(display:getImage(), SwtMutableImage)) then
            return false
        end
        local image = display:getImage()
        if image:getWidth() < width or image:getHeight() < height then
            return false
        end
        local data = (image:getImage()):getImageData()
        if not (data.palette.isDirect) then
            return false
        end
        for y = 0, height - 1 do
            data:getPixels(0, y, width, pixels, luau_imul(y, width))
        end
        local red = data.palette.redMask
        local green = data.palette.greenMask
        local blue = data.palette.blueMask
        if red ~= 0xff0000 or green ~= 0xff00 or blue ~= 0xff then
            local r = require("java.lang.Integer").numberOfTrailingZeros(red)
            local g = require("java.lang.Integer").numberOfTrailingZeros(green)
            local b = require("java.lang.Integer").numberOfTrailingZeros(blue)
            for i = 0, luau_imul(width, height) - 1 do
                local pixel = pixels[i + 1]
                pixels[i + 1] = JR.bor(JR.bor((JR.lshift((JR.rshift((JR.band(pixel, red)), r)), 16)), (JR.lshift((JR.rshift((JR.band(pixel, green)), g)), 8))), (JR.rshift((JR.band(pixel, blue)), b)))
            end
        end
        return true
end
java_overload(GDSwtCameraProjection, "readFrame", 4, function(java_a1, java_a2, java_a3, java_a4) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) and (java_a2 == nil or (type(java_a2) == "table" and getmetatable(java_a2) == nil and (java_a2.jt == nil or java_a2.jt == "I") and (java_a2[1] == nil or math.type(java_a2[1]) == "integer"))) and type(java_a3) == "number" and type(java_a4) == "number" end, "ClassOrInterfaceType:Graphics,ArrayType:[INT:,INT:,INT:")


function GDSwtCameraProjection:viewport(graphics, x, y, scaleX, scaleY)
        if not (java_instanceof(graphics, SwtDisplayGraphics)) then
            return false
        end
        local transform = Transform.new(Display.getDefault())
        local try_ok, try_error, try_value = pcall(function()
            transform:setElements(scaleX, 0, 0, scaleY, x, y)
            local _ = (graphics).g:setTransform(transform)
        end)
        do -- finally
            transform:dispose()
        end
        if not try_ok then error(try_error, 0) end
        return true
end
java_overload(GDSwtCameraProjection, "viewport", 5, function(java_a1, java_a2, java_a3, java_a4, java_a5) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "number" and type(java_a5) == "number" end, "ClassOrInterfaceType:Graphics,INT:,INT:,FLOAT:,FLOAT:")


function GDSwtCameraProjection:supportsSliderRotation()
        return true
end
java_overload(GDSwtCameraProjection, "supportsSliderRotation", 0, nil, "")


function GDSwtCameraProjection:rotateSlider(graphics, zoom, angle, centerX, centerY)
        if not (java_instanceof(graphics, SwtDisplayGraphics)) then
            return
        end
        local matrix = Transform.new(Display.getDefault())
        local try_ok, try_error, try_value = pcall(function()
            local swt = graphics
            local util = GDUtil.getInstance()
            local scale = zoom
            matrix:setElements(scale, 0, 0, scale, luau_ldiv(util:SceneWindowWidth() * (1.0 - scale), 2), luau_ldiv(util:SceneWindowHeight() * (1.0 - scale), 2))
            matrix:translate(centerX, centerY)
            matrix:rotate(angle)
            matrix:translate((((-(centerX)) + 2147483648) % 4294967296 - 2147483648), (((-(centerY)) + 2147483648) % 4294967296 - 2147483648))
            swt.g:setTransform(matrix)
        end)
        do -- finally
            matrix:dispose()
        end
        if not try_ok then error(try_error, 0) end
end
java_overload(GDSwtCameraProjection, "rotateSlider", 5, function(java_a1, java_a2, java_a3, java_a4, java_a5) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "number" and type(java_a5) == "number" end, "ClassOrInterfaceType:Graphics,DOUBLE:,INT:,INT:,INT:")


function GDSwtCameraProjection:supportsWidthScale()
        return true
end
java_overload(GDSwtCameraProjection, "supportsWidthScale", 0, nil, "")


function GDSwtCameraProjection:scaleWidth(graphics, widthScale, originX)
        if not (java_instanceof(graphics, SwtDisplayGraphics)) then
            return graphics
        end
        return WidthGraphics.new(graphics, widthScale, originX)
end
java_overload(GDSwtCameraProjection, "scaleWidth", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:Graphics,FLOAT:,INT:")


function GDSwtCameraProjection:reflect(graphics, zoom, y, height)
        if not (java_instanceof(graphics, SwtDisplayGraphics)) then
            return
        end
        local matrix = Transform.new(Display.getDefault())
        local try_ok, try_error, try_value = pcall(function()
            local util = GDUtil.getInstance()
            local scale = zoom
            matrix:setElements(scale, 0, 0, -(scale), luau_ldiv(util:SceneWindowWidth() * (1.0 - scale), 2), JR.add(luau_ldiv(util:SceneWindowHeight() * (1.0 - scale), 2), (((((2 * y + height) + 2147483648) % 4294967296 - 2147483648)) + 0.0) * scale))
            local _ = (graphics).g:setTransform(matrix)
        end)
        do -- finally
            matrix:dispose()
        end
        if not try_ok then error(try_error, 0) end
end
java_overload(GDSwtCameraProjection, "reflect", 4, function(java_a1, java_a2, java_a3, java_a4) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "number" end, "ClassOrInterfaceType:Graphics,DOUBLE:,INT:,INT:")


function GDSwtCameraProjection:transform(graphics, zoom)
        if not (java_instanceof(graphics, SwtDisplayGraphics)) then
            return
        end
        local matrix = Transform.new(Display.getDefault())
        local try_ok, try_error, try_value = pcall(function()
            local util = GDUtil.getInstance()
            local scale = zoom
            matrix:setElements(scale, 0, 0, scale, luau_ldiv(util:SceneWindowWidth() * (1.0 - scale), 2), luau_ldiv(util:SceneWindowHeight() * (1.0 - scale), 2))
            local _ = (graphics).g:setTransform(matrix)
        end)
        do -- finally
            matrix:dispose()
        end
        if not try_ok then error(try_error, 0) end
end
java_overload(GDSwtCameraProjection, "transform", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) and type(java_a2) == "number" end, "ClassOrInterfaceType:Graphics,DOUBLE:")

return GDSwtCameraProjection

