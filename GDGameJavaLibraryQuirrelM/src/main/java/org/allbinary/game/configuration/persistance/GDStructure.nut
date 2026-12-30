/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.game.configuration.persistance

::GDStructure <- class(::JObject) {
    static jclassname = "GDStructure";
    static jpackage = "org.allbinary.game.configuration.persistance";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDStructure"];
    Size = 0;

    function initFields_GDStructure() {
        this.Size = ::jint(-1);
    }

    function jinit_GDStructure_0() {
        if (::GDStructure.jclinitstate[0] != 3) ::jclinit(::GDStructure);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDStructure();
        return this;
    }
    function staticGet_instance() {
        if (::GDStructure.jclinitstate[0] != 3) {
            ::jclinit(::GDStructure);
            if (!("GDStructure.instance" in ::jstatic)) {
                ::jstatic["GDStructure.instance"] <- null;
                ::jstatic["GDStructure.instance"] <- ::GDStructure().jinit_GDStructure_0();
            }
        }
        return ::jstatic["GDStructure.instance"];
    }
    function staticSet_instance(value) {
        if (::GDStructure.jclinitstate[0] != 3) ::jclinit(::GDStructure);
        ::jstatic["GDStructure.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDStructure, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDStructure.staticGet_instance();
    }
    

    function getJSONType_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function toJSONAsString_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}


