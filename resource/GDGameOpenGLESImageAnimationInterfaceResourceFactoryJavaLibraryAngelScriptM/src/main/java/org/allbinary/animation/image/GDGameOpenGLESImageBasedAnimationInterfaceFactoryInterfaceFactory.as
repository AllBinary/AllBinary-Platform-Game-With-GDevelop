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

class GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory : GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory
{
    

    GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory@ jinit_GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory()
    {
        this.jinit_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory("OpenGL Image Animations");
        return this;
    }
    

    void init(int level)
    {
        GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::initImageCache(OpenGLImageCacheFactory::getInstance(), level);
    }
    

    bool isFeature()
    {
        Features@ features = Features::getInstance();
        if (features.isFeature(GraphicsFeatureFactory::getInstance().IMAGE_GRAPHICS) && features.isFeature(GraphicsFeatureFactory::getInstance().IMAGE_TO_ARRAY_GRAPHICS) && features.isDefault(OpenGLFeatureFactory::getInstance().OPENGL)) {
            return true;
        } else {
            return false;
        }
        return false;
    }
}

