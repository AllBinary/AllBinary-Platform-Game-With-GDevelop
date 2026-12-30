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

::GDSingleAnimationBehaviorFactory <- class(::GDAnimationBehaviorBaseFactory) {
    static jclassname = "GDSingleAnimationBehaviorFactory";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDSingleAnimationBehaviorFactory"];

    function initFields_GDSingleAnimationBehaviorFactory() {
    }

    function jinit_GDSingleAnimationBehaviorFactory_0() {
        if (::GDSingleAnimationBehaviorFactory.jclinitstate[0] != 3) ::jclinit(::GDSingleAnimationBehaviorFactory);
        ::GDAnimationBehaviorBaseFactory.jinit_GDAnimationBehaviorBaseFactory_0.call(this);
        this.initFields_GDSingleAnimationBehaviorFactory();
        return this;
    }
    function staticGet_instance() {
        if (::GDSingleAnimationBehaviorFactory.jclinitstate[0] != 3) {
            ::jclinit(::GDSingleAnimationBehaviorFactory);
            if (!("GDSingleAnimationBehaviorFactory.instance" in ::jstatic)) {
                ::jstatic["GDSingleAnimationBehaviorFactory.instance"] <- null;
                ::jstatic["GDSingleAnimationBehaviorFactory.instance"] <- ::GDSingleAnimationBehaviorFactory().jinit_GDSingleAnimationBehaviorFactory_0();
            }
        }
        return ::jstatic["GDSingleAnimationBehaviorFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GDSingleAnimationBehaviorFactory.jclinitstate[0] != 3) ::jclinit(::GDSingleAnimationBehaviorFactory);
        ::jstatic["GDSingleAnimationBehaviorFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDSingleAnimationBehaviorFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDSingleAnimationBehaviorFactory.staticGet_instance();
    }
    

    function create_0() {
        return ::GDSingleAnimationBehavior().jinit_GDSingleAnimationBehavior_0();
    }
}


