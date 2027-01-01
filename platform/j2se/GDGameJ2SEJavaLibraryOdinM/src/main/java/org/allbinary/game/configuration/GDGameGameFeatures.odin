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
// jpackage org.allbinary.game.configuration
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.game.configuration.GameConfigurationCentral
// jimport org.allbinary.game.configuration.GameConfigurationSingleton
// jimport org.allbinary.game.configuration.feature.GameFeatureChoiceGroups
// jimport org.allbinary.game.configuration.feature.GameFeatureFactory
// jimport org.allbinary.game.configuration.feature.SensorFeatureFactory
// jimport org.allbinary.init.InitInterface

// jclass GDGameGameFeatures extends Object implements InitInterface
// jfield GDGameGameFeatures GRAPHICS_OPTIONS
// jref GDGameGameFeatures GRAPHICS_OPTIONS
GDGameGameFeatures__sinit: i64 = 0;
GDGameGameFeatures__clinit :: proc() -> i64 {
    if GDGameGameFeatures__sinit != 0 { return jr_classInitAgain(GDGameGameFeatures__sinit, "org.allbinary.game.configuration.GDGameGameFeatures"); }
    GDGameGameFeatures__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDGameGameFeatures__sinit = 2; }
    return 0;
}
GDGameGameFeatures__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDGameGameFeatures__uset_GRAPHICS_OPTIONS(this, jr_str("Graphics Options"));
    jr_tpop(jfm);
    return 0;
}
GDGameGameFeatures__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDGameGameFeatures__initFields(this);
    return 0;
}
GDGameGameFeatures__new_0 :: proc() -> i64 {
    if GDGameGameFeatures__sinit != 1 { GDGameGameFeatures__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGameGameFeatures, jsize_GDGameGameFeatures);
    GDGameGameFeatures__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameGameFeatures__m_init_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_sensorFeatureFactory: i64 = jr_own(SensorFeatureFactory__s_getInstance_0()); defer jr_ldrop(&l_sensorFeatureFactory);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_gameFeatureFactory: i64 = jr_own(GameFeatureFactory__s_getInstance_0()); defer jr_ldrop(&l_gameFeatureFactory);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_gameConfigurationSingleton: i64 = jr_own(GameConfigurationSingleton__s_getInstance_0()); defer jr_ldrop(&l_gameConfigurationSingleton);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_gameConfigurationCentral: i64 = jr_own(GameConfigurationCentral__s_getInstance_0()); defer jr_ldrop(&l_gameConfigurationCentral);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_add_1(l_gameConfigurationSingleton, (jx(jgetf_VIBRATION(l_gameConfigurationCentral)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_add_1(l_gameConfigurationSingleton, (jx(jgetf_ORIENTATION(l_gameConfigurationCentral)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_add_1(l_gameConfigurationSingleton, (jx(jgetf_SPEED(l_gameConfigurationCentral)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_multipleList: i64 = jr_own(BasicArrayListD__new_0()); defer jr_ldrop(&l_multipleList);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_add_1(l_multipleList, (jx(jgetf_SOUND(l_gameFeatureFactory)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_add_1(l_multipleList, (jx(jgetf_SCREEN_SHAKE(l_gameFeatureFactory)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_add_2((jx(GameFeatureChoiceGroups__s_getMultipleInstance_0()) or_break jbody), GDGameGameFeatures__uget_GRAPHICS_OPTIONS(this), l_multipleList);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

