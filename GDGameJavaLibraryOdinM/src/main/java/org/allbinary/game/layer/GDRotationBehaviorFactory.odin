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

// jclass GDRotationBehaviorFactory extends GDAnimationBehaviorBaseFactory
GDRotationBehaviorFactory__sinit: i64 = 0;
GDRotationBehaviorFactory__sv_instance: i64 = 0;
GDRotationBehaviorFactory__sget_instance :: proc() -> i64 { GDRotationBehaviorFactory__clinit(); return GDRotationBehaviorFactory__sv_instance; }
GDRotationBehaviorFactory__sset_instance :: proc(v: i64) -> i64 { GDRotationBehaviorFactory__clinit(); GDRotationBehaviorFactory__sv_instance = v; return v; }
GDRotationBehaviorFactory__clinit :: proc() -> i64 {
    if GDRotationBehaviorFactory__sinit != 0 { return 0; }
    GDRotationBehaviorFactory__sinit = 1;
    GDAnimationBehaviorBaseFactory__clinit();
    GDRotationBehaviorFactory__sv_instance = GDRotationBehaviorFactory__new_0();
    return 0;
}
GDRotationBehaviorFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDRotationBehaviorFactory__init_0 :: proc(this: i64) -> i64 {
    GDAnimationBehaviorBaseFactory__init_0(this);
    if jexc != 0 { return 0; }
    return GDRotationBehaviorFactory__initFields(this);
}
GDRotationBehaviorFactory__new_0 :: proc() -> i64 {
    GDRotationBehaviorFactory__clinit();
    this := jnew(jcid_GDRotationBehaviorFactory, jsize_GDRotationBehaviorFactory);
    GDRotationBehaviorFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDRotationBehaviorFactory__s_getInstance_0 :: proc() -> i64 {
    GDRotationBehaviorFactory__clinit();
        { return GDRotationBehaviorFactory__sget_instance(); }
    return 0;
}
GDRotationBehaviorFactory__m_create_0 :: proc(this: i64) -> i64 {
        { return GDRotationBehavior__new_0(); }
    return 0;
}

