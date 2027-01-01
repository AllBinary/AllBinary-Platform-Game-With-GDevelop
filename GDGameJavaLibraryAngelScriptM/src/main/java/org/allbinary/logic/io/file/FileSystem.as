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

class FileSystem : JObjectBase
{

    FileSystem@ jinit_FileSystem()
    {
        return this;
    }
}

namespace FileSystem
{
    

    bool PathExists(string path)
    {
        return AbFileSystem::getInstance().isDirectoryOrFile(path);
    }
    

    string LoadStringFromFileSync(string path)
    {
        LogUtil@ logUtil = LogUtil::getInstance();
        CommonStrings@ commonStrings = CommonStrings::getInstance();
        logUtil.putF(path, commonStrings, commonStrings.PROCESS);
        return AbFileSystem::getInstance().readAsString(path);
    }
    

    string DirectoryName(string currentDirPath)
    {
        string name = AbPathData::getInstance().removeNameFromPath(currentDirPath);
        return name;
    }
    

    string[]@ ReadDirectory(string currentDirPath, string[]@ fileList)
    {
        int PAGE_SIZE = 15;
        LogUtil@ logUtil = LogUtil::getInstance();
        CommonStrings@ commonStrings = CommonStrings::getInstance();
        StringUtil@ stringUtil = StringUtil::getInstance();
        string path = FileSystem::FixPath(currentDirPath);
        string[]@ realFilePathAsStringArray = AbFileSystem::getInstance().getFilesAsStringArrayForPath(path);
        if (realFilePathAsStringArray is null) {
            return array<string>(PAGE_SIZE);
        }
        int totalPages = ((PAGE_SIZE == -1 ? jdiv(PAGE_SIZE, int(realFilePathAsStringArray.length())) : int(realFilePathAsStringArray.length()) / PAGE_SIZE)) + 1;
        @fileList = array<string>(totalPages * PAGE_SIZE);
        int size = int(realFilePathAsStringArray.length());
        logUtil.putF(StringMaker().jinit_StringMaker().append("FileSystem::ReadDirectory - total files: ").appendint(size).toString(), jbox(currentDirPath), commonStrings.PROCESS);
        int remainingPageSize = int(fileList.length()) - int(realFilePathAsStringArray.length());
        for (int index = size; index < remainingPageSize; index++) {
            fileList[index] = stringUtil.EMPTY_STRING;
        }
        for (int index = 0; index < size; index++) {
            fileList[index] = realFilePathAsStringArray[index];
        }
        return fileList;
    }
    

    string FixPath(string path)
    {
        if (String::endsWith(path, CommonSeps::getInstance().COLON)) {
            return path + jcharToString(FilePathData::getInstance().SEPARATORCHAR);
        }
        return path;
    }
    

    string DesktopPath()
    {
        return GDScreenshot::getInstance().desktopPath();
    }
    

    string UserHomePath()
    {
        return SystemProperties::getInstance().getUserHomePath();
    }
    

    uint16 PathDelimiter()
    {
        uint16 SEPARATOR = FilePathData::getInstance().SEPARATORCHAR;
        return SEPARATOR;
    }
    

    string ExtensionName(string fullPath)
    {
        AbPathData@ pathData = AbPathData::getInstance();
        string name = pathData.getNameFromPath(fullPath);
        if (String::startsWith(name, pathData.EXTENSION_SEP)) {
            return StringUtil::getInstance().EMPTY_STRING;
        } else {
            return pathData.getExtensionWithDot(name);
        }
        return "";
    }
    

    void main(string[]@ args)
    {
    }
}

