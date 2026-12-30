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

::TempMovementBehaviorFactory <- class(::JObject) {
    static jclassname = "TempMovementBehaviorFactory";
    static jpackage = "org.allbinary.game.layer.special";
    static jinterfaces = " ";
    static jclinitstate = [0, "TempMovementBehaviorFactory"];
    movementBehavior = null;

    function initFields_TempMovementBehaviorFactory() {
        this.movementBehavior = ::TempMovementBehavior.staticGet_NULL_TEMP_MOVEMENT_BEHAVIOR();
    }

    function jinit_TempMovementBehaviorFactory_0() {
        if (::TempMovementBehaviorFactory.jclinitstate[0] != 3) ::jclinit(::TempMovementBehaviorFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TempMovementBehaviorFactory();
        return this;
    }
    function staticGet_instance() {
        if (::TempMovementBehaviorFactory.jclinitstate[0] != 3) {
            ::jclinit(::TempMovementBehaviorFactory);
            if (!("TempMovementBehaviorFactory.instance" in ::jstatic)) {
                ::jstatic["TempMovementBehaviorFactory.instance"] <- null;
                ::jstatic["TempMovementBehaviorFactory.instance"] <- ::TempMovementBehaviorFactory().jinit_TempMovementBehaviorFactory_0();
            }
        }
        return ::jstatic["TempMovementBehaviorFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::TempMovementBehaviorFactory.jclinitstate[0] != 3) ::jclinit(::TempMovementBehaviorFactory);
        ::jstatic["TempMovementBehaviorFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TempMovementBehaviorFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TempMovementBehaviorFactory.staticGet_instance();
    }
}


