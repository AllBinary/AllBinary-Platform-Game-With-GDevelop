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

class TempMapMovementBehavior : TempMovementBehavior
{

    TempMapMovementBehavior@ jinit_TempMapMovementBehavior()
    {
        this.jinit_TempMovementBehavior();
        return this;
    }
}

namespace TempMapMovementBehavior
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = TempMapMovementBehavior().jinit_TempMapMovementBehavior();
    }

    TempMapMovementBehavior@ jcell_instance;
    TempMapMovementBehavior@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(TempMapMovementBehavior@ value) property { jclinit(); @jcell_instance = value; }
    

    TempMapMovementBehavior@ getInstance()
    {
        return TempMapMovementBehavior::instance;
    }
}

