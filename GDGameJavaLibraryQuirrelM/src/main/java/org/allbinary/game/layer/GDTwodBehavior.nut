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

::GDTwodBehavior <- class(::JObject) {
    static jclassname = "GDTwodBehavior";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    animationBehavior = null;
    rotationRemainder = 0.0;

    function initFields_GDTwodBehavior() {
        ;
        ;
    }
    

    function jinit_GDTwodBehavior_1(animationBehavior) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDTwodBehavior();
        this.animationBehavior = animationBehavior;
        return this;
    }
    

    function process_2(gdObject, rotationAnimation) {
    }
    

    function reset_2(gameLayer, gdObject) {
        this.rotationRemainder = 0.0;
        this.animationBehavior.set_2(gameLayer, gdObject);
    }
    

    function updateRotation_2(gameLayer, timeDelta) {
        local gdObject = gameLayer.gdObject;
        local newPortion = (::jtofloat(::jfdiv(::jtofloat(gdObject.rotationP * ::jtofloat(timeDelta)), ::jtofloat(1000.0))));
        this.rotationRemainder = ::jtofloat(this.rotationRemainder + newPortion);
        local angleAdjustment = ::jshort(::jd2i(this.rotationRemainder));
        if ((::jint(angleAdjustment) != 0)) {
            local adjustedAngle2 = ::jint(gdObject.angleP + angleAdjustment);
            while ((adjustedAngle2 > 359)) {
                adjustedAngle2 -= (adjustedAngle2 >= -2147483288 ? 360 : 360 - 4294967296);
            }
            while ((adjustedAngle2 < 0)) {
                adjustedAngle2 += (adjustedAngle2 <= 2147483287 ? 360 : 360 - 4294967296);
            }
            gdObject.setAngle_1(::jshort(adjustedAngle2));
            gdObject.angleP = ::jshort(adjustedAngle2);
            this.getAnimationBehavior_0().setRotation_2(gameLayer, angleAdjustment);
            this.rotationRemainder = ::jtofloat(this.rotationRemainder - ::jtofloat(angleAdjustment));
        } else {
        }
    }
    

    function getAnimationBehavior_0() {
        return this.animationBehavior;
    }
}


