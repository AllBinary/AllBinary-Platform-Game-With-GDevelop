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
module org_allbinary_game_init_J2MEGDGameStaticInitializer;

import jall;
static import org_allbinary_animation_image_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory;
static import org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory;
static import org_allbinary_game_resource_ResourceInitialization;
static import org_allbinary_game_init_GDGameStaticInitializer;

class J2MEGDGameStaticInitializer : org_allbinary_game_init_GDGameStaticInitializer.GDGameStaticInitializer
{
    alias GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_image_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory;
    alias FeaturedAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory.FeaturedAnimationInterfaceFactoryInterfaceFactory;
    alias ResourceInitialization = org_allbinary_game_resource_ResourceInitialization.ResourceInitialization;
    alias GDGameStaticInitializer = org_allbinary_game_init_GDGameStaticInitializer.GDGameStaticInitializer;
    

    this(ResourceInitialization[] resourceInitializationArray, int portion)
    {
        super(resourceInitializationArray, portion);
    }
    

    void initFeatureResources()
    {
        FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().add(new GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_IMAGE_ANIMATIONS));
    }
}

