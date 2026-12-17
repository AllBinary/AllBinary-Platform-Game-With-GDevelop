-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json

local GDProject = {}
package.loaded["org.allbinary.gdevelop.json.GDProject"] = GDProject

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

local PointFactory = java_lazy("org.allbinary.graphics.PointFactory")
local Rectangle = java_lazy("org.allbinary.graphics.Rectangle")
local RectangleFactory = java_lazy("org.allbinary.graphics.RectangleFactory")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local BasicArrayList = java_lazy("org.allbinary.util.BasicArrayList")
local BasicArrayListD = java_lazy("org.allbinary.util.BasicArrayListD")
local JSONArray = java_lazy("org.json.JSONArray")
local JSONException = java_lazy("org.json.JSONException")
local JSONObject = java_lazy("org.json.JSONObject")
local GDExternalLayout = java_lazy("org.allbinary.gdevelop.json.GDExternalLayout")
local GDIde = java_lazy("org.allbinary.gdevelop.json.GDIde")
local GDLayout = java_lazy("org.allbinary.gdevelop.json.GDLayout")
local GDObjectFactory = java_lazy("org.allbinary.gdevelop.json.GDObjectFactory")
local GDProjectStrings = java_lazy("org.allbinary.gdevelop.json.GDProjectStrings")
local GDResourcesManager = java_lazy("org.allbinary.gdevelop.json.GDResourcesManager")
local GDVariable = java_lazy("org.allbinary.gdevelop.json.GDVariable")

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

-- class table GDProject is declared before the requires
GDProject.__index = GDProject
GDProject.className = "GDProject"
GDProject.javaClassName = "org.allbinary.gdevelop.json.GDProject"

function GDProject:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.LOAD_pGDProject = "load"
    self.OBJECTS_pGDProject = "GDObjects: "
    self.VARIABLES_pGDProject = "GDVariables: "
    self.LAYOUTS_pGDProject = "GDLayouts: "
    self.EXTERNAL_LAYOUT_pGDProject = "GDExternalLayouts: "
    self.gdIde = GDIde.new()
    self.packageName = StringUtil.getInstance().EMPTY_STRING
    self.name_f = StringUtil.getInstance().EMPTY_STRING
    self.version = StringUtil.getInstance().EMPTY_STRING
    self.gameResolutionSize = RectangleFactory.SINGLETON
    if self.maxFPS == nil then self.maxFPS = 0 end
    if self.minFPS == nil then self.minFPS = 0 end
    if self.verticalSyncActivatedByDefault == nil then self.verticalSyncActivatedByDefault = false end
    self.scaleMode = StringUtil.getInstance().EMPTY_STRING
    if self.adaptGameResolutionAtRuntime == nil then self.adaptGameResolutionAtRuntime = false end
    self.sizeOnStartupMode = StringUtil.getInstance().EMPTY_STRING
    self.projectUuid = StringUtil.getInstance().EMPTY_STRING
    self.resourcesManager = GDResourcesManager.NULL_GDRESOURCEMANAGER
    self.objectList = BasicArrayListD.new()
    self.variableList = BasicArrayListD.new()
    self.layoutList = BasicArrayListD.new()
    self.externalLayoutList = BasicArrayListD.new()
end

function GDProject._jinit(self)
    GDProject._init_fields(self)
    return self
end

function GDProject.new()
    return GDProject._jinit(setmetatable({}, GDProject))
end


-- throws JSONException
function GDProject:load(gameAsConfiguration)
        local gdProjectStrings = GDProjectStrings.getInstance()
        self.gdIde:load(gameAsConfiguration)
        local properties = gameAsConfiguration:getJSONObject(gdProjectStrings.PROPERTIES)
        self.packageName = properties:getString(gdProjectStrings.PACKAGE_NAME)
        self.name_f = properties:getString(gdProjectStrings.NAME)
        self.version = properties:getString(gdProjectStrings.VERSION)
        local width = properties:getInt(gdProjectStrings.WINDOW_WIDTH)
        local height = properties:getInt(gdProjectStrings.WINDOW_HEIGHT)
        self.gameResolutionSize = Rectangle.new(PointFactory.getInstance().ZERO_ZERO, width, height)
        self.maxFPS = properties:getInt(gdProjectStrings.MAX_FPS)
        self.minFPS = properties:getInt(gdProjectStrings.MIN_FPS)
        self.verticalSyncActivatedByDefault = properties:getBoolean(gdProjectStrings.VERTICAL_SYNC)
        self.scaleMode = properties:getString(gdProjectStrings.SCALE_MODE)
        self.adaptGameResolutionAtRuntime = properties:getBoolean(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME)
        self.sizeOnStartupMode = properties:getString(gdProjectStrings.SIZE_ON_STARTUP_MODE)
        self.projectUuid = properties:getString(gdProjectStrings.PROJECT_UUID)
        local resourceJSONObject = gameAsConfiguration:getJSONObject(gdProjectStrings.RESOURCES)
        self.resourcesManager = GDResourcesManager.new(resourceJSONObject)
        local objectFactory = GDObjectFactory.getInstance()
        local objectJSONArray = gameAsConfiguration:getJSONArray(gdProjectStrings.OBJECTS)
        local size = objectJSONArray:length()
        local objectJSONObject = nil
        for index = 0, size - 1 do
            objectJSONObject = objectJSONArray:getJSONObject(index)
            self.objectList:add(objectFactory:create(objectJSONObject))
        end
        self.logUtil:putF(require("allbinary_java").to_string(self.OBJECTS_pGDProject) .. require("allbinary_java").to_string(self.objectList:size()), self, self.LOAD_pGDProject)
        local variableJSONArray = gameAsConfiguration:getJSONArray(gdProjectStrings.VARIABLES)
        size = variableJSONArray:length()
        for index = 0, size - 1 do
            self.variableList:add(GDVariable.new(variableJSONArray:getJSONObject(index)))
        end
        self.logUtil:putF(require("allbinary_java").to_string(self.VARIABLES_pGDProject) .. require("allbinary_java").to_string(self.variableList:size()), self, self.LOAD_pGDProject)
        local layoutsJSONArray = gameAsConfiguration:getJSONArray(gdProjectStrings.LAYOUTS)
        size = layoutsJSONArray:length()
        for index = 0, size - 1 do
            objectJSONObject = layoutsJSONArray:getJSONObject(index)
            self.layoutList:add(GDLayout.new(objectJSONObject))
        end
        self.logUtil:putF(require("allbinary_java").to_string(self.LAYOUTS_pGDProject) .. require("allbinary_java").to_string(self.layoutList:size()), self, self.LOAD_pGDProject)
        local externalLayoutsJSONArray = gameAsConfiguration:getJSONArray(gdProjectStrings.EXTERNAL_LAYOUTS)
        size = externalLayoutsJSONArray:length()
        for index = 0, size - 1 do
            objectJSONObject = externalLayoutsJSONArray:getJSONObject(index)
            self.externalLayoutList:add(GDExternalLayout.new(objectJSONObject))
        end
        self.logUtil:putF(require("allbinary_java").to_string(self.EXTERNAL_LAYOUT_pGDProject) .. require("allbinary_java").to_string(self.externalLayoutList:size()), self, self.LOAD_pGDProject)
end

return GDProject

