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

class GDGameJ2MEAnimationInterfaceFactoryResourceInitialization : ResourceInitialization
{
    

    GDGameJ2MEAnimationInterfaceFactoryResourceInitialization@ jinit_GDGameJ2MEAnimationInterfaceFactoryResourceInitialization()
    {
        this.jinit_ResourceInitialization();
        return this;
    }
    

    void init()
    {
        FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance().add(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory::createFactory());
        FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance().add(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::DEFAULT_EARLY_IMAGE_ANIMATIONS));
        FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance().add(TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory().jinit_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory());
        FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance().add(GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory());
    }
}

