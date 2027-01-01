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

class GDThreedBehavior : GDTwodBehavior
{
    RotationAnimation@[]@ rotationAnimationInterfaceArray_GDThreedBehavior;
    float rotationRemainderZ_GDThreedBehavior;
    

    GDThreedBehavior@ jinit_GDThreedBehavior(GDAnimationBehaviorBase@ animationBehavior, RotationAnimation@[]@ rotationAnimationInterfaceArray)
    {
        this.jinit_GDTwodBehavior(animationBehavior);
        @this.rotationAnimationInterfaceArray_GDThreedBehavior = rotationAnimationInterfaceArray;
        return this;
    }
    

    void reset(GDGameLayer@ gameLayer, GDObject@ gdObject)
    {
        GDTwodBehavior::reset(gameLayer, gdObject);
        this.rotationRemainderZ_GDThreedBehavior = 0.0f;
    }
    

    void updateRotation(GDGameLayer@ gameLayer, int64 timeDelta)
    {
        GDTwodBehavior::updateRotation(gameLayer, timeDelta);
        GDObject@ gdObject = gameLayer.gdObject;
        float newPortion = (gdObject.rotationZP * float(timeDelta) / 1000.0f);
        this.rotationRemainderZ_GDThreedBehavior = this.rotationRemainderZ_GDThreedBehavior + newPortion;
        int16 angleAdjustment = int16(jdoubleToInt(this.rotationRemainderZ_GDThreedBehavior));
        if (int(angleAdjustment) != 0) {
            gdObject.angleP = int16((gdObject.angleP + angleAdjustment));
            this.setRotationZ(gdObject, angleAdjustment);
            this.rotationRemainderZ_GDThreedBehavior -= float(angleAdjustment);
        } else {
        }
    }
    

    void setRotationZ(GDObject@ gdObject, int16 angleAdjustment)
    {
        RotationAnimation@ rotationAnimation = this.rotationAnimationInterfaceArray_GDThreedBehavior[gdObject.animation];
        if (int(angleAdjustment) > 0) {
            int16 value = angleAdjustment;
            while (int(value) > 0) {
                rotationAnimation.nextRotationZ();
                value--;
            }
        } else {
            int16 value = angleAdjustment;
            while (int(value) < 0) {
                rotationAnimation.previousRotationZ();
                value++;
            }
        }
    }
}

