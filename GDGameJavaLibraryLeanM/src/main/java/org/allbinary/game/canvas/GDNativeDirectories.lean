-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDNativeDirectories

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_installConfigured_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_root : JV := (<- JR.callStatic "System" "getProperty_2" #[(JV.str "allbinary.gd.directoryRoot"), (JV.str "")])
    if JR.truth (<- JR.call l_root "isEmpty_0" #[]) then
        return JV.null
    try
        let _ := (<- JR.callStatic "GDDirectories" "install_1" #[(<- JR.new "GDNativeDirectories" #[(<- JR.new "File" #[l_root])])])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["IOException", "SecurityException"]) then
            let mut l_invalidRoot : JV := jex0
            let _ := (<- JR.callStatic "GDDirectories" "install_1" #[(<- JR.new "GDDirectories" #[])])
            pure ()
        else
            throw jex0
    pure JV.null


def m_existing_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_directory : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (JR.not (<- JR.call l_directory "isAbsolute_0" #[])) (do pure (<- JR.eq (<- JR.call l_directory "getParentFile_0" #[]) JV.null))) (do pure (JR.not (<- JR.call (<- JR.callStatic "AbFileSystem" "getInstance_0" #[]) "isDirectory_1" #[(<- JR.call l_directory "getPath_0" #[])])))) (do pure (JR.not (<- JR.call l_directory "equals_1" #[(<- JR.call l_directory "getCanonicalFile_0" #[])])))) then
        throw (<- JR.new "IOException" #[(JV.str "Expected an existing, canonical directory")])
    return l_directory


def m_desktopPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "desktop") "getPath_0" #[])


def m_documentsPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "documents") "getPath_0" #[])


def m_validLeaf_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.call l_name "isEmpty_0" #[]) (do pure (<- JR.gt (<- JR.call l_name "length_0" #[]) (JV.int 255)))) (do pure (JR.not (<- JR.call l_name "equals_1" #[(<- JR.call l_name "trim_0" #[])])))) (do pure (<- JR.call l_name "endsWith_1" #[(JV.str ".")]))) then
        return (JV.bool false)
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call l_name "length_0" #[]))) then break
            let mut l_c : JV := (JR.asC (<- JR.call l_name "charAt_1" #[l_index]))
            if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.cand (JR.not (<- JR.callStatic "Character" "isLetterOrDigit_1" #[l_c])) (do pure (<- JR.ne l_c (JV.char 32)))) (do pure (<- JR.ne l_c (JV.char 95)))) (do pure (<- JR.ne l_c (JV.char 45)))) (do pure (<- JR.ne l_c (JV.char 46)))) then
                return (JV.bool false)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_dot : JV := (JR.asI (<- JR.call l_name "indexOf_1" #[(JV.char 46)]))
    let mut l_base : JV := (<- JR.call ((<- JR.cond (<- JR.lt l_dot (JV.int 0)) (do pure l_name) (do pure (<- JR.call l_name "substring_2" #[(JV.int 0), l_dot])))) "trim_0" #[])
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.cor (<- JR.call l_base "isEmpty_0" #[]) (do pure (<- JR.call l_base "equalsIgnoreCase_1" #[(JV.str "con")]))) (do pure (<- JR.call l_base "equalsIgnoreCase_1" #[(JV.str "prn")]))) (do pure (<- JR.call l_base "equalsIgnoreCase_1" #[(JV.str "aux")]))) (do pure (<- JR.call l_base "equalsIgnoreCase_1" #[(JV.str "nul")]))) then
        return (JV.bool false)
    return (<- JR.cor (<- JR.cor (<- JR.ne (<- JR.call l_base "length_0" #[]) (JV.int 4)) (do pure (JR.not (<- JR.callStatic "Character" "isDigit_1" #[(<- JR.call l_base "charAt_1" #[(JV.int 3)])])))) (do pure ((<- JR.cand (JR.not (<- JR.call l_base "regionMatches_5" #[(JV.bool true), (JV.int 0), (JV.str "com"), (JV.int 0), (JV.int 3)])) (do pure (JR.not (<- JR.call l_base "regionMatches_5" #[(JV.bool true), (JV.int 0), (JV.str "lpt"), (JV.int 0), (JV.int 3)])))))))


def m_makeDirectory_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    try
        let mut l_parent : JV := JV.null
        if JR.truth (<- JR.call l_path "startsWith_1" #[(<- JR.add (<- JR.call this "desktopPath_0" #[]) (<- JR.callStatic "FileSystem" "PathDelimiter_0" #[]))]) then
            l_parent := (<- JR.getField this "desktop")
            pure ()
        else
            if JR.truth (<- JR.call l_path "startsWith_1" #[(<- JR.add (<- JR.call this "documentsPath_0" #[]) (<- JR.callStatic "FileSystem" "PathDelimiter_0" #[]))]) then
                l_parent := (<- JR.getField this "documents")
                pure ()
            else
                return (JV.bool false)
        let mut l_leaf : JV := (<- JR.call l_path "substring_1" #[(<- JR.add (<- JR.call (<- JR.call l_parent "getPath_0" #[]) "length_0" #[]) (JV.int 1))])
        if JR.truth (JR.not (<- JR.callStatic "GDNativeDirectories" "validLeaf_1" #[l_leaf])) then
            return (JV.bool false)
        let mut l_child : JV := (<- JR.new "File" #[(<- JR.callStatic "GDNativeDirectories" "existing_1" #[l_parent]), l_leaf])
        if JR.truth (<- JR.cor (JR.not (<- JR.call l_child "equals_1" #[(<- JR.call l_child "getCanonicalFile_0" #[])])) (do pure (<- JR.call (<- JR.callStatic "AbFileSystem" "getInstance_0" #[]) "isDirectoryOrFile_1" #[(<- JR.call l_child "getPath_0" #[])]))) then
            return (JV.bool false)
        return (<- JR.call l_child "mkdir_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["IOException", "SecurityException"]) then
            let mut l_invalidDirectory : JV := jex1
            return (JV.bool false)
        else
            throw jex1
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_root : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "GDDirectories" this #[]
    let _ <- jfields this
    let mut l_approved : JV := (<- JR.callStatic "GDNativeDirectories" "existing_1" #[l_root])
    JR.setField this "desktop" (<- JR.callStatic "GDNativeDirectories" "existing_1" #[(<- JR.new "File" #[l_approved, (JV.str "Desktop")])])
    JR.setField this "documents" (<- JR.callStatic "GDNativeDirectories" "existing_1" #[(<- JR.new "File" #[l_approved, (JV.str "Documents")])])
    pure this

initialize JR.registerClass {
    name := "GDNativeDirectories",
    javaName := "org.allbinary.game.canvas.GDNativeDirectories",
    super := "GDDirectories",
    interfaces := #[],
    isInterface := false,
    fields := #[("desktop", JV.null), ("documents", JV.null)],
    statics := #[],
    methods := #[
        ("installConfigured_0", #[], true, m_installConfigured_0), 
        ("existing_1", #["File"], true, m_existing_1), 
        ("desktopPath_0", #[], false, m_desktopPath_0), 
        ("documentsPath_0", #[], false, m_documentsPath_0), 
        ("validLeaf_1", #["String"], true, m_validLeaf_1), 
        ("makeDirectory_1", #["String"], false, m_makeDirectory_1), 
        ("jinit_1", #["File"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDNativeDirectories


