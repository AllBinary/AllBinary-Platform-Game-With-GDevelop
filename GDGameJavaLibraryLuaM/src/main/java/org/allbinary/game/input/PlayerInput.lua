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
-- package org.allbinary.game.input

local PlayerInput = {}
package.loaded["org.allbinary.game.input.PlayerInput"] = PlayerInput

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

local DownKeyEventListenerInterface = java_lazy("org.allbinary.game.input.event.DownKeyEventListenerInterface")
local UpKeyEventListenerInterface = java_lazy("org.allbinary.game.input.event.UpKeyEventListenerInterface")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local PlayerGameInput = require("org.allbinary.game.input.PlayerGameInput")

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

local java_super_found = setmetatable({}, {__mode = "k"})
local function java_super(class, name, count)
    local byName = java_super_found[class]
    local byCount = byName and byName[name]
    local found = byCount and byCount[count]
    if found ~= nil then return found end
    local mangled = name .. "_j" .. count
    local current = class
    while type(current) == "table" do
        local method = rawget(current, mangled)
        if method == nil then
            method = rawget(current, name)
            if method ~= nil and method == rawget(current, name .. "__jdispatcher") then method = nil end
        end
        if method ~= nil then found = method break end
        local parent = getmetatable(current)
        local index = parent and parent.__index
        if index == current then index = nil end
        current = index
    end
    if found == nil then return class[name] end
    if byName == nil then byName = {} java_super_found[class] = byName end
    if byCount == nil then byCount = {} byName[name] = byCount end
    byCount[count] = found
    return found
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

-- class table PlayerInput is declared before the requires
PlayerInput.__index = PlayerInput
PlayerInput.className = "PlayerInput"
PlayerInput.javaClassName = "org.allbinary.game.input.PlayerInput"
setmetatable(PlayerInput, {__index = PlayerGameInput})
PlayerInput.java_implements = " DownKeyEventListenerInterface UpKeyEventListenerInterface "
PlayerInput.java_interfaces = function() return {DownKeyEventListenerInterface, UpKeyEventListenerInterface} end

function PlayerInput:_init_fields()
    if self.keyEventList_pPlayerInput == nil then self.keyEventList_pPlayerInput = nil end
    if self.removalKeyEventList_pPlayerInput == nil then self.removalKeyEventList_pPlayerInput = nil end
end


function PlayerInput._jinit(self, keyEventList, removalKeyEventList, gameKeyEventList, removalGameKeyEventList, playerInputId)
    java_super_init(PlayerGameInput, self, gameKeyEventList, removalGameKeyEventList, playerInputId)
    PlayerInput._init_fields(self)
        -- super(...) made self above
        self.keyEventList_pPlayerInput = keyEventList
        self.removalKeyEventList_pPlayerInput = removalKeyEventList
    return self
end

function PlayerInput.new(...)
    local self = setmetatable({}, PlayerInput)
    PlayerInput._jinit(self, ...)
    return self
end


function PlayerInput:onDownKey(keyInteger)
        if require("allbinary_java").number_value(keyInteger, "intValue") > 0 then
            self:addKey(keyInteger)
        else
        end
end
java_overload(PlayerInput, "onDownKey", 1, function(java_a1) return true and (java_a1 == nil or math.type(java_a1) == "integer") end, "ClassOrInterfaceType:Integer")


function PlayerInput:onUpKeyEvent(keyInteger)
        if require("allbinary_java").number_value(keyInteger, "intValue") > 0 then
            self:addKeyForRemoval(keyInteger)
        else
        end
end
java_overload(PlayerInput, "onUpKeyEvent", 1, function(java_a1) return true and (java_a1 == nil or math.type(java_a1) == "integer") end, "ClassOrInterfaceType:Integer")


function PlayerInput:addKey(keyInteger)
        if self.isRemoveDuplicateKeyPresses and self.keyEventList_pPlayerInput:contains(keyInteger) then
            return
        end
        if not rawequal(keyInteger, nil) then
            self.keyEventList_pPlayerInput:add(keyInteger)
        else
            self.logUtil:putF("Danger Passed Null KeyEvent", self, self.commonStrings.ADD)
        end
end
java_overload(PlayerInput, "addKey", 1, function(java_a1) return true and (java_a1 == nil or math.type(java_a1) == "integer") end, "ClassOrInterfaceType:Integer")


function PlayerInput:addKeyForRemoval(keyInteger)
        self.removalKeyEventList_pPlayerInput:add(keyInteger)
end
java_overload(PlayerInput, "addKeyForRemoval", 1, function(java_a1) return true and (java_a1 == nil or math.type(java_a1) == "integer") end, "ClassOrInterfaceType:Integer")


function PlayerInput:isKeyForRemoval(keyInteger)
        return self.removalKeyEventList_pPlayerInput:contains(keyInteger)
end
java_overload(PlayerInput, "isKeyForRemoval", 1, function(java_a1) return true and (java_a1 == nil or math.type(java_a1) == "integer") end, "ClassOrInterfaceType:Integer")


function PlayerInput:clear()
        java_super(PlayerGameInput, "clear", 0)(self)
        self.keyEventList_pPlayerInput:clear()
end
java_overload(PlayerInput, "clear", 0, nil, "")


function PlayerInput:removeNonAIInputGameKeyEvents()
        java_super(PlayerGameInput, "removeNonAIInputGameKeyEvents", 0)(self)
        local list = self.keyEventList_pPlayerInput
        do
            local index = list:size()
            while (function() index = index - 1 return index end)() >= 0 do
            list:removeAt(index)
            end
        end
end
java_overload(PlayerInput, "removeNonAIInputGameKeyEvents", 0, nil, "")


function PlayerInput:update()
        java_super(PlayerGameInput, "update", 0)(self)
        local removeList = self.removalKeyEventList_pPlayerInput
        local list = self.keyEventList_pPlayerInput
        local size = removeList:size()
        for index = 0, size - 1 do
            local anyType = removeList.objectArray[index + 1]
            do
                local index2 = list:size()
                while (function() index2 = index2 - 1 return index2 end)() >= 0 do
                if rawequal(list.objectArray[index2 + 1], anyType) then
                    list:removeAt(index2)
                end
                end
            end
        end
        removeList:clear()
end
java_overload(PlayerInput, "update", 0, nil, "")

return PlayerInput

