// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer.form
// jimport org.allbinary.game.input.GameKey
// jimport org.allbinary.game.input.GameKeyFactory
// jimport org.allbinary.game.layer.GDAnimationBehaviorBase
// jimport org.allbinary.input.motion.gesture.observer.MotionGestureEvent

// jclass GDItemAnimationBehavior extends GDAnimationBehaviorBase
// jfield GDItemAnimationBehavior gameKeyFactory hasFocus
GDItemAnimationBehavior__sinit: i64 = 0;
GDItemAnimationBehavior__clinit :: proc() -> i64 {
    if GDItemAnimationBehavior__sinit != 0 { return 0; }
    GDItemAnimationBehavior__sinit = 1;
    GDAnimationBehaviorBase__clinit();
    return 0;
}
GDItemAnimationBehavior__initFields :: proc(this: i64) -> i64 {
    GDItemAnimationBehavior__uset_gameKeyFactory(this, GameKeyFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDItemAnimationBehavior__init_0 :: proc(this: i64) -> i64 {
    GDAnimationBehaviorBase__init_0(this);
    if jexc != 0 { return 0; }
    return GDItemAnimationBehavior__initFields(this);
}
GDItemAnimationBehavior__new_0 :: proc() -> i64 {
    GDItemAnimationBehavior__clinit();
    this := jnew(jcid_GDItemAnimationBehavior, jsize_GDItemAnimationBehavior);
    GDItemAnimationBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDItemAnimationBehavior__m_select_2 :: proc(this: i64, p_gameKey: i64, p_keyCode: i64) -> i64 {
    l_gameKey: i64 = p_gameKey;
    l_keyCode: i64 = p_keyCode;
        { return 0; }
    return 0;
}
GDItemAnimationBehavior__m_onMotionGestureEvent_1 :: proc(this: i64, p_motionGestureEvent: i64) -> i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    return 0;
}
GDItemAnimationBehavior__m_keyPressed_1 :: proc(this: i64, p_keyCode: i64) -> i64 {
    l_keyCode: i64 = p_keyCode;
    return 0;
}
GDItemAnimationBehavior__m_isFocusable_0 :: proc(this: i64) -> i64 {
        { return 1; }
    return 0;
}
GDItemAnimationBehavior__m_setFocus_1 :: proc(this: i64, p_hasFocus: i64) -> i64 {
    l_hasFocus: i64 = p_hasFocus;
        GDItemAnimationBehavior__uset_hasFocus(this, l_hasFocus);
    return 0;
}
GDItemAnimationBehavior__m_hasFocus_0 :: proc(this: i64) -> i64 {
        { return GDItemAnimationBehavior__uget_hasFocus(this); }
    return 0;
}
GDItemAnimationBehavior__m_traverse_4 :: proc(this: i64, p_gameKeyCode: i64, p_top: i64, p_bottom: i64, p_action: i64) -> i64 {
    l_gameKeyCode: i64 = p_gameKeyCode;
    l_top: i64 = p_top;
    l_bottom: i64 = p_bottom;
    l_action: i64 = p_action;
        { return 0; }
    return 0;
}

