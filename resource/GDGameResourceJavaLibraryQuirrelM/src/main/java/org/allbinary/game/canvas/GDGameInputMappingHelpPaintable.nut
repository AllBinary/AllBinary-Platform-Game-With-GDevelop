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

::GDGameInputMappingHelpPaintable <- class(::InputMappingHelpPaintable) {
    static jclassname = "GDGameInputMappingHelpPaintable";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " AnimationInterface ";
    static jclinitstate = [0, "GDGameInputMappingHelpPaintable"];

    function initFields_GDGameInputMappingHelpPaintable() {
    }
    function staticGet_SINGLETON() {
        if (::GDGameInputMappingHelpPaintable.jclinitstate[0] != 3) {
            ::jclinit(::GDGameInputMappingHelpPaintable);
            if (!("GDGameInputMappingHelpPaintable.SINGLETON" in ::jstatic)) {
                ::jstatic["GDGameInputMappingHelpPaintable.SINGLETON"] <- null;
                ::jstatic["GDGameInputMappingHelpPaintable.SINGLETON"] <- ::GDGameInputMappingHelpPaintable().jinit_GDGameInputMappingHelpPaintable_0();
            }
        }
        return ::jstatic["GDGameInputMappingHelpPaintable.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::GDGameInputMappingHelpPaintable.jclinitstate[0] != 3) ::jclinit(::GDGameInputMappingHelpPaintable);
        ::jstatic["GDGameInputMappingHelpPaintable.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDGameInputMappingHelpPaintable, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::GDGameInputMappingHelpPaintable.staticGet_SINGLETON();
    }
    

    function jinit_GDGameInputMappingHelpPaintable_0() {
        if (::GDGameInputMappingHelpPaintable.jclinitstate[0] != 3) ::jclinit(::GDGameInputMappingHelpPaintable);
        ::InputMappingHelpPaintable.jinit_InputMappingHelpPaintable_3.call(this, ::GDGameGameInputMappingFactory.getInstance_0().get_0(), ::BasicColorFactory.getInstance_0().BLACK, ::BasicColorFactory.getInstance_0().YELLOW);
        this.initFields_GDGameInputMappingHelpPaintable();
        return this;
    }
    

    function paintXY_3(graphics, x, y) {
    }
    

    function paintThreedXYZ_4(graphics, x, y, z) {
    }
    

    function nextFrame_0() {
    }
}


