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
// package org.allbinary.media.audio

::GDGameSoundsFactory <- class(::JObject) {
    static jclassname = "GDGameSoundsFactory";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDGameSoundsFactory"];

    function initFields_GDGameSoundsFactory() {
    }

    function jinit_GDGameSoundsFactory_0() {
        if (::GDGameSoundsFactory.jclinitstate[0] != 3) ::jclinit(::GDGameSoundsFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDGameSoundsFactory();
        return this;
    }
    function staticGet_STATIC() {
        if (::GDGameSoundsFactory.jclinitstate[0] != 3) {
            ::jclinit(::GDGameSoundsFactory);
            if (!("GDGameSoundsFactory.STATIC" in ::jstatic)) {
                ::jstatic["GDGameSoundsFactory.STATIC"] <- null;
                ::jstatic["GDGameSoundsFactory.STATIC"] <- ::GDGameSounds().jinit_GDGameSounds_0();
            }
        }
        return ::jstatic["GDGameSoundsFactory.STATIC"];
    }
    function staticSet_STATIC(value) {
        if (::GDGameSoundsFactory.jclinitstate[0] != 3) ::jclinit(::GDGameSoundsFactory);
        ::jstatic["GDGameSoundsFactory.STATIC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDGameSoundsFactory, ["STATIC"]);
    }
    

    function getInstance_0() {
        return ::GDGameSoundsFactory.staticGet_STATIC();
    }
}


