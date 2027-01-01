-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2026 AllBinary 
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
-- package org.allbinary.logic.io.file

local FileSystem = {}
package.loaded["org.allbinary.logic.io.file.FileSystem"] = FileSystem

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

local GDScreenshot = java_lazy("org.allbinary.game.layout.GDScreenshot")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local AbPathData = java_lazy("org.allbinary.logic.io.path.AbPathData")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local SystemProperties = java_lazy("org.allbinary.logic.system.os.SystemProperties")
local CommonSeps = java_lazy("org.allbinary.string.CommonSeps")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local AbFileSystem = java_lazy("org.allbinary.logic.io.file.AbFileSystem")
local FilePathData = java_lazy("org.allbinary.logic.io.file.FilePathData")

local function java_new_array(default, size, ...)
    local array = {n = size}
    if select("#", ...) > 0 then
        for index = 1, size do array[index] = java_new_array(default, ...) end
    else
        for index = 1, size do array[index] = default end
    end
    return array
end

-- JNI element code (I, J, S, B, F, D) of a primitive array for the overload type dispatch
local function java_typed_array(code, array)
    array.jt = code
    return array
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

-- class table FileSystem is declared before the requires
FileSystem.__index = FileSystem
FileSystem.className = "FileSystem"
FileSystem.javaClassName = "org.allbinary.logic.io.file.FileSystem"

function FileSystem._jinit(self)
    return self
end

function FileSystem.new()
    return FileSystem._jinit(setmetatable({}, FileSystem))
end


function FileSystem.PathExists(path)
        return AbFileSystem.getInstance():isDirectoryOrFile(path)
end


function FileSystem.LoadStringFromFileSync(path)
        local logUtil = LogUtil.getInstance()
        local commonStrings = CommonStrings.getInstance()
        logUtil:putF(path, commonStrings, commonStrings.PROCESS)
        return AbFileSystem.getInstance():readAsString(path)
end


function FileSystem.DirectoryName(currentDirPath)
        local name = AbPathData.getInstance():removeNameFromPath(currentDirPath)
        return name
end


function FileSystem.ReadDirectory(currentDirPath, fileList)
        local PAGE_SIZE = 15
        local logUtil = LogUtil.getInstance()
        local commonStrings = CommonStrings.getInstance()
        local stringUtil = StringUtil.getInstance()
        local path = FileSystem.FixPath(currentDirPath)
        local realFilePathAsStringArray = AbFileSystem.getInstance():getFilesAsStringArrayForPath(path)
        if rawequal(realFilePathAsStringArray, nil) then
            return java_new_array(nil, PAGE_SIZE)
        end
        local totalPages = (java_idiv((realFilePathAsStringArray.n or #realFilePathAsStringArray), PAGE_SIZE)) + 1
        fileList = java_new_array(nil, (((totalPages * PAGE_SIZE) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
        local size = (realFilePathAsStringArray.n or #realFilePathAsStringArray)
        logUtil:putF(require("allbinary_java").to_string(StringMaker.new():append("FileSystem::ReadDirectory - total files: "):appendint(size)), currentDirPath, commonStrings.PROCESS)
        local remainingPageSize = (fileList.n or #fileList) - (realFilePathAsStringArray.n or #realFilePathAsStringArray)
        for index = size, remainingPageSize - 1 do
            fileList[index + 1] = stringUtil.EMPTY_STRING
        end
        for index = 0, size - 1 do
            fileList[index + 1] = realFilePathAsStringArray[index + 1]
        end
        return fileList
end


function FileSystem.FixPath(path)
        if (CommonSeps.getInstance().COLON == "" or string.sub(path, -#CommonSeps.getInstance().COLON) == CommonSeps.getInstance().COLON) then
            return require("allbinary_java").to_string(path) .. require("allbinary_java").to_string(FilePathData.getInstance().SEPARATORCHAR)
        end
        return path
end


function FileSystem.DesktopPath()
        return GDScreenshot.getInstance():desktopPath()
end


function FileSystem.UserHomePath()
        return SystemProperties.getInstance():getUserHomePath()
end


function FileSystem.PathDelimiter()
        local SEPARATOR = FilePathData.getInstance().SEPARATORCHAR
        return SEPARATOR
end


function FileSystem.ExtensionName(fullPath)
        local pathData = AbPathData.getInstance()
        local name = pathData:getNameFromPath(fullPath)
        if (string.sub(name, 1, #pathData.EXTENSION_SEP) == pathData.EXTENSION_SEP) then
            return StringUtil.getInstance().EMPTY_STRING
        else
            return pathData:getExtensionWithDot(name)
        end
end


function FileSystem.main(args)
end

return FileSystem

