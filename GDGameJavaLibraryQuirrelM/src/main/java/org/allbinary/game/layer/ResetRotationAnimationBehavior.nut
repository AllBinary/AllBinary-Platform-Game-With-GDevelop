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

::ResetRotationAnimationBehavior <- class(::ResetAnimationBehavior) {
    static jclassname = "ResetRotationAnimationBehavior";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "ResetRotationAnimationBehavior"];
    frameUtil = null;

    function initFields_ResetRotationAnimationBehavior() {
        this.frameUtil = ::FrameUtil.getInstance_0();
    }

    function jinit_ResetRotationAnimationBehavior_0() {
        if (::ResetRotationAnimationBehavior.jclinitstate[0] != 3) ::jclinit(::ResetRotationAnimationBehavior);
        ::ResetAnimationBehavior.jinit_ResetAnimationBehavior_0.call(this);
        this.initFields_ResetRotationAnimationBehavior();
        return this;
    }
    function staticGet_instance() {
        if (::ResetRotationAnimationBehavior.jclinitstate[0] != 3) {
            ::jclinit(::ResetRotationAnimationBehavior);
            if (!("ResetRotationAnimationBehavior.instance" in ::jstatic)) {
                ::jstatic["ResetRotationAnimationBehavior.instance"] <- null;
                ::jstatic["ResetRotationAnimationBehavior.instance"] <- ::ResetRotationAnimationBehavior().jinit_ResetRotationAnimationBehavior_0();
            }
        }
        return ::jstatic["ResetRotationAnimationBehavior.instance"];
    }
    function staticSet_instance(value) {
        if (::ResetRotationAnimationBehavior.jclinitstate[0] != 3) ::jclinit(::ResetRotationAnimationBehavior);
        ::jstatic["ResetRotationAnimationBehavior.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ResetRotationAnimationBehavior, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ResetRotationAnimationBehavior.staticGet_instance();
    }
    

    function resetAnimation_2(indexedAnimationInterfaceArray, animationIndex) {
        indexedAnimationInterfaceArray[animationIndex].setFrame_1(this.frameUtil.getFrameForAngle_2(::jshort(0), 1));
    }
}


