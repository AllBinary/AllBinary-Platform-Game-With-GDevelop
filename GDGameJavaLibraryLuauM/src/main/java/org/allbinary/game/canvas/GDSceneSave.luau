--!nonstrict
local JR = require(("../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDSceneSave = {}
JR.loaded["org.allbinary.game.canvas.GDSceneSave"] = GDSceneSave

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
local Number = JR.java_lazy("java.lang.Number")
local Boolean = JR.java_lazy("java.lang.Boolean")
local Exception = JR.java_lazy("java.lang.Exception")
local ArrayList = java_lazy("java.util.ArrayList")
local HashMap = java_lazy("java.util.HashMap")
local GDGameLayer = java_lazy("org.allbinary.game.layer.GDGameLayer")
local GDObject = java_lazy("org.allbinary.game.layout.GDObject")
local AbeClientInformationInterface = java_lazy("org.allbinary.logic.system.security.licensing.AbeClientInformationInterface")
local JSONArray = java_lazy("org.json.me.JSONArray")
local JSONObject = java_lazy("org.json.me.JSONObject")
local GDExtensionObjectList = java_lazy("org.allbinary.game.canvas.GDExtensionObjectList")
local GDGlobals = java_lazy("org.allbinary.game.canvas.GDGlobals")
local GDInstructionState = java_lazy("org.allbinary.game.canvas.GDInstructionState")
local GDInstructionVariables = java_lazy("org.allbinary.game.canvas.GDInstructionVariables")
local GDSceneGlobals = java_lazy("org.allbinary.game.canvas.GDSceneGlobals")
local Profiles, Definition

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

-- Local save slots for primitive scene variables and sprite placements. 
-- class table GDSceneSave is declared before the requires
GDSceneSave.__index = GDSceneSave
GDSceneSave.className = "GDSceneSave"
GDSceneSave.javaClassName = "org.allbinary.game.canvas.GDSceneSave"
Profiles = {}
    Profiles.__index = Profiles
    Profiles.className = "Profiles"
    Profiles.javaClassName = "org.allbinary.game.canvas.GDSceneSave$Profiles"
    GDSceneSave.Profiles = Profiles

    function Profiles:_init_fields()
        if self.standard_pProfiles == nil then self.standard_pProfiles = false end
        if self.names_pProfiles == nil then self.names_pProfiles = nil end
    end
    

    function Profiles._jinit(self, standard, names)
        Profiles._init_fields(self)
            self.standard_pProfiles = standard
            self.names_pProfiles = names:split(",")
        return self
    end

    function Profiles.new(...)
        local self = setmetatable({}, Profiles)
        Profiles._jinit(self, ...)
        return self
    end
    

    function Profiles:allows(profile)
            for java_i_N66035, candidate in JR.each(profile:split(",")) do
                local value = string.match(candidate, "^%s*(.-)%s*$")
                if ((#value == 0) or require("allbinary_java").equals(GDSceneSave.DEFAULT, value)) and self.standard_pProfiles then
                    return true
                end
                if (#value == 0) then
                    continue
                end
                for java_i_N66218, name in JR.each(self.names_pProfiles) do
                    if (value == string.match(name, "^%s*(.-)%s*$")) then
                        return true
                    end
                end
            end
            return false
    end

Definition = {}
    Definition.__index = Definition
    Definition.className = "Definition"
    Definition.javaClassName = "org.allbinary.game.canvas.GDSceneSave$Definition"
    GDSceneSave.Definition = Definition

    function Definition:_init_fields()
        self.profiles_pDefinition = HashMap.new()
        self.types_pDefinition = HashMap.new()
        self.globals_pDefinition = ArrayList.new()
        self.locals_pDefinition = ArrayList.new()
    end

    function Definition._jinit(self)
        Definition._init_fields(self)
        return self
    end

    function Definition.new()
        return Definition._jinit(setmetatable({}, Definition))
    end
    

    function Definition:variable(name, global)
            if global then
                self.globals_pDefinition:add(name)
            else
                self.locals_pDefinition:add(name)
            end
    end
    

    function Definition:anyType(name, factory, standard, profiles)
            self.profiles_pDefinition:put(name, Profiles.new(standard, profiles))
            self.types_pDefinition:put(name, factory)
    end


function GDSceneSave:_init_fields()
    self.settings_pGDSceneSave = HashMap.new()
    self.saveFrame_pGDSceneSave = -(1)
    self.loadFrame_pGDSceneSave = -(1)
    self.lastSave_pGDSceneSave = -(1)
    self.lastLoad_pGDSceneSave = -(1)
    if self.saved_pGDSceneSave == nil then self.saved_pGDSceneSave = false end
    if self.loaded_pGDSceneSave == nil then self.loaded_pGDSceneSave = false end
end

function GDSceneSave._jinit(self)
    GDSceneSave._init_fields(self)
    return self
end

function GDSceneSave.new()
    return GDSceneSave._jinit(setmetatable({}, GDSceneSave))
end


function GDSceneSave:clear()
        self.saveFrame_pGDSceneSave = -(1)
        self.loadFrame_pGDSceneSave = -(1)
        self.lastSave_pGDSceneSave = -(1)
        self.lastLoad_pGDSceneSave = -(1)
        self.settings_pGDSceneSave:clear()
end


function GDSceneSave:configure(name, standard, profiles)
        self.settings_pGDSceneSave:put(name, Profiles.new(standard, profiles))
end


function GDSceneSave:completed(save, success, frame)
        return (function() if save then return self.saveFrame_pGDSceneSave == frame and self.saved_pGDSceneSave == success else return self.loadFrame_pGDSceneSave == frame and self.loaded_pGDSceneSave == success end end)()
end


function GDSceneSave:elapsed(save, now)
        local then_ = (function() if save then return self.lastSave_pGDSceneSave else return self.lastLoad_pGDSceneSave end end)()
        return (function() if then_ < 0 then return -(1) else return ((now - then_) + 0.0) * 0.001 end end)()
end


function GDSceneSave:allowed(variable, profile)
        if self.settings_pGDSceneSave:containsKey(variable) then
            return self.settings_pGDSceneSave:get(variable):allows(profile)
        end
        return (#profile == 0) or require("allbinary_java").equals(GDSceneSave.DEFAULT, profile)
end


-- throws Exception
function GDSceneSave:variables(vars, scope, names, profile, data, save)
        for java_i_N68315, name in JR.each(names) do
            if not (self:allowed(name, profile)) then
                continue
            end
            if save then
                local value = vars:get(scope, name)
                if JR.instanceof_lang(value, "Number") or JR.instanceof_lang(value, "String") or JR.instanceof_lang(value, "Boolean") then
                    data:put(name, value)
                end
            elseif data:has(name) then
                vars:set(scope, name, data:get(name))
            end
        end
end


-- throws Exception
function GDSceneSave.capture(factory)
        local records = JSONArray.new()
        do
            local i = 0
            while i < factory.instances:size() do
            local layer = factory.instances:get(i)
            if layer:isDestroyed() then
                i = i + (1); continue
            end
            local anyType = layer.gdObject
            local row = JSONObject.new()
            row:put("x", anyType:X())
            row:put("y", anyType:Y())
            row:put("angle", anyType:Angle())
            row:put("animation", anyType.animation)
            row:put("z", anyType.zOrder)
            row:put("layer", anyType.gdLayerName)
            row:put("visible", layer:isVisible())
            records:put(row)
            i = i + (1)
            end
        end
        return records
end


-- throws Exception
function GDSceneSave.restore(state, factory, records)
        do
            local i = factory.instances:size() - 1
            while i >= records:length() do
            local _ = (factory.instances:get(i)):setDestroyed(true)
            i = i - (1)
            end
        end
        do
            local i = 0
            while i < records:length() do
            local row = records:getJSONObject(i)
            local x = row:getInt("x")
            local y = row:getInt("y")
            local layerName = row:getString("layer")
            local layer = (function() if i < factory.instances:size() then return factory.instances:get(i) else return factory:create(state, x, y, layerName) end end)()
            local anyType = layer.gdObject
            anyType.gdLayerName = layerName
            anyType.zOrder = row:getInt("z")
            layer:setPosition(x, y, anyType.zOrder)
            layer:updateGDObject(0)
            if anyType:setAnimationByIndex(row:getInt("animation")) then
                layer:resetAnimation()
            end
            anyType:setAngle((JR.band(row:getInt("angle") + 0x8000, 0xFFFF) - 0x8000), layer)
            if state:hasPhysics() then
                state:physics():restorePlacement(layer)
            end
            layer:setVisible(row:getBoolean("visible"))
            i = i + (1)
            end
        end
end


function GDSceneSave:run(state, scene, globals, definition, slot, profile, save, client)
        local name = "GDState_" .. JR.to_string(slot:replace("/", "_"):replace("\\", "_"))
        local try_ok, try_error, try_value = pcall(function()
            local data = nil
            if save then
                data = JSONObject.new()
                data:put("globals", JSONObject.new())
                data:put("scene", JSONObject.new())
                data:put("sprites", JSONObject.new())
            else
                data = state:load(name, client, false):getJSONObject("snapshot"):getJSONObject("value")
            end
            self:variables(state.variables, globals, definition.globals, profile, data:getJSONObject("globals"), save)
            self:variables(state.variables, scene, definition.locals, profile, data:getJSONObject("scene"), save)
            local sprites = data:getJSONObject("sprites")
            for java_i_N71557, type in JR.each(definition.types:keySet()) do
                if not (definition.profiles:get(type):allows(profile)) then
                    continue
                end
                local factory = definition.types:get(type)
                if save then
                    sprites:put(type, GDSceneSave.capture(factory))
                elseif sprites:has(type) then
                    GDSceneSave.restore(state, factory, sprites:getJSONArray(type))
                end
            end
            if save then
                state:storeValue(name, JSONObject.new(), "snapshot", data, client)
                self.lastSave_pGDSceneSave = state:sceneTime()
                self.saved_pGDSceneSave = true
            else
                self.lastLoad_pGDSceneSave = state:sceneTime()
                self.loaded_pGDSceneSave = true
            end
        end)
        if not try_ok then
            try_error = JR.throwable(try_error)
            if JR.catches(try_error, "Exception") then
                try_ok = true
                local failure = try_error
            if save then
                self.saved_pGDSceneSave = false
            else
                self.loaded_pGDSceneSave = false
            end
            end
        end
        if not try_ok then error(try_error, 0) end
        if save then
            self.saveFrame_pGDSceneSave = state:frameIndex()
        else
            self.loadFrame_pGDSceneSave = state:frameIndex()
        end
        return (function() if save then return self.saved_pGDSceneSave else return self.loaded_pGDSceneSave end end)()
end

GDSceneSave.DEFAULT = "default"

return GDSceneSave

