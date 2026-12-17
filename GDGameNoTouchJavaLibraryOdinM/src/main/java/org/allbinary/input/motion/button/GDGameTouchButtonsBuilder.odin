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
// jimport org.allbinary.input.motion.button.BaseTouchInput
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.communication.log.LogFactory
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.input.gyro.SensorGameUpdateProcessor

// jclass GDGameTouchButtonsBuilder extends BaseTouchInput
// jfield GDGameTouchButtonsBuilder logUtil
GDGameTouchButtonsBuilder__sinit: i64 = 0;
GDGameTouchButtonsBuilder__sv_instance: i64 = 0;
GDGameTouchButtonsBuilder__sget_instance :: proc() -> i64 { GDGameTouchButtonsBuilder__clinit(); return GDGameTouchButtonsBuilder__sv_instance; }
GDGameTouchButtonsBuilder__sset_instance :: proc(v: i64) -> i64 { GDGameTouchButtonsBuilder__clinit(); GDGameTouchButtonsBuilder__sv_instance = v; return v; }
GDGameTouchButtonsBuilder__clinit :: proc() -> i64 {
    if GDGameTouchButtonsBuilder__sinit != 0 { return 0; }
    GDGameTouchButtonsBuilder__sinit = 1;
    BaseTouchInput__clinit();
    GDGameTouchButtonsBuilder__sv_instance = GDGameTouchButtonsBuilder__new_0();
    return 0;
}
GDGameTouchButtonsBuilder__initFields :: proc(this: i64) -> i64 {
    GDGameTouchButtonsBuilder__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDGameTouchButtonsBuilder__init_0 :: proc(this: i64) -> i64 {
    BaseTouchInput__init_0(this);
    if jexc != 0 { return 0; }
    return GDGameTouchButtonsBuilder__initFields(this);
}
GDGameTouchButtonsBuilder__new_0 :: proc() -> i64 {
    GDGameTouchButtonsBuilder__clinit();
    this := jnew(jcid_GDGameTouchButtonsBuilder, jsize_GDGameTouchButtonsBuilder);
    GDGameTouchButtonsBuilder__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameTouchButtonsBuilder__s_getInstance_1 :: proc(p_sensorGameUpdateProcessor: i64) -> i64 {
    GDGameTouchButtonsBuilder__clinit();
    l_sensorGameUpdateProcessor: i64 = p_sensorGameUpdateProcessor;
        { return GDGameTouchButtonsBuilder__sget_instance(); }
    return 0;
}
GDGameTouchButtonsBuilder__m_build_0 :: proc(this: i64) -> i64 {
        jm_putF_3(GDGameTouchButtonsBuilder__uget_logUtil(this), jgetf_START(GDGameTouchButtonsBuilder__uget_commonStrings(this)), this, jr_str("build"));
        if jexc != 0 { return 0; }
    return 0;
}

