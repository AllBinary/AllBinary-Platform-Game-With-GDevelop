// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.io.File
// jimport java.io.IOException
// jimport org.allbinary.logic.io.file.AbFileSystem
// jimport org.allbinary.logic.io.file.FileSystem

// jclass GDNativeDirectories extends GDDirectories
// jfield GDNativeDirectories desktop documents
// jref GDNativeDirectories desktop documents
GDNativeDirectories__sinit: i64 = 0;
GDNativeDirectories__clinit :: proc() -> i64 {
    if GDNativeDirectories__sinit != 0 { return jr_classInitAgain(GDNativeDirectories__sinit, "org.allbinary.game.canvas.GDNativeDirectories"); }
    GDNativeDirectories__sinit = 1;
    GDDirectories__clinit();
    if jexc != 0 { GDNativeDirectories__sinit = 2; }
    return 0;
}
GDNativeDirectories__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDNativeDirectories__s_installConfigured_0 :: proc() -> i64 {
    if GDNativeDirectories__sinit != 1 { GDNativeDirectories__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
    jbody: {
        l_root: i64 = jr_own(System__s_getProperty_2(jr_str("allbinary.gd.directoryRoot"), jr_str(""))); defer jr_ldrop(&l_root);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_isEmpty_0(l_root)) or_break jbody)), jfm) {
            { return 0; }
        }
        jtry_1: {
            GDDirectories__s_install_1((jx(GDNativeDirectories__new_1((jx(File__new_1(l_root)) or_break jtry_1))) or_break jtry_1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
        }
        if jexc != 0 && (jr_catch(jcid_IOException) || jr_catch(jcid_SecurityException)) {
            l_invalidRoot: i64 = jr_excTake(); defer jr_ldrop(&l_invalidRoot); jr_tpop(jfm);
            GDDirectories__s_install_1((jx(GDDirectories__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDNativeDirectories__init_1 :: proc(this: i64, p_root: i64) -> i64 {
    l_root: i64 = p_root;
    GDDirectories__init_0(this);
    if jexc != 0 { return 0; }
    GDNativeDirectories__initFields(this);
    jfm := jr_enter();
    jbody: {
        l_approved: i64 = jr_own(GDNativeDirectories__s_existing_1(l_root)); defer jr_ldrop(&l_approved);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDNativeDirectories__uset_desktop(this, (jx(GDNativeDirectories__s_existing_1((jx(File__new_2(l_approved, jr_str("Desktop"))) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        GDNativeDirectories__uset_documents(this, (jx(GDNativeDirectories__s_existing_1((jx(File__new_2(l_approved, jr_str("Documents"))) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
    }
    return 0;
}
GDNativeDirectories__new_1 :: proc(p_root: i64) -> i64 {
    if GDNativeDirectories__sinit != 1 { GDNativeDirectories__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDNativeDirectories, jsize_GDNativeDirectories);
    GDNativeDirectories__init_1(this, p_root);
    if jexc != 0 { return 0; }
    return this;
}
GDNativeDirectories__s_existing_1 :: proc(p_directory: i64) -> i64 {
    if GDNativeDirectories__sinit != 1 { GDNativeDirectories__clinit(); if jexc != 0 { return 0; } }
    l_directory: i64 = p_directory;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jnot((jx(jm_isAbsolute_0(l_directory)) or_break jbody))) || jt(jb((jx(jm_getParentFile_0(l_directory)) or_break jbody) == 0)))) || jt(jnot((jx(jm_isDirectory_1((jx(AbFileSystem__s_getInstance_0()) or_break jbody), (jx(jm_getPath_0(l_directory)) or_break jbody))) or_break jbody))))) || jt(jnot((jx(jm_equals_1(l_directory, (jx(jm_getCanonicalFile_0(l_directory)) or_break jbody))) or_break jbody))))), jfm) {
            jthrow(IOException__new_1(jr_str("Expected an existing, canonical directory")));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_ret(l_directory, jfm); }
    }
    return 0;
}
GDNativeDirectories__m_desktopPath_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(jm_getPath_0(GDNativeDirectories__uget_desktop(this)), jfm); }
    return 0;
}
GDNativeDirectories__m_documentsPath_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(jm_getPath_0(GDNativeDirectories__uget_documents(this)), jfm); }
    return 0;
}
GDNativeDirectories__s_validLeaf_1 :: proc(p_name: i64) -> i64 {
    if GDNativeDirectories__sinit != 1 { GDNativeDirectories__clinit(); if jexc != 0 { return 0; } }
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(jt((jx(jm_isEmpty_0(l_name)) or_break jbody)) || jt(jb((jx(jm_length_0(l_name)) or_break jbody) > 255)))) || jt(jnot((jx(jm_equals_1(l_name, (jx(jm_trim_0(l_name)) or_break jbody))) or_break jbody))))) || jt((jx(jm_endsWith_1(l_name, jr_str("."))) or_break jbody)))), jfm) {
            { return 0; }
        }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_3 := true;
            for {
                if !jfirst_3 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_3 = false;
                if !jr_tv(jt(jb(l_index < (jx(jm_length_0(l_name)) or_break jbody))), jfm) { break; }
            l_c: i64 = jm_charAt_1(l_name, l_index);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt(jnot((jx(Character__s_isLetterOrDigit_1(l_c)) or_break jbody))) && jt(jb(l_c != 32)))) && jt(jb(l_c != 95)))) && jt(jb(l_c != 45)))) && jt(jb(l_c != 46)))), jfm) {
                { return 0; }
            }
            }
        }
        l_dot: i64 = String__m_indexOfChar_1(l_name, 46);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_base: i64 = jr_own(jm_trim_0(((l_name if jt(jb(l_dot < 0)) else (jx(jm_substring_2(l_name, 0, l_dot)) or_break jbody))))); defer jr_ldrop(&l_base);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt((jx(jm_isEmpty_0(l_base)) or_break jbody)) || jt((jx(jm_equalsIgnoreCase_1(l_base, jr_str("con"))) or_break jbody)))) || jt((jx(jm_equalsIgnoreCase_1(l_base, jr_str("prn"))) or_break jbody)))) || jt((jx(jm_equalsIgnoreCase_1(l_base, jr_str("aux"))) or_break jbody)))) || jt((jx(jm_equalsIgnoreCase_1(l_base, jr_str("nul"))) or_break jbody)))), jfm) {
            { return 0; }
        }
        { return jr_tv(jb(jt(jb(jt(jb((jx(jm_length_0(l_base)) or_break jbody) != 4)) || jt(jnot((jx(Character__s_isDigit_1((jx(jm_charAt_1(l_base, 3)) or_break jbody))) or_break jbody))))) || jt((jb(jt(jnot((jx(jm_regionMatches_5(l_base, 1, 0, jr_str("com"), 0, 3)) or_break jbody))) && jt(jnot(jm_regionMatches_5(l_base, 1, 0, jr_str("lpt"), 0, 3))))))), jfm); }
    }
    return 0;
}
GDNativeDirectories__m_makeDirectory_1 :: proc(this: i64, p_path: i64) -> i64 {
    l_path: i64 = p_path;
    jfm := jr_enter();
        jtry_4: {
            l_parent: i64 = 0; defer jr_ldrop(&l_parent);
            if jr_tv(jt((jx(jm_startsWith_1(l_path, jr_concat((jx(jm_desktopPath_0(this)) or_break jtry_4), jr_strOfChar((jx(FileSystem__s_PathDelimiter_0()) or_break jtry_4))))) or_break jtry_4)), jfm) {
                jr_lset(&l_parent, GDNativeDirectories__uget_desktop(this));
                jr_tpop(jfm);
            } else if jr_tv(jt((jx(jm_startsWith_1(l_path, jr_concat((jx(jm_documentsPath_0(this)) or_break jtry_4), jr_strOfChar((jx(FileSystem__s_PathDelimiter_0()) or_break jtry_4))))) or_break jtry_4)), jfm) {
                jr_lset(&l_parent, GDNativeDirectories__uget_documents(this));
                jr_tpop(jfm);
            } else {
                { return 0; }
            }
            l_leaf: i64 = jr_own(jm_substring_1(l_path, ji((jx(jm_length_0((jx(jm_getPath_0(l_parent)) or_break jtry_4))) or_break jtry_4) + 1))); defer jr_ldrop(&l_leaf);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_4; }
            if jr_tv(jt(jnot((jx(GDNativeDirectories__s_validLeaf_1(l_leaf)) or_break jtry_4))), jfm) {
                { return 0; }
            }
            l_child: i64 = jr_own(File__new_2((jx(GDNativeDirectories__s_existing_1(l_parent)) or_break jtry_4), l_leaf)); defer jr_ldrop(&l_child);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_4; }
            if jr_tv(jt(jb(jt(jnot((jx(jm_equals_1(l_child, (jx(jm_getCanonicalFile_0(l_child)) or_break jtry_4))) or_break jtry_4))) || jt((jx(jm_isDirectoryOrFile_1((jx(AbFileSystem__s_getInstance_0()) or_break jtry_4), (jx(jm_getPath_0(l_child)) or_break jtry_4))) or_break jtry_4)))), jfm) {
                { return 0; }
            }
            { return jr_tv((jx(jm_mkdir_0(l_child)) or_break jtry_4), jfm); }
        }
        if jexc != 0 && (jr_catch(jcid_IOException) || jr_catch(jcid_SecurityException)) {
            l_invalidDirectory: i64 = jr_excTake(); defer jr_ldrop(&l_invalidDirectory); jr_tpop(jfm);
            { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}

