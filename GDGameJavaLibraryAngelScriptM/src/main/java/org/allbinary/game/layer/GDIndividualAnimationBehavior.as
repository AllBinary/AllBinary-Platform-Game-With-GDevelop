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
// package org.allbinary.game.layer

class GDIndividualAnimationBehavior : GDAnimationBehaviorBase
{

    GDIndividualAnimationBehavior@ jinit_GDIndividualAnimationBehavior()
    {
        this.jinit_GDAnimationBehaviorBase();
        return this;
    }
    

    void animate(GDObject@ gdObject, IndexedAnimation@[]@ initIndexedAnimationInterfaceArray, int64 timeDelta)
    {
        try {
            IndexedAnimation@ indexedAnimation = initIndexedAnimationInterfaceArray[gdObject.animation];
            IndexedAnimationBehavior@ indexedAnimationBehavior = cast<IndexedAnimationBehavior>(indexedAnimation.getAnimationBehavior());
            if (indexedAnimationBehavior.loopTotal < 0 || !indexedAnimation.isLastFrame()) {
                indexedAnimationBehavior.elapsedTime += timeDelta;
                if (indexedAnimationBehavior.elapsedTime > (indexedAnimationBehavior.frameDelayTime / Math::abs(gdObject.timeScale))) {
                    indexedAnimationBehavior.elapsedTime = 0;
                    if (gdObject.timeScale > 0) {
                        indexedAnimation.nextFrame();
                    } else {
                        indexedAnimation.previousFrame();
                    }
                }
            }
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            CommonStrings@ commonStrings = CommonStrings::getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "animate", e);
            }
            else { jthrow(jex0); }
        }
    }
}

namespace GDIndividualAnimationBehavior
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDIndividualAnimationBehavior().jinit_GDIndividualAnimationBehavior();
    }

    GDIndividualAnimationBehavior@ jcell_instance;
    GDIndividualAnimationBehavior@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDIndividualAnimationBehavior@ value) property { jclinit(); @jcell_instance = value; }
    

    GDIndividualAnimationBehavior@ getInstance()
    {
        return GDIndividualAnimationBehavior::instance;
    }
}

