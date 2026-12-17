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
// jpackage org.allbinary.game.init
// jimport org.allbinary.game.resource.ResourceInitialization
// jimport org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
// jimport javax.microedition.lcdui.CommandListener
// jimport org.allbinary.game.configuration.GDGameGameFeatures
// jimport org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

// jclass J2MEGDGameStaticInitializer extends GDGameStaticInitializer
// jfield J2MEGDGameStaticInitializer platformGameInitialized
J2MEGDGameStaticInitializer__sinit: i64 = 0;
J2MEGDGameStaticInitializer__clinit :: proc() -> i64 {
    if J2MEGDGameStaticInitializer__sinit != 0 { return 0; }
    J2MEGDGameStaticInitializer__sinit = 1;
    GDGameStaticInitializer__clinit();
    return 0;
}
J2MEGDGameStaticInitializer__initFields :: proc(this: i64) -> i64 {
    return 0;
}
J2MEGDGameStaticInitializer__init_2 :: proc(this: i64, p_resourceInitializationArray: i64, p_portion: i64) -> i64 {
    l_resourceInitializationArray: i64 = p_resourceInitializationArray;
    l_portion: i64 = p_portion;
        GDGameStaticInitializer__init_2(this, l_resourceInitializationArray, l_portion);
        if jexc != 0 { return 0; }
        J2MEGDGameStaticInitializer__initFields(this);
    return 0;
}
J2MEGDGameStaticInitializer__new_2 :: proc(p_resourceInitializationArray: i64, p_portion: i64) -> i64 {
    J2MEGDGameStaticInitializer__clinit();
    this := jnew(jcid_J2MEGDGameStaticInitializer, jsize_J2MEGDGameStaticInitializer);
    J2MEGDGameStaticInitializer__init_2(this, p_resourceInitializationArray, p_portion);
    if jexc != 0 { return 0; }
    return this;
}
J2MEGDGameStaticInitializer__m_initKey_1 :: proc(this: i64, p_portion: i64) -> i64 {
    l_portion: i64 = p_portion;
        GDGameStaticInitializer__m_initKey_1(this, l_portion);
        if jexc != 0 { return 0; }
    return 0;
}
J2MEGDGameStaticInitializer__m_init_3 :: proc(this: i64, p_abeClientInformation: i64, p_commandListener: i64, p_level: i64) -> i64 {
    l_abeClientInformation: i64 = p_abeClientInformation;
    l_commandListener: i64 = p_commandListener;
    l_level: i64 = p_level;
        GDGameStaticInitializer__m_init_3(this, l_abeClientInformation, l_commandListener, l_level);
        if jexc != 0 { return 0; }
        if jt(jm_isPlatformGameInitialized_0(this)) {
            { return 0; }
        }
        jm_setPlatformGameInitialized_1(this, 1);
        if jexc != 0 { return 0; }
        jm_addNormalPortion_2(ProgressCanvasFactory__s_getInstance_0(), 50, jr_str("Game Options"));
        if jexc != 0 { return 0; }
        jm_init_0(GDGameGameFeatures__new_0());
        if jexc != 0 { return 0; }
    return 0;
}
J2MEGDGameStaticInitializer__m_setPlatformGameInitialized_1 :: proc(this: i64, p_platformGameInitialized: i64) -> i64 {
    l_platformGameInitialized: i64 = p_platformGameInitialized;
        J2MEGDGameStaticInitializer__uset_platformGameInitialized(this, l_platformGameInitialized);
    return 0;
}
J2MEGDGameStaticInitializer__m_isPlatformGameInitialized_0 :: proc(this: i64) -> i64 {
        { return J2MEGDGameStaticInitializer__uget_platformGameInitialized(this); }
    return 0;
}

