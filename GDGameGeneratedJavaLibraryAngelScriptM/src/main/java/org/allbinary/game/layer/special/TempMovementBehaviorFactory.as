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

class TempMovementBehaviorFactory : JObjectBase
{
    TempMovementBehavior@ movementBehavior;

    // Java field initializers run after the super constructor
    void jfields_TempMovementBehaviorFactory()
    {
    @this.movementBehavior = TempMovementBehavior::NULL_TEMP_MOVEMENT_BEHAVIOR;
    }

    TempMovementBehaviorFactory@ jinit_TempMovementBehaviorFactory()
    {
        this.jfields_TempMovementBehaviorFactory();
        return this;
    }
}

namespace TempMovementBehaviorFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = TempMovementBehaviorFactory().jinit_TempMovementBehaviorFactory();
    }

    TempMovementBehaviorFactory@ jcell_instance;
    TempMovementBehaviorFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(TempMovementBehaviorFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    TempMovementBehaviorFactory@ getInstance()
    {
        return TempMovementBehaviorFactory::instance;
    }
}

