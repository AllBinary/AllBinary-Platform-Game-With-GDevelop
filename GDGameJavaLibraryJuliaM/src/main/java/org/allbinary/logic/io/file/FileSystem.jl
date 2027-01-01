#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2026 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.logic.io.file
# java-import org.allbinary.game.layout.GDScreenshot
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.io.path.AbPathData
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.logic.system.os.SystemProperties
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.string.CommonStrings

mutable struct FileSystem <: JObject
    FileSystem() = new()
end


function initFieldsFileSystem(this::FileSystem)
    nothing
end

function initFileSystem(this::FileSystem)
    initFieldsFileSystem(this)
end

function newFileSystem()
    this = FileSystem()
    initFileSystem(this)
    this
end


function PathExists(::Type{FileSystem}, path)
        return AllBinary.isDirectoryOrFile(AllBinary.getInstance(AbFileSystem), path)
end


function LoadStringFromFileSync(::Type{FileSystem}, path)
        local logUtil = AllBinary.getInstance(LogUtil)
        local commonStrings = AllBinary.getInstance(CommonStrings)
        AllBinary.putF(logUtil, path, commonStrings, commonStrings.PROCESS)
        return AllBinary.readAsString(AllBinary.getInstance(AbFileSystem), path)
end


function DirectoryName(::Type{FileSystem}, currentDirPath)
        local name = AllBinary.removeNameFromPath(AllBinary.getInstance(AbPathData), currentDirPath)
        return name
end


function ReadDirectory(::Type{FileSystem}, currentDirPath, fileList)
        local PAGE_SIZE::Int32 = (15 % Int32)
        local logUtil = AllBinary.getInstance(LogUtil)
        local commonStrings = AllBinary.getInstance(CommonStrings)
        local stringUtil = AllBinary.getInstance(StringUtil)
        local path = AllBinary.FixPath(FileSystem, currentDirPath)
        local realFilePathAsStringArray = AllBinary.getFilesAsStringArrayForPath(AllBinary.getInstance(AbFileSystem), path)
        if realFilePathAsStringArray === nothing
            return jNewArray(Any, PAGE_SIZE, nothing)
        end
        local totalPages::Int32 = (jDivide(jArrayLength(realFilePathAsStringArray), PAGE_SIZE)) + (1 % Int32)
        fileList = jNewArray(Any, totalPages * PAGE_SIZE, nothing)
        local size::Int32 = jArrayLength(realFilePathAsStringArray)
        AllBinary.putF(logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.newStringMaker(), "FileSystem::ReadDirectory - total files: "), size)), currentDirPath, commonStrings.PROCESS)
        local remainingPageSize::Int32 = jArrayLength(fileList) - jArrayLength(realFilePathAsStringArray)
        let
            local index::Int32 = size
            while index < remainingPageSize
            fileList[index + 1] = stringUtil.EMPTY_STRING
                index += Int32(1)
            end
        end
        let
            index = (0 % Int32)
            while index < size
            fileList[index + 1] = realFilePathAsStringArray[index + 1]
                index += Int32(1)
            end
        end
        return fileList
end


function FixPath(::Type{FileSystem}, path)
        if jEndsWith(path, AllBinary.getInstance(CommonSeps).COLON)
            return jstr(path) * jstr(AllBinary.getInstance(FilePathData).SEPARATORCHAR)
        end
        return path
end


function DesktopPath(::Type{FileSystem})
        return AllBinary.desktopPath(AllBinary.getInstance(GDScreenshot))
end


function UserHomePath(::Type{FileSystem})
        return AllBinary.getUserHomePath(AllBinary.getInstance(SystemProperties))
end


function PathDelimiter(::Type{FileSystem})
        local SEPARATOR::UInt16 = AllBinary.getInstance(FilePathData).SEPARATORCHAR
        return SEPARATOR
end


function ExtensionName(::Type{FileSystem}, fullPath)
        local pathData = AllBinary.getInstance(AbPathData)
        local name = AllBinary.getNameFromPath(pathData, fullPath)
        if jStartsWith(name, pathData.EXTENSION_SEP)
            return AllBinary.getInstance(StringUtil).EMPTY_STRING
        else
            return AllBinary.getExtensionWithDot(pathData, name)
        end
end


function main(::Type{FileSystem}, args)
        nothing
        nothing
end

