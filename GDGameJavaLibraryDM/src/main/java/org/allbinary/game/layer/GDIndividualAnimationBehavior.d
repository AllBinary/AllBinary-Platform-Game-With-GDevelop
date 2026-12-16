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
module org_allbinary_game_layer_GDIndividualAnimationBehavior;

import jall;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_animation_IndexedAnimationBehavior;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_layer_GDAnimationBehaviorBase;

class GDIndividualAnimationBehavior : org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase
{
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias IndexedAnimationBehavior = org_allbinary_animation_IndexedAnimationBehavior.IndexedAnimationBehavior;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias GDAnimationBehaviorBase = org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase;
    private static __gshared GDIndividualAnimationBehavior jcell_instance;
    private static ref GDIndividualAnimationBehavior instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDIndividualAnimationBehavior();
}
    static if (__traits(hasMember, org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase, "getInstance") && __traits(getOverloads, org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase, "getInstance").length > 0) alias getInstance = org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase.getInstance;
    static if (__traits(hasMember, org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase, "animate") && __traits(getOverloads, org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase, "animate").length > 0) alias animate = org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase.animate;
    

    static GDIndividualAnimationBehavior getInstance()
    {
        return GDIndividualAnimationBehavior.instance;
    }
    

    override void animate(GDObject gdObject, IndexedAnimation[] initIndexedAnimationInterfaceArray, long timeDelta)
    {
        try {
            IndexedAnimation indexedAnimation = initIndexedAnimationInterfaceArray[gdObject.animation];
            IndexedAnimationBehavior indexedAnimationBehavior = jcast!(IndexedAnimationBehavior)(indexedAnimation.getAnimationBehavior());
            if (indexedAnimationBehavior.loopTotal < 0 || !indexedAnimation.isLastFrame()) {
                indexedAnimationBehavior.elapsedTime += timeDelta;
                if (indexedAnimationBehavior.elapsedTime > (indexedAnimationBehavior.frameDelayTime / Math.abs(gdObject.timeScale))) {
                    indexedAnimationBehavior.elapsedTime = 0L;
                    if (gdObject.timeScale > 0.0f) {
                        indexedAnimation.nextFrame();
                    } else {
                        indexedAnimation.previousFrame();
                    }
                }
            }
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "animate", e);
        }
    }
}

