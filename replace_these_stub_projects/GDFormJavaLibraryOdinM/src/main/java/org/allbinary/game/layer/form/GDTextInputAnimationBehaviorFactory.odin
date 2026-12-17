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

// jclass GDTextInputAnimationBehaviorFactory extends GDAnimationBehaviorBaseFactory
GDTextInputAnimationBehaviorFactory__sinit: i64 = 0;
GDTextInputAnimationBehaviorFactory__sv_instance: i64 = 0;
GDTextInputAnimationBehaviorFactory__sget_instance :: proc() -> i64 { GDTextInputAnimationBehaviorFactory__clinit(); return GDTextInputAnimationBehaviorFactory__sv_instance; }
GDTextInputAnimationBehaviorFactory__sset_instance :: proc(v: i64) -> i64 { GDTextInputAnimationBehaviorFactory__clinit(); GDTextInputAnimationBehaviorFactory__sv_instance = v; return v; }
GDTextInputAnimationBehaviorFactory__clinit :: proc() -> i64 {
    if GDTextInputAnimationBehaviorFactory__sinit != 0 { return 0; }
    GDTextInputAnimationBehaviorFactory__sinit = 1;
    GDAnimationBehaviorBaseFactory__clinit();
    GDTextInputAnimationBehaviorFactory__sv_instance = GDTextInputAnimationBehaviorFactory__new_0();
    return 0;
}
GDTextInputAnimationBehaviorFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDTextInputAnimationBehaviorFactory__init_0 :: proc(this: i64) -> i64 {
    GDAnimationBehaviorBaseFactory__init_0(this);
    if jexc != 0 { return 0; }
    return GDTextInputAnimationBehaviorFactory__initFields(this);
}
GDTextInputAnimationBehaviorFactory__new_0 :: proc() -> i64 {
    GDTextInputAnimationBehaviorFactory__clinit();
    this := jnew(jcid_GDTextInputAnimationBehaviorFactory, jsize_GDTextInputAnimationBehaviorFactory);
    GDTextInputAnimationBehaviorFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDTextInputAnimationBehaviorFactory__s_getInstance_0 :: proc() -> i64 {
    GDTextInputAnimationBehaviorFactory__clinit();
        { return GDTextInputAnimationBehaviorFactory__sget_instance(); }
    return 0;
}
GDTextInputAnimationBehaviorFactory__m_create_0 :: proc(this: i64) -> i64 {
        { return GDTextInputAnimationBehavior__new_0(); }
    return 0;
}

