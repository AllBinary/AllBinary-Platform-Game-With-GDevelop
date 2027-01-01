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

class GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory : BaseResourceAnimationInterfaceFactoryInterfaceFactory
{
    

    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory@ jinit_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(string name)
    {
        auto jo1 = StdUtil::getInstance().createHashtable(); auto jo2 = StdUtil::getInstance().createHashtable(); this.jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory(name, jo1, jo2, StdUtil::getInstance().createHashtable());
        return this;
    }
    

    void init(int level)
    {
        this.initImageCache(ImageCacheFactory::getInstance(), level);
    }
    

    void initImageCache(ImageCache@ imageCache, int level)
    {
        if (this.isInitialized()) {
            return;
        }
        int portion = 120;
        string loadingString = this.toString() + " Loading: ";
        int index = 0;
        ProgressCanvas@ progressCanvas = ProgressCanvasFactory::getInstance();
        progressCanvas.addNormalPortion(portion, loadingString + jstr(index++));
        this.addRectangles();
        progressCanvas.addNormalPortion(portion, loadingString + jstr(index++));
        BaseResourceAnimationInterfaceFactoryInterfaceFactory::init(level);
    }
    

    bool isLoadingLevel(int level)
    {
        if (level > 0 && level < Integer::MAX_VALUE - 100) {
            return true;
        } else {
            return BaseResourceAnimationInterfaceFactoryInterfaceFactory::isLoadingLevel(level);
        }
        return false;
    }
    

    bool isFeature()
    {
        Features@ features = Features::getInstance();
        if (features.isFeature(GraphicsFeatureFactory::getInstance().IMAGE_GRAPHICS) && features.isFeature(GraphicsFeatureFactory::getInstance().IMAGE_TO_ARRAY_GRAPHICS) && !features.isDefault(OpenGLFeatureFactory::getInstance().OPENGL)) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    void addRectangles()
    {
    }
}

namespace GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory
{
    const string DEFAULT_IMAGE_ANIMATIONS = "Image Animations";
}

