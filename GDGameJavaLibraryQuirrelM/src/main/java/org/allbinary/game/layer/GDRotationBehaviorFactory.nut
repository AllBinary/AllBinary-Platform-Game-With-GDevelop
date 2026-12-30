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

::GDRotationBehaviorFactory <- class(::GDAnimationBehaviorBaseFactory) {
    static jclassname = "GDRotationBehaviorFactory";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDRotationBehaviorFactory"];

    function initFields_GDRotationBehaviorFactory() {
    }

    function jinit_GDRotationBehaviorFactory_0() {
        if (::GDRotationBehaviorFactory.jclinitstate[0] != 3) ::jclinit(::GDRotationBehaviorFactory);
        ::GDAnimationBehaviorBaseFactory.jinit_GDAnimationBehaviorBaseFactory_0.call(this);
        this.initFields_GDRotationBehaviorFactory();
        return this;
    }
    function staticGet_instance() {
        if (::GDRotationBehaviorFactory.jclinitstate[0] != 3) {
            ::jclinit(::GDRotationBehaviorFactory);
            if (!("GDRotationBehaviorFactory.instance" in ::jstatic)) {
                ::jstatic["GDRotationBehaviorFactory.instance"] <- null;
                ::jstatic["GDRotationBehaviorFactory.instance"] <- ::GDRotationBehaviorFactory().jinit_GDRotationBehaviorFactory_0();
            }
        }
        return ::jstatic["GDRotationBehaviorFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GDRotationBehaviorFactory.jclinitstate[0] != 3) ::jclinit(::GDRotationBehaviorFactory);
        ::jstatic["GDRotationBehaviorFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDRotationBehaviorFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDRotationBehaviorFactory.staticGet_instance();
    }
    

    function create_0() {
        return ::GDRotationBehavior().jinit_GDRotationBehavior_0();
    }
}


