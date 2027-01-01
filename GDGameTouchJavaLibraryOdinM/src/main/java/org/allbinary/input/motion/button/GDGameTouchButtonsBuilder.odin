/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.input.motion.button
// jimport org.allbinary.input.gyro.SensorGameUpdateProcessor

// jclass GDGameTouchButtonsBuilder extends Object
GDGameTouchButtonsBuilder__sinit: i64 = 0;
GDGameTouchButtonsBuilder__clinit :: proc() -> i64 {
    if GDGameTouchButtonsBuilder__sinit != 0 { return jr_classInitAgain(GDGameTouchButtonsBuilder__sinit, "org.allbinary.input.motion.button.GDGameTouchButtonsBuilder"); }
    GDGameTouchButtonsBuilder__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDGameTouchButtonsBuilder__sinit = 2; }
    return 0;
}
GDGameTouchButtonsBuilder__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDGameTouchButtonsBuilder__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDGameTouchButtonsBuilder__initFields(this);
}
GDGameTouchButtonsBuilder__new_0 :: proc() -> i64 {
    if GDGameTouchButtonsBuilder__sinit != 1 { GDGameTouchButtonsBuilder__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGameTouchButtonsBuilder, jsize_GDGameTouchButtonsBuilder);
    GDGameTouchButtonsBuilder__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameTouchButtonsBuilder__s_getInstance_1 :: proc(p_sensorGameUpdateProcessor: i64) -> i64 {
    if GDGameTouchButtonsBuilder__sinit != 1 { GDGameTouchButtonsBuilder__clinit(); if jexc != 0 { return 0; } }
    l_sensorGameUpdateProcessor: i64 = p_sensorGameUpdateProcessor;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_isAnySensor_0(l_sensorGameUpdateProcessor)) or_break jbody)), jfm) {
            { return jr_ret(GDGameWithSensorTouchButtonsBuilder__new_0(), jfm); }
        } else if jr_tv(jt((jx(jm_isMultiTouch_0((jx(TouchScreenFactory__s_getInstance_0()) or_break jbody))) or_break jbody)), jfm) {
            { return jr_ret(GDGameMultiTouchButtonsBuilder__new_0(), jfm); }
        } else {
            { return jr_ret(GDGameMultiTouchButtonsBuilder__new_0(), jfm); }
        }
    }
    return 0;
}

