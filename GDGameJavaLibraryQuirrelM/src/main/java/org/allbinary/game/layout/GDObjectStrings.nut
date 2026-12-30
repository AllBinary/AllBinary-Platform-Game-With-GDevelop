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
// package org.allbinary.game.layout

::GDObjectStrings <- class(::JObject) {
    static jclassname = "GDObjectStrings";
    static jpackage = "org.allbinary.game.layout";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDObjectStrings"];
    GDOBJECT = null;
    NAME = null;
    GD_GAME_LAYER_WAS_NULL = null;
    CALLING_GDNODE = null;

    function initFields_GDObjectStrings() {
        this.GDOBJECT = "GDObject";
        this.NAME = "name";
        this.GD_GAME_LAYER_WAS_NULL = "GDGameLayer was null";
        this.CALLING_GDNODE = " calling GDNode: ";
    }

    function jinit_GDObjectStrings_0() {
        if (::GDObjectStrings.jclinitstate[0] != 3) ::jclinit(::GDObjectStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDObjectStrings();
        return this;
    }
    function staticGet_instance() {
        if (::GDObjectStrings.jclinitstate[0] != 3) {
            ::jclinit(::GDObjectStrings);
            if (!("GDObjectStrings.instance" in ::jstatic)) {
                ::jstatic["GDObjectStrings.instance"] <- null;
                ::jstatic["GDObjectStrings.instance"] <- ::GDObjectStrings().jinit_GDObjectStrings_0();
            }
        }
        return ::jstatic["GDObjectStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::GDObjectStrings.jclinitstate[0] != 3) ::jclinit(::GDObjectStrings);
        ::jstatic["GDObjectStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDObjectStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDObjectStrings.staticGet_instance();
    }
}


