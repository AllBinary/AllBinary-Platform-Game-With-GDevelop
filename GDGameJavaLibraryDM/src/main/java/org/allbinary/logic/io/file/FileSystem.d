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
module org_allbinary_logic_io_file_FileSystem;

import jall;
static import org_allbinary_game_layout_GDScreenshot;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_io_path_AbPathData;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_logic_system_os_SystemProperties;
static import org_allbinary_string_CommonSeps;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_io_file_AbFileSystem;
static import org_allbinary_logic_io_file_FilePathData;

class FileSystem : JObjectBase
{
    alias GDScreenshot = org_allbinary_game_layout_GDScreenshot.GDScreenshot;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias AbPathData = org_allbinary_logic_io_path_AbPathData.AbPathData;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias SystemProperties = org_allbinary_logic_system_os_SystemProperties.SystemProperties;
    alias CommonSeps = org_allbinary_string_CommonSeps.CommonSeps;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias AbFileSystem = org_allbinary_logic_io_file_AbFileSystem.AbFileSystem;
    alias FilePathData = org_allbinary_logic_io_file_FilePathData.FilePathData;
    

    static bool PathExists(string path)
    {
        return AbFileSystem.getInstance().isDirectoryOrFile(path);
    }
    

    static string LoadStringFromFileSync(string path)
    {
        LogUtil logUtil = LogUtil.getInstance();
        CommonStrings commonStrings = CommonStrings.getInstance();
        logUtil.putF(path, commonStrings, commonStrings.PROCESS);
        return AbFileSystem.getInstance().readAsString(path);
    }
    

    static string DirectoryName(string currentDirPath)
    {
        string name = AbPathData.getInstance().removeNameFromPath(currentDirPath);
        return name;
    }
    

    static string[] ReadDirectory(string currentDirPath, string[] fileList)
    {
        int PAGE_SIZE = 15;
        LogUtil logUtil = LogUtil.getInstance();
        CommonStrings commonStrings = CommonStrings.getInstance();
        StringUtil stringUtil = StringUtil.getInstance();
        string path = FileSystem.FixPath(currentDirPath);
        string[] realFilePathAsStringArray = AbFileSystem.getInstance().getFilesAsStringArrayForPath(path);
        if (realFilePathAsStringArray is null) {
            return jnewArray!(string[])(PAGE_SIZE);
        }
        int totalPages = (jdiv(cast(int) realFilePathAsStringArray.length, PAGE_SIZE)) + 1;
        fileList = jnewArray!(string[])(totalPages * PAGE_SIZE);
        int size = cast(int) realFilePathAsStringArray.length;
        logUtil.putF(jstr(new StringMaker().append("FileSystem::ReadDirectory - total files: ").appendint(size)), jbox(currentDirPath), commonStrings.PROCESS);
        int remainingPageSize = cast(int) fileList.length - cast(int) realFilePathAsStringArray.length;
        for (int index = size; index < remainingPageSize; index++) {
            fileList[index] = stringUtil.EMPTY_STRING;
        }
        for (int index = 0; index < size; index++) {
            fileList[index] = realFilePathAsStringArray[index];
        }
        return fileList;
    }
    

    static string FixPath(string path)
    {
        if (jstring_endsWith(path, CommonSeps.getInstance().COLON)) {
            return jstr(path) ~ jstr(FilePathData.getInstance().SEPARATORCHAR);
        }
        return path;
    }
    

    static string DesktopPath()
    {
        return GDScreenshot.getInstance().desktopPath();
    }
    

    static string UserHomePath()
    {
        return SystemProperties.getInstance().getUserHomePath();
    }
    

    static wchar PathDelimiter()
    {
        wchar SEPARATOR = FilePathData.getInstance().SEPARATORCHAR;
        return SEPARATOR;
    }
    

    static string ExtensionName(string fullPath)
    {
        AbPathData pathData = AbPathData.getInstance();
        string name = pathData.getNameFromPath(fullPath);
        if (jstring_startsWith(name, pathData.EXTENSION_SEP)) {
            return StringUtil.getInstance().EMPTY_STRING;
        } else {
            return pathData.getExtensionWithDot(name);
        }
        return null;
    }
    

    static void main(string[] args)
    {
    }
}

