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
module org_allbinary_game_layer_GDTwodBehavior;

import jall;
static import org_allbinary_animation_RotationAnimation;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_game_layer_GDAnimationBehaviorBase;
static import org_allbinary_game_layer_GDGameLayer;

class GDTwodBehavior : JObjectBase
{
    alias RotationAnimation = org_allbinary_animation_RotationAnimation.RotationAnimation;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias GDAnimationBehaviorBase = org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    private GDAnimationBehaviorBase animationBehavior; alias animationBehavior_jfield = animationBehavior;
    private float rotationRemainder = 0; alias rotationRemainder_jfield = rotationRemainder;
    

    this(GDAnimationBehaviorBase animationBehavior)
    {
        this.animationBehavior = animationBehavior;
    }
    

    void process(GDObject gdObject, RotationAnimation rotationAnimation)
    {
    }
    

    void reset(GDGameLayer gameLayer, GDObject gdObject)
    {
        this.rotationRemainder = 0.0f;
        this.animationBehavior.set(gameLayer, gdObject);
    }
    

    void updateRotation(GDGameLayer gameLayer, long timeDelta)
    {
        GDObject gdObject = gameLayer.gdObject;
        float newPortion = (gdObject.rotationP * cast(float) (timeDelta) / 1000.0f);
        this.rotationRemainder = this.rotationRemainder + newPortion;
        short angleAdjustment = cast(short) jdoubleToInt(this.rotationRemainder);
        if (cast(int) (angleAdjustment) != 0) {
            int adjustedAngle2 = gdObject.angleP + angleAdjustment;
            while (adjustedAngle2 > 359) {
                adjustedAngle2 -= 360;
            }
            while (adjustedAngle2 < 0) {
                adjustedAngle2 += 360;
            }
            gdObject.setAngle(cast(short) (adjustedAngle2));
            gdObject.angleP = cast(short) (adjustedAngle2);
            this.getAnimationBehavior().setRotation(gameLayer, angleAdjustment);
            this.rotationRemainder -= angleAdjustment;
        } else {
        }
    }
    

    GDAnimationBehaviorBase getAnimationBehavior()
    {
        return this.animationBehavior;
    }
}

