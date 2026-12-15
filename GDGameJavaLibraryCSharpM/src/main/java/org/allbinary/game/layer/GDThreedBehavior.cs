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
//using StringMaker = org.allbinary.logic.@string.StringMaker;

namespace org.allbinary.game.layer;

public class GDThreedBehavior : GDTwodBehavior
{
    private readonly RotationAnimation[] rotationAnimationInterfaceArray;
    private float rotationRemainderZ = 0f;
    public GDThreedBehavior(GDAnimationBehaviorBase animationBehavior, RotationAnimation[] rotationAnimationInterfaceArray) : base(animationBehavior)
    {
        // Constructor invocation emitted in the initializer.
        this.rotationAnimationInterfaceArray = rotationAnimationInterfaceArray;
    }

    // throws Exception
    public override void reset(GDGameLayer gameLayer, GDObject gdObject)
    {
        base.reset(gameLayer, gdObject);
        this.rotationRemainderZ = 0f;
    }

    public override void updateRotation(GDGameLayer gameLayer, long timeDelta)
    {
        base.updateRotation(gameLayer, timeDelta);
        GDObject gdObject = gameLayer.gdObject;
        float newPortion = (gdObject.rotationZP * timeDelta / 1000f);
        this.rotationRemainderZ = this.rotationRemainderZ + newPortion;
        short angleAdjustment = ((short) this.rotationRemainderZ);
        if (unchecked(((int) angleAdjustment)) != 0) {
            gdObject.angleP = ((short) (gdObject.angleP + angleAdjustment));
            this.setRotationZ(gdObject, angleAdjustment);
            this.rotationRemainderZ -= ((float) angleAdjustment);
        } else {
        }
    }

    public virtual void setRotationZ(GDObject gdObject, short angleAdjustment)
    {
        RotationAnimation rotationAnimation = this.rotationAnimationInterfaceArray[gdObject.animation];
        if (unchecked(((int) angleAdjustment)) > 0) {
            short value_swtLocal1 = angleAdjustment;
            while (unchecked(((int) value_swtLocal1)) > 0) {
                rotationAnimation.nextRotationZ();
                value_swtLocal1--;
            }
        } else {
            short value_swtLocal0 = angleAdjustment;
            while (unchecked(((int) value_swtLocal0)) < 0) {
                rotationAnimation.previousRotationZ();
                value_swtLocal0++;
            }
        }
    }

}

