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
// package org.allbinary.game.gd.input

::GDGameGameInputMappingFactory <- class(::JObject) {
    static jclassname = "GDGameGameInputMappingFactory";
    static jpackage = "org.allbinary.game.gd.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDGameGameInputMappingFactory"];
    gameInputMappingArray = null;

    function initFields_GDGameGameInputMappingFactory() {
        this.gameInputMappingArray = ::jnewarray(7, null);
    }
    function staticGet_SINGLETON() {
        if (::GDGameGameInputMappingFactory.jclinitstate[0] != 3) {
            ::jclinit(::GDGameGameInputMappingFactory);
            if (!("GDGameGameInputMappingFactory.SINGLETON" in ::jstatic)) {
                ::jstatic["GDGameGameInputMappingFactory.SINGLETON"] <- null;
                ::jstatic["GDGameGameInputMappingFactory.SINGLETON"] <- ::GDGameGameInputMappingFactory().jinit_GDGameGameInputMappingFactory_0();
            }
        }
        return ::jstatic["GDGameGameInputMappingFactory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::GDGameGameInputMappingFactory.jclinitstate[0] != 3) ::jclinit(::GDGameGameInputMappingFactory);
        ::jstatic["GDGameGameInputMappingFactory.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDGameGameInputMappingFactory, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::GDGameGameInputMappingFactory.staticGet_SINGLETON();
    }
    

    function jinit_GDGameGameInputMappingFactory_0() {
        if (::GDGameGameInputMappingFactory.jclinitstate[0] != 3) ::jclinit(::GDGameGameInputMappingFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDGameGameInputMappingFactory();
        local gameKeyFactory = ::GameKeyFactory.getInstance_0();
        this.gameInputMappingArray[0] = ::GameInputMapping().jinit_GameInputMapping_2("Fire", gameKeyFactory.KEY_NUM1);
        this.gameInputMappingArray[1] = ::GameInputMapping().jinit_GameInputMapping_2("Up", gameKeyFactory.UP);
        this.gameInputMappingArray[2] = ::GameInputMapping().jinit_GameInputMapping_2("Left", gameKeyFactory.LEFT);
        this.gameInputMappingArray[3] = ::GameInputMapping().jinit_GameInputMapping_2("Right", gameKeyFactory.RIGHT);
        this.gameInputMappingArray[4] = ::GameInputMapping().jinit_GameInputMapping_2("Down", gameKeyFactory.DOWN);
        this.gameInputMappingArray[5] = ::GameInputMapping().jinit_GameInputMapping_2("Zoom Out", gameKeyFactory.KEY_NUM3);
        this.gameInputMappingArray[6] = ::GameInputMapping().jinit_GameInputMapping_2("Zoom In", gameKeyFactory.KEY_NUM0);
        return this;
    }
    

    function get_0() {
        return this.gameInputMappingArray;
    }
}


