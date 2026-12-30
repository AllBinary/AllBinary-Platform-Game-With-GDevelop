# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.allbinary.logic.io.file

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int


class FileSystem:
    

    @staticmethod
    def PathExists(path: str) -> bool:
        from org.allbinary.logic.io.file.AbFileSystem import AbFileSystem
        return AbFileSystem.getInstance().isDirectoryOrFile(path)
    

    @staticmethod
    def LoadStringFromFileSync(path: str) -> str:
        from org.allbinary.logic.io.file.AbFileSystem import AbFileSystem
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        logUtil: LogUtil = LogUtil.getInstance()
        commonStrings: CommonStrings = CommonStrings.getInstance()
        logUtil.putF(path, commonStrings, commonStrings.PROCESS)
        return AbFileSystem.getInstance().readAsString(path)
    

    @staticmethod
    def DirectoryName(currentDirPath: str) -> str:
        from org.allbinary.logic.io.path.AbPathData import AbPathData
        name: str = AbPathData.getInstance().removeNameFromPath(currentDirPath)
        return name
    

    @staticmethod
    def ReadDirectory(currentDirPath: str, fileList: list[str]) -> list[str]:
        from org.allbinary.logic.io.file.AbFileSystem import AbFileSystem
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.logic.string.StringMaker import StringMaker
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        PAGE_SIZE: int = 15
        logUtil: LogUtil = LogUtil.getInstance()
        commonStrings: CommonStrings = CommonStrings.getInstance()
        stringUtil: StringUtil = StringUtil.getInstance()
        path: str = FileSystem.FixPath(currentDirPath)
        realFilePathAsStringArray: list[str] = AbFileSystem.getInstance().getFilesAsStringArrayForPath(path)
        if realFilePathAsStringArray is None:
            return [None] * (PAGE_SIZE)
        totalPages: int = (_jw if (_jw := (java_idiv(len(realFilePathAsStringArray), PAGE_SIZE)) + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        fileList = [None] * (((((totalPages * PAGE_SIZE) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        size: int = len(realFilePathAsStringArray)
        logUtil.putF(str(StringMaker().append("FileSystem::ReadDirectory - total files: ").appendint(size)), currentDirPath, commonStrings.PROCESS)
        remainingPageSize: int = (_jw if (_jw := len(fileList) - len(realFilePathAsStringArray)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        for index in range(size, remainingPageSize):
            fileList[index] = stringUtil.EMPTY_STRING
        for index in range(0, size):
            fileList[index] = realFilePathAsStringArray[index]
        return fileList
    

    @staticmethod
    def FixPath(path: str) -> str:
        from org.allbinary.logic.io.file.FilePathData import FilePathData
        from org.allbinary.string.CommonSeps import CommonSeps
        if path.endswith(CommonSeps.getInstance().COLON):
            return (path if path is not None else "null") + FilePathData.getInstance().SEPARATORCHAR
        return path
    

    @staticmethod
    def DesktopPath() -> str:
        from org.allbinary.game.layout.GDScreenshot import GDScreenshot
        return GDScreenshot.getInstance().desktopPath()
    

    @staticmethod
    def UserHomePath() -> str:
        from org.allbinary.logic.system.os.SystemProperties import SystemProperties
        return SystemProperties.getInstance().getUserHomePath()
    

    @staticmethod
    def PathDelimiter() -> str:
        from org.allbinary.logic.io.file.FilePathData import FilePathData
        SEPARATOR: str = FilePathData.getInstance().SEPARATORCHAR
        return SEPARATOR
    

    @staticmethod
    def ExtensionName(fullPath: str) -> str:
        from org.allbinary.logic.io.path.AbPathData import AbPathData
        from org.allbinary.logic.string.StringUtil import StringUtil
        pathData: AbPathData = AbPathData.getInstance()
        name: str = pathData.getNameFromPath(fullPath)
        if name.startswith(pathData.EXTENSION_SEP):
            return StringUtil.getInstance().EMPTY_STRING
        else:
            return pathData.getExtensionWithDot(name)
    

    @staticmethod
    def main(args: list[str]) -> None:
        pass
# from org.allbinary.game.layout.GDScreenshot import GDScreenshot
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.io.path.AbPathData import AbPathData
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.system.os.SystemProperties import SystemProperties
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.string.CommonStrings import CommonStrings


