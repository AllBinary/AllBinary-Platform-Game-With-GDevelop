// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.ArrayList
// jimport java.util.HashMap
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject

// jclass GDSceneSave extends Object
// jfield GDSceneSave settings saveFrame loadFrame lastSave lastLoad saved loaded
// jref GDSceneSave settings
// jprivate GDSceneSave allowed_2
// jprivate GDSceneSave variables_6
GDSceneSave__sinit: i64 = 0;
GDSceneSave__sv_DEFAULT: i64 = 0;
GDSceneSave__sget_DEFAULT :: proc() -> i64 { return jr_str("default"); }
GDSceneSave__sset_DEFAULT :: proc(v: i64) -> i64 { if GDSceneSave__sinit != 1 { GDSceneSave__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDSceneSave__sv_DEFAULT, v); return v; }
GDSceneSave__clinit :: proc() -> i64 {
    if GDSceneSave__sinit != 0 { return jr_classInitAgain(GDSceneSave__sinit, "org.allbinary.game.canvas.GDSceneSave"); }
    GDSceneSave__sinit = 1;
    Object__clinit();
    jfm := jr_enter();
    jr_sset(&GDSceneSave__sv_DEFAULT, jr_str("default"));
    jr_tpop(jfm);
    if jexc != 0 { GDSceneSave__sinit = 2; }
    return 0;
}
GDSceneSave__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDSceneSave__uset_settings(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDSceneSave__uset_saveFrame(this, (-1));
    jr_tpop(jfm);
    GDSceneSave__uset_loadFrame(this, (-1));
    jr_tpop(jfm);
    GDSceneSave__uset_lastSave(this, (-1));
    jr_tpop(jfm);
    GDSceneSave__uset_lastLoad(this, (-1));
    jr_tpop(jfm);
    return 0;
}
GDSceneSave__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDSceneSave__initFields(this);
}
GDSceneSave__new_0 :: proc() -> i64 {
    if GDSceneSave__sinit != 1 { GDSceneSave__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDSceneSave, jsize_GDSceneSave);
    GDSceneSave__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSceneSave__m_clear_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDSceneSave__uset_saveFrame(this, (-1));
        jr_tpop(jfm);
        GDSceneSave__uset_loadFrame(this, (-1));
        jr_tpop(jfm);
        GDSceneSave__uset_lastSave(this, (-1));
        jr_tpop(jfm);
        GDSceneSave__uset_lastLoad(this, (-1));
        jr_tpop(jfm);
        jm_clear_0(GDSceneSave__uget_settings(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDSceneSave__m_configure_3 :: proc(this: i64, p_name: i64, p_standard: i64, p_profiles: i64) -> i64 {
    l_name: i64 = p_name;
    l_standard: i64 = p_standard;
    l_profiles: i64 = p_profiles;
    jfm := jr_enter();
    jbody: {
        jm_put_2(GDSceneSave__uget_settings(this), l_name, (jx(Profiles__new_2(l_standard, l_profiles)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDSceneSave__m_completed_3 :: proc(this: i64, p_save: i64, p_success: i64, p_frame: i64) -> i64 {
    l_save: i64 = p_save;
    l_success: i64 = p_success;
    l_frame: i64 = p_frame;
    jfm := jr_enter();
        { return jr_tv((jb(jt(jb(GDSceneSave__uget_saveFrame(this) == l_frame)) && jt(jb(GDSceneSave__uget_saved(this) == l_success))) if jt(l_save) else jb(jt(jb(GDSceneSave__uget_loadFrame(this) == l_frame)) && jt(jb(GDSceneSave__uget_loaded(this) == l_success)))), jfm); }
    return 0;
}
GDSceneSave__m_elapsed_2 :: proc(this: i64, p_save: i64, p_now: i64) -> i64 {
    l_save: i64 = p_save;
    l_now: i64 = p_now;
    jfm := jr_enter();
        l_then: i64 = (GDSceneSave__uget_lastSave(this) if jt(l_save) else GDSceneSave__uget_lastLoad(this));
        jr_tpop(jfm);
        { return jr_tv((jl2d((-1)) if jt(jb(l_then < 0)) else jd(jf(jl2d((jlsub(l_now, l_then)))) * jf(jd(0.001)))), jfm); }
    return 0;
}
GDSceneSave__m_allowed_2 :: proc(this: i64, p_variable: i64, p_profile: i64) -> i64 {
    l_variable: i64 = p_variable;
    l_profile: i64 = p_profile;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_containsKey_1(GDSceneSave__uget_settings(this), l_variable)) or_break jbody)), jfm) {
            { return jr_tv(jm_allows_1((jx(jm_get_1(GDSceneSave__uget_settings(this), l_variable)) or_break jbody), l_profile), jfm); }
        }
        { return jr_tv(jb(jt((jx(jm_isEmpty_0(l_profile)) or_break jbody)) || jt(jm_equals_1(GDSceneSave__sget_DEFAULT(), l_profile))), jfm); }
    }
    return 0;
}
GDSceneSave__m_variables_6 :: proc(this: i64, p_vars: i64, p_scope: i64, p_names: i64, p_profile: i64, p_data: i64, p_save: i64) -> i64 {
    l_vars: i64 = p_vars;
    l_scope: i64 = p_scope;
    l_names: i64 = p_names;
    l_profile: i64 = p_profile;
    l_data: i64 = p_data;
    l_save: i64 = p_save;
    jfm := jr_enter();
    jbody: {
        if true {
            jiterable_3 := jr_own(l_names); defer jr_ldrop(&jiterable_3); jr_tpop(jfm);
            jiterator_3 := jr_own(jm_iterator_0(jiterable_3)); defer jr_ldrop(&jiterator_3); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_3), jfm) != 0 {
                l_name: i64 = jr_own(jm_next_0(jiterator_3)); defer jr_ldrop(&l_name); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jnot((jx(jm_allowed_2(this, l_name, l_profile)) or_break jbody))), jfm) {
                { continue; }
            }
            if jr_tv(jt(l_save), jfm) {
                l_value: i64 = jr_own(jm_get_2(l_vars, l_scope, l_name)); defer jr_ldrop(&l_value);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(jt(jb(jisa(jclass(l_value), jcid_Number))) || jt(jb(jisa(jclass(l_value), jcid_String))))) || jt(jb(jisa(jclass(l_value), jcid_Boolean))))), jfm) {
                    jm_put_g_2(l_data, l_name, l_value);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            } else if jr_tv(jt((jx(jm_has_1(l_data, l_name)) or_break jbody)), jfm) {
                jm_set_3(l_vars, l_scope, l_name, (jx(jm_get_1(l_data, l_name)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDSceneSave__s_capture_1 :: proc(p_factory: i64) -> i64 {
    if GDSceneSave__sinit != 1 { GDSceneSave__clinit(); if jexc != 0 { return 0; } }
    l_factory: i64 = p_factory;
    jfm := jr_enter();
    jbody: {
        l_records: i64 = jr_own(JSONArray__new_0()); defer jr_ldrop(&l_records);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_4 := true;
            for {
                if !jfirst_4 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_4 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0((jx(jgetf_instances(l_factory)) or_break jbody))) or_break jbody))), jfm) { break; }
            l_layer: i64 = jr_own(jm_get_1((jx(jgetf_instances(l_factory)) or_break jbody), l_i)); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_layer)) or_break jbody)), jfm) {
                { continue; }
            }
            l_anyType: i64 = jr_own(jgetf_gdObject(l_layer)); defer jr_ldrop(&l_anyType);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_row: i64 = jr_own(JSONObject__new_0()); defer jr_ldrop(&l_row);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_d_2(l_row, jr_str("x"), (jx(jm_X_0(l_anyType)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_d_2(l_row, jr_str("y"), (jx(jm_Y_0(l_anyType)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_d_2(l_row, jr_str("angle"), (jx(jm_Angle_0(l_anyType)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_d_2(l_row, jr_str("animation"), (jx(jgetf_animation(l_anyType)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_d_2(l_row, jr_str("z"), (jx(jgetf_zOrder(l_anyType)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_g_2(l_row, jr_str("layer"), (jx(jgetf_gdLayerName(l_anyType)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_b_2(l_row, jr_str("visible"), (jx(jm_isVisible_0(l_layer)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_f_1(l_records, l_row);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        { return jr_ret(l_records, jfm); }
    }
    return 0;
}
GDSceneSave__s_restore_3 :: proc(p_state: i64, p_factory: i64, p_records: i64) -> i64 {
    if GDSceneSave__sinit != 1 { GDSceneSave__clinit(); if jexc != 0 { return 0; } }
    l_state: i64 = p_state;
    l_factory: i64 = p_factory;
    l_records: i64 = p_records;
    jfm := jr_enter();
    jbody: {
        if true {
            l_i: i64 = ji(jm_size_0((jx(jgetf_instances(l_factory)) or_break jbody)) - 1); jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jfirst_5 := true;
            for {
                if !jfirst_5 {
                    l_i = ji(l_i - 1); jr_tpop(jfm);
                }
                jfirst_5 = false;
                if !jr_tv(jt(jb(l_i >= (jx(jm_length_0(l_records)) or_break jbody))), jfm) { break; }
            jm_setDestroyed_1(((jx(jm_get_1((jx(jgetf_instances(l_factory)) or_break jbody), l_i)) or_break jbody)), 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_6 := true;
            for {
                if !jfirst_6 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_6 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_length_0(l_records)) or_break jbody))), jfm) { break; }
            l_row: i64 = jr_own(jm_getJSONObject_1(l_records, l_i)); defer jr_ldrop(&l_row);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_x: i64 = jm_getInt_1(l_row, jr_str("x"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_y: i64 = jm_getInt_1(l_row, jr_str("y"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_layerName: i64 = jr_own(jm_getString_1(l_row, jr_str("layer"))); defer jr_ldrop(&l_layerName);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_layer: i64 = jr_own((jm_get_1((jx(jgetf_instances(l_factory)) or_break jbody), l_i) if jt(jb(l_i < (jx(jm_size_0((jx(jgetf_instances(l_factory)) or_break jbody))) or_break jbody))) else jm_create_4(l_factory, l_state, l_x, l_y, l_layerName))); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_anyType: i64 = jr_own(jgetf_gdObject(l_layer)); defer jr_ldrop(&l_anyType);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_gdLayerName(l_anyType, l_layerName);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_zOrder(l_anyType, (jx(jm_getInt_1(l_row, jr_str("z"))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setPosition_3(l_layer, l_x, l_y, (jx(jgetf_zOrder(l_anyType)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_updateGDObject_1(l_layer, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_setAnimationByIndex_1(l_anyType, (jx(jm_getInt_1(l_row, jr_str("animation"))) or_break jbody))) or_break jbody)), jfm) {
                jm_resetAnimation_0(l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jm_setAngle_2(l_anyType, jr_i16((jx(jm_getInt_1(l_row, jr_str("angle"))) or_break jbody)), l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_hasPhysics_0(l_state)) or_break jbody)), jfm) {
                jm_restorePlacement_1((jx(jm_physics_0(l_state)) or_break jbody), l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jm_setVisible_1(l_layer, (jx(jm_getBoolean_1(l_row, jr_str("visible"))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDSceneSave__m_run_8 :: proc(this: i64, p_state: i64, p_scene: i64, p_globals: i64, p_definition: i64, p_slot: i64, p_profile: i64, p_save: i64, p_client: i64) -> i64 {
    l_state: i64 = p_state;
    l_scene: i64 = p_scene;
    l_globals: i64 = p_globals;
    l_definition: i64 = p_definition;
    l_slot: i64 = p_slot;
    l_profile: i64 = p_profile;
    l_save: i64 = p_save;
    l_client: i64 = p_client;
    jfm := jr_enter();
    jbody: {
        l_name: i64 = jr_own(jr_concat(jr_str("GDState_"), String__m_replaceChar_2((jx(String__m_replaceChar_2(l_slot, 47, 95)) or_break jbody), 92, 95))); defer jr_ldrop(&l_name);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jtry_7: {
            l_data: i64 = 0; defer jr_ldrop(&l_data);
            if jr_tv(jt(l_save), jfm) {
                jr_lset(&l_data, JSONObject__new_0());
                jr_tpop(jfm);
                if jexc != 0 { break jtry_7; }
                jm_put_g_2(l_data, jr_str("globals"), (jx(JSONObject__new_0()) or_break jtry_7));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_7; }
                jm_put_g_2(l_data, jr_str("scene"), (jx(JSONObject__new_0()) or_break jtry_7));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_7; }
                jm_put_g_2(l_data, jr_str("sprites"), (jx(JSONObject__new_0()) or_break jtry_7));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_7; }
            } else {
                jr_lset(&l_data, jm_getJSONObject_1((jx(jm_getJSONObject_1((jx(jm_load_3(l_state, l_name, l_client, 0)) or_break jtry_7), jr_str("snapshot"))) or_break jtry_7), jr_str("value")));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_7; }
            }
            jm_variables_6(this, jgetf_variables(l_state), l_globals, (jx(jgetf_globals(l_definition)) or_break jtry_7), l_profile, (jx(jm_getJSONObject_1(l_data, jr_str("globals"))) or_break jtry_7), l_save);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_7; }
            jm_variables_6(this, jgetf_variables(l_state), l_scene, (jx(jgetf_locals(l_definition)) or_break jtry_7), l_profile, (jx(jm_getJSONObject_1(l_data, jr_str("scene"))) or_break jtry_7), l_save);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_7; }
            l_sprites: i64 = jr_own(jm_getJSONObject_1(l_data, jr_str("sprites"))); defer jr_ldrop(&l_sprites);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_7; }
            if true {
                jiterable_9 := jr_own((jx(jm_keySet_0((jx(jgetf_types(l_definition)) or_break jtry_7))) or_break jtry_7)); defer jr_ldrop(&jiterable_9); jr_tpop(jfm);
                jiterator_9 := jr_own(jm_iterator_0(jiterable_9)); defer jr_ldrop(&jiterator_9); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_9), jfm) != 0 {
                    l_type: i64 = jr_own(jm_next_0(jiterator_9)); defer jr_ldrop(&l_type); jr_tpop(jfm);
                    if jexc != 0 { break; }
                if jr_tv(jt(jnot((jx(jm_allows_1((jx(jm_get_1((jx(jgetf_profiles(l_definition)) or_break jtry_7), l_type)) or_break jtry_7), l_profile)) or_break jtry_7))), jfm) {
                    { continue; }
                }
                l_factory: i64 = jr_own(jm_get_1((jx(jgetf_types(l_definition)) or_break jtry_7), l_type)); defer jr_ldrop(&l_factory);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_7; }
                if jr_tv(jt(l_save), jfm) {
                    jm_put_g_2(l_sprites, l_type, (jx(GDSceneSave__s_capture_1(l_factory)) or_break jtry_7));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_7; }
                } else if jr_tv(jt((jx(jm_has_1(l_sprites, l_type)) or_break jtry_7)), jfm) {
                    GDSceneSave__s_restore_3(l_state, l_factory, (jx(jm_getJSONArray_1(l_sprites, l_type)) or_break jtry_7));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_7; }
                }
                }
            }
            if jexc != 0 { break jtry_7; }
            if jr_tv(jt(l_save), jfm) {
                jm_storeValue_5(l_state, l_name, (jx(JSONObject__new_0()) or_break jtry_7), jr_str("snapshot"), l_data, l_client);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_7; }
                GDSceneSave__uset_lastSave(this, (jx(jm_sceneTime_0(l_state)) or_break jtry_7));
                jr_tpop(jfm);
                GDSceneSave__uset_saved(this, 1);
                jr_tpop(jfm);
            } else {
                GDSceneSave__uset_lastLoad(this, (jx(jm_sceneTime_0(l_state)) or_break jtry_7));
                jr_tpop(jfm);
                GDSceneSave__uset_loaded(this, 1);
                jr_tpop(jfm);
            }
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_failure: i64 = jr_excTake(); defer jr_ldrop(&l_failure); jr_tpop(jfm);
            if jr_tv(jt(l_save), jfm) {
                GDSceneSave__uset_saved(this, 0);
                jr_tpop(jfm);
            } else {
                GDSceneSave__uset_loaded(this, 0);
                jr_tpop(jfm);
            }
        }
        if jexc != 0 { return 0; }
        if jr_tv(jt(l_save), jfm) {
            GDSceneSave__uset_saveFrame(this, (jx(jm_frameIndex_0(l_state)) or_break jbody));
            jr_tpop(jfm);
        } else {
            GDSceneSave__uset_loadFrame(this, (jx(jm_frameIndex_0(l_state)) or_break jbody));
            jr_tpop(jfm);
        }
        { return jr_tv((GDSceneSave__uget_saved(this) if jt(l_save) else GDSceneSave__uget_loaded(this)), jfm); }
    }
    return 0;
}

// jclass Profiles extends Object
// jfield Profiles standard names
// jref Profiles names
// jouter Profiles GDSceneSave
Profiles__sinit: i64 = 0;
Profiles__clinit :: proc() -> i64 {
    if Profiles__sinit != 0 { return jr_classInitAgain(Profiles__sinit, "org.allbinary.game.canvas.GDSceneSave$Profiles"); }
    Profiles__sinit = 1;
    Object__clinit();
    if jexc != 0 { Profiles__sinit = 2; }
    return 0;
}
Profiles__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Profiles__init_2 :: proc(this: i64, p_standard: i64, p_names: i64) -> i64 {
    l_standard: i64 = p_standard;
    l_names: i64 = p_names;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Profiles__initFields(this);
    jfm := jr_enter();
    jbody: {
            Profiles__uset_standard(this, l_standard);
            jr_tpop(jfm);
            Profiles__uset_names(this, (jx(jm_split_1(l_names, jr_str(","))) or_break jbody));
            jr_tpop(jfm);
    }
    return 0;
}
Profiles__new_2 :: proc(p_standard: i64, p_names: i64) -> i64 {
    if Profiles__sinit != 1 { Profiles__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Profiles, jsize_Profiles);
    Profiles__init_2(this, p_standard, p_names);
    if jexc != 0 { return 0; }
    return this;
}
Profiles__m_allows_1 :: proc(this: i64, p_profile: i64) -> i64 {
    l_profile: i64 = p_profile;
    jfm := jr_enter();
    jbody: {
            if true {
                jiterable_1 := jr_own((jx(jm_split_1(l_profile, jr_str(","))) or_break jbody)); defer jr_ldrop(&jiterable_1); jr_tpop(jfm);
                jindex_1: i64 = 0;
                for jindex_1 < jr_alen(jiterable_1) {
                    l_candidate: i64 = jr_own(jr_aget(jiterable_1, jindex_1)); defer jr_ldrop(&l_candidate); jr_tpop(jfm);
                    jindex_1 += 1;
                l_value: i64 = jr_own(jm_trim_0(l_candidate)); defer jr_ldrop(&l_value);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt((jb(jt((jx(jm_isEmpty_0(l_value)) or_break jbody)) || jt((jx(jm_equals_1(GDSceneSave__sget_DEFAULT(), l_value)) or_break jbody))))) && jt(Profiles__uget_standard(this)))), jfm) {
                    { return 1; }
                }
                if jr_tv(jt((jx(jm_isEmpty_0(l_value)) or_break jbody)), jfm) {
                    { continue; }
                }
                if true {
                    jiterable_2 := jr_own(Profiles__uget_names(this)); defer jr_ldrop(&jiterable_2); jr_tpop(jfm);
                    jindex_2: i64 = 0;
                    for jindex_2 < jr_alen(jiterable_2) {
                        l_name: i64 = jr_own(jr_aget(jiterable_2, jindex_2)); defer jr_ldrop(&l_name); jr_tpop(jfm);
                        jindex_2 += 1;
                    if jr_tv(jt((jx(jm_equals_1(l_value, (jx(jm_trim_0(l_name)) or_break jbody))) or_break jbody)), jfm) {
                        { return 1; }
                    }
                    }
                }
                if jexc != 0 { return 0; }
                }
            }
            if jexc != 0 { return 0; }
            { return 0; }
    }
    return 0;
}

// jclass Definition extends Object
// jfield Definition profiles types globals locals
// jref Definition profiles types globals locals
// jouter Definition GDSceneSave
Definition__sinit: i64 = 0;
Definition__clinit :: proc() -> i64 {
    if Definition__sinit != 0 { return jr_classInitAgain(Definition__sinit, "org.allbinary.game.canvas.GDSceneSave$Definition"); }
    Definition__sinit = 1;
    Object__clinit();
    if jexc != 0 { Definition__sinit = 2; }
    return 0;
}
Definition__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    Definition__uset_profiles(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    Definition__uset_types(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    Definition__uset_globals(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    Definition__uset_locals(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
Definition__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return Definition__initFields(this);
}
Definition__new_0 :: proc() -> i64 {
    if Definition__sinit != 1 { Definition__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Definition, jsize_Definition);
    Definition__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
Definition__m_variable_2 :: proc(this: i64, p_name: i64, p_global: i64) -> i64 {
    l_name: i64 = p_name;
    l_global: i64 = p_global;
    jfm := jr_enter();
            if jr_tv(jt(l_global), jfm) {
                jm_add_1(Definition__uget_globals(this), l_name);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                jm_add_1(Definition__uget_locals(this), l_name);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
    return 0;
}
Definition__m_anyType_4 :: proc(this: i64, p_name: i64, p_factory: i64, p_standard: i64, p_profiles: i64) -> i64 {
    l_name: i64 = p_name;
    l_factory: i64 = p_factory;
    l_standard: i64 = p_standard;
    l_profiles: i64 = p_profiles;
    jfm := jr_enter();
    jbody: {
            jm_put_2(Definition__uget_profiles(this), l_name, (jx(Profiles__new_2(l_standard, l_profiles)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_2(Definition__uget_types(this), l_name, l_factory);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
    }
    return 0;
}

