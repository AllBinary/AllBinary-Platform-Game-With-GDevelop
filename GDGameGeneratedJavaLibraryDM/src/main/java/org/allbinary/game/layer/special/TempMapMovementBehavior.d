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
module org_allbinary_game_layer_special_TempMapMovementBehavior;

import jall;
static import org_allbinary_game_layer_special_TempMovementBehavior;

class TempMapMovementBehavior : org_allbinary_game_layer_special_TempMovementBehavior.TempMovementBehavior
{
    alias TempMovementBehavior = org_allbinary_game_layer_special_TempMovementBehavior.TempMovementBehavior;
    private static __gshared TempMapMovementBehavior jcell_instance;
    private static ref TempMapMovementBehavior instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new TempMapMovementBehavior();
}
    

    static TempMapMovementBehavior getInstance()
    {
        return TempMapMovementBehavior.instance;
    }
}

