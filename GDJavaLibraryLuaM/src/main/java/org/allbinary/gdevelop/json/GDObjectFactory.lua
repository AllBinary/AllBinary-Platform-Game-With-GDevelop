-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json

local GDObjectFactory = {}
package.loaded["org.allbinary.gdevelop.json.GDObjectFactory"] = GDObjectFactory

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

local GDParticleSystemParticleEmitterObject = java_lazy("org.allbinary.gdevelop.extensions.builtin.sprite.GDParticleSystemParticleEmitterObject")
local GDSpriteObject = java_lazy("org.allbinary.gdevelop.extensions.builtin.sprite.GDSpriteObject")
local GDTileMapObject = java_lazy("org.allbinary.gdevelop.extensions.builtin.sprite.GDTileMapObject")
local JSONObject = java_lazy("org.json.JSONObject")
local GDObject = java_lazy("org.allbinary.gdevelop.json.GDObject")
local GDProjectStrings = java_lazy("org.allbinary.gdevelop.json.GDProjectStrings")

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

-- class table GDObjectFactory is declared before the requires
GDObjectFactory.__index = GDObjectFactory
GDObjectFactory.className = "GDObjectFactory"
GDObjectFactory.javaClassName = "org.allbinary.gdevelop.json.GDObjectFactory"

function GDObjectFactory:_init_fields()
    self.SPRITE_pGDObjectFactory = "Sprite"
    self.TILE_MAP_pGDObjectFactory = "TileMap::TileMap"
    self.PARTICLE_SYSTEM_PARTICLE_EMITTER_pGDObjectFactory = "ParticleSystem::ParticleEmitter"
end

function GDObjectFactory._jinit(self)
    GDObjectFactory._init_fields(self)
    return self
end

function GDObjectFactory.new()
    return GDObjectFactory._jinit(setmetatable({}, GDObjectFactory))
end


function GDObjectFactory.getInstance()
        return GDObjectFactory.instance_f
end


function GDObjectFactory:create(jsonObject)
        local gdProjectStrings = GDProjectStrings.getInstance()
        local type = jsonObject:getString(gdProjectStrings.TYPE)
        if rawequal(((type < self.SPRITE_pGDObjectFactory and -1) or (type > self.SPRITE_pGDObjectFactory and 1) or 0), 0) then
            return GDSpriteObject.new(self.SPRITE_pGDObjectFactory, jsonObject)
        elseif rawequal(((type < self.PARTICLE_SYSTEM_PARTICLE_EMITTER_pGDObjectFactory and -1) or (type > self.PARTICLE_SYSTEM_PARTICLE_EMITTER_pGDObjectFactory and 1) or 0), 0) then
            return GDParticleSystemParticleEmitterObject.new(self.PARTICLE_SYSTEM_PARTICLE_EMITTER_pGDObjectFactory, jsonObject)
        elseif rawequal(((type < self.TILE_MAP_pGDObjectFactory and -1) or (type > self.TILE_MAP_pGDObjectFactory and 1) or 0), 0) then
            return GDTileMapObject.new(self.TILE_MAP_pGDObjectFactory, jsonObject)
        else
            return GDObject.new(type, jsonObject)
        end
end

GDObjectFactory.instance_f = GDObjectFactory.new()

return GDObjectFactory

