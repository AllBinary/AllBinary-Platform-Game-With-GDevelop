// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.lang.reflect.Array
// jimport java.util.ArrayList
// jimport java.util.Arrays
// jimport java.util.HashMap
// jimport java.util.Map
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.GDRichText
// jimport org.allbinary.game.layer.GDPrimitiveDrawing
// jimport org.allbinary.graphics.color.BasicColorFactory
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.util.BasicArrayList

// jclass GDExtensionExpression extends GDNode
// jfield GDExtensionExpression game registry names result
// jref GDExtensionExpression game registry names result
GDExtensionExpression__sinit: i64 = 0;
GDExtensionExpression__clinit :: proc() -> i64 {
    if GDExtensionExpression__sinit != 0 { return jr_classInitAgain(GDExtensionExpression__sinit, "org.allbinary.game.canvas.GDExtensionExpression"); }
    GDExtensionExpression__sinit = 1;
    GDNode__clinit();
    if jexc != 0 { GDExtensionExpression__sinit = 2; }
    return 0;
}
GDExtensionExpression__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDExtensionExpression__uset_result(this, Integer__s_valueOf_1(0));
    jr_tpop(jfm);
    return 0;
}
GDExtensionExpression__init_4 :: proc(this: i64, p_id: i64, p_game: i64, p_registry: i64, p_names: i64) -> i64 {
    l_id: i64 = p_id;
    l_game: i64 = p_game;
    l_registry: i64 = p_registry;
    l_names: i64 = p_names;
    jfm := jr_enter();
        GDNode__init_1(this, l_id);
        if jexc != 0 { return 0; }
        GDExtensionExpression__initFields(this);
        jr_tpop(jfm);
        GDExtensionExpression__uset_game(this, l_game);
        jr_tpop(jfm);
        GDExtensionExpression__uset_names(this, l_names);
        jr_tpop(jfm);
        GDExtensionExpression__uset_registry(this, l_registry);
        jr_tpop(jfm);
    return 0;
}
GDExtensionExpression__new_4 :: proc(p_id: i64, p_game: i64, p_registry: i64, p_names: i64) -> i64 {
    if GDExtensionExpression__sinit != 1 { GDExtensionExpression__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDExtensionExpression, jsize_GDExtensionExpression);
    GDExtensionExpression__init_4(this, p_id, p_game, p_registry, p_names);
    if jexc != 0 { return 0; }
    return this;
}
GDExtensionExpression__m_processExtensionParams_4 :: proc(this: i64, p_objects: i64, p_ints: i64, p_longs: i64, p_floats: i64) -> i64 {
    l_objects: i64 = p_objects;
    l_ints: i64 = p_ints;
    l_longs: i64 = p_longs;
    l_floats: i64 = p_floats;
    jfm := jr_enter();
    jbody: {
        l_frame: i64 = jr_own(Frame__new_3((jx(GDSceneGlobals__s_current_0()) or_break jbody), GDExtensionExpression__uget_game(this), GDExtensionExpression__uget_registry(this))); defer jr_ldrop(&l_frame);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(l_objects != 0)) && jt(jb((jx(jr_alen(l_objects)) or_break jbody) > 0)))) && jt(jb(jisa(jclass((jx(jr_aget(l_objects, 0)) or_break jbody)), jcid_HashMap))))), jfm) {
            if true {
                jiterable_1 := jr_own((jx(jm_entrySet_0(((jx(jr_aget(l_objects, 0)) or_break jbody)))) or_break jbody)); defer jr_ldrop(&jiterable_1); jr_tpop(jfm);
                jiterator_1 := jr_own(jm_iterator_0(jiterable_1)); defer jr_ldrop(&jiterator_1); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_1), jfm) != 0 {
                    l_entry: i64 = jr_own(jm_next_0(jiterator_1)); defer jr_ldrop(&l_entry); jr_tpop(jfm);
                    if jexc != 0 { break; }
                if jr_tv(jt(jb(jisa(jclass((jx(jm_getValue_0(l_entry)) or_break jbody)), jcid_GDGameLayer))), jfm) {
                    jm_bind_2(l_frame, (jx(jr_strOf((jx(jm_getKey_0(l_entry)) or_break jbody))) or_break jbody), (jx(jm_getValue_0(l_entry)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            if jexc != 0 { return 0; }
        }
        if true {
            l_i: i64 = 1; jr_tpop(jfm);
            jfirst_2 := true;
            for {
                if !jfirst_2 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_2 = false;
                if !jr_tv(jt(jb(l_i < (jx(jr_alen(GDExtensionExpression__uget_names(this))) or_break jbody))), jfm) { break; }
            if jr_tv(jt(jb(jt(jb(jt(jb(l_objects != 0)) && jt(jb(l_i < (jx(jr_alen(l_objects)) or_break jbody))))) && jt(jb((jx(jr_aget(l_objects, l_i)) or_break jbody) != 0)))), jfm) {
                jm_bind_2(l_frame, jr_aget(GDExtensionExpression__uget_names(this), l_i), (jx(jr_aget(l_objects, l_i)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt(jb(jt(jb(l_ints != 0)) && jt(jb(l_i < (jx(jr_alen(l_ints)) or_break jbody))))), jfm) {
                jm_bind_2(l_frame, jr_aget(GDExtensionExpression__uget_names(this), l_i), (jx(Integer__s_valueOf_1(jr_aget(l_ints, l_i))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        jtry_3: {
            if jr_tv(jt(jb(jt(jb(jt(jb(l_objects != 0)) && jt(jb((jx(jr_alen(l_objects)) or_break jtry_3) > 0)))) && jt(jb(jisa(jclass((jx(jr_aget(l_objects, 0)) or_break jtry_3)), jcid_JArray))))), jfm) {
                if true {
                    jiterable_5 := jr_own((jx(jr_aget(l_objects, 0)) or_break jtry_3)); defer jr_ldrop(&jiterable_5); jr_tpop(jfm);
                    jindex_5: i64 = 0;
                    for jindex_5 < jr_alen(jiterable_5) {
                        l_entry: i64 = jr_own(jr_aget(jiterable_5, jindex_5)); defer jr_ldrop(&l_entry); jr_tpop(jfm);
                        jindex_5 += 1;
                    jm_defaultValue_3(l_frame, jr_aget(l_entry, 0), jr_aget(l_entry, 1), (jx(jr_aget(l_entry, 2)) or_break jtry_3));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_3; }
                    }
                }
                if jexc != 0 { break jtry_3; }
            }
            jm_evaluate_1(this, l_frame);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_3; }
            GDExtensionExpression__uset_result(this, ((jx(jgetf_returned(l_frame)) or_break jtry_3) if jt(jgetf_hasReturn(l_frame)) else (jx(Double__s_valueOf_1((jx(jgetf_result(l_frame)) or_break jtry_3))) or_break jtry_3)));
            jr_tpop(jfm);
            { return 1; }
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_problem: i64 = jr_excTake(); defer jr_ldrop(&l_problem); jr_tpop(jfm);
            jthrow(IllegalStateException__new_1(l_problem));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDExtensionExpression__m_applyTo_3 :: proc(this: i64, p_caller: i64, p_layer: i64, p_defaults: i64) -> i64 {
    l_caller: i64 = p_caller;
    l_layer: i64 = p_layer;
    l_defaults: i64 = p_defaults;
    jfm := jr_enter();
    jbody: {
        l_args: i64 = jr_own(jr_newArrayR(jr_alen(GDExtensionExpression__uget_names(this)))); defer jr_ldrop(&l_args);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(l_args, 0, l_defaults);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(l_args, 1, l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(l_args, 2, (jx(jm_p_1(l_caller, 1)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_i: i64 = 3; jr_tpop(jfm);
            jfirst_6 := true;
            for {
                if !jfirst_6 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_6 = false;
                if !jr_tv(jt(jb(l_i < (jx(jr_alen(l_args)) or_break jbody))), jfm) { break; }
            l_argument: i64 = jr_own(jm_p_1(l_caller, ji(l_i - 1))); defer jr_ldrop(&l_argument);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_numericParameter_1(this, l_i)) or_break jbody)), jfm) {
                jr_aset(l_args, l_i, (jx(Double__s_valueOf_1((jx(jm_n_1(l_caller, ji(l_i - 1))) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                jr_aset(l_args, l_i, l_argument);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        jm_processExtensionParams_4(this, l_args, jr_newArray(jr_alen(l_args)), jr_newArray(jr_alen(l_args)), (jx(jr_newArray(jr_alen(l_args))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDExtensionExpression__m_processBehavior_6 :: proc(this: i64, p_scene: i64, p_params: i64, p_types: i64, p_index: i64, p_picks: i64, p_factories: i64) -> i64 {
    l_scene: i64 = p_scene;
    l_params: i64 = p_params;
    l_types: i64 = p_types;
    l_index: i64 = p_index;
    l_picks: i64 = p_picks;
    l_factories: i64 = p_factories;
    jfm := jr_enter();
    jbody: {
        l_frame: i64 = jr_own(Frame__new_3(l_scene, GDExtensionExpression__uget_game(this), GDExtensionExpression__uget_registry(this))); defer jr_ldrop(&l_frame);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_layers: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_layers);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_context(l_frame, l_picks);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collect_2(l_frame, (jx(jr_aget(l_params, 0)) or_break jbody), l_layers);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_7 := true;
            for {
                if !jfirst_7 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_7 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(l_layers)) or_break jbody))), jfm) { break; }
            l_layer: i64 = jr_own(jm_get_1(l_layers, l_i)); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(l_index >= 0)) && jt(jb(l_i != l_index)))), jfm) {
                { continue; }
            }
            if jr_tv(jt(jb(jt(jb(jt(jb((jx(jr_alen(l_picks)) or_break jbody) > 0)) && jt(jnot((jx(GDExtensionExpression__s_contains_2(l_picks, l_layer)) or_break jbody))))) && jt((jx(GDExtensionExpression__s_hasSelection_2(l_picks, l_layers)) or_break jbody)))), jfm) {
                { continue; }
            }
            l_args: i64 = jr_own(jr_newArrayR(jr_alen(GDExtensionExpression__uget_names(this)))); defer jr_ldrop(&l_args);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(l_args, 1, l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_p: i64 = 1; jr_tpop(jfm);
                jfirst_8 := true;
                for {
                    if !jfirst_8 {
                        l_p = ji(l_p + 1); jr_tpop(jfm);
                    }
                    jfirst_8 = false;
                    if !jr_tv(jt(jb(jt(jb(l_p < (jx(jr_alen(l_types)) or_break jbody))) && jt(jb(l_p < (jx(jr_alen(l_params)) or_break jbody))))), jfm) { break; }
                if jr_tv(jt(jb(jt((jb(jt((jx(jm_equals_1(jr_str("objectListOrEmptyIfJustDeclared"), (jx(jr_aget(l_types, l_p)) or_break jbody))) or_break jbody)) || jt((jx(jm_equals_1(jr_str("objectList"), (jx(jr_aget(l_types, l_p)) or_break jbody))) or_break jbody))))) && jt(jb((jx(jr_alen(l_factories)) or_break jbody) > 0)))), jfm) {
                    jr_aset(l_args, ji(l_p + 1), (jx(jr_aget(l_factories, 0)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else if jr_tv(jt((jx(jm_equals_1(jr_str("expression"), (jx(jr_aget(l_types, l_p)) or_break jbody))) or_break jbody)), jfm) {
                    jr_aset(l_args, ji(l_p + 1), (jx(Double__s_valueOf_1((jx(jm_number_1(l_frame, (jx(jr_aget(l_params, l_p)) or_break jbody))) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jr_aset(l_args, ji(l_p + 1), (jx(jm_text_1(l_frame, (jx(jr_aget(l_params, l_p)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            if jr_tv(jt(jb(jt(jb(jt(jb(jr_alen(l_args) == ji((jx(jr_alen(l_types)) or_break jbody) + 2))) && jt((jx(jm_equals_1(jr_str("Value"), (jx(jr_aget(GDExtensionExpression__uget_names(this), ji(jr_alen(GDExtensionExpression__uget_names(this)) - 1))) or_break jbody))) or_break jbody)))) && jt(jb(jr_alen(l_params) > (jx(jr_alen(l_types)) or_break jbody))))), jfm) {
                l_valueIndex: i64 = (jr_alen(l_types) if jt(jm_equals_1(jr_str("="), (jx(jr_aget(l_params, ji(jr_alen(l_types) - 1))) or_break jbody))) else ji(jr_alen(l_types) + 1));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(l_valueIndex < (jx(jr_alen(l_params)) or_break jbody))), jfm) {
                    jr_aset(l_args, ji(jr_alen(l_args) - 1), (jx(Double__s_valueOf_1(jm_number_1(l_frame, (jx(jr_aget(l_params, l_valueIndex)) or_break jbody)))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            }
            jm_processExtensionParams_4(this, l_args, jr_newArray(jr_alen(l_args)), jr_newArray(jr_alen(l_args)), (jx(jr_newArray(jr_alen(l_args))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        { return 1; }
    }
    return 0;
}
GDExtensionExpression__s_contains_2 :: proc(p_picks: i64, p_layer: i64) -> i64 {
    if GDExtensionExpression__sinit != 1 { GDExtensionExpression__clinit(); if jexc != 0 { return 0; } }
    l_picks: i64 = p_picks;
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        if true {
            jiterable_9 := jr_own(l_picks); defer jr_ldrop(&jiterable_9); jr_tpop(jfm);
            jindex_9: i64 = 0;
            for jindex_9 < jr_alen(jiterable_9) {
                l_picked: i64 = jr_own(jr_aget(jiterable_9, jindex_9)); defer jr_ldrop(&l_picked); jr_tpop(jfm);
                jindex_9 += 1;
            if jr_tv(jt(jb(l_picked == l_layer)), jfm) {
                { return 1; }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return 0; }
    return 0;
}
GDExtensionExpression__s_hasSelection_2 :: proc(p_picks: i64, p_layers: i64) -> i64 {
    if GDExtensionExpression__sinit != 1 { GDExtensionExpression__clinit(); if jexc != 0 { return 0; } }
    l_picks: i64 = p_picks;
    l_layers: i64 = p_layers;
    jfm := jr_enter();
    jbody: {
        if true {
            jiterable_10 := jr_own(l_picks); defer jr_ldrop(&jiterable_10); jr_tpop(jfm);
            jindex_10: i64 = 0;
            for jindex_10 < jr_alen(jiterable_10) {
                l_picked: i64 = jr_own(jr_aget(jiterable_10, jindex_10)); defer jr_ldrop(&l_picked); jr_tpop(jfm);
                jindex_10 += 1;
            if jr_tv(jt((jx(jm_contains_1(l_layers, l_picked)) or_break jbody)), jfm) {
                { return 1; }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return 0; }
    }
    return 0;
}
GDExtensionExpression__m_initializeBehavior_3 :: proc(this: i64, p_layers: i64, p_behavior: i64, p_defaults: i64) -> i64 {
    l_layers: i64 = p_layers;
    l_behavior: i64 = p_behavior;
    l_defaults: i64 = p_defaults;
    jfm := jr_enter();
    jbody: {
        l_variables: i64 = jr_own(jgetf_variables(jgetf_instructions(GDSceneGlobals__s_current_0()))); defer jr_ldrop(&l_variables);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_initialized: i64 = jr_own(jr_concat(jr_concat(jr_str("__behavior."), l_behavior), jr_str(".__initialized"))); defer jr_ldrop(&l_initialized);
        jr_tpop(jfm);
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_11 := true;
            for {
                if !jfirst_11 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_11 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(l_layers)) or_break jbody))), jfm) { break; }
            l_layer: i64 = jr_own(jm_get_1(l_layers, l_i)); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_has_2(l_variables, (jx(jgetf_gdObject(l_layer)) or_break jbody), l_initialized)) or_break jbody)), jfm) {
                { continue; }
            }
            l_parameters: i64 = jr_own(jr_arrayOfR([]i64{l_defaults, l_layer, l_behavior})); defer jr_ldrop(&l_parameters);
            jr_tpop(jfm);
            jm_processExtensionParams_4(this, l_parameters, jr_newArray(3), jr_newArray(3), jr_newArray(3));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_3(l_variables, (jx(jgetf_gdObject(l_layer)) or_break jbody), l_initialized, Boolean__s_valueOf_1(1));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDExtensionExpression__m_stepBehavior_3 :: proc(this: i64, p_layers: i64, p_behavior: i64, p_defaults: i64) -> i64 {
    l_layers: i64 = p_layers;
    l_behavior: i64 = p_behavior;
    l_defaults: i64 = p_defaults;
    jfm := jr_enter();
    jbody: {
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_12 := true;
            for {
                if !jfirst_12 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_12 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(l_layers)) or_break jbody))), jfm) { break; }
            l_layer: i64 = jr_own(jm_get_1(l_layers, l_i)); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jm_enabled_2((jx(jgetf_instructions(GDSceneGlobals__s_current_0())) or_break jbody), l_layer, l_behavior)) or_break jbody))), jfm) {
                { continue; }
            }
            l_parameters: i64 = jr_own(jr_arrayOfR([]i64{l_defaults, l_layer, l_behavior})); defer jr_ldrop(&l_parameters);
            jr_tpop(jfm);
            jm_processExtensionParams_4(this, l_parameters, jr_newArray(3), jr_newArray(3), jr_newArray(3));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDExtensionExpression__m_operatorGetter_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(jr_str(""), jfm); }
    return 0;
}
GDExtensionExpression__m_numericParameter_1 :: proc(this: i64, p_position: i64) -> i64 {
    l_position: i64 = p_position;
        { return 0; }
    return 0;
}
GDExtensionExpression__m_evaluate_1 :: proc(this: i64, p_frame: i64) -> i64 {
    l_frame: i64 = p_frame;
    jfm := jr_enter();
        jthrow(UnsupportedOperationException__new_1(jr_str("Missing expression body")));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDExtensionExpression__m_getReturnValue_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDExtensionExpression__uget_result(this), jfm); }
    return 0;
}

// jclass Frame extends GDInstructionOperands
// jfield Frame groups factories iterationCount result returned hasReturn receiverDeleted registry extension behaviorType opacity outlineOpacity outlineWidth fillColor outlineColor
// jref Frame groups factories returned registry extension behaviorType fillColor outlineColor
// jouter Frame GDExtensionExpression
// jprivate Frame indexedPath_1
// jprivate Frame assign_4
// jprivate Frame timerSeconds_1
// jprivate Frame dispatch_2
// jprivate Frame truth_1
// jprivate Frame overlap_2
// jprivate Frame collides_2
// jprivate Frame separate_2
// jprivate Frame target_1
// jprivate Frame propertyPath_2
// jprivate Frame fieldPath_1
// jprivate Frame hasBehaviorField_1
// jprivate Frame behaviorField_1
// jprivate Frame property_1
// jprivate Frame paintColor_3
// jprivate Frame draw_2
// jprivate Frame color_1
Frame__sinit: i64 = 0;
Frame__clinit :: proc() -> i64 {
    if Frame__sinit != 0 { return jr_classInitAgain(Frame__sinit, "org.allbinary.game.canvas.GDExtensionExpression$Frame"); }
    Frame__sinit = 1;
    GDInstructionOperands__clinit();
    if jexc != 0 { Frame__sinit = 2; }
    return 0;
}
Frame__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    Frame__uset_groups(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    Frame__uset_factories(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    Frame__uset_returned(this, Integer__s_valueOf_1(0));
    jr_tpop(jfm);
    Frame__uset_extension(this, jr_str(""));
    jr_tpop(jfm);
    Frame__uset_behaviorType(this, jr_str(""));
    jr_tpop(jfm);
    Frame__uset_opacity(this, 255);
    jr_tpop(jfm);
    Frame__uset_outlineOpacity(this, 255);
    jr_tpop(jfm);
    Frame__uset_fillColor(this, jr_str("255;255;255"));
    jr_tpop(jfm);
    Frame__uset_outlineColor(this, jr_str("0;0;0"));
    jr_tpop(jfm);
    return 0;
}
Frame__m_canContinue_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
            if jr_tv(jt(jb(Frame__uset_iterationCount(this, ji(Frame__uget_iterationCount(this) + 1)) > 1000000)), jfm) {
                jthrow(IllegalStateException__new_1(jr_str("Extension loop did not finish")));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            { return 1; }
    return 0;
}
Frame__m_repetitions_1 :: proc(this: i64, p_expression: i64) -> i64 {
    l_expression: i64 = p_expression;
    jfm := jr_enter();
            { return jr_tv(jr_lmax(0, jr_d2i(jm_number_1(this, l_expression))), jfm); }
    return 0;
}
Frame__m_indexedPath_1 :: proc(this: i64, p_path: i64) -> i64 {
    l_path: i64 = p_path;
    jfm := jr_enter();
    jbody: {
            l_start: i64 = String__m_indexOfChar_1(l_path, 91);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_start < 0)), jfm) {
                { return jr_ret(l_path, jfm); }
            }
            l_result: i64 = jr_own(StringBuilder__new_1((jx(jm_substring_2(l_path, 0, l_start)) or_break jbody))); defer jr_ldrop(&l_result);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            for jr_tv(jt(jb(l_start >= 0)), jfm) {
                l_end: i64 = String__m_indexOfChar_2(l_path, 93, ji(l_start + 1));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(l_end < 0)), jfm) {
                    jthrow(IllegalArgumentException__new_1(l_path));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                l_key: i64 = jr_own(jm_substring_2(l_path, ji(l_start + 1), l_end)); defer jr_ldrop(&l_key);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_contains_1(l_key, jr_str("GetArgumentAsString("))) or_break jbody)), jfm) {
                    jm_append_1((jx(jm_append_1(l_result, jr_strOfChar(46))) or_break jbody), (jx(jm_text_1(this, l_key)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else if jr_tv(jt(jb(jisa(jclass((jx(jm_get_1(Frame__uget_arguments(this), l_key)) or_break jbody)), jcid_String))), jfm) {
                    jm_append_1((jx(jm_append_1(l_result, jr_strOfChar(46))) or_break jbody), (jx(jm_get_1(Frame__uget_arguments(this), l_key)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jm_append_1((jx(jm_append_1(l_result, jr_strOfChar(46))) or_break jbody), jr_strOfLong(jr_d2i((jx(jm_number_1(this, l_key)) or_break jbody))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                l_start = String__m_indexOfChar_2(l_path, 91, ji(l_end + 1));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_append_3(l_result, l_path, ji(l_end + 1), ((jx(jm_length_0(l_path)) or_break jbody) if jt(jb(l_start < 0)) else l_start));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            { return jr_ret(jm_toString_0(l_result), jfm); }
    }
    return 0;
}
Frame__init_3 :: proc(this: i64, p_scene: i64, p_game: i64, p_registry: i64) -> i64 {
    l_scene: i64 = p_scene;
    l_game: i64 = p_game;
    l_registry: i64 = p_registry;
    jfm := jr_enter();
            GDInstructionOperands__init_2(this, l_scene, l_game);
            if jexc != 0 { return 0; }
            Frame__initFields(this);
            if jexc != 0 { return 0; }
            jr_tpop(jfm);
            Frame__uset_registry(this, l_registry);
            jr_tpop(jfm);
    return 0;
}
Frame__new_3 :: proc(p_scene: i64, p_game: i64, p_registry: i64) -> i64 {
    if Frame__sinit != 1 { Frame__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Frame, jsize_Frame);
    Frame__init_3(this, p_scene, p_game, p_registry);
    if jexc != 0 { return 0; }
    return this;
}
Frame__m_bind_2 :: proc(this: i64, p_name: i64, p_value: i64) -> i64 {
    l_name: i64 = p_name;
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
            l_layers: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_layers);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jisa(jclass(l_value), jcid_GDExtensionObjectList))), jfm) {
                l_factory: i64 = jr_own(l_value); defer jr_ldrop(&l_factory);
                jr_tpop(jfm);
                jm_put_2(Frame__uget_factories(this), l_name, l_factory);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_bind_2(this, l_name, (jx(jgetf_instances(l_factory)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 0; }
            }
            if jr_tv(jt(jb(jisa(jclass(l_value), jcid_BasicArrayList))), jfm) {
                l_group: i64 = jr_own(l_value); defer jr_ldrop(&l_group);
                jr_tpop(jfm);
                if true {
                    l_i: i64 = 0; jr_tpop(jfm);
                    jfirst_14 := true;
                    for {
                        if !jfirst_14 {
                            l_i = ji(l_i + 1); jr_tpop(jfm);
                        }
                        jfirst_14 = false;
                        if !jr_tv(jt(jb(l_i < (jx(jm_size_0(l_group)) or_break jbody))), jfm) { break; }
                    jm_add_1(l_layers, (jx(jm_get_1(l_group, l_i)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
            } else if jr_tv(jt(jb(jisa(jclass(l_value), jcid_JArray))), jfm) {
                if true {
                    jiterable_15 := jr_own(l_value); defer jr_ldrop(&jiterable_15); jr_tpop(jfm);
                    jindex_15: i64 = 0;
                    for jindex_15 < jr_alen(jiterable_15) {
                        l_layer: i64 = jr_own(jr_aget(jiterable_15, jindex_15)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                        jindex_15 += 1;
                    if jr_tv(jt(jb(l_layer != 0)), jfm) {
                        jm_add_1(l_layers, l_layer);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    }
                }
                if jexc != 0 { return 0; }
            } else if jr_tv(jt(jb(jisa(jclass(l_value), jcid_GDGameLayer))), jfm) {
                jm_add_1(l_layers, l_value);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                jm_put_2(Frame__uget_arguments(this), l_name, l_value);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 0; }
            }
            jm_put_2(Frame__uget_groups(this), l_name, l_layers);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jm_isEmpty_0(l_layers)) or_break jbody))), jfm) {
                jm_select_2(this, l_name, (jx(jm_get_1(l_layers, 0)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
    }
    return 0;
}
Frame__m_layers_1 :: proc(this: i64, p_name: i64) -> i64 {
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
            if jr_tv(jt(jnot((jx(jm_containsKey_1(Frame__uget_groups(this), l_name)) or_break jbody))), jfm) {
                jthrow(IllegalArgumentException__new_1(jr_concat(jr_str("No object argument "), l_name)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            { return jr_ret(jm_get_1(Frame__uget_groups(this), l_name), jfm); }
    }
    return 0;
}
Frame__m_snapshot_1 :: proc(this: i64, p_name: i64) -> i64 {
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
            { return jr_ret(jr_copyInto(ArrayList__new_0(), (jx(jm_layers_1(this, l_name)) or_break jbody)), jfm); }
    }
    return 0;
}
Frame__m_select_2 :: proc(this: i64, p_name: i64, p_layer: i64) -> i64 {
    l_name: i64 = p_name;
    l_layer: i64 = p_layer;
    jfm := jr_enter();
            jm_put_2(Frame__uget_arguments(this), l_name, l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
    return 0;
}
Frame__m_collect_2 :: proc(this: i64, p_name: i64, p_list: i64) -> i64 {
    l_name: i64 = p_name;
    l_list: i64 = p_list;
    jfm := jr_enter();
    jbody: {
            if jr_tv(jt((jx(jm_containsKey_1(Frame__uget_groups(this), l_name)) or_break jbody)), jfm) {
                jm_clear_0(l_list);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jisa(jclass((jx(jm_get_1(Frame__uget_arguments(this), l_name)) or_break jbody)), jcid_GDGameLayer))), jfm) {
                    jm_add_1(l_list, (jx(jm_get_1(Frame__uget_arguments(this), l_name)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            } else {
                GDInstructionOperands__m_collect_2(this, l_name, l_list);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
    }
    return 0;
}
Frame__m_countInstances_2 :: proc(this: i64, p_name: i64, p_picked: i64) -> i64 {
    l_name: i64 = p_name;
    l_picked: i64 = p_picked;
    jfm := jr_enter();
    jbody: {
            if jr_tv(jt((jx(jm_containsKey_1(Frame__uget_groups(this), l_name)) or_break jbody)), jfm) {
                { return jr_tv(jm_size_0((jx(jm_get_1(Frame__uget_groups(this), l_name)) or_break jbody)), jfm); }
            }
            { return jr_tv(GDInstructionOperands__m_countInstances_2(this, l_name, l_picked), jfm); }
    }
    return 0;
}
Frame__m_childKeys_1 :: proc(this: i64, p_source: i64) -> i64 {
    l_source: i64 = p_source;
    jfm := jr_enter();
    jbody: {
            l_keys: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_keys);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_container: i64 = jr_own(jm_get_2(Frame__uget_variables(this), Frame__uget_scene(this), l_source)); defer jr_ldrop(&l_container);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jisa(jclass(l_container), jcid_Map))), jfm) {
                if true {
                    jiterable_16 := jr_own((jx(jm_keySet_0((l_container))) or_break jbody)); defer jr_ldrop(&jiterable_16); jr_tpop(jfm);
                    jiterator_16 := jr_own(jm_iterator_0(jiterable_16)); defer jr_ldrop(&jiterator_16); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_16), jfm) != 0 {
                        l_key: i64 = jr_own(jm_next_0(jiterator_16)); defer jr_ldrop(&l_key); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    jm_add_1(l_keys, (jx(jr_strOf(l_key)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                if jexc != 0 { return 0; }
            } else if jr_tv(jt((jx(jm_isArray_0((jx(Object__m_getClass_0(l_container)) or_break jbody))) or_break jbody)), jfm) {
                if true {
                    l_i: i64 = 0; jr_tpop(jfm);
                    jfirst_17 := true;
                    for {
                        if !jfirst_17 {
                            l_i = ji(l_i + 1); jr_tpop(jfm);
                        }
                        jfirst_17 = false;
                        if !jr_tv(jt(jb(l_i < (jx(Array__s_getLength_1(l_container)) or_break jbody))), jfm) { break; }
                    jm_add_1(l_keys, (jx(jr_strOfLong(l_i)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
            }
            { return jr_ret(l_keys, jfm); }
    }
    return 0;
}
Frame__m_bindChild_4 :: proc(this: i64, p_source: i64, p_key: i64, p_keyName: i64, p_valueName: i64) -> i64 {
    l_source: i64 = p_source;
    l_key: i64 = p_key;
    l_keyName: i64 = p_keyName;
    l_valueName: i64 = p_valueName;
    jfm := jr_enter();
    jbody: {
            l_container: i64 = jr_own(jm_get_2(Frame__uget_variables(this), Frame__uget_scene(this), l_source)); defer jr_ldrop(&l_container);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_child: i64 = jr_own((jm_get_1((l_container), l_key) if jt(jb(jisa(jclass(l_container), jcid_Map))) else Array__s_get_2(l_container, (jx(Integer__s_parseInt_1(l_key)) or_break jbody)))); defer jr_ldrop(&l_child);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jm_isEmpty_0(l_keyName)) or_break jbody))), jfm) {
                jm_put_2(Frame__uget_arguments(this), l_keyName, l_key);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(jnot((jx(jm_isEmpty_0(l_valueName)) or_break jbody))), jfm) {
                jm_put_2(Frame__uget_arguments(this), l_valueName, l_child);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
    }
    return 0;
}
Frame__m_animateClones_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
            l_source: i64 = jr_own(jm_target_1(this, jr_str("Object"))); defer jr_ldrop(&l_source);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_source)) or_break jbody)), jfm) {
                { return 0; }
            }
            l_shadows: i64 = jr_own(jm_get_1((jx(jgetf_shadows(Frame__uget_state(this))) or_break jbody), l_source)); defer jr_ldrop(&l_shadows);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_shadows == 0)), jfm) {
                jr_lset(&l_shadows, GDShadowClones__new_1(l_source));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_put_2((jx(jgetf_shadows(Frame__uget_state(this))) or_break jbody), l_source, l_shadows);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jm_animate_14(l_shadows, Frame__uget_state(this), (jx(jm_get_1(Frame__uget_factories(this), jr_str("Clone"))) or_break jbody), jr_d2i((jx(jm_number_1(this, jr_str("ClonesCount"))) or_break jbody)), jr_d2i((jx(jm_number_1(this, jr_str("FramesGap"))) or_break jbody)), (jx(jm_number_1(this, jr_str("OpacityStart"))) or_break jbody), (jx(jm_number_1(this, jr_str("OpacityEnd"))) or_break jbody), (jx(jm_number_1(this, jr_str("ScaleEnd"))) or_break jbody), (jx(jm_equals_1(Boolean__sget_TRUE(), (jx(jm_behaviorField_1(this, jr_str("MatchScaleX"))) or_break jbody))) or_break jbody), (jx(jm_equals_1(Boolean__sget_TRUE(), (jx(jm_behaviorField_1(this, jr_str("MatchScaleY"))) or_break jbody))) or_break jbody), (jx(jm_equals_1(Boolean__sget_TRUE(), (jx(jm_behaviorField_1(this, jr_str("MatchAngle"))) or_break jbody))) or_break jbody), (jx(jm_equals_1(Boolean__sget_TRUE(), (jx(jm_behaviorField_1(this, jr_str("MatchAnimation"))) or_break jbody))) or_break jbody), (jx(jm_equals_1(Boolean__sget_TRUE(), (jx(jm_behaviorField_1(this, jr_str("MatchAnimationFrame"))) or_break jbody))) or_break jbody), (jx(jm_equals_1(Boolean__sget_TRUE(), (jx(jm_behaviorField_1(this, jr_str("MatchHorizontalFlip"))) or_break jbody))) or_break jbody), (jx(jm_equals_1(Boolean__sget_TRUE(), (jx(jm_behaviorField_1(this, jr_str("MatchVerticalFlip"))) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
    }
    return 0;
}
Frame__m_snapPointyGrid_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
            l_width: i64 = jm_number_1(this, jr_str("CellWidth"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_height: i64 = jm_number_1(this, jr_str("CellHeight"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jf(l_width) <= jf(jd(0.0)))) || jt(jb(jf(l_height) <= jf(jd(0.0)))))), jfm) {
                { return 0; }
            }
            l_offsetX: i64 = jm_number_1(this, jr_str("OffsetX"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_offsetY: i64 = jm_number_1(this, jr_str("OffsetY"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                jiterable_18 := jr_own((jx(jm_layers_1(this, jr_str("Object"))) or_break jbody)); defer jr_ldrop(&jiterable_18); jr_tpop(jfm);
                jiterator_18 := jr_own(jm_iterator_0(jiterable_18)); defer jr_ldrop(&jiterator_18); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_18), jfm) != 0 {
                    l_layer: i64 = jr_own(jm_next_0(jiterator_18)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                    if jexc != 0 { break; }
                l_z: i64 = jd(jf(jd(jf((jd(jf(jl2d(jm_Y_0((jx(jgetf_gdObject(l_layer)) or_break jbody)))) - jf(l_offsetY)))) * jf(jd(4.0)))) / jf((jd(jf(jd(3.0)) * jf(l_height)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_x: i64 = jd(jf(jd(jf((jd(jf(jl2d(jm_X_0((jx(jgetf_gdObject(l_layer)) or_break jbody)))) - jf(l_offsetX)))) / jf(l_width))) - jf(jd(jf(jd(0.5)) * jf(l_z))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_y: i64 = jd(jf(jd(-jf(l_x))) - jf(l_z));
                jr_tpop(jfm);
                l_column: i64 = Math__s_floor_1(jd(jf(l_x) + jf(jd(0.5))));
                jr_tpop(jfm);
                l_row: i64 = Math__s_floor_1(jd(jf(l_z) + jf(jd(0.5))));
                jr_tpop(jfm);
                l_diagonal: i64 = Math__s_floor_1(jd(jf(l_y) + jf(jd(0.5))));
                jr_tpop(jfm);
                l_dx: i64 = jr_dabs(jd(jf(l_column) - jf(l_x)));
                jr_tpop(jfm);
                l_dy: i64 = jr_dabs(jd(jf(l_diagonal) - jf(l_y)));
                jr_tpop(jfm);
                l_dz: i64 = jr_dabs(jd(jf(l_row) - jf(l_z)));
                jr_tpop(jfm);
                if jr_tv(jt(jb(jt(jb(jf(l_dx) > jf(l_dy))) && jt(jb(jf(l_dx) > jf(l_dz))))), jfm) {
                    l_column = jd(jf(jd(-jf(l_diagonal))) - jf(l_row));
                    jr_tpop(jfm);
                } else if jr_tv(jt(jb(jf(l_dy) <= jf(l_dz))), jfm) {
                    l_row = jd(jf(jd(-jf(l_column))) - jf(l_diagonal));
                    jr_tpop(jfm);
                }
                l_px: i64 = ji(Math__s_round_1(jd(jf(jd(jf((jd(jf(l_column) + jf(jd(jf(l_row) * jf(jd(0.5))))))) * jf(l_width))) + jf(l_offsetX))));
                jr_tpop(jfm);
                l_py: i64 = ji(Math__s_round_1(jd(jf(jd(jf(jd(jf(l_row) * jf(jd(0.75)))) * jf(l_height))) + jf(l_offsetY))));
                jr_tpop(jfm);
                jm_setPosition_3(l_layer, l_px, l_py, (jx(jm_getZP_0(l_layer)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_updateGDObject_1(l_layer, 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            if jexc != 0 { return 0; }
    }
    return 0;
}
Frame__m_setNoiseFrequency_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
            l_name: i64 = jr_own(jr_concat(jr_concat(Frame__uget_extension(this), jr_str("/")), jr_strOf((jx(jm_get_1(Frame__uget_arguments(this), jr_str("Name"))) or_break jbody)))); defer jr_ldrop(&l_name);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_2((jx(jgetf_noiseFrequencies(Frame__uget_state(this))) or_break jbody), l_name, (jx(Double__s_valueOf_1(Double__s_parseDouble_1((jx(jr_strOf((jx(jm_get_1(Frame__uget_arguments(this), jr_str("Frequency"))) or_break jbody))) or_break jbody)))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
    }
    return 0;
}
Frame__m_readNoiseFrequency_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
            l_name: i64 = jr_own(jr_concat(jr_concat(Frame__uget_extension(this), jr_str("/")), jr_strOf((jx(jm_get_1(Frame__uget_arguments(this), jr_str("Name"))) or_break jbody)))); defer jr_ldrop(&l_name);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            Frame__uset_result(this, (jx(jm_doubleValue_0(jm_getOrDefault_2((jx(jgetf_noiseFrequencies(Frame__uget_state(this))) or_break jbody), l_name, Double__s_valueOf_1(jd(0.0))))) or_break jbody));
            jr_tpop(jfm);
    }
    return 0;
}
Frame__m_assign_3 :: proc(this: i64, p_path: i64, p_op: i64, p_source: i64) -> i64 {
    l_path: i64 = p_path;
    l_op: i64 = p_op;
    l_source: i64 = p_source;
    jfm := jr_enter();
    jbody: {
            jm_assign_4(this, Frame__uget_scene(this), (jx(jm_indexedPath_1(this, l_path)) or_break jbody), l_op, l_source);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
    }
    return 0;
}
Frame__m_assign_4 :: proc(this: i64, p_owner: i64, p_path: i64, p_op: i64, p_source: i64) -> i64 {
    l_owner: i64 = p_owner;
    l_path: i64 = p_path;
    l_op: i64 = p_op;
    l_source: i64 = p_source;
    jfm := jr_enter();
    jbody: {
            l_right: i64 = jm_number_1(this, l_source);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_equals_1(jr_str("="), l_op)) or_break jbody)), jfm) {
                jm_set_3(Frame__uget_variables(this), l_owner, l_path, Double__s_valueOf_1(l_right));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 0; }
            }
            l_left: i64 = (jm_doubleValue_0(((jx(jm_get_2(Frame__uget_variables(this), l_owner, l_path)) or_break jbody))) if jt((jx(jm_has_2(Frame__uget_variables(this), l_owner, l_path)) or_break jbody)) else jd(0.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsw_19: {
                jswitch_19 := jr_own(l_op); defer jr_ldrop(&jswitch_19); jr_tpop(jfm);
                if jr_seq(jswitch_19, jr_str("+")) {
                    jm_set_3(Frame__uget_variables(this), l_owner, l_path, Double__s_valueOf_1(jd(jf(l_left) + jf(l_right))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_19; }
                } else if jr_seq(jswitch_19, jr_str("-")) {
                    jm_set_3(Frame__uget_variables(this), l_owner, l_path, Double__s_valueOf_1(jd(jf(l_left) - jf(l_right))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_19; }
                } else if jr_seq(jswitch_19, jr_str("*")) {
                    jm_set_3(Frame__uget_variables(this), l_owner, l_path, Double__s_valueOf_1(jd(jf(l_left) * jf(l_right))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_19; }
                } else if jr_seq(jswitch_19, jr_str("/")) {
                    jm_set_3(Frame__uget_variables(this), l_owner, l_path, Double__s_valueOf_1(jd(jf(l_left) / jf(l_right))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { break jsw_19; }
                } else {
                    jthrow(IllegalArgumentException__new_1(jr_concat(jr_str("Assignment "), l_op)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            }
    }
    return 0;
}
Frame__m_firstStep_1 :: proc(this: i64, p_event: i64) -> i64 {
    l_event: i64 = p_event;
    jfm := jr_enter();
    jbody: {
            l_layer: i64 = jr_own(jm_target_1(this, jr_str("Object"))); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_key: i64 = jr_own(jm_propertyPath_2(this, (jx(jr_strOf((jx(jm_get_1(Frame__uget_arguments(this), jr_str("Behavior"))) or_break jbody))) or_break jbody), jr_concat(jr_str("firstStep"), l_event))); defer jr_ldrop(&l_key);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_has_2(Frame__uget_variables(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), l_key)) or_break jbody)), jfm) {
                { return 0; }
            }
            jm_set_3(Frame__uget_variables(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), l_key, Boolean__sget_TRUE());
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 1; }
    }
    return 0;
}
Frame__m_timerSeconds_1 :: proc(this: i64, p_params: i64) -> i64 {
    l_params: i64 = p_params;
    jfm := jr_enter();
    jbody: {
            { return jr_tv(jm_objectSeconds_2(Frame__uget_state(this), jm_target_1(this, (jx(jr_aget(l_params, 0)) or_break jbody)), (jx(jm_text_1(this, (jx(jr_aget(l_params, 1)) or_break jbody))) or_break jbody)), jfm); }
    }
    return 0;
}
Frame__m_dispatch_2 :: proc(this: i64, p_type: i64, p_parameters: i64) -> i64 {
    l_type: i64 = p_type;
    l_parameters: i64 = p_parameters;
    jfm := jr_enter();
    jbody: {
            l_function: i64 = jr_own(jm_extensionNode_2(Frame__uget_game(this), jr_concat((jx(jm_replace_2(l_type, jr_str("::"), jr_str("__"))) or_break jbody), jr_str("GDNode")), Frame__uget_registry(this))); defer jr_ldrop(&l_function);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_callerSlot: i64 = jb(jt(jb(jt(jb(jt(jb(jisa(jclass(l_function), jcid_GDExtensionExpression))) && jt(jb((jx(jm_indexOf_1(l_type, jr_str("::"))) or_break jbody) == jm_lastIndexOf_1(l_type, jr_str("::")))))) && jt(jb(jr_alen(l_parameters) > jr_alen(jgetf_names((l_function))))))) && jt(jb(jisa(jclass(jm_get_1(Frame__uget_arguments(this), (jx(jr_aget(l_parameters, 0)) or_break jbody))), jcid_GDGameLayer))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_start: i64 = (1 if jt(jb(jt(jb(jr_alen(l_parameters) > 0)) && jt((jb(jt(jm_isEmpty_0((jx(jr_aget(l_parameters, 0)) or_break jbody))) || jt(l_callerSlot)))))) else 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_args: i64 = jr_own(jr_newArrayR(ji(jr_alen(l_parameters) + 1))); defer jr_ldrop(&l_args);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_i: i64 = l_start; jr_tpop(jfm);
                jfirst_20 := true;
                for {
                    if !jfirst_20 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_20 = false;
                    if !jr_tv(jt(jb(l_i < (jx(jr_alen(l_parameters)) or_break jbody))), jfm) { break; }
                l_token: i64 = jr_own(jr_aget(l_parameters, l_i)); defer jr_ldrop(&l_token);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_dot: i64 = String__m_indexOfChar_1(l_token, 46);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_containsKey_1(Frame__uget_factories(this), l_token)) or_break jbody)), jfm) {
                    jr_aset(l_args, ji(ji(l_i - l_start) + 1), (jx(jm_get_1(Frame__uget_factories(this), l_token)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else if jr_tv(jt(jb(jt(jb(l_dot > 0)) && jt(jb(jisa(jclass((jx(jm_get_1(Frame__uget_arguments(this), (jx(jm_substring_2(l_token, 0, l_dot)) or_break jbody))) or_break jbody)), jcid_Map))))), jfm) {
                    jr_aset(l_args, ji(ji(l_i - l_start) + 1), (jx(jm_get_2(Frame__uget_variables(this), (jx(jm_get_1(Frame__uget_arguments(this), (jx(jm_substring_2(l_token, 0, l_dot)) or_break jbody))) or_break jbody), (jx(jm_substring_1(l_token, ji(l_dot + 1))) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else if jr_tv(jt((jx(jm_containsKey_1(Frame__uget_arguments(this), l_token)) or_break jbody)), jfm) {
                    jr_aset(l_args, ji(ji(l_i - l_start) + 1), (jx(jm_get_1(Frame__uget_arguments(this), l_token)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else if jr_tv(jt(jb(jt(jb(jt(jb(jisa(jclass(l_function), jcid_GDExtensionExpression))) && jt((jx(jm_numericParameter_1((l_function), ji(ji(l_i - l_start) + 1))) or_break jbody)))) && jt(jnot((jx(jm_isEmpty_0(l_token)) or_break jbody))))), jfm) {
                    jr_aset(l_args, ji(ji(l_i - l_start) + 1), (jx(Double__s_valueOf_1(jm_number_1(this, l_token))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else if jr_tv(jt((jx(jm_contains_1(l_token, jr_str("::"))) or_break jbody)), jfm) {
                    jr_aset(l_args, ji(ji(l_i - l_start) + 1), (jx(jm_property_1(this, (jx(jm_replace_2(l_token, jr_str("::this.gdUtil."), jr_str("::"))) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jr_aset(l_args, ji(ji(l_i - l_start) + 1), (jx(jm_text_1(this, l_token)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            if jr_tv(jt(jb(jisa(jclass(l_function), jcid_GDExtensionExpression))), jfm) {
                l_action: i64 = jr_own(l_function); defer jr_ldrop(&l_action);
                jr_tpop(jfm);
                l_getterName: i64 = jr_own(jm_operatorGetter_0(l_action)); defer jr_ldrop(&l_getterName);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(jt(jnot((jx(jm_isEmpty_0(l_getterName)) or_break jbody))) && jt(jb((jx(jr_alen(l_args)) or_break jbody) > 2)))) && jt(jb((jx(jr_alen(l_parameters)) or_break jbody) >= ji(l_start + 2))))), jfm) {
                    l_operator: i64 = jr_own(jr_aget(l_parameters, l_start)); defer jr_ldrop(&l_operator);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_operand: i64 = jm_number_1(this, (jx(jr_aget(l_parameters, ji(l_start + 1))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_target: i64 = ji(jr_alen(jgetf_names(l_action)) - 1);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_arraycopy(l_args, 3, l_args, 1, ji(l_target - 1));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_value: i64 = l_operand;
                    if jr_tv(jt(jnot((jx(jm_equals_1(jr_str("="), l_operator)) or_break jbody))), jfm) {
                        l_getter: i64 = jr_own(jm_extensionNode_2(Frame__uget_game(this), l_getterName, Frame__uget_registry(this))); defer jr_ldrop(&l_getter);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_processExtensionParams_4(l_getter, l_args, jr_newArray(jr_alen(l_args)), jr_newArray(jr_alen(l_args)), (jx(jr_newArray(jr_alen(l_args))) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_previous: i64 = jm_doubleValue_0(((jx(jm_getReturnValue_0(l_getter)) or_break jbody)));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jsw_21: {
                            jswitch_21 := jr_own(l_operator); defer jr_ldrop(&jswitch_21); jr_tpop(jfm);
                            if jr_seq(jswitch_21, jr_str("+")) {
                                l_value = jd(jf(l_previous) + jf(l_operand));
                                jr_tpop(jfm);
                                { break jsw_21; }
                            } else if jr_seq(jswitch_21, jr_str("-")) {
                                l_value = jd(jf(l_previous) - jf(l_operand));
                                jr_tpop(jfm);
                                { break jsw_21; }
                            } else if jr_seq(jswitch_21, jr_str("*")) {
                                l_value = jd(jf(l_previous) * jf(l_operand));
                                jr_tpop(jfm);
                                { break jsw_21; }
                            } else if jr_seq(jswitch_21, jr_str("/")) {
                                l_value = jd(jf(l_previous) / jf(l_operand));
                                jr_tpop(jfm);
                                { break jsw_21; }
                            } else {
                                jthrow(IllegalArgumentException__new_1(jr_concat(jr_str("Unsupported operator "), l_operator)));
                                jr_tpop(jfm);
                                if jexc != 0 { return 0; }
                            }
                        }
                    }
                    jr_aset(l_args, l_target, Double__s_valueOf_1(l_value));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            }
            jm_processExtensionParams_4(l_function, l_args, jr_newArray(jr_alen(l_args)), jr_newArray(jr_alen(l_args)), (jx(jr_newArray(jr_alen(l_args))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_ret(jm_getReturnValue_0(l_function), jfm); }
    }
    return 0;
}
Frame__m_condition_3 :: proc(this: i64, p_type: i64, p_inverted: i64, p_parameters: i64) -> i64 {
    l_type: i64 = p_type;
    l_inverted: i64 = p_inverted;
    l_parameters: i64 = p_parameters;
    jfm := jr_enter();
    jbody: {
            if jr_tv(jt(Frame__uget_receiverDeleted(this)), jfm) {
                { return 0; }
            }
            if jr_tv(jt((jx(jm_startsWith_1(l_type, jr_str("PlayingCard::PlayingCard::Check"))) or_break jbody)), jfm) {
                { return jr_tv(jb(l_inverted != jm_checkCard_4(this, jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)), l_type, jr_strOf((jx(jm_getOrDefault_2(Frame__uget_arguments(this), jr_aget(l_parameters, 1), (jx(jr_aget(l_parameters, 1)) or_break jbody))) or_break jbody)), (jx(jr_aget(l_parameters, 2)) or_break jbody))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("GlobalVolume"), l_type)) or_break jbody)), jfm) {
                { return jr_tv(jb(l_inverted != GDInstructionOperands__s_compare_3(jm_masterVolume_0(Frame__uget_game(this)), jr_aget(l_parameters, 1), (jx(jm_number_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody))), jfm); }
            }
            if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked"), l_type)) or_break jbody)) || jt((jx(jm_equals_1(jr_str("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked"), l_type)) or_break jbody)))), jfm) {
                { return jr_tv(jb(l_inverted != jm_justSwitched_2(Frame__uget_state(this), (jx(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody), (jx(jm_endsWith_1(l_type, jr_str("BeenChecked"))) or_break jbody))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered"), l_type)) or_break jbody)), jfm) {
                l_button: i64 = jr_own(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))); defer jr_ldrop(&l_button);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv(jb(l_inverted != (jb(jt((jx(jm_isVisible_0(l_button)) or_break jbody)) && jt(jm_hovered_3(Frame__uget_state(this), l_button, (jx(jm_MouseX_0(Frame__uget_util(this))) or_break jbody), (jx(jm_MouseY_0(Frame__uget_util(this))) or_break jbody)))))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("ObjectTimer"), l_type)) or_break jbody)), jfm) {
                { return jr_tv(jb(l_inverted != (jb(jf(jm_timerSeconds_1(this, l_parameters)) > jf(jm_number_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody)))))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("CompareObjectTimer"), l_type)) or_break jbody)), jfm) {
                { return jr_tv(jb(l_inverted != GDInstructionOperands__s_compare_3(jm_timerSeconds_1(this, l_parameters), jr_aget(l_parameters, 2), (jx(jm_number_1(this, (jx(jr_aget(l_parameters, 3)) or_break jbody))) or_break jbody))), jfm); }
            }
            jsw_22: {
                jswitch_22 := jr_own(l_type); defer jr_ldrop(&jswitch_22); jr_tpop(jfm);
                l_layer: i64 = 0; defer jr_ldrop(&l_layer);
                        l_path: i64 = 0; defer jr_ldrop(&l_path);
                        l_current: i64 = 0; defer jr_ldrop(&l_current);
                        l_numericText: i64 = 0; defer jr_ldrop(&l_numericText);
                        l_number: i64 = 0;
                        l_argument: i64 = 0; defer jr_ldrop(&l_argument);
                        l_dx: i64 = 0;
                        l_dy: i64 = 0;
                        l_flag: i64 = 0; defer jr_ldrop(&l_flag);
                        l_position: i64 = 0;
                        if jr_seq(jswitch_22, jr_str("VarGlobal")) {
                    { return jr_tv(jb(l_inverted != GDInstructionOperands__s_compare_3(jm_numericVariable_2(this, Frame__uget_game(this), (jx(jm_indexedPath_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody)), jr_aget(l_parameters, 1), (jx(jm_number_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_22, jr_str("NumberVariable")) || jr_seq(jswitch_22, jr_str("BuiltinCommonInstructions::CompareNumbers")) {
                    { return jr_tv(jb(l_inverted != GDInstructionOperands__s_compare_3(jm_number_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)), jr_aget(l_parameters, 1), (jx(jm_number_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_22, jr_str("BehaviorActivated")) {
                    { return jr_tv(jb(l_inverted != jm_enabled_2(Frame__uget_state(this), jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)), (jx(jr_strOf((jx(jm_getOrDefault_2(Frame__uget_arguments(this), jr_aget(l_parameters, 1), (jx(jr_aget(l_parameters, 1)) or_break jbody))) or_break jbody))) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_22, jr_str("Speed")) || jr_seq(jswitch_22, jr_str("Vitesse")) {
                    { return jr_tv(jb(l_inverted != GDInstructionOperands__s_compare_3(jm_speed_1(jgetf_eventForces(Frame__uget_state(this)), (jx(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody)), jr_aget(l_parameters, 1), (jx(jm_number_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_22, jr_str("MouseButtonPressed")) {
                    { return jr_tv(jb(l_inverted != jm_pointerDown_0(Frame__uget_state(this))), jfm); }
                } else if jr_seq(jswitch_22, jr_str("IsCursorOnObject")) {
                    { return jr_tv(jb(l_inverted != jm_hovered_3(Frame__uget_state(this), (jx(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody), (jx(jm_MouseX_0(Frame__uget_util(this))) or_break jbody), (jx(jm_MouseY_0(Frame__uget_util(this))) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_22, jr_str("CompareObjectText")) || jr_seq(jswitch_22, jr_str("TextObject::String")) {
                    { return jr_tv(jb(l_inverted != GDInstructionOperands__s_compare_3(jl2d(jm_compareTo_1(jm_Text_0((jx(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody)), (jx(jm_text_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody))), (jx(jr_aget(l_parameters, 1)) or_break jbody), jd(0.0))), jfm); }
                } else if jr_seq(jswitch_22, jr_str("VarObjet")) {
                    jr_lset(&l_layer, jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_lset(&l_path, jm_indexedPath_1(this, (jx(jr_aget(l_parameters, 1)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_lset(&l_current, (jm_get_2(Frame__uget_variables(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), l_path) if jt(jm_has_2(Frame__uget_variables(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), l_path)) else Integer__s_valueOf_1(0)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_lset(&l_numericText, jm_trim_0((jx(jr_strOf(l_current)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_number = (jd(0.0) if jt((jx(jm_isEmpty_0(l_numericText)) or_break jbody)) else Double__s_parseDouble_1(l_numericText));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv(jb(l_inverted != GDInstructionOperands__s_compare_3(l_number, jr_aget(l_parameters, 2), (jx(jm_number_1(this, (jx(jr_aget(l_parameters, 3)) or_break jbody))) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_22, jr_str("VariableChildExists2")) {
                    if jr_tv(jt((jx(jm_containsKey_1(Frame__uget_arguments(this), (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody)), jfm) {
                        { return jr_tv(jb(l_inverted != jm_has_2(Frame__uget_variables(this), jm_get_1(Frame__uget_arguments(this), (jx(jr_aget(l_parameters, 0)) or_break jbody)), (jx(jm_text_1(this, (jx(jr_aget(l_parameters, 1)) or_break jbody))) or_break jbody))), jfm); }
                    }
                    { break jsw_22; }
                } else if jr_seq(jswitch_22, jr_str("BooleanVariable")) {
                    if jr_tv(jt((jx(jm_contains_1((jx(jr_aget(l_parameters, 0)) or_break jbody), jr_str("["))) or_break jbody)), jfm) {
                        { return jr_tv(jb(l_inverted != (jb(jm_equals_1(Boolean__sget_TRUE(), (jx(jm_get_2(Frame__uget_variables(this), Frame__uget_scene(this), (jx(jm_indexedPath_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody))) or_break jbody)) == jm_truth_1(this, (jx(jr_aget(l_parameters, 1)) or_break jbody))))), jfm); }
                    }
                    if jr_tv(jt((jx(jm_containsKey_1(Frame__uget_arguments(this), (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody)), jfm) {
                        { return jr_tv(jb(l_inverted != (jb(jm_truth_1(this, (jx(jr_strOf((jx(jm_get_1(Frame__uget_arguments(this), (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody))) or_break jbody)) == jm_truth_1(this, (jx(jr_aget(l_parameters, 1)) or_break jbody))))), jfm); }
                    }
                    if jr_tv(jt((jx(jm_hasBehaviorField_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody)), jfm) {
                        { return jr_tv(jb(l_inverted != (jb(jm_equals_1(Boolean__sget_TRUE(), (jx(jm_behaviorField_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody)) == jm_truth_1(this, (jx(jr_aget(l_parameters, 1)) or_break jbody))))), jfm); }
                    }
                    { break jsw_22; }
                } else if jr_seq(jswitch_22, jr_str("StringVariable")) {
                    if jr_tv(jt(jb(jt((jx(jm_containsKey_1(Frame__uget_arguments(this), (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody)) || jt((jx(jm_hasBehaviorField_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody)))), jfm) {
                        l_source: i64 = jr_own((jm_get_1(Frame__uget_arguments(this), (jx(jr_aget(l_parameters, 0)) or_break jbody)) if jt(jm_containsKey_1(Frame__uget_arguments(this), (jx(jr_aget(l_parameters, 0)) or_break jbody))) else jm_behaviorField_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)))); defer jr_ldrop(&l_source);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { return jr_tv(jb(l_inverted != GDInstructionOperands__s_compare_3(jl2d(jm_compareTo_1(jr_strOf(l_source), (jx(jm_text_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody))), (jx(jr_aget(l_parameters, 1)) or_break jbody), jd(0.0))), jfm); }
                    }
                    { break jsw_22; }
                } else if jr_seq(jswitch_22, jr_str("CompareArgumentAsString")) {
                    jr_lset(&l_argument, jr_strOf((jx(jm_getOrDefault_2(Frame__uget_arguments(this), (jx(jm_text_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody), jr_str(""))) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv(jb(l_inverted != GDInstructionOperands__s_compare_3(jl2d(jm_compareTo_1(l_argument, (jx(jm_text_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody))), (jx(jr_aget(l_parameters, 1)) or_break jbody), jd(0.0))), jfm); }
                } else if jr_seq(jswitch_22, jr_str("TiledSpriteObject::Opacity")) {
                    { return jr_tv(jb(l_inverted != GDInstructionOperands__s_compare_3(jgetf_opacity(jgetf_gdObject(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)))), jr_aget(l_parameters, 1), (jx(jm_number_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_22, jr_str("SceneVariableAsBoolean")) {
                    { return jr_tv(jb(l_inverted != (jb(jm_equals_1(Boolean__sget_TRUE(), (jx(jm_get_2(Frame__uget_variables(this), Frame__uget_scene(this), (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody)) == jm_truth_1(this, (jx(jr_aget(l_parameters, 1)) or_break jbody))))), jfm); }
                } else if jr_seq(jswitch_22, jr_str("DepartScene")) {
                    { return jr_tv(jb(l_inverted != jgetf_sceneStarted(Frame__uget_state(this))), jfm); }
                } else if jr_seq(jswitch_22, jr_str("KeyFromTextPressed")) {
                    { return jr_tv(jb(l_inverted != jm_held_1(Frame__uget_state(this), (jx(jm_text_1(this, (jx(jr_aget(l_parameters, 1)) or_break jbody))) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_22, jr_str("KeyFromTextReleased")) {
                    { return jr_tv(jb(l_inverted != jm_justReleased_1(Frame__uget_state(this), (jx(jm_text_1(this, (jx(jr_aget(l_parameters, 1)) or_break jbody))) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_22, jr_str("CollisionNP")) {
                    { return jr_tv(jb(l_inverted != jm_collides_2(this, jr_aget(l_parameters, 0), (jx(jr_aget(l_parameters, 1)) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_22, jr_str("FlippableCapability::FlippableBehavior::FlippedY")) || jr_seq(jswitch_22, jr_str("FlippedY")) {
                    { return jr_tv(jb(l_inverted != (jb(jf(jgetf_scaleY(jgetf_gdObject(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))))) < jf(jd(0.0))))), jfm); }
                } else if jr_seq(jswitch_22, jr_str("FlippableCapability::FlippableBehavior::FlippedX")) || jr_seq(jswitch_22, jr_str("FlippedX")) {
                    { return jr_tv(jb(l_inverted != (jb(jf(jgetf_scaleX(jgetf_gdObject(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))))) < jf(jd(0.0))))), jfm); }
                } else if jr_seq(jswitch_22, jr_str("Distance")) {
                    l_dx = jd(jf(jm_number_1(this, jr_concat((jx(jr_aget(l_parameters, 0)) or_break jbody), jr_str(".CenterX()")))) - jf(jm_number_1(this, jr_concat((jx(jr_aget(l_parameters, 1)) or_break jbody), jr_str(".CenterX()")))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_dy = jd(jf(jm_number_1(this, jr_concat((jx(jr_aget(l_parameters, 0)) or_break jbody), jr_str(".CenterY()")))) - jf(jm_number_1(this, jr_concat((jx(jr_aget(l_parameters, 1)) or_break jbody), jr_str(".CenterY()")))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv(jb(l_inverted != (jb(jf(Math__s_hypot_2(l_dx, l_dy)) <= jf(jm_number_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody)))))), jfm); }
                } else if jr_seq(jswitch_22, jr_str("ObjectVariableAsBoolean")) {
                    jr_lset(&l_flag, jm_get_2(Frame__uget_variables(this), jgetf_gdObject(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))), (jx(jr_aget(l_parameters, 1)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv(jb(l_inverted != (jb(jm_equals_1(Boolean__sget_TRUE(), l_flag) == jm_truth_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))))), jfm); }
                } else if jr_seq(jswitch_22, jr_str("PosX")) || jr_seq(jswitch_22, jr_str("PosY")) {
                    l_position = jm_number_1(this, jr_concat(jr_concat(jr_concat((jx(jr_aget(l_parameters, 0)) or_break jbody), jr_str(".")), (jx(jm_substring_1(l_type, 3)) or_break jbody)), jr_str("()")));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv(jb(l_inverted != GDInstructionOperands__s_compare_3(l_position, jr_aget(l_parameters, 1), (jx(jm_number_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_22, jr_str("BoundingBoxCenterX")) || jr_seq(jswitch_22, jr_str("BoundingBoxLeft")) || jr_seq(jswitch_22, jr_str("BoundingBoxRight")) || jr_seq(jswitch_22, jr_str("BoundingBoxCenterY")) || jr_seq(jswitch_22, jr_str("BoundingBoxTop")) || jr_seq(jswitch_22, jr_str("BoundingBoxBottom")) {
                    { return jr_tv(jb(l_inverted != GDInstructionOperands__s_compare_3(GDInstructionOperands__s_property_2((jx(jgetf_gdObject(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)))) or_break jbody), l_type), jr_aget(l_parameters, 1), (jx(jm_number_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_22, jr_str("PickedInstancesCount")) {
                    { return jr_tv(jb(l_inverted != GDInstructionOperands__s_compare_3(jl2d(jm_size_0((jx(jm_layers_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody))), jr_aget(l_parameters, 1), (jx(jm_number_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_22, jr_str("PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle")) {
                    { return jr_tv(jb(l_inverted != jm_moving_1(jgetf_platforms(jgetf_instructions(Frame__uget_scene(this))), (jx(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_22, jr_str("PlatformBehavior::CanJump")) {
                    { return jr_tv(jb(l_inverted != jm_canJump_1(jgetf_platforms(Frame__uget_state(this)), (jx(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_22, jr_str("PlatformBehavior::IsJumping")) {
                    { return jr_tv(jb(l_inverted != jm_jumping_1(jgetf_platforms(Frame__uget_state(this)), (jx(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_22, jr_str("GetArgumentAsBoolean")) {
                    { return jr_tv(jb(l_inverted != jm_truth_1(this, (jx(jr_strOf((jx(jm_get_1(Frame__uget_arguments(this), (jx(GDInstructionOperands__s_unquote_1((jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody))) or_break jbody))) or_break jbody))), jfm); }
                } else {
                    { break jsw_22; }
                }
            }
            if jr_tv(jt((jx(jm_equals_1(l_type, jr_str("LayerVisible"))) or_break jbody)), jfm) {
                l_layer: i64 = jr_own(jm_target_1(this, jr_str("Object"))); defer jr_ldrop(&l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv(jb(l_inverted != (jb(jt(jm_isVisible_0(l_layer)) && jt(jm_equals_1(jgetf_gdLayerName(jgetf_gdObject(l_layer)), (jx(jm_text_1(this, (jx(jr_aget(l_parameters, 1)) or_break jbody))) or_break jbody)))))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(l_type, jr_str("Visible"))) or_break jbody)), jfm) {
                { return jr_tv(jb(l_inverted != jm_isVisible_0((jx(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody))), jfm); }
            }
            if jr_tv(jt(jb(jt((jx(jm_equals_1(l_type, jr_str("SourisX"))) or_break jbody)) || jt((jx(jm_equals_1(l_type, jr_str("SourisY"))) or_break jbody)))), jfm) {
                l_layer: i64 = jr_own(jm_text_1(this, (jx(jr_aget(l_parameters, 3)) or_break jbody))); defer jr_ldrop(&l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_coordinate: i64 = jl2d((ji((jx(jm_MouseX_0(Frame__uget_util(this))) or_break jbody) + jm_cameraLeft_1(Frame__uget_state(this), l_layer)) if jt((jx(jm_equals_1(l_type, jr_str("SourisX"))) or_break jbody)) else ji((jx(jm_MouseY_0(Frame__uget_util(this))) or_break jbody) + jm_cameraTop_1(Frame__uget_state(this), l_layer))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv(jb(l_inverted != GDInstructionOperands__s_compare_3(l_coordinate, jr_aget(l_parameters, 1), (jx(jm_number_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(l_type, jr_str("SourisBouton"))) or_break jbody)), jfm) {
                { return jr_tv(jb(l_inverted != jgetf_touchStarted(Frame__uget_state(this))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(l_type, jr_str("Egal"))) or_break jbody)), jfm) {
                { return jr_tv(jb(l_inverted != GDInstructionOperands__s_compare_3(jm_number_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)), jr_aget(l_parameters, 1), (jx(jm_number_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody))), jfm); }
            }
            l_property: i64 = jm_lastIndexOf_1(l_type, jr_str("::Property"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_property > 0)), jfm) {
                l_name: i64 = jr_own(jm_propertyPath_2(this, (jx(jr_strOf((jx(jm_get_1(Frame__uget_arguments(this), (jx(jr_aget(l_parameters, 1)) or_break jbody))) or_break jbody))) or_break jbody), (jx(jm_substring_1(l_type, ji(l_property + 10))) or_break jbody))); defer jr_ldrop(&l_name);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_value: i64 = jr_own(jm_get_2(Frame__uget_variables(this), (jx(jgetf_gdObject(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)))) or_break jbody), l_name)); defer jr_ldrop(&l_value);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb((jx(jr_alen(l_parameters)) or_break jbody) == 2)), jfm) {
                    { return jr_tv(jb(l_inverted != jm_equals_1(Boolean__sget_TRUE(), l_value)), jfm); }
                }
                if jr_tv(jt(jb(jisa(jclass(l_value), jcid_String))), jfm) {
                    { return jr_tv(jb(l_inverted != GDInstructionOperands__s_compare_3(jl2d(jm_compareTo_1((l_value), (jx(jm_text_1(this, (jx(jr_aget(l_parameters, 3)) or_break jbody))) or_break jbody))), (jx(jr_aget(l_parameters, 2)) or_break jbody), jd(0.0))), jfm); }
                }
                { return jr_tv(jb(l_inverted != GDInstructionOperands__s_compare_3(jm_doubleValue_0((l_value)), jr_aget(l_parameters, 2), (jx(jm_number_1(this, (jx(jr_aget(l_parameters, 3)) or_break jbody))) or_break jbody))), jfm); }
            }
            if jr_tv(jt((jx(jm_startsWith_1(l_type, jr_concat(Frame__uget_extension(this), jr_str("::")))) or_break jbody)), jfm) {
                { return jr_tv(jb(l_inverted != jm_equals_1(Boolean__sget_TRUE(), (jx(jm_dispatch_2(this, l_type, l_parameters)) or_break jbody))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("VarScene"), l_type)) or_break jbody)), jfm) {
                if jr_tv(jt((jx(jm_endsWith_1((jx(jr_aget(l_parameters, 0)) or_break jbody), jr_str("]"))) or_break jbody)), jfm) {
                    { return jr_tv(jb(l_inverted != GDInstructionOperands__s_compare_3(jm_number_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)), jr_aget(l_parameters, 1), (jx(jm_number_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody))), jfm); }
                }
                l_path: i64 = jr_own(jm_indexedPath_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))); defer jr_ldrop(&l_path);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_left: i64 = jr_own((jm_get_2(Frame__uget_variables(this), Frame__uget_scene(this), l_path) if jt((jx(jm_has_2(Frame__uget_variables(this), Frame__uget_scene(this), l_path)) or_break jbody)) else Integer__s_valueOf_1(0))); defer jr_ldrop(&l_left);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv(jb(l_inverted != GDInstructionOperands__s_compare_3(jm_doubleValue_0((l_left)), jr_aget(l_parameters, 1), (jx(jm_number_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody))), jfm); }
            }
            if jr_tv(jt((jx(jm_equals_1(jr_str("Angle"), l_type)) or_break jbody)), jfm) {
                l_layer: i64 = jr_own(jm_get_1(Frame__uget_arguments(this), (jx(jr_aget(l_parameters, 0)) or_break jbody))); defer jr_ldrop(&l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv(jb(l_inverted != GDInstructionOperands__s_compare_3(jl2d(jm_Angle_0((jx(jgetf_gdObject(l_layer)) or_break jbody))), jr_aget(l_parameters, 1), (jx(jm_number_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody))), jfm); }
            }
            l_instruction: i64 = jr_own(GDInstruction__new_6(Frame__uget_scene(this), Frame__uget_game(this), jr_newArrayR(0), l_type, l_inverted, l_parameters)); defer jr_ldrop(&l_instruction);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_putAll_1((jx(jgetf_arguments(l_instruction)) or_break jbody), Frame__uget_arguments(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_tv(jm_execute_0(l_instruction), jfm); }
    }
    return 0;
}
Frame__m_truth_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
            { return jr_tv(jb(jt(jb(jt((jx(jm_equalsIgnoreCase_1(jr_str("true"), l_value)) or_break jbody)) || jt((jx(jm_equalsIgnoreCase_1(jr_str("yes"), l_value)) or_break jbody)))) || jt(jm_equals_1(jr_str("1"), l_value))), jfm); }
    }
    return 0;
}
Frame__m_overlap_2 :: proc(this: i64, p_a: i64, p_b: i64) -> i64 {
    l_a: i64 = p_a;
    l_b: i64 = p_b;
    jfm := jr_enter();
    jbody: {
            { return jr_tv(jb(jt(jb(jt(jb(jt(jb(jt(jb(l_a != l_b)) && jt(jb(jm_X_0((jx(jgetf_gdObject(l_a)) or_break jbody)) < jm_X2_0((jx(jgetf_gdObject(l_b)) or_break jbody)))))) && jt(jb(jm_X2_0((jx(jgetf_gdObject(l_a)) or_break jbody)) > jm_X_0((jx(jgetf_gdObject(l_b)) or_break jbody)))))) && jt(jb(jm_Y_0((jx(jgetf_gdObject(l_a)) or_break jbody)) < jm_Y2_0((jx(jgetf_gdObject(l_b)) or_break jbody)))))) && jt(jb(jm_Y2_0((jx(jgetf_gdObject(l_a)) or_break jbody)) > jm_Y_0((jx(jgetf_gdObject(l_b)) or_break jbody))))), jfm); }
    }
    return 0;
}
Frame__m_collides_2 :: proc(this: i64, p_first: i64, p_second: i64) -> i64 {
    l_first: i64 = p_first;
    l_second: i64 = p_second;
    jfm := jr_enter();
    jbody: {
            if jr_tv(jt(jnot((jx(jm_containsKey_1(Frame__uget_arguments(this), l_first)) or_break jbody))), jfm) {
                { return 0; }
            }
            l_a: i64 = jr_own(jm_target_1(this, l_first)); defer jr_ldrop(&l_a);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                jiterable_23 := jr_own((jx(jm_layers_1(this, l_second)) or_break jbody)); defer jr_ldrop(&jiterable_23); jr_tpop(jfm);
                jiterator_23 := jr_own(jm_iterator_0(jiterable_23)); defer jr_ldrop(&jiterator_23); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_23), jfm) != 0 {
                    l_b: i64 = jr_own(jm_next_0(jiterator_23)); defer jr_ldrop(&l_b); jr_tpop(jfm);
                    if jexc != 0 { break; }
                if jr_tv(jt((jx(jm_overlap_2(this, l_a, l_b)) or_break jbody)), jfm) {
                    { return 1; }
                }
                }
            }
            if jexc != 0 { return 0; }
            { return 0; }
    }
    return 0;
}
Frame__m_separate_2 :: proc(this: i64, p_a: i64, p_b: i64) -> i64 {
    l_a: i64 = p_a;
    l_b: i64 = p_b;
    jfm := jr_enter();
    jbody: {
            if jr_tv(jt(jnot((jx(jm_overlap_2(this, l_a, l_b)) or_break jbody))), jfm) {
                { return 0; }
            }
            l_left: i64 = ji(jm_X_0((jx(jgetf_gdObject(l_b)) or_break jbody)) - jm_X2_0((jx(jgetf_gdObject(l_a)) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_right: i64 = ji(jm_X2_0((jx(jgetf_gdObject(l_b)) or_break jbody)) - jm_X_0((jx(jgetf_gdObject(l_a)) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_top: i64 = ji(jm_Y_0((jx(jgetf_gdObject(l_b)) or_break jbody)) - jm_Y2_0((jx(jgetf_gdObject(l_a)) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_bottom: i64 = ji(jm_Y2_0((jx(jgetf_gdObject(l_b)) or_break jbody)) - jm_Y_0((jx(jgetf_gdObject(l_a)) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_dx: i64 = (l_left if jt(jb(jr_iabs(l_left) < jr_iabs(l_right))) else l_right);
            jr_tpop(jfm);
            l_dy: i64 = (l_top if jt(jb(jr_iabs(l_top) < jr_iabs(l_bottom))) else l_bottom);
            jr_tpop(jfm);
            l_horizontal: i64 = jb(jr_iabs(l_dx) < jr_iabs(l_dy));
            jr_tpop(jfm);
            jm_setPosition_3(l_a, ji(jm_X_0((jx(jgetf_gdObject(l_a)) or_break jbody)) + ((l_dx if jt(l_horizontal) else 0))), ji((jx(jm_Y_0((jx(jgetf_gdObject(l_a)) or_break jbody))) or_break jbody) + ((0 if jt(l_horizontal) else l_dy))), (jx(jm_getZP_0(l_a)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_updateGDObject_1(l_a, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
    }
    return 0;
}
Frame__m_target_1 :: proc(this: i64, p_name: i64) -> i64 {
    l_name: i64 = p_name;
    jfm := jr_enter();
            l_value: i64 = jr_own(jm_get_1(Frame__uget_arguments(this), l_name)); defer jr_ldrop(&l_value);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jb(jisa(jclass(l_value), jcid_GDGameLayer))))), jfm) {
                jthrow(IllegalArgumentException__new_1(jr_concat(jr_str("Missing object "), l_name)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            { return jr_ret(l_value, jfm); }
    return 0;
}
Frame__m_propertyPath_2 :: proc(this: i64, p_behavior: i64, p_property: i64) -> i64 {
    l_behavior: i64 = p_behavior;
    l_property: i64 = p_property;
    jfm := jr_enter();
            { return jr_ret(jr_concat(jr_concat(jr_concat(jr_str("__behavior."), l_behavior), jr_str(".")), l_property), jfm); }
    return 0;
}
Frame__m_defaultValue_3 :: proc(this: i64, p_key: i64, p_type: i64, p_value: i64) -> i64 {
    l_key: i64 = p_key;
    l_type: i64 = p_type;
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
            l_path: i64 = jr_own(jm_propertyPath_2(this, (jx(jr_strOf((jx(jm_get_1(Frame__uget_arguments(this), jr_str("Behavior"))) or_break jbody))) or_break jbody), l_key)); defer jr_ldrop(&l_path);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_owner: i64 = jr_own(jm_target_1(this, jr_str("Object"))); defer jr_ldrop(&l_owner);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jm_has_2(Frame__uget_variables(this), (jx(jgetf_gdObject(l_owner)) or_break jbody), l_path)) or_break jbody))), jfm) {
                l_initial: i64 = 0; defer jr_ldrop(&l_initial);
                if jr_tv(jt((jx(jm_equals_1(l_type, jr_str("Number"))) or_break jbody)), jfm) {
                    jr_lset(&l_initial, Double__s_valueOf_1((jd(0.0) if jt((jx(jm_isEmpty_0(l_value)) or_break jbody)) else Double__s_parseDouble_1((jx(String__m_replaceChar_2(l_value, 44, 46)) or_break jbody)))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else if jr_tv(jt((jx(jm_equals_1(l_type, jr_str("Boolean"))) or_break jbody)), jfm) {
                    jr_lset(&l_initial, Boolean__s_valueOf_1(l_value));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jr_lset(&l_initial, l_value);
                    jr_tpop(jfm);
                }
                jm_set_3(Frame__uget_variables(this), (jx(jgetf_gdObject(l_owner)) or_break jbody), l_path, l_initial);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
    }
    return 0;
}
Frame__m_fieldPath_1 :: proc(this: i64, p_key: i64) -> i64 {
    l_key: i64 = p_key;
    jfm := jr_enter();
    jbody: {
            { return jr_ret(jm_propertyPath_2(this, (jx(jr_strOf((jx(jm_get_1(Frame__uget_arguments(this), jr_str("Behavior"))) or_break jbody))) or_break jbody), l_key), jfm); }
    }
    return 0;
}
Frame__m_hasBehaviorField_1 :: proc(this: i64, p_key: i64) -> i64 {
    l_key: i64 = p_key;
    jfm := jr_enter();
    jbody: {
            { return jr_tv(jb(jt(jb(jt((jx(jm_containsKey_1(Frame__uget_arguments(this), jr_str("Behavior"))) or_break jbody)) && jt(jb(jisa(jclass((jx(jm_get_1(Frame__uget_arguments(this), jr_str("Object"))) or_break jbody)), jcid_GDGameLayer))))) && jt(jm_has_2(Frame__uget_variables(this), (jx(jgetf_gdObject(jm_target_1(this, jr_str("Object")))) or_break jbody), (jx(jm_fieldPath_1(this, l_key)) or_break jbody)))), jfm); }
    }
    return 0;
}
Frame__m_behaviorField_1 :: proc(this: i64, p_key: i64) -> i64 {
    l_key: i64 = p_key;
    jfm := jr_enter();
    jbody: {
            { return jr_ret(jm_get_2(Frame__uget_variables(this), (jx(jgetf_gdObject(jm_target_1(this, jr_str("Object")))) or_break jbody), (jx(jm_fieldPath_1(this, l_key)) or_break jbody)), jfm); }
    }
    return 0;
}
Frame__m_text_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
            l_expression: i64 = jr_own(jm_trim_0(l_value)); defer jr_ldrop(&l_expression);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jnot((jx(jm_containsKey_1(Frame__uget_arguments(this), l_expression)) or_break jbody))) && jt((jx(jm_hasBehaviorField_1(this, l_expression)) or_break jbody)))), jfm) {
                l_field: i64 = jr_own(jm_behaviorField_1(this, l_expression)); defer jr_ldrop(&l_field);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jisa(jclass(l_field), jcid_String))), jfm) {
                    { return jr_ret(l_field, jfm); }
                }
            }
            l_dot: i64 = String__m_indexOfChar_1(l_expression, 46);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_separator: i64 = jm_indexOf_1(l_expression, jr_str("::"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(l_dot > 0)) && jt(jb(l_separator > l_dot)))) && jt((jx(jm_endsWith_1(l_expression, jr_str("()"))) or_break jbody)))) && jt(jb((jx(String__m_indexOfChar_1(l_expression, 40)) or_break jbody) == ji((jx(jm_length_0(l_expression)) or_break jbody) - 2))))) && jt(jb(jisa(jclass((jx(jm_get_1(Frame__uget_arguments(this), (jx(jm_substring_2(l_expression, 0, l_dot)) or_break jbody))) or_break jbody)), jcid_GDGameLayer))))) && jt(jb((jx(String__m_indexOfChar_1(l_expression, 32)) or_break jbody) < 0)))) && jt(jb((jx(String__m_indexOfChar_1(l_expression, 43)) or_break jbody) < 0)))), jfm) {
                { return jr_ret(jr_strOf((jx(jm_property_1(this, (jx(jm_replace_2(l_expression, jr_str("::this.gdUtil."), jr_str("::"))) or_break jbody))) or_break jbody)), jfm); }
            }
            { return jr_ret(GDInstructionOperands__m_text_1(this, l_value), jfm); }
    }
    return 0;
}
Frame__m_property_1 :: proc(this: i64, p_expression: i64) -> i64 {
    l_expression: i64 = p_expression;
    jfm := jr_enter();
    jbody: {
            l_dot: i64 = String__m_indexOfChar_1(l_expression, 46);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_marker: i64 = jm_indexOf_1(l_expression, jr_str("::"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_name: i64 = jr_own(jm_substring_2(l_expression, ji(l_dot + 1), l_marker)); defer jr_ldrop(&l_name);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_behavior: i64 = jr_own(jr_strOf((jx(jm_getOrDefault_2(Frame__uget_arguments(this), l_name, l_name)) or_break jbody))); defer jr_ldrop(&l_behavior);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_owner: i64 = jr_own(jm_target_1(this, (jx(jm_substring_2(l_expression, 0, l_dot)) or_break jbody))); defer jr_ldrop(&l_owner);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_member: i64 = jr_own(jm_substring_2(l_expression, ji(l_marker + 2), ji((jx(jm_length_0(l_expression)) or_break jbody) - 2))); defer jr_ldrop(&l_member);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("PlayingCard"), l_behavior)) or_break jbody)) || jt((jb(jt((jx(jm_equals_1(jr_str("Behavior"), l_name)) or_break jbody)) && jt((jx(jm_equals_1(jr_str("PlayingCard"), Frame__uget_behaviorType(this))) or_break jbody))))))), jfm) {
                if jr_tv(jt(jb(jt(jb(jt((jx(jm_equals_1(jr_str("Value"), l_member)) or_break jbody)) || jt((jx(jm_equals_1(jr_str("SuiteId"), l_member)) or_break jbody)))) || jt((jx(jm_equals_1(jr_str("Id"), l_member)) or_break jbody)))), jfm) {
                    { return jr_ret(Double__s_valueOf_1(GDInstructionOperands__s_cardNumber_2((jx(jm_cardId_2(this, l_owner, l_behavior)) or_break jbody), l_member)), jfm); }
                }
            }
            if jr_tv(jt((jx(jm_equals_1(l_member, jr_str("MaxSpeed"))) or_break jbody)), jfm) {
                { return jr_ret(Double__s_valueOf_1(jm_maximumSpeed_1((jx(jgetf_platforms(Frame__uget_state(this))) or_break jbody), l_owner)), jfm); }
            }
            if jr_tv(jt((jx(jm_startsWith_1(l_member, jr_str("Property"))) or_break jbody)), jfm) {
                { return jr_ret(jm_get_2(Frame__uget_variables(this), (jx(jgetf_gdObject(l_owner)) or_break jbody), (jx(jm_propertyPath_2(this, l_behavior, (jx(jm_substring_1(l_member, 8)) or_break jbody))) or_break jbody)), jfm); }
            }
            l_type: i64 = jr_own((Frame__uget_behaviorType(this) if jt(jb(jt((jx(jm_equals_1(jr_str("Behavior"), l_name)) or_break jbody)) && jt(jnot(jm_isEmpty_0(Frame__uget_behaviorType(this)))))) else l_behavior)); defer jr_ldrop(&l_type);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_node: i64 = jr_own(jm_extensionNode_2(Frame__uget_game(this), jr_concat(jr_concat(jr_concat(jr_concat(jr_concat(Frame__uget_extension(this), jr_str("__")), l_type), jr_str("__")), l_member), jr_str("GDNode")), Frame__uget_registry(this))); defer jr_ldrop(&l_node);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_processExtensionParams_4(l_node, jr_arrayOfR([]i64{this, l_owner, l_behavior}), jr_newArray(3), jr_newArray(3), jr_newArray(3));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_ret(jm_getReturnValue_0(l_node), jfm); }
    }
    return 0;
}
Frame__m_number_1 :: proc(this: i64, p_source: i64) -> i64 {
    l_source: i64 = p_source;
    jfm := jr_enter();
    jbody: {
            l_expression: i64 = jr_own(jm_replace_2((jx(jm_replace_2((jx(jm_trim_0(l_source)) or_break jbody), jr_str("::this.gdUtil."), jr_str("::"))) or_break jbody), jr_str("this.gdUtil."), jr_str(""))); defer jr_ldrop(&l_expression);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_startsWith_1(l_expression, jr_str("PlayingCard::"))) or_break jbody)), jfm) {
                { return jr_tv(GDInstructionOperands__m_number_1(this, l_expression), jfm); }
            }
            if jr_tv(jt(jb(jt((jx(jm_hasBehaviorField_1(this, l_expression)) or_break jbody)) && jt(jb(jisa(jclass((jx(jm_behaviorField_1(this, l_expression)) or_break jbody)), jcid_Number))))), jfm) {
                { return jr_tv(jm_doubleValue_0(((jx(jm_behaviorField_1(this, l_expression)) or_break jbody))), jfm); }
            }
            if jr_tv(jt((jx(jm_startsWith_1(l_expression, jr_str("Inventories["))) or_break jbody)), jfm) {
                { return jr_tv(GDInstructionOperands__m_number_1(this, (jx(jm_structurePath_1(this, l_expression)) or_break jbody)), jfm); }
            }
            if jr_tv(jt(jb(jt((jx(jm_startsWith_1(l_expression, jr_str("round("))) or_break jbody)) && jt((jx(jm_endsWith_1(l_expression, jr_str(")"))) or_break jbody)))), jfm) {
                { return jr_tv(jl2d(Math__s_round_1(jm_number_1(this, (jx(jm_substring_2(l_expression, 6, ji((jx(jm_length_0(l_expression)) or_break jbody) - 1))) or_break jbody)))), jfm); }
            }
            if jr_tv(jt(jb(jt((jx(jm_startsWith_1(l_expression, jr_str("RandomFloatInRange("))) or_break jbody)) && jt((jx(jm_endsWith_1(l_expression, jr_str(")"))) or_break jbody)))), jfm) {
                l_args: i64 = jr_own(jm_substring_2(l_expression, 19, ji((jx(jm_length_0(l_expression)) or_break jbody) - 1))); defer jr_ldrop(&l_args);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_split: i64 = GDInstructionOperands__s_operator_2(l_args, jr_str(","));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv(jm_RandomFloatInRange_2(Frame__uget_util(this), (jx(jm_number_1(this, (jx(jm_substring_2(l_args, 0, l_split)) or_break jbody))) or_break jbody), (jx(jm_number_1(this, (jx(jm_substring_1(l_args, ji(l_split + 1))) or_break jbody))) or_break jbody)), jfm); }
            }
            if jr_tv(jt(jb(jt((jx(jm_startsWith_1(l_expression, jr_str("max("))) or_break jbody)) && jt((jx(jm_endsWith_1(l_expression, jr_str(")"))) or_break jbody)))), jfm) {
                l_args: i64 = jr_own(jm_substring_2(l_expression, 4, ji((jx(jm_length_0(l_expression)) or_break jbody) - 1))); defer jr_ldrop(&l_args);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_split: i64 = GDInstructionOperands__s_operator_2(l_args, jr_str(","));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv(jr_dmax((jx(jm_number_1(this, (jx(jm_substring_2(l_args, 0, l_split)) or_break jbody))) or_break jbody), jm_number_1(this, (jx(jm_substring_1(l_args, ji(l_split + 1))) or_break jbody))), jfm); }
            }
            l_dot: i64 = String__m_indexOfChar_1(l_expression, 46);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(l_dot > 0)) && jt(jb((jx(jm_indexOf_1(l_expression, jr_str("::"))) or_break jbody) > l_dot)))) && jt(jb(jisa(jclass((jx(jm_get_1(Frame__uget_arguments(this), (jx(jm_substring_2(l_expression, 0, l_dot)) or_break jbody))) or_break jbody)), jcid_GDGameLayer))))) && jt((jx(jm_endsWith_1(l_expression, jr_str("()"))) or_break jbody)))) && jt(jb((jx(String__m_indexOfChar_1(l_expression, 40)) or_break jbody) == ji((jx(jm_length_0(l_expression)) or_break jbody) - 2))))) && jt(jb((jx(String__m_indexOfChar_1(l_expression, 42)) or_break jbody) < 0)))) && jt(jb((jx(String__m_indexOfChar_1(l_expression, 47)) or_break jbody) < 0)))) && jt(jb((jx(String__m_indexOfChar_1(l_expression, 43)) or_break jbody) < 0)))) && jt(jb((jx(String__m_indexOfChar_1(l_expression, 45)) or_break jbody) < 0)))), jfm) {
                { return jr_tv(jm_doubleValue_0(((jx(jm_property_1(this, l_expression)) or_break jbody))), jfm); }
            }
            { return jr_tv(GDInstructionOperands__m_number_1(this, l_expression), jfm); }
    }
    return 0;
}
Frame__m_paintColor_3 :: proc(this: i64, p_drawing: i64, p_color: i64, p_alpha: i64) -> i64 {
    l_drawing: i64 = p_drawing;
    l_color: i64 = p_color;
    l_alpha: i64 = p_alpha;
    jfm := jr_enter();
    jbody: {
            l_first: i64 = String__m_indexOfChar_1(l_color, 59);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_last: i64 = String__m_lastIndexOfChar_1(l_color, 59);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_rgb: i64 = ji(ji(ji((jx(Integer__s_parseInt_1((jx(jm_substring_2(l_color, 0, l_first)) or_break jbody))) or_break jbody) * 65536) + ji((jx(Integer__s_parseInt_1((jx(jm_substring_2(l_color, ji(l_first + 1), l_last)) or_break jbody))) or_break jbody) * 256)) + Integer__s_parseInt_1((jx(jm_substring_1(l_color, ji(l_last + 1))) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_addFillColor_1(l_drawing, (jx(jm_createInstanceA_2((jx(BasicColorFactory__s_getInstance_0()) or_break jbody), jishl(l_alpha, 24), l_rgb)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
    }
    return 0;
}
Frame__m_draw_2 :: proc(this: i64, p_kind: i64, p_args: i64) -> i64 {
    l_kind: i64 = p_kind;
    l_args: i64 = p_args;
    jfm := jr_enter();
    jbody: {
            l_drawing: i64 = jr_own(jgetf_primitiveDrawing(jm_target_1(this, (jx(jr_aget(l_args, 0)) or_break jbody)))); defer jr_ldrop(&l_drawing);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsw_24: {
                jswitch_24 := jr_own(l_kind); defer jr_ldrop(&jswitch_24); jr_tpop(jfm);
                l_x: i64 = 0;
                        l_y: i64 = 0;
                        l_right: i64 = 0;
                        l_bottom: i64 = 0;
                        l_border: i64 = 0;
                        l_cx: i64 = 0;
                        l_cy: i64 = 0;
                        l_radius: i64 = 0;
                        if jr_seq(jswitch_24, jr_str("FillOpacity")) {
                    Frame__uset_opacity(this, jr_d2i((jx(jm_number_1(this, (jx(jr_aget(l_args, 2)) or_break jbody))) or_break jbody)));
                    jr_tpop(jfm);
                    { return 0; }
                } else if jr_seq(jswitch_24, jr_str("OutlineOpacity")) {
                    Frame__uset_outlineOpacity(this, jr_d2i((jx(jm_number_1(this, (jx(jr_aget(l_args, 2)) or_break jbody))) or_break jbody)));
                    jr_tpop(jfm);
                    { return 0; }
                } else if jr_seq(jswitch_24, jr_str("OutlineSize")) {
                    Frame__uset_outlineWidth(this, jr_d2i((jx(jm_number_1(this, (jx(jr_aget(l_args, 2)) or_break jbody))) or_break jbody)));
                    jr_tpop(jfm);
                    { return 0; }
                } else if jr_seq(jswitch_24, jr_str("FillColor")) {
                    Frame__uset_fillColor(this, (jx(jm_color_1(this, (jx(jr_aget(l_args, 1)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    { return 0; }
                } else if jr_seq(jswitch_24, jr_str("OutlineColor")) {
                    Frame__uset_outlineColor(this, (jx(jm_color_1(this, (jx(jr_aget(l_args, 1)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    { return 0; }
                } else if jr_seq(jswitch_24, jr_str("Rectangle")) {
                    l_x = jr_d2i(jm_number_1(this, (jx(jr_aget(l_args, 1)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_y = jr_d2i(jm_number_1(this, (jx(jr_aget(l_args, 2)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_right = jr_d2i(jm_number_1(this, (jx(jr_aget(l_args, 3)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_bottom = jr_d2i(jm_number_1(this, (jx(jr_aget(l_args, 4)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_border = Frame__uget_outlineWidth(this);
                    jr_tpop(jfm);
                    if jr_tv(jt(jb(l_border > 0)), jfm) {
                        jm_paintColor_3(this, l_drawing, Frame__uget_outlineColor(this), Frame__uget_outlineOpacity(this));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_addFillRectangle_4(l_drawing, l_x, l_y, l_right, l_bottom);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    jm_paintColor_3(this, l_drawing, Frame__uget_fillColor(this), Frame__uget_opacity(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_addFillRectangle_4(l_drawing, ji(l_x + l_border), ji(l_y + l_border), ji(l_right - l_border), ji(l_bottom - l_border));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_24, jr_str("Circle")) {
                    l_cx = jr_d2i(jm_number_1(this, (jx(jr_aget(l_args, 1)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_cy = jr_d2i(jm_number_1(this, (jx(jr_aget(l_args, 2)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_radius = jr_d2i(jm_number_1(this, (jx(jr_aget(l_args, 3)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_paintColor_3(this, l_drawing, Frame__uget_fillColor(this), Frame__uget_opacity(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if true {
                        l_row: i64 = ji(0 - l_radius); jr_tpop(jfm);
                        jfirst_25 := true;
                        for {
                            if !jfirst_25 {
                                l_row = ji(l_row + 1); jr_tpop(jfm);
                            }
                            jfirst_25 = false;
                            if !jr_tv(jt(jb(l_row <= l_radius)), jfm) { break; }
                        l_chord: i64 = jr_d2i(Math__s_sqrt_1(jd(jf(jd(jf(jl2d(l_radius)) * jf(jl2d(l_radius)))) - jf(jd(jf(jl2d(l_row)) * jf(jl2d(l_row)))))));
                        jr_tpop(jfm);
                        jm_addFillRectangle_4(l_drawing, ji(l_cx - l_chord), ji(l_cy + l_row), ji(ji(l_cx + l_chord) + 1), ji(ji(l_cy + l_row) + 1));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        }
                    }
                    { return 0; }
                } else {
                    jthrow(UnsupportedOperationException__new_1(jr_concat(jr_str("Primitive drawing "), l_kind)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            }
    }
    return 0;
}
Frame__m_color_1 :: proc(this: i64, p_arg: i64) -> i64 {
    l_arg: i64 = p_arg;
    jfm := jr_enter();
    jbody: {
            { return jr_ret((jr_strOf((jx(jm_property_1(this, (jx(jm_replace_2(l_arg, jr_str("::this.gdUtil."), jr_str("::"))) or_break jbody))) or_break jbody)) if jt((jx(jm_contains_1(l_arg, jr_str("::"))) or_break jbody)) else jm_text_1(this, l_arg)), jfm); }
    }
    return 0;
}
Frame__m_action_3 :: proc(this: i64, p_type: i64, p_inverted: i64, p_parameters: i64) -> i64 {
    l_type: i64 = p_type;
    l_inverted: i64 = p_inverted;
    l_parameters: i64 = jr_own(p_parameters); defer jr_ldrop(&l_parameters);
    jfm := jr_enter();
    jbody: {
            if jr_tv(jt(Frame__uget_receiverDeleted(this)), jfm) {
                { return 0; }
            }
            jsw_26: {
                jswitch_26 := jr_own(l_type); defer jr_ldrop(&jswitch_26); jr_tpop(jfm);
                l_outline: i64 = 0; defer jr_ldrop(&l_outline);
                        l_shadow: i64 = 0; defer jr_ldrop(&l_shadow);
                        l_label: i64 = 0; defer jr_ldrop(&l_label);
                        l_content: i64 = 0; defer jr_ldrop(&l_content);
                        l_eventAction: i64 = 0; defer jr_ldrop(&l_eventAction);
                        l_actionArgs: i64 = 0; defer jr_ldrop(&l_actionArgs);
                        l_action: i64 = 0; defer jr_ldrop(&l_action);
                        l_turning: i64 = 0; defer jr_ldrop(&l_turning);
                        l_difference: i64 = 0;
                        l_speedLimit: i64 = 0;
                        l_maxTurn: i64 = 0;
                        l_rotated: i64 = 0; defer jr_ldrop(&l_rotated);
                        l_aimed: i64 = 0; defer jr_ldrop(&l_aimed);
                        l_dx: i64 = 0;
                        l_dy: i64 = 0;
                        l_direction: i64 = 0;
                        l_operation: i64 = 0; defer jr_ldrop(&l_operation);
                        l_copyOut: i64 = 0;
                        l_operands: i64 = 0; defer jr_ldrop(&l_operands);
                        l_instruction: i64 = 0; defer jr_ldrop(&l_instruction);
                        l_effect: i64 = 0; defer jr_ldrop(&l_effect);
                        l_name: i64 = 0; defer jr_ldrop(&l_name);
                        l_created: i64 = 0; defer jr_ldrop(&l_created);
                        l_target: i64 = 0; defer jr_ldrop(&l_target);
                        l_size: i64 = 0;
                        l_ownerLayer: i64 = 0; defer jr_ldrop(&l_ownerLayer);
                        l_fieldName: i64 = 0; defer jr_ldrop(&l_fieldName);
                        l_prefix: i64 = 0; defer jr_ldrop(&l_prefix);
                        if jr_seq(jswitch_26, jr_str("PlayingCard::PlayingCard::SetCardId")) {
                    jm_setCardId_3(this, jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)), jr_strOf((jx(jm_getOrDefault_2(Frame__uget_arguments(this), jr_aget(l_parameters, 1), (jx(jr_aget(l_parameters, 1)) or_break jbody))) or_break jbody)), (jx(jm_number_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("Tween::TweenBehavior::AddObjectWidthTween2")) || jr_seq(jswitch_26, jr_str("Tween::TweenBehavior::AddObjectHeightTween2")) {
                    jm_startSize_8(jgetf_tweens(Frame__uget_state(this)), jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)), (jx(jm_text_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody), jm_endsWith_1(l_type, jr_str("WidthTween2")), jm_number_1(this, (jx(jr_aget(l_parameters, 3)) or_break jbody)), (jx(jm_text_1(this, (jx(jr_aget(l_parameters, 4)) or_break jbody))) or_break jbody), jm_sceneTime_0(Frame__uget_state(this)), jr_d2l((jd(jf(jd(1000.0)) * jf(jm_number_1(this, (jx(jr_aget(l_parameters, 5)) or_break jbody)))))), (jx(jm_truth_1(this, (jx(jr_aget(l_parameters, 6)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("TextObject::ChangeColor")) {
                    jsetf_color(jm_textStyle_0((jx(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody)), (jx(GDRichText__s_rgb_1((jx(jm_text_1(this, (jx(jr_aget(l_parameters, 1)) or_break jbody))) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("TextObject::ShowShadow")) {
                    jsetf_shadow(jm_textStyle_0((jx(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody)), jb(jt((jx(jm_equals_1(jr_str("yes"), (jx(jr_aget(l_parameters, 1)) or_break jbody))) or_break jbody)) || jt((jx(Boolean__s_parseBoolean_1((jx(jr_aget(l_parameters, 1)) or_break jbody))) or_break jbody))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("TextObject::SetOutline")) {
                    jr_lset(&l_outline, jm_textStyle_0((jx(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jsetf_outline(l_outline, (jx(GDRichText__s_rgb_1((jx(jm_text_1(this, (jx(jr_aget(l_parameters, 1)) or_break jbody))) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jsetf_outlineWidth(l_outline, jr_d2i((jx(jm_number_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("TextObject::SetShadow")) {
                    jr_lset(&l_shadow, jm_textStyle_0((jx(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jsetf_shadowColor(l_shadow, (jx(GDRichText__s_rgb_1((jx(jm_text_1(this, (jx(jr_aget(l_parameters, 1)) or_break jbody))) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jsetf_distance(l_shadow, jr_d2i((jx(jm_number_1(this, (jx(jr_aget(l_parameters, 3)) or_break jbody))) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jsetf_direction(l_shadow, (jx(jm_number_1(this, (jx(jr_aget(l_parameters, 4)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("TextObject::Text::SetFontSize")) {
                    jsetf_size(jm_textStyle_0((jx(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody)), jr_lmax(1, jr_d2i((jx(jm_number_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("TextObject::String")) {
                    jr_lset(&l_label, jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_lset(&l_content, jm_text_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_setText_b_1(l_label, (jr_concat((jx(jm_Text_0(l_label)) or_break jbody), l_content) if jt((jx(jm_equals_1(jr_str("+"), (jx(jr_aget(l_parameters, 1)) or_break jbody))) or_break jbody)) else l_content));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("TiledSpriteObject::Opacity")) || jr_seq(jswitch_26, jr_str("SetX")) || jr_seq(jswitch_26, jr_str("SetY")) {
                    jr_lset(&l_eventAction, (jr_str("MettreX") if jt((jx(jm_equals_1(l_type, jr_str("SetX"))) or_break jbody)) else (jr_str("MettreY") if jt((jx(jm_equals_1(l_type, jr_str("SetY"))) or_break jbody)) else (jr_str("Opacity") if jt(jm_equals_1(l_type, jr_str("TiledSpriteObject::Opacity"))) else l_type))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_lset(&l_actionArgs, Arrays__s_copyOf_2(l_parameters, (jx(jr_alen(l_parameters)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(jt((jx(jm_equals_1(l_type, jr_str("SetX"))) or_break jbody)) || jt((jx(jm_equals_1(l_type, jr_str("SetY"))) or_break jbody)))), jfm) {
                        jr_aset(l_actionArgs, 2, (jx(jr_strOfDouble((jx(jm_number_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody))) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    jr_lset(&l_action, GDInstruction__new_6(Frame__uget_scene(this), Frame__uget_game(this), jr_newArrayR(0), l_eventAction, 0, l_actionArgs));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_putAll_1((jx(jgetf_arguments(l_action)) or_break jbody), Frame__uget_arguments(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_execute_0(l_action);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("RotateTowardAngle")) {
                    jr_lset(&l_turning, jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_difference = Math__s_IEEEremainder_2(jd(jf(jm_number_1(this, (jx(jr_aget(l_parameters, 1)) or_break jbody))) - jf(jl2d(jm_Angle_0((jx(jgetf_gdObject(l_turning)) or_break jbody))))), jd(360.0));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_speedLimit = jr_dabs(jm_number_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_maxTurn = (jd(180.0) if jt(jb(jf(l_speedLimit) == jf(jd(0.0)))) else jd(jf(l_speedLimit) * jf(jm_TimeDelta_0(Frame__uget_util(this)))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_rotate_2((jx(jgetf_eventForces(Frame__uget_state(this))) or_break jbody), l_turning, jr_dmax(jd(-jf(l_maxTurn)), jr_dmin(l_maxTurn, l_difference)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("SetAngle")) {
                    jr_lset(&l_rotated, jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_setAngle_2(jgetf_gdObject(l_rotated), jr_i16(Math__s_round_1((jx(jm_number_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody))), l_rotated);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("AddForceTowardPosition")) || jr_seq(jswitch_26, jr_str("RotateTowardPosition")) {
                    jr_lset(&l_aimed, jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_dx = jd(jf(jm_number_1(this, (jx(jr_aget(l_parameters, 1)) or_break jbody))) - jf(jl2d(jm_CenterX_0((jx(jgetf_gdObject(l_aimed)) or_break jbody)))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_dy = jd(jf(jm_number_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) - jf(jl2d(jm_CenterY_0((jx(jgetf_gdObject(l_aimed)) or_break jbody)))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(jt(jb(jf(l_dx) == jf(jd(0.0)))) && jt(jb(jf(l_dy) == jf(jd(0.0)))))), jfm) {
                        { return 0; }
                    }
                    l_direction = Math__s_toDegrees_1(Math__s_atan2_2(l_dy, l_dx));
                    jr_tpop(jfm);
                    if jr_tv(jt((jx(jm_equals_1(jr_str("AddForceTowardPosition"), l_type)) or_break jbody)), jfm) {
                        jm_add_3(jgetf_eventForces(Frame__uget_state(this)), l_aimed, l_direction, (jx(jm_number_1(this, (jx(jr_aget(l_parameters, 3)) or_break jbody))) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    } else {
                        l_current: i64 = jl2d(jm_Angle_0((jx(jgetf_gdObject(l_aimed)) or_break jbody)));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_speed: i64 = jr_dabs(jm_number_1(this, (jx(jr_aget(l_parameters, 3)) or_break jbody)));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_limit: i64 = (jd(180.0) if jt(jb(jf(l_speed) == jf(jd(0.0)))) else jd(jf(l_speed) * jf(jm_TimeDelta_0(Frame__uget_util(this)))));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_turn: i64 = Math__s_IEEEremainder_2(jd(jf(l_direction) - jf(l_current)), jd(360.0));
                        jr_tpop(jfm);
                        jm_setAngle_2((jx(jgetf_gdObject(l_aimed)) or_break jbody), jr_i16(Math__s_round_1(jd(jf(l_current) + jf(jr_dmax(jd(-jf(l_limit)), jr_dmin(l_limit, l_turn)))))), l_aimed);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("AddForceAL")) {
                    jm_add_3(jgetf_eventForces(Frame__uget_state(this)), jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)), jm_number_1(this, (jx(jr_aget(l_parameters, 1)) or_break jbody)), (jx(jm_number_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("ClearForces")) || jr_seq(jswitch_26, jr_str("Arreter")) {
                    jm_stop_1(jgetf_eventForces(Frame__uget_state(this)), (jx(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("SetNumberVariable")) {
                    if jr_tv(jt((jx(jm_hasBehaviorField_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody)), jfm) {
                        jm_assign_4(this, jgetf_gdObject(jm_target_1(this, jr_str("Object"))), jm_fieldPath_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)), jr_aget(l_parameters, 1), (jx(jr_aget(l_parameters, 2)) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { return 0; }
                    }
                    jm_assign_3(this, jr_aget(l_parameters, 0), jr_aget(l_parameters, 1), (jx(jr_aget(l_parameters, 2)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("SetBooleanVariable")) {
                    if jr_tv(jt((jx(jm_hasBehaviorField_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody)), jfm) {
                        jm_set_3(Frame__uget_variables(this), jgetf_gdObject(jm_target_1(this, jr_str("Object"))), jm_fieldPath_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)), (jx(Boolean__s_valueOf_1(jm_truth_1(this, (jx(jr_aget(l_parameters, 1)) or_break jbody)))) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { return 0; }
                    }
                    { break jsw_26; }
                } else if jr_seq(jswitch_26, jr_str("SetStringVariable")) {
                    if jr_tv(jt(jb(jt(jnot((jx(jm_hasBehaviorField_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody))) && jt((jx(jm_equals_1(jr_str("="), (jx(jr_aget(l_parameters, 1)) or_break jbody))) or_break jbody)))), jfm) {
                        jm_set_3(Frame__uget_variables(this), Frame__uget_scene(this), jm_indexedPath_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)), (jx(jm_text_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { return 0; }
                    }
                    if jr_tv(jt((jx(jm_hasBehaviorField_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody)), jfm) {
                        l_prefix: i64 = jr_own((jr_strOf((jx(jm_behaviorField_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody)) if jt(jm_equals_1(jr_str("+"), (jx(jr_aget(l_parameters, 1)) or_break jbody))) else jr_str(""))); defer jr_ldrop(&l_prefix);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_set_3(Frame__uget_variables(this), jgetf_gdObject(jm_target_1(this, jr_str("Object"))), jm_fieldPath_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)), jr_concat(l_prefix, (jx(jm_text_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody)));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { return 0; }
                    }
                    { break jsw_26; }
                } else if jr_seq(jswitch_26, jr_str("PlaySound")) {
                    jm_playExtensionSound_1(Frame__uget_game(this), (jx(jr_aget(l_parameters, 1)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("SceneVariablePushNumber")) || jr_seq(jswitch_26, jr_str("SceneVariableRemoveAt")) || jr_seq(jswitch_26, jr_str("GlobalVariableRemoveAt")) || jr_seq(jswitch_26, jr_str("GlobalVariablePushString")) || jr_seq(jswitch_26, jr_str("PushStringToObjectVariable")) || jr_seq(jswitch_26, jr_str("CopyVariableToArgument")) || jr_seq(jswitch_26, jr_str("CopyVariableToArgument2")) || jr_seq(jswitch_26, jr_str("CopyArgumentToVariable")) || jr_seq(jswitch_26, jr_str("CopyArgumentToVariable2")) || jr_seq(jswitch_26, jr_str("SetZOrder")) || jr_seq(jswitch_26, jr_str("VariableRemoveChild")) {
                    jr_lset(&l_operation, (jr_str("CopyArgumentToVariable2") if jt(jm_equals_1(jr_str("CopyArgumentToVariable"), l_type)) else l_type));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_copyOut = jb(jt((jx(jm_equals_1(l_type, jr_str("CopyVariableToArgument"))) or_break jbody)) || jt(jm_equals_1(l_type, jr_str("CopyVariableToArgument2"))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_lset(&l_operands, (jr_arrayOfR([]i64{jr_aget(l_parameters, 0), jm_indexedPath_1(this, (jx(jr_aget(l_parameters, 1)) or_break jbody))}) if jt(l_copyOut) else l_parameters));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_lset(&l_instruction, GDInstruction__new_6(Frame__uget_scene(this), Frame__uget_game(this), jr_newArrayR(0), l_operation, 0, l_operands));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_putAll_1((jx(jgetf_arguments(l_instruction)) or_break jbody), Frame__uget_arguments(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_execute_0(l_instruction);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("ResetTimer")) {
                    jm_resetTimer_1(Frame__uget_state(this), (jx(jm_text_1(this, (jx(jr_aget(l_parameters, 1)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("RemoveTimer")) {
                    jm_removeTimer_1(Frame__uget_state(this), (jx(jm_text_1(this, (jx(jr_aget(l_parameters, 1)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("ModVarGlobal")) {
                    jm_assign_4(this, Frame__uget_game(this), jm_indexedPath_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)), jr_aget(l_parameters, 1), (jx(jr_aget(l_parameters, 2)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("ModVarGlobalTxt")) {
                    if true {
                        l_path: i64 = jr_own(jm_indexedPath_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))); defer jr_ldrop(&l_path);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_before: i64 = jr_own((jm_toString_0((jx(jm_get_2(Frame__uget_variables(this), Frame__uget_game(this), l_path)) or_break jbody)) if jt(jb(jt((jx(jm_equals_1(jr_str("+"), (jx(jr_aget(l_parameters, 1)) or_break jbody))) or_break jbody)) && jt((jx(jm_has_2(Frame__uget_variables(this), Frame__uget_game(this), l_path)) or_break jbody)))) else jr_str(""))); defer jr_ldrop(&l_before);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_set_3(Frame__uget_variables(this), Frame__uget_game(this), l_path, jr_concat(l_before, (jx(jm_text_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody)));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { return 0; }
                    }
                } else if jr_seq(jswitch_26, jr_str("SetGlobalVariableAsBoolean")) {
                    jm_set_3(Frame__uget_variables(this), Frame__uget_game(this), jm_indexedPath_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)), (jx(Boolean__s_valueOf_1(jm_truth_1(this, (jx(jr_aget(l_parameters, 1)) or_break jbody)))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("ResetObjectTimer")) {
                    jm_resetObjectTimer_2(Frame__uget_state(this), jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)), (jx(jm_text_1(this, (jx(jr_aget(l_parameters, 1)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("RemoveObjectTimer")) {
                    jm_removeObjectTimer_2(Frame__uget_state(this), jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)), (jx(jm_text_1(this, (jx(jr_aget(l_parameters, 1)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("SetReturnBoolean")) {
                    Frame__uset_returned(this, (jx(Boolean__s_valueOf_1(jm_truth_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)))) or_break jbody));
                    jr_tpop(jfm);
                    Frame__uset_hasReturn(this, 1);
                    jr_tpop(jfm);
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("SetReturnString")) {
                    Frame__uset_returned(this, (jx(jm_text_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    Frame__uset_hasReturn(this, 1);
                    jr_tpop(jfm);
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("EnableEffect")) || jr_seq(jswitch_26, jr_str("SetEffectStringParameter")) {
                    jr_lset(&l_effect, GDInstruction__new_6(Frame__uget_scene(this), Frame__uget_game(this), jr_newArrayR(0), l_type, 0, l_parameters));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_putAll_1((jx(jgetf_arguments(l_effect)) or_break jbody), Frame__uget_arguments(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_execute_0(l_effect);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("SetSceneVariableAsBoolean")) {
                    jm_set_3(Frame__uget_variables(this), Frame__uget_scene(this), jm_indexedPath_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)), (jx(Boolean__s_valueOf_1(jm_truth_1(this, (jx(jr_aget(l_parameters, 1)) or_break jbody)))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("Create")) {
                    jr_lset(&l_name, jr_aget(l_parameters, 1));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jnot((jx(jm_containsKey_1(Frame__uget_factories(this), l_name)) or_break jbody))), jfm) {
                        jthrow(IllegalArgumentException__new_1(jr_concat(jr_str("No creation binding for "), l_name)));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    jr_lset(&l_created, jm_create_4(jm_get_1(Frame__uget_factories(this), l_name), Frame__uget_state(this), jr_d2i(jm_number_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))), jr_d2i(jm_number_1(this, (jx(jr_aget(l_parameters, 3)) or_break jbody))), (jx(jm_text_1(this, (jx(jr_aget(l_parameters, 4)) or_break jbody))) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_add_1((jx(jm_layers_1(this, l_name)) or_break jbody), l_created);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_select_2(this, l_name, l_created);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("ChangeWidth")) || jr_seq(jswitch_26, jr_str("ChangeHeight")) {
                    jr_lset(&l_target, jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_size = jr_d2i(jm_number_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jnot((jx(jm_equals_1(jr_str("="), (jx(jr_aget(l_parameters, 1)) or_break jbody))) or_break jbody))), jfm) {
                        jthrow(UnsupportedOperationException__new_1(jr_concat(jr_concat(l_type, jr_str(" ")), (jx(jr_aget(l_parameters, 1)) or_break jbody))));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    jm_updateSize_2((jx(jgetf_gdObject(l_target)) or_break jbody), (l_size if jt((jx(jm_equals_1(l_type, jr_str("ChangeWidth"))) or_break jbody)) else (jx(jgetf_width(jgetf_gdObject(l_target))) or_break jbody)), (l_size if jt((jx(jm_equals_1(l_type, jr_str("ChangeHeight"))) or_break jbody)) else (jx(jgetf_height(jgetf_gdObject(l_target))) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_updateSize_0(l_target);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("Delete")) {
                    if true {
                        jiterable_27 := jr_own((jx(jm_layers_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody)); defer jr_ldrop(&jiterable_27); jr_tpop(jfm);
                        jiterator_27 := jr_own(jm_iterator_0(jiterable_27)); defer jr_ldrop(&jiterator_27); jr_tpop(jfm);
                        for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_27), jfm) != 0 {
                            l_anyType: i64 = jr_own(jm_next_0(jiterator_27)); defer jr_ldrop(&l_anyType); jr_tpop(jfm);
                            if jexc != 0 { break; }
                        if jr_tv(jt(jnot((jx(jm_isDestroyed_0(l_anyType)) or_break jbody))), jfm) {
                            jm_setDestroyed_1(l_anyType, 1);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                        }
                        }
                    }
                    if jexc != 0 { return 0; }
                    jm_clear_0((jx(jm_layers_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("Object"), (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody)) && jt((jx(jm_containsKey_1(Frame__uget_arguments(this), jr_str("Behavior"))) or_break jbody)))), jfm) {
                        Frame__uset_receiverDeleted(this, 1);
                        jr_tpop(jfm);
                    }
                    jm_remove_1(Frame__uget_arguments(this), (jx(jr_aget(l_parameters, 0)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("TopDownMovementBehavior::SimulateLeftKey")) || jr_seq(jswitch_26, jr_str("TopDownMovementBehavior::SimulateRightKey")) || jr_seq(jswitch_26, jr_str("TopDownMovementBehavior::SimulateUpKey")) || jr_seq(jswitch_26, jr_str("TopDownMovementBehavior::SimulateDownKey")) {
                    jm_control_2(jgetf_topDown(Frame__uget_state(this)), (jx(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody), (jx(jm_substring_2(l_type, ji((jx(jm_indexOf_1(l_type, jr_str("::Simulate"))) or_break jbody) + 10), ji((jx(jm_length_0(l_type)) or_break jbody) - 3))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("PlatformBehavior::SimulateRightKey")) || jr_seq(jswitch_26, jr_str("PlatformBehavior::SimulateLeftKey")) {
                    jm_control_2(jgetf_platforms(Frame__uget_state(this)), (jx(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody), (jr_str("Right") if jt((jx(jm_endsWith_1(l_type, jr_str("RightKey"))) or_break jbody)) else jr_str("Left")));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("PlatformBehavior::MaxSpeed")) {
                    jm_setMaximumSpeed_2(jgetf_platforms(Frame__uget_state(this)), jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)), (jx(jm_number_1(this, (jx(jr_aget(l_parameters, 3)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("PlatformBehavior::IgnoreDefaultControls")) {
                    jm_ignoreControls_2(jgetf_platforms(Frame__uget_state(this)), jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)), (jx(jm_truth_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("PlatformBehavior::ChangePlatformType")) {
                    jm_jumpThrough_2(jgetf_platforms(Frame__uget_state(this)), jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)), (jx(jm_equals_1(jr_str("Jumpthru"), (jx(jm_text_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody))) or_break jbody))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("SetBooleanObjectVariable")) || jr_seq(jswitch_26, jr_str("SetObjectVariableAsBoolean")) {
                    jm_set_3(Frame__uget_variables(this), jgetf_gdObject(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))), jr_aget(l_parameters, 1), (jx(Boolean__s_valueOf_1(jm_truth_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody)))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("SeparateFromObjects")) {
                    if true {
                        jiterable_28 := jr_own((jx(jm_layers_1(this, (jx(jr_aget(l_parameters, 1)) or_break jbody))) or_break jbody)); defer jr_ldrop(&jiterable_28); jr_tpop(jfm);
                        jiterator_28 := jr_own(jm_iterator_0(jiterable_28)); defer jr_ldrop(&jiterator_28); jr_tpop(jfm);
                        for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_28), jfm) != 0 {
                            l_other: i64 = jr_own(jm_next_0(jiterator_28)); defer jr_ldrop(&l_other); jr_tpop(jfm);
                            if jexc != 0 { break; }
                        jm_separate_2(this, (jx(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody), l_other);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        }
                    }
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("SetStringObjectVariable")) {
                    jr_lset(&l_ownerLayer, jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_lset(&l_fieldName, jm_indexedPath_1(this, (jx(jr_aget(l_parameters, 1)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_lset(&l_prefix, (jr_strOf((jx(jm_get_2(Frame__uget_variables(this), (jx(jgetf_gdObject(l_ownerLayer)) or_break jbody), l_fieldName)) or_break jbody)) if jt(jb(jt(jm_equals_1(jr_str("+"), (jx(jr_aget(l_parameters, 2)) or_break jbody))) && jt(jm_has_2(Frame__uget_variables(this), (jx(jgetf_gdObject(l_ownerLayer)) or_break jbody), l_fieldName)))) else jr_str("")));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_set_3(Frame__uget_variables(this), jgetf_gdObject(l_ownerLayer), l_fieldName, jr_concat(l_prefix, (jx(jm_text_1(this, (jx(jr_aget(l_parameters, 3)) or_break jbody))) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else if jr_seq(jswitch_26, jr_str("SetNumberObjectVariable")) || jr_seq(jswitch_26, jr_str("ModVarObjet")) {
                    jm_assign_4(this, jgetf_gdObject(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))), jr_aget(l_parameters, 1), jr_aget(l_parameters, 2), (jx(jr_aget(l_parameters, 3)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                } else {
                    { break jsw_26; }
                }
            }
            if jr_tv(jt((jx(jm_startsWith_1(l_type, jr_str("PrimitiveDrawing::"))) or_break jbody)), jfm) {
                jm_draw_2(this, (jx(jm_substring_1(l_type, (jx(jm_length_0(jr_str("PrimitiveDrawing::"))) or_break jbody))) or_break jbody), l_parameters);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 0; }
            }
            if jr_tv(jt(jb(jt(jb(jt(jb(jt((jx(jm_equals_1(l_type, jr_str("Montre"))) or_break jbody)) || jt((jx(jm_equals_1(l_type, jr_str("Cache"))) or_break jbody)))) || jt((jx(jm_equals_1(l_type, jr_str("Show"))) or_break jbody)))) || jt((jx(jm_equals_1(l_type, jr_str("Hide"))) or_break jbody)))), jfm) {
                jm_setVisible_1((jx(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))) or_break jbody), jb(jt((jx(jm_equals_1(l_type, jr_str("Montre"))) or_break jbody)) || jt((jx(jm_equals_1(l_type, jr_str("Show"))) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 0; }
            }
            l_separator: i64 = jm_lastIndexOf_1(l_type, jr_str("::"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_separator > 0)), jfm) {
                l_member: i64 = jr_own(jm_substring_1(l_type, ji(l_separator + 2))); defer jr_ldrop(&l_member);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt((jx(jm_startsWith_1(l_member, jr_str("SetProperty"))) or_break jbody)) && jt(jb((jx(jr_alen(l_parameters)) or_break jbody) == 3)))), jfm) {
                    l_behavior: i64 = jr_own(jr_strOf((jx(jm_getOrDefault_2(Frame__uget_arguments(this), jr_aget(l_parameters, 1), (jx(jr_aget(l_parameters, 1)) or_break jbody))) or_break jbody))); defer jr_ldrop(&l_behavior);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_path: i64 = jr_own(jm_propertyPath_2(this, l_behavior, (jx(jm_substring_1(l_member, (jx(jm_length_0(jr_str("SetProperty"))) or_break jbody))) or_break jbody))); defer jr_ldrop(&l_path);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_set_3(Frame__uget_variables(this), jgetf_gdObject(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody))), l_path, (jx(Boolean__s_valueOf_1(jm_truth_1(this, (jx(jr_aget(l_parameters, 2)) or_break jbody)))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                }
                if jr_tv(jt(jb(jt((jx(jm_startsWith_1(l_member, jr_str("SetProperty"))) or_break jbody)) && jt(jb((jx(jr_alen(l_parameters)) or_break jbody) == 4)))), jfm) {
                    l_behavior: i64 = jr_own(jr_strOf((jx(jm_getOrDefault_2(Frame__uget_arguments(this), jr_aget(l_parameters, 1), (jx(jr_aget(l_parameters, 1)) or_break jbody))) or_break jbody))); defer jr_ldrop(&l_behavior);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_path: i64 = jr_own(jm_propertyPath_2(this, l_behavior, (jx(jm_substring_1(l_member, (jx(jm_length_0(jr_str("SetProperty"))) or_break jbody))) or_break jbody))); defer jr_ldrop(&l_path);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_owner: i64 = jr_own(jgetf_gdObject(jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)))); defer jr_ldrop(&l_owner);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(jisa(jclass((jx(jm_get_2(Frame__uget_variables(this), l_owner, l_path)) or_break jbody)), jcid_String))), jfm) {
                        jm_set_3(Frame__uget_variables(this), l_owner, l_path, (jx(jm_text_1(this, (jx(jr_aget(l_parameters, 3)) or_break jbody))) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    } else {
                        jm_assign_4(this, l_owner, l_path, jr_aget(l_parameters, 2), (jx(jr_aget(l_parameters, 3)) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    { return 0; }
                }
                if jr_tv(jt(jb(jt(jb((jx(jr_alen(l_parameters)) or_break jbody) >= 4)) && jt((jx(jm_equals_1((jx(jr_aget(l_parameters, 2)) or_break jbody), jr_str("="))) or_break jbody)))), jfm) {
                    l_node: i64 = jr_own(jm_extensionNode_2(Frame__uget_game(this), jr_concat((jx(jm_replace_2(l_type, jr_str("::"), jr_str("__"))) or_break jbody), jr_str("GDNode")), Frame__uget_registry(this))); defer jr_ldrop(&l_node);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_objects: i64 = jr_own(jr_arrayOfR([]i64{this, jm_target_1(this, (jx(jr_aget(l_parameters, 0)) or_break jbody)), jr_aget(l_parameters, 1), Double__s_valueOf_1((jx(jm_number_1(this, (jx(jr_aget(l_parameters, 3)) or_break jbody))) or_break jbody))})); defer jr_ldrop(&l_objects);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_processExtensionParams_4(l_node, l_objects, jr_newArray(4), jr_newArray(4), jr_newArray(4));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return 0; }
                }
            }
            if jr_tv(jt((jx(jm_startsWith_1(l_type, jr_concat(Frame__uget_extension(this), jr_str("::")))) or_break jbody)), jfm) {
                jm_dispatch_2(this, l_type, l_parameters);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 0; }
            }
            jthrow(UnsupportedOperationException__new_1(jr_concat(jr_str("Extension action "), l_type)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
    }
    return 0;
}
Frame__m_setResult_1 :: proc(this: i64, p_expression: i64) -> i64 {
    l_expression: i64 = p_expression;
    jfm := jr_enter();
    jbody: {
            Frame__uset_result(this, (jx(jm_number_1(this, l_expression)) or_break jbody));
            jr_tpop(jfm);
    }
    return 0;
}

