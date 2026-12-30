-- Generated Code Do Not Modify
-- package org.allbinary.logic.io.file
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FileSystem

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_PathExists_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.callStatic "AbFileSystem" "getInstance_0" #[]) "isDirectoryOrFile_1" #[l_path])


def m_LoadStringFromFileSync_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let _ := (<- JR.call l_logUtil "putF_3" #[l_path, l_commonStrings, (<- JR.getField l_commonStrings "PROCESS")])
    return (<- JR.call (<- JR.callStatic "AbFileSystem" "getInstance_0" #[]) "readAsString_1" #[l_path])


def m_DirectoryName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_currentDirPath : JV := (JR.arg jargs 0)
    let mut l_name : JV := (<- JR.call (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "removeNameFromPath_1" #[l_currentDirPath])
    return l_name


def m_ReadDirectory_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_currentDirPath : JV := (JR.arg jargs 0)
    let mut l_fileList : JV := (JR.arg jargs 1)
    let mut l_PAGE_SIZE : JV := (JR.asI (JV.int 15))
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let mut l_path : JV := (<- JR.callStatic "FileSystem" "FixPath_1" #[l_currentDirPath])
    let mut l_realFilePathAsStringArray : JV := (<- JR.call (<- JR.callStatic "AbFileSystem" "getInstance_0" #[]) "getFilesAsStringArrayForPath_1" #[l_path])
    if JR.truth (<- JR.eq l_realFilePathAsStringArray JV.null) then
        return (<- JR.newArray "L" 1 #[l_PAGE_SIZE])
    let mut l_totalPages : JV := (JR.asI (<- JR.add ((<- JR.div (<- JR.alen l_realFilePathAsStringArray) l_PAGE_SIZE)) (JV.int 1)))
    l_fileList := (<- JR.newArray "L" 1 #[(<- JR.mul l_totalPages l_PAGE_SIZE)])
    let mut l_size : JV := (JR.asI (<- JR.alen l_realFilePathAsStringArray))
    let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "FileSystem::ReadDirectory - total files: ")]) "appendint_1" #[l_size]) "toString_0" #[]), l_currentDirPath, (<- JR.getField l_commonStrings "PROCESS")])
    let mut l_remainingPageSize : JV := (JR.asI (<- JR.sub (<- JR.alen l_fileList) (<- JR.alen l_realFilePathAsStringArray)))
    if true then
        let mut l_index : JV := (JR.asI l_size)
        repeat
            if !(JR.truth (<- JR.lt l_index l_remainingPageSize)) then break
            JR.aset l_fileList l_index (<- JR.getField l_stringUtil "EMPTY_STRING")
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            JR.aset l_fileList l_index (<- JR.aget l_realFilePathAsStringArray l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_fileList


def m_FixPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call l_path "endsWith_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "COLON")]) then
        return (<- JR.concat l_path (<- JR.getField (<- JR.callStatic "FilePathData" "getInstance_0" #[]) "SEPARATORCHAR"))
    return l_path


def m_DesktopPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.callStatic "GDScreenshot" "getInstance_0" #[]) "desktopPath_0" #[])


def m_UserHomePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.callStatic "SystemProperties" "getInstance_0" #[]) "getUserHomePath_0" #[])


def m_PathDelimiter_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_SEPARATOR : JV := (JR.asC (<- JR.getField (<- JR.callStatic "FilePathData" "getInstance_0" #[]) "SEPARATORCHAR"))
    return (JR.asC l_SEPARATOR)


def m_ExtensionName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fullPath : JV := (JR.arg jargs 0)
    let mut l_pathData : JV := (<- JR.callStatic "AbPathData" "getInstance_0" #[])
    let mut l_name : JV := (<- JR.call l_pathData "getNameFromPath_1" #[l_fullPath])
    if JR.truth (<- JR.call l_name "startsWith_1" #[(<- JR.getField l_pathData "EXTENSION_SEP")]) then
        return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    else
        return (<- JR.call l_pathData "getExtensionWithDot_1" #[l_name])
    pure JV.null


def m_main_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_args : JV := (JR.arg jargs 0)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "FileSystem",
    javaName := "org.allbinary.logic.io.file.FileSystem",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("PathExists_1", #["String"], true, m_PathExists_1), 
        ("LoadStringFromFileSync_1", #["String"], true, m_LoadStringFromFileSync_1), 
        ("DirectoryName_1", #["String"], true, m_DirectoryName_1), 
        ("ReadDirectory_2", #["String", "StringArr"], true, m_ReadDirectory_2), 
        ("FixPath_1", #["String"], true, m_FixPath_1), 
        ("DesktopPath_0", #[], true, m_DesktopPath_0), 
        ("UserHomePath_0", #[], true, m_UserHomePath_0), 
        ("PathDelimiter_0", #[], true, m_PathDelimiter_0), 
        ("ExtensionName_1", #["String"], true, m_ExtensionName_1), 
        ("main_1", #["StringArr"], true, m_main_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FileSystem


