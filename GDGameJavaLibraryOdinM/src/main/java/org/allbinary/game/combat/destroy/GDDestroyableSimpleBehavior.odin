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
// jpackage org.allbinary.game.combat.destroy
// jimport org.allbinary.game.layer.CollidableCompositeLayer
// jimport org.allbinary.logic.communication.log.LogUtil

// jclass GDDestroyableSimpleBehavior extends DestroyableSimpleBehavior
// jfield GDDestroyableSimpleBehavior logUtil
GDDestroyableSimpleBehavior__sinit: i64 = 0;
GDDestroyableSimpleBehavior__clinit :: proc() -> i64 {
    if GDDestroyableSimpleBehavior__sinit != 0 { return 0; }
    GDDestroyableSimpleBehavior__sinit = 1;
    DestroyableSimpleBehavior__clinit();
    return 0;
}
GDDestroyableSimpleBehavior__initFields :: proc(this: i64) -> i64 {
    GDDestroyableSimpleBehavior__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDDestroyableSimpleBehavior__init_1 :: proc(this: i64, p_ownerLayer: i64) -> i64 {
    l_ownerLayer: i64 = p_ownerLayer;
        DestroyableSimpleBehavior__init_1(this, l_ownerLayer);
        if jexc != 0 { return 0; }
        GDDestroyableSimpleBehavior__initFields(this);
    return 0;
}
GDDestroyableSimpleBehavior__new_1 :: proc(p_ownerLayer: i64) -> i64 {
    GDDestroyableSimpleBehavior__clinit();
    this := jnew(jcid_GDDestroyableSimpleBehavior, jsize_GDDestroyableSimpleBehavior);
    GDDestroyableSimpleBehavior__init_1(this, p_ownerLayer);
    if jexc != 0 { return 0; }
    return this;
}
GDDestroyableSimpleBehavior__m_setDestroyed_1 :: proc(this: i64, p_destroyed: i64) -> i64 {
    l_destroyed: i64 = p_destroyed;
        DestroyableSimpleBehavior__m_setDestroyed_1(this, l_destroyed);
        if jexc != 0 { return 0; }
    return 0;
}

