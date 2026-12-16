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
module org_allbinary_game_layer_ResetAnimationBehavior;

import jall;
static import org_allbinary_animation_IndexedAnimation;

class ResetAnimationBehavior : JObjectBase
{
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    private static __gshared ResetAnimationBehavior jcell_instance;
    private static ref ResetAnimationBehavior instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ResetAnimationBehavior();
}
    

    static ResetAnimationBehavior getInstance()
    {
        return ResetAnimationBehavior.instance;
    }
    

    void resetAnimation(IndexedAnimation[] indexedAnimationInterfaceArray, int animationIndex)
    {
        indexedAnimationInterfaceArray[animationIndex].setFrame(0);
    }
}

