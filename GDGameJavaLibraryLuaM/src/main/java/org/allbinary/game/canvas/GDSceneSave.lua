-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas

local GDSceneSave = {}
package.loaded["org.allbinary.game.canvas.GDSceneSave"] = GDSceneSave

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

-- Local save slots for primitive scene variables and sprite placements. 
-- class table GDSceneSave is declared before the requires
GDSceneSave.__index = GDSceneSave
GDSceneSave.className = "GDSceneSave"
GDSceneSave.javaClassName = "org.allbinary.game.canvas.GDSceneSave"
local Profiles = {}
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
            for java_i_N66035, candidate in require("allbinary_java").each(profile:split(",")) do
                do
                local value = string.match(candidate, "^%s*(.-)%s*$")
                if ((#value == 0) or (GDSceneSave.DEFAULT == value)) and self.standard_pProfiles then
                    return true
                end
                if (#value == 0) then
                    goto continue_N66035
                end
                for java_i_N66218, name in require("allbinary_java").each(self.names_pProfiles) do
                    if (value == string.match(name, "^%s*(.-)%s*$")) then
                        return true
                    end
                end
                end
                ::continue_N66035::
            end
            return false
    end

local Definition = {}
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
        return (function() if save then return rawequal(self.saveFrame_pGDSceneSave, frame) and rawequal(self.saved_pGDSceneSave, success) else return rawequal(self.loadFrame_pGDSceneSave, frame) and rawequal(self.loaded_pGDSceneSave, success) end end)()
end


function GDSceneSave:elapsed(save, now)
        local then_ = (function() if save then return self.lastSave_pGDSceneSave else return self.lastLoad_pGDSceneSave end end)()
        return (function() if then_ < 0 then return -(1) else return ((now - then_) + 0.0) * 0.001 end end)()
end


function GDSceneSave:allowed(variable, profile)
        if self.settings_pGDSceneSave:containsKey(variable) then
            return self.settings_pGDSceneSave:get(variable):allows(profile)
        end
        return (#profile == 0) or (GDSceneSave.DEFAULT == profile)
end


-- throws Exception
function GDSceneSave:variables(vars, scope, names, profile, data, save)
        for java_i_N68315, name in require("allbinary_java").each(names) do
            do
            if not (self:allowed(name, profile)) then
                goto continue_N68315
            end
            if save then
                local value = vars:get(scope, name)
                if (type(value) == "number") or (type(value) == "string") or (type(value) == "boolean") then
                    data:put(name, value)
                end
            elseif data:has(name) then
                vars:set(scope, name, data:get(name))
            end
            end
            ::continue_N68315::
        end
end


-- throws Exception
function GDSceneSave.capture(factory)
        local records = JSONArray.new()
        for i = 0, factory.instances:size() - 1 do
            do
            local layer = factory.instances:get(i)
            if layer:isDestroyed() then
                goto continue_N68961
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
            end
            ::continue_N68961::
        end
        return records
end


-- throws Exception
function GDSceneSave.restore(state, factory, records)
        for i = factory.instances:size() - 1, records:length(), -1 do
            ;(factory.instances:get(i)):setDestroyed(true)
        end
        for i = 0, records:length() - 1 do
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
            anyType:setAngle((((row:getInt("angle")) + 0x8000 & 0xFFFF) - 0x8000), layer)
            if state:hasPhysics() then
                state:physics():restorePlacement(layer)
            end
            layer:setVisible(row:getBoolean("visible"))
        end
end


function GDSceneSave:run(state, scene, globals, definition, slot, profile, save, client)
        local name = "GDState_" .. require("allbinary_java").to_string(slot:replace("/", "_"):replace("\\", "_"))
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
            self:variables(state.variables, globals, definition.globals_pDefinition, profile, data:getJSONObject("globals"), save)
            self:variables(state.variables, scene, definition.locals_pDefinition, profile, data:getJSONObject("scene"), save)
            local sprites = data:getJSONObject("sprites")
            for java_i_N71557, type in require("allbinary_java").each(definition.types_pDefinition:keySet()) do
                do
                if not (definition.profiles_pDefinition:get(type):allows(profile)) then
                    goto continue_N71557
                end
                local factory = definition.types_pDefinition:get(type)
                if save then
                    sprites:put(type, GDSceneSave.capture(factory))
                elseif sprites:has(type) then
                    GDSceneSave.restore(state, factory, sprites:getJSONArray(type))
                end
                end
                ::continue_N71557::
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
            try_error = require("allbinary_java").throwable(try_error)
            if require("allbinary_java").catches(try_error, "Exception") then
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

