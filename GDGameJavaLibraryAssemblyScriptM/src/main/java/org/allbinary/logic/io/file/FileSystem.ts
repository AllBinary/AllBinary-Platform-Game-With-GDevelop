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
// import org.allbinary.game.layout.GDScreenshot
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.io.path.AbPathData
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.system.os.SystemProperties
// import org.allbinary.string.CommonSeps
// import org.allbinary.string.CommonStrings

@global export class FileSystem extends JObject {

    jclassName(): string {
        return "org.allbinary.logic.io.file.FileSystem";
    }

    jinit_FileSystem_0(): FileSystem {
        super.jinit_JObject_0();
        return this;
    }
    

    static PathExists(path: string | null): bool {
        if (JThrowable.pending !== null) return false;
        return jnp(AbFileSystem.getInstance()).isDirectoryOrFile(path);
    }
    

    static LoadStringFromFileSync(path: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        let logUtil: LogUtil | null = LogUtil.getInstance(); if (JThrowable.pending !== null) return null;
        let commonStrings: CommonStrings | null = CommonStrings.getInstance(); if (JThrowable.pending !== null) return null;
        logUtil!.putF(path, commonStrings, commonStrings!.PROCESS); if (JThrowable.pending !== null) return null;
        return jnp(AbFileSystem.getInstance()).readAsString(path);
    }
    

    static DirectoryName(currentDirPath: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        let name: string | null = jnp(AbPathData.getInstance()).removeNameFromPath(currentDirPath); if (JThrowable.pending !== null) return null;
        return name;
    }
    

    static ReadDirectory(currentDirPath: string | null, fileList: StaticArray<string | null> | null): StaticArray<string | null> | null {
        if (JThrowable.pending !== null) return null;
        let PAGE_SIZE: i32 = 15;
        let logUtil: LogUtil | null = LogUtil.getInstance(); if (JThrowable.pending !== null) return null;
        let commonStrings: CommonStrings | null = CommonStrings.getInstance(); if (JThrowable.pending !== null) return null;
        let stringUtil: StringUtil | null = StringUtil.getInstance(); if (JThrowable.pending !== null) return null;
        let path: string | null = FileSystem.FixPath(currentDirPath); if (JThrowable.pending !== null) return null;
        let realFilePathAsStringArray: StaticArray<string | null> | null = jnp(AbFileSystem.getInstance()).getFilesAsStringArrayForPath(path); if (JThrowable.pending !== null) return null;
        if (realFilePathAsStringArray == null) {
            return changetype<StaticArray<string | null> | null>(new StaticArray<string | null>(PAGE_SIZE));
        }
        let totalPages: i32 = (jidiv(<i32>(realFilePathAsStringArray!.length), <i32>(PAGE_SIZE))) + 1; if (JThrowable.pending !== null) return null;
        fileList = new StaticArray<string | null>(totalPages * PAGE_SIZE);
        let size: i32 = realFilePathAsStringArray!.length;
        logUtil!.putF(JObject.jtoString(jnp(new StringMaker().jinit_StringMaker_0()!.append("FileSystem::ReadDirectory - total files: ")).appendint(size)), currentDirPath, commonStrings!.PROCESS); if (JThrowable.pending !== null) return null;
        let remainingPageSize: i32 = fileList!.length - realFilePathAsStringArray!.length;
        for (let index: i32 = size; index < remainingPageSize; index++) {
            JArrays.put(fileList, index, stringUtil!.EMPTY_STRING); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        for (let index: i32 = 0; index < size; index++) {
            JArrays.put(fileList, index, JArrays.get(realFilePathAsStringArray, index)); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return fileList;
    }
    

    static FixPath(path: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        if (JString.endsWith1(path, jnp(CommonSeps.getInstance()).COLON)) { if (JThrowable.pending !== null) return null;
            return jstr(path) + jstr(jnp(FilePathData.getInstance()).SEPARATORCHAR);
        } if (JThrowable.pending !== null) return null;
        return path;
    }
    

    static DesktopPath(): string | null {
        if (JThrowable.pending !== null) return null;
        return jnp<GDScreenshot | null>(GDScreenshot.getInstance()).desktopPath();
    }
    

    static UserHomePath(): string | null {
        if (JThrowable.pending !== null) return null;
        return jnp(SystemProperties.getInstance()).getUserHomePath();
    }
    

    static PathDelimiter(): u16 {
        if (JThrowable.pending !== null) return 0;
        let SEPARATOR: u16 = jnp(FilePathData.getInstance()).SEPARATORCHAR; if (JThrowable.pending !== null) return 0;
        return SEPARATOR;
    }
    

    static ExtensionName(fullPath: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        let pathData: AbPathData | null = AbPathData.getInstance(); if (JThrowable.pending !== null) return null;
        let name: string | null = pathData!.getNameFromPath(fullPath); if (JThrowable.pending !== null) return null;
        if (JString.startsWith1(name, pathData!.EXTENSION_SEP)) { if (JThrowable.pending !== null) return null;
            return jnp(StringUtil.getInstance()).EMPTY_STRING;
        } else { if (JThrowable.pending !== null) return null;
            return pathData!.getExtensionWithDot(name);
        } if (JThrowable.pending !== null) return null;
        return null;
    }
    

    static main(args: StaticArray<string | null> | null): void {
    }
}

