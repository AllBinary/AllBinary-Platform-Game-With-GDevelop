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
module org_allbinary_game_layer_form_GDTextInputAnimationBehavior;

import jall;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEvent;
static import org_allbinary_game_layer_form_GDItemAnimationBehavior;
static import org_allbinary_game_layer_form_GDGameLayerItemStateListener;

class GDTextInputAnimationBehavior : org_allbinary_game_layer_form_GDItemAnimationBehavior.GDItemAnimationBehavior, org_allbinary_game_layer_form_GDGameLayerItemStateListener.GDGameLayerItemStateListener
{
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias MotionGestureEvent = org_allbinary_input_motion_gesture_observer_MotionGestureEvent.MotionGestureEvent;
    alias GDItemAnimationBehavior = org_allbinary_game_layer_form_GDItemAnimationBehavior.GDItemAnimationBehavior;
    alias GDGameLayerItemStateListener = org_allbinary_game_layer_form_GDGameLayerItemStateListener.GDGameLayerItemStateListener;
    static if (__traits(hasMember, org_allbinary_game_layer_form_GDItemAnimationBehavior.GDItemAnimationBehavior, "init_") && __traits(getOverloads, org_allbinary_game_layer_form_GDItemAnimationBehavior.GDItemAnimationBehavior, "init_").length > 0) alias init_ = org_allbinary_game_layer_form_GDItemAnimationBehavior.GDItemAnimationBehavior.init_;
    static if (__traits(hasMember, org_allbinary_game_layer_form_GDItemAnimationBehavior.GDItemAnimationBehavior, "setAnimationArray") && __traits(getOverloads, org_allbinary_game_layer_form_GDItemAnimationBehavior.GDItemAnimationBehavior, "setAnimationArray").length > 0) alias setAnimationArray = org_allbinary_game_layer_form_GDItemAnimationBehavior.GDItemAnimationBehavior.setAnimationArray;
    static if (__traits(hasMember, org_allbinary_game_layer_form_GDItemAnimationBehavior.GDItemAnimationBehavior, "add") && __traits(getOverloads, org_allbinary_game_layer_form_GDItemAnimationBehavior.GDItemAnimationBehavior, "add").length > 0) alias add = org_allbinary_game_layer_form_GDItemAnimationBehavior.GDItemAnimationBehavior.add;
    static if (__traits(hasMember, org_allbinary_game_layer_form_GDItemAnimationBehavior.GDItemAnimationBehavior, "onMotionGestureEvent") && __traits(getOverloads, org_allbinary_game_layer_form_GDItemAnimationBehavior.GDItemAnimationBehavior, "onMotionGestureEvent").length > 0) alias onMotionGestureEvent = org_allbinary_game_layer_form_GDItemAnimationBehavior.GDItemAnimationBehavior.onMotionGestureEvent;
    static if (__traits(hasMember, org_allbinary_game_layer_form_GDItemAnimationBehavior.GDItemAnimationBehavior, "keyPressed") && __traits(getOverloads, org_allbinary_game_layer_form_GDItemAnimationBehavior.GDItemAnimationBehavior, "keyPressed").length > 0) alias keyPressed = org_allbinary_game_layer_form_GDItemAnimationBehavior.GDItemAnimationBehavior.keyPressed;
    static if (__traits(hasMember, org_allbinary_game_layer_form_GDItemAnimationBehavior.GDItemAnimationBehavior, "setFocus") && __traits(getOverloads, org_allbinary_game_layer_form_GDItemAnimationBehavior.GDItemAnimationBehavior, "setFocus").length > 0) alias setFocus = org_allbinary_game_layer_form_GDItemAnimationBehavior.GDItemAnimationBehavior.setFocus;
    

    this()
    {
    }
    

    override IndexedAnimation[] init_(GDObject gdObject, AnimationInterfaceFactoryInterface[] animationInterfaceFactoryInterfaceArray)
    {
        throw jthrowable(new JRuntimeException());
    }
    

    override void setAnimationArray(IndexedAnimation[] animationArray)
    {
    }
    

    override void add(GDGameLayer gameLayer)
    {
    }
    

    void itemStateChanged(GDGameLayer gameLayerAsItem)
    {
    }
    

    override void onMotionGestureEvent(MotionGestureEvent motionGestureEvent)
    {
    }
    

    override void keyPressed(int keyCode)
    {
    }
    

    override void setFocus(bool hasFocus)
    {
    }
}

