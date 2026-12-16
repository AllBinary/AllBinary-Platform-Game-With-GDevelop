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
module org_allbinary_game_init_GDGameJ2MEAnimationInterfaceFactoryResourceInitialization;

import jall;
static import org_allbinary_animation_image_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory;
static import org_allbinary_animation_image_GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory;
static import org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory;
static import org_allbinary_game_resource_ResourceInitialization;

class GDGameJ2MEAnimationInterfaceFactoryResourceInitialization : org_allbinary_game_resource_ResourceInitialization.ResourceInitialization
{
    alias GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_image_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory;
    alias GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_image_GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory;
    alias FeaturedAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_FeaturedAnimationInterfaceFactoryInterfaceFactory.FeaturedAnimationInterfaceFactoryInterfaceFactory;
    alias ResourceInitialization = org_allbinary_game_resource_ResourceInitialization.ResourceInitialization;
    static if (__traits(hasMember, org_allbinary_game_resource_ResourceInitialization.ResourceInitialization, "init_") && __traits(getOverloads, org_allbinary_game_resource_ResourceInitialization.ResourceInitialization, "init_").length > 0) alias init_ = org_allbinary_game_resource_ResourceInitialization.ResourceInitialization.init_;
    

    this()
    {
    }
    

    override void init_()
    {
        FeaturedAnimationInterfaceFactoryInterfaceFactory featuredAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance();
        featuredAnimationInterfaceFactoryInterfaceFactory.add(new GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_IMAGE_ANIMATIONS));
        featuredAnimationInterfaceFactoryInterfaceFactory.add(new GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory());
    }
}

