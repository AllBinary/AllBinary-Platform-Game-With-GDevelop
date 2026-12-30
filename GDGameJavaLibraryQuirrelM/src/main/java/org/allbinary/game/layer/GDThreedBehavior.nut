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

::GDThreedBehavior <- class(::GDTwodBehavior) {
    static jclassname = "GDThreedBehavior";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    rotationAnimationInterfaceArray = null;
    rotationRemainderZ = 0.0;

    function initFields_GDThreedBehavior() {
        ;
        ;
    }
    

    function jinit_GDThreedBehavior_2(animationBehavior, rotationAnimationInterfaceArray) {
        ::GDTwodBehavior.jinit_GDTwodBehavior_1.call(this, animationBehavior);
        this.initFields_GDThreedBehavior();
        this.rotationAnimationInterfaceArray = rotationAnimationInterfaceArray;
        return this;
    }
    

    function reset_2(gameLayer, gdObject) {
        ::GDTwodBehavior.reset_2.call(this, gameLayer, gdObject);
        this.rotationRemainderZ = 0.0;
    }
    

    function updateRotation_2(gameLayer, timeDelta) {
        ::GDTwodBehavior.updateRotation_2.call(this, gameLayer, timeDelta);
        local gdObject = gameLayer.gdObject;
        local newPortion = (::jtofloat(::jfdiv(::jtofloat(gdObject.rotationZP * ::jtofloat(timeDelta)), ::jtofloat(1000.0))));
        this.rotationRemainderZ = ::jtofloat(this.rotationRemainderZ + newPortion);
        local angleAdjustment = ::jshort(::jd2i(this.rotationRemainderZ));
        if ((::jint(angleAdjustment) != 0)) {
            gdObject.angleP = ::jshort((::jint(gdObject.angleP + angleAdjustment)));
            this.setRotationZ_2(gdObject, angleAdjustment);
            this.rotationRemainderZ = ::jtofloat(this.rotationRemainderZ - ::jtofloat(angleAdjustment));
        } else {
        }
    }
    

    function setRotationZ_2(gdObject, angleAdjustment) {
        local rotationAnimation = this.rotationAnimationInterfaceArray[gdObject.animation];
        if ((::jint(angleAdjustment) > 0)) {
            local value = angleAdjustment;
            while ((::jint(value) > 0)) {
                rotationAnimation.nextRotationZ_0();
                value = ::jshort(value - 1);
            }
        } else {
            local value = angleAdjustment;
            while ((::jint(value) < 0)) {
                rotationAnimation.previousRotationZ_0();
                value = ::jshort(value + 1);
            }
        }
    }
}


