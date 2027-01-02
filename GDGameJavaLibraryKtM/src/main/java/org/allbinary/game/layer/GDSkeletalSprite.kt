
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import java.util.HashMap
import javax.microedition.lcdui.Image

open class GDSkeletalSprite : java.lang.Object {
    companion object {
        @JvmField val EMPTY: GDSkeletalSprite = GDSkeletalSprite()

        private val FACTORIES: HashMap<String?, GDSkeletalSprite.Factory?> = HashMap<String?, GDSkeletalSprite.Factory?>()

        fun register(key: String?, factory: GDSkeletalSprite.Factory?) {
            GDSkeletalSprite.FACTORIES.put(key, factory)
        }

        fun update(layer: GDGameLayer?, key: String?, millis: Long) {
            if (layer!!.skeleton === GDSkeletalSprite.EMPTY) {
                val factory: GDSkeletalSprite.Factory? = GDSkeletalSprite.FACTORIES.get(key)
                if (factory == null) {
                    throw IllegalStateException("Missing skeletal sprite factory " + key)
                }
                val width: Int = layer!!.gdObject.width
                val height: Int = layer!!.gdObject.height
                if (width <= 0 || height <= 0) {
                    return
                }
                layer!!.skeleton = factory!!.create(width, height)!!
            }
            val clip: String = layer!!.gdObject.getAnimationFromIndex(layer!!.gdObject.animation)
            layer!!.skeleton.setMixDuration(layer!!.gdObject.animationMixingDuration)
            val pixels: IntArray? = layer!!.skeleton.advance(clip, if (layer!!.animationPaused) 0L else layer!!.skeleton.scaledMillis(millis, layer!!.gdObject.timeScale))
            if (pixels!!.size != 0) {
                if (layer!!.worldImage!!.size == 0) {
                    val first: Image = Image.createRGBImage(pixels!!, layer!!.gdObject.width, layer!!.gdObject.height, true)
                    layer!!.worldImage = arrayOf<GDWorldImage?>(GDWorldImage(first))
                }
                layer!!.worldImage!![0]!!.setFrame(pixels)
            }
        }

    }

    constructor() : super()

    private var fractionalMillis: Double = 0.0

    @JvmField var horizontalAnchor: Float = 0.0f

    @JvmField var verticalAnchor: Float = 0.0f

    open fun offsetX(width: Int): Int {
        return Math.round(width.toFloat() * this.horizontalAnchor)
    }

    open fun offsetY(height: Int): Int {
        return Math.round(height.toFloat() * this.verticalAnchor)
    }

    open fun scaledMillis(elapsed: Long, speed: Float): Long {
        if (elapsed <= 0L || speed == 0.0f) {
            return 0L
        }
        val scaled: Double = this.fractionalMillis + elapsed.toDouble() * Math.abs(speed.toDouble())
        val whole: Long = scaled.toLong()
        this.fractionalMillis = scaled - whole.toDouble()
        return whole
    }

    open class Factory : java.lang.Object {
        constructor() : super()

        open fun create(width: Int, height: Int): GDSkeletalSprite? {
            return GDSkeletalSprite.EMPTY
        }

    }

    open class Texture : java.lang.Object {
        @JvmField var width: Int = 0

        @JvmField var height: Int = 0

        @JvmField var pixels: IntArray? = null

        constructor(asset: String?) : super() {
            val source: Image? = GDWorldImage.load(asset)
            this.width = source!!.getWidth()
            this.height = source!!.getHeight()
            this.pixels = IntArray(this.width * this.height)
            source!!.getRGB(this.pixels, 0, this.width, 0, 0, this.width, this.height)
        }

    }

    open fun setMixDuration(seconds: Float) {
    }

    open fun advance(clip: String?, millis: Long): IntArray? {
        return IntArray(0)
    }

}


