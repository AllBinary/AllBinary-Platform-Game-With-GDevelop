/*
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

/* Generated Code Do Not Modify */
package org.allbinary.animation.image

import org.allbinary.util.ABHashtable
import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
import org.allbinary.game.configuration.feature.Feature
import org.allbinary.game.configuration.feature.Features
import org.allbinary.game.configuration.feature.GraphicsFeature
import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
import org.allbinary.image.ImageCache
import org.allbinary.image.ImageCacheFactory
import org.allbinary.graphics.opengles.OpenGLFeature
import org.allbinary.graphics.opengles.OpenGLFeatureFactory
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
import org.allbinary.logic.StdUtil

open class GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory : BaseResourceAnimationInterfaceFactoryInterfaceFactory {
    companion object {
        @JvmField val DEFAULT_IMAGE_ANIMATIONS: String = "Image Animations"

    }

    constructor(name: String) : super(name, StdUtil.getInstance().createHashtable() as ABHashtable<Any?, Any?> as ABHashtable<Any, Any>, StdUtil.getInstance().createHashtable() as ABHashtable<Any?, Any?> as ABHashtable<Any, Any>, StdUtil.getInstance().createHashtable() as ABHashtable<Any?, Any?> as ABHashtable<Any, Any>) {
    }

    public override fun init(level: Int) {
        this.initImageCache(ImageCacheFactory.getInstance(), level)
    }

    public override fun initImageCache(imageCache: ImageCache, level: Int) {
        if (this.isInitialized()) {
            return
        }
        val portion: Int = 120
        val loadingString: String = this.toString() + " Loading: "
        var index: Int = 0
        val progressCanvas: ProgressCanvas = ProgressCanvasFactory.getInstance()
        progressCanvas.addNormalPortion(portion, loadingString + index++)
        this.addRectangles()
        progressCanvas.addNormalPortion(portion, loadingString + index++)
        super.init(level)
    }

    public override fun isLoadingLevel(level: Int): Boolean {
        if (level > 0 && level < java.lang.Integer.MAX_VALUE - 100) {
            return true
        } else {
            return super.isLoadingLevel(level)
        }
        throw IllegalStateException()
    }

    public override fun isFeature(): Boolean {
        val features: Features = Features.getInstance()
        if (features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) && features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS) && !features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            return true
        } else {
            return false
        }
        throw IllegalStateException()
    }

    private fun addRectangles() {
    }

}


