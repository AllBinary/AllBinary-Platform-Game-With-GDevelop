/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.java.util.HashMap
import _root_.javax.microedition.lcdui.Image

/** A single optional animation binding per live layer. */
class GDSkeletalSprite {
    import _root_.org.allbinary.game.layer.GDSkeletalSprite.{EMPTY as _, *}
    def EMPTY : GDSkeletalSprite = _root_.org.allbinary.game.layer.GDSkeletalSprite.EMPTY

    private var fractionalMillis : Double = scala.compiletime.uninitialized

    var horizontalAnchor : Float = scala.compiletime.uninitialized

    var verticalAnchor : Float = scala.compiletime.uninitialized

    final def offsetX(width : Int) : Int = {
        return Math.round(width * this.horizontalAnchor)
    }

    final def offsetY(height : Int) : Int = {
        return Math.round(height * this.verticalAnchor)
    }

    final def scaledMillis(elapsed : Long, speed : Float) : Long = {
        if ((elapsed <= 0) || (speed == 0)) {
            return 0
        }
        val scaled : Double = this.fractionalMillis + (elapsed * Math.abs(speed.toDouble))
        val whole : Long = scaled.toLong
        this.fractionalMillis = scaled - whole
        return whole
    }

    def setMixDuration(seconds : Float) : Unit = {
    }

    def advance(clip : String, millis : Long) : Array[Int] = {
        return new Array[Int](0)
    }

}

object GDSkeletalSprite {
    val EMPTY : GDSkeletalSprite = new GDSkeletalSprite()

    private val FACTORIES : HashMap[String, Factory] = new HashMap()

    class Factory {

        def create(width : Int, height : Int) : GDSkeletalSprite = {
            return GDSkeletalSprite.EMPTY
        }

    }

    final class Texture(param_asset : String) {

        var width : Int = scala.compiletime.uninitialized

        var height : Int = scala.compiletime.uninitialized

        var pixels : Array[Int] = scala.compiletime.uninitialized

        //Constructor
        {
            val asset : String = param_asset
            val source : Image = GDWorldImage.load(asset)
            this.width = source.getWidth()
            this.height = source.getHeight()
            this.pixels = new Array[Int](this.width * this.height)
            source.getRGB(this.pixels, 0, this.width, 0, 0, this.width, this.height)
        }

    }

    def register(key : String, factory : Factory) : Unit = {
        GDSkeletalSprite.FACTORIES.put(key, factory)
    }

    def update(layer : GDGameLayer, key : String, millis : Long) : Unit = {
        if (layer.skeleton eq GDSkeletalSprite.EMPTY) {
            val factory : Factory = GDSkeletalSprite.FACTORIES.get(key)
            if (factory == null) {
                throw new IllegalStateException("Missing skeletal sprite factory " + key)
            }
            val width : Int = layer.gdObject.width
            val height : Int = layer.gdObject.height
            if ((width <= 0) || (height <= 0)) {
                return
            }
            layer.skeleton = factory.create(width, height)
        }
        val clip : String = layer.gdObject.getAnimationFromIndex(layer.gdObject.animation)
        layer.skeleton.setMixDuration(layer.gdObject.animationMixingDuration)
        val pixels : Array[Int] = layer.skeleton.advance(clip, (if (layer.animationPaused) 0 else layer.skeleton.scaledMillis(millis, layer.gdObject.timeScale)))
        if (pixels.length != 0) {
            if (layer.worldImage.length == 0) {
                val first : Image = Image.createRGBImage(pixels, layer.gdObject.width, layer.gdObject.height, true)
                layer.worldImage = Array[GDWorldImage](new GDWorldImage(first))
            }
            layer.worldImage(0).setFrame(pixels)
        }
    }

}


