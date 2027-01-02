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

class GDRotationBehavior : GDAnimationBehaviorBase
{
    FrameUtil@ frameUtil;
    RotationAnimation@[]@ rotationAnimationInterfaceArrayP;

    // Java field initializers run after the super constructor
    void jfields_GDRotationBehavior()
    {
    @this.frameUtil = FrameUtil::getInstance();
    @this.rotationAnimationInterfaceArrayP = NullRotationAnimationFactory::getFactoryInstance().NULL_ROTATION_ANIMATION_ARRAY;
    }

    GDRotationBehavior@ jinit_GDRotationBehavior()
    {
        this.jinit_GDAnimationBehaviorBase();
        this.jfields_GDRotationBehavior();
        return this;
    }
    

    IndexedAnimation@[]@ init(GDObject@ gdObject, AnimationInterfaceFactoryInterface@[]@ animationInterfaceFactoryInterfaceArray)
    {
        int size = int(animationInterfaceFactoryInterfaceArray.length());
        RotationAnimation@[]@ initIndexedAnimationInterfaceArray = array<RotationAnimation@>(size);
        for (int index = 0; index < size; index++) {
            try {
                @initIndexedAnimationInterfaceArray[index] = cast<RotationAnimation>(animationInterfaceFactoryInterfaceArray[index].getInstance(0));
            } catch {
                Throwable@ jex0 = jcatch();
                if (cast<Exception>(jex0) !is null) {
                    Exception@ e = cast<Exception>(jex0);
                CommonStrings@ commonStrings = CommonStrings::getInstance();
                auto jo1 = StringMaker().jinit_StringMaker(); this.logUtil.put(jo1.append(animationInterfaceFactoryInterfaceArray[index].toString()).append(" index: ").appendint(index).toString(), this, commonStrings.CONSTRUCTOR, e);
                this.logUtil.put(gdObject.toString(), this, commonStrings.CONSTRUCTOR, e);
                }
                else { jthrow(jex0); }
            }
        }
        @this.rotationAnimationInterfaceArrayP = initIndexedAnimationInterfaceArray;
        return GDRotationBehavior::jarrayCast_IndexedAnimation_RotationAnimation(initIndexedAnimationInterfaceArray);
    }
    

    void setAnimationArray(IndexedAnimation@[]@ rotationAnimationInterfaceArray)
    {
        @this.rotationAnimationInterfaceArrayP = GDRotationBehavior::jarrayCast_RotationAnimation_IndexedAnimation(rotationAnimationInterfaceArray);
    }
    

    RotationAnimation@[]@ getRotationAnimationInterfaceArray()
    {
        return this.rotationAnimationInterfaceArrayP;
    }
    

    void set(GDGameLayer@ gameLayer, GDObject@ gdObject)
    {
        int size = int(this.rotationAnimationInterfaceArrayP.length());
        for (int index = 0; index < size; index++) {
            this.rotationAnimationInterfaceArrayP[index].setFrame(this.frameUtil.getFrameForAngle(int16(0), 1));
        }
    }
    

    void setRotation(GDGameLayer@ gameLayer, int16 angleAdjustment)
    {
        GDObject@ gdObject = gameLayer.gdObject;
        RotationAnimation@ rotationAnimation;
        @rotationAnimation = this.rotationAnimationInterfaceArrayP[gdObject.animation];
        if (int(angleAdjustment) > 0) {
            int16 value = angleAdjustment;
            while (int(value) > 0) {
                rotationAnimation.nextRotation();
                value--;
            }
        } else {
            int16 value = angleAdjustment;
            while (int(value) < 0) {
                rotationAnimation.previousRotation();
                value++;
            }
        }
    }
    

    void toString(GDObject@ gdObject, StringMaker@ stringBuffer)
    {
        RotationAnimation@ rotationAnimation = this.rotationAnimationInterfaceArrayP[gdObject.animation];
        stringBuffer.append(GraphicsStrings::getInstance().ANGLE).appendint(int(rotationAnimation.getAngleInfoP().getAngle()));
    }
}

namespace GDRotationBehavior
{

    RotationAnimation@[]@ jarrayCast_RotationAnimation_IndexedAnimation(IndexedAnimation@[]@ source)
    {
        if (source is null) { return null; }
        RotationAnimation@[]@ result = array<RotationAnimation@>(source.length());
        for (uint i = 0; i < source.length(); i++) { @result[i] = cast<RotationAnimation>(source[i]); }
        return result;
    }

    IndexedAnimation@[]@ jarrayCast_IndexedAnimation_RotationAnimation(RotationAnimation@[]@ source)
    {
        if (source is null) { return null; }
        IndexedAnimation@[]@ result = array<IndexedAnimation@>(source.length());
        for (uint i = 0; i < source.length(); i++) { @result[i] = cast<IndexedAnimation>(source[i]); }
        return result;
    }
}

