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
module org_allbinary_animation_image_GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory;

import jall;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;
static import org_allbinary_image_opengles_OpenGLImageCacheFactory;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_GraphicsFeatureFactory;
static import org_allbinary_animation_image_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;

class GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory : org_allbinary_animation_image_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
{
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    alias OpenGLImageCacheFactory = org_allbinary_image_opengles_OpenGLImageCacheFactory.OpenGLImageCacheFactory;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GraphicsFeatureFactory = org_allbinary_game_configuration_feature_GraphicsFeatureFactory.GraphicsFeatureFactory;
    alias GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_image_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
    static if (__traits(hasMember, org_allbinary_animation_image_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "init_") && __traits(getOverloads, org_allbinary_animation_image_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "init_").length > 0) alias init_ = org_allbinary_animation_image_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.init_;
    static if (__traits(hasMember, org_allbinary_animation_image_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "isFeature") && __traits(getOverloads, org_allbinary_animation_image_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "isFeature").length > 0) alias isFeature = org_allbinary_animation_image_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.isFeature;
    

    this()
    {
        super("Early OpenGL Image Animations");
    }
    

    override void init_(int level)
    {
        super.initImageCache(OpenGLImageCacheFactory.getInstance(), level);
    }
    

    override bool isFeature()
    {
        Features features = Features.getInstance();
        if (features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) && features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS) && features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            return true;
        } else {
            return false;
        }
        return false;
    }
}

