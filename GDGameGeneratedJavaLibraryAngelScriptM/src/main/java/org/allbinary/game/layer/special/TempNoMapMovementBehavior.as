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

class TempNoMapMovementBehavior : TempMovementBehavior
{

    TempNoMapMovementBehavior@ jinit_TempNoMapMovementBehavior()
    {
        this.jinit_TempMovementBehavior();
        return this;
    }
}

namespace TempNoMapMovementBehavior
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = TempNoMapMovementBehavior().jinit_TempNoMapMovementBehavior();
    }

    TempNoMapMovementBehavior@ jcell_instance;
    TempNoMapMovementBehavior@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(TempNoMapMovementBehavior@ value) property { jclinit(); @jcell_instance = value; }
    

    TempNoMapMovementBehavior@ getInstance()
    {
        return TempNoMapMovementBehavior::instance;
    }
}

