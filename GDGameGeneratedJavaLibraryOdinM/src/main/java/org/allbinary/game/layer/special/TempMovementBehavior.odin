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

// jclass TempMovementBehavior extends Object
TempMovementBehavior__sinit: i64 = 0;
TempMovementBehavior__sv_NULL_TEMP_MOVEMENT_BEHAVIOR: i64 = 0;
TempMovementBehavior__sget_NULL_TEMP_MOVEMENT_BEHAVIOR :: proc() -> i64 { TempMovementBehavior__clinit(); return TempMovementBehavior__sv_NULL_TEMP_MOVEMENT_BEHAVIOR; }
TempMovementBehavior__sset_NULL_TEMP_MOVEMENT_BEHAVIOR :: proc(v: i64) -> i64 { TempMovementBehavior__clinit(); TempMovementBehavior__sv_NULL_TEMP_MOVEMENT_BEHAVIOR = v; return v; }
TempMovementBehavior__clinit :: proc() -> i64 {
    if TempMovementBehavior__sinit != 0 { return 0; }
    TempMovementBehavior__sinit = 1;
    Object__clinit();
    TempMovementBehavior__sv_NULL_TEMP_MOVEMENT_BEHAVIOR = TempMovementBehavior__new_0();
    return 0;
}
TempMovementBehavior__initFields :: proc(this: i64) -> i64 {
    return 0;
}
TempMovementBehavior__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return TempMovementBehavior__initFields(this);
}
TempMovementBehavior__new_0 :: proc() -> i64 {
    TempMovementBehavior__clinit();
    this := jnew(jcid_TempMovementBehavior, jsize_TempMovementBehavior);
    TempMovementBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

