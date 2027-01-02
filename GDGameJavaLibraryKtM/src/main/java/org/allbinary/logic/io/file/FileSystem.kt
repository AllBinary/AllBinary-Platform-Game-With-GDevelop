/*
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

/* Generated Code Do Not Modify */
package org.allbinary.logic.io.file

import org.allbinary.logic.io.path.AbPathData
import org.allbinary.string.CommonSeps
import org.allbinary.string.CommonStrings
import org.allbinary.game.layout.GDScreenshot
import org.allbinary.logic.communication.log.LogUtil
import org.allbinary.logic.string.StringMaker
import org.allbinary.logic.string.StringUtil
import org.allbinary.logic.system.os.SystemProperties

open class FileSystem : java.lang.Object {
    companion object {
        fun PathExists(path: String): Boolean {
            return AbFileSystem.getInstance().isDirectoryOrFile(path)
        }

        fun LoadStringFromFileSync(path: String): String {
            val logUtil: LogUtil = LogUtil.getInstance()
            val commonStrings: CommonStrings = CommonStrings.getInstance()
            logUtil.putF(path, commonStrings, commonStrings.PROCESS)
            return AbFileSystem.getInstance().readAsString(path)
        }

        fun DirectoryName(currentDirPath: String?): String {
            val name: String = AbPathData.getInstance().removeNameFromPath(currentDirPath!!)
            return name
        }

        fun ReadDirectory(currentDirPath: String, fileList: Array<String?>): Array<String?> {
            var fileList: Array<String?>? = fileList
            val PAGE_SIZE: Int = 15
            val logUtil: LogUtil = LogUtil.getInstance()
            val commonStrings: CommonStrings = CommonStrings.getInstance()
            val stringUtil: StringUtil = StringUtil.getInstance()
            val path: String = FileSystem.FixPath(currentDirPath)
            val realFilePathAsStringArray: Array<String?> = AbFileSystem.getInstance().getFilesAsStringArrayForPath(path)
            if (realFilePathAsStringArray == null) {
                return arrayOfNulls<String>(PAGE_SIZE)
            }
            val totalPages: Int = realFilePathAsStringArray.size / PAGE_SIZE + 1
            fileList = arrayOfNulls<String>(totalPages * PAGE_SIZE)
            val size: Int = realFilePathAsStringArray.size
            logUtil.putF(StringMaker().append("FileSystem::ReadDirectory - total files: ").appendint(size).toString(), currentDirPath, commonStrings.PROCESS)
            val remainingPageSize: Int = fileList!!.size - realFilePathAsStringArray.size
            var index: Int = size
            while (index < remainingPageSize) {
                fileList!![index] = stringUtil.EMPTY_STRING
                index++
            }
            var index_1: Int = 0
            while (index_1 < size) {
                fileList!![index_1] = realFilePathAsStringArray[index_1]
                index_1++
            }
            return fileList!!
        }

        private fun FixPath(path: String): String {
            if (path.endsWith(CommonSeps.getInstance().COLON)) {
                return path + FilePathData.getInstance().SEPARATORCHAR
            }
            return path
        }

        fun DesktopPath(): String {
            return GDScreenshot.getInstance()!!.desktopPath()!!
        }

        fun UserHomePath(): String {
            return SystemProperties.getInstance().getUserHomePath()
        }

        fun PathDelimiter(): Char {
            val SEPARATOR: Char = FilePathData.getInstance().SEPARATORCHAR
            return SEPARATOR
        }

        fun ExtensionName(fullPath: String?): String {
            val pathData: AbPathData = AbPathData.getInstance()
            val name: String = pathData.getNameFromPath(fullPath!!)
            if (name.startsWith(pathData.EXTENSION_SEP)) {
                return StringUtil.getInstance().EMPTY_STRING
            } else {
                return pathData.getExtensionWithDot(name)
            }
            throw IllegalStateException()
        }

        @JvmStatic fun main(args: Array<String?>) {
        }

    }

    constructor() : super()

}


