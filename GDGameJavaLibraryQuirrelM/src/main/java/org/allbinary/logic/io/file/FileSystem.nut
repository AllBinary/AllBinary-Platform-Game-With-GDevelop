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

::FileSystem <- class(::JObject) {
    static jclassname = "FileSystem";
    static jpackage = "org.allbinary.logic.io.file";
    static jinterfaces = " ";

    function initFields_FileSystem() {
    }

    function jinit_FileSystem_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FileSystem();
        return this;
    }
    

    function PathExists_1(path) {
        return ::AbFileSystem.getInstance_0().isDirectoryOrFile_1(path);
    }
    

    function LoadStringFromFileSync_1(path) {
        local logUtil = ::LogUtil.getInstance_0();
        local commonStrings = ::CommonStrings.getInstance_0();
        logUtil.putF_3(path, commonStrings, commonStrings.PROCESS);
        return ::AbFileSystem.getInstance_0().readAsString_1(path);
    }
    

    function DirectoryName_1(currentDirPath) {
        local name = ::AbPathData.getInstance_0().removeNameFromPath_1(currentDirPath);
        return name;
    }
    

    function ReadDirectory_2(currentDirPath, fileList) {
        local PAGE_SIZE = 15;
        local logUtil = ::LogUtil.getInstance_0();
        local commonStrings = ::CommonStrings.getInstance_0();
        local stringUtil = ::StringUtil.getInstance_0();
        local path = ::FileSystem.FixPath_1(currentDirPath);
        local realFilePathAsStringArray = ::AbFileSystem.getInstance_0().getFilesAsStringArrayForPath_1(path);
        if ((realFilePathAsStringArray == null)) {
            return ::jnewarray(PAGE_SIZE, null);
        }
        local totalPages = ::jint((::jint(realFilePathAsStringArray.len() / PAGE_SIZE)) + 1);
        fileList = ::jnewarray(::jint(totalPages * PAGE_SIZE), null);
        local size = realFilePathAsStringArray.len();
        logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("FileSystem::ReadDirectory - total files: ").appendint_1(size), "toString_0"), currentDirPath, commonStrings.PROCESS);
        local remainingPageSize = ::jint(fileList.len() - realFilePathAsStringArray.len());
        for (local index = size; (index < remainingPageSize); index++) {
            fileList[index] = stringUtil.EMPTY_STRING;
        }
        for (local index = 0; (index < size); index++) {
            fileList[index] = realFilePathAsStringArray[index];
        }
        return fileList;
    }
    

    function FixPath_1(path) {
        if (::jcall(path, "endsWith_1", ::CommonSeps.getInstance_0().COLON)) {
            return (path + ::jcharstr(::FilePathData.getInstance_0().SEPARATORCHAR));
        }
        return path;
    }
    

    function DesktopPath_0() {
        return ::GDScreenshot.getInstance_0().desktopPath_0();
    }
    

    function UserHomePath_0() {
        return ::SystemProperties.getInstance_0().getUserHomePath_0();
    }
    

    function PathDelimiter_0() {
        local SEPARATOR = ::FilePathData.getInstance_0().SEPARATORCHAR;
        return SEPARATOR;
    }
    

    function ExtensionName_1(fullPath) {
        local pathData = ::AbPathData.getInstance_0();
        local name = pathData.getNameFromPath_1(fullPath);
        if (::jcall(name, "startsWith_1", pathData.EXTENSION_SEP)) {
            return ::StringUtil.getInstance_0().EMPTY_STRING;
        } else {
            return pathData.getExtensionWithDot_1(name);
        }
    }
    

    function main_1(args) {
    }
}


