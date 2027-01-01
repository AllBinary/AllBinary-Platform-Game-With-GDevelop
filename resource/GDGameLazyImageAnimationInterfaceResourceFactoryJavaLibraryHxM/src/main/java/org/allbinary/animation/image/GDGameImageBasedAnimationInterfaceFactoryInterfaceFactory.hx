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
package org.allbinary.animation.image;

import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.feature.GraphicsFeatureFactory;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
import org.allbinary.image.ImageCache;
import org.allbinary.image.ImageCacheFactory;
import org.allbinary.logic.StdUtil;

class GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory {
    public static final DEFAULT_IMAGE_ANIMATIONS : String = "Image Animations";
    public function new(name : String) {
        super(name, StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable());
    }

    // throws Exception
    public override function init(level : Int) : Void {
        this.initImageCache(ImageCacheFactory.getInstance(), level);
    }

    // throws Exception
    public override function initImageCache(imageCache : ImageCache, level : Int) : Void {
        if (this.isInitialized()) {
            return;
        }
        final portion : Int = 120;
        final loadingString : String = Std.string(this) + " Loading: ";
        var index : Int = 0;
        var progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance();
        progressCanvas.addNormalPortion(portion, loadingString + index++);
        this.addRectangles();
        progressCanvas.addNormalPortion(portion, loadingString + index++);
        super.init(level);
    }

    public override function isLoadingLevel(level : Int) : Bool {
        if (level > 0 && level < Integer.MAX_VALUE - 100) {
            return true;
        } else {
            return super.isLoadingLevel(level);
        }
    }

    public override function isFeature() : Bool {
        var features : Features = Features.getInstance();
        if (features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) && features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS) && !features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            return true;
        } else {
            return false;
        }
    }

    // throws Exception
    private function addRectangles() : Void {
    }

}

