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
module org_allbinary_game_layer_GDRotationBehavior;

import jall;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_animation_NullRotationAnimationFactory;
static import org_allbinary_animation_RotationAnimation;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_graphics_GraphicsStrings;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_math_FrameUtil;
static import org_allbinary_game_layer_GDAnimationBehaviorBase;
static import org_allbinary_game_layer_GDGameLayer;

class GDRotationBehavior : org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase
{
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias NullRotationAnimationFactory = org_allbinary_animation_NullRotationAnimationFactory.NullRotationAnimationFactory;
    alias RotationAnimation = org_allbinary_animation_RotationAnimation.RotationAnimation;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias GraphicsStrings = org_allbinary_graphics_GraphicsStrings.GraphicsStrings;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias FrameUtil = org_allbinary_math_FrameUtil.FrameUtil;
    alias GDAnimationBehaviorBase = org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    FrameUtil frameUtil; alias frameUtil_jfield = frameUtil;
    RotationAnimation[] rotationAnimationInterfaceArrayP; alias rotationAnimationInterfaceArrayP_jfield = rotationAnimationInterfaceArrayP;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDRotationBehavior()
{
    this.frameUtil = FrameUtil.getInstance();
    this.rotationAnimationInterfaceArrayP = NullRotationAnimationFactory.getFactoryInstance().NULL_ROTATION_ANIMATION_ARRAY;
}

this()
{
    this.jfields_GDRotationBehavior();
}
    static if (__traits(hasMember, org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase, "init_") && __traits(getOverloads, org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase, "init_").length > 0) alias init_ = org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase.init_;
    static if (__traits(hasMember, org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase, "setAnimationArray") && __traits(getOverloads, org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase, "setAnimationArray").length > 0) alias setAnimationArray = org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase.setAnimationArray;
    static if (__traits(hasMember, org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase, "set") && __traits(getOverloads, org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase, "set").length > 0) alias set = org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase.set;
    static if (__traits(hasMember, org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase, "setRotation") && __traits(getOverloads, org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase, "setRotation").length > 0) alias setRotation = org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase.setRotation;
    static if (__traits(hasMember, org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase, "toString") && __traits(getOverloads, org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase, "toString").length > 0) alias toString = org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase.toString;
    

    override IndexedAnimation[] init_(GDObject gdObject, AnimationInterfaceFactoryInterface[] animationInterfaceFactoryInterfaceArray)
    {
        int size = cast(int) animationInterfaceFactoryInterfaceArray.length;
        RotationAnimation[] initIndexedAnimationInterfaceArray = jnewArray!(RotationAnimation[])(size);
        for (int index = 0; index < size; index++) {
            try { try {
                initIndexedAnimationInterfaceArray[index] = jcast!(RotationAnimation)(animationInterfaceFactoryInterfaceArray[index].getInstance(0));
            } catch (JRangeError jrange) { throw jindexException(jrange); } } catch (JException e) {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(jstr(new StringMaker().append(jstr(animationInterfaceFactoryInterfaceArray[index])).append(" index: ").appendint(index)), this, commonStrings.CONSTRUCTOR, e);
                this.logUtil.put(jstr(gdObject), this, commonStrings.CONSTRUCTOR, e);
            }
        }
        this.rotationAnimationInterfaceArrayP = initIndexedAnimationInterfaceArray;
        return jarrayOf!(IndexedAnimation[])(initIndexedAnimationInterfaceArray);
    }
    

    override void setAnimationArray(IndexedAnimation[] rotationAnimationInterfaceArray)
    {
        this.rotationAnimationInterfaceArrayP = jarrayOf!(RotationAnimation[])(rotationAnimationInterfaceArray);
    }
    

    RotationAnimation[] getRotationAnimationInterfaceArray()
    {
        return this.rotationAnimationInterfaceArrayP;
    }
    

    override void set(GDGameLayer gameLayer, GDObject gdObject)
    {
        int size = cast(int) this.rotationAnimationInterfaceArrayP.length;
        for (int index = 0; index < size; index++) {
            this.rotationAnimationInterfaceArrayP[index].setFrame(this.frameUtil.getFrameForAngle(cast(short) (0), 1));
        }
    }
    

    override void setRotation(GDGameLayer gameLayer, short angleAdjustment)
    {
        GDObject gdObject = gameLayer.gdObject;
        RotationAnimation rotationAnimation;
        rotationAnimation = this.rotationAnimationInterfaceArrayP[gdObject.animation];
        if (cast(int) (angleAdjustment) > 0) {
            short value = angleAdjustment;
            while (cast(int) (value) > 0) {
                rotationAnimation.nextRotation();
                value--;
            }
        } else {
            short value = angleAdjustment;
            while (cast(int) (value) < 0) {
                rotationAnimation.previousRotation();
                value++;
            }
        }
    }
    

    override void toString(GDObject gdObject, StringMaker stringBuffer)
    {
        RotationAnimation rotationAnimation = this.rotationAnimationInterfaceArrayP[gdObject.animation];
        stringBuffer.append(GraphicsStrings.getInstance().ANGLE).appendint(cast(int) (rotationAnimation.getAngleInfoP().getAngle()));
    }
}

