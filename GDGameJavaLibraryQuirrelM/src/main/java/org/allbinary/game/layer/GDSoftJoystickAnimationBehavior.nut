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
// package org.allbinary.game.layer

::GDSoftJoystickAnimationBehavior <- class(::GDAnimationBehaviorBase) {
    static jclassname = "GDSoftJoystickAnimationBehavior";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    touchMotionGestureFactory = null;
    initialX = 0;
    initialY = 0;

    function initFields_GDSoftJoystickAnimationBehavior() {
        this.touchMotionGestureFactory = ::TouchMotionGestureFactory.getInstance_0();
        ;
        ;
    }

    function jinit_GDSoftJoystickAnimationBehavior_0() {
        ::GDAnimationBehaviorBase.jinit_GDAnimationBehaviorBase_0.call(this);
        this.initFields_GDSoftJoystickAnimationBehavior();
        return this;
    }
    

    function init_2(gdObject, animationInterfaceFactoryInterfaceArray) {
        local indexedAnimationArray = ::GDAnimationBehaviorBase.init_2.call(this, gdObject, animationInterfaceFactoryInterfaceArray);
        local simultaneousCompoundIndexedAnimation = indexedAnimationArray[0];
        local animation = simultaneousCompoundIndexedAnimation.getAnimationInterfaceArray_0()[1];
        if (::GDConfig.getInstance_0().isFingerControls_0()) {
            animation.setDx_1((gdObject.width >> (2 & 31)));
            animation.setDy_1((gdObject.height >> (2 & 31)));
        }
        this.initialX = animation.getDx_0();
        this.initialY = animation.getDy_0();
        return indexedAnimationArray;
    }
    

    function set_2(gameLayer, gdObject) {
        local simultaneousCompoundIndexedAnimation = gameLayer.getIndexedAnimationInterfaceArray_0()[0];
        local animation = simultaneousCompoundIndexedAnimation.getAnimationInterfaceArray_0()[1];
        local softJoystickInterface = gdObject;
        local point = softJoystickInterface.getPoint_0();
        if ((point == ::PointFactory.getInstance_0().ZERO_ZERO)) {
            animation.setDx_1(this.initialX);
            animation.setDy_1(this.initialY);
        } else {
            animation.setDx_1(::jint(::jint(point.getX_0() - gameLayer.getXP_0()) - ((gameLayer.getWidth_0() >> (2 & 31)))));
            animation.setDy_1(::jint(::jint(point.getY_0() - gameLayer.getYP_0()) - ((gameLayer.getHeight_0() >> (2 & 31)))));
        }
    }
}


