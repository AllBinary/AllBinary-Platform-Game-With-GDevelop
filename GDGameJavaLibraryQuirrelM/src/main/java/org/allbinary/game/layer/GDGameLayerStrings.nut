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
// package org.allbinary.game.layer

::GDGameLayerStrings <- class(::JObject) {
    static jclassname = "GDGameLayerStrings";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDGameLayerStrings"];
    ADD_FORCE_AL = null;
    LENGTH = null;
    MULTIPLE_TIMES = null;

    function initFields_GDGameLayerStrings() {
        this.ADD_FORCE_AL = "AddForceUsingPolarCoordinates";
        this.LENGTH = "length: ";
        this.MULTIPLE_TIMES = "Attempting to add to cache more than 1 time: ";
    }

    function jinit_GDGameLayerStrings_0() {
        if (::GDGameLayerStrings.jclinitstate[0] != 3) ::jclinit(::GDGameLayerStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDGameLayerStrings();
        return this;
    }
    function staticGet_instance() {
        if (::GDGameLayerStrings.jclinitstate[0] != 3) {
            ::jclinit(::GDGameLayerStrings);
            if (!("GDGameLayerStrings.instance" in ::jstatic)) {
                ::jstatic["GDGameLayerStrings.instance"] <- null;
                ::jstatic["GDGameLayerStrings.instance"] <- ::GDGameLayerStrings().jinit_GDGameLayerStrings_0();
            }
        }
        return ::jstatic["GDGameLayerStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::GDGameLayerStrings.jclinitstate[0] != 3) ::jclinit(::GDGameLayerStrings);
        ::jstatic["GDGameLayerStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDGameLayerStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDGameLayerStrings.staticGet_instance();
    }
}


