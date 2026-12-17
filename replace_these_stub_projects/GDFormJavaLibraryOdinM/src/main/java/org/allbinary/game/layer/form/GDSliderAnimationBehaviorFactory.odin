/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// jpackage org.allbinary.game.layer.form
// jimport org.allbinary.game.layer.GDAnimationBehaviorBase
// jimport org.allbinary.game.layer.GDAnimationBehaviorBaseFactory

// jclass GDSliderAnimationBehaviorFactory extends GDAnimationBehaviorBaseFactory
GDSliderAnimationBehaviorFactory__sinit: i64 = 0;
GDSliderAnimationBehaviorFactory__sv_instance: i64 = 0;
GDSliderAnimationBehaviorFactory__sget_instance :: proc() -> i64 { GDSliderAnimationBehaviorFactory__clinit(); return GDSliderAnimationBehaviorFactory__sv_instance; }
GDSliderAnimationBehaviorFactory__sset_instance :: proc(v: i64) -> i64 { GDSliderAnimationBehaviorFactory__clinit(); GDSliderAnimationBehaviorFactory__sv_instance = v; return v; }
GDSliderAnimationBehaviorFactory__clinit :: proc() -> i64 {
    if GDSliderAnimationBehaviorFactory__sinit != 0 { return 0; }
    GDSliderAnimationBehaviorFactory__sinit = 1;
    GDAnimationBehaviorBaseFactory__clinit();
    GDSliderAnimationBehaviorFactory__sv_instance = GDSliderAnimationBehaviorFactory__new_0();
    return 0;
}
GDSliderAnimationBehaviorFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDSliderAnimationBehaviorFactory__init_0 :: proc(this: i64) -> i64 {
    GDAnimationBehaviorBaseFactory__init_0(this);
    if jexc != 0 { return 0; }
    return GDSliderAnimationBehaviorFactory__initFields(this);
}
GDSliderAnimationBehaviorFactory__new_0 :: proc() -> i64 {
    GDSliderAnimationBehaviorFactory__clinit();
    this := jnew(jcid_GDSliderAnimationBehaviorFactory, jsize_GDSliderAnimationBehaviorFactory);
    GDSliderAnimationBehaviorFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSliderAnimationBehaviorFactory__s_getInstance_0 :: proc() -> i64 {
    GDSliderAnimationBehaviorFactory__clinit();
        { return GDSliderAnimationBehaviorFactory__sget_instance(); }
    return 0;
}
GDSliderAnimationBehaviorFactory__m_create_0 :: proc(this: i64) -> i64 {
        { return GDSliderAnimationBehavior__new_0(); }
    return 0;
}

