/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.layer

class ResetAnimationBehavior : JObjectBase
{

    ResetAnimationBehavior@ jinit_ResetAnimationBehavior()
    {
        return this;
    }
    

    void resetAnimation(IndexedAnimation@[]@ indexedAnimationInterfaceArray, int animationIndex)
    {
        indexedAnimationInterfaceArray[animationIndex].setFrame(0);
    }
}

namespace ResetAnimationBehavior
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = ResetAnimationBehavior().jinit_ResetAnimationBehavior();
    }

    ResetAnimationBehavior@ jcell_instance;
    ResetAnimationBehavior@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(ResetAnimationBehavior@ value) property { jclinit(); @jcell_instance = value; }
    

    ResetAnimationBehavior@ getInstance()
    {
        return ResetAnimationBehavior::instance;
    }
}

