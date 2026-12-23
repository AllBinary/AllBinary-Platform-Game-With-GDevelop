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
using GDObject = org.allbinary.game.layout.GDObject;
using CommonStrings = org.allbinary.@string.CommonStrings;

namespace org.allbinary.game.layer;

public class GDSingleAnimationBehavior : GDAnimationBehaviorBase
{
    private static readonly GDSingleAnimationBehavior instance = new GDSingleAnimationBehavior();
    public new static GDSingleAnimationBehavior getInstance()
    {
        return GDSingleAnimationBehavior.instance;
    }

    private long elapsedTime = 0L;
    public override void animate(GDObject gdObject, IndexedAnimation[] initIndexedAnimationInterfaceArray, long timeDelta)
    {
        try {
            this.elapsedTime += timeDelta;
            if (this.elapsedTime > 200L) {
                this.elapsedTime = this.elapsedTime - 200L;
                initIndexedAnimationInterfaceArray[gdObject.animation].nextFrame();
            }
        } catch (Exception e) when (e.isException()) {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "animate", e);
        }
    }

}

