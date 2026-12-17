/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

// jclass GDTwodBehavior2 extends GDTwodBehavior
// jfield GDTwodBehavior2 rotationRemainder
GDTwodBehavior2__sinit: i64 = 0;
GDTwodBehavior2__clinit :: proc() -> i64 {
    if GDTwodBehavior2__sinit != 0 { return 0; }
    GDTwodBehavior2__sinit = 1;
    GDTwodBehavior__clinit();
    return 0;
}
GDTwodBehavior2__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDTwodBehavior2__init_1 :: proc(this: i64, p_animationBehavior: i64) -> i64 {
    l_animationBehavior: i64 = p_animationBehavior;
        GDTwodBehavior__init_1(this, l_animationBehavior);
        if jexc != 0 { return 0; }
        GDTwodBehavior2__initFields(this);
    return 0;
}
GDTwodBehavior2__new_1 :: proc(p_animationBehavior: i64) -> i64 {
    GDTwodBehavior2__clinit();
    this := jnew(jcid_GDTwodBehavior2, jsize_GDTwodBehavior2);
    GDTwodBehavior2__init_1(this, p_animationBehavior);
    if jexc != 0 { return 0; }
    return this;
}

