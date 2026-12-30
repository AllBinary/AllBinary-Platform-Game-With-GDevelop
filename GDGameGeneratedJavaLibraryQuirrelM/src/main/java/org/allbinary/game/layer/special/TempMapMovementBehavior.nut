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
// package org.allbinary.game.layer.special

::TempMapMovementBehavior <- class(::TempMovementBehavior) {
    static jclassname = "TempMapMovementBehavior";
    static jpackage = "org.allbinary.game.layer.special";
    static jinterfaces = " ";
    static jclinitstate = [0, "TempMapMovementBehavior"];

    function initFields_TempMapMovementBehavior() {
    }

    function jinit_TempMapMovementBehavior_0() {
        if (::TempMapMovementBehavior.jclinitstate[0] != 3) ::jclinit(::TempMapMovementBehavior);
        ::TempMovementBehavior.jinit_TempMovementBehavior_0.call(this);
        this.initFields_TempMapMovementBehavior();
        return this;
    }
    function staticGet_instance() {
        if (::TempMapMovementBehavior.jclinitstate[0] != 3) {
            ::jclinit(::TempMapMovementBehavior);
            if (!("TempMapMovementBehavior.instance" in ::jstatic)) {
                ::jstatic["TempMapMovementBehavior.instance"] <- null;
                ::jstatic["TempMapMovementBehavior.instance"] <- ::TempMapMovementBehavior().jinit_TempMapMovementBehavior_0();
            }
        }
        return ::jstatic["TempMapMovementBehavior.instance"];
    }
    function staticSet_instance(value) {
        if (::TempMapMovementBehavior.jclinitstate[0] != 3) ::jclinit(::TempMapMovementBehavior);
        ::jstatic["TempMapMovementBehavior.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TempMapMovementBehavior, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TempMapMovementBehavior.staticGet_instance();
    }
}


