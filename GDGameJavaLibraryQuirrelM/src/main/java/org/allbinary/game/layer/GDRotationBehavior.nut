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

::GDRotationBehavior <- class(::GDAnimationBehaviorBase) {
    static jclassname = "GDRotationBehavior";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    frameUtil = null;
    rotationAnimationInterfaceArrayP = null;

    function initFields_GDRotationBehavior() {
        this.frameUtil = ::FrameUtil.getInstance_0();
        this.rotationAnimationInterfaceArrayP = ::NullRotationAnimationFactory.getFactoryInstance_0().NULL_ROTATION_ANIMATION_ARRAY;
    }

    function jinit_GDRotationBehavior_0() {
        ::GDAnimationBehaviorBase.jinit_GDAnimationBehaviorBase_0.call(this);
        this.initFields_GDRotationBehavior();
        return this;
    }
    

    function init_2(gdObject, animationInterfaceFactoryInterfaceArray) {
        local size = animationInterfaceFactoryInterfaceArray.len();
        local initIndexedAnimationInterfaceArray = ::jnewarray(size, null);
        for (local index = 0; (index < size); index++) {
            try {
                initIndexedAnimationInterfaceArray[index] = animationInterfaceFactoryInterfaceArray[index].getInstance_1(0);
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(animationInterfaceFactoryInterfaceArray[index], "toString_0")).append_1(" index: ").appendint_1(index), "toString_0"), this, commonStrings.CONSTRUCTOR, e);
                this.logUtil.put_4(::jcall(gdObject, "toString_0"), this, commonStrings.CONSTRUCTOR, e);
                } else {
                    throw jcaught0;
                }
            }
        }
        this.rotationAnimationInterfaceArrayP = initIndexedAnimationInterfaceArray;
        return initIndexedAnimationInterfaceArray;
    }
    

    function setAnimationArray_1(rotationAnimationInterfaceArray) {
        this.rotationAnimationInterfaceArrayP = rotationAnimationInterfaceArray;
    }
    

    function getRotationAnimationInterfaceArray_0() {
        return this.rotationAnimationInterfaceArrayP;
    }
    

    function set_2(gameLayer, gdObject) {
        local size = this.rotationAnimationInterfaceArrayP.len();
        for (local index = 0; (index < size); index++) {
            this.rotationAnimationInterfaceArrayP[index].setFrame_1(this.frameUtil.getFrameForAngle_2(::jshort(0), 1));
        }
    }
    

    function setRotation_2(gameLayer, angleAdjustment) {
        local gdObject = gameLayer.gdObject;
        local rotationAnimation = null;
        rotationAnimation = this.rotationAnimationInterfaceArrayP[gdObject.animation];
        if ((::jint(angleAdjustment) > 0)) {
            local value = angleAdjustment;
            while ((::jint(value) > 0)) {
                rotationAnimation.nextRotation_0();
                value = ::jshort(value - 1);
            }
        } else {
            local value = angleAdjustment;
            while ((::jint(value) < 0)) {
                rotationAnimation.previousRotation_0();
                value = ::jshort(value + 1);
            }
        }
    }
    

    function toString_2(gdObject, stringBuffer) {
        local rotationAnimation = this.rotationAnimationInterfaceArrayP[gdObject.animation];
        stringBuffer.append_1(::GraphicsStrings.getInstance_0().ANGLE).appendint_1(::jint(rotationAnimation.getAngleInfoP_0().getAngle_0()));
    }
}


