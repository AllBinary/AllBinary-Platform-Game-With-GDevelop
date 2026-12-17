-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json

local GDLayout = {}
package.loaded["org.allbinary.gdevelop.json.GDLayout"] = GDLayout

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

local GDEvent = java_lazy("org.allbinary.gdevelop.json.event.GDEvent")
local GDEventFactory = java_lazy("org.allbinary.gdevelop.json.event.builtin.GDEventFactory")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local BasicColorFactory = java_lazy("org.allbinary.graphics.color.BasicColorFactory")
local BasicColorUtil = java_lazy("org.allbinary.graphics.color.BasicColorUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local JSONArray = java_lazy("org.json.JSONArray")
local JSONObject = java_lazy("org.json.JSONObject")
local GDBehavior = java_lazy("org.allbinary.gdevelop.json.GDBehavior")
local GDInitialInstance = java_lazy("org.allbinary.gdevelop.json.GDInitialInstance")
local GDLayer = java_lazy("org.allbinary.gdevelop.json.GDLayer")
local GDObjectFactory = java_lazy("org.allbinary.gdevelop.json.GDObjectFactory")
local GDProjectStrings = java_lazy("org.allbinary.gdevelop.json.GDProjectStrings")
local GDVariable = java_lazy("org.allbinary.gdevelop.json.GDVariable")

-- Java library Throwable. tostring gives the message like Java getMessage.
local function java_exception(className, message, cause)
    if cause == nil and type(message) == "table" then
        cause = message
        message = tostring(message)
    end
    local exception = {className = className, message = message, cause = cause}
    function exception:getMessage() return self.message end
    function exception:getCause() return self.cause end
    function exception:printStackTrace() print(debug.traceback(tostring(self))) end
    return setmetatable(exception, {__tostring = function(self) if self.message ~= nil then return tostring(self.message) end return self.className end})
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

-- class table GDLayout is declared before the requires
GDLayout.__index = GDLayout
GDLayout.className = "GDLayout"
GDLayout.javaClassName = "org.allbinary.gdevelop.json.GDLayout"

function GDLayout:_init_fields()
    self.logUtil = LogUtil.getInstance()
    if self.name_f == nil then self.name_f = nil end
    if self.basicColor == nil then self.basicColor = nil end
    if self.title == nil then self.title = nil end
    if self.standardSortMethod == nil then self.standardSortMethod = false end
    if self.stopSoundsOnStartup == nil then self.stopSoundsOnStartup = false end
    if self.disableInputWhenNotFocused == nil then self.disableInputWhenNotFocused = false end
    self.objectList = BasicArrayListD.new()
    self.initialInstanceList = BasicArrayListD.new()
    self.layerList = BasicArrayListD.new()
    self.variableList_pGDLayout = BasicArrayListD.new()
    self.behaviorContentList = BasicArrayListD.new()
    self.eventList = BasicArrayListD.new()
end


function GDLayout._jinit(self, jsonObject)
    GDLayout._init_fields(self)
        local gdProjectStrings = GDProjectStrings.getInstance()
        self.name_f = jsonObject:getString(gdProjectStrings.NAME)
        self.basicColor = BasicColorFactory.getInstance():createInstanceARGB(BasicColorUtil.getInstance().ALPHA, jsonObject:getInt(gdProjectStrings.R), jsonObject:getInt(gdProjectStrings.G_V), jsonObject:getInt(gdProjectStrings.B), self.name_f)
        if jsonObject:has(gdProjectStrings.TITLE) then
            self.title = jsonObject:getString(gdProjectStrings.TITLE)
        else
            self.title = StringUtil.getInstance().EMPTY_STRING
        end
        self.standardSortMethod = jsonObject:getBoolean(gdProjectStrings.STANDARD_SORT_METHOD)
        self.stopSoundsOnStartup = jsonObject:getBoolean(gdProjectStrings.STOP_SOUNDS_ON_STARTUP)
        self.disableInputWhenNotFocused = jsonObject:getBoolean(gdProjectStrings.DISABLE_INPUT_WHEN_NOT_FOCUSED)
        local objectFactory = GDObjectFactory.getInstance()
        local objectJSONArray = jsonObject:getJSONArray(gdProjectStrings.OBJECTS)
        local size = objectJSONArray:length()
        local nextJSONObject = nil
        for index = 0, size - 1 do
            nextJSONObject = objectJSONArray:getJSONObject(index)
            self.objectList:add(objectFactory:create(nextJSONObject))
        end
        local initialInstancesJSONArray = jsonObject:getJSONArray(gdProjectStrings.INSTANCES)
        size = initialInstancesJSONArray:length()
        for index = 0, size - 1 do
            nextJSONObject = initialInstancesJSONArray:getJSONObject(index)
            self.initialInstanceList:add(GDInitialInstance.new(nextJSONObject))
        end
        local variableJSONArray = jsonObject:getJSONArray(gdProjectStrings.VARIABLES)
        size = variableJSONArray:length()
        for index = 0, size - 1 do
            self.variableList_pGDLayout:add(GDVariable.new(variableJSONArray:getJSONObject(index)))
        end
        local layersJSONArray = jsonObject:getJSONArray(gdProjectStrings.LAYERS)
        size = layersJSONArray:length()
        for index = 0, size - 1 do
            nextJSONObject = layersJSONArray:getJSONObject(index)
            self.layerList:add(GDLayer.new(nextJSONObject))
        end
        local behaviorsJSONArray = jsonObject:getJSONArray(gdProjectStrings.BEHAVIORS_SHARED_DATA)
        size = behaviorsJSONArray:length()
        for index = 0, size - 1 do
            nextJSONObject = behaviorsJSONArray:getJSONObject(index)
            self.behaviorContentList:add(GDBehavior.new(nextJSONObject))
        end
        local eventFactory = GDEventFactory.getInstance()
        local eventJSONArray = jsonObject:getJSONArray(gdProjectStrings.EVENTS)
        size = eventJSONArray:length()
        local event = nil
        for index = 0, size - 1 do
            event = eventFactory:create(eventJSONArray:getJSONObject(index))
            if not rawequal(event, GDEvent.NULL_GDEVENT) then
                self.eventList:add(event)
            else
                local commonStrings = CommonStrings.getInstance()
                self.logUtil:put(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR, require("java.lang.Exception").new())
            end
        end
    return self
end

function GDLayout.new(...)
    local self = setmetatable({}, GDLayout)
    GDLayout._jinit(self, ...)
    return self
end

return GDLayout

