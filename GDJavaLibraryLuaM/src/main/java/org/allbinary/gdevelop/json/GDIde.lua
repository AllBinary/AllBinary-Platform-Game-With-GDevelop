-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json

local GDIde = {}
package.loaded["org.allbinary.gdevelop.json.GDIde"] = GDIde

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

local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local JSONArray = java_lazy("org.json.JSONArray")
local JSONException = java_lazy("org.json.JSONException")
local JSONObject = java_lazy("org.json.JSONObject")
local GDProjectStrings = java_lazy("org.allbinary.gdevelop.json.GDProjectStrings")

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

-- class table GDIde is declared before the requires
GDIde.__index = GDIde
GDIde.className = "GDIde"
GDIde.javaClassName = "org.allbinary.gdevelop.json.GDIde"

function GDIde:_init_fields()
    if self.major == nil then self.major = 0 end
    if self.minor == nil then self.minor = 0 end
    if self.build == nil then self.build = 0 end
    if self.revision == nil then self.revision = 0 end
    self.author = StringUtil.getInstance().EMPTY_STRING
    self.packageName = StringUtil.getInstance().EMPTY_STRING
    self.orientation = StringUtil.getInstance().EMPTY_STRING
    if self.folderProject == nil then self.folderProject = false end
    self.latestCompilationDirectory = StringUtil.getInstance().EMPTY_STRING
    self.platformSpecificAssets = JSONObject.NULL_JSONOBJECT
    self.loadingScreen = JSONObject.NULL_JSONOBJECT
    self.extensionProperties = JSONArray.NULL_JSONARRAY
    self.currentPlatformName = StringUtil.getInstance().EMPTY_STRING
    self.platforms = JSONArray.NULL_JSONARRAY
    self.objectsGroups = JSONArray.NULL_JSONARRAY
    self.externalEvents = JSONArray.NULL_JSONARRAY
    self.eventsFunctionsExtensions = JSONArray.NULL_JSONARRAY
end

function GDIde._jinit(self)
    GDIde._init_fields(self)
    return self
end

function GDIde.new()
    return GDIde._jinit(setmetatable({}, GDIde))
end


-- throws JSONException
function GDIde:load(gameAsConfiguration)
        local gdProjectStrings = GDProjectStrings.getInstance()
        local versionJSONObject = gameAsConfiguration:getJSONObject(gdProjectStrings.GD_VERSION)
        self.major = versionJSONObject:getInt(gdProjectStrings.MAJOR)
        self.minor = versionJSONObject:getInt(gdProjectStrings.MINOR)
        self.build = versionJSONObject:getInt(gdProjectStrings.BUILD)
        self.revision = versionJSONObject:getInt(gdProjectStrings.REVISION)
        local propertiesJSONObject = gameAsConfiguration:getJSONObject(gdProjectStrings.PROPERTIES)
        self.author = propertiesJSONObject:getString(gdProjectStrings.AUTHOR)
        self.packageName = propertiesJSONObject:getString(gdProjectStrings.PACKAGE_NAME)
        self.orientation = propertiesJSONObject:getString(gdProjectStrings.ORIENTATION)
        self.folderProject = propertiesJSONObject:getBoolean(gdProjectStrings.FOLDER_PROJECT)
        self.latestCompilationDirectory = propertiesJSONObject:getString(gdProjectStrings.LATEST_COMPILATION_DIRECTORY)
        self.platformSpecificAssets = propertiesJSONObject:getJSONObject(gdProjectStrings.PLATFORM_SPECIFIC_ASSETS)
        self.loadingScreen = propertiesJSONObject:getJSONObject(gdProjectStrings.LOADING_SCREEN)
        self.extensionProperties = (function() if propertiesJSONObject:has(gdProjectStrings.EXTENSION_PROPERTIES) then return propertiesJSONObject:getJSONArray(gdProjectStrings.EXTENSION_PROPERTIES) else return JSONArray.NULL_JSONARRAY end end)()
        self.currentPlatformName = propertiesJSONObject:getString(gdProjectStrings.CURRENT_PLATFORM)
        self.platforms = propertiesJSONObject:getJSONArray(gdProjectStrings.PLATFORMS)
        self.objectsGroups = gameAsConfiguration:getJSONArray(gdProjectStrings.OBJECT_GROUPS)
        self.externalEvents = gameAsConfiguration:getJSONArray(gdProjectStrings.EXTERNAL_EVENTS)
        self.eventsFunctionsExtensions = gameAsConfiguration:getJSONArray(gdProjectStrings.EVENTS_FUNCTIONS_EXTENSIONS)
end

return GDIde

