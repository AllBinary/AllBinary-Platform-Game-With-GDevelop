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
package allbinary
// jpackage org.allbinary.logic.io.file
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.io.path.AbPathData
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.logic.system.os.SystemProperties
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.string.CommonStrings

// jclass FileSystem extends Object
FileSystem__sinit: i64 = 0;
FileSystem__clinit :: proc() -> i64 {
    if FileSystem__sinit != 0 { return 0; }
    FileSystem__sinit = 1;
    Object__clinit();
    return 0;
}
FileSystem__initFields :: proc(this: i64) -> i64 {
    return 0;
}
FileSystem__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return FileSystem__initFields(this);
}
FileSystem__new_0 :: proc() -> i64 {
    FileSystem__clinit();
    this := jnew(jcid_FileSystem, jsize_FileSystem);
    FileSystem__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
FileSystem__s_PathExists_1 :: proc(p_path: i64) -> i64 {
    FileSystem__clinit();
    l_path: i64 = p_path;
        { return jm_isDirectoryOrFile_1(AbFileSystem__s_getInstance_0(), l_path); }
    return 0;
}
FileSystem__s_LoadStringFromFileSync_1 :: proc(p_path: i64) -> i64 {
    FileSystem__clinit();
    l_path: i64 = p_path;
        l_logUtil: i64 = LogUtil__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_commonStrings: i64 = CommonStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        jm_putF_3(l_logUtil, l_path, l_commonStrings, jgetf_PROCESS(l_commonStrings));
        if jexc != 0 { return 0; }
        { return jm_readAsString_1(AbFileSystem__s_getInstance_0(), l_path); }
    return 0;
}
FileSystem__s_DirectoryName_1 :: proc(p_currentDirPath: i64) -> i64 {
    FileSystem__clinit();
    l_currentDirPath: i64 = p_currentDirPath;
        l_name: i64 = jm_removeNameFromPath_1(AbPathData__s_getInstance_0(), l_currentDirPath);
        if jexc != 0 { return 0; }
        { return l_name; }
    return 0;
}
FileSystem__s_ReadDirectory_2 :: proc(p_currentDirPath: i64, p_fileList: i64) -> i64 {
    FileSystem__clinit();
    l_currentDirPath: i64 = p_currentDirPath;
    l_fileList: i64 = p_fileList;
        l_PAGE_SIZE: i64 = 15;
        l_logUtil: i64 = LogUtil__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_commonStrings: i64 = CommonStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_stringUtil: i64 = StringUtil__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_path: i64 = FileSystem__s_FixPath_1(l_currentDirPath);
        if jexc != 0 { return 0; }
        l_realFilePathAsStringArray: i64 = jm_getFilesAsStringArrayForPath_1(AbFileSystem__s_getInstance_0(), l_path);
        if jexc != 0 { return 0; }
        if jt(jb(l_realFilePathAsStringArray == 0)) {
            { return jr_newArray(l_PAGE_SIZE); }
        }
        l_totalPages: i64 = ji((jidiv(jr_alen(l_realFilePathAsStringArray), l_PAGE_SIZE)) + 1);
        l_fileList = jr_newArray(ji(l_totalPages * l_PAGE_SIZE));
        if jexc != 0 { return 0; }
        l_size: i64 = jr_alen(l_realFilePathAsStringArray);
        jm_putF_3(l_logUtil, jm_toString_0(jm_appendint_1(jm_append_1(StringMaker__new_0(), jr_str("FileSystem::ReadDirectory - total files: ")), l_size)), l_currentDirPath, jgetf_PROCESS(l_commonStrings));
        if jexc != 0 { return 0; }
        l_remainingPageSize: i64 = ji(jr_alen(l_fileList) - jr_alen(l_realFilePathAsStringArray));
        if true {
            l_index: i64 = l_size;
            jfirst_N67044 := true;
            for {
                if !jfirst_N67044 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N67044 = false;
                if !jt(jb(l_index < l_remainingPageSize)) { break; }
            jr_aset(l_fileList, l_index, jgetf_EMPTY_STRING(l_stringUtil));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N67171 := true;
            for {
                if !jfirst_N67171 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N67171 = false;
                if !jt(jb(l_index < l_size)) { break; }
            jr_aset(l_fileList, l_index, jr_aget(l_realFilePathAsStringArray, l_index));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        { return l_fileList; }
    return 0;
}
FileSystem__s_FixPath_1 :: proc(p_path: i64) -> i64 {
    FileSystem__clinit();
    l_path: i64 = p_path;
        if jt(jm_endsWith_1(l_path, jgetf_COLON(CommonSeps__s_getInstance_0()))) {
            { return jr_concat(l_path, jr_strOf(jgetf_SEPARATORCHAR(FilePathData__s_getInstance_0()))); }
        }
        { return l_path; }
    return 0;
}
FileSystem__s_UserHomePath_0 :: proc() -> i64 {
    FileSystem__clinit();
        { return jm_getUserHomePath_0(SystemProperties__s_getInstance_0()); }
    return 0;
}
FileSystem__s_PathDelimiter_0 :: proc() -> i64 {
    FileSystem__clinit();
        l_SEPARATOR: i64 = jgetf_SEPARATORCHAR(FilePathData__s_getInstance_0());
        if jexc != 0 { return 0; }
        { return l_SEPARATOR; }
    return 0;
}
FileSystem__s_ExtensionName_1 :: proc(p_fullPath: i64) -> i64 {
    FileSystem__clinit();
    l_fullPath: i64 = p_fullPath;
        l_pathData: i64 = AbPathData__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_name: i64 = jm_getNameFromPath_1(l_pathData, l_fullPath);
        if jexc != 0 { return 0; }
        if jt(jm_startsWith_1(l_name, jgetf_EXTENSION_SEP(l_pathData))) {
            { return jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()); }
        } else {
            { return jm_getExtensionWithDot_1(l_pathData, l_name); }
        }
    return 0;
}
FileSystem__s_main_1 :: proc(p_args: i64) -> i64 {
    FileSystem__clinit();
    l_args: i64 = p_args;
    return 0;
}

