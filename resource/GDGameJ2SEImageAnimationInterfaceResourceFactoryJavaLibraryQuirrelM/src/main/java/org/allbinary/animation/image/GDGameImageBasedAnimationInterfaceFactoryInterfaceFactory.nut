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

::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory <- class(::BaseResourceAnimationInterfaceFactoryInterfaceFactory) {
    static jclassname = "GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";

    function initFields_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory() {
    }
    function staticGet_DEFAULT_IMAGE_ANIMATIONS() {
        if (!("GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_IMAGE_ANIMATIONS" in ::jstatic)) {
            ::jstatic["GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_IMAGE_ANIMATIONS"] <- null;
            ::jstatic["GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_IMAGE_ANIMATIONS"] <- "Image Animations";
        }
        return ::jstatic["GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_IMAGE_ANIMATIONS"];
    }
    function staticSet_DEFAULT_IMAGE_ANIMATIONS(value) {
        ::jstatic["GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_IMAGE_ANIMATIONS"] <- value;
        return value;
    };
    

    function jinit_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_1(name) {
        ::BaseResourceAnimationInterfaceFactoryInterfaceFactory.jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4.call(this, name, ::StdUtil.getInstance_0().createHashtable_0(), ::StdUtil.getInstance_0().createHashtable_0(), ::StdUtil.getInstance_0().createHashtable_0());
        this.initFields_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory();
        return this;
    }
    

    function init_1(level) {
        this.initImageCache_2(::ImageCacheFactory.getInstance_0(), level);
    }
    

    function initImageCache_2(imageCache, level) {
        if (this.isInitialized_0()) {
            return;
        }
        local portion = 120;
        local loadingString = (this.toString_0() + " Loading: ");
        local index = 0;
        local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
        progressCanvas.addNormalPortion_2(portion, (loadingString + ::jstr((index++ == 2147483647 ? (index -= 4294967296) + 4294967295 : index - 1))));
        this.addRectangles_0();
        progressCanvas.addNormalPortion_2(portion, (loadingString + ::jstr((index++ == 2147483647 ? (index -= 4294967296) + 4294967295 : index - 1))));
        ::BaseResourceAnimationInterfaceFactoryInterfaceFactory.init_1.call(this, level);
    }
    

    function isLoadingLevel_1(level) {
        if (((level > 0) && (level < ::jint(::Integer.staticGet_MAX_VALUE() - 100)))) {
            return true;
        } else {
            return ::BaseResourceAnimationInterfaceFactoryInterfaceFactory.isLoadingLevel_1.call(this, level);
        }
    }
    

    function isFeature_0() {
        local features = ::Features.getInstance_0();
        if (((features.isFeature_1(::GraphicsFeatureFactory.getInstance_0().IMAGE_GRAPHICS) && features.isFeature_1(::GraphicsFeatureFactory.getInstance_0().IMAGE_TO_ARRAY_GRAPHICS)) && !features.isDefault_1(::OpenGLFeatureFactory.getInstance_0().OPENGL))) {
            return true;
        } else {
            return false;
        }
    }
    

    function addRectangles_0() {
    }
}


