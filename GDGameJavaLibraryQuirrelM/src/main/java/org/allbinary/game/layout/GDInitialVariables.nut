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
// package org.allbinary.game.layout

::GDInitialVariables <- class(::JObject) {
    static jclassname = "GDInitialVariables";
    static jpackage = "org.allbinary.game.layout";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDInitialVariables"];

    function initFields_GDInitialVariables() {
    }

    function jinit_GDInitialVariables_0() {
        if (::GDInitialVariables.jclinitstate[0] != 3) ::jclinit(::GDInitialVariables);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDInitialVariables();
        return this;
    }
    function staticGet_instance() {
        if (::GDInitialVariables.jclinitstate[0] != 3) {
            ::jclinit(::GDInitialVariables);
            if (!("GDInitialVariables.instance" in ::jstatic)) {
                ::jstatic["GDInitialVariables.instance"] <- null;
                ::jstatic["GDInitialVariables.instance"] <- ::GDInitialVariables().jinit_GDInitialVariables_0();
            }
        }
        return ::jstatic["GDInitialVariables.instance"];
    }
    function staticSet_instance(value) {
        if (::GDInitialVariables.jclinitstate[0] != 3) ::jclinit(::GDInitialVariables);
        ::jstatic["GDInitialVariables.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDInitialVariables, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDInitialVariables.staticGet_instance();
    }
    

    function reset_0() {
    }
}


