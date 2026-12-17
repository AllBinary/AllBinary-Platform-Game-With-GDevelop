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
// jpackage org.allbinary.game.layer

// jclass GDIndividualAnimationBehaviorFactory extends GDAnimationBehaviorBaseFactory
GDIndividualAnimationBehaviorFactory__sinit: i64 = 0;
GDIndividualAnimationBehaviorFactory__sv_instance: i64 = 0;
GDIndividualAnimationBehaviorFactory__sget_instance :: proc() -> i64 { GDIndividualAnimationBehaviorFactory__clinit(); return GDIndividualAnimationBehaviorFactory__sv_instance; }
GDIndividualAnimationBehaviorFactory__sset_instance :: proc(v: i64) -> i64 { GDIndividualAnimationBehaviorFactory__clinit(); GDIndividualAnimationBehaviorFactory__sv_instance = v; return v; }
GDIndividualAnimationBehaviorFactory__clinit :: proc() -> i64 {
    if GDIndividualAnimationBehaviorFactory__sinit != 0 { return 0; }
    GDIndividualAnimationBehaviorFactory__sinit = 1;
    GDAnimationBehaviorBaseFactory__clinit();
    GDIndividualAnimationBehaviorFactory__sv_instance = GDIndividualAnimationBehaviorFactory__new_0();
    return 0;
}
GDIndividualAnimationBehaviorFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDIndividualAnimationBehaviorFactory__init_0 :: proc(this: i64) -> i64 {
    GDAnimationBehaviorBaseFactory__init_0(this);
    if jexc != 0 { return 0; }
    return GDIndividualAnimationBehaviorFactory__initFields(this);
}
GDIndividualAnimationBehaviorFactory__new_0 :: proc() -> i64 {
    GDIndividualAnimationBehaviorFactory__clinit();
    this := jnew(jcid_GDIndividualAnimationBehaviorFactory, jsize_GDIndividualAnimationBehaviorFactory);
    GDIndividualAnimationBehaviorFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDIndividualAnimationBehaviorFactory__s_getInstance_0 :: proc() -> i64 {
    GDIndividualAnimationBehaviorFactory__clinit();
        { return GDIndividualAnimationBehaviorFactory__sget_instance(); }
    return 0;
}
GDIndividualAnimationBehaviorFactory__m_create_0 :: proc(this: i64) -> i64 {
        { return GDIndividualAnimationBehavior__new_0(); }
    return 0;
}

