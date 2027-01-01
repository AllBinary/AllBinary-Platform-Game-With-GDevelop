// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.io.IOException
// jimport java.util.ArrayList
// jimport java.util.HashMap
// jimport java.util.HashSet
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject

// jclass GDDialogueTree extends Object
// jfield GDDialogueTree branches visited flags lines choices destinations enabled offsets directives commands nextDirective kind line command parameters cursor visible selected changed called waitUntil
// jref GDDialogueTree branches visited flags lines choices destinations enabled offsets directives commands kind line command parameters
// jprivate GDDialogueTree condition_1
// jprivate GDDialogueTree active_0
// jprivate GDDialogueTree command_2
// jprivate GDDialogueTree select_2
// jprivate GDDialogueTree runDirectives_1
// jprivate GDDialogueTree saveState_0
// jprivate GDDialogueTree loadState_1
GDDialogueTree__sinit: i64 = 0;
GDDialogueTree__sv_RESOURCES: i64 = 0;
GDDialogueTree__sget_RESOURCES :: proc() -> i64 { if GDDialogueTree__sinit != 1 { GDDialogueTree__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDDialogueTree__sv_RESOURCES); }
GDDialogueTree__sset_RESOURCES :: proc(v: i64) -> i64 { if GDDialogueTree__sinit != 1 { GDDialogueTree__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDDialogueTree__sv_RESOURCES, v); return v; }
GDDialogueTree__sv_HEX: i64 = 0;
GDDialogueTree__sget_HEX :: proc() -> i64 { return jr_str("0123456789abcdef"); }
GDDialogueTree__sset_HEX :: proc(v: i64) -> i64 { if GDDialogueTree__sinit != 1 { GDDialogueTree__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDDialogueTree__sv_HEX, v); return v; }
GDDialogueTree__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDDialogueTree__sv_RESOURCES, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    jr_sset(&GDDialogueTree__sv_HEX, jr_str("0123456789abcdef"));
    jr_tpop(jfm);
    return 0;
}
GDDialogueTree__clinit :: proc() -> i64 {
    if GDDialogueTree__sinit != 0 { return jr_classInitAgain(GDDialogueTree__sinit, "org.allbinary.game.canvas.GDDialogueTree"); }
    GDDialogueTree__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDDialogueTree__sinit = 2; return 0; }
    GDDialogueTree__sbody();
    if jexc != 0 { GDDialogueTree__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDDialogueTree__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDDialogueTree__uset_branches(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDDialogueTree__uset_visited(this, HashSet__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDDialogueTree__uset_flags(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDDialogueTree__uset_lines(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDDialogueTree__uset_choices(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDDialogueTree__uset_destinations(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDDialogueTree__uset_enabled(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDDialogueTree__uset_offsets(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDDialogueTree__uset_directives(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDDialogueTree__uset_commands(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDDialogueTree__uset_kind(this, jr_str(""));
    jr_tpop(jfm);
    GDDialogueTree__uset_line(this, jr_str(""));
    jr_tpop(jfm);
    GDDialogueTree__uset_command(this, jr_str(""));
    jr_tpop(jfm);
    GDDialogueTree__uset_parameters(this, jr_str(""));
    jr_tpop(jfm);
    GDDialogueTree__uset_changed(this, (-1));
    jr_tpop(jfm);
    GDDialogueTree__uset_called(this, (-1));
    jr_tpop(jfm);
    return 0;
}
GDDialogueTree__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDDialogueTree__initFields(this);
}
GDDialogueTree__new_0 :: proc() -> i64 {
    if GDDialogueTree__sinit != 1 { GDDialogueTree__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDDialogueTree, jsize_GDDialogueTree);
    GDDialogueTree__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDDialogueTree__s_register_2 :: proc(p_name: i64, p_chunks: i64) -> i64 {
    if GDDialogueTree__sinit != 1 { GDDialogueTree__clinit(); if jexc != 0 { return 0; } }
    l_name: i64 = p_name;
    l_chunks: i64 = p_chunks;
    jfm := jr_enter();
    jbody: {
        l_count: i64 = 0;
        if true {
            jiterable_1 := jr_own(l_chunks); defer jr_ldrop(&jiterable_1); jr_tpop(jfm);
            jindex_1: i64 = 0;
            for jindex_1 < jr_alen(jiterable_1) {
                l_chunk: i64 = jr_own(jr_aget(jiterable_1, jindex_1)); defer jr_ldrop(&l_chunk); jr_tpop(jfm);
                jindex_1 += 1;
            if jr_tv(jt(jb((((jx(jm_length_0(l_chunk)) or_break jbody) & 1)) != 0)), jfm) {
                jthrow(IOException__new_1(jr_str("Incomplete dialogue data")));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            l_count = ji(l_count + jidiv(jm_length_0(l_chunk), 2));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        l_bytes: i64 = jr_own(jr_newArray(l_count)); defer jr_ldrop(&l_bytes);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_index: i64 = 0;
        if true {
            jiterable_2 := jr_own(l_chunks); defer jr_ldrop(&jiterable_2); jr_tpop(jfm);
            jindex_2: i64 = 0;
            for jindex_2 < jr_alen(jiterable_2) {
                l_chunk: i64 = jr_own(jr_aget(jiterable_2, jindex_2)); defer jr_ldrop(&l_chunk); jr_tpop(jfm);
                jindex_2 += 1;
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_3 := true;
                for {
                    if !jfirst_3 {
                        l_i = ji(l_i + 2); jr_tpop(jfm);
                    }
                    jfirst_3 = false;
                    if !jr_tv(jt(jb(l_i < (jx(jm_length_0(l_chunk)) or_break jbody))), jfm) { break; }
                l_high: i64 = String__m_indexOfChar_1(GDDialogueTree__sget_HEX(), (jx(jm_charAt_1(l_chunk, l_i)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_low: i64 = String__m_indexOfChar_1(GDDialogueTree__sget_HEX(), (jx(jm_charAt_1(l_chunk, ji(l_i + 1))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(l_high < 0)) || jt(jb(l_low < 0)))), jfm) {
                    jthrow(IOException__new_1(jr_str("Invalid dialogue data")));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                jr_aset(l_bytes, jr_postinc(&l_index), jr_i8((((jishl(l_high, 4)) | l_low))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            }
        }
        if jexc != 0 { return 0; }
        jm_put_2(GDDialogueTree__sget_RESOURCES(), l_name, (jx(jr_newString1(l_bytes)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDDialogueTree__m_load_1 :: proc(this: i64, p_file: i64) -> i64 {
    l_file: i64 = p_file;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt((jx(jm_isEmpty_0(l_file)) or_break jbody)) || jt((jx(jm_contains_1(l_file, jr_str(".."))) or_break jbody)))) || jt((jx(jm_contains_1(l_file, jr_str(":"))) or_break jbody)))) || jt((jx(jm_contains_1(l_file, jr_str("/"))) or_break jbody)))) || jt((jx(jm_contains_1(l_file, jr_str("\\"))) or_break jbody)))), jfm) {
            jthrow(IOException__new_1(jr_str("Expected a local dialogue resource")));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDDialogueTree__sget_RESOURCES(), l_file)) or_break jbody))), jfm) {
            jthrow(IOException__new_1(jr_concat(jr_str("Missing dialogue file "), l_file)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_read_1(this, (jx(jm_get_1(GDDialogueTree__sget_RESOURCES(), l_file)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDDialogueTree__m_read_1 :: proc(this: i64, p_data: i64) -> i64 {
    l_data: i64 = p_data;
    jfm := jr_enter();
    jbody: {
        l_tree: i64 = jr_own(JSONArray__new_b_1(l_data)); defer jr_ldrop(&l_tree);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDDialogueTree__uget_branches(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDDialogueTree__uset_kind(this, jr_str(""));
        jr_tpop(jfm);
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_4 := true;
            for {
                if !jfirst_4 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_4 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_length_0(l_tree)) or_break jbody))), jfm) { break; }
            l_node: i64 = jr_own(jm_getJSONObject_1(l_tree, l_i)); defer jr_ldrop(&l_node);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_2(GDDialogueTree__uget_branches(this), (jx(jm_trim_0((jx(jm_getString_1(l_node, jr_str("title"))) or_break jbody))) or_break jbody), (jx(jm_getString_1(l_node, jr_str("body"))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDDialogueTree__m_condition_1 :: proc(this: i64, p_text: i64) -> i64 {
    l_text: i64 = p_text;
    jfm := jr_enter();
    jbody: {
        l_and: i64 = jm_indexOf_1(l_text, jr_str(" and "));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_and >= 0)), jfm) {
            { return jr_tv(jb(jt((jx(jm_condition_1(this, (jx(jm_substring_2(l_text, 0, l_and)) or_break jbody))) or_break jbody)) && jt(jm_condition_1(this, (jx(jm_substring_1(l_text, ji(l_and + 5))) or_break jbody)))), jfm); }
        }
        l_eq: i64 = jm_indexOf_1(l_text, jr_str("=="));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_key: i64 = jr_own(jm_trim_0((jx(jm_replace_2(((l_text if jt(jb(l_eq < 0)) else (jx(jm_substring_2(l_text, 0, l_eq)) or_break jbody))), jr_str("$"), jr_str(""))) or_break jbody))); defer jr_ldrop(&l_key);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_expected: i64 = jb(jt(jb(l_eq < 0)) || jt(jm_equalsIgnoreCase_1(jr_str("true"), (jx(jm_trim_0((jx(jm_substring_1(l_text, ji(l_eq + 2))) or_break jbody))) or_break jbody))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jb(jm_booleanValue_0(jm_getOrDefault_2(GDDialogueTree__uget_flags(this), l_key, Boolean__s_valueOf_1(0))) == l_expected), jfm); }
    }
    return 0;
}
GDDialogueTree__m_active_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt((jx(jm_isEmpty_0(GDDialogueTree__uget_enabled(this))) or_break jbody)) || jt(jm_booleanValue_0(jm_get_1(GDDialogueTree__uget_enabled(this), ji((jx(jm_size_0(GDDialogueTree__uget_enabled(this))) or_break jbody) - 1))))), jfm); }
    }
    return 0;
}
GDDialogueTree__m_start_2 :: proc(this: i64, p_title: i64, p_frame: i64) -> i64 {
    l_title: i64 = p_title;
    l_frame: i64 = p_frame;
    jfm := jr_enter();
    jbody: {
        GDDialogueTree__uset_kind(this, jr_str(""));
        jr_tpop(jfm);
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDDialogueTree__uget_branches(this), l_title)) or_break jbody))), jfm) {
            { return 0; }
        }
        jm_add_1(GDDialogueTree__uget_visited(this), l_title);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDDialogueTree__uget_lines(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDDialogueTree__uget_enabled(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDDialogueTree__uget_choices(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDDialogueTree__uget_destinations(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDDialogueTree__uset_cursor(this, 0);
        jr_tpop(jfm);
        GDDialogueTree__uset_waitUntil(this, 0);
        jr_tpop(jfm);
        GDDialogueTree__uset_line(this, jr_str(""));
        jr_tpop(jfm);
        GDDialogueTree__uset_visible(this, 0);
        jr_tpop(jfm);
        l_body: i64 = jr_own(jm_get_1(GDDialogueTree__uget_branches(this), l_title)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_at: i64 = 0; jr_tpop(jfm);
            jfirst_5 := true;
            for {
                jfirst_5 = false;
                if !jr_tv(jt(jb(l_at < (jx(jm_length_0(l_body)) or_break jbody))), jfm) { break; }
            l_end: i64 = String__m_indexOfChar_2(l_body, 10, l_at);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_line: i64 = jr_own(jm_trim_0((jx(jm_substring_2(l_body, l_at, ((jx(jm_length_0(l_body)) or_break jbody) if jt(jb(l_end < 0)) else l_end))) or_break jbody))); defer jr_ldrop(&l_line);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jm_isEmpty_0(l_line)) or_break jbody))), jfm) {
                jm_add_1(GDDialogueTree__uget_lines(this), l_line);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            l_at = (jm_length_0(l_body) if jt(jb(l_end < 0)) else ji(l_end + 1));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        jm_next_1(this, l_frame);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDDialogueTree__m_command_2 :: proc(this: i64, p_token: i64, p_frame: i64) -> i64 {
    l_token: i64 = p_token;
    l_frame: i64 = p_frame;
    jfm := jr_enter();
    jbody: {
        l_space: i64 = String__m_indexOfChar_1(l_token, 32);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_name: i64 = jr_own((l_token if jt(jb(l_space < 0)) else jm_substring_2(l_token, 0, l_space))); defer jr_ldrop(&l_name);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_arguments: i64 = jr_own((jr_str("") if jt(jb(l_space < 0)) else jm_trim_0((jx(jm_substring_1(l_token, ji(l_space + 1))) or_break jbody)))); defer jr_ldrop(&l_arguments);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_equals_1(jr_str("if"), l_name)) or_break jbody)), jfm) {
            jm_add_1(GDDialogueTree__uget_enabled(this), Boolean__s_valueOf_1(jb(jt((jx(jm_active_0(this)) or_break jbody)) && jt((jx(jm_condition_1(this, l_arguments)) or_break jbody)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("else"), l_name)) or_break jbody)) && jt(jnot((jx(jm_isEmpty_0(GDDialogueTree__uget_enabled(this))) or_break jbody))))), jfm) {
            l_prior: i64 = jm_booleanValue_0(jm_removeAt_1(GDDialogueTree__uget_enabled(this), ji((jx(jm_size_0(GDDialogueTree__uget_enabled(this))) or_break jbody) - 1)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_add_1(GDDialogueTree__uget_enabled(this), Boolean__s_valueOf_1(jb(jt((jx(jm_active_0(this)) or_break jbody)) && jt(jnot(l_prior)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("endif"), l_name)) or_break jbody)) && jt(jnot((jx(jm_isEmpty_0(GDDialogueTree__uget_enabled(this))) or_break jbody))))), jfm) {
            jm_removeAt_1(GDDialogueTree__uget_enabled(this), ji((jx(jm_size_0(GDDialogueTree__uget_enabled(this))) or_break jbody) - 1));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt((jx(jm_active_0(this)) or_break jbody)), jfm) {
            l_separator: i64 = jm_indexOf_1(l_arguments, jr_str(" to "));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("set"), l_name)) or_break jbody)) && jt(jb(l_separator > 0)))), jfm) {
                jm_put_2(GDDialogueTree__uget_flags(this), (jx(jm_trim_0((jx(jm_replace_2((jx(jm_substring_2(l_arguments, 0, l_separator)) or_break jbody), jr_str("$"), jr_str(""))) or_break jbody))) or_break jbody), (jx(Boolean__s_valueOf_1((jx(jm_trim_0((jx(jm_substring_1(l_arguments, ji(l_separator + 4))) or_break jbody))) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt((jx(jm_equals_1(jr_str("wait"), l_name)) or_break jbody)), jfm) {
                GDDialogueTree__uset_waitUntil(this, jladd(System__s_currentTimeMillis_0(), (jx(Integer__s_parseInt_1(l_arguments)) or_break jbody)));
                jr_tpop(jfm);
            } else {
                if jr_tv(jt(jb(GDDialogueTree__uget_called(this) != l_frame)), jfm) {
                    jm_clear_0(GDDialogueTree__uget_commands(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                jm_put_2(GDDialogueTree__uget_commands(this), l_name, l_arguments);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                GDDialogueTree__uset_command(this, l_name);
                jr_tpop(jfm);
                GDDialogueTree__uset_parameters(this, l_arguments);
                jr_tpop(jfm);
                GDDialogueTree__uset_called(this, l_frame);
                jr_tpop(jfm);
            }
        }
    }
    return 0;
}
GDDialogueTree__m_next_1 :: proc(this: i64, p_frame: i64) -> i64 {
    l_frame: i64 = p_frame;
    jfm := jr_enter();
    jbody: {
        GDDialogueTree__uset_kind(this, jr_str(""));
        jr_tpop(jfm);
        jm_clear_0(GDDialogueTree__uget_choices(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDDialogueTree__uget_destinations(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        for jr_tv(jt(jb(GDDialogueTree__uget_cursor(this) < (jx(jm_size_0(GDDialogueTree__uget_lines(this))) or_break jbody))), jfm) {
            l_value: i64 = jr_own(jm_get_1(GDDialogueTree__uget_lines(this), ji(GDDialogueTree__uset_cursor(this, ji(GDDialogueTree__uget_cursor(this) + 1)) - 1))); defer jr_ldrop(&l_value);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            for jr_tv(jt(jb(jt((jx(jm_startsWith_1(l_value, jr_str("<<"))) or_break jbody)) && jt((jx(jm_contains_1(l_value, jr_str(">>"))) or_break jbody)))), jfm) {
                l_end: i64 = jm_indexOf_1(l_value, jr_str(">>"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_command_2(this, (jx(jm_trim_0((jx(jm_substring_2(l_value, 2, l_end)) or_break jbody))) or_break jbody), l_frame);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_lset(&l_value, jm_trim_0((jx(jm_substring_1(l_value, ji(l_end + 2))) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(jb(jt(jnot((jx(jm_active_0(this)) or_break jbody))) || jt((jx(jm_isEmpty_0(l_value)) or_break jbody)))), jfm) {
                { continue; }
            }
            l_option: i64 = jm_indexOf_1(l_value, jr_str("[["));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_option > 0)), jfm) {
                jm_add_2(GDDialogueTree__uget_lines(this), GDDialogueTree__uget_cursor(this), (jx(jm_substring_1(l_value, l_option)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_lset(&l_value, jm_trim_0((jx(jm_substring_2(l_value, 0, l_option)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(jb(jt((jx(jm_startsWith_1(l_value, jr_str("[["))) or_break jbody)) && jt((jx(jm_contains_1(l_value, jr_str("]]"))) or_break jbody)))), jfm) {
                for jr_tv(jt(jb(jt((jx(jm_startsWith_1(l_value, jr_str("[["))) or_break jbody)) && jt((jx(jm_contains_1(l_value, jr_str("]]"))) or_break jbody)))), jfm) {
                    l_close: i64 = jm_indexOf_1(l_value, jr_str("]]"));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_item: i64 = jr_own(jm_trim_0((jx(jm_substring_2(l_value, 2, l_close)) or_break jbody))); defer jr_ldrop(&l_item);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_bar: i64 = String__m_indexOfChar_1(l_item, 124);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_add_1(GDDialogueTree__uget_choices(this), (l_item if jt(jb(l_bar < 0)) else (jx(jm_trim_0((jx(jm_substring_2(l_item, 0, l_bar)) or_break jbody))) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_add_1(GDDialogueTree__uget_destinations(this), (jx(jm_trim_0((jx(jm_substring_1(l_item, ji(l_bar + 1))) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_lset(&l_value, jm_trim_0((jx(jm_substring_1(l_value, ji(l_close + 2))) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                if jr_tv(jt(jb(jt(jb(GDDialogueTree__uget_cursor(this) < (jx(jm_size_0(GDDialogueTree__uget_lines(this))) or_break jbody))) && jt((jx(jm_startsWith_1((jx(jm_get_1(GDDialogueTree__uget_lines(this), GDDialogueTree__uget_cursor(this))) or_break jbody), jr_str("[["))) or_break jbody)))), jfm) {
                    { continue; }
                }
                GDDialogueTree__uset_kind(this, jr_str("options"));
                jr_tpop(jfm);
                GDDialogueTree__uset_selected(this, 0);
                jr_tpop(jfm);
                GDDialogueTree__uset_changed(this, l_frame);
                jr_tpop(jfm);
                { return 0; }
            }
            GDDialogueTree__uset_kind(this, jr_str("text"));
            jr_tpop(jfm);
            jm_clear_0(GDDialogueTree__uget_offsets(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_clear_0(GDDialogueTree__uget_directives(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            GDDialogueTree__uset_nextDirective(this, 0);
            jr_tpop(jfm);
            l_content: i64 = jr_own(StringBuilder__new_0()); defer jr_ldrop(&l_content);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_start: i64 = 0;
            for jr_tv(jt(jb(l_start < (jx(jm_length_0(l_value)) or_break jbody))), jfm) {
                l_open: i64 = jm_indexOf_2(l_value, jr_str("<<"), l_start);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_close: i64 = ((-1) if jt(jb(l_open < 0)) else jm_indexOf_2(l_value, jr_str(">>"), ji(l_open + 2)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(l_close < 0)), jfm) {
                    jm_append_1(l_content, (jx(jm_substring_1(l_value, l_start)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break; }
                }
                jm_append_1(l_content, (jx(jm_substring_2(l_value, l_start, l_open)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_add_1(GDDialogueTree__uget_offsets(this), (jx(Integer__s_valueOf_1(jm_length_0(l_content))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_add_1(GDDialogueTree__uget_directives(this), (jx(jm_trim_0((jx(jm_substring_2(l_value, ji(l_open + 2), l_close)) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_start = ji(l_close + 2);
                jr_tpop(jfm);
            }
            GDDialogueTree__uset_line(this, (jx(jm_toString_0(l_content)) or_break jbody));
            jr_tpop(jfm);
            GDDialogueTree__uset_visible(this, 0);
            jr_tpop(jfm);
            { return 0; }
        }
    }
    return 0;
}
GDDialogueTree__m_optionCount_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_size_0(GDDialogueTree__uget_choices(this)), jfm); }
    return 0;
}
GDDialogueTree__m_option_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
    jfm := jr_enter();
    jbody: {
        { return jr_ret((jm_get_1(GDDialogueTree__uget_choices(this), l_index) if jt(jb(jt(jb(l_index >= 0)) && jt(jb(l_index < (jx(jm_size_0(GDDialogueTree__uget_choices(this))) or_break jbody))))) else jr_str("")), jfm); }
    }
    return 0;
}
GDDialogueTree__m_expression_2 :: proc(this: i64, p_function: i64, p_argument: i64) -> i64 {
    l_function: i64 = p_function;
    l_argument: i64 = p_argument;
    jfm := jr_enter();
    jbody: {
        jsw_10: {
            jswitch_10 := jr_own(l_function); defer jr_ldrop(&jswitch_10); jr_tpop(jfm);
            l_parts: i64 = 0; defer jr_ldrop(&l_parts);
                    l_index: i64 = 0;
                    l_text: i64 = 0; defer jr_ldrop(&l_text);
                    if jr_seq(jswitch_10, jr_str("LineText")) {
                { return jr_ret(GDDialogueTree__uget_line(this), jfm); }
            } else if jr_seq(jswitch_10, jr_str("ClippedLineText")) {
                { return jr_ret(jm_substring_2(GDDialogueTree__uget_line(this), 0, GDDialogueTree__uget_visible(this)), jfm); }
            } else if jr_seq(jswitch_10, jr_str("CommandParameter")) {
                if jr_tv(jt((jx(jm_equals_1(jr_str("-1"), l_argument)) or_break jbody)), jfm) {
                    { return jr_ret(GDDialogueTree__uget_command(this), jfm); }
                }
                jr_lset(&l_parts, jm_split_1(GDDialogueTree__uget_parameters(this), jr_str(" ")));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_index = Integer__s_parseInt_1(l_argument);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_ret((jr_aget(l_parts, l_index) if jt(jb(jt(jb(l_index >= 0)) && jt(jb(l_index < jr_alen(l_parts))))) else jr_str("")), jfm); }
            } else if jr_seq(jswitch_10, jr_str("VerticalOptionsList")) {
                jr_lset(&l_text, StringBuilder__new_0());
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    l_i: i64 = 0; jr_tpop(jfm);
                    jfirst_11 := true;
                    for {
                        if !jfirst_11 {
                            l_i = ji(l_i + 1); jr_tpop(jfm);
                        }
                        jfirst_11 = false;
                        if !jr_tv(jt(jb(l_i < (jx(jm_size_0(GDDialogueTree__uget_choices(this))) or_break jbody))), jfm) { break; }
                    if jr_tv(jt(jb(l_i > 0)), jfm) {
                        jm_append_1(l_text, jr_strOfChar(10));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    jm_append_1((jx(jm_append_1(l_text, (l_argument if jt(jb(l_i == GDDialogueTree__uget_selected(this))) else jr_str(" ")))) or_break jbody), (jx(jm_get_1(GDDialogueTree__uget_choices(this), l_i)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                { return jr_ret(jm_toString_0(l_text), jfm); }
            } else {
                { return jr_ret(jr_str(""), jfm); }
            }
        }
    }
    return 0;
}
GDDialogueTree__m_select_2 :: proc(this: i64, p_index: i64, p_frame: i64) -> i64 {
    l_index: i64 = p_index;
    l_frame: i64 = p_frame;
    jfm := jr_enter();
        l_count: i64 = jm_size_0(GDDialogueTree__uget_choices(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_count == 0)), jfm) {
            { return 0; }
        }
        l_next: i64 = jirem((ji((jirem(l_index, l_count)) + l_count)), l_count);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(GDDialogueTree__uget_selected(this) != l_next)), jfm) {
            GDDialogueTree__uset_selected(this, l_next);
            jr_tpop(jfm);
            GDDialogueTree__uset_changed(this, l_frame);
            jr_tpop(jfm);
        }
    return 0;
}
GDDialogueTree__m_runDirectives_1 :: proc(this: i64, p_frame: i64) -> i64 {
    l_frame: i64 = p_frame;
    jfm := jr_enter();
    jbody: {
        for jr_tv(jt(jb(jt(jb(GDDialogueTree__uget_nextDirective(this) < (jx(jm_size_0(GDDialogueTree__uget_offsets(this))) or_break jbody))) && jt(jb((jx(jm_intValue_0(jm_get_1(GDDialogueTree__uget_offsets(this), GDDialogueTree__uget_nextDirective(this)))) or_break jbody) <= GDDialogueTree__uget_visible(this))))), jfm) {
            jm_command_2(this, (jx(jm_get_1(GDDialogueTree__uget_directives(this), ji(GDDialogueTree__uset_nextDirective(this, ji(GDDialogueTree__uget_nextDirective(this) + 1)) - 1))) or_break jbody), l_frame);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDDialogueTree__m_saveState_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_data: i64 = jr_own(JSONObject__new_0()); defer jr_ldrop(&l_data);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_variables: i64 = jr_own(JSONObject__new_0()); defer jr_ldrop(&l_variables);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_seen: i64 = jr_own(JSONObject__new_0()); defer jr_ldrop(&l_seen);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_13 := jr_own((jx(jm_keySet_0(GDDialogueTree__uget_flags(this))) or_break jbody)); defer jr_ldrop(&jiterable_13); jr_tpop(jfm);
            jiterator_13 := jr_own(jm_iterator_0(jiterable_13)); defer jr_ldrop(&jiterator_13); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_13), jfm) != 0 {
                l_name: i64 = jr_own(jm_next_0(jiterator_13)); defer jr_ldrop(&l_name); jr_tpop(jfm);
                if jexc != 0 { break; }
            jm_put_g_2(l_variables, l_name, (jx(jm_get_1(GDDialogueTree__uget_flags(this), l_name)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        if true {
            jiterable_14 := jr_own(GDDialogueTree__uget_visited(this)); defer jr_ldrop(&jiterable_14); jr_tpop(jfm);
            jiterator_14 := jr_own(jm_iterator_0(jiterable_14)); defer jr_ldrop(&jiterator_14); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_14), jfm) != 0 {
                l_name: i64 = jr_own(jm_next_0(jiterator_14)); defer jr_ldrop(&l_name); jr_tpop(jfm);
                if jexc != 0 { break; }
            jm_put_b_2(l_seen, l_name, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        jm_put_g_2(l_data, jr_str("variables"), l_variables);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_put_g_2(l_data, jr_str("visited"), l_seen);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(jm_toString_0(l_data), jfm); }
    }
    return 0;
}
GDDialogueTree__m_loadState_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_isEmpty_0(l_value)) or_break jbody)), jfm) {
            { return 0; }
        }
        l_data: i64 = jr_own(JSONObject__new_c_1(l_value)); defer jr_ldrop(&l_data);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_variables: i64 = jr_own(jm_getJSONObject_1(l_data, jr_str("variables"))); defer jr_ldrop(&l_variables);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_seen: i64 = jr_own(jm_getJSONObject_1(l_data, jr_str("visited"))); defer jr_ldrop(&l_seen);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDDialogueTree__uget_flags(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDDialogueTree__uget_visited(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_15 := jr_own((jx(jm_keysAsArray_0(l_variables)) or_break jbody)); defer jr_ldrop(&jiterable_15); jr_tpop(jfm);
            jindex_15: i64 = 0;
            for jindex_15 < jr_alen(jiterable_15) {
                l_key: i64 = jr_own(jr_aget(jiterable_15, jindex_15)); defer jr_ldrop(&l_key); jr_tpop(jfm);
                jindex_15 += 1;
            jm_put_2(GDDialogueTree__uget_flags(this), (jx(jm_toString_0(l_key)) or_break jbody), (jx(Boolean__s_valueOf_1((jx(jm_toString_0((jx(jm_get_1(l_variables, (jx(jm_toString_0(l_key)) or_break jbody))) or_break jbody))) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        if true {
            jiterable_16 := jr_own((jx(jm_keysAsArray_0(l_seen)) or_break jbody)); defer jr_ldrop(&jiterable_16); jr_tpop(jfm);
            jindex_16: i64 = 0;
            for jindex_16 < jr_alen(jiterable_16) {
                l_key: i64 = jr_own(jr_aget(jiterable_16, jindex_16)); defer jr_ldrop(&l_key); jr_tpop(jfm);
                jindex_16 += 1;
            if jr_tv(jt((jx(Boolean__s_parseBoolean_1((jx(jm_toString_0((jx(jm_get_1(l_seen, (jx(jm_toString_0(l_key)) or_break jbody))) or_break jbody))) or_break jbody))) or_break jbody)), jfm) {
                jm_add_1(GDDialogueTree__uget_visited(this), (jx(jm_toString_0(l_key)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDDialogueTree__m_execute_3 :: proc(this: i64, p_instruction: i64, p_type: i64, p_frame: i64) -> i64 {
    l_instruction: i64 = p_instruction;
    l_type: i64 = p_type;
    l_frame: i64 = p_frame;
    jfm := jr_enter();
    jbody: {
        jsw_17: {
            jswitch_17 := jr_own(l_type); defer jr_ldrop(&jswitch_17); jr_tpop(jfm);
            l_requested: i64 = 0; defer jr_ldrop(&l_requested);
                    l_path: i64 = 0; defer jr_ldrop(&l_path);
                    l_owner: i64 = 0; defer jr_ldrop(&l_owner);
                    if jr_seq(jswitch_17, jr_str("KeyPressed")) {
                { return jr_tv(jm_held_1((jx(jgetf_state(l_instruction)) or_break jbody), (jx(jm_p_1(l_instruction, 1)) or_break jbody)), jfm); }
            } else if jr_seq(jswitch_17, jr_str("KeyReleased")) {
                { return jr_tv(jm_justReleased_1((jx(jgetf_state(l_instruction)) or_break jbody), (jx(jm_p_1(l_instruction, 1)) or_break jbody)), jfm); }
            } else if jr_seq(jswitch_17, jr_str("LoadDialogueFromJsonFile")) {
                jm_load_1(this, (jx(jm_p_1(l_instruction, 1)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_17; }
            } else if jr_seq(jswitch_17, jr_str("StartDialogueFromBranch")) {
                jm_start_2(this, (jx(jm_text_1(l_instruction, (jx(jm_p_1(l_instruction, 0)) or_break jbody))) or_break jbody), l_frame);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_17; }
            } else if jr_seq(jswitch_17, jr_str("IsDialogueRunning")) {
                { return jr_tv(jnot(jm_isEmpty_0(GDDialogueTree__uget_kind(this))), jfm); }
            } else if jr_seq(jswitch_17, jr_str("IsDialogueLineType")) {
                { return jr_tv(jm_equals_1(GDDialogueTree__uget_kind(this), (jx(jm_text_1(l_instruction, (jx(jm_p_1(l_instruction, 0)) or_break jbody))) or_break jbody)), jfm); }
            } else if jr_seq(jswitch_17, jr_str("IsCommandCalled")) {
                jr_lset(&l_requested, jm_text_1(l_instruction, (jx(jm_p_1(l_instruction, 0)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(GDDialogueTree__uget_called(this) != l_frame)) || jt(jnot((jx(jm_containsKey_1(GDDialogueTree__uget_commands(this), l_requested)) or_break jbody))))), jfm) {
                    { return 0; }
                }
                GDDialogueTree__uset_command(this, l_requested);
                jr_tpop(jfm);
                GDDialogueTree__uset_parameters(this, (jx(jm_get_1(GDDialogueTree__uget_commands(this), l_requested)) or_break jbody));
                jr_tpop(jfm);
                { return 1; }
            } else if jr_seq(jswitch_17, jr_str("GoToNextLine")) {
                jm_next_1(this, l_frame);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_17; }
            } else if jr_seq(jswitch_17, jr_str("HasClippedTextScrollingCompleted")) {
                { return jr_tv(jb(GDDialogueTree__uget_visible(this) >= jm_length_0(GDDialogueTree__uget_line(this))), jfm); }
            } else if jr_seq(jswitch_17, jr_str("CompleteClippedTextScrolling")) {
                GDDialogueTree__uset_visible(this, (jx(jm_length_0(GDDialogueTree__uget_line(this))) or_break jbody));
                jr_tpop(jfm);
                jm_runDirectives_1(this, l_frame);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_17; }
            } else if jr_seq(jswitch_17, jr_str("ScrollClippedText")) {
                if jr_tv(jt(jb(jt(jb(GDDialogueTree__uget_visible(this) < (jx(jm_length_0(GDDialogueTree__uget_line(this))) or_break jbody))) && jt(jb(System__s_currentTimeMillis_0() >= GDDialogueTree__uget_waitUntil(this))))), jfm) {
                    l_first: i64 = jm_charAt_1(GDDialogueTree__uget_line(this), ji(GDDialogueTree__uset_visible(this, ji(GDDialogueTree__uget_visible(this) + 1)) - 1));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(jt(jb(jt(jb(l_first >= 0xd800)) && jt(jb(l_first <= 0xdbff)))) && jt(jb(GDDialogueTree__uget_visible(this) < (jx(jm_length_0(GDDialogueTree__uget_line(this))) or_break jbody))))), jfm) {
                        GDDialogueTree__uset_visible(this, ji(GDDialogueTree__uget_visible(this) + 1));
                        jr_tpop(jfm);
                    }
                    jm_runDirectives_1(this, l_frame);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_17; }
            } else if jr_seq(jswitch_17, jr_str("SelectPreviousOption")) {
                jm_select_2(this, ji(GDDialogueTree__uget_selected(this) - 1), l_frame);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_17; }
            } else if jr_seq(jswitch_17, jr_str("SelectNextOption")) {
                jm_select_2(this, ji(GDDialogueTree__uget_selected(this) + 1), l_frame);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_17; }
            } else if jr_seq(jswitch_17, jr_str("SelectOption")) {
                jm_select_2(this, jr_d2i((jx(jm_n_1(l_instruction, 0)) or_break jbody)), l_frame);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_17; }
            } else if jr_seq(jswitch_17, jr_str("ConfirmSelectOption")) {
                if jr_tv(jt(jnot((jx(jm_isEmpty_0(GDDialogueTree__uget_destinations(this))) or_break jbody))), jfm) {
                    jm_start_2(this, (jx(jm_get_1(GDDialogueTree__uget_destinations(this), GDDialogueTree__uget_selected(this))) or_break jbody), l_frame);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_17; }
            } else if jr_seq(jswitch_17, jr_str("HasSelectedOptionChanged")) {
                { return jr_tv(jb(l_frame == GDDialogueTree__uget_changed(this)), jfm); }
            } else if jr_seq(jswitch_17, jr_str("WasBranchVisited")) {
                { return jr_tv(jm_contains_1(GDDialogueTree__uget_visited(this), (jx(jm_text_1(l_instruction, (jx(jm_p_1(l_instruction, 0)) or_break jbody))) or_break jbody)), jfm); }
            } else if jr_seq(jswitch_17, jr_str("SetBooleanVariable")) {
                jm_put_2(GDDialogueTree__uget_flags(this), (jx(jm_text_1(l_instruction, (jx(jm_p_1(l_instruction, 0)) or_break jbody))) or_break jbody), (jx(Boolean__s_valueOf_1((jx(jm_p_1(l_instruction, 1)) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_17; }
            } else if jr_seq(jswitch_17, jr_str("CompareDialogueStateBooleanVariable")) {
                { return jr_tv(jb((jx(jm_booleanValue_0(jm_getOrDefault_2(GDDialogueTree__uget_flags(this), (jx(jm_text_1(l_instruction, (jx(jm_p_1(l_instruction, 0)) or_break jbody))) or_break jbody), Boolean__s_valueOf_1(0)))) or_break jbody) == Boolean__s_parseBoolean_1((jx(jm_p_1(l_instruction, 1)) or_break jbody))), jfm); }
            } else if jr_seq(jswitch_17, jr_str("SaveState")) {
                jm_set_3((jx(jgetf_variables(l_instruction)) or_break jbody), (jx(jm_owner_1(l_instruction, (jx(jm_p_1(l_instruction, 0)) or_break jbody))) or_break jbody), (jx(jm_p_1(l_instruction, 0)) or_break jbody), (jx(jm_saveState_0(this)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_17; }
            } else if jr_seq(jswitch_17, jr_str("LoadState")) {
                jr_lset(&l_path, jm_p_1(l_instruction, 0));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_lset(&l_owner, jm_owner_1(l_instruction, l_path));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_has_2((jx(jgetf_variables(l_instruction)) or_break jbody), l_owner, l_path)) or_break jbody)), jfm) {
                    jm_loadState_1(this, (jx(jm_toString_0((jx(jm_get_2((jx(jgetf_variables(l_instruction)) or_break jbody), l_owner, l_path)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { break jsw_17; }
            } else if jr_seq(jswitch_17, jr_str("ClearState")) {
                jm_clear_0(GDDialogueTree__uget_flags(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_clear_0(GDDialogueTree__uget_visited(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break jsw_17; }
            } else {
                { return 0; }
            }
        }
        { return 1; }
    }
    return 0;
}

