// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.lang.reflect.Array
// jimport java.lang.reflect.Field
// jimport java.lang.reflect.Modifier
// jimport java.util.ArrayList
// jimport java.util.Arrays
// jimport java.util.HashMap
// jimport java.util.Map
// jimport java.util.WeakHashMap
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.util.BasicArrayList

// jclass GDInstructionVariables extends Object
// jfield GDInstructionVariables dynamic fields removed
// jref GDInstructionVariables dynamic fields removed
// jprivate GDInstructionVariables field_2
GDInstructionVariables__sinit: i64 = 0;
GDInstructionVariables__clinit :: proc() -> i64 {
    if GDInstructionVariables__sinit != 0 { return jr_classInitAgain(GDInstructionVariables__sinit, "org.allbinary.game.canvas.GDInstructionVariables"); }
    GDInstructionVariables__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDInstructionVariables__sinit = 2; }
    return 0;
}
GDInstructionVariables__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDInstructionVariables__uset_dynamic(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionVariables__uset_fields(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionVariables__uset_removed(this, Any__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDInstructionVariables__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDInstructionVariables__initFields(this);
}
GDInstructionVariables__new_0 :: proc() -> i64 {
    if GDInstructionVariables__sinit != 1 { GDInstructionVariables__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDInstructionVariables, jsize_GDInstructionVariables);
    GDInstructionVariables__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDInstructionVariables__m_reset_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jm_clear_0(GDInstructionVariables__uget_dynamic(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDInstructionVariables__m_field_2 :: proc(this: i64, p_owner: i64, p_key: i64) -> i64 {
    l_owner: i64 = p_owner;
    l_key: i64 = p_key;
    jfm := jr_enter();
    jbody: {
        l_type: i64 = jr_own(Object__m_getClass_0(l_owner)); defer jr_ldrop(&l_type);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionVariables__uget_fields(this), l_type)) or_break jbody))), jfm) {
            l_names: i64 = jr_own(HashMap__new_0()); defer jr_ldrop(&l_names);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                jiterable_1 := jr_own((jx(jm_getFields_0(l_type)) or_break jbody)); defer jr_ldrop(&jiterable_1); jr_tpop(jfm);
                jindex_1: i64 = 0;
                for jindex_1 < jr_alen(jiterable_1) {
                    l_field: i64 = jr_own(jr_aget(jiterable_1, jindex_1)); defer jr_ldrop(&l_field); jr_tpop(jfm);
                    jindex_1 += 1;
                if jr_tv(jt(jnot((jx(Modifier__s_isStatic_1((jx(jm_getModifiers_0(l_field)) or_break jbody))) or_break jbody))), jfm) {
                    l_previous: i64 = jr_own(jm_get_1(l_names, (jx(jm_getName_0(l_field)) or_break jbody))); defer jr_ldrop(&l_previous);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(jt(jb(l_previous == 0)) || jt((jx(jm_isAssignableFrom_1((jx(jm_getDeclaringClass_0(l_previous)) or_break jbody), (jx(jm_getDeclaringClass_0(l_field)) or_break jbody))) or_break jbody)))), jfm) {
                        jm_put_2(l_names, (jx(jm_getName_0(l_field)) or_break jbody), l_field);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                }
                }
            }
            if jexc != 0 { return 0; }
            jm_put_2(GDInstructionVariables__uget_fields(this), l_type, l_names);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(jt(jnot((jx(jm_isEmpty_0(l_key)) or_break jbody))) && jt((jx(Character__s_isDigit_1((jx(jm_charAt_1(l_key, 0)) or_break jbody))) or_break jbody)))), jfm) {
            { return jr_ret(jm_get_1((jx(jm_get_1(GDInstructionVariables__uget_fields(this), l_type)) or_break jbody), jr_concat(jr_str("_"), l_key)), jfm); }
        }
        { return jr_ret(jm_get_1((jx(jm_get_1(GDInstructionVariables__uget_fields(this), l_type)) or_break jbody), l_key), jfm); }
    }
    return 0;
}
GDInstructionVariables__m_get_2 :: proc(this: i64, p_owner: i64, p_path: i64) -> i64 {
    l_owner: i64 = p_owner;
    l_path: i64 = p_path;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(l_owner == 0)) || jt(jb(l_owner == GDInstructionVariables__uget_removed(this))))), jfm) {
            { return jr_ret(GDInstructionVariables__uget_removed(this), jfm); }
        }
        l_dot: i64 = String__m_indexOfChar_1(l_path, 46);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_dot > 0)), jfm) {
            { return jr_ret(jm_get_2(this, (jx(jm_get_2(this, l_owner, (jx(jm_substring_2(l_path, 0, l_dot)) or_break jbody))) or_break jbody), (jx(jm_substring_1(l_path, ji(l_dot + 1))) or_break jbody)), jfm); }
        }
        if jr_tv(jt(jb(jt(jb(jt((jx(jm_isArray_0((jx(Object__m_getClass_0(l_owner)) or_break jbody))) or_break jbody)) && jt(jnot((jx(jm_isEmpty_0(l_path)) or_break jbody))))) && jt((jx(Character__s_isDigit_1((jx(jm_charAt_1(l_path, 0)) or_break jbody))) or_break jbody)))), jfm) {
            l_index: i64 = Integer__s_parseInt_1(l_path);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(l_index >= 0)) && jt(jb(l_index < (jx(Array__s_getLength_1(l_owner)) or_break jbody))))), jfm) {
                { return jr_ret(Array__s_get_2(l_owner, l_index), jfm); }
            }
        }
        if jr_tv(jt(jb(jt(jb(jt((jb(jt(jb(jisa(jclass(l_owner), jcid_ArrayList))) || jt(jb(jisa(jclass(l_owner), jcid_BasicArrayList)))))) && jt(jnot((jx(jm_isEmpty_0(l_path)) or_break jbody))))) && jt((jx(Character__s_isDigit_1((jx(jm_charAt_1(l_path, 0)) or_break jbody))) or_break jbody)))), jfm) {
            l_index: i64 = Integer__s_parseInt_1(l_path);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jisa(jclass(l_owner), jcid_ArrayList))), jfm) {
                l_list: i64 = jr_own(l_owner); defer jr_ldrop(&l_list);
                jr_tpop(jfm);
                { return jr_ret((jm_get_1(l_list, l_index) if jt(jb(l_index < (jx(jm_size_0(l_list)) or_break jbody))) else GDInstructionVariables__uget_removed(this)), jfm); }
            }
            l_list: i64 = jr_own(l_owner); defer jr_ldrop(&l_list);
            jr_tpop(jfm);
            { return jr_ret((jm_get_1(l_list, l_index) if jt(jb(l_index < (jx(jm_size_0(l_list)) or_break jbody))) else GDInstructionVariables__uget_removed(this)), jfm); }
        }
        if jr_tv(jt(jb(jisa(jclass(l_owner), jcid_Map))), jfm) {
            { return jr_ret(jm_get_1((l_owner), l_path), jfm); }
        }
        if jr_tv(jt(jb(jt((jx(jm_containsKey_1(GDInstructionVariables__uget_dynamic(this), l_owner)) or_break jbody)) && jt((jx(jm_containsKey_1((jx(jm_get_1(GDInstructionVariables__uget_dynamic(this), l_owner)) or_break jbody), l_path)) or_break jbody)))), jfm) {
            { return jr_ret(jm_get_1((jx(jm_get_1(GDInstructionVariables__uget_dynamic(this), l_owner)) or_break jbody), l_path), jfm); }
        }
        l_field: i64 = jr_own(jm_field_2(this, l_owner, l_path)); defer jr_ldrop(&l_field);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_field == 0)), jfm) {
            if jr_tv(jt(jb(jisa(jclass(l_owner), jcid_GDVariableNames))), jfm) {
                l_value: i64 = jr_own(jm_getVariableByName_1((l_owner), l_path)); defer jr_ldrop(&l_value);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(l_value != (jx(jgetf_NOT_FOUND(GDVariableNameUtil__s_getInstance_0())) or_break jbody))), jfm) {
                    { return jr_ret(l_value, jfm); }
                }
            }
            { return jr_ret(GDInstructionVariables__uget_removed(this), jfm); }
        }
        { return jr_ret(jm_get_1(l_field, l_owner), jfm); }
    }
    return 0;
}
GDInstructionVariables__m_has_2 :: proc(this: i64, p_owner: i64, p_path: i64) -> i64 {
    l_owner: i64 = p_owner;
    l_path: i64 = p_path;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(String__m_indexOfChar_1(l_path, 46)) or_break jbody) > 0)), jfm) {
            l_dot: i64 = String__m_indexOfChar_1(l_path, 46);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_tv(jb(jt((jx(jm_has_2(this, l_owner, (jx(jm_substring_2(l_path, 0, l_dot)) or_break jbody))) or_break jbody)) && jt(jm_has_2(this, (jx(jm_get_2(this, l_owner, (jx(jm_substring_2(l_path, 0, l_dot)) or_break jbody))) or_break jbody), (jx(jm_substring_1(l_path, ji(l_dot + 1))) or_break jbody)))), jfm); }
        }
        l_value: i64 = jr_own(jm_get_2(this, l_owner, l_path)); defer jr_ldrop(&l_value);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jb(jt(jb(l_value != GDInstructionVariables__uget_removed(this))) && jt(jb(l_value != 0))), jfm); }
    }
    return 0;
}
GDInstructionVariables__s_convert_2 :: proc(p_type: i64, p_value: i64) -> i64 {
    if GDInstructionVariables__sinit != 1 { GDInstructionVariables__clinit(); if jexc != 0 { return 0; } }
    l_type: i64 = p_type;
    l_value: i64 = p_value;
    jfm := jr_enter();
        if jr_tv(jt(jb(l_type == jr_classRef(jcid_String))), jfm) {
            { return jr_ret(jm_toString_0(l_value), jfm); }
        }
        if jr_tv(jt(jb(jisa(jclass(l_value), jcid_Number))), jfm) {
            l_number: i64 = jr_own(l_value); defer jr_ldrop(&l_number);
            jr_tpop(jfm);
            if jr_tv(jt(jb(l_type == Integer__sget_TYPE())), jfm) {
                { return jr_ret(Integer__s_valueOf_1(jm_intValue_0(l_number)), jfm); }
            }
            if jr_tv(jt(jb(l_type == Long__sget_TYPE())), jfm) {
                { return jr_ret(Long__s_valueOf_1(jm_longValue_0(l_number)), jfm); }
            }
            if jr_tv(jt(jb(l_type == Float__sget_TYPE())), jfm) {
                { return jr_ret(Float__s_valueOf_1(jm_floatValue_0(l_number)), jfm); }
            }
            if jr_tv(jt(jb(l_type == Double__sget_TYPE())), jfm) {
                { return jr_ret(Double__s_valueOf_1(jm_doubleValue_0(l_number)), jfm); }
            }
            if jr_tv(jt(jb(l_type == Short__sget_TYPE())), jfm) {
                { return jr_ret(Short__s_valueOf_1(jm_shortValue_0(l_number)), jfm); }
            }
        }
        { return jr_ret(l_value, jfm); }
    return 0;
}
GDInstructionVariables__m_set_3 :: proc(this: i64, p_owner: i64, p_path: i64, p_value: i64) -> i64 {
    l_owner: i64 = p_owner;
    l_path: i64 = p_path;
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_isEmpty_0(l_path)) or_break jbody)), jfm) {
            { return 0; }
        }
        l_dot: i64 = String__m_indexOfChar_1(l_path, 46);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_dot > 0)), jfm) {
            l_name: i64 = jr_own(jm_substring_2(l_path, 0, l_dot)); defer jr_ldrop(&l_name);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jm_has_2(this, l_owner, l_name)) or_break jbody))), jfm) {
                jm_set_3(this, l_owner, l_name, (jx(HashMap__new_0()) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jm_set_3(this, (jx(jm_get_2(this, l_owner, l_name)) or_break jbody), (jx(jm_substring_1(l_path, ji(l_dot + 1))) or_break jbody), l_value);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        if jr_tv(jt(jb(jt(jb(jt((jx(jm_isArray_0((jx(Object__m_getClass_0(l_owner)) or_break jbody))) or_break jbody)) && jt((jx(Character__s_isDigit_1((jx(jm_charAt_1(l_path, 0)) or_break jbody))) or_break jbody)))) && jt(jb(l_value != GDInstructionVariables__uget_removed(this))))), jfm) {
            l_index: i64 = Integer__s_parseInt_1(l_path);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(l_index >= 0)) && jt(jb(l_index < (jx(Array__s_getLength_1(l_owner)) or_break jbody))))), jfm) {
                Array__s_set_3(l_owner, l_index, (jx(GDInstructionVariables__s_convert_2((jx(jm_getComponentType_0((jx(Object__m_getClass_0(l_owner)) or_break jbody))) or_break jbody), l_value)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return 0; }
            }
        }
        if jr_tv(jt(jb(jisa(jclass(l_owner), jcid_Map))), jfm) {
            l_values: i64 = jr_own(l_owner); defer jr_ldrop(&l_values);
            jr_tpop(jfm);
            if jr_tv(jt(jb(l_value == GDInstructionVariables__uget_removed(this))), jfm) {
                jm_remove_1(l_values, l_path);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                jm_put_2(l_values, l_path, l_value);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            { return 0; }
        }
        l_field: i64 = jr_own(jm_field_2(this, l_owner, l_path)); defer jr_ldrop(&l_field);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_field == 0)) && jt(jb(l_value != GDInstructionVariables__uget_removed(this))))) && jt(jb(jisa(jclass(l_owner), jcid_GDVariableNames))))) && jt((jx(jm_setVariableByName_2((l_owner), l_path, l_value)) or_break jbody)))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(l_field != 0)) && jt(jb(l_value != GDInstructionVariables__uget_removed(this))))) && jt(jnot((jx(Modifier__s_isFinal_1((jx(jm_getModifiers_0(l_field)) or_break jbody))) or_break jbody))))) && jt((jb(jt(jnot((jx(jm_isPrimitive_0((jx(jm_getType_0(l_field)) or_break jbody))) or_break jbody))) || jt(jnot((jb(jisa(jclass(l_value), jcid_String)))))))))) && jt((jb(jt(jnot((jx(jm_isArray_0((jx(Object__m_getClass_0(l_value)) or_break jbody))) or_break jbody))) || jt((jx(jm_isAssignableFrom_1((jx(jm_getType_0(l_field)) or_break jbody), (jx(Object__m_getClass_0(l_value)) or_break jbody))) or_break jbody))))))), jfm) {
            jm_set_2(l_field, l_owner, (jx(GDInstructionVariables__s_convert_2((jx(jm_getType_0(l_field)) or_break jbody), l_value)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_containsKey_1(GDInstructionVariables__uget_dynamic(this), l_owner)) or_break jbody)), jfm) {
                jm_remove_1((jx(jm_get_1(GDInstructionVariables__uget_dynamic(this), l_owner)) or_break jbody), l_path);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        } else {
            jm_putDynamic_3(this, l_owner, l_path, l_value);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstructionVariables__m_putDynamic_3 :: proc(this: i64, p_owner: i64, p_path: i64, p_value: i64) -> i64 {
    l_owner: i64 = p_owner;
    l_path: i64 = p_path;
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDInstructionVariables__uget_dynamic(this), l_owner)) or_break jbody))), jfm) {
            jm_put_2(GDInstructionVariables__uget_dynamic(this), l_owner, (jx(HashMap__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_put_2((jx(jm_get_1(GDInstructionVariables__uget_dynamic(this), l_owner)) or_break jbody), l_path, l_value);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionVariables__m_appendAll_3 :: proc(this: i64, p_owner: i64, p_source: i64, p_name: i64) -> i64 {
    l_owner: i64 = p_owner;
    l_source: i64 = p_source;
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
        l_array: i64 = jr_own(jm_get_2(this, l_owner, l_source)); defer jr_ldrop(&l_array);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_target: i64 = jr_own(jm_get_2(this, l_owner, l_name)); defer jr_ldrop(&l_target);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jisa(jclass(l_array), jcid_JArray))) && jt(jb(jisa(jclass(l_target), jcid_JArray))))), jfm) {
            l_rows: i64 = jr_own(l_array); defer jr_ldrop(&l_rows);
            jr_tpop(jfm);
            l_previous: i64 = jr_own(l_target); defer jr_ldrop(&l_previous);
            jr_tpop(jfm);
            l_joined: i64 = jr_own(jr_newArrayR(ji(jr_alen(l_previous) + jr_alen(l_rows)))); defer jr_ldrop(&l_joined);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_arraycopy(l_previous, 0, l_joined, 0, (jx(jr_alen(l_previous)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_index: i64 = 0; jr_tpop(jfm);
                jfirst_2 := true;
                for {
                    if !jfirst_2 {
                        l_index = ji(l_index + 1); jr_tpop(jfm);
                    }
                    jfirst_2 = false;
                    if !jr_tv(jt(jb(l_index < (jx(jr_alen(l_rows)) or_break jbody))), jfm) { break; }
                jr_aset(l_joined, ji(jr_alen(l_previous) + l_index), (jx(Arrays__s_copyOf_2(jr_aget(l_rows, l_index), (jx(jr_alen(jr_aget(l_rows, l_index))) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            jm_set_3(this, l_owner, l_name, l_joined);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        l_start: i64 = Array__s_getLength_1(l_target);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_size: i64 = Array__s_getLength_1(l_array);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_result: i64 = jr_own(Array__s_newInstance_2((jx(jm_getComponentType_0((jx(Object__m_getClass_0(l_target)) or_break jbody))) or_break jbody), ji(l_start + l_size))); defer jr_ldrop(&l_result);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_arraycopy(l_target, 0, l_result, 0, l_start);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_3 := true;
            for {
                if !jfirst_3 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_3 = false;
                if !jr_tv(jt(jb(l_i < l_size)), jfm) { break; }
            l_value: i64 = jr_own(Array__s_get_2(l_array, l_i)); defer jr_ldrop(&l_value);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jisa(jclass(l_value), jcid_JArray))), jfm) {
                Array__s_set_3(l_result, ji(l_start + l_i), (jx(Arrays__s_copyOf_2(l_value, (jx(jr_alen((l_value))) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                Array__s_set_3(l_result, ji(l_start + l_i), l_value);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        jm_set_3(this, l_owner, l_name, l_result);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionVariables__m_reorder_3 :: proc(this: i64, p_owner: i64, p_name: i64, p_shuffle: i64) -> i64 {
    l_owner: i64 = p_owner;
    l_name: i64 = p_name;
    l_shuffle: i64 = p_shuffle;
    jfm := jr_enter();
    jbody: {
        l_array: i64 = jr_own(jm_get_2(this, l_owner, l_name)); defer jr_ldrop(&l_array);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_i: i64 = ji(Array__s_getLength_1(l_array) - 1); jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jfirst_4 := true;
            for {
                if !jfirst_4 {
                    l_i = ji(l_i - 1); jr_tpop(jfm);
                }
                jfirst_4 = false;
                if !jr_tv(jt(jb(l_i > 0)), jfm) { break; }
            if jr_tv(jt(l_shuffle), jfm) {
                l_pick: i64 = jr_d2i((jd(jf(Math__s_random_0()) * jf(jl2d((ji(l_i + 1)))))));
                jr_tpop(jfm);
                l_value: i64 = jr_own(Array__s_get_2(l_array, l_i)); defer jr_ldrop(&l_value);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                Array__s_set_3(l_array, l_i, (jx(Array__s_get_2(l_array, l_pick)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                Array__s_set_3(l_array, l_pick, l_value);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                l_minimum: i64 = l_i;
                if true {
                    l_j: i64 = 0; jr_tpop(jfm);
                    jfirst_5 := true;
                    for {
                        if !jfirst_5 {
                            l_j = ji(l_j + 1); jr_tpop(jfm);
                        }
                        jfirst_5 = false;
                        if !jr_tv(jt(jb(l_j < l_i)), jfm) { break; }
                    if jr_tv(jt(jb(jf((jx(Double__s_parseDouble_1((jx(jm_toString_0((jx(Array__s_get_2(l_array, l_j)) or_break jbody))) or_break jbody))) or_break jbody)) < jf((jx(Double__s_parseDouble_1((jx(jm_toString_0((jx(Array__s_get_2(l_array, l_minimum)) or_break jbody))) or_break jbody))) or_break jbody)))), jfm) {
                        l_minimum = l_j;
                        jr_tpop(jfm);
                    }
                    }
                }
                l_value: i64 = jr_own(Array__s_get_2(l_array, l_i)); defer jr_ldrop(&l_value);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                Array__s_set_3(l_array, l_i, (jx(Array__s_get_2(l_array, l_minimum)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                Array__s_set_3(l_array, l_minimum, l_value);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
    }
    return 0;
}
GDInstructionVariables__m_pushString_3 :: proc(this: i64, p_owner: i64, p_path: i64, p_value: i64) -> i64 {
    l_owner: i64 = p_owner;
    l_path: i64 = p_path;
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        l_current: i64 = jr_own(jm_get_2(this, l_owner, l_path)); defer jr_ldrop(&l_current);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_size: i64 = (Array__s_getLength_1(l_current) if jt(jb(jt(jb(l_current != 0)) && jt((jx(jm_isArray_0((jx(Object__m_getClass_0(l_current)) or_break jbody))) or_break jbody)))) else 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_result: i64 = jr_own(jr_newArrayR(ji(l_size + 1))); defer jr_ldrop(&l_result);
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
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            jr_aset(l_result, l_index, (jx(jr_strOf((jx(Array__s_get_2(l_current, l_index)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        jr_aset(l_result, l_size, l_value);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_3(this, l_owner, l_path, l_result);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionVariables__m_removeChild_3 :: proc(this: i64, p_owner: i64, p_path: i64, p_child: i64) -> i64 {
    l_owner: i64 = p_owner;
    l_path: i64 = p_path;
    l_child: i64 = p_child;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_has_2(this, l_owner, l_path)) or_break jbody)), jfm) {
            jm_set_3(this, (jx(jm_get_2(this, l_owner, l_path)) or_break jbody), l_child, GDInstructionVariables__uget_removed(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstructionVariables__m_childKeys_2 :: proc(this: i64, p_owner: i64, p_path: i64) -> i64 {
    l_owner: i64 = p_owner;
    l_path: i64 = p_path;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_has_2(this, l_owner, l_path)) or_break jbody))), jfm) {
            { return jr_ret(jr_newArrayR(0), jfm); }
        }
        l_value: i64 = jr_own(jm_get_2(this, l_owner, l_path)); defer jr_ldrop(&l_value);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jisa(jclass(l_value), jcid_Map))), jfm) {
            l_names: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_names);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                jiterable_7 := jr_own((jx(jm_keySet_0((l_value))) or_break jbody)); defer jr_ldrop(&jiterable_7); jr_tpop(jfm);
                jiterator_7 := jr_own(jm_iterator_0(jiterable_7)); defer jr_ldrop(&jiterator_7); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_7), jfm) != 0 {
                    l_key: i64 = jr_own(jm_next_0(jiterator_7)); defer jr_ldrop(&l_key); jr_tpop(jfm);
                    if jexc != 0 { break; }
                jm_add_1(l_names, (jx(jr_strOf(l_key)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            if jexc != 0 { return 0; }
            { return jr_ret(jm_toArray_1(l_names, jr_newArrayR(0)), jfm); }
        }
        if jr_tv(jt(jb(jt(jb(jt((jx(jm_isArray_0((jx(Object__m_getClass_0(l_value)) or_break jbody))) or_break jbody)) || jt(jb(jisa(jclass(l_value), jcid_ArrayList))))) || jt(jb(jisa(jclass(l_value), jcid_BasicArrayList))))), jfm) {
            l_indices: i64 = jr_own(jr_newArrayR(jm_count_2(this, l_owner, l_path))); defer jr_ldrop(&l_indices);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_index: i64 = 0; jr_tpop(jfm);
                jfirst_8 := true;
                for {
                    if !jfirst_8 {
                        l_index = ji(l_index + 1); jr_tpop(jfm);
                    }
                    jfirst_8 = false;
                    if !jr_tv(jt(jb(l_index < (jx(jr_alen(l_indices)) or_break jbody))), jfm) { break; }
                jr_aset(l_indices, l_index, (jx(jr_strOfLong(l_index)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            { return jr_ret(l_indices, jfm); }
        }
        if jr_tv(jt(jb(jt(jb(jt(jb(jisa(jclass(l_value), jcid_String))) || jt(jb(jisa(jclass(l_value), jcid_Boolean))))) || jt(jb(jisa(jclass(l_value), jcid_Number))))), jfm) {
            { return jr_ret(jr_newArrayR(0), jfm); }
        }
        l_names: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_names);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_9 := jr_own((jx(jm_getFields_0((jx(Object__m_getClass_0(l_value)) or_break jbody))) or_break jbody)); defer jr_ldrop(&jiterable_9); jr_tpop(jfm);
            jindex_9: i64 = 0;
            for jindex_9 < jr_alen(jiterable_9) {
                l_field: i64 = jr_own(jr_aget(jiterable_9, jindex_9)); defer jr_ldrop(&l_field); jr_tpop(jfm);
                jindex_9 += 1;
            if jr_tv(jt(jnot((jx(Modifier__s_isStatic_1((jx(jm_getModifiers_0(l_field)) or_break jbody))) or_break jbody))), jfm) {
                jm_add_1(l_names, (jx(jm_getName_0(l_field)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return jr_ret(jm_structureKeys_2(this, l_value, (jx(jm_toArray_1(l_names, jr_newArrayR(0))) or_break jbody)), jfm); }
    }
    return 0;
}
GDInstructionVariables__m_structureKeys_2 :: proc(this: i64, p_structure: i64, p_declared: i64) -> i64 {
    l_structure: i64 = p_structure;
    l_declared: i64 = p_declared;
    jfm := jr_enter();
    jbody: {
        l_names: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_names);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_10 := jr_own(l_declared); defer jr_ldrop(&jiterable_10); jr_tpop(jfm);
            jindex_10: i64 = 0;
            for jindex_10 < jr_alen(jiterable_10) {
                l_name: i64 = jr_own(jr_aget(jiterable_10, jindex_10)); defer jr_ldrop(&l_name); jr_tpop(jfm);
                jindex_10 += 1;
            if jr_tv(jt((jx(jm_has_2(this, l_structure, l_name)) or_break jbody)), jfm) {
                jm_add_1(l_names, l_name);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_containsKey_1(GDInstructionVariables__uget_dynamic(this), l_structure)) or_break jbody)), jfm) {
            if true {
                jiterable_11 := jr_own((jx(jm_keySet_0((jx(jm_get_1(GDInstructionVariables__uget_dynamic(this), l_structure)) or_break jbody))) or_break jbody)); defer jr_ldrop(&jiterable_11); jr_tpop(jfm);
                jiterator_11 := jr_own(jm_iterator_0(jiterable_11)); defer jr_ldrop(&jiterator_11); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_11), jfm) != 0 {
                    l_name: i64 = jr_own(jm_next_0(jiterator_11)); defer jr_ldrop(&l_name); jr_tpop(jfm);
                    if jexc != 0 { break; }
                if jr_tv(jt(jb(jt(jnot((jx(jm_contains_1(l_names, l_name)) or_break jbody))) && jt((jx(jm_has_2(this, l_structure, l_name)) or_break jbody)))), jfm) {
                    jm_add_1(l_names, l_name);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            if jexc != 0 { return 0; }
        }
        { return jr_ret(jm_toArray_1(l_names, jr_newArrayR(0)), jfm); }
    }
    return 0;
}
GDInstructionVariables__m_count_2 :: proc(this: i64, p_owner: i64, p_name: i64) -> i64 {
    l_owner: i64 = p_owner;
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_has_2(this, l_owner, l_name)) or_break jbody))), jfm) {
            { return 0; }
        }
        l_value: i64 = jr_own(jm_get_2(this, l_owner, l_name)); defer jr_ldrop(&l_value);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_isArray_0((jx(Object__m_getClass_0(l_value)) or_break jbody))) or_break jbody)), jfm) {
            { return jr_tv(Array__s_getLength_1(l_value), jfm); }
        }
        if jr_tv(jt(jb(jisa(jclass(l_value), jcid_Map))), jfm) {
            { return jr_tv(jm_size_0((l_value)), jfm); }
        }
        if jr_tv(jt(jb(jisa(jclass(l_value), jcid_ArrayList))), jfm) {
            { return jr_tv(jm_size_0((l_value)), jfm); }
        }
        if jr_tv(jt(jb(jisa(jclass(l_value), jcid_BasicArrayList))), jfm) {
            { return jr_tv(jm_size_0((l_value)), jfm); }
        }
        if jr_tv(jt(jb(jt(jb(jt(jb(jisa(jclass(l_value), jcid_Number))) || jt(jb(jisa(jclass(l_value), jcid_String))))) || jt(jb(jisa(jclass(l_value), jcid_Boolean))))), jfm) {
            { return 0; }
        }
        l_count: i64 = 0;
        if true {
            jiterable_12 := jr_own((jx(jm_getDeclaredFields_0((jx(Object__m_getClass_0(l_value)) or_break jbody))) or_break jbody)); defer jr_ldrop(&jiterable_12); jr_tpop(jfm);
            jindex_12: i64 = 0;
            for jindex_12 < jr_alen(jiterable_12) {
                l_field: i64 = jr_own(jr_aget(jiterable_12, jindex_12)); defer jr_ldrop(&l_field); jr_tpop(jfm);
                jindex_12 += 1;
            if jr_tv(jt(jb(jt(jb(jt((jx(Modifier__s_isPublic_1((jx(jm_getModifiers_0(l_field)) or_break jbody))) or_break jbody)) && jt(jnot((jx(Modifier__s_isStatic_1((jx(jm_getModifiers_0(l_field)) or_break jbody))) or_break jbody))))) && jt((jx(jm_has_2(this, l_value, (jx(jm_getName_0(l_field)) or_break jbody))) or_break jbody)))), jfm) {
                l_count = ji(l_count + 1);
            }
            }
        }
        if jexc != 0 { return 0; }
        { return jr_tv(l_count, jfm); }
    }
    return 0;
}
GDInstructionVariables__m_removeAt_3 :: proc(this: i64, p_owner: i64, p_path: i64, p_index: i64) -> i64 {
    l_owner: i64 = p_owner;
    l_path: i64 = p_path;
    l_index: i64 = p_index;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_has_2(this, l_owner, l_path)) or_break jbody))), jfm) {
            { return 0; }
        }
        l_current: i64 = jr_own(jm_get_2(this, l_owner, l_path)); defer jr_ldrop(&l_current);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jnot((jx(jm_isArray_0((jx(Object__m_getClass_0(l_current)) or_break jbody))) or_break jbody))) && jt(jnot((jb(jisa(jclass(l_current), jcid_BasicArrayList))))))) && jt(jnot((jb(jisa(jclass(l_current), jcid_ArrayList))))))), jfm) {
            { return 0; }
        }
        l_size: i64 = jm_count_2(this, l_owner, l_path);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_position: i64 = (jr_lmax(0, ji(l_size + l_index)) if jt(jb(l_index < 0)) else l_index);
        jr_tpop(jfm);
        if jr_tv(jt(jb(l_position >= l_size)), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb(jisa(jclass(l_current), jcid_ArrayList))), jfm) {
            jm_removeAt_1((l_current), l_position);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        jm_resize_5(this, l_owner, l_path, l_position, jd(0.0), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionVariables__m_resize_5 :: proc(this: i64, p_owner: i64, p_name: i64, p_index: i64, p_number: i64, p_push: i64) -> i64 {
    l_owner: i64 = p_owner;
    l_name: i64 = p_name;
    l_index: i64 = p_index;
    l_number: i64 = p_number;
    l_push: i64 = p_push;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_has_2(this, l_owner, l_name)) or_break jbody))), jfm) {
            if jr_tv(jt(l_push), jfm) {
                jm_set_3(this, l_owner, l_name, jr_arrayOf([]i64{l_number}));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            { return 0; }
        }
        l_array: i64 = jr_own(jm_get_2(this, l_owner, l_name)); defer jr_ldrop(&l_array);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_size: i64 = jm_count_2(this, l_owner, l_name);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jnot(l_push)) && jt((jb(jt(jb(l_index < 0)) || jt(jb(l_index >= l_size))))))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb(jisa(jclass(l_array), jcid_BasicArrayList))), jfm) {
            l_list: i64 = jr_own(l_array); defer jr_ldrop(&l_list);
            jr_tpop(jfm);
            if jr_tv(jt(l_push), jfm) {
                jm_add_1(l_list, (jx(Double__s_valueOf_1(l_number)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                jm_remove_1(l_list, Integer__s_valueOf_1(l_index));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            { return 0; }
        }
        l_type: i64 = jr_own(jm_getComponentType_0((jx(Object__m_getClass_0(l_array)) or_break jbody))); defer jr_ldrop(&l_type);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_type == 0)), jfm) {
            jthrow(IllegalArgumentException__new_1(jr_concat(jr_str("Expected array "), l_name)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_result: i64 = jr_own(Array__s_newInstance_2(l_type, (ji(l_size + 1) if jt(l_push) else ji(l_size - 1)))); defer jr_ldrop(&l_result);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(l_push), jfm) {
            jr_arraycopy(l_array, 0, l_result, 0, l_size);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            Array__s_set_3(l_result, l_size, (jx(GDInstructionVariables__s_convert_2(l_type, Double__s_valueOf_1(l_number))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jr_arraycopy(l_array, 0, l_result, 0, l_index);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_arraycopy(l_array, ji(l_index + 1), l_result, l_index, ji(ji(l_size - l_index) - 1));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_set_3(this, l_owner, l_name, l_result);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionVariables__m_collect_3 :: proc(this: i64, p_owner: i64, p_anyType: i64, p_layers: i64) -> i64 {
    l_owner: i64 = p_owner;
    l_anyType: i64 = p_anyType;
    l_layers: i64 = p_layers;
    jfm := jr_enter();
    jbody: {
        l_list: i64 = jr_own(jr_concat(l_anyType, jr_str("GDGameLayerList"))); defer jr_ldrop(&l_list);
        jr_tpop(jfm);
        if jr_tv(jt((jx(jm_has_2(this, l_owner, l_list)) or_break jbody)), jfm) {
            jm_collectList_2(this, (jx(jm_get_2(this, l_owner, l_list)) or_break jbody), l_layers);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt((jx(jm_has_2(this, l_owner, jr_concat(l_list, jr_str("OfList")))) or_break jbody)), jfm) {
            jm_collectList_2(this, (jx(jm_get_2(this, l_owner, jr_concat(l_list, jr_str("OfList")))) or_break jbody), l_layers);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt(jb(jisa(jclass(l_owner), jcid_GDSceneGlobals))), jfm) {
            l_state: i64 = jr_own(jgetf_instructions((l_owner))); defer jr_ldrop(&l_state);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_containsKey_1((jx(jgetf_layerListMap(l_state)) or_break jbody), l_anyType)) or_break jbody)), jfm) {
                jm_collectList_2(this, (jx(jm_get_1((jx(jgetf_layerListMap(l_state)) or_break jbody), l_anyType)) or_break jbody), l_layers);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDInstructionVariables__m_collectList_2 :: proc(this: i64, p_list: i64, p_layers: i64) -> i64 {
    l_list: i64 = p_list;
    l_layers: i64 = p_layers;
    jfm := jr_enter();
    jbody: {
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_13 := true;
            for {
                if !jfirst_13 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_13 = false;
                if !jr_tv(jt(jb(l_index < (jx(jm_size_0(l_list)) or_break jbody))), jfm) { break; }
            l_element: i64 = jr_own(jm_get_1(l_list, l_index)); defer jr_ldrop(&l_element);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jisa(jclass(l_element), jcid_GDGameLayer))), jfm) {
                jm_add_1(l_layers, l_element);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt(jb(jisa(jclass(l_element), jcid_BasicArrayList))), jfm) {
                jm_collectList_2(this, l_element, l_layers);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
    }
    return 0;
}

