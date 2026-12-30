/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.animation.compound

::SliderAnimationInterfaceFactory <- class(::CompoundAnimationInterfaceFactory) {
    static jclassname = "SliderAnimationInterfaceFactory";
    static jpackage = "org.allbinary.animation.compound";
    static jinterfaces = " ";
    width = 0;
    height = 0;
    scaleProperties = null;

    function initFields_SliderAnimationInterfaceFactory() {
        ;
        ;
        this.scaleProperties = ::ScaleProperties.staticGet_instance();
    }
    

    function jinit_SliderAnimationInterfaceFactory_4(basicAnimationInterfaceFactoryInterfaceArray, width, height, animationBehaviorFactory) {
        ::CompoundAnimationInterfaceFactory.jinit_CompoundAnimationInterfaceFactory_2.call(this, basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory);
        this.initFields_SliderAnimationInterfaceFactory();
        this.width = width;
        this.height = height;
        return this;
    }
    

    function createArray_1(size) {
        return ::jnewarray(size, null);
    }
    

    function createAnimation_1(animationInterfaceArray) {
        return ::SliderAnimation().jinit_SliderAnimation_4(animationInterfaceArray, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight, this.animationBehaviorFactory.getOrCreateInstance_0());
    }
    

    function setInitialScale_1(scaleProperties) {
        this.scaleProperties = scaleProperties;
    }
}


