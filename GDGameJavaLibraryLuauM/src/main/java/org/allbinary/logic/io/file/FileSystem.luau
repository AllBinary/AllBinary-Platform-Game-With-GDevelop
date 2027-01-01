--!nonstrict
local JR = require(("../../../../../allbinary_java"))
local require, math, io, collectgarbage, string = JR.require, JR.math, JR.io, JR.collectgarbage, JR.string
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
JR.loaded["org.allbinary.logic.io.file.FileSystem"] = FileSystem

require("java.lang.String")
local java_lazy, java_real = JR.java_lazy, JR.java_real

local String = JR.java_lazy("java.lang.String")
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
        if realFilePathAsStringArray == nil then
            return java_new_array(nil, PAGE_SIZE)
        end
        local totalPages = ((((luau_idiv((realFilePathAsStringArray.n or #realFilePathAsStringArray), PAGE_SIZE)) + 1) + 2147483648) % 4294967296 - 2147483648)
        fileList = java_new_array(nil, luau_imul(totalPages, PAGE_SIZE))
        local size = (realFilePathAsStringArray.n or #realFilePathAsStringArray)
        logUtil:putF(tostring(StringMaker.new():append("FileSystem::ReadDirectory - total files: "):appendint(size)), currentDirPath, commonStrings.PROCESS)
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
            return JR.to_string(path) .. JR.to_string(FilePathData.getInstance().SEPARATORCHAR)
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

