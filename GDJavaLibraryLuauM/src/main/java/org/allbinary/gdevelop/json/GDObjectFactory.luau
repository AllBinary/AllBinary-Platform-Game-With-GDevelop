--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json

local GDObjectFactory = {}
JR.loaded["org.allbinary.gdevelop.json.GDObjectFactory"] = GDObjectFactory

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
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
        if ((type < self.SPRITE_pGDObjectFactory and -1) or (type > self.SPRITE_pGDObjectFactory and 1) or 0) == 0 then
            return GDSpriteObject.new(self.SPRITE_pGDObjectFactory, jsonObject)
        elseif ((type < self.PARTICLE_SYSTEM_PARTICLE_EMITTER_pGDObjectFactory and -1) or (type > self.PARTICLE_SYSTEM_PARTICLE_EMITTER_pGDObjectFactory and 1) or 0) == 0 then
            return GDParticleSystemParticleEmitterObject.new(self.PARTICLE_SYSTEM_PARTICLE_EMITTER_pGDObjectFactory, jsonObject)
        elseif ((type < self.TILE_MAP_pGDObjectFactory and -1) or (type > self.TILE_MAP_pGDObjectFactory and 1) or 0) == 0 then
            return GDTileMapObject.new(self.TILE_MAP_pGDObjectFactory, jsonObject)
        else
            return GDObject.new(type, jsonObject)
        end
end

GDObjectFactory.instance_f = GDObjectFactory.new()

return GDObjectFactory

