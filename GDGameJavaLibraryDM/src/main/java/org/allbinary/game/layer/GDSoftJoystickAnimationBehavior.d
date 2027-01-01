/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
module org_allbinary_game_layer_GDSoftJoystickAnimationBehavior;

import jall;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_animation_compound_SimultaneousCompoundIndexedAnimation;
static import org_allbinary_game_layout_GDConfig;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_input_motion_gesture_TouchMotionGestureFactory;
static import org_allbinary_game_layer_GDAnimationBehaviorBase;
static import org_allbinary_game_layer_SoftJoystickInterface;
static import org_allbinary_game_layer_GDGameLayer;

class GDSoftJoystickAnimationBehavior : org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase
{
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias SimultaneousCompoundIndexedAnimation = org_allbinary_animation_compound_SimultaneousCompoundIndexedAnimation.SimultaneousCompoundIndexedAnimation;
    alias GDConfig = org_allbinary_game_layout_GDConfig.GDConfig;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias TouchMotionGestureFactory = org_allbinary_input_motion_gesture_TouchMotionGestureFactory.TouchMotionGestureFactory;
    alias GDAnimationBehaviorBase = org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase;
    alias SoftJoystickInterface = org_allbinary_game_layer_SoftJoystickInterface.SoftJoystickInterface;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    private TouchMotionGestureFactory touchMotionGestureFactory; alias touchMotionGestureFactory_jfield = touchMotionGestureFactory;
    private int initialX; alias initialX_jfield = initialX;
    private int initialY; alias initialY_jfield = initialY;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDSoftJoystickAnimationBehavior()
{
    this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
}

this()
{
    this.jfields_GDSoftJoystickAnimationBehavior();
}
    static if (__traits(hasMember, org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase, "init_") && __traits(getOverloads, org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase, "init_").length > 0) alias init_ = org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase.init_;
    static if (__traits(hasMember, org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase, "set") && __traits(getOverloads, org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase, "set").length > 0) alias set = org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase.set;
    

    override IndexedAnimation[] init_(GDObject gdObject, AnimationInterfaceFactoryInterface[] animationInterfaceFactoryInterfaceArray)
    {
        IndexedAnimation[] indexedAnimationArray = super.init_(gdObject, animationInterfaceFactoryInterfaceArray);
        SimultaneousCompoundIndexedAnimation simultaneousCompoundIndexedAnimation = jcast!(SimultaneousCompoundIndexedAnimation)(indexedAnimationArray[0]);
        Animation animation = simultaneousCompoundIndexedAnimation.getAnimationInterfaceArray()[1];
        if (GDConfig.getInstance().isFingerControls()) {
            animation.setDx(gdObject.width_jfield >> 2);
            animation.setDy(gdObject.height_jfield >> 2);
        }
        this.initialX = animation.getDx();
        this.initialY = animation.getDy();
        return indexedAnimationArray;
    }
    

    override void set(GDGameLayer gameLayer, GDObject gdObject)
    {
        SimultaneousCompoundIndexedAnimation simultaneousCompoundIndexedAnimation = jcast!(SimultaneousCompoundIndexedAnimation)(gameLayer.getIndexedAnimationInterfaceArray()[0]);
        Animation animation = simultaneousCompoundIndexedAnimation.getAnimationInterfaceArray()[1];
        SoftJoystickInterface softJoystickInterface = jcast!(SoftJoystickInterface)(gdObject);
        GPoint point = softJoystickInterface.getPoint();
        if (point is PointFactory.getInstance().ZERO_ZERO) {
            animation.setDx(this.initialX);
            animation.setDy(this.initialY);
        } else {
            animation.setDx(point.getX() - gameLayer.getXP() - (gameLayer.getWidth() >> 2));
            animation.setDy(point.getY() - gameLayer.getYP() - (gameLayer.getHeight() >> 2));
        }
    }
}

