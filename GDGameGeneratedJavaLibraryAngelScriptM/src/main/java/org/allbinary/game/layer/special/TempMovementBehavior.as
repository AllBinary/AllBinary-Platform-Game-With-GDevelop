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
// package org.allbinary.game.layer.special

class TempMovementBehavior : JObjectBase
{

    TempMovementBehavior@ jinit_TempMovementBehavior()
    {
        return this;
    }
}

namespace TempMovementBehavior
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_NULL_TEMP_MOVEMENT_BEHAVIOR = TempMovementBehavior().jinit_TempMovementBehavior();
    }

    TempMovementBehavior@ jcell_NULL_TEMP_MOVEMENT_BEHAVIOR;
    TempMovementBehavior@ get_NULL_TEMP_MOVEMENT_BEHAVIOR() property { jclinit(); return jcell_NULL_TEMP_MOVEMENT_BEHAVIOR; }
    void set_NULL_TEMP_MOVEMENT_BEHAVIOR(TempMovementBehavior@ value) property { jclinit(); @jcell_NULL_TEMP_MOVEMENT_BEHAVIOR = value; }
}

