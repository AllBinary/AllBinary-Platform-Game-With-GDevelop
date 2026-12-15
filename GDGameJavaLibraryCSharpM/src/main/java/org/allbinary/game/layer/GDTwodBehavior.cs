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
using RotationAnimation = org.allbinary.animation.RotationAnimation;
using GDObject = org.allbinary.game.layout.GDObject;
//using LogUtil = org.allbinary.logic.communication.log.LogUtil;
//using StringMaker = org.allbinary.logic.@string.StringMaker;

namespace org.allbinary.game.layer;

public class GDTwodBehavior
{
    private readonly GDAnimationBehaviorBase animationBehavior;
    private float rotationRemainder = 0f;
    public GDTwodBehavior(GDAnimationBehaviorBase animationBehavior)
    {
        this.animationBehavior = animationBehavior;
    }

    public virtual void process(GDObject gdObject, RotationAnimation rotationAnimation)
    {
    }

    // throws Exception
    public virtual void reset(GDGameLayer gameLayer, GDObject gdObject)
    {
        this.rotationRemainder = 0f;
        this.animationBehavior.set(gameLayer, gdObject);
    }

    public virtual void updateRotation(GDGameLayer gameLayer, long timeDelta)
    {
        GDObject gdObject = gameLayer.gdObject;
        float newPortion = (gdObject.rotationP * timeDelta / 1000f);
        this.rotationRemainder = this.rotationRemainder + newPortion;
        short angleAdjustment = ((short) this.rotationRemainder);
        if (unchecked(((int) angleAdjustment)) != 0) {
            int adjustedAngle2 = gdObject.angleP + angleAdjustment;
            while (adjustedAngle2 > 359) {
                adjustedAngle2 -= 360;
            }
            while (adjustedAngle2 < 0) {
                adjustedAngle2 += 360;
            }
            gdObject.setAngle(unchecked(((short) adjustedAngle2)));
            gdObject.angleP = unchecked(((short) adjustedAngle2));
            this.getAnimationBehavior().setRotation(gameLayer, angleAdjustment);
            this.rotationRemainder -= ((float) angleAdjustment);
        } else {
        }
    }

    public virtual GDAnimationBehaviorBase getAnimationBehavior()
    {
        return this.animationBehavior;
    }

}

