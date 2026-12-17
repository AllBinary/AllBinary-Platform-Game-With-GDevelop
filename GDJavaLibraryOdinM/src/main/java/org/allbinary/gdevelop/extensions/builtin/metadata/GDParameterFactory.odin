// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.extensions.builtin.metadata

// jclass GDParameterFactory extends Object
// jfield GDParameterFactory OBJECT OBJECT_PTR OBJECT_LIST OBJECT_LIST_WITHOUT_PICKING BEHAVIOR NUMBER EXPRESSION CAMERA FORCE_MULTIPLIER STRING LAYER COLOR FILE JOY_AXIS STRING_WITH_SELECTOR SCENE_NAME OBJECT_POINT_NAME OBJECT_ANIMATION_NAME VARIABLE OBJECT_VAR GLOBAL_VAR SCENE_VAR RELATIONAL_OPERATOR OPERATOR TRUE_OR_FALSE YES_OR_NO
GDParameterFactory__sinit: i64 = 0;
GDParameterFactory__sv_instance: i64 = 0;
GDParameterFactory__sget_instance :: proc() -> i64 { GDParameterFactory__clinit(); return GDParameterFactory__sv_instance; }
GDParameterFactory__sset_instance :: proc(v: i64) -> i64 { GDParameterFactory__clinit(); GDParameterFactory__sv_instance = v; return v; }
GDParameterFactory__clinit :: proc() -> i64 {
    if GDParameterFactory__sinit != 0 { return 0; }
    GDParameterFactory__sinit = 1;
    Object__clinit();
    GDParameterFactory__sv_instance = GDParameterFactory__new_0();
    return 0;
}
GDParameterFactory__initFields :: proc(this: i64) -> i64 {
    GDParameterFactory__uset_OBJECT(this, jr_str("anyType"));
    if jexc != 0 { return 0; }
    GDParameterFactory__uset_OBJECT_PTR(this, jr_str("objectPtr"));
    if jexc != 0 { return 0; }
    GDParameterFactory__uset_OBJECT_LIST(this, jr_str("objectList"));
    if jexc != 0 { return 0; }
    GDParameterFactory__uset_OBJECT_LIST_WITHOUT_PICKING(this, jr_str("objectListWithoutPicking"));
    if jexc != 0 { return 0; }
    GDParameterFactory__uset_BEHAVIOR(this, jr_str("behavior"));
    if jexc != 0 { return 0; }
    GDParameterFactory__uset_NUMBER(this, jr_str("number"));
    if jexc != 0 { return 0; }
    GDParameterFactory__uset_EXPRESSION(this, jr_str("expression"));
    if jexc != 0 { return 0; }
    GDParameterFactory__uset_CAMERA(this, jr_str("camera"));
    if jexc != 0 { return 0; }
    GDParameterFactory__uset_FORCE_MULTIPLIER(this, jr_str("forceMultiplier"));
    if jexc != 0 { return 0; }
    GDParameterFactory__uset_STRING(this, jr_str("string"));
    if jexc != 0 { return 0; }
    GDParameterFactory__uset_LAYER(this, jr_str("layer"));
    if jexc != 0 { return 0; }
    GDParameterFactory__uset_COLOR(this, jr_str("color"));
    if jexc != 0 { return 0; }
    GDParameterFactory__uset_FILE(this, jr_str("file"));
    if jexc != 0 { return 0; }
    GDParameterFactory__uset_JOY_AXIS(this, jr_str("joyaxis"));
    if jexc != 0 { return 0; }
    GDParameterFactory__uset_STRING_WITH_SELECTOR(this, jr_str("stringWithSelector"));
    if jexc != 0 { return 0; }
    GDParameterFactory__uset_SCENE_NAME(this, jr_str("sceneName"));
    if jexc != 0 { return 0; }
    GDParameterFactory__uset_OBJECT_POINT_NAME(this, jr_str("objectPointName"));
    if jexc != 0 { return 0; }
    GDParameterFactory__uset_OBJECT_ANIMATION_NAME(this, jr_str("objectAnimationName"));
    if jexc != 0 { return 0; }
    GDParameterFactory__uset_VARIABLE(this, jr_str("variable"));
    if jexc != 0 { return 0; }
    GDParameterFactory__uset_OBJECT_VAR(this, jr_str("objectvar"));
    if jexc != 0 { return 0; }
    GDParameterFactory__uset_GLOBAL_VAR(this, jr_str("globalvar"));
    if jexc != 0 { return 0; }
    GDParameterFactory__uset_SCENE_VAR(this, jr_str("scenevar"));
    if jexc != 0 { return 0; }
    GDParameterFactory__uset_RELATIONAL_OPERATOR(this, jr_str("relationalOperator"));
    if jexc != 0 { return 0; }
    GDParameterFactory__uset_OPERATOR(this, jr_str("operator"));
    if jexc != 0 { return 0; }
    GDParameterFactory__uset_TRUE_OR_FALSE(this, jr_str("trueorfale"));
    if jexc != 0 { return 0; }
    GDParameterFactory__uset_YES_OR_NO(this, jr_str("yesorno"));
    if jexc != 0 { return 0; }
    return 0;
}
GDParameterFactory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDParameterFactory__initFields(this);
}
GDParameterFactory__new_0 :: proc() -> i64 {
    GDParameterFactory__clinit();
    this := jnew(jcid_GDParameterFactory, jsize_GDParameterFactory);
    GDParameterFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDParameterFactory__s_getInstance_0 :: proc() -> i64 {
    GDParameterFactory__clinit();
        { return GDParameterFactory__sget_instance(); }
    return 0;
}
GDParameterFactory__m_get_1 :: proc(this: i64, p_parameterType: i64) -> i64 {
    l_parameterType: i64 = p_parameterType;
        if jt(jb(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_OBJECT(this)) == 0)) {
            { return GDParameterFactory__uget_OBJECT(this); }
        } else if jt(jb(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_OBJECT_PTR(this)) == 0)) {
            { return GDParameterFactory__uget_OBJECT_PTR(this); }
        } else if jt(jb(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_OBJECT_LIST(this)) == 0)) {
            { return GDParameterFactory__uget_OBJECT_LIST(this); }
        } else if jt(jb(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_OBJECT_LIST_WITHOUT_PICKING(this)) == 0)) {
            { return GDParameterFactory__uget_OBJECT_LIST_WITHOUT_PICKING(this); }
        } else if jt(jb(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_BEHAVIOR(this)) == 0)) {
            { return GDParameterFactory__uget_BEHAVIOR(this); }
        } else if jt(jb(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_NUMBER(this)) == 0)) {
            { return GDParameterFactory__uget_NUMBER(this); }
        } else if jt(jb(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_EXPRESSION(this)) == 0)) {
            { return GDParameterFactory__uget_EXPRESSION(this); }
        } else if jt(jb(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_CAMERA(this)) == 0)) {
            { return GDParameterFactory__uget_CAMERA(this); }
        } else if jt(jb(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_FORCE_MULTIPLIER(this)) == 0)) {
            { return GDParameterFactory__uget_FORCE_MULTIPLIER(this); }
        } else if jt(jb(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_STRING(this)) == 0)) {
            { return GDParameterFactory__uget_STRING(this); }
        } else if jt(jb(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_LAYER(this)) == 0)) {
            { return GDParameterFactory__uget_LAYER(this); }
        } else if jt(jb(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_COLOR(this)) == 0)) {
            { return GDParameterFactory__uget_COLOR(this); }
        } else if jt(jb(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_FILE(this)) == 0)) {
            { return GDParameterFactory__uget_FILE(this); }
        } else if jt(jb(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_JOY_AXIS(this)) == 0)) {
            { return GDParameterFactory__uget_JOY_AXIS(this); }
        } else if jt(jb(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_STRING_WITH_SELECTOR(this)) == 0)) {
            { return GDParameterFactory__uget_STRING_WITH_SELECTOR(this); }
        } else if jt(jb(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_SCENE_NAME(this)) == 0)) {
            { return GDParameterFactory__uget_SCENE_NAME(this); }
        } else if jt(jb(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_OBJECT_POINT_NAME(this)) == 0)) {
            { return GDParameterFactory__uget_OBJECT_POINT_NAME(this); }
        } else if jt(jb(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_OBJECT_ANIMATION_NAME(this)) == 0)) {
            { return GDParameterFactory__uget_OBJECT_ANIMATION_NAME(this); }
        } else if jt(jb(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_VARIABLE(this)) == 0)) {
            { return GDParameterFactory__uget_VARIABLE(this); }
        } else if jt(jb(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_OBJECT_VAR(this)) == 0)) {
            { return GDParameterFactory__uget_OBJECT_VAR(this); }
        } else if jt(jb(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_GLOBAL_VAR(this)) == 0)) {
            { return GDParameterFactory__uget_GLOBAL_VAR(this); }
        } else if jt(jb(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_SCENE_VAR(this)) == 0)) {
            { return GDParameterFactory__uget_SCENE_VAR(this); }
        } else if jt(jb(jm_compareTo_1(l_parameterType, GDParameterFactory__uget_RELATIONAL_OPERATOR(this)) == 0)) {
            { return GDParameterFactory__uget_RELATIONAL_OPERATOR(this); }
        } else {
            jthrow(RuntimeException__new_0());
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDParameterFactory__m_isObject_1 :: proc(this: i64, p_parameterType: i64) -> i64 {
    l_parameterType: i64 = p_parameterType;
        { return jb(jt(jb(jt(jb(jt(jb(l_parameterType == GDParameterFactory__uget_OBJECT(this))) || jt(jb(l_parameterType == GDParameterFactory__uget_OBJECT_PTR(this))))) || jt(jb(l_parameterType == GDParameterFactory__uget_OBJECT_LIST(this))))) || jt(jb(l_parameterType == GDParameterFactory__uget_OBJECT_LIST_WITHOUT_PICKING(this)))); }
    return 0;
}
GDParameterFactory__m_isBehavior_1 :: proc(this: i64, p_parameterType: i64) -> i64 {
    l_parameterType: i64 = p_parameterType;
        { return jb(l_parameterType == GDParameterFactory__uget_BEHAVIOR(this)); }
    return 0;
}
GDParameterFactory__m_isExpression_2 :: proc(this: i64, p_type: i64, p_parameterType: i64) -> i64 {
    l_type: i64 = p_type;
    l_parameterType: i64 = p_parameterType;
        if jt(jb(l_type == GDParameterFactory__uget_NUMBER(this))) {
            { return jb(jt(jb(jt(jb(l_parameterType == GDParameterFactory__uget_EXPRESSION(this))) || jt(jb(l_parameterType == GDParameterFactory__uget_CAMERA(this))))) || jt(jb(l_parameterType == GDParameterFactory__uget_FORCE_MULTIPLIER(this)))); }
        } else if jt(jb(l_type == jr_str("string"))) {
            { return jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(l_parameterType == GDParameterFactory__uget_STRING(this))) || jt(jb(l_parameterType == GDParameterFactory__uget_LAYER(this))))) || jt(jb(l_parameterType == GDParameterFactory__uget_COLOR(this))))) || jt(jb(l_parameterType == GDParameterFactory__uget_FILE(this))))) || jt(jb(l_parameterType == GDParameterFactory__uget_JOY_AXIS(this))))) || jt(jb(l_parameterType == GDParameterFactory__uget_STRING_WITH_SELECTOR(this))))) || jt(jb(l_parameterType == GDParameterFactory__uget_SCENE_NAME(this))))) || jt(jb(l_parameterType == GDParameterFactory__uget_OBJECT_POINT_NAME(this))))) || jt(jb(l_parameterType == GDParameterFactory__uget_OBJECT_ANIMATION_NAME(this)))); }
        } else if jt(jb(l_type == GDParameterFactory__uget_VARIABLE(this))) {
            { return jb(jt(jb(jt(jb(l_parameterType == GDParameterFactory__uget_OBJECT_VAR(this))) || jt(jb(l_parameterType == GDParameterFactory__uget_GLOBAL_VAR(this))))) || jt(jb(l_parameterType == GDParameterFactory__uget_SCENE_VAR(this)))); }
        }
        { return 0; }
    return 0;
}

