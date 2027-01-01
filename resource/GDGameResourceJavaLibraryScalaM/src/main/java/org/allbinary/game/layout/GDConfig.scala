/*  * AllBinary Open License Version 1  * Copyright (c) 2026 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layout

import _root_.org.allbinary.AndroidUtil
import _root_.org.allbinary.J2MEUtil
import _root_.org.allbinary.game.configuration.feature.Features
import _root_.org.allbinary.game.layer.SWTUtil
import _root_.org.allbinary.graphics.opengles.OpenGLFeatureFactory

/**  *  * @author User  */
class GDConfig {
    import _root_.org.allbinary.game.layout.GDConfig.{*}

    //A game with it follows each finger on its own, and only a real touch screen counts as one.
    private var fingerControls : Boolean = scala.compiletime.uninitialized

    //The font that draws the text is measured as well, so no scale is needed.
    private var exactText : Boolean = scala.compiletime.uninitialized

    def getScale() : Float = {
        if (AndroidUtil.isAndroid()) {
            return 0.75f
        } else {
            return 1.0f
        }
        throw new IllegalStateException()
    }

    def getScale2() : Float = {
        if (AndroidUtil.isAndroid()) {
            return 0.75f
        } else {
            return 2.0f
        }
        throw new IllegalStateException()
    }

    def getInverseScale() : Float = {
        if (AndroidUtil.isAndroid()) {
            return 1.0f
        } else {
            return 0.75f
        }
        throw new IllegalStateException()
    }

    def getScaleHack() : Int = {
        if (SWTUtil.isSWT || AndroidUtil.isAndroid()) {
            return 2
        } else {
            return 3
        }
        throw new IllegalStateException()
    }

    def getFontScale(fontSize : Float) : Float = {
        if (AndroidUtil.isAndroid()) {
            return fontSize
        } else {
            return fontSize / 2
        }
        throw new IllegalStateException()
    }

    def getGameScale(androidScale : Float, htmlScale : Float, j2seScale : Float) : Float = {
        if (AndroidUtil.isAndroid()) {
            return androidScale
        } else {
            if (J2MEUtil.isHTML()) {
                return htmlScale
            } else {
                return j2seScale
            }
        }
        throw new IllegalStateException()
    }

    def setFingerControls(fingerControls : Boolean) : Unit = {
        this.fingerControls = fingerControls
    }

    def isFingerControls() : Boolean = {
        return this.fingerControls
    }

    def setExactText(exactText : Boolean) : Unit = {
        this.exactText = exactText
    }

    /**      * @return what the measured width of a text is divided by      */
    def getTextScale(layoutScale : Float) : Float = {
        return (if (this.exactText) 1.0f else this.getScaleThreed(layoutScale))
    }

    def getScaleThreed(layoutScale : Float) : Float = {
        val features : Features = Features.getInstance()
        val openGLFeatureFactory : OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        var isThreed : Boolean = false
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            isThreed = true
        }
        if (AndroidUtil.isAndroid() && isThreed) {
            return layoutScale
        } else {
            return 1.0f
        }
        throw new IllegalStateException()
    }

}

object GDConfig {
    private val instance : GDConfig = new GDConfig()

    /**      * @return the instance      */
    def getInstance() : GDConfig = {
        return GDConfig.instance
    }

}


