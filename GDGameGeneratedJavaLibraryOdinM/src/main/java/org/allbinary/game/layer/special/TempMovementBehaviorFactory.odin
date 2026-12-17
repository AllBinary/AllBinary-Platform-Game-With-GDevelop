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
// jpackage org.allbinary.game.layer.special

// jclass TempMovementBehaviorFactory extends Object
// jfield TempMovementBehaviorFactory movementBehavior
TempMovementBehaviorFactory__sinit: i64 = 0;
TempMovementBehaviorFactory__sv_instance: i64 = 0;
TempMovementBehaviorFactory__sget_instance :: proc() -> i64 { TempMovementBehaviorFactory__clinit(); return TempMovementBehaviorFactory__sv_instance; }
TempMovementBehaviorFactory__sset_instance :: proc(v: i64) -> i64 { TempMovementBehaviorFactory__clinit(); TempMovementBehaviorFactory__sv_instance = v; return v; }
TempMovementBehaviorFactory__clinit :: proc() -> i64 {
    if TempMovementBehaviorFactory__sinit != 0 { return 0; }
    TempMovementBehaviorFactory__sinit = 1;
    Object__clinit();
    TempMovementBehaviorFactory__sv_instance = TempMovementBehaviorFactory__new_0();
    return 0;
}
TempMovementBehaviorFactory__initFields :: proc(this: i64) -> i64 {
    TempMovementBehaviorFactory__uset_movementBehavior(this, TempMovementBehavior__sget_NULL_TEMP_MOVEMENT_BEHAVIOR());
    if jexc != 0 { return 0; }
    return 0;
}
TempMovementBehaviorFactory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return TempMovementBehaviorFactory__initFields(this);
}
TempMovementBehaviorFactory__new_0 :: proc() -> i64 {
    TempMovementBehaviorFactory__clinit();
    this := jnew(jcid_TempMovementBehaviorFactory, jsize_TempMovementBehaviorFactory);
    TempMovementBehaviorFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
TempMovementBehaviorFactory__s_getInstance_0 :: proc() -> i64 {
    TempMovementBehaviorFactory__clinit();
        { return TempMovementBehaviorFactory__sget_instance(); }
    return 0;
}

