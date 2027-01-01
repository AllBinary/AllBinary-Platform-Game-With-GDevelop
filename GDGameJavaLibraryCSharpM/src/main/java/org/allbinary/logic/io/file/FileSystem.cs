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

using System;
using System.Linq;
using GDScreenshot = org.allbinary.game.layout.GDScreenshot;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using AbPathData = org.allbinary.logic.io.path.AbPathData;
using StringMaker = org.allbinary.logic.@string.StringMaker;
using StringUtil = org.allbinary.logic.@string.StringUtil;
using SystemProperties = org.allbinary.logic.system.os.SystemProperties;
using CommonSeps = org.allbinary.@string.CommonSeps;
using CommonStrings = org.allbinary.@string.CommonStrings;

namespace org.allbinary.logic.io.file;

public class FileSystem
{
    public static bool PathExists(string path)
    {
        return AbFileSystem.getInstance().isDirectoryOrFile(path);
    }

    public static string LoadStringFromFileSync(string path)
    {
        LogUtil logUtil = LogUtil.getInstance();
        CommonStrings commonStrings = CommonStrings.getInstance();
        logUtil.putF(path, commonStrings, commonStrings.PROCESS);
        return AbFileSystem.getInstance().readAsString(path);
    }

    public static string DirectoryName(string currentDirPath)
    {
        string name = AbPathData.getInstance().removeNameFromPath(currentDirPath);
        return name;
    }

    public static string[] ReadDirectory(string currentDirPath, string[] fileList)
    {
        int PAGE_SIZE = 15;
        LogUtil logUtil = LogUtil.getInstance();
        CommonStrings commonStrings = CommonStrings.getInstance();
        StringUtil stringUtil = StringUtil.getInstance();
        string path = FileSystem.FixPath(currentDirPath);
        string[] realFilePathAsStringArray = AbFileSystem.getInstance().getFilesAsStringArrayForPath(path);
        if (realFilePathAsStringArray == null) {
            return new string[PAGE_SIZE];
        }
        int totalPages = (JavaOps.div(realFilePathAsStringArray.Length, PAGE_SIZE)) + 1;
        fileList = new string[totalPages * PAGE_SIZE];
        int size = realFilePathAsStringArray.Length;
        logUtil.putF(new StringMaker().append("FileSystem::ReadDirectory - total files: ").appendint(size).ToString(), currentDirPath, commonStrings.PROCESS);
        int remainingPageSize = fileList.Length - realFilePathAsStringArray.Length;
        for (int index_swtLocal0 = size; index_swtLocal0 < remainingPageSize; index_swtLocal0++) {
            fileList[index_swtLocal0] = stringUtil.EMPTY_STRING;
        }
        for (int index_swtLocal1 = 0; index_swtLocal1 < size; index_swtLocal1++) {
            fileList[index_swtLocal1] = realFilePathAsStringArray[index_swtLocal1];
        }
        return fileList;
    }

    private static string FixPath(string path)
    {
        if (path.endsWith(CommonSeps.getInstance().COLON)) {
            return JavaText.of(path) + JavaText.of(FilePathData.getInstance().SEPARATORCHAR);
        }
        return path;
    }

    public static string DesktopPath()
    {
        return GDScreenshot.getInstance().desktopPath();
    }

    public static string UserHomePath()
    {
        return SystemProperties.getInstance().getUserHomePath();
    }

    public static char PathDelimiter()
    {
        char SEPARATOR = FilePathData.getInstance().SEPARATORCHAR;
        return SEPARATOR;
    }

    public static string ExtensionName(string fullPath)
    {
        AbPathData pathData = AbPathData.getInstance();
        string name = pathData.getNameFromPath(fullPath);
        if (name.startsWith(pathData.EXTENSION_SEP)) {
            return StringUtil.getInstance().EMPTY_STRING;
        } else {
            return pathData.getExtensionWithDot(name);
        }
    }

    public static void main(string[] args)
    {
    }

}

