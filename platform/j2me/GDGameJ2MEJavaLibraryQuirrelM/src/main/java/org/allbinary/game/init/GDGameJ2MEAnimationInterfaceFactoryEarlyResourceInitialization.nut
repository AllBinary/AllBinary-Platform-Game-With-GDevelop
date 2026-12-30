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

::GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization <- class(::ResourceInitialization) {
    static jclassname = "GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " ";

    function initFields_GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization() {
    }
    

    function jinit_GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_0() {
        ::ResourceInitialization.jinit_ResourceInitialization_0.call(this);
        this.initFields_GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization();
        return this;
    }
    

    function init_0() {
        local featuredAnimationInterfaceFactoryInterfaceFactory = ::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0();
        featuredAnimationInterfaceFactoryInterfaceFactory.add_1(::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1(::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.staticGet_DEFAULT_EARLY_IMAGE_ANIMATIONS()));
        featuredAnimationInterfaceFactoryInterfaceFactory.add_1(::GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_0());
    }
}


