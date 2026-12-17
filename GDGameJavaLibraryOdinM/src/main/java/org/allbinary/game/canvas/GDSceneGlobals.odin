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
// jpackage org.allbinary.game.canvas
// jimport org.allbinary.game.input.GameInputProcessor
// jimport org.allbinary.game.input.InputFactory

// jclass GDSceneGlobals extends Object
// jfield GDSceneGlobals anyKeyProcessorArray inputProcessorArray unmappedInputProcessorArray
GDSceneGlobals__sinit: i64 = 0;
GDSceneGlobals__clinit :: proc() -> i64 {
    if GDSceneGlobals__sinit != 0 { return 0; }
    GDSceneGlobals__sinit = 1;
    Object__clinit();
    return 0;
}
GDSceneGlobals__initFields :: proc(this: i64) -> i64 {
    GDSceneGlobals__uset_anyKeyProcessorArray(this, jr_newArray(1));
    if jexc != 0 { return 0; }
    GDSceneGlobals__uset_inputProcessorArray(this, jr_newArray(jgetf_MAX(InputFactory__s_getInstance_0())));
    if jexc != 0 { return 0; }
    GDSceneGlobals__uset_unmappedInputProcessorArray(this, jr_newArray(jgetf_MAX(InputFactory__s_getInstance_0())));
    if jexc != 0 { return 0; }
    return 0;
}
GDSceneGlobals__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDSceneGlobals__initFields(this);
}
GDSceneGlobals__new_0 :: proc() -> i64 {
    GDSceneGlobals__clinit();
    this := jnew(jcid_GDSceneGlobals, jsize_GDSceneGlobals);
    GDSceneGlobals__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

