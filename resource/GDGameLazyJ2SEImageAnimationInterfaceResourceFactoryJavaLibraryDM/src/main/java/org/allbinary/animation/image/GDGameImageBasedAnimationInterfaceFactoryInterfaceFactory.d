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
module org_allbinary_animation_image_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory;

import jall;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;
static import org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_GraphicsFeatureFactory;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvas;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory;
static import org_allbinary_image_ImageCache;
static import org_allbinary_image_ImageCacheFactory;
static import org_allbinary_logic_StdUtil;

class GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory : org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory
{
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    alias BaseResourceAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GraphicsFeatureFactory = org_allbinary_game_configuration_feature_GraphicsFeatureFactory.GraphicsFeatureFactory;
    alias ProgressCanvas = org_allbinary_graphics_canvas_transition_progress_ProgressCanvas.ProgressCanvas;
    alias ProgressCanvasFactory = org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory.ProgressCanvasFactory;
    alias ImageCache = org_allbinary_image_ImageCache.ImageCache;
    alias ImageCacheFactory = org_allbinary_image_ImageCacheFactory.ImageCacheFactory;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    enum string DEFAULT_IMAGE_ANIMATIONS = "Image Animations";
    static if (__traits(hasMember, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "init_") && __traits(getOverloads, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "init_").length > 0) alias init_ = org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory.init_;
    static if (__traits(hasMember, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "initImageCache") && __traits(getOverloads, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "initImageCache").length > 0) alias initImageCache = org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory.initImageCache;
    static if (__traits(hasMember, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "isLoadingLevel") && __traits(getOverloads, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "isLoadingLevel").length > 0) alias isLoadingLevel = org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory.isLoadingLevel;
    static if (__traits(hasMember, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "isFeature") && __traits(getOverloads, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "isFeature").length > 0) alias isFeature = org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory.isFeature;
    

    this(string name)
    {
        super(name, StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable());
    }
    

    override void init_(int level)
    {
        this.initImageCache(ImageCacheFactory.getInstance(), level);
    }
    

    override void initImageCache(ImageCache imageCache, int level)
    {
        if (this.isInitialized()) {
            return;
        }
        int portion = 120;
        string loadingString = jstr(this.toString()) ~ " Loading: ";
        int index = 0;
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        progressCanvas.addNormalPortion(portion, jstr(loadingString) ~ jstr(index++));
        this.addRectangles();
        progressCanvas.addNormalPortion(portion, jstr(loadingString) ~ jstr(index++));
        super.init_(level);
    }
    

    override bool isLoadingLevel(int level)
    {
        if (level > 0 && level < Integer.MAX_VALUE - 100) {
            return true;
        } else {
            return super.isLoadingLevel(level);
        }
        return false;
    }
    

    override bool isFeature()
    {
        Features features = Features.getInstance();
        if (features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) && features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS) && !features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

    private void addRectangles()
    {
    }
}

