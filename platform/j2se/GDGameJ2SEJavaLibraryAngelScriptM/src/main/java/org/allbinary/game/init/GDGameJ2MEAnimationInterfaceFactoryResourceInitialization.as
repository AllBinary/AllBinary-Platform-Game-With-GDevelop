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
        FeaturedAnimationInterfaceFactoryInterfaceFactory@ featuredAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance();
        featuredAnimationInterfaceFactoryInterfaceFactory.add(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::DEFAULT_IMAGE_ANIMATIONS));
        featuredAnimationInterfaceFactoryInterfaceFactory.add(GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory());
    }
}

