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

    public override void animate(GDObject gdObject, IndexedAnimation[] initIndexedAnimationInterfaceArray, long timeDelta)
    {
        try {
            IndexedAnimation indexedAnimation = initIndexedAnimationInterfaceArray[gdObject.animation];
            IndexedAnimationBehavior indexedAnimationBehavior = ((IndexedAnimationBehavior) indexedAnimation.getAnimationBehavior());
            if (indexedAnimationBehavior.loopTotal < 0 || !indexedAnimation.isLastFrame()) {
                JavaOps.addSet(ref indexedAnimationBehavior.elapsedTime, timeDelta);
                if (indexedAnimationBehavior.elapsedTime > (JavaOps.div(indexedAnimationBehavior.frameDelayTime, JavaOps.abs(gdObject.timeScale)))) {
                    indexedAnimationBehavior.elapsedTime = 0;
                    if (gdObject.timeScale > 0) {
                        indexedAnimation.nextFrame();
                    } else {
                        indexedAnimation.previousFrame();
                    }
                }
            }
        } catch (Exception e) when (e.isException()) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "animate", e);
        }
    }

}

