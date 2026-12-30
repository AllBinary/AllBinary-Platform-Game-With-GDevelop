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

::TempNoMapMovementBehavior <- class(::TempMovementBehavior) {
    static jclassname = "TempNoMapMovementBehavior";
    static jpackage = "org.allbinary.game.layer.special";
    static jinterfaces = " ";
    static jclinitstate = [0, "TempNoMapMovementBehavior"];

    function initFields_TempNoMapMovementBehavior() {
    }

    function jinit_TempNoMapMovementBehavior_0() {
        if (::TempNoMapMovementBehavior.jclinitstate[0] != 3) ::jclinit(::TempNoMapMovementBehavior);
        ::TempMovementBehavior.jinit_TempMovementBehavior_0.call(this);
        this.initFields_TempNoMapMovementBehavior();
        return this;
    }
    function staticGet_instance() {
        if (::TempNoMapMovementBehavior.jclinitstate[0] != 3) {
            ::jclinit(::TempNoMapMovementBehavior);
            if (!("TempNoMapMovementBehavior.instance" in ::jstatic)) {
                ::jstatic["TempNoMapMovementBehavior.instance"] <- null;
                ::jstatic["TempNoMapMovementBehavior.instance"] <- ::TempNoMapMovementBehavior().jinit_TempNoMapMovementBehavior_0();
            }
        }
        return ::jstatic["TempNoMapMovementBehavior.instance"];
    }
    function staticSet_instance(value) {
        if (::TempNoMapMovementBehavior.jclinitstate[0] != 3) ::jclinit(::TempNoMapMovementBehavior);
        ::jstatic["TempNoMapMovementBehavior.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TempNoMapMovementBehavior, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TempNoMapMovementBehavior.staticGet_instance();
    }
}


