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

local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local Animation = require("org.allbinary.animation.Animation")
local ARectangleFilledAnimation = java_lazy("org.allbinary.animation.vector.ARectangleFilledAnimation")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local CircularIndexUtil = java_lazy("org.allbinary.util.CircularIndexUtil")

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

-- class table GDPrimitiveDrawing is declared before the requires
GDPrimitiveDrawing.__index = GDPrimitiveDrawing
GDPrimitiveDrawing.className = "GDPrimitiveDrawing"
GDPrimitiveDrawing.javaClassName = "org.allbinary.game.layer.GDPrimitiveDrawing"
setmetatable(GDPrimitiveDrawing, {__index = Animation})

function GDPrimitiveDrawing:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.animationListArray = {BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new(), BasicArrayListD.new()}
    self.circularIndexUtil_pGDPrimitiveDrawing = CircularIndexUtil.createInstance((self.animationListArray.n or #self.animationListArray))
    self.colorAnimationInUseList = BasicArrayListD.new()
    self.colorAnimationCacheList = BasicArrayListD.new()
    self.aRetangleFilledAnimationInUseList = BasicArrayListD.new()
    self.aRetangleFilledAnimationCacheList = BasicArrayListD.new()
    self.animationList = self.animationListArray[(self.animationListArray.n or #self.animationListArray) - 1 + 1]
end

function GDPrimitiveDrawing._jinit(self)
    java_super_init(Animation, self)
    GDPrimitiveDrawing._init_fields(self)
    return self
end

function GDPrimitiveDrawing.new()
    return GDPrimitiveDrawing._jinit(setmetatable({}, GDPrimitiveDrawing))
end


function GDPrimitiveDrawing:nextFrame()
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
            rectangleFilledAnimation:setWidth(x2 - x)
            rectangleFilledAnimation:setHeight(y2 - y)
            self.animationListArray[self.circularIndexUtil_pGDPrimitiveDrawing:getIndex() + 1]:add(rectangleFilledAnimation)
            self.aRetangleFilledAnimationInUseList:add(rectangleFilledAnimation)
        else
            local rectangleFilledAnimation = self.aRetangleFilledAnimationCacheList:removeAt(self.aRetangleFilledAnimationCacheList:size() - 1)
            rectangleFilledAnimation.x = x
            rectangleFilledAnimation.y = y
            rectangleFilledAnimation:setWidth(x2 - x)
            rectangleFilledAnimation:setHeight(y2 - y)
            self.animationListArray[self.circularIndexUtil_pGDPrimitiveDrawing:getIndex() + 1]:add(rectangleFilledAnimation)
            self.aRetangleFilledAnimationInUseList:add(rectangleFilledAnimation)
        end
end
java_overload(GDPrimitiveDrawing, "addFillRectangle", 4, function(java_a1, java_a2, java_a3, java_a4) return true and type(java_a1) == "number" and type(java_a2) == "number" and type(java_a3) == "number" and type(java_a4) == "number" end, "INT:,INT:,INT:,INT:")


function GDPrimitiveDrawing:paintXY(graphics, x, y)
        local animationList = self.animationList
        local size = animationList:size()
        for index = 0, size - 1 do
            ;(animationList:get(index)):paintXY(graphics, x, y)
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

