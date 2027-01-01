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

using System;
using System.Linq;
using IndexedAnimation = org.allbinary.animation.IndexedAnimation;
using IndexedAnimationBehavior = org.allbinary.animation.IndexedAnimationBehavior;
using GDObject = org.allbinary.game.layout.GDObject;
using CommonStrings = org.allbinary.@string.CommonStrings;

namespace org.allbinary.game.layer;

public class GDIndividualAnimationBehavior : GDAnimationBehaviorBase
{
    private static readonly GDIndividualAnimationBehavior instance = new GDIndividualAnimationBehavior();
    public new static GDIndividualAnimationBehavior getInstance()
    {
        return GDIndividualAnimationBehavior.instance;
    }

    public static bool hasAnimationEnded(IndexedAnimation current)
    {
        if (!current.isLastFrame() || !(current.getAnimationBehavior() is IndexedAnimationBehavior)) {
            return false;
        }
        IndexedAnimationBehavior behavior = ((IndexedAnimationBehavior) current.getAnimationBehavior());
        return behavior.loopTotal >= 0 && behavior.elapsedTime >= behavior.frameDelayTime;
    }

    public override void animate(GDObject gdObject, IndexedAnimation[] initIndexedAnimationInterfaceArray, long timeDelta)
    {
        try {
            if (timeDelta <= 0L || gdObject.timeScale == 0) {
                return;
            }
            IndexedAnimation indexedAnimation = initIndexedAnimationInterfaceArray[gdObject.animation];
            int expected = gdObject.animationFrameCount();
            if (expected > 0 && expected != indexedAnimation.getSize()) {
                return;
            }
            IndexedAnimationBehavior timing = ((IndexedAnimationBehavior) indexedAnimation.getAnimationBehavior());
            bool forward = gdObject.timeScale > 0;
            bool looping = timing.loopTotal < 0;
            long delay = timing.frameDelayTime;
            long scaledDelta = global::java.lang.JavaMath.round(timeDelta * JavaOps.abs(((double) gdObject.timeScale)));
            long elapsed = Math.Min(timing.elapsedTime, long.MaxValue - scaledDelta) + scaledDelta;
            long steps = (delay > 0L ? JavaOps.div(elapsed, delay) : 1);
            timing.elapsedTime = (delay > 0L ? JavaOps.rem(elapsed, delay) : 0);
            int size = indexedAnimation.getSize();
            if (looping && size > 0) {
                steps = JavaOps.rem(steps, size);
            } else {
                steps = Math.Min(steps, Math.Max(1, size));
            }
            while (steps > 0L) {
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
        } catch (Exception e) when (e.isException()) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "animate", e);
        }
    }

}

