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
module org_allbinary_game_layer_ResetRotationAnimationBehavior;

import jall;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_math_FrameUtil;
static import org_allbinary_game_layer_ResetAnimationBehavior;

class ResetRotationAnimationBehavior : org_allbinary_game_layer_ResetAnimationBehavior.ResetAnimationBehavior
{
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias FrameUtil = org_allbinary_math_FrameUtil.FrameUtil;
    alias ResetAnimationBehavior = org_allbinary_game_layer_ResetAnimationBehavior.ResetAnimationBehavior;
    private FrameUtil frameUtil;
    private static __gshared ResetRotationAnimationBehavior jcell_instance;
    private static ref ResetRotationAnimationBehavior instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ResetRotationAnimationBehavior();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_ResetRotationAnimationBehavior()
{
    this.frameUtil = FrameUtil.getInstance();
}

this()
{
    this.jfields_ResetRotationAnimationBehavior();
}
    static if (__traits(hasMember, org_allbinary_game_layer_ResetAnimationBehavior.ResetAnimationBehavior, "getInstance") && __traits(getOverloads, org_allbinary_game_layer_ResetAnimationBehavior.ResetAnimationBehavior, "getInstance").length > 0) alias getInstance = org_allbinary_game_layer_ResetAnimationBehavior.ResetAnimationBehavior.getInstance;
    static if (__traits(hasMember, org_allbinary_game_layer_ResetAnimationBehavior.ResetAnimationBehavior, "resetAnimation") && __traits(getOverloads, org_allbinary_game_layer_ResetAnimationBehavior.ResetAnimationBehavior, "resetAnimation").length > 0) alias resetAnimation = org_allbinary_game_layer_ResetAnimationBehavior.ResetAnimationBehavior.resetAnimation;
    

    static ResetRotationAnimationBehavior getInstance()
    {
        return ResetRotationAnimationBehavior.instance;
    }
    

    override void resetAnimation(IndexedAnimation[] indexedAnimationInterfaceArray, int animationIndex)
    {
        indexedAnimationInterfaceArray[animationIndex].setFrame(this.frameUtil.getFrameForAngle(cast(short) (0), 1));
    }
}

