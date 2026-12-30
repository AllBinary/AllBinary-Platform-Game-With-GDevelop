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
// package org.allbinary.game.layer

::GDAnimationBehaviorBaseFactory <- class(::JObject) {
    static jclassname = "GDAnimationBehaviorBaseFactory";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDAnimationBehaviorBaseFactory"];

    function initFields_GDAnimationBehaviorBaseFactory() {
    }

    function jinit_GDAnimationBehaviorBaseFactory_0() {
        if (::GDAnimationBehaviorBaseFactory.jclinitstate[0] != 3) ::jclinit(::GDAnimationBehaviorBaseFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDAnimationBehaviorBaseFactory();
        return this;
    }
    function staticGet_instance() {
        if (::GDAnimationBehaviorBaseFactory.jclinitstate[0] != 3) {
            ::jclinit(::GDAnimationBehaviorBaseFactory);
            if (!("GDAnimationBehaviorBaseFactory.instance" in ::jstatic)) {
                ::jstatic["GDAnimationBehaviorBaseFactory.instance"] <- null;
                ::jstatic["GDAnimationBehaviorBaseFactory.instance"] <- ::GDAnimationBehaviorBaseFactory().jinit_GDAnimationBehaviorBaseFactory_0();
            }
        }
        return ::jstatic["GDAnimationBehaviorBaseFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GDAnimationBehaviorBaseFactory.jclinitstate[0] != 3) ::jclinit(::GDAnimationBehaviorBaseFactory);
        ::jstatic["GDAnimationBehaviorBaseFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDAnimationBehaviorBaseFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDAnimationBehaviorBaseFactory.staticGet_instance();
    }
    

    function create_0() {
        return ::GDAnimationBehaviorBase.getInstance_0();
    }
}


