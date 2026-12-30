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
// package org.allbinary.game.init

::GDGameStaticInitializerFactory <- class(::BasicBuildGameInitializerFactory) {
    static jclassname = "GDGameStaticInitializerFactory";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDGameStaticInitializerFactory"];

    function initFields_GDGameStaticInitializerFactory() {
    }

    function jinit_GDGameStaticInitializerFactory_0() {
        if (::GDGameStaticInitializerFactory.jclinitstate[0] != 3) ::jclinit(::GDGameStaticInitializerFactory);
        ::BasicBuildGameInitializerFactory.jinit_BasicBuildGameInitializerFactory_0.call(this);
        this.initFields_GDGameStaticInitializerFactory();
        return this;
    }
    function staticGet_STATIC() {
        if (::GDGameStaticInitializerFactory.jclinitstate[0] != 3) {
            ::jclinit(::GDGameStaticInitializerFactory);
            if (!("GDGameStaticInitializerFactory.STATIC" in ::jstatic)) {
                ::jstatic["GDGameStaticInitializerFactory.STATIC"] <- null;
                ::jstatic["GDGameStaticInitializerFactory.STATIC"] <- ::J2MEGDGameStaticInitializer().jinit_J2MEGDGameStaticInitializer_2([::GDGameJ2MEEarlyResourceInitialization().jinit_GDGameJ2MEEarlyResourceInitialization_0(), ::GDGameResourceInitialization().jinit_GDGameResourceInitialization_0(), ::GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization().jinit_GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_0(), ::GDGameJ2MEAnimationInterfaceFactoryResourceInitialization().jinit_GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_0()], 15);
            }
        }
        return ::jstatic["GDGameStaticInitializerFactory.STATIC"];
    }
    function staticSet_STATIC(value) {
        if (::GDGameStaticInitializerFactory.jclinitstate[0] != 3) ::jclinit(::GDGameStaticInitializerFactory);
        ::jstatic["GDGameStaticInitializerFactory.STATIC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDGameStaticInitializerFactory, ["STATIC"]);
    }
    

    function getInstance_0() {
        return ::GDGameStaticInitializerFactory.staticGet_STATIC();
    }
}


