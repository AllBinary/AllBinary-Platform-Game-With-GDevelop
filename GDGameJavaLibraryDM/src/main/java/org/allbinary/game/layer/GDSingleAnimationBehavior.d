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
module org_allbinary_game_layer_GDSingleAnimationBehavior;

import jall;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_game_layer_GDAnimationBehaviorBase;

class GDSingleAnimationBehavior : org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase
{
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias GDAnimationBehaviorBase = org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase;
    private long elapsedTime = 0L;
    private static __gshared GDSingleAnimationBehavior jcell_instance;
    private static ref GDSingleAnimationBehavior instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDSingleAnimationBehavior();
}
    static if (__traits(hasMember, org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase, "getInstance") && __traits(getOverloads, org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase, "getInstance").length > 0) alias getInstance = org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase.getInstance;
    static if (__traits(hasMember, org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase, "animate") && __traits(getOverloads, org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase, "animate").length > 0) alias animate = org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase.animate;
    

    static GDSingleAnimationBehavior getInstance()
    {
        return GDSingleAnimationBehavior.instance;
    }
    

    override void animate(GDObject gdObject, IndexedAnimation[] initIndexedAnimationInterfaceArray, long timeDelta)
    {
        try {
            this.elapsedTime += timeDelta;
            if (this.elapsedTime > 200L) {
                this.elapsedTime = this.elapsedTime - 200L;
                initIndexedAnimationInterfaceArray[gdObject.animation].nextFrame();
            }
        } catch (JException e) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "animate", e);
        }
    }
}

