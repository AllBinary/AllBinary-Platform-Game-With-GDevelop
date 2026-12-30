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

::GDGameJ2MEAnimationInterfaceFactoryResourceInitialization <- class(::ResourceInitialization) {
    static jclassname = "GDGameJ2MEAnimationInterfaceFactoryResourceInitialization";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " ";

    function initFields_GDGameJ2MEAnimationInterfaceFactoryResourceInitialization() {
    }
    

    function jinit_GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_0() {
        ::ResourceInitialization.jinit_ResourceInitialization_0.call(this);
        this.initFields_GDGameJ2MEAnimationInterfaceFactoryResourceInitialization();
        return this;
    }
    

    function init_0() {
        ::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().add_1(::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.createFactory_0());
        ::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().add_1(::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_1(::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.staticGet_DEFAULT_EARLY_IMAGE_ANIMATIONS()));
        ::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().add_1(::TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory().jinit_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory_0());
        ::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().add_1(::GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_0());
    }
}


