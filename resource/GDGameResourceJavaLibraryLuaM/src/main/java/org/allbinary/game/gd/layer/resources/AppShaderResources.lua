-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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
-- package org.allbinary.game.gd.layer.resources

local AppShaderResources = {}
package.loaded["org.allbinary.game.gd.layer.resources.AppShaderResources"] = AppShaderResources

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

-- class table AppShaderResources is declared before the requires
AppShaderResources.__index = AppShaderResources
AppShaderResources.className = "AppShaderResources"
AppShaderResources.javaClassName = "org.allbinary.game.gd.layer.resources.AppShaderResources"

function AppShaderResources:_init_fields()
    self.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER = "like2_fixed_pipeline_lighting_vertex_shader_glsl"
    self.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER = "like2_fixed_pipeline_lighting_fragment_shader_glsl"
    self.VERTEX_ARRAY_pAppShaderResources = {self.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER}
    self.FRAGMENT_ARRAY_pAppShaderResources = {self.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER}
end

function AppShaderResources._jinit(self)
    AppShaderResources._init_fields(self)
    return self
end

function AppShaderResources.new()
    return AppShaderResources._jinit(setmetatable({}, AppShaderResources))
end


function AppShaderResources.getInstance()
        return AppShaderResources.instance_f
end


function AppShaderResources:getVertexShader(shaderIndex)
        return self.VERTEX_ARRAY_pAppShaderResources[shaderIndex + 1]
end


function AppShaderResources:getFragmentShader(shaderIndex)
        return self.FRAGMENT_ARRAY_pAppShaderResources[shaderIndex + 1]
end

AppShaderResources.instance_f = AppShaderResources.new()

return AppShaderResources

