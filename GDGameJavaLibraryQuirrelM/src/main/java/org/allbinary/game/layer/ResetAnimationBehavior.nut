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

::ResetAnimationBehavior <- class(::JObject) {
    static jclassname = "ResetAnimationBehavior";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "ResetAnimationBehavior"];

    function initFields_ResetAnimationBehavior() {
    }

    function jinit_ResetAnimationBehavior_0() {
        if (::ResetAnimationBehavior.jclinitstate[0] != 3) ::jclinit(::ResetAnimationBehavior);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ResetAnimationBehavior();
        return this;
    }
    function staticGet_instance() {
        if (::ResetAnimationBehavior.jclinitstate[0] != 3) {
            ::jclinit(::ResetAnimationBehavior);
            if (!("ResetAnimationBehavior.instance" in ::jstatic)) {
                ::jstatic["ResetAnimationBehavior.instance"] <- null;
                ::jstatic["ResetAnimationBehavior.instance"] <- ::ResetAnimationBehavior().jinit_ResetAnimationBehavior_0();
            }
        }
        return ::jstatic["ResetAnimationBehavior.instance"];
    }
    function staticSet_instance(value) {
        if (::ResetAnimationBehavior.jclinitstate[0] != 3) ::jclinit(::ResetAnimationBehavior);
        ::jstatic["ResetAnimationBehavior.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ResetAnimationBehavior, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ResetAnimationBehavior.staticGet_instance();
    }
    

    function resetAnimation_2(indexedAnimationInterfaceArray, animationIndex) {
        indexedAnimationInterfaceArray[animationIndex].setFrame_1(0);
    }
}


