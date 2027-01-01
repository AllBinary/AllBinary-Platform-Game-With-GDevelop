--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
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
-- package org.allbinary.game.canvas

local GDVariableNameUtil = {}
JR.loaded["org.allbinary.game.canvas.GDVariableNameUtil"] = GDVariableNameUtil

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Number = JR.java_lazy("java.lang.Number")
local Boolean = JR.java_lazy("java.lang.Boolean")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")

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

-- class table GDVariableNameUtil is declared before the requires
GDVariableNameUtil.__index = GDVariableNameUtil
GDVariableNameUtil.className = "GDVariableNameUtil"
GDVariableNameUtil.javaClassName = "org.allbinary.game.canvas.GDVariableNameUtil"

function GDVariableNameUtil:_init_fields()
    self.NOT_FOUND = NullUtil.getInstance().NULL_OBJECT
end


function GDVariableNameUtil.getInstance()
        return GDVariableNameUtil.instance_f
end


function GDVariableNameUtil._jinit(self)
    GDVariableNameUtil._init_fields(self)
    return self
end

function GDVariableNameUtil.new(...)
    local self = setmetatable({}, GDVariableNameUtil)
    GDVariableNameUtil._jinit(self, ...)
    return self
end


function GDVariableNameUtil:convert_j2_1(old, value)
        return (function() if JR.instanceof_lang(value, "Number") then return require("allbinary_java").number_value((value), "intValue") else return old end end)()
end


function GDVariableNameUtil:convert_j2_2(old, value)
        return (function() if JR.instanceof_lang(value, "Number") then return require("allbinary_java").number_value((value), "longValue") else return old end end)()
end


function GDVariableNameUtil:convert_j2_3(old, value)
        return (function() if JR.instanceof_lang(value, "Number") then return ((value) + 0.0) else return old end end)()
end


function GDVariableNameUtil:convert_j2_4(old, value)
        return (function() if JR.instanceof_lang(value, "Number") then return ((value) + 0.0) else return old end end)()
end


function GDVariableNameUtil:convert_j2_5(old, value)
        return (function() if JR.instanceof_lang(value, "Boolean") then return (value) else return old end end)()
end


function GDVariableNameUtil:arrayValue(current, value)
        if value ~= nil and rawequal(getmetatable(current), getmetatable(value)) then
            return value
        end
        return current
end


function GDVariableNameUtil:convert_j2_6(old, value)
        return tostring(value)
end
function GDVariableNameUtil:convert(...)
    local count = select("#", ...)
    if count == 2 then return self:convert_j2(...) end
    error("No method convert takes " .. count .. " arguments")
end
GDVariableNameUtil.convert__jdispatcher = GDVariableNameUtil.convert
function GDVariableNameUtil:convert_j2(...)
    local java_a1, java_a2 = ...
    if true and math.type(java_a1) == "integer" then return GDVariableNameUtil.convert_j2_1(self, ...) end
    if true and math.type(java_a1) == "integer" then return GDVariableNameUtil.convert_j2_2(self, ...) end
    if true and type(java_a1) == "number" then return GDVariableNameUtil.convert_j2_3(self, ...) end
    if true and type(java_a1) == "number" then return GDVariableNameUtil.convert_j2_4(self, ...) end
    if true and type(java_a1) == "boolean" then return GDVariableNameUtil.convert_j2_5(self, ...) end
    return GDVariableNameUtil.convert_j2_6(self, ...)
end

GDVariableNameUtil.instance_f = GDVariableNameUtil.new()

return GDVariableNameUtil

