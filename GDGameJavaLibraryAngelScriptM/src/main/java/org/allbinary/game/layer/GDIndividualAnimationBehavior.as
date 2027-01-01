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
            if (timeDelta <= 0 || gdObject.timeScale == 0.0f) {
                return;
            }
            IndexedAnimation@ indexedAnimation = initIndexedAnimationInterfaceArray[gdObject.animation];
            int expected = gdObject.animationFrameCount();
            if (expected > 0 && expected != indexedAnimation.getSize()) {
                return;
            }
            IndexedAnimationBehavior@ timing = cast<IndexedAnimationBehavior>(indexedAnimation.getAnimationBehavior());
            bool forward = 0.0f < gdObject.timeScale;
            bool looping = timing.loopTotal < 0;
            int64 delay = timing.frameDelayTime;
            int64 scaledDelta = Math::round(timeDelta * Math::abs(double(gdObject.timeScale)));
            int64 elapsed = Math::min(timing.elapsedTime, Long::MAX_VALUE - scaledDelta) + scaledDelta;
            int64 steps = (delay > 0 ? (delay == -1 ? jdiv(delay, elapsed) : elapsed / delay) : 1);
            timing.elapsedTime = (delay > 0 ? (delay == -1 ? jrem(delay, elapsed) : elapsed % delay) : 0);
            int size = indexedAnimation.getSize();
            if (looping && size > 0) {
                steps = (int64(size) == -1 ? jrem(int64(size), steps) : steps % int64(size));
            } else {
                steps = Math::min(steps, Math::max(1, size));
            }
            while (steps > 0) {
                if (!looping && forward && indexedAnimation.isLastFrame()) {
                    timing.elapsedTime = delay;
                    break;
                }
                if (forward) {
                    indexedAnimation.nextFrame();
                } else {
                    indexedAnimation.previousFrame();
                }
                steps--;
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
    

    bool hasAnimationEnded(IndexedAnimation@ current)
    {
        if (!current.isLastFrame() || !((cast<IndexedAnimationBehavior>(current.getAnimationBehavior()) !is null))) {
            return false;
        }
        IndexedAnimationBehavior@ behavior = cast<IndexedAnimationBehavior>(current.getAnimationBehavior());
        return behavior.loopTotal >= 0 && behavior.elapsedTime >= behavior.frameDelayTime;
    }
}

