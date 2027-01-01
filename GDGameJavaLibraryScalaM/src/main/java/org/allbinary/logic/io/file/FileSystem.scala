/*  * AllBinary Open License Version 1  * Copyright (c) 2026 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.logic.io.file

import _root_.org.allbinary.game.layout.GDScreenshot
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.logic.io.path.AbPathData
import _root_.org.allbinary.logic.string.StringMaker
import _root_.org.allbinary.logic.string.StringUtil
import _root_.org.allbinary.logic.system.os.SystemProperties
import _root_.org.allbinary.string.CommonSeps
import _root_.org.allbinary.string.CommonStrings

/**  *  * @author User  */
class FileSystem {
    import _root_.org.allbinary.logic.io.file.FileSystem.{*}

}

object FileSystem {
    def PathExists(path : String) : Boolean = {
        return AbFileSystem.getInstance().isDirectoryOrFile(path)
    }

    def LoadStringFromFileSync(path : String) : String = {
        val logUtil : LogUtil = LogUtil.getInstance()
        val commonStrings : CommonStrings = CommonStrings.getInstance()
        logUtil.putF(path, commonStrings, commonStrings.PROCESS)
        return AbFileSystem.getInstance().readAsString(path)
    }

    def DirectoryName(currentDirPath : String) : String = {
        //        final CommonStrings commonStrings = CommonStrings.getInstance();
        val name : String = AbPathData.getInstance().removeNameFromPath(currentDirPath)
        //        logUtil.putF(new StringMaker().append(currentDirPath).append(" FileSystem::DirectoryName: ").append(name).toString(), currentDirPath, commonStrings.PROCESS);
        return name
    }

    def ReadDirectory(currentDirPath : String, param_fileList : Array[String]) : Array[String] = {
        var fileList : Array[String] = param_fileList
        //This should be app specific.
        val PAGE_SIZE : Int = 15
        val logUtil : LogUtil = LogUtil.getInstance()
        val commonStrings : CommonStrings = CommonStrings.getInstance()
        val stringUtil : StringUtil = StringUtil.getInstance()
        val path : String = FileSystem.FixPath(currentDirPath)
        val realFilePathAsStringArray : Array[String] = AbFileSystem.getInstance().getFilesAsStringArrayForPath(path)
        if (realFilePathAsStringArray == null) {
            return new Array[String](PAGE_SIZE)
        }
        val totalPages : Int = (realFilePathAsStringArray.length / PAGE_SIZE) + 1
        //        logUtil.putF(new StringMaker().append("FileSystem::ReadDirectory totalPages: ").appendint(totalPages).toString(), currentDirPath, commonStrings.PROCESS);
        fileList = new Array[String](totalPages * PAGE_SIZE)
        val size : Int = realFilePathAsStringArray.length
        logUtil.putF(new StringMaker().append("FileSystem::ReadDirectory - total files: ").appendint(size).toString(), currentDirPath, commonStrings.PROCESS)
        val remainingPageSize : Int = fileList.length - realFilePathAsStringArray.length
        //        logUtil.putF(new StringMaker().append("FileSystem::ReadDirectory size: ").appendint(size).append(" remainingPageSize: ").appendint(remainingPageSize).toString(), currentDirPath, commonStrings.PROCESS);

        {
            var index : Int = size
            while (index < remainingPageSize) {
                fileList(index) = stringUtil.EMPTY_STRING
                index += 1
            }
        }

        {
            var index : Int = 0
            while (index < size) {
                fileList(index) = realFilePathAsStringArray(index)
                index += 1
            }
        }
        return fileList
    }

    private def FixPath(path : String) : String = {
        if (path.endsWith(CommonSeps.getInstance().COLON)) {
            return path + FilePathData.getInstance().SEPARATORCHAR
        }
        return path
    }

    def DesktopPath() : String = {
        return GDScreenshot.getInstance().desktopPath()
    }

    def UserHomePath() : String = {
        return SystemProperties.getInstance().getUserHomePath()
    }

    def PathDelimiter() : Char = {
        //        final CommonStrings commonStrings = CommonStrings.getInstance();
        val SEPARATOR : Char = FilePathData.getInstance().SEPARATORCHAR
        //        logUtil.putF(new StringMaker().appendchar(SEPARATOR).append(" FileSystem::PathDelimiter").toString(), SEPARATOR, commonStrings.PROCESS);
        return SEPARATOR
    }

    def ExtensionName(fullPath : String) : String = {
        //        final CommonStrings commonStrings = CommonStrings.getInstance();
        val pathData : AbPathData = AbPathData.getInstance()
        val name : String = pathData.getNameFromPath(fullPath)
        //        logUtil.putF(new StringMaker().append(fullPath).append(" directory?").append(name).toString(), commonStrings, commonStrings.PROCESS);        
        if (name.startsWith(pathData.EXTENSION_SEP)) {
            //            logUtil.putF(new StringMaker().append(fullPath).append(" directory?").toString(), commonStrings, commonStrings.PROCESS);
            return StringUtil.getInstance().EMPTY_STRING
        } else {
            //            logUtil.putF(pathData.getExtension(name), commonStrings, commonStrings.PROCESS);            
            return pathData.getExtensionWithDot(name)
        }
        throw new IllegalStateException()
    }

    def main(args : Array[String]) : Unit = {
    }

}


