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

::J2MEGDGameStaticInitializer <- class(::GDGameStaticInitializer) {
    static jclassname = "J2MEGDGameStaticInitializer";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " ";

    function initFields_J2MEGDGameStaticInitializer() {
    }
    

    function jinit_J2MEGDGameStaticInitializer_2(resourceInitializationArray, portion) {
        ::GDGameStaticInitializer.jinit_GDGameStaticInitializer_2.call(this, resourceInitializationArray, portion);
        this.initFields_J2MEGDGameStaticInitializer();
        return this;
    }
    

    function initFeatureResources_0() {
        ::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().add_1(::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_1(::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.staticGet_DEFAULT_IMAGE_ANIMATIONS()));
    }
}


