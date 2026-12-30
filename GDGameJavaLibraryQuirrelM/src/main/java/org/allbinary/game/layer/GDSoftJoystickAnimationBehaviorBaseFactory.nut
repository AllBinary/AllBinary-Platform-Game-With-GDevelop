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

::GDSoftJoystickAnimationBehaviorBaseFactory <- class(::GDAnimationBehaviorBaseFactory) {
    static jclassname = "GDSoftJoystickAnimationBehaviorBaseFactory";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDSoftJoystickAnimationBehaviorBaseFactory"];

    function initFields_GDSoftJoystickAnimationBehaviorBaseFactory() {
    }

    function jinit_GDSoftJoystickAnimationBehaviorBaseFactory_0() {
        if (::GDSoftJoystickAnimationBehaviorBaseFactory.jclinitstate[0] != 3) ::jclinit(::GDSoftJoystickAnimationBehaviorBaseFactory);
        ::GDAnimationBehaviorBaseFactory.jinit_GDAnimationBehaviorBaseFactory_0.call(this);
        this.initFields_GDSoftJoystickAnimationBehaviorBaseFactory();
        return this;
    }
    function staticGet_instance() {
        if (::GDSoftJoystickAnimationBehaviorBaseFactory.jclinitstate[0] != 3) {
            ::jclinit(::GDSoftJoystickAnimationBehaviorBaseFactory);
            if (!("GDSoftJoystickAnimationBehaviorBaseFactory.instance" in ::jstatic)) {
                ::jstatic["GDSoftJoystickAnimationBehaviorBaseFactory.instance"] <- null;
                ::jstatic["GDSoftJoystickAnimationBehaviorBaseFactory.instance"] <- ::GDSoftJoystickAnimationBehaviorBaseFactory().jinit_GDSoftJoystickAnimationBehaviorBaseFactory_0();
            }
        }
        return ::jstatic["GDSoftJoystickAnimationBehaviorBaseFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GDSoftJoystickAnimationBehaviorBaseFactory.jclinitstate[0] != 3) ::jclinit(::GDSoftJoystickAnimationBehaviorBaseFactory);
        ::jstatic["GDSoftJoystickAnimationBehaviorBaseFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDSoftJoystickAnimationBehaviorBaseFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDSoftJoystickAnimationBehaviorBaseFactory.staticGet_instance();
    }
    

    function create_0() {
        return ::GDSoftJoystickAnimationBehavior().jinit_GDSoftJoystickAnimationBehavior_0();
    }
}


