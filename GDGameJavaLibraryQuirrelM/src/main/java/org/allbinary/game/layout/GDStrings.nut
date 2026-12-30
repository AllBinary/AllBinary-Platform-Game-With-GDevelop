/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

::GDStrings <- class(::JObject) {
    static jclassname = "GDStrings";
    static jpackage = "org.allbinary.game.layout";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDStrings"];
    CANVAS_NEW = null;
    SCENE_NEW = null;
    LONG_RUNNING_WHILE_LOOP = null;

    function initFields_GDStrings() {
        this.CANVAS_NEW = "Canvas is to new to process this action: ";
        this.SCENE_NEW = "Scene is to new to process this action: ";
        this.LONG_RUNNING_WHILE_LOOP = " Long Running While Loop: ";
    }

    function jinit_GDStrings_0() {
        if (::GDStrings.jclinitstate[0] != 3) ::jclinit(::GDStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDStrings();
        return this;
    }
    function staticGet_instance() {
        if (::GDStrings.jclinitstate[0] != 3) {
            ::jclinit(::GDStrings);
            if (!("GDStrings.instance" in ::jstatic)) {
                ::jstatic["GDStrings.instance"] <- null;
                ::jstatic["GDStrings.instance"] <- ::GDStrings().jinit_GDStrings_0();
            }
        }
        return ::jstatic["GDStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::GDStrings.jclinitstate[0] != 3) ::jclinit(::GDStrings);
        ::jstatic["GDStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDStrings.staticGet_instance();
    }
}


