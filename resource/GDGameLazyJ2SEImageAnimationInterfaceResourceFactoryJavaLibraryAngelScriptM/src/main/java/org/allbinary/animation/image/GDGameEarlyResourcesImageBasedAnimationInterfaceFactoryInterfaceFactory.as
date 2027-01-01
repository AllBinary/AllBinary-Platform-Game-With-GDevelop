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

class GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory : BaseResourceAnimationInterfaceFactoryInterfaceFactory
{
    

    GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory@ jinit_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(string name)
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
        BaseResourceAnimationInterfaceFactoryInterfaceFactory::init(level);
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
    

    bool isLoadingLevel(int level)
    {
        if (level == ResourceLoadingLevelFactory::getInstance().LOAD_EARLY.getLevel()) {
            return true;
        } else {
            return BaseResourceAnimationInterfaceFactoryInterfaceFactory::isLoadingLevel(level);
        }
        return false;
    }
    

    void addRectangles()
    {
    }
}

namespace GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
{
    const string DEFAULT_EARLY_IMAGE_ANIMATIONS = "Early Image Animations";
}

