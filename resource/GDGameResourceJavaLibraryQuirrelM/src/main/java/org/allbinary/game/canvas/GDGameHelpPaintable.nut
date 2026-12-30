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
// package org.allbinary.game.canvas

::GDGameHelpPaintable <- class(::HelpPaintable) {
    static jclassname = "GDGameHelpPaintable";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDGameHelpPaintable"];

    function initFields_GDGameHelpPaintable() {
    }
    function staticGet_SINGLETON() {
        if (::GDGameHelpPaintable.jclinitstate[0] != 3) {
            ::jclinit(::GDGameHelpPaintable);
            if (!("GDGameHelpPaintable.SINGLETON" in ::jstatic)) {
                ::jstatic["GDGameHelpPaintable.SINGLETON"] <- null;
                ::jstatic["GDGameHelpPaintable.SINGLETON"] <- ::GDGameHelpPaintable().jinit_GDGameHelpPaintable_0();
            }
        }
        return ::jstatic["GDGameHelpPaintable.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::GDGameHelpPaintable.jclinitstate[0] != 3) ::jclinit(::GDGameHelpPaintable);
        ::jstatic["GDGameHelpPaintable.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDGameHelpPaintable, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::GDGameHelpPaintable.staticGet_SINGLETON();
    }
    

    function jinit_GDGameHelpPaintable_0() {
        if (::GDGameHelpPaintable.jclinitstate[0] != 3) ::jclinit(::GDGameHelpPaintable);
        ::HelpPaintable.jinit_HelpPaintable_3.call(this, "Help Screen", ::BasicColorFactory.getInstance_0().BLACK, ::BasicColorFactory.getInstance_0().RED);
        this.initFields_GDGameHelpPaintable();
        this.setInputInfoP_1(["Line 1", "Line 2"]);
        return this;
    }
}


