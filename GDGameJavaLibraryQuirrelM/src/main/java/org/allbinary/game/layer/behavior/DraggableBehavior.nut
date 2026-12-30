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
// package org.allbinary.game.layer.behavior

::DraggableBehavior <- class(::GDBehavior) {
    static jclassname = "DraggableBehavior";
    static jpackage = "org.allbinary.game.layer.behavior";
    static jinterfaces = " ";
    static jclinitstate = [0, "DraggableBehavior"];

    function initFields_DraggableBehavior() {
    }
    function staticGet_instance() {
        if (::DraggableBehavior.jclinitstate[0] != 3) {
            ::jclinit(::DraggableBehavior);
            if (!("DraggableBehavior.instance" in ::jstatic)) {
                ::jstatic["DraggableBehavior.instance"] <- null;
                ::jstatic["DraggableBehavior.instance"] <- ::DraggableBehavior().jinit_DraggableBehavior_0();
            }
        }
        return ::jstatic["DraggableBehavior.instance"];
    }
    function staticSet_instance(value) {
        if (::DraggableBehavior.jclinitstate[0] != 3) ::jclinit(::DraggableBehavior);
        ::jstatic["DraggableBehavior.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DraggableBehavior, ["instance"]);
    }
    

    function getInstance_0() {
        return ::DraggableBehavior.staticGet_instance();
    }
    

    function jinit_DraggableBehavior_0() {
        if (::DraggableBehavior.jclinitstate[0] != 3) ::jclinit(::DraggableBehavior);
        ::GDBehavior.jinit_GDBehavior_0.call(this);
        this.initFields_DraggableBehavior();
        return this;
    }
    

    function process_3(gameLayerList, index, graphics) {
        return false;
    }
}


