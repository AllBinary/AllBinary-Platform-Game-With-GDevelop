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

// jclass GDGameNeededTouchButtonsBuilder extends Object
GDGameNeededTouchButtonsBuilder__sinit: i64 = 0;
GDGameNeededTouchButtonsBuilder__clinit :: proc() -> i64 {
    if GDGameNeededTouchButtonsBuilder__sinit != 0 { return jr_classInitAgain(GDGameNeededTouchButtonsBuilder__sinit, "org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder"); }
    GDGameNeededTouchButtonsBuilder__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDGameNeededTouchButtonsBuilder__sinit = 2; }
    return 0;
}
GDGameNeededTouchButtonsBuilder__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDGameNeededTouchButtonsBuilder__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDGameNeededTouchButtonsBuilder__initFields(this);
}
GDGameNeededTouchButtonsBuilder__new_0 :: proc() -> i64 {
    if GDGameNeededTouchButtonsBuilder__sinit != 1 { GDGameNeededTouchButtonsBuilder__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGameNeededTouchButtonsBuilder, jsize_GDGameNeededTouchButtonsBuilder);
    GDGameNeededTouchButtonsBuilder__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameNeededTouchButtonsBuilder__s_getInstance_1 :: proc(p_sensorGameUpdateProcessor: i64) -> i64 {
    if GDGameNeededTouchButtonsBuilder__sinit != 1 { GDGameNeededTouchButtonsBuilder__clinit(); if jexc != 0 { return 0; } }
    l_sensorGameUpdateProcessor: i64 = p_sensorGameUpdateProcessor;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_isAnySensor_0(l_sensorGameUpdateProcessor)) or_break jbody)), jfm) {
            { return jr_ret(GDGameNeededWithSensorTouchButtonsBuilder__new_0(), jfm); }
        } else if jr_tv(jt((jx(jm_isMultiTouch_0((jx(TouchScreenFactory__s_getInstance_0()) or_break jbody))) or_break jbody)), jfm) {
            { return jr_ret(GDGameNeededMultiTouchButtonsBuilder__new_0(), jfm); }
        } else {
            { return jr_ret(GDGameNeededMultiTouchButtonsBuilder__new_0(), jfm); }
        }
    }
    return 0;
}

