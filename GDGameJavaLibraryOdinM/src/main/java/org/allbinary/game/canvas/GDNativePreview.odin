// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.io.File
// jimport java.io.FileOutputStream
// jimport java.io.IOException
// jimport java.io.InputStream
// jimport java.net.HttpURLConnection
// jimport java.net.URL
// jimport java.net.URLEncoder
// jimport org.allbinary.logic.communication.log.LogUtil

// jclass GDNativePreview extends GDPreview implements Runnable
// jfield GDNativePreview logUtil lockObject home address project edited shownEdited isShown lastShow isRunning process lastProject
// jref GDNativePreview logUtil lockObject home address project edited shownEdited process lastProject
// jprivate GDNativePreview isHeld_0
// jprivate GDNativePreview start_0
// jprivate GDNativePreview write_1
// jprivate GDNativePreview connect_0
// jprivate GDNativePreview isAnswering_0
// jprivate GDNativePreview request_1
// jprivate GDNativePreview open_0
GDNativePreview__sinit: i64 = 0;
GDNativePreview__sv_LOAD: i64 = 0;
GDNativePreview__sget_LOAD :: proc() -> i64 { return jr_str("load?project="); }
GDNativePreview__sset_LOAD :: proc(v: i64) -> i64 { if GDNativePreview__sinit != 1 { GDNativePreview__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDNativePreview__sv_LOAD, v); return v; }
GDNativePreview__sv_EDITED: i64 = 0;
GDNativePreview__sget_EDITED :: proc() -> i64 { return jr_str("&game="); }
GDNativePreview__sset_EDITED :: proc(v: i64) -> i64 { if GDNativePreview__sinit != 1 { GDNativePreview__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDNativePreview__sv_EDITED, v); return v; }
GDNativePreview__sv_STOP: i64 = 0;
GDNativePreview__sget_STOP :: proc() -> i64 { return jr_str("stop"); }
GDNativePreview__sset_STOP :: proc(v: i64) -> i64 { if GDNativePreview__sinit != 1 { GDNativePreview__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDNativePreview__sv_STOP, v); return v; }
GDNativePreview__sv_PROTOCOL: i64 = 0;
GDNativePreview__sget_PROTOCOL :: proc() -> i64 { return jr_str("\"protocol\":3"); }
GDNativePreview__sset_PROTOCOL :: proc(v: i64) -> i64 { if GDNativePreview__sinit != 1 { GDNativePreview__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDNativePreview__sv_PROTOCOL, v); return v; }
GDNativePreview__sv_ENCODING: i64 = 0;
GDNativePreview__sget_ENCODING :: proc() -> i64 { return jr_str("UTF-8"); }
GDNativePreview__sset_ENCODING :: proc(v: i64) -> i64 { if GDNativePreview__sinit != 1 { GDNativePreview__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDNativePreview__sv_ENCODING, v); return v; }
GDNativePreview__sv_STATUS: i64 = 0;
GDNativePreview__sget_STATUS :: proc() -> i64 { return jr_str("status"); }
GDNativePreview__sset_STATUS :: proc(v: i64) -> i64 { if GDNativePreview__sinit != 1 { GDNativePreview__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDNativePreview__sv_STATUS, v); return v; }
GDNativePreview__sv_SHOW: i64 = 0;
GDNativePreview__sget_SHOW :: proc() -> i64 { return jr_str("show"); }
GDNativePreview__sset_SHOW :: proc(v: i64) -> i64 { if GDNativePreview__sinit != 1 { GDNativePreview__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDNativePreview__sv_SHOW, v); return v; }
GDNativePreview__sv_OPEN: i64 = 0;
GDNativePreview__sget_OPEN :: proc() -> i64 { return jr_str("open"); }
GDNativePreview__sset_OPEN :: proc(v: i64) -> i64 { if GDNativePreview__sinit != 1 { GDNativePreview__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDNativePreview__sv_OPEN, v); return v; }
GDNativePreview__sv_HELD_MILLIS: i64 = 0;
GDNativePreview__sget_HELD_MILLIS :: proc() -> i64 { return 500; }
GDNativePreview__sset_HELD_MILLIS :: proc(v: i64) -> i64 { if GDNativePreview__sinit != 1 { GDNativePreview__clinit(); if jexc != 0 { return 0; } } GDNativePreview__sv_HELD_MILLIS = v; return v; }
GDNativePreview__sv_TRIES: i64 = 0;
GDNativePreview__sget_TRIES :: proc() -> i64 { return 100; }
GDNativePreview__sset_TRIES :: proc(v: i64) -> i64 { if GDNativePreview__sinit != 1 { GDNativePreview__clinit(); if jexc != 0 { return 0; } } GDNativePreview__sv_TRIES = v; return v; }
GDNativePreview__sv_TRY_MILLIS: i64 = 0;
GDNativePreview__sget_TRY_MILLIS :: proc() -> i64 { return 200; }
GDNativePreview__sset_TRY_MILLIS :: proc(v: i64) -> i64 { if GDNativePreview__sinit != 1 { GDNativePreview__clinit(); if jexc != 0 { return 0; } } GDNativePreview__sv_TRY_MILLIS = v; return v; }
GDNativePreview__sv_CONNECT_MILLIS: i64 = 0;
GDNativePreview__sget_CONNECT_MILLIS :: proc() -> i64 { return 1000; }
GDNativePreview__sset_CONNECT_MILLIS :: proc(v: i64) -> i64 { if GDNativePreview__sinit != 1 { GDNativePreview__clinit(); if jexc != 0 { return 0; } } GDNativePreview__sv_CONNECT_MILLIS = v; return v; }
GDNativePreview__sv_READ_MILLIS: i64 = 0;
GDNativePreview__sget_READ_MILLIS :: proc() -> i64 { return 5000; }
GDNativePreview__sset_READ_MILLIS :: proc(v: i64) -> i64 { if GDNativePreview__sinit != 1 { GDNativePreview__clinit(); if jexc != 0 { return 0; } } GDNativePreview__sv_READ_MILLIS = v; return v; }
GDNativePreview__clinit :: proc() -> i64 {
    if GDNativePreview__sinit != 0 { return jr_classInitAgain(GDNativePreview__sinit, "org.allbinary.game.canvas.GDNativePreview"); }
    GDNativePreview__sinit = 1;
    GDPreview__clinit();
    jfm := jr_enter();
    jr_sset(&GDNativePreview__sv_LOAD, jr_str("load?project="));
    jr_tpop(jfm);
    jr_sset(&GDNativePreview__sv_EDITED, jr_str("&game="));
    jr_tpop(jfm);
    jr_sset(&GDNativePreview__sv_STOP, jr_str("stop"));
    jr_tpop(jfm);
    jr_sset(&GDNativePreview__sv_PROTOCOL, jr_str("\"protocol\":3"));
    jr_tpop(jfm);
    jr_sset(&GDNativePreview__sv_ENCODING, jr_str("UTF-8"));
    jr_tpop(jfm);
    jr_sset(&GDNativePreview__sv_STATUS, jr_str("status"));
    jr_tpop(jfm);
    jr_sset(&GDNativePreview__sv_SHOW, jr_str("show"));
    jr_tpop(jfm);
    jr_sset(&GDNativePreview__sv_OPEN, jr_str("open"));
    jr_tpop(jfm);
    GDNativePreview__sv_HELD_MILLIS = 500;
    jr_tpop(jfm);
    GDNativePreview__sv_TRIES = 100;
    jr_tpop(jfm);
    GDNativePreview__sv_TRY_MILLIS = 200;
    jr_tpop(jfm);
    GDNativePreview__sv_CONNECT_MILLIS = 1000;
    jr_tpop(jfm);
    GDNativePreview__sv_READ_MILLIS = 5000;
    jr_tpop(jfm);
    if jexc != 0 { GDNativePreview__sinit = 2; }
    return 0;
}
GDNativePreview__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDNativePreview__uset_logUtil(this, LogUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDNativePreview__uset_lockObject(this, Any__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDNativePreview__uset_lastProject(this, jr_str(""));
    jr_tpop(jfm);
    return 0;
}
GDNativePreview__s_installConfigured_0 :: proc() -> i64 {
    if GDNativePreview__sinit != 1 { GDNativePreview__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
    jbody: {
        l_home: i64 = jr_own(System__s_getProperty_2(jr_str("allbinary.gd.preview"), jr_str(""))); defer jr_ldrop(&l_home);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb((jx(jm_length_0(l_home)) or_break jbody) == 0)) || jt(jnot((jx(jm_isFile_0((jx(GDNativePreview__s_library_1((jx(File__new_1(l_home)) or_break jbody))) or_break jbody))) or_break jbody))))), jfm) {
            { return 0; }
        }
        GDPreview__s_install_1((jx(GDNativePreview__new_2((jx(File__new_1(l_home)) or_break jbody), (jx(jm_intValue_0((jx(Integer__s_getInteger_2(jr_str("allbinary.gd.preview.port"), 8097)) or_break jbody))) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_load_1((jx(GDPreview__s_getInstance_0()) or_break jbody), jr_str(""));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDNativePreview__init_2 :: proc(this: i64, p_home: i64, p_port: i64) -> i64 {
    l_home: i64 = p_home;
    l_port: i64 = p_port;
    GDPreview__init_0(this);
    if jexc != 0 { return 0; }
    GDNativePreview__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
    jbody: {
        GDNativePreview__uset_home(this, (jx(jm_getAbsoluteFile_0(l_home)) or_break jbody));
        jr_tpop(jfm);
        GDNativePreview__uset_address(this, jr_concat(jr_concat(jr_str("http://127.0.0.1:"), jr_strOfLong(l_port)), jr_str("/")));
        jr_tpop(jfm);
    }
    return 0;
}
GDNativePreview__new_2 :: proc(p_home: i64, p_port: i64) -> i64 {
    if GDNativePreview__sinit != 1 { GDNativePreview__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDNativePreview, jsize_GDNativePreview);
    GDNativePreview__init_2(this, p_home, p_port);
    if jexc != 0 { return 0; }
    return this;
}
GDNativePreview__s_library_1 :: proc(p_home: i64) -> i64 {
    if GDNativePreview__sinit != 1 { GDNativePreview__clinit(); if jexc != 0 { return 0; } }
    l_home: i64 = p_home;
    jfm := jr_enter();
    jbody: {
        { return jr_ret(File__new_2((jx(File__new_2(l_home, jr_str("lib"))) or_break jbody), jr_str("preview.jar")), jfm); }
    }
    return 0;
}
GDNativePreview__m_load_1 :: proc(this: i64, p_path: i64) -> i64 {
    l_path: i64 = p_path;
    jfm := jr_enter();
        if true {
            jlock: i64 = jr_own(GDNativePreview__uget_lockObject(this)); defer jr_ldrop(&jlock); jr_tpop(jfm);
            if jlock == 0 { jr_npe(); return 0; }
            GDNativePreview__uset_project(this, l_path);
            jr_tpop(jfm);
            GDNativePreview__uset_edited(this, 0);
            jr_tpop(jfm);
            GDNativePreview__uset_shownEdited(this, 0);
            jr_tpop(jfm);
            jm_start_0(this);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDNativePreview__m_show_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if true {
            jlock: i64 = jr_own(GDNativePreview__uget_lockObject(this)); defer jr_ldrop(&jlock); jr_tpop(jfm);
            if jlock == 0 { jr_npe(); return 0; }
            if jr_tv(jt((jx(jm_isHeld_0(this)) or_break jbody)), jfm) {
                { return 0; }
            }
            GDNativePreview__uset_isShown(this, 1);
            jr_tpop(jfm);
            jm_start_0(this);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDNativePreview__m_show_2 :: proc(this: i64, p_path: i64, p_text: i64) -> i64 {
    l_path: i64 = p_path;
    l_text: i64 = p_text;
    jfm := jr_enter();
    jbody: {
        if true {
            jlock: i64 = jr_own(GDNativePreview__uget_lockObject(this)); defer jr_ldrop(&jlock); jr_tpop(jfm);
            if jlock == 0 { jr_npe(); return 0; }
            if jr_tv(jt((jx(jm_isHeld_0(this)) or_break jbody)), jfm) {
                { return 0; }
            }
            l_isSame: i64 = (jb(GDNativePreview__uget_shownEdited(this) == 0) if jt(jb(l_text == 0)) else jm_equals_1(l_text, GDNativePreview__uget_shownEdited(this)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot(l_isSame)), jfm) {
                GDNativePreview__uset_project(this, l_path);
                jr_tpop(jfm);
                GDNativePreview__uset_edited(this, l_text);
                jr_tpop(jfm);
                GDNativePreview__uset_shownEdited(this, l_text);
                jr_tpop(jfm);
            }
            GDNativePreview__uset_isShown(this, 1);
            jr_tpop(jfm);
            jm_start_0(this);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDNativePreview__m_isHeld_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        l_time: i64 = System__s_currentTimeMillis_0();
        jr_tpop(jfm);
        l_isHeld: i64 = jb(jlsub(l_time, GDNativePreview__uget_lastShow(this)) < GDNativePreview__sget_HELD_MILLIS());
        jr_tpop(jfm);
        GDNativePreview__uset_lastShow(this, l_time);
        jr_tpop(jfm);
        { return jr_tv(l_isHeld, jfm); }
    return 0;
}
GDNativePreview__m_start_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        if jr_tv(jt(jnot(GDNativePreview__uget_isRunning(this))), jfm) {
            GDNativePreview__uset_isRunning(this, 1);
            jr_tpop(jfm);
            l_thread: i64 = jr_own(Thread__new_2(this, jr_str("GDPreview"))); defer jr_ldrop(&l_thread);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setDaemon_1(l_thread, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_start_0(l_thread);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDNativePreview__m_run_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        for jt(1) {
            l_nextProject: i64 = 0; defer jr_ldrop(&l_nextProject);
            l_nextEdited: i64 = 0; defer jr_ldrop(&l_nextEdited);
            l_isNextShown: i64 = 0;
            if true {
                jlock: i64 = jr_own(GDNativePreview__uget_lockObject(this)); defer jr_ldrop(&jlock); jr_tpop(jfm);
                if jlock == 0 { jr_npe(); return 0; }
                jr_lset(&l_nextProject, GDNativePreview__uget_project(this));
                jr_tpop(jfm);
                jr_lset(&l_nextEdited, GDNativePreview__uget_edited(this));
                jr_tpop(jfm);
                l_isNextShown = GDNativePreview__uget_isShown(this);
                jr_tpop(jfm);
                GDNativePreview__uset_project(this, 0);
                jr_tpop(jfm);
                GDNativePreview__uset_edited(this, 0);
                jr_tpop(jfm);
                GDNativePreview__uset_isShown(this, 0);
                jr_tpop(jfm);
                if jr_tv(jt(jb(jt(jb(l_nextProject == 0)) && jt(jnot(l_isNextShown)))), jfm) {
                    GDNativePreview__uset_isRunning(this, 0);
                    jr_tpop(jfm);
                    { return 0; }
                }
            }
            jtry_2: {
                l_isNew: i64 = jm_connect_0(this);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_2; }
                l_path: i64 = jr_own((GDNativePreview__uget_lastProject(this) if jt(jb(jt(jb(l_nextProject == 0)) && jt(l_isNew))) else l_nextProject)); defer jr_ldrop(&l_path);
                jr_tpop(jfm);
                if jr_tv(jt(jb(jt(jb(l_path != 0)) && jt(jb((jx(jm_length_0(l_path)) or_break jtry_2) > 0)))), jfm) {
                    GDNativePreview__uset_lastProject(this, l_path);
                    jr_tpop(jfm);
                    l_file: i64 = jr_own(File__new_1(l_path)); defer jr_ldrop(&l_file);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_2; }
                    l_command: i64 = jr_own(jr_concat(GDNativePreview__sget_LOAD(), URLEncoder__s_encode_2((jx(jm_getParent_0((jx(jm_getAbsoluteFile_0(l_file)) or_break jtry_2))) or_break jtry_2), GDNativePreview__sget_ENCODING()))); defer jr_ldrop(&l_command);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_2; }
                    if jr_tv(jt(jb(l_nextEdited != 0)), jfm) {
                        jr_lset(&l_command, jr_concat(jr_concat(l_command, GDNativePreview__sget_EDITED()), URLEncoder__s_encode_2((jx(jm_getPath_0((jx(jm_write_1(this, l_nextEdited)) or_break jtry_2))) or_break jtry_2), GDNativePreview__sget_ENCODING())));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_2; }
                    }
                    jm_request_1(this, l_command);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_2; }
                }
                if jr_tv(jt(jb(jt(l_isNextShown) && jt(jnot((jx(jm_equals_1((jx(jm_request_1(this, GDNativePreview__sget_SHOW())) or_break jtry_2), GDNativePreview__sget_OPEN())) or_break jtry_2))))), jfm) {
                    jm_open_0(this);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_2; }
                }
            }
            if jexc != 0 && (jr_catch(jcid_Exception)) {
                l_e: i64 = jr_excTake(); defer jr_ldrop(&l_e); jr_tpop(jfm);
                jm_put_4(GDNativePreview__uget_logUtil(this), jr_str("The preview server did not answer"), this, jr_str("run"), l_e);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDNativePreview__m_write_1 :: proc(this: i64, p_text: i64) -> i64 {
    l_text: i64 = p_text;
    jfm := jr_enter();
    jbody: {
        l_folder: i64 = jr_own(File__new_2((jx(File__new_2(GDNativePreview__uget_home(this), jr_str("work"))) or_break jbody), jr_str("edited"))); defer jr_ldrop(&l_folder);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_mkdirs_0(l_folder);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_file: i64 = jr_own(File__new_2(l_folder, jr_str("game.json"))); defer jr_ldrop(&l_file);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_output: i64 = jr_own(FileOutputStream__new_1(l_file)); defer jr_ldrop(&l_output);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jfin_4: {
        jtry_4: {
            jr_writeArray(l_output, (jx(jm_getBytes_1(l_text, GDNativePreview__sget_ENCODING())) or_break jtry_4));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_4; }
        }
        }
        if true {
            jsave_4 := jr_excTake(); defer jr_ldrop(&jsave_4); jr_tpop(jfm);
            jm_close_0(l_output);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jexc == 0 { jexc = jsave_4; jsave_4 = 0; }
        }
        if jexc != 0 { return 0; }
        { return jr_ret(l_file, jfm); }
    }
    return 0;
}
GDNativePreview__m_connect_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_isAnswering_0(this)) or_break jbody)), jfm) {
            if jr_tv(jt(jb((jx(jm_indexOf_1((jx(jm_request_1(this, GDNativePreview__sget_STATUS())) or_break jbody), GDNativePreview__sget_PROTOCOL())) or_break jbody) >= 0)), jfm) {
                { return 0; }
            }
            jm_request_1(this, GDNativePreview__sget_STOP());
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_index: i64 = 0; jr_tpop(jfm);
                jfirst_6 := true;
                for {
                    if !jfirst_6 {
                        l_index = ji(l_index + 1); jr_tpop(jfm);
                    }
                    jfirst_6 = false;
                    if !jr_tv(jt(jb(jt(jb(l_index < GDNativePreview__sget_TRIES())) && jt((jx(jm_isAnswering_0(this)) or_break jbody)))), jfm) { break; }
                Thread__s_sleep_1(GDNativePreview__sget_TRY_MILLIS());
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
        }
        l_java: i64 = jr_own(System__s_getProperty_2(jr_str("allbinary.gd.preview.java"), (jx(jm_getPath_0((jx(File__new_2((jx(File__new_2((jx(System__s_getProperty_1(jr_str("java.home"))) or_break jbody), jr_str("bin"))) or_break jbody), jr_str("java"))) or_break jbody))) or_break jbody))); defer jr_ldrop(&l_java);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_builder: i64 = jr_own(ProcessBuilder__new_1(jr_arrayOfR([]i64{l_java, jr_str("-Xmx2500m"), jr_str("-Dallbinary.preview.parent=true"), jr_concat(jr_str("-Djava.io.tmpdir="), (jx(jm_getPath_0((jx(File__new_2(GDNativePreview__uget_home(this), jr_str("work"))) or_break jbody))) or_break jbody)), jr_str("-jar"), (jx(jm_getPath_0((jx(GDNativePreview__s_library_1(GDNativePreview__uget_home(this))) or_break jbody))) or_break jbody), jr_concat(jr_strOfLong((jx(jm_getPort_0((jx(URL__new_1(GDNativePreview__uget_address(this))) or_break jbody))) or_break jbody)), jr_str("")), (jx(jm_getPath_0(GDNativePreview__uget_home(this))) or_break jbody)}))); defer jr_ldrop(&l_builder);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_directory_1(l_builder, (jx(File__new_2((jx(File__new_2(GDNativePreview__uget_home(this), jr_str("templates"))) or_break jbody), jr_str("GDToolJavaLibraryM"))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_redirectErrorStream_1(l_builder, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDNativePreview__uset_process(this, (jx(jm_start_0(l_builder)) or_break jbody));
        jr_tpop(jfm);
        l_output: i64 = jr_own(Thread__new_2((jx(Output__new_1((jx(jm_getInputStream_0(GDNativePreview__uget_process(this))) or_break jbody))) or_break jbody), jr_str("GDPreviewOutput"))); defer jr_ldrop(&l_output);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setDaemon_1(l_output, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_start_0(l_output);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_7 := true;
            for {
                if !jfirst_7 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_7 = false;
                if !jr_tv(jt(jb(l_index < GDNativePreview__sget_TRIES())), jfm) { break; }
            Thread__s_sleep_1(GDNativePreview__sget_TRY_MILLIS());
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_isAnswering_0(this)) or_break jbody)), jfm) {
                { return 1; }
            }
            }
        }
        jm_destroy_0(GDNativePreview__uget_process(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jthrow(IOException__new_1(GDNativePreview__uget_address(this)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDNativePreview__m_isAnswering_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jtry_8: {
            jm_request_1(this, GDNativePreview__sget_STATUS());
            jr_tpop(jfm);
            if jexc != 0 { break jtry_8; }
            { return 1; }
        }
        if jexc != 0 && (jr_catch(jcid_IOException)) {
            l_notStarted: i64 = jr_excTake(); defer jr_ldrop(&l_notStarted); jr_tpop(jfm);
            { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDNativePreview__m_request_1 :: proc(this: i64, p_command: i64) -> i64 {
    l_command: i64 = p_command;
    jfm := jr_enter();
    jbody: {
        l_connection: i64 = jr_own(jm_openConnection_0((jx(URL__new_1(jr_concat(jr_concat(GDNativePreview__uget_address(this), jr_str("preview/")), l_command))) or_break jbody))); defer jr_ldrop(&l_connection);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setConnectTimeout_1(l_connection, GDNativePreview__sget_CONNECT_MILLIS());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setReadTimeout_1(l_connection, GDNativePreview__sget_READ_MILLIS());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jgo_10: i64 = 0;
        jret_10: i64 = 0; defer jr_ldrop(&jret_10);
        jfin_10: {
        jtry_10: {
            if jr_tv(jt(jb((jx(jm_getResponseCode_0(l_connection)) or_break jtry_10) != HttpURLConnection__sget_HTTP_OK())), jfm) {
                jthrow(IOException__new_1(jr_concat(jr_concat(l_command, jr_str(" ")), jr_strOfLong((jx(jm_getResponseCode_0(l_connection)) or_break jtry_10)))));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_10; }
            }
            l_answer: i64 = jr_own(StringBuilder__new_0()); defer jr_ldrop(&l_answer);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_10; }
            l_input: i64 = jr_own(jm_getInputStream_0(l_connection)); defer jr_ldrop(&l_input);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_10; }
            jfin_12: {
            jtry_12: {
                l_next: i64 = jm_read_0(l_input);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_12; }
                for jr_tv(jt(jb(l_next != (-1))), jfm) {
                    jm_append_1(l_answer, jr_strOfChar(jr_c16(l_next)));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_12; }
                    l_next = jm_read_0(l_input);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_12; }
                }
            }
            }
            if true {
                jsave_12 := jr_excTake(); defer jr_ldrop(&jsave_12); jr_tpop(jfm);
                jm_close_0(l_input);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_10; }
                if jexc == 0 { jexc = jsave_12; jsave_12 = 0; }
            }
            if jexc != 0 { break jtry_10; }
            { jr_lset(&jret_10, (jx(jm_toString_0(l_answer)) or_break jtry_10)); jgo_10 = 1; break jfin_10; }
        }
        }
        if true {
            jsave_10 := jr_excTake(); defer jr_ldrop(&jsave_10); jr_tpop(jfm);
            jm_disconnect_0(l_connection);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jexc == 0 { jexc = jsave_10; jsave_10 = 0; }
        }
        if jexc != 0 { return 0; }
        if jgo_10 == 1 { return jr_ret(jret_10, jfm); }
    }
    return 0;
}
GDNativePreview__m_open_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_equals_1(jr_str("true"), (jx(System__s_getProperty_1(jr_str("allbinary.test.blockExternalLaunch"))) or_break jbody))) or_break jbody)), jfm) {
            jm_putF_3(GDNativePreview__uget_logUtil(this), jr_concat(jr_str("Blocked "), GDNativePreview__uget_address(this)), this, jr_str("open"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        l_system: i64 = jr_own(jm_toLowerCase_0((jx(System__s_getProperty_2(jr_str("os.name"), jr_str(""))) or_break jbody))); defer jr_ldrop(&l_system);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_command: i64 = 0; defer jr_ldrop(&l_command);
        if jr_tv(jt((jx(jm_startsWith_1(l_system, jr_str("windows"))) or_break jbody)), jfm) {
            jr_lset(&l_command, jr_arrayOfR([]i64{jr_str("rundll32"), jr_str("url.dll,FileProtocolHandler"), GDNativePreview__uget_address(this)}));
            jr_tpop(jfm);
        } else if jr_tv(jt((jx(jm_startsWith_1(l_system, jr_str("mac"))) or_break jbody)), jfm) {
            jr_lset(&l_command, jr_arrayOfR([]i64{jr_str("open"), GDNativePreview__uget_address(this)}));
            jr_tpop(jfm);
        } else {
            jr_lset(&l_command, jr_arrayOfR([]i64{jr_str("xdg-open"), GDNativePreview__uget_address(this)}));
            jr_tpop(jfm);
        }
        jm_start_0((jx(ProcessBuilder__new_1(l_command)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

// jclass Output extends Object implements Runnable
// jfield Output input
// jref Output input
// jouter Output GDNativePreview
Output__sinit: i64 = 0;
Output__clinit :: proc() -> i64 {
    if Output__sinit != 0 { return jr_classInitAgain(Output__sinit, "org.allbinary.game.canvas.GDNativePreview$Output"); }
    Output__sinit = 1;
    Object__clinit();
    if jexc != 0 { Output__sinit = 2; }
    return 0;
}
Output__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Output__init_1 :: proc(this: i64, p_input: i64) -> i64 {
    l_input: i64 = p_input;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Output__initFields(this);
    jfm := jr_enter();
            Output__uset_input(this, l_input);
            jr_tpop(jfm);
    return 0;
}
Output__new_1 :: proc(p_input: i64) -> i64 {
    if Output__sinit != 1 { Output__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Output, jsize_Output);
    Output__init_1(this, p_input);
    if jexc != 0 { return 0; }
    return this;
}
Output__m_run_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
            l_bytes: i64 = jr_own(jr_newArray(4096)); defer jr_ldrop(&l_bytes);
            jr_tpop(jfm);
            jtry_15: {
                for jr_tv(jt(jb((jx(jm_read_1(Output__uget_input(this), l_bytes)) or_break jtry_15) >= 0)), jfm) {
                    Thread__s_yield_0();
                }
            }
            if jexc != 0 && (jr_catch(jcid_IOException)) {
                l_closed: i64 = jr_excTake(); defer jr_ldrop(&l_closed); jr_tpop(jfm);
            }
            if jexc != 0 { return 0; }
    return 0;
}

