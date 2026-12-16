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

class ResetRotationAnimationBehavior : ResetAnimationBehavior
{
    FrameUtil@ frameUtil_ResetRotationAnimationBehavior;

    // Java field initializers run after the super constructor
    void jfields_ResetRotationAnimationBehavior()
    {
    @this.frameUtil_ResetRotationAnimationBehavior = FrameUtil::getInstance();
    }

    ResetRotationAnimationBehavior@ jinit_ResetRotationAnimationBehavior()
    {
        this.jinit_ResetAnimationBehavior();
        this.jfields_ResetRotationAnimationBehavior();
        return this;
    }
    

    void resetAnimation(IndexedAnimation@[]@ indexedAnimationInterfaceArray, int animationIndex)
    {
        indexedAnimationInterfaceArray[animationIndex].setFrame(this.frameUtil_ResetRotationAnimationBehavior.getFrameForAngle(int16(0), 1));
    }
}

namespace ResetRotationAnimationBehavior
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = ResetRotationAnimationBehavior().jinit_ResetRotationAnimationBehavior();
    }

    ResetRotationAnimationBehavior@ jcell_instance;
    ResetRotationAnimationBehavior@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(ResetRotationAnimationBehavior@ value) property { jclinit(); @jcell_instance = value; }
    

    ResetRotationAnimationBehavior@ getInstance()
    {
        return ResetRotationAnimationBehavior::instance;
    }
}

