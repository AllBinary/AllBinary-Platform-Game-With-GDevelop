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
module org_allbinary_game_init_GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization;

import jall;
static import org_allbinary_animation_image_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
static import org_allbinary_animation_image_GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory;
static import org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory;
static import org_allbinary_game_resource_ResourceInitialization;

class GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization : org_allbinary_game_resource_ResourceInitialization.ResourceInitialization
{
    alias GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_image_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
    alias GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_image_GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory;
    alias FeaturedAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory.FeaturedAnimationInterfaceFactoryInterfaceFactory;
    alias ResourceInitialization = org_allbinary_game_resource_ResourceInitialization.ResourceInitialization;
    static if (__traits(hasMember, org_allbinary_game_resource_ResourceInitialization.ResourceInitialization, "init_") && __traits(getOverloads, org_allbinary_game_resource_ResourceInitialization.ResourceInitialization, "init_").length > 0) alias init_ = org_allbinary_game_resource_ResourceInitialization.ResourceInitialization.init_;
    

    this()
    {
    }
    

    override void init_()
    {
        FeaturedAnimationInterfaceFactoryInterfaceFactory featuredAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance();
        featuredAnimationInterfaceFactoryInterfaceFactory.add(new GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_EARLY_IMAGE_ANIMATIONS));
        featuredAnimationInterfaceFactoryInterfaceFactory.add(new GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory());
    }
}

