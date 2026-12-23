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

using System;
using System.Linq;
using OpenGLFeatureFactory = org.allbinary.graphics.opengles.OpenGLFeatureFactory;
using BaseResourceAnimationInterfaceFactoryInterfaceFactory = org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory;
using Features = org.allbinary.game.configuration.feature.Features;
using GraphicsFeatureFactory = org.allbinary.game.configuration.feature.GraphicsFeatureFactory;
using ProgressCanvas = org.allbinary.graphics.canvas.transition.progress.ProgressCanvas;
using ProgressCanvasFactory = org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
using ImageCache = org.allbinary.image.ImageCache;
using ImageCacheFactory = org.allbinary.image.ImageCacheFactory;
using StdUtil = org.allbinary.logic.StdUtil;

namespace org.allbinary.animation.image;

public class GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory : BaseResourceAnimationInterfaceFactoryInterfaceFactory
{
    public const string DEFAULT_IMAGE_ANIMATIONS = "Image Animations";
    public GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(string name) : base(name, StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable())
    {
        // Constructor invocation emitted in the initializer.
    }

    // throws Exception
    public override void init(int level)
    {
        this.initImageCache(ImageCacheFactory.getInstance(), level);
    }

    // throws Exception
    public override void initImageCache(ImageCache imageCache, int level)
    {
        if (this.isInitialized()) {
            return;
        }
        int portion = 120;
        string loadingString = JavaText.of(this.ToString()) + " Loading: ";
        int index = 0;
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        progressCanvas.addNormalPortion(portion, JavaText.of(loadingString) + index++);
        this.addRectangles();
        progressCanvas.addNormalPortion(portion, JavaText.of(loadingString) + index++);
        base.init(level);
    }

    public override bool isLoadingLevel(int level)
    {
        if (level > 0 && level < unchecked(int.MaxValue - 100)) {
            return true;
        } else {
            return base.isLoadingLevel(level);
        }
    }

    public override bool isFeature()
    {
        Features features = Features.getInstance();
        if (features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) && features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS) && !features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            return true;
        } else {
            return false;
        }
    }

    // throws Exception
    private void addRectangles()
    {
    }

}

