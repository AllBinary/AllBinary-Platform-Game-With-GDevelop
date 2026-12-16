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

class GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization : ResourceInitialization
{
    

    GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization@ jinit_GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization()
    {
        this.jinit_ResourceInitialization();
        return this;
    }
    

    void init()
    {
        FeaturedAnimationInterfaceFactoryInterfaceFactory@ featuredAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance();
        featuredAnimationInterfaceFactoryInterfaceFactory.add(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::DEFAULT_EARLY_IMAGE_ANIMATIONS));
        featuredAnimationInterfaceFactoryInterfaceFactory.add(GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory());
    }
}

