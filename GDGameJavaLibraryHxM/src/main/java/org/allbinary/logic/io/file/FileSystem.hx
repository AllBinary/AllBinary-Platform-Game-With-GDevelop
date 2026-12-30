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
package org.allbinary.logic.io.file;

import org.allbinary.game.layout.GDScreenshot;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.path.AbPathData;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.system.os.SystemProperties;
import org.allbinary.string.CommonSeps;
import org.allbinary.string.CommonStrings;

class FileSystem {
    public static function PathExists(path : String) : Bool {
        return AbFileSystem.getInstance().isDirectoryOrFile(path);
    }

    public static function LoadStringFromFileSync(path : String) : String {
        final logUtil : LogUtil = LogUtil.getInstance();
        final commonStrings : CommonStrings = CommonStrings.getInstance();
        logUtil.putF(path, commonStrings, commonStrings.PROCESS);
        return AbFileSystem.getInstance().readAsString(path);
    }

    public static function DirectoryName(currentDirPath : String) : String {
        final name : String = AbPathData.getInstance().removeNameFromPath(currentDirPath);
        return name;
    }

    public static function ReadDirectory(currentDirPath : String, fileList : haxe.ds.Vector<String>) : haxe.ds.Vector<String> {
        final PAGE_SIZE : Int = 15;
        final logUtil : LogUtil = LogUtil.getInstance();
        final commonStrings : CommonStrings = CommonStrings.getInstance();
        final stringUtil : StringUtil = StringUtil.getInstance();
        final path : String = FileSystem.FixPath(currentDirPath);
        final realFilePathAsStringArray : haxe.ds.Vector<String> = AbFileSystem.getInstance().getFilesAsStringArrayForPath(path);
        if (realFilePathAsStringArray == null) {
            return haxe.ds.Vector.fromArrayCopy([for (index in 0...PAGE_SIZE) null]);
        }
        final totalPages : Int = (jre.lang.JavaMath.idiv(realFilePathAsStringArray.length, PAGE_SIZE)) + 1;
        fileList = haxe.ds.Vector.fromArrayCopy([for (index in 0...totalPages * PAGE_SIZE) null]);
        final size : Int = realFilePathAsStringArray.length;
        logUtil.putF(Std.string(new StringMaker().append("FileSystem::ReadDirectory - total files: ").appendint(size)), currentDirPath, commonStrings.PROCESS);
        final remainingPageSize : Int = fileList.length - realFilePathAsStringArray.length;
        for (index in size...remainingPageSize) {
            fileList[index] = stringUtil.EMPTY_STRING;
        }
        for (index in 0...size) {
            fileList[index] = realFilePathAsStringArray[index];
        }
        return fileList;
    }

    private static function FixPath(path : String) : String {
        if (StringTools.endsWith(path, CommonSeps.getInstance().COLON)) {
            return path + jre.lang.JavaField.text(FilePathData.getInstance().SEPARATORCHAR);
        }
        return path;
    }

    public static function DesktopPath() : String {
        return GDScreenshot.getInstance().desktopPath();
    }

    public static function UserHomePath() : String {
        return SystemProperties.getInstance().getUserHomePath();
    }

    public static function PathDelimiter() : Int {
        final SEPARATOR : Int = FilePathData.getInstance().SEPARATORCHAR;
        return SEPARATOR;
    }

    public static function ExtensionName(fullPath : String) : String {
        final pathData : AbPathData = AbPathData.getInstance();
        final name : String = pathData.getNameFromPath(fullPath);
        if (StringTools.startsWith(name, pathData.EXTENSION_SEP)) {
            return StringUtil.getInstance().EMPTY_STRING;
        } else {
            return pathData.getExtensionWithDot(name);
        }
    }

    public static function main(args : haxe.ds.Vector<String>) : Void {
    }

    public function new() {
    }
}

