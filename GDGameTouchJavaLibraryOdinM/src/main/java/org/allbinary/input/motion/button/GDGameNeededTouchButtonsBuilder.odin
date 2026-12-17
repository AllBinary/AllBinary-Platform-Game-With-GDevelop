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
    if GDGameNeededTouchButtonsBuilder__sinit != 0 { return 0; }
    GDGameNeededTouchButtonsBuilder__sinit = 1;
    Object__clinit();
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
    GDGameNeededTouchButtonsBuilder__clinit();
    this := jnew(jcid_GDGameNeededTouchButtonsBuilder, jsize_GDGameNeededTouchButtonsBuilder);
    GDGameNeededTouchButtonsBuilder__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameNeededTouchButtonsBuilder__s_getInstance_1 :: proc(p_sensorGameUpdateProcessor: i64) -> i64 {
    GDGameNeededTouchButtonsBuilder__clinit();
    l_sensorGameUpdateProcessor: i64 = p_sensorGameUpdateProcessor;
        if jt(jm_isAnySensor_0(l_sensorGameUpdateProcessor)) {
            { return GDGameNeededWithSensorTouchButtonsBuilder__new_0(); }
        } else if jt(jm_isMultiTouch_0(TouchScreenFactory__s_getInstance_0())) {
            { return GDGameNeededMultiTouchButtonsBuilder__new_0(); }
        } else {
            { return GDGameNeededMultiTouchButtonsBuilder__new_0(); }
        }
    return 0;
}

