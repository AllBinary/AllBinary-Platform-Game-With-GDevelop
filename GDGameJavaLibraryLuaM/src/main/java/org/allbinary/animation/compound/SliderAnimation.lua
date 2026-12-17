--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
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
-- package org.allbinary.animation.compound

local SliderAnimation = {}
package.loaded["org.allbinary.animation.compound.SliderAnimation"] = SliderAnimation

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
local J2MEUtil = java_lazy("org.allbinary.J2MEUtil")
local Animation = java_lazy("org.allbinary.animation.Animation")
local AnimationBehavior = java_lazy("org.allbinary.animation.AnimationBehavior")
local IndexedAnimation = require("org.allbinary.animation.IndexedAnimation")
local CustomTextAnimation = java_lazy("org.allbinary.animation.text.CustomTextAnimation")
local SWTUtil = java_lazy("org.allbinary.game.layer.SWTUtil")
local PrimitiveIntUtil = java_lazy("org.allbinary.logic.math.PrimitiveIntUtil")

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

--Similar to ScollBar
-- class table SliderAnimation is declared before the requires
SliderAnimation.__index = SliderAnimation
SliderAnimation.className = "SliderAnimation"
SliderAnimation.javaClassName = "org.allbinary.animation.compound.SliderAnimation"
setmetatable(SliderAnimation, {__index = IndexedAnimation})

function SliderAnimation:_init_fields()
    if self.animationInterfaceArray_pSliderAnimation == nil then self.animationInterfaceArray_pSliderAnimation = nil end
    if self.width_pSliderAnimation == nil then self.width_pSliderAnimation = 0 end
    if self.height_pSliderAnimation == nil then self.height_pSliderAnimation = 0 end
    if self.dx_pSliderAnimation == nil then self.dx_pSliderAnimation = 0 end
    if self.value_pSliderAnimation == nil then self.value_pSliderAnimation = 0 end
    if self.hasFocus_f == nil then self.hasFocus_f = false end
end


function SliderAnimation._jinit(self, animationInterfaceArray, width, height, animationBehavior)
    java_super_init(IndexedAnimation, self, animationBehavior)
    SliderAnimation._init_fields(self)
        -- super(...) made self above
        self.animationInterfaceArray_pSliderAnimation = animationInterfaceArray
        self.dx_pSliderAnimation = self.animationInterfaceArray_pSliderAnimation[4]:getDx()
        self.width_pSliderAnimation = width
        self.height_pSliderAnimation = height
        local animation = self.animationInterfaceArray_pSliderAnimation[5]
        if SWTUtil.isSWT then
            local h = self:dxhack()
            animation:setDy(java_idiv(-(h), 3) * 2)
        else
            local h = self:dxhack()
            animation:setDy(-(h) + (java_idiv(h, 10)))
        end
    return self
end

function SliderAnimation.new(...)
    local self = setmetatable({}, SliderAnimation)
    SliderAnimation._jinit(self, ...)
    return self
end


function SliderAnimation:dxhack()
        if J2MEUtil.isHTML() then
            return java_idiv(self.height_pSliderAnimation * 2, 3)
        else
            return self.height_pSliderAnimation
        end
end
java_overload(SliderAnimation, "dxhack", 0, nil, "")


function SliderAnimation:setFrame(frameIndex)
        do
            local index = (self.animationInterfaceArray_pSliderAnimation.n or #self.animationInterfaceArray_pSliderAnimation)
            while (function() index = index - 1 return index end)() >= 0 do
            self.animationInterfaceArray_pSliderAnimation[index + 1]:setFrame(frameIndex)
            end
        end
end
java_overload(SliderAnimation, "setFrame", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function SliderAnimation:getFrame()
        return self.animationInterfaceArray_pSliderAnimation[1]:getFrame()
end
java_overload(SliderAnimation, "getFrame", 0, nil, "")


function SliderAnimation:getSize()
        return self.animationInterfaceArray_pSliderAnimation[1]:getSize()
end
java_overload(SliderAnimation, "getSize", 0, nil, "")


function SliderAnimation:previousFrame()
        do
            local index = (self.animationInterfaceArray_pSliderAnimation.n or #self.animationInterfaceArray_pSliderAnimation)
            while (function() index = index - 1 return index end)() >= 0 do
            self.animationInterfaceArray_pSliderAnimation[index + 1]:previousFrame()
            end
        end
end
java_overload(SliderAnimation, "previousFrame", 0, nil, "")


function SliderAnimation:setSequence(sequence)
end
java_overload(SliderAnimation, "setSequence", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and (java_a1.jt == nil or java_a1.jt == "I") and (java_a1[1] == nil or math.type(java_a1[1]) == "integer"))) end, "ArrayType:[INT:")


function SliderAnimation:getSequence()
        return PrimitiveIntUtil.getArrayInstance()
end
java_overload(SliderAnimation, "getSequence", 0, nil, "")


-- throws Exception
function SliderAnimation:nextFrame()
        do
            local index = (self.animationInterfaceArray_pSliderAnimation.n or #self.animationInterfaceArray_pSliderAnimation)
            while (function() index = index - 1 return index end)() >= 0 do
            self.animationInterfaceArray_pSliderAnimation[index + 1]:nextFrame()
            end
        end
end
java_overload(SliderAnimation, "nextFrame", 0, nil, "")


function SliderAnimation:paintXY(graphics, x, y)
        local size = (self.animationInterfaceArray_pSliderAnimation.n or #self.animationInterfaceArray_pSliderAnimation)
        for index = 0, size - 1 do
            self.animationInterfaceArray_pSliderAnimation[index + 1]:paintXY(graphics, x, y)
        end
end
java_overload(SliderAnimation, "paintXY", 3, function(java_a1, java_a2, java_a3) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) and type(java_a2) == "number" and type(java_a3) == "number" end, "ClassOrInterfaceType:Graphics,INT:,INT:")


function SliderAnimation:paintThreedXYZ(graphics, x, y, z)
        local size = (self.animationInterfaceArray_pSliderAnimation.n or #self.animationInterfaceArray_pSliderAnimation)
        for index = 0, size - 1 do
            self.animationInterfaceArray_pSliderAnimation[index + 1]:paintThreedXYZ(graphics, x, y, z)
        end
end
java_overload(SliderAnimation, "paintThreedXYZ", 4, function(java_a1, java_a2, java_a3, java_a4) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "number" end, "ClassOrInterfaceType:Graphics,INT:,INT:,INT:")


function SliderAnimation:getAnimationInterfaceArray()
        return self.animationInterfaceArray_pSliderAnimation
end
java_overload(SliderAnimation, "getAnimationInterfaceArray", 0, nil, "")


function SliderAnimation:setAnimationInterfaceArray(animationInterfaceArray)
        self.animationInterfaceArray_pSliderAnimation = animationInterfaceArray
end
java_overload(SliderAnimation, "setAnimationInterfaceArray", 1, function(java_a1) return true and (java_a1 == nil or (type(java_a1) == "table" and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == "table"))) end, "ArrayType:[ClassOrInterfaceType:IndexedAnimation")


function SliderAnimation:setValue(value)
        if value >= 0 and value < 101 then
            self.value_pSliderAnimation = value
            local newDx = self.dx_pSliderAnimation + (java_idiv(value * self.width_pSliderAnimation, 100))
            self.animationInterfaceArray_pSliderAnimation[4]:setDx(newDx)
            local customTextAnimation = (self.animationInterfaceArray_pSliderAnimation[5])
            customTextAnimation:setText(tostring(self.value_pSliderAnimation))
            customTextAnimation:setDx(newDx + (java_idiv(self:getThumbWidth(), 2)) - (java_div(customTextAnimation:getWidth(), 2)))
        end
end
java_overload(SliderAnimation, "setValue", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function SliderAnimation:setValue2(thumbX)
        local usedThumbX = thumbX
        local maxX = self.width_pSliderAnimation
        if thumbX >= self.dx_pSliderAnimation and thumbX < self.dx_pSliderAnimation + self.width_pSliderAnimation then
        elseif thumbX < 0 then
            usedThumbX = 0
        elseif thumbX > maxX then
            usedThumbX = maxX
        end
        local value = (java_idiv(100 * usedThumbX, self.width_pSliderAnimation))
        if value > 100 then
            value = 100
        end
        self:setValue(value)
end
java_overload(SliderAnimation, "setValue2", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function SliderAnimation:getThumbDx()
        return self.animationInterfaceArray_pSliderAnimation[4]:getDx()
end
java_overload(SliderAnimation, "getThumbDx", 0, nil, "")


function SliderAnimation:getThumbWidth()
        return self.animationInterfaceArray_pSliderAnimation[4]:getWidth()
end
java_overload(SliderAnimation, "getThumbWidth", 0, nil, "")


function SliderAnimation:getValue()
        return self.value_pSliderAnimation
end
java_overload(SliderAnimation, "getValue", 0, nil, "")


function SliderAnimation:setFocus(hasFocus)
        self.hasFocus_f = hasFocus
end
java_overload(SliderAnimation, "setFocus", 1, function(java_a1) return true and type(java_a1) == "boolean" end, "BOOLEAN:")

return SliderAnimation

