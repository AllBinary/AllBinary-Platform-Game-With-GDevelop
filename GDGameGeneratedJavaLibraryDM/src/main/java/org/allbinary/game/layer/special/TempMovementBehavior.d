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
module org_allbinary_game_layer_special_TempMovementBehavior;

import jall;

class TempMovementBehavior : JObjectBase
{
    private static __gshared TempMovementBehavior jcell_NULL_TEMP_MOVEMENT_BEHAVIOR;
    static ref TempMovementBehavior NULL_TEMP_MOVEMENT_BEHAVIOR() { jclinit(); return jcell_NULL_TEMP_MOVEMENT_BEHAVIOR; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_NULL_TEMP_MOVEMENT_BEHAVIOR = new TempMovementBehavior();
}
}

