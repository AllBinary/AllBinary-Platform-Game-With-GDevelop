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
module org_allbinary_game_layer_GDThreedBehavior;

import jall;
static import org_allbinary_animation_RotationAnimation;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_game_layer_GDTwodBehavior;
static import org_allbinary_game_layer_GDAnimationBehaviorBase;
static import org_allbinary_game_layer_GDGameLayer;

class GDThreedBehavior : org_allbinary_game_layer_GDTwodBehavior.GDTwodBehavior
{
    alias RotationAnimation = org_allbinary_animation_RotationAnimation.RotationAnimation;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias GDTwodBehavior = org_allbinary_game_layer_GDTwodBehavior.GDTwodBehavior;
    alias GDAnimationBehaviorBase = org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    private RotationAnimation[] rotationAnimationInterfaceArray; alias rotationAnimationInterfaceArray_jfield = rotationAnimationInterfaceArray;
    private float rotationRemainderZ = 0; alias rotationRemainderZ_jfield = rotationRemainderZ;
    static if (__traits(hasMember, org_allbinary_game_layer_GDTwodBehavior.GDTwodBehavior, "reset") && __traits(getOverloads, org_allbinary_game_layer_GDTwodBehavior.GDTwodBehavior, "reset").length > 0) alias reset = org_allbinary_game_layer_GDTwodBehavior.GDTwodBehavior.reset;
    static if (__traits(hasMember, org_allbinary_game_layer_GDTwodBehavior.GDTwodBehavior, "updateRotation") && __traits(getOverloads, org_allbinary_game_layer_GDTwodBehavior.GDTwodBehavior, "updateRotation").length > 0) alias updateRotation = org_allbinary_game_layer_GDTwodBehavior.GDTwodBehavior.updateRotation;
    

    this(GDAnimationBehaviorBase animationBehavior, RotationAnimation[] rotationAnimationInterfaceArray)
    {
        super(animationBehavior);
        this.rotationAnimationInterfaceArray = rotationAnimationInterfaceArray;
    }
    

    override void reset(GDGameLayer gameLayer, GDObject gdObject)
    {
        super.reset(gameLayer, gdObject);
        this.rotationRemainderZ = 0.0f;
    }
    

    override void updateRotation(GDGameLayer gameLayer, long timeDelta)
    {
        super.updateRotation(gameLayer, timeDelta);
        GDObject gdObject = gameLayer.gdObject;
        float newPortion = (gdObject.rotationZP * cast(float) (timeDelta) / 1000.0f);
        this.rotationRemainderZ = this.rotationRemainderZ + newPortion;
        short angleAdjustment = cast(short) jdoubleToInt(this.rotationRemainderZ);
        if (cast(int) (angleAdjustment) != 0) {
            gdObject.angleP = cast(short) ((gdObject.angleP + angleAdjustment));
            this.setRotationZ(gdObject, angleAdjustment);
            this.rotationRemainderZ -= angleAdjustment;
        } else {
        }
    }
    

    void setRotationZ(GDObject gdObject, short angleAdjustment)
    {
        RotationAnimation rotationAnimation = this.rotationAnimationInterfaceArray[gdObject.animation];
        if (cast(int) (angleAdjustment) > 0) {
            short value = angleAdjustment;
            while (cast(int) (value) > 0) {
                rotationAnimation.nextRotationZ();
                value--;
            }
        } else {
            short value = angleAdjustment;
            while (cast(int) (value) < 0) {
                rotationAnimation.previousRotationZ();
                value++;
            }
        }
    }
}

