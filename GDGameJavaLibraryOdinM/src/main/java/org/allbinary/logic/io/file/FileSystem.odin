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
// jimport org.allbinary.game.layout.GDScreenshot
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
    if FileSystem__sinit != 0 { return jr_classInitAgain(FileSystem__sinit, "org.allbinary.logic.io.file.FileSystem"); }
    FileSystem__sinit = 1;
    Object__clinit();
    if jexc != 0 { FileSystem__sinit = 2; }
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
    if FileSystem__sinit != 1 { FileSystem__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_FileSystem, jsize_FileSystem);
    FileSystem__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
FileSystem__s_PathExists_1 :: proc(p_path: i64) -> i64 {
    if FileSystem__sinit != 1 { FileSystem__clinit(); if jexc != 0 { return 0; } }
    l_path: i64 = p_path;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_isDirectoryOrFile_1((jx(AbFileSystem__s_getInstance_0()) or_break jbody), l_path), jfm); }
    }
    return 0;
}
FileSystem__s_LoadStringFromFileSync_1 :: proc(p_path: i64) -> i64 {
    if FileSystem__sinit != 1 { FileSystem__clinit(); if jexc != 0 { return 0; } }
    l_path: i64 = p_path;
    jfm := jr_enter();
    jbody: {
        l_logUtil: i64 = jr_own(LogUtil__s_getInstance_0()); defer jr_ldrop(&l_logUtil);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_commonStrings: i64 = jr_own(CommonStrings__s_getInstance_0()); defer jr_ldrop(&l_commonStrings);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_putF_3(l_logUtil, l_path, l_commonStrings, (jx(jgetf_PROCESS(l_commonStrings)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(jm_readAsString_1((jx(AbFileSystem__s_getInstance_0()) or_break jbody), l_path), jfm); }
    }
    return 0;
}
FileSystem__s_DirectoryName_1 :: proc(p_currentDirPath: i64) -> i64 {
    if FileSystem__sinit != 1 { FileSystem__clinit(); if jexc != 0 { return 0; } }
    l_currentDirPath: i64 = p_currentDirPath;
    jfm := jr_enter();
    jbody: {
        l_name: i64 = jr_own(jm_removeNameFromPath_1((jx(AbPathData__s_getInstance_0()) or_break jbody), l_currentDirPath)); defer jr_ldrop(&l_name);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(l_name, jfm); }
    }
    return 0;
}
FileSystem__s_ReadDirectory_2 :: proc(p_currentDirPath: i64, p_fileList: i64) -> i64 {
    if FileSystem__sinit != 1 { FileSystem__clinit(); if jexc != 0 { return 0; } }
    l_currentDirPath: i64 = p_currentDirPath;
    l_fileList: i64 = jr_own(p_fileList); defer jr_ldrop(&l_fileList);
    jfm := jr_enter();
    jbody: {
        l_PAGE_SIZE: i64 = 15;
        l_logUtil: i64 = jr_own(LogUtil__s_getInstance_0()); defer jr_ldrop(&l_logUtil);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_commonStrings: i64 = jr_own(CommonStrings__s_getInstance_0()); defer jr_ldrop(&l_commonStrings);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_stringUtil: i64 = jr_own(StringUtil__s_getInstance_0()); defer jr_ldrop(&l_stringUtil);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_path: i64 = jr_own(FileSystem__s_FixPath_1(l_currentDirPath)); defer jr_ldrop(&l_path);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_realFilePathAsStringArray: i64 = jr_own(jm_getFilesAsStringArrayForPath_1((jx(AbFileSystem__s_getInstance_0()) or_break jbody), l_path)); defer jr_ldrop(&l_realFilePathAsStringArray);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_realFilePathAsStringArray == 0)), jfm) {
            { return jr_ret(jr_newArrayR(l_PAGE_SIZE), jfm); }
        }
        l_totalPages: i64 = ji((jidiv(jr_alen(l_realFilePathAsStringArray), l_PAGE_SIZE)) + 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_lset(&l_fileList, jr_newArrayR(ji(l_totalPages * l_PAGE_SIZE)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_size: i64 = jr_alen(l_realFilePathAsStringArray);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_putF_3(l_logUtil, jm_toString_0((jx(jm_appendint_1((jx(jm_append_1((jx(StringMaker__new_0()) or_break jbody), jr_str("FileSystem::ReadDirectory - total files: "))) or_break jbody), l_size)) or_break jbody)), l_currentDirPath, (jx(jgetf_PROCESS(l_commonStrings)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_remainingPageSize: i64 = ji(jr_alen(l_fileList) - jr_alen(l_realFilePathAsStringArray));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = l_size; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_index < l_remainingPageSize)), jfm) { break; }
            jr_aset(l_fileList, l_index, (jx(jgetf_EMPTY_STRING(l_stringUtil)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_2 := true;
            for {
                if !jfirst_2 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_2 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            jr_aset(l_fileList, l_index, (jx(jr_aget(l_realFilePathAsStringArray, l_index)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        { return jr_ret(l_fileList, jfm); }
    }
    return 0;
}
FileSystem__s_FixPath_1 :: proc(p_path: i64) -> i64 {
    if FileSystem__sinit != 1 { FileSystem__clinit(); if jexc != 0 { return 0; } }
    l_path: i64 = p_path;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_endsWith_1(l_path, (jx(jgetf_COLON(CommonSeps__s_getInstance_0())) or_break jbody))) or_break jbody)), jfm) {
            { return jr_ret(jr_concat(l_path, jr_strOfChar(jgetf_SEPARATORCHAR(FilePathData__s_getInstance_0()))), jfm); }
        }
        { return jr_ret(l_path, jfm); }
    }
    return 0;
}
FileSystem__s_DesktopPath_0 :: proc() -> i64 {
    if FileSystem__sinit != 1 { FileSystem__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
    jbody: {
        { return jr_ret(jm_desktopPath_0((jx(GDScreenshot__s_getInstance_0()) or_break jbody)), jfm); }
    }
    return 0;
}
FileSystem__s_UserHomePath_0 :: proc() -> i64 {
    if FileSystem__sinit != 1 { FileSystem__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
    jbody: {
        { return jr_ret(jm_getUserHomePath_0((jx(SystemProperties__s_getInstance_0()) or_break jbody)), jfm); }
    }
    return 0;
}
FileSystem__s_PathDelimiter_0 :: proc() -> i64 {
    if FileSystem__sinit != 1 { FileSystem__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        l_SEPARATOR: i64 = jgetf_SEPARATORCHAR(FilePathData__s_getInstance_0());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(l_SEPARATOR, jfm); }
    return 0;
}
FileSystem__s_ExtensionName_1 :: proc(p_fullPath: i64) -> i64 {
    if FileSystem__sinit != 1 { FileSystem__clinit(); if jexc != 0 { return 0; } }
    l_fullPath: i64 = p_fullPath;
    jfm := jr_enter();
    jbody: {
        l_pathData: i64 = jr_own(AbPathData__s_getInstance_0()); defer jr_ldrop(&l_pathData);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_name: i64 = jr_own(jm_getNameFromPath_1(l_pathData, l_fullPath)); defer jr_ldrop(&l_name);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_startsWith_1(l_name, (jx(jgetf_EXTENSION_SEP(l_pathData)) or_break jbody))) or_break jbody)), jfm) {
            { return jr_ret(jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()), jfm); }
        } else {
            { return jr_ret(jm_getExtensionWithDot_1(l_pathData, l_name), jfm); }
        }
    }
    return 0;
}
FileSystem__s_main_1 :: proc(p_args: i64) -> i64 {
    if FileSystem__sinit != 1 { FileSystem__clinit(); if jexc != 0 { return 0; } }
    l_args: i64 = p_args;
    return 0;
}

