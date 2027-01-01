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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.logic.io.file

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layout/GDScreenshot.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/logic/io/path/AbPathData.dart';
import 'package:allbinary/org/allbinary/logic/string/StringMaker.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/logic/system/os/SystemProperties.dart';
import 'package:allbinary/org/allbinary/string/CommonSeps.dart';
import 'package:allbinary/org/allbinary/string/CommonStrings.dart';
import 'package:allbinary/org/allbinary/logic/io/file/AbFileSystem.dart';
import 'package:allbinary/org/allbinary/logic/io/file/FilePathData.dart';

class FileSystem {
    

    static bool PathExists(String path) {
        return AbFileSystem.getInstance().isDirectoryOrFile(path);
    }
    

    static String LoadStringFromFileSync(String path) {
        final LogUtil logUtil = LogUtil.getInstance();
        final CommonStrings commonStrings = CommonStrings.getInstance();
        logUtil.putF(path, commonStrings, commonStrings.PROCESS);
        return AbFileSystem.getInstance().readAsString(path);
    }
    

    static String DirectoryName(dynamic currentDirPath) {
        final String name = AbPathData.getInstance().removeNameFromPath(currentDirPath);
        return name;
    }
    

    static List<String?> ReadDirectory(String currentDirPath, List<String?> fileList) {
        final int PAGE_SIZE = 15;
        final LogUtil logUtil = LogUtil.getInstance();
        final CommonStrings commonStrings = CommonStrings.getInstance();
        final StringUtil stringUtil = StringUtil.getInstance();
        final String path = FileSystem.FixPath(currentDirPath);
        final dynamic realFilePathAsStringArray = AbFileSystem.getInstance().getFilesAsStringArrayForPath(path);
        if (realFilePathAsStringArray == null) {
            return List<String?>.filled(PAGE_SIZE, null);
        }
        final int totalPages = jint((realFilePathAsStringArray.length ~/ PAGE_SIZE) + 1);
        fileList = List<String?>.filled(jint(totalPages * PAGE_SIZE), null);
        final int size = realFilePathAsStringArray.length;
        logUtil.putF(jToString(StringMaker().append("FileSystem::ReadDirectory - total files: ").appendint(size)), currentDirPath, commonStrings.PROCESS);
        final int remainingPageSize = fileList.length - (realFilePathAsStringArray.length as int);
        for (int index = size; index < remainingPageSize; index++) {
            fileList[index] = stringUtil.EMPTY_STRING;
        }
        for (int index = 0; index < size; index++) {
            fileList[index] = (realFilePathAsStringArray[index] as dynamic);
        }
        return fileList;
    }
    

    static String FixPath(String path) {
        if (path.endsWith(CommonSeps.getInstance().COLON)) {
            return jstr(path) + jchar(FilePathData.getInstance().SEPARATORCHAR);
        }
        return path;
    }
    

    static String DesktopPath() {
        return GDScreenshot.getInstance().desktopPath();
    }
    

    static dynamic UserHomePath() {
        return SystemProperties.getInstance().getUserHomePath();
    }
    

    static int PathDelimiter() {
        final int SEPARATOR = FilePathData.getInstance().SEPARATORCHAR;
        return SEPARATOR;
    }
    

    static String ExtensionName(dynamic fullPath) {
        final AbPathData pathData = AbPathData.getInstance();
        final String name = pathData.getNameFromPath(fullPath);
        if (name.startsWith(pathData.EXTENSION_SEP)) {
            return StringUtil.getInstance().EMPTY_STRING;
        } else {
            return pathData.getExtensionWithDot(name);
        }
    }
    

    static void main(List<String?> args) {
    }
}

