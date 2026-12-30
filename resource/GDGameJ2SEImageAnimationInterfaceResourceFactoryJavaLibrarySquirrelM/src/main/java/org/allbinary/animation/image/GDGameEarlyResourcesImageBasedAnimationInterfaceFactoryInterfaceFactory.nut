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

class GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends ::BaseResourceAnimationInterfaceFactoryInterfaceFactory {
    static jclassname = "GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";

    function initFields_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() {
    }
    function staticGet_DEFAULT_EARLY_IMAGE_ANIMATIONS() {
        if (!("GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_EARLY_IMAGE_ANIMATIONS" in ::jstatic)) {
            ::jstatic["GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_EARLY_IMAGE_ANIMATIONS"] <- null;
            ::jstatic["GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_EARLY_IMAGE_ANIMATIONS"] <- "Early Image Animations";
        }
        return ::jstatic["GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_EARLY_IMAGE_ANIMATIONS"];
    }
    function staticSet_DEFAULT_EARLY_IMAGE_ANIMATIONS(value) {
        ::jstatic["GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_EARLY_IMAGE_ANIMATIONS"] <- value;
        return value;
    };
    

    function jinit_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1(name) {
        base.jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4(name, ::StdUtil.getInstance_0().createHashtable_0(), ::StdUtil.getInstance_0().createHashtable_0(), ::StdUtil.getInstance_0().createHashtable_0());
        this.initFields_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory();
        return this;
    }
    

    function init_1(level) {
        this.initImageCache_2(::ImageCacheFactory.getInstance_0(), level);
    }
    

    function initImageCache_2(imageCache, level) {
        if (this.isInitialized_0()) {
            return;
        }
        base.init_1(level);
    }
    

    function isFeature_0() {
        local features = ::Features.getInstance_0();
        if (((features.isFeature_1(::GraphicsFeatureFactory.getInstance_0().IMAGE_GRAPHICS) && features.isFeature_1(::GraphicsFeatureFactory.getInstance_0().IMAGE_TO_ARRAY_GRAPHICS)) && !features.isDefault_1(::OpenGLFeatureFactory.getInstance_0().OPENGL))) {
            return true;
        } else {
            return false;
        }
    }
    

    function isLoadingLevel_1(level) {
        if ((level == ::ResourceLoadingLevelFactory.getInstance_0().LOAD_EARLY.getLevel_0())) {
            return true;
        } else {
            return base.isLoadingLevel_1(level);
        }
    }
    

    function addRectangles_0() {
    }
}


