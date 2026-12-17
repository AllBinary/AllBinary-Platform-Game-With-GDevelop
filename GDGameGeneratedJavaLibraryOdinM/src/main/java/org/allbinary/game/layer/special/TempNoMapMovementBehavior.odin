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

// jclass TempNoMapMovementBehavior extends TempMovementBehavior
TempNoMapMovementBehavior__sinit: i64 = 0;
TempNoMapMovementBehavior__sv_instance: i64 = 0;
TempNoMapMovementBehavior__sget_instance :: proc() -> i64 { TempNoMapMovementBehavior__clinit(); return TempNoMapMovementBehavior__sv_instance; }
TempNoMapMovementBehavior__sset_instance :: proc(v: i64) -> i64 { TempNoMapMovementBehavior__clinit(); TempNoMapMovementBehavior__sv_instance = v; return v; }
TempNoMapMovementBehavior__clinit :: proc() -> i64 {
    if TempNoMapMovementBehavior__sinit != 0 { return 0; }
    TempNoMapMovementBehavior__sinit = 1;
    TempMovementBehavior__clinit();
    TempNoMapMovementBehavior__sv_instance = TempNoMapMovementBehavior__new_0();
    return 0;
}
TempNoMapMovementBehavior__initFields :: proc(this: i64) -> i64 {
    return 0;
}
TempNoMapMovementBehavior__init_0 :: proc(this: i64) -> i64 {
    TempMovementBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return TempNoMapMovementBehavior__initFields(this);
}
TempNoMapMovementBehavior__new_0 :: proc() -> i64 {
    TempNoMapMovementBehavior__clinit();
    this := jnew(jcid_TempNoMapMovementBehavior, jsize_TempNoMapMovementBehavior);
    TempNoMapMovementBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
TempNoMapMovementBehavior__s_getInstance_0 :: proc() -> i64 {
    TempNoMapMovementBehavior__clinit();
        { return TempNoMapMovementBehavior__sget_instance(); }
    return 0;
}

