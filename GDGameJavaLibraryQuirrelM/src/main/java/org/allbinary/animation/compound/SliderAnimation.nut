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

//Similar to ScollBar
::SliderAnimation <- class(::IndexedAnimation) {
    static jclassname = "SliderAnimation";
    static jpackage = "org.allbinary.animation.compound";
    static jinterfaces = " ";
    animationInterfaceArray = null;
    width = 0;
    height = 0;
    dx = 0;
    value = 0;
    hasFocus = false;

    function initFields_SliderAnimation() {
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_SliderAnimation_4(animationInterfaceArray, width, height, animationBehavior) {
        ::IndexedAnimation.jinit_IndexedAnimation_1.call(this, animationBehavior);
        this.initFields_SliderAnimation();
        this.animationInterfaceArray = animationInterfaceArray;
        this.dx = this.animationInterfaceArray[3].getDx_0();
        this.width = width;
        this.height = height;
        local animation = this.animationInterfaceArray[4];
        if (::SWTUtil.staticGet_isSWT()) {
            local h = this.dxhack_0();
            animation.setDy_1(::jint((::jint(-h) / 3) * 2));
        } else {
            local h = this.dxhack_0();
            animation.setDy_1(::jint(::jint(-h) + ((h / 10))));
        }
        return this;
    }
    

    function dxhack_0() {
        if (::J2MEUtil.isHTML_0()) {
            return (::jint(this.height * 2) / 3);
        } else {
            return this.height;
        }
    }
    

    function setFrame_1(frameIndex) {
        for (local index = this.animationInterfaceArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            this.animationInterfaceArray[index].setFrame_1(frameIndex);
        }
    }
    

    function getFrame_0() {
        return this.animationInterfaceArray[0].getFrame_0();
    }
    

    function getSize_0() {
        return this.animationInterfaceArray[0].getSize_0();
    }
    

    function previousFrame_0() {
        for (local index = this.animationInterfaceArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            this.animationInterfaceArray[index].previousFrame_0();
        }
    }
    

    function setSequence_1(sequence) {
    }
    

    function getSequence_0() {
        return ::PrimitiveIntUtil.getArrayInstance_0();
    }
    

    function nextFrame_0() {
        for (local index = this.animationInterfaceArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            this.animationInterfaceArray[index].nextFrame_0();
        }
    }
    

    function paintXY_3(graphics, x, y) {
        local size = this.animationInterfaceArray.len();
        for (local index = 0; (index < size); index++) {
            this.animationInterfaceArray[index].paintXY_3(graphics, x, y);
        }
    }
    

    function paintThreedXYZ_4(graphics, x, y, z) {
        local size = this.animationInterfaceArray.len();
        for (local index = 0; (index < size); index++) {
            this.animationInterfaceArray[index].paintThreedXYZ_4(graphics, x, y, z);
        }
    }
    

    function getAnimationInterfaceArray_0() {
        return this.animationInterfaceArray;
    }
    

    function setAnimationInterfaceArray_1(animationInterfaceArray) {
        this.animationInterfaceArray = animationInterfaceArray;
    }
    

    function setValue_1(value) {
        if (((value >= 0) && (value < 101))) {
            this.value = value;
            local newDx = ::jint(this.dx + ((::jint(value * this.width) / 100)));
            this.animationInterfaceArray[3].setDx_1(newDx);
            local customTextAnimation = (this.animationInterfaceArray[4]);
            customTextAnimation.setText_1(::Integer.toString_1(this.value));
            customTextAnimation.setDx_1(::jint(::jint(newDx + ((this.getThumbWidth_0() / 2))) - ((customTextAnimation.getWidth_0() / 2))));
        }
    }
    

    function setValue2_1(thumbX) {
        local usedThumbX = thumbX;
        local maxX = this.width;
        if (((thumbX >= this.dx) && (thumbX < ::jint(this.dx + this.width)))) {
        } else if ((thumbX < 0)) {
            usedThumbX = 0;
        } else if ((thumbX > maxX)) {
            usedThumbX = maxX;
        }
        local value = (::jint(::jint(100 * usedThumbX) / this.width));
        if ((value > 100)) {
            value = 100;
        }
        this.setValue_1(value);
    }
    

    function getThumbDx_0() {
        return this.animationInterfaceArray[3].getDx_0();
    }
    

    function getThumbWidth_0() {
        return this.animationInterfaceArray[3].getWidth_0();
    }
    

    function getValue_0() {
        return this.value;
    }
    

    function setFocus_1(hasFocus) {
        this.hasFocus = hasFocus;
    }
}


