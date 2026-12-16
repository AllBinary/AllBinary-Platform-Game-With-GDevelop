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
module org_allbinary_game_layer_special_TempMovementBehaviorFactory;

import jall;
static import org_allbinary_game_layer_special_TempMovementBehavior;

class TempMovementBehaviorFactory : JObjectBase
{
    alias TempMovementBehavior = org_allbinary_game_layer_special_TempMovementBehavior.TempMovementBehavior;
    TempMovementBehavior movementBehavior;
    private static __gshared TempMovementBehaviorFactory jcell_instance;
    private static ref TempMovementBehaviorFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new TempMovementBehaviorFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TempMovementBehaviorFactory()
{
    this.movementBehavior = TempMovementBehavior.NULL_TEMP_MOVEMENT_BEHAVIOR;
}

this()
{
    this.jfields_TempMovementBehaviorFactory();
}
    

    static TempMovementBehaviorFactory getInstance()
    {
        return TempMovementBehaviorFactory.instance;
    }
}

