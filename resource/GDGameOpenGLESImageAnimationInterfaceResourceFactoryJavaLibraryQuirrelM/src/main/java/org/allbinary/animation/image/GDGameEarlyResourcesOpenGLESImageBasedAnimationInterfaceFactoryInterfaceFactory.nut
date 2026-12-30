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
// package org.allbinary.animation.image

::GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory <- class(::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) {
    static jclassname = "GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";

    function initFields_GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory() {
    }
    

    function jinit_GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_0() {
        ::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1.call(this, "Early OpenGL Image Animations");
        this.initFields_GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory();
        return this;
    }
    

    function init_1(level) {
        ::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.initImageCache_2.call(this, ::OpenGLImageCacheFactory.getInstance_0(), level);
    }
    

    function isFeature_0() {
        local features = ::Features.getInstance_0();
        if (((features.isFeature_1(::GraphicsFeatureFactory.getInstance_0().IMAGE_GRAPHICS) && features.isFeature_1(::GraphicsFeatureFactory.getInstance_0().IMAGE_TO_ARRAY_GRAPHICS)) && features.isDefault_1(::OpenGLFeatureFactory.getInstance_0().OPENGL))) {
            return true;
        } else {
            return false;
        }
    }
}


