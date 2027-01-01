/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.logic.io.file

import "../../../../../allbinary_java" for JObject, JException, JR

class FileSystem is JObject {
  javaClassName { "org.allbinary.logic.io.file.FileSystem" }


  initZeroes_FileSystem() {
  }
  initFields_FileSystem() {
  }

  construct new() {
    initZeroes_FileSystem()
    super()
    initFields_FileSystem()
  }
    

    static PathExists(path) {
        return AbFileSystem.getInstance().isDirectoryOrFile(path)
    }
    

    static LoadStringFromFileSync(path) {
        var logUtil = LogUtil.getInstance()
        var commonStrings = CommonStrings.getInstance()
        logUtil.putF(path, commonStrings, commonStrings.PROCESS)
        return AbFileSystem.getInstance().readAsString(path)
    }
    

    static DirectoryName(currentDirPath) {
        var name = AbPathData.getInstance().removeNameFromPath(currentDirPath)
        return name
    }
    

    static ReadDirectory(currentDirPath, fileList) {
        var PAGE_SIZE = 15
        var logUtil = LogUtil.getInstance()
        var commonStrings = CommonStrings.getInstance()
        var stringUtil = StringUtil.getInstance()
        var path = FileSystem.FixPath(currentDirPath)
        var realFilePathAsStringArray = AbFileSystem.getInstance().getFilesAsStringArrayForPath(path)
        if ((realFilePathAsStringArray == null)) {
            return List.filled(PAGE_SIZE, null)
        }
        var totalPages = JR.i32((JR.idiv(realFilePathAsStringArray.count, PAGE_SIZE)) + 1)
        fileList = List.filled(JR.imul(totalPages, PAGE_SIZE), null)
        var size = realFilePathAsStringArray.count
        logUtil.putF(JR.objectString(StringMaker.new().append("FileSystem::ReadDirectory - total files: ").appendint(size)), currentDirPath, commonStrings.PROCESS)
        var remainingPageSize = JR.i32(fileList.count - realFilePathAsStringArray.count)
        if (true) {
            var index = size
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < remainingPageSize))) break
            fileList[index] = stringUtil.EMPTY_STRING
            }
        }
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            fileList[index] = realFilePathAsStringArray[index]
            }
        }
        return fileList
    }
    

    static FixPath(path) {
        if (path.endsWith(CommonSeps.getInstance().COLON)) {
            return JR.str(path) + JR.chr(FilePathData.getInstance().SEPARATORCHAR)
        }
        return path
    }
    

    static DesktopPath() {
        return GDScreenshot.getInstance().desktopPath()
    }
    

    static UserHomePath() {
        return SystemProperties.getInstance().getUserHomePath()
    }
    

    static PathDelimiter() {
        var SEPARATOR = FilePathData.getInstance().SEPARATORCHAR
        return SEPARATOR
    }
    

    static ExtensionName(fullPath) {
        var pathData = AbPathData.getInstance()
        var name = pathData.getNameFromPath(fullPath)
        if (name.startsWith(pathData.EXTENSION_SEP)) {
            return StringUtil.getInstance().EMPTY_STRING
        } else {
            return pathData.getExtensionWithDot(name)
        }
    }
    

    static main(args) {
    }
}

import "../../../../../org/allbinary/game/layout/GDScreenshot" for GDScreenshot
import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../org/allbinary/logic/io/path/AbPathData" for AbPathData
import "../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../org/allbinary/logic/system/os/SystemProperties" for SystemProperties
import "../../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "./AbFileSystem" for AbFileSystem
import "./FilePathData" for FilePathData

