/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.animation.image

import _root_.org.allbinary.graphics.opengles.OpenGLFeatureFactory
import _root_.org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
import _root_.org.allbinary.game.configuration.feature.Features
import _root_.org.allbinary.game.configuration.feature.GraphicsFeatureFactory
import _root_.org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
import _root_.org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
import _root_.org.allbinary.image.ImageCache
import _root_.org.allbinary.image.ImageCacheFactory
import _root_.org.allbinary.logic.StdUtil

class GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(param_name : String) extends BaseResourceAnimationInterfaceFactoryInterfaceFactory(param_name, StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable()) {
    import _root_.org.allbinary.animation.image.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.{DEFAULT_IMAGE_ANIMATIONS as _, *}
    def DEFAULT_IMAGE_ANIMATIONS : String = _root_.org.allbinary.animation.image.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_IMAGE_ANIMATIONS

    //    }
    //Constructor
    {
        val name : String = param_name
    }

    override def init(level : Int) : Unit = {
        this.initImageCache(ImageCacheFactory.getInstance(), level)
    }

    override def initImageCache(imageCache : ImageCache, level : Int) : Unit = {
        if (this.isInitialized()) {
            return
        }
        val portion : Int = 120
        val loadingString : String = this.toString() + " Loading: "
        var index : Int = 0
        var progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance()
        progressCanvas.addNormalPortion(portion, loadingString + { val value_N77290 = index; index += 1; value_N77290 })
        this.addRectangles()
        progressCanvas.addNormalPortion(portion, loadingString + { val value_N77362 = index; index += 1; value_N77362 })
        //    imageCache.get(TouchButtonLoginResource.RESOURCE)));
        super.init(level)
    }

    override def isLoadingLevel(level : Int) : Boolean = {
        if ((level > 0) && (level < (Integer.MAX_VALUE - 100))) {
            return true
        } else {
            return super.isLoadingLevel(level)
        }
        throw new IllegalStateException()
    }

    override def isFeature() : Boolean = {
        var features : Features = Features.getInstance()
        if ((features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) && features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS)) && !features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            return true
        } else {
            return false
        }
        throw new IllegalStateException()
    }

    private def addRectangles() : Unit = {
    }

}

object GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory {
    val DEFAULT_IMAGE_ANIMATIONS : String = "Image Animations"

}


