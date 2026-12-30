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
// package org.allbinary.game.canvas

::GDSceneGlobals <- class(::JObject) {
    static jclassname = "GDSceneGlobals";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDSceneGlobals"];
    instructions = null;
    anyKeyProcessorArray = null;
    inputProcessorArray = null;
    unmappedInputProcessorArray = null;

    function initFields_GDSceneGlobals() {
        this.instructions = ::GDInstructionState().jinit_GDInstructionState_0();
        this.anyKeyProcessorArray = ::jnewarray(1, null);
        this.inputProcessorArray = ::jnewarray(::InputFactory.getInstance_0().MAX, null);
        this.unmappedInputProcessorArray = ::jnewarray(::InputFactory.getInstance_0().MAX, null);
    }

    function jinit_GDSceneGlobals_0() {
        if (::GDSceneGlobals.jclinitstate[0] != 3) ::jclinit(::GDSceneGlobals);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDSceneGlobals();
        return this;
    }
    function staticGet_ACTIVE() {
        if (::GDSceneGlobals.jclinitstate[0] != 3) {
            ::jclinit(::GDSceneGlobals);
            if (!("GDSceneGlobals.ACTIVE" in ::jstatic)) {
                ::jstatic["GDSceneGlobals.ACTIVE"] <- null;
                ::jstatic["GDSceneGlobals.ACTIVE"] <- ::ThreadLocal().jinit_ThreadLocal_0();
            }
        }
        return ::jstatic["GDSceneGlobals.ACTIVE"];
    }
    function staticSet_ACTIVE(value) {
        if (::GDSceneGlobals.jclinitstate[0] != 3) ::jclinit(::GDSceneGlobals);
        ::jstatic["GDSceneGlobals.ACTIVE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDSceneGlobals, ["ACTIVE"]);
    }
    

    function hasCurrent_0() {
        if (::GDSceneGlobals.jclinitstate[0] != 3) ::jclinit(::GDSceneGlobals);
        return (::GDSceneGlobals.staticGet_ACTIVE().get_0() != null);
    }
    

    function deactivate_0() {
        if ((::GDSceneGlobals.staticGet_ACTIVE().get_0() == this)) {
            ::GDSceneGlobals.staticGet_ACTIVE().remove_0();
        }
    }
    

    function current_0() {
        if (::GDSceneGlobals.jclinitstate[0] != 3) ::jclinit(::GDSceneGlobals);
        local globals = ::GDSceneGlobals.staticGet_ACTIVE().get_0();
        if ((globals == null)) {
            throw ::IllegalStateException().jinit_IllegalStateException_1("No active GDevelop scene");
        }
        return globals;
    }
    

    function activate_0() {
        ::GDSceneGlobals.staticGet_ACTIVE().set_1(this);
    }
}

// Public field names match the named children in a GDevelop coordinate array. 
::GDSceneGlobals_VariablePoint <- class(::JObject) {
    static jclassname = "GDSceneGlobals_VariablePoint";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    X = 0.0;
    Y = 0.0;

    function initFields_GDSceneGlobals_VariablePoint() {
            ;
            ;
    }
        

        function jinit_GDSceneGlobals_VariablePoint_2(x, y) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDSceneGlobals_VariablePoint();
            this.X = x;
            this.Y = y;
            return this;
        }
}


