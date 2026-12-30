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

::GDIndividualAnimationBehaviorFactory <- class(::GDAnimationBehaviorBaseFactory) {
    static jclassname = "GDIndividualAnimationBehaviorFactory";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDIndividualAnimationBehaviorFactory"];

    function initFields_GDIndividualAnimationBehaviorFactory() {
    }

    function jinit_GDIndividualAnimationBehaviorFactory_0() {
        if (::GDIndividualAnimationBehaviorFactory.jclinitstate[0] != 3) ::jclinit(::GDIndividualAnimationBehaviorFactory);
        ::GDAnimationBehaviorBaseFactory.jinit_GDAnimationBehaviorBaseFactory_0.call(this);
        this.initFields_GDIndividualAnimationBehaviorFactory();
        return this;
    }
    function staticGet_instance() {
        if (::GDIndividualAnimationBehaviorFactory.jclinitstate[0] != 3) {
            ::jclinit(::GDIndividualAnimationBehaviorFactory);
            if (!("GDIndividualAnimationBehaviorFactory.instance" in ::jstatic)) {
                ::jstatic["GDIndividualAnimationBehaviorFactory.instance"] <- null;
                ::jstatic["GDIndividualAnimationBehaviorFactory.instance"] <- ::GDIndividualAnimationBehaviorFactory().jinit_GDIndividualAnimationBehaviorFactory_0();
            }
        }
        return ::jstatic["GDIndividualAnimationBehaviorFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GDIndividualAnimationBehaviorFactory.jclinitstate[0] != 3) ::jclinit(::GDIndividualAnimationBehaviorFactory);
        ::jstatic["GDIndividualAnimationBehaviorFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDIndividualAnimationBehaviorFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDIndividualAnimationBehaviorFactory.staticGet_instance();
    }
    

    function create_0() {
        return ::GDIndividualAnimationBehavior().jinit_GDIndividualAnimationBehavior_0();
    }
}


