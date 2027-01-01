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

class GDTwodBehavior : JObjectBase
{
    GDAnimationBehaviorBase@ animationBehavior_GDTwodBehavior;
    float rotationRemainder_GDTwodBehavior;
    

    GDTwodBehavior@ jinit_GDTwodBehavior(GDAnimationBehaviorBase@ animationBehavior)
    {
        @this.animationBehavior_GDTwodBehavior = animationBehavior;
        return this;
    }
    

    void process(GDObject@ gdObject, RotationAnimation@ rotationAnimation)
    {
    }
    

    void reset(GDGameLayer@ gameLayer, GDObject@ gdObject)
    {
        this.rotationRemainder_GDTwodBehavior = 0.0f;
        this.animationBehavior_GDTwodBehavior.set(gameLayer, gdObject);
    }
    

    void updateRotation(GDGameLayer@ gameLayer, int64 timeDelta)
    {
        GDObject@ gdObject = gameLayer.gdObject;
        float newPortion = (gdObject.rotationP * float(timeDelta) / 1000.0f);
        this.rotationRemainder_GDTwodBehavior = this.rotationRemainder_GDTwodBehavior + newPortion;
        int16 angleAdjustment = int16(jdoubleToInt(this.rotationRemainder_GDTwodBehavior));
        if (int(angleAdjustment) != 0) {
            int adjustedAngle2 = gdObject.angleP + angleAdjustment;
            while (adjustedAngle2 > 359) {
                adjustedAngle2 -= 360;
            }
            while (adjustedAngle2 < 0) {
                adjustedAngle2 += 360;
            }
            gdObject.setAngle(int16(adjustedAngle2));
            gdObject.angleP = int16(adjustedAngle2);
            this.getAnimationBehavior().setRotation(gameLayer, angleAdjustment);
            this.rotationRemainder_GDTwodBehavior -= float(angleAdjustment);
        } else {
        }
    }
    

    GDAnimationBehaviorBase@ getAnimationBehavior()
    {
        return this.animationBehavior_GDTwodBehavior;
    }
}

