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

class J2MEGDGameStaticInitializer : GDGameStaticInitializer
{
    

    J2MEGDGameStaticInitializer@ jinit_J2MEGDGameStaticInitializer(ResourceInitialization@[]@ resourceInitializationArray, int portion)
    {
        this.jinit_GDGameStaticInitializer(resourceInitializationArray, portion);
        return this;
    }
    

    void initFeatureResources()
    {
        FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance().add(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::DEFAULT_IMAGE_ANIMATIONS));
    }
}

