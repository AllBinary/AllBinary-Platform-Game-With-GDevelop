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

::TempMovementBehavior <- class(::JObject) {
    static jclassname = "TempMovementBehavior";
    static jpackage = "org.allbinary.game.layer.special";
    static jinterfaces = " ";
    static jclinitstate = [0, "TempMovementBehavior"];

    function initFields_TempMovementBehavior() {
    }

    function jinit_TempMovementBehavior_0() {
        if (::TempMovementBehavior.jclinitstate[0] != 3) ::jclinit(::TempMovementBehavior);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TempMovementBehavior();
        return this;
    }
    function staticGet_NULL_TEMP_MOVEMENT_BEHAVIOR() {
        if (::TempMovementBehavior.jclinitstate[0] != 3) {
            ::jclinit(::TempMovementBehavior);
            if (!("TempMovementBehavior.NULL_TEMP_MOVEMENT_BEHAVIOR" in ::jstatic)) {
                ::jstatic["TempMovementBehavior.NULL_TEMP_MOVEMENT_BEHAVIOR"] <- null;
                ::jstatic["TempMovementBehavior.NULL_TEMP_MOVEMENT_BEHAVIOR"] <- ::TempMovementBehavior().jinit_TempMovementBehavior_0();
            }
        }
        return ::jstatic["TempMovementBehavior.NULL_TEMP_MOVEMENT_BEHAVIOR"];
    }
    function staticSet_NULL_TEMP_MOVEMENT_BEHAVIOR(value) {
        if (::TempMovementBehavior.jclinitstate[0] != 3) ::jclinit(::TempMovementBehavior);
        ::jstatic["TempMovementBehavior.NULL_TEMP_MOVEMENT_BEHAVIOR"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TempMovementBehavior, ["NULL_TEMP_MOVEMENT_BEHAVIOR"]);
    }
}


