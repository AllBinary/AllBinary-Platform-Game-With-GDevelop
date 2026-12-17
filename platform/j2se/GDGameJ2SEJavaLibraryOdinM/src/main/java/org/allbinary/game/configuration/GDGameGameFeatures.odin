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
GDGameGameFeatures__sinit: i64 = 0;
GDGameGameFeatures__clinit :: proc() -> i64 {
    if GDGameGameFeatures__sinit != 0 { return 0; }
    GDGameGameFeatures__sinit = 1;
    Object__clinit();
    return 0;
}
GDGameGameFeatures__initFields :: proc(this: i64) -> i64 {
    GDGameGameFeatures__uset_GRAPHICS_OPTIONS(this, jr_str("Graphics Options"));
    if jexc != 0 { return 0; }
    return 0;
}
GDGameGameFeatures__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDGameGameFeatures__initFields(this);
    return 0;
}
GDGameGameFeatures__new_0 :: proc() -> i64 {
    GDGameGameFeatures__clinit();
    this := jnew(jcid_GDGameGameFeatures, jsize_GDGameGameFeatures);
    GDGameGameFeatures__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameGameFeatures__m_init_0 :: proc(this: i64) -> i64 {
        l_sensorFeatureFactory: i64 = SensorFeatureFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_gameFeatureFactory: i64 = GameFeatureFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_gameConfigurationSingleton: i64 = GameConfigurationSingleton__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_gameConfigurationCentral: i64 = GameConfigurationCentral__s_getInstance_0();
        if jexc != 0 { return 0; }
        jm_add_1(l_gameConfigurationSingleton, jgetf_VIBRATION(l_gameConfigurationCentral));
        if jexc != 0 { return 0; }
        jm_add_1(l_gameConfigurationSingleton, jgetf_ORIENTATION(l_gameConfigurationCentral));
        if jexc != 0 { return 0; }
        jm_add_1(l_gameConfigurationSingleton, jgetf_SPEED(l_gameConfigurationCentral));
        if jexc != 0 { return 0; }
        l_multipleList: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        jm_add_1(l_multipleList, jgetf_SOUND(l_gameFeatureFactory));
        if jexc != 0 { return 0; }
        jm_add_1(l_multipleList, jgetf_SCREEN_SHAKE(l_gameFeatureFactory));
        if jexc != 0 { return 0; }
        jm_add_2(GameFeatureChoiceGroups__s_getMultipleInstance_0(), GDGameGameFeatures__uget_GRAPHICS_OPTIONS(this), l_multipleList);
        if jexc != 0 { return 0; }
    return 0;
}

