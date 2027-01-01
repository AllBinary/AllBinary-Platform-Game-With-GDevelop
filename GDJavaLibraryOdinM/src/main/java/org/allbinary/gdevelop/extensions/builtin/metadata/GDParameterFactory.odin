// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.extensions.builtin.metadata

// jclass GDParameterFactory extends Object
// jfield GDParameterFactory OBJECT OBJECT_PTR OBJECT_LIST OBJECT_LIST_WITHOUT_PICKING BEHAVIOR NUMBER EXPRESSION CAMERA FORCE_MULTIPLIER STRING LAYER COLOR FILE JOY_AXIS STRING_WITH_SELECTOR SCENE_NAME OBJECT_POINT_NAME OBJECT_ANIMATION_NAME VARIABLE OBJECT_VAR GLOBAL_VAR SCENE_VAR RELATIONAL_OPERATOR OPERATOR TRUE_OR_FALSE YES_OR_NO
// jref GDParameterFactory OBJECT OBJECT_PTR OBJECT_LIST OBJECT_LIST_WITHOUT_PICKING BEHAVIOR NUMBER EXPRESSION CAMERA FORCE_MULTIPLIER STRING LAYER COLOR FILE JOY_AXIS STRING_WITH_SELECTOR SCENE_NAME OBJECT_POINT_NAME OBJECT_ANIMATION_NAME VARIABLE OBJECT_VAR GLOBAL_VAR SCENE_VAR RELATIONAL_OPERATOR OPERATOR TRUE_OR_FALSE YES_OR_NO
GDParameterFactory__sinit: i64 = 0;
GDParameterFactory__sv_instance: i64 = 0;
GDParameterFactory__sget_instance :: proc() -> i64 { if GDParameterFactory__sinit != 1 { GDParameterFactory__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDParameterFactory__sv_instance); }
GDParameterFactory__sset_instance :: proc(v: i64) -> i64 { if GDParameterFactory__sinit != 1 { GDParameterFactory__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDParameterFactory__sv_instance, v); return v; }
GDParameterFactory__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDParameterFactory__sv_instance, GDParameterFactory__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDParameterFactory__clinit :: proc() -> i64 {
    if GDParameterFactory__sinit != 0 { return jr_classInitAgain(GDParameterFactory__sinit, "org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterFactory"); }
    GDParameterFactory__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDParameterFactory__sinit = 2; return 0; }
    GDParameterFactory__sbody();
    if jexc != 0 { GDParameterFactory__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDParameterFactory__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDParameterFactory__uset_OBJECT(this, jr_str("anyType"));
    jr_tpop(jfm);
    GDParameterFactory__uset_OBJECT_PTR(this, jr_str("objectPtr"));
    jr_tpop(jfm);
    GDParameterFactory__uset_OBJECT_LIST(this, jr_str("objectList"));
    jr_tpop(jfm);
    GDParameterFactory__uset_OBJECT_LIST_WITHOUT_PICKING(this, jr_str("objectListWithoutPicking"));
    jr_tpop(jfm);
    GDParameterFactory__uset_BEHAVIOR(this, jr_str("behavior"));
    jr_tpop(jfm);
    GDParameterFactory__uset_NUMBER(this, jr_str("number"));
    jr_tpop(jfm);
    GDParameterFactory__uset_EXPRESSION(this, jr_str("expression"));
    jr_tpop(jfm);
    GDParameterFactory__uset_CAMERA(this, jr_str("camera"));
    jr_tpop(jfm);
    GDParameterFactory__uset_FORCE_MULTIPLIER(this, jr_str("forceMultiplier"));
    jr_tpop(jfm);
    GDParameterFactory__uset_STRING(this, jr_str("string"));
    jr_tpop(jfm);
    GDParameterFactory__uset_LAYER(this, jr_str("layer"));
    jr_tpop(jfm);
    GDParameterFactory__uset_COLOR(this, jr_str("color"));
    jr_tpop(jfm);
    GDParameterFactory__uset_FILE(this, jr_str("file"));
    jr_tpop(jfm);
    GDParameterFactory__uset_JOY_AXIS(this, jr_str("joyaxis"));
    jr_tpop(jfm);
    GDParameterFactory__uset_STRING_WITH_SELECTOR(this, jr_str("stringWithSelector"));
    jr_tpop(jfm);
    GDParameterFactory__uset_SCENE_NAME(this, jr_str("sceneName"));
    jr_tpop(jfm);
    GDParameterFactory__uset_OBJECT_POINT_NAME(this, jr_str("objectPointName"));
    jr_tpop(jfm);
    GDParameterFactory__uset_OBJECT_ANIMATION_NAME(this, jr_str("objectAnimationName"));
    jr_tpop(jfm);
    GDParameterFactory__uset_VARIABLE(this, jr_str("variable"));
    jr_tpop(jfm);
    GDParameterFactory__uset_OBJECT_VAR(this, jr_str("objectvar"));
    jr_tpop(jfm);
    GDParameterFactory__uset_GLOBAL_VAR(this, jr_str("globalvar"));
    jr_tpop(jfm);
    GDParameterFactory__uset_SCENE_VAR(this, jr_str("scenevar"));
    jr_tpop(jfm);
    GDParameterFactory__uset_RELATIONAL_OPERATOR(this, jr_str("relationalOperator"));
    jr_tpop(jfm);
    GDParameterFactory__uset_OPERATOR(this, jr_str("operator"));
    jr_tpop(jfm);
    GDParameterFactory__uset_TRUE_OR_FALSE(this, jr_str("trueorfale"));
    jr_tpop(jfm);
    GDParameterFactory__uset_YES_OR_NO(this, jr_str("yesorno"));
    jr_tpop(jfm);
    return 0;
}
GDParameterFactory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDParameterFactory__initFields(this);
}
GDParameterFactory__new_0 :: proc() -> i64 {
    if GDParameterFactory__sinit != 1 { GDParameterFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDParameterFactory, jsize_GDParameterFactory);
    GDParameterFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDParameterFactory__s_getInstance_0 :: proc() -> i64 {
    if GDParameterFactory__sinit != 1 { GDParameterFactory__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDParameterFactory__sget_instance(), jfm); }
    return 0;
}
GDParameterFactory__m_get_1 :: proc(this: i64, p_parameterType: i64) -> i64 {
    l_parameterType: i64 = p_parameterType;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_OBJECT(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDParameterFactory__uget_OBJECT(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_OBJECT_PTR(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDParameterFactory__uget_OBJECT_PTR(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_OBJECT_LIST(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDParameterFactory__uget_OBJECT_LIST(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_OBJECT_LIST_WITHOUT_PICKING(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDParameterFactory__uget_OBJECT_LIST_WITHOUT_PICKING(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_BEHAVIOR(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDParameterFactory__uget_BEHAVIOR(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_NUMBER(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDParameterFactory__uget_NUMBER(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_EXPRESSION(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDParameterFactory__uget_EXPRESSION(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_CAMERA(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDParameterFactory__uget_CAMERA(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_FORCE_MULTIPLIER(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDParameterFactory__uget_FORCE_MULTIPLIER(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_STRING(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDParameterFactory__uget_STRING(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_LAYER(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDParameterFactory__uget_LAYER(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_COLOR(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDParameterFactory__uget_COLOR(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_FILE(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDParameterFactory__uget_FILE(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_JOY_AXIS(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDParameterFactory__uget_JOY_AXIS(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_STRING_WITH_SELECTOR(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDParameterFactory__uget_STRING_WITH_SELECTOR(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_SCENE_NAME(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDParameterFactory__uget_SCENE_NAME(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_OBJECT_POINT_NAME(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDParameterFactory__uget_OBJECT_POINT_NAME(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_OBJECT_ANIMATION_NAME(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDParameterFactory__uget_OBJECT_ANIMATION_NAME(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_VARIABLE(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDParameterFactory__uget_VARIABLE(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_OBJECT_VAR(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDParameterFactory__uget_OBJECT_VAR(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_GLOBAL_VAR(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDParameterFactory__uget_GLOBAL_VAR(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_SCENE_VAR(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDParameterFactory__uget_SCENE_VAR(this), jfm); }
        } else if jr_tv(jt(jb((jx(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_RELATIONAL_OPERATOR(this))) or_break jbody) == 0)), jfm) {
            { return jr_ret(GDParameterFactory__uget_RELATIONAL_OPERATOR(this), jfm); }
        } else {
            jthrow(RuntimeException__new_0());
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDParameterFactory__m_isObject_1 :: proc(this: i64, p_parameterType: i64) -> i64 {
    l_parameterType: i64 = p_parameterType;
    jfm := jr_enter();
        { return jr_tv(jb(jt(jb(jt(jb(jt(jb(l_parameterType == GDParameterFactory__uget_OBJECT(this))) || jt(jb(l_parameterType == GDParameterFactory__uget_OBJECT_PTR(this))))) || jt(jb(l_parameterType == GDParameterFactory__uget_OBJECT_LIST(this))))) || jt(jb(l_parameterType == GDParameterFactory__uget_OBJECT_LIST_WITHOUT_PICKING(this)))), jfm); }
    return 0;
}
GDParameterFactory__m_isBehavior_1 :: proc(this: i64, p_parameterType: i64) -> i64 {
    l_parameterType: i64 = p_parameterType;
    jfm := jr_enter();
        { return jr_tv(jb(l_parameterType == GDParameterFactory__uget_BEHAVIOR(this)), jfm); }
    return 0;
}
GDParameterFactory__m_isExpression_2 :: proc(this: i64, p_type: i64, p_parameterType: i64) -> i64 {
    l_type: i64 = p_type;
    l_parameterType: i64 = p_parameterType;
    jfm := jr_enter();
        if jr_tv(jt(jb(l_type == GDParameterFactory__uget_NUMBER(this))), jfm) {
            { return jr_tv(jb(jt(jb(jt(jb(l_parameterType == GDParameterFactory__uget_EXPRESSION(this))) || jt(jb(l_parameterType == GDParameterFactory__uget_CAMERA(this))))) || jt(jb(l_parameterType == GDParameterFactory__uget_FORCE_MULTIPLIER(this)))), jfm); }
        } else if jr_tv(jt(jb(l_type == jr_str("string"))), jfm) {
            { return jr_tv(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(l_parameterType == GDParameterFactory__uget_STRING(this))) || jt(jb(l_parameterType == GDParameterFactory__uget_LAYER(this))))) || jt(jb(l_parameterType == GDParameterFactory__uget_COLOR(this))))) || jt(jb(l_parameterType == GDParameterFactory__uget_FILE(this))))) || jt(jb(l_parameterType == GDParameterFactory__uget_JOY_AXIS(this))))) || jt(jb(l_parameterType == GDParameterFactory__uget_STRING_WITH_SELECTOR(this))))) || jt(jb(l_parameterType == GDParameterFactory__uget_SCENE_NAME(this))))) || jt(jb(l_parameterType == GDParameterFactory__uget_OBJECT_POINT_NAME(this))))) || jt(jb(l_parameterType == GDParameterFactory__uget_OBJECT_ANIMATION_NAME(this)))), jfm); }
        } else if jr_tv(jt(jb(l_type == GDParameterFactory__uget_VARIABLE(this))), jfm) {
            { return jr_tv(jb(jt(jb(jt(jb(l_parameterType == GDParameterFactory__uget_OBJECT_VAR(this))) || jt(jb(l_parameterType == GDParameterFactory__uget_GLOBAL_VAR(this))))) || jt(jb(l_parameterType == GDParameterFactory__uget_SCENE_VAR(this)))), jfm); }
        }
        { return 0; }
    return 0;
}

