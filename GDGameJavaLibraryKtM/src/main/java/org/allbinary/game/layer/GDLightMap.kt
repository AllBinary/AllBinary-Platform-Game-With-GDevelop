
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import java.util.ArrayList
import java.util.Arrays
import org.allbinary.util.BasicArrayList
import javax.microedition.lcdui.Graphics
import javax.microedition.lcdui.Image

open class GDLightMap : java.lang.Object {
    companion object {
        @JvmField val NONE: GDLightMap = GDLightMap()

        private val RAYS: Int = 1024

        private val ANGLE: Double = 2.0 * Math.PI / GDLightMap.RAYS.toDouble()

    }

    constructor() : super()

    private val lights: ArrayList<GDLightMap.Light?> = ArrayList<GDLightMap.Light?>()

    private val obstacles: ArrayList<GDLightMap.Obstacle?> = ArrayList<GDLightMap.Obstacle?>()

    private var pixels: IntArray? = IntArray(0)

    private var colors: IntArray? = IntArray(0)

    private var width: Int = 0

    private var height: Int = 0

    private var ambient: Int = 0

    private var ready: Boolean = false

    @Synchronized open fun reset() {
        this.ready = false
        this.lights.clear()
        this.obstacles.clear()
        this.width = 0
    }

    open fun initialized(): Boolean {
        return this.width > 0
    }

    open fun begin(width: Int, height: Int, red: Int, green: Int, blue: Int) {
        this.width = width
        this.height = height
        this.ambient = ((red shl 16) or (green shl 8)) or blue
        this.pixels = IntArray(width * height)
        this.colors = IntArray(width * height)
    }

    open fun addLight(layers: BasicArrayList?, radius: Int, red: Int, green: Int, blue: Int, texture: String?) {
        var i: Int = 0
        while (i < layers!!.size()) {
            val layer: GDGameLayer = layers!!.get(i) as GDGameLayer
            if (this.lights.isEmpty()) {
                layer.lightMap = this
            }
            this.lights.add(GDLightMap.Light(layer, radius, red, green, blue, texture))
            i++
        }
    }

    open fun addObstacle(layers: BasicArrayList?, width: Double, height: Double, points: DoubleArray?) {
        var i: Int = 0
        while (i < layers!!.size()) {
            this.obstacles.add(GDLightMap.Obstacle(layers!!.get(i) as GDGameLayer, width, height, points))
            i++
        }
    }

    open fun finish() {
        this.ready = true
    }

    @Synchronized open fun paint(graphics: Graphics?) {
        if (!this.ready || this.width == 0 || !GDCameraProjection.getInstance()!!.readFrame(graphics, this.pixels, this.width, this.height)) {
            return
        }
        Arrays.fill(this.colors, this.ambient)
        for (obstacle in this.obstacles) {
            obstacle!!.update()
        }
        for (light in this.lights) {
            if (!light!!.layer!!.isVisible() || !light!!.layer!!.sceneLayerVisible) {
                continue
            }
            val radius: Int = light!!.radius
            Arrays.fill(light!!.reach, (radius * radius).toDouble())
            for (obstacle_1 in this.obstacles) {
                if (obstacle_1!!.layer!!.isVisible() && obstacle_1!!.layer!!.sceneLayerVisible) {
                    light!!.shadow(obstacle_1!!.world)
                }
            }
            val cx: Int = light!!.layer!!.getXP()
            val cy: Int = light!!.layer!!.getYP()
            val angle: Int = (if (light!!.textured) light!!.layer!!.gdObject.Angle() else 0).toInt()
            val cos: Double = Math.cos(Math.toRadians(angle.toDouble()))
            val sin: Double = Math.sin(Math.toRadians(angle.toDouble()))
            val right: Int = Math.min(cx + radius, this.width)
            val bottom: Int = Math.min(cy + radius, this.height)
            val left: Int = Math.max(0, cx - radius)
            var y: Int = Math.max(0, cy - radius)
            while (y < bottom) {
                val dy: Int = y - cy
                var index: Int = y * this.width + left
                var sample: Int = (dy + radius) * radius * 2 + left - cx + radius
                var x: Int = left
                var first = true
                while (true) {
                    if (first) {
                        first = false
                    } else {
                        x++
                        index++
                        sample++
                    }
                    if (!(x < right)) {
                        break
                    }
                    val dx: Int = x - cx
                    var rgb: Int = 0
                    if (angle == 0) {
                        rgb = light!!.tint!![sample]
                    } else {
                        val u: Int = radius + Math.round(dx.toDouble() * cos + dy.toDouble() * sin).toInt()
                        val v: Int = radius + Math.round(dy.toDouble() * cos - dx.toDouble() * sin).toInt()
                        if (u < 0 || v < 0 || u >= radius * 2 || v >= radius * 2) {
                            continue
                        }
                        rgb = light!!.tint!![v * radius * 2 + u]
                    }
                    if (rgb == 0 || (dx * dx + dy * dy).toDouble() > light!!.reach[light!!.ray!![sample].toInt()]) {
                        continue
                    }
                    val old: Int = this.colors!![index]
                    this.colors!![index] = ((Math.min(255, (old shr 16) + (rgb shr 16)) shl 16) or (Math.min(255, ((old shr 8) and 255) + ((rgb shr 8) and 255)) shl 8)) or Math.min(255, (old and 255) + (rgb and 255))
                }
                y++
            }
        }
        var index_1: Int = 0
        while (index_1 < this.pixels!!.size) {
            val pixel: Int = this.pixels!![index_1]
            val color: Int = this.colors!![index_1]
            this.pixels!![index_1] = ((-16777216 or (((pixel shr 16) and 255) * (color shr 16) / 255 shl 16)) or (((pixel shr 8) and 255) * ((color shr 8) and 255) / 255 shl 8)) or (pixel and 255) * (color and 255) / 255
            index_1++
        }
        graphics!!.drawRGB(this.pixels!!, 0, this.width, 0, 0, this.width, this.height, false)
    }

    open class Light : java.lang.Object {
        @JvmField var layer: GDGameLayer? = null

        @JvmField var textured: Boolean = false

        @JvmField var radius: Int = 0

        @JvmField var tint: IntArray? = null

        @JvmField var ray: ShortArray? = null

        @JvmField val reach: DoubleArray = DoubleArray(GDLightMap.RAYS)

        @JvmField val dx: DoubleArray = DoubleArray(GDLightMap.RAYS)

        @JvmField val dy: DoubleArray = DoubleArray(GDLightMap.RAYS)

        constructor(layer: GDGameLayer?, radius: Int, red: Int, green: Int, blue: Int, texture: String?) : super() {
            this.layer = layer
            this.textured = !texture!!.isEmpty()
            this.radius = radius
            val side: Int = radius * 2
            this.tint = IntArray(side * side)
            this.ray = ShortArray(side * side)
            var width: Int = 1
            var height: Int = 1
            var source: IntArray? = intArrayOf(-1)
            if (!texture!!.isEmpty()) {
                val image: Image? = GDWorldImage.load(texture)
                width = image!!.getWidth()
                height = image!!.getHeight()
                source = IntArray(width * height)
                image!!.getRGB(source, 0, width, 0, 0, width, height)
            }
            var i: Int = 0
            while (i < GDLightMap.RAYS) {
                this.dx[i] = Math.cos(i.toDouble() * GDLightMap.ANGLE)
                this.dy[i] = Math.sin(i.toDouble() * GDLightMap.ANGLE)
                i++
            }
            var y: Int = 0
            while (y < side) {
                var x: Int = 0
                var first = true
                while (true) {
                    if (first) {
                        first = false
                    } else {
                        x++
                    }
                    if (!(x < side)) {
                        break
                    }
                    val index: Int = y * side + x
                    val distance: Double = Math.hypot((x - radius).toDouble(), (y - radius).toDouble())
                    if (distance >= radius.toDouble()) {
                        continue
                    }
                    val angle: Double = Math.atan2((y - radius).toDouble(), (x - radius).toDouble())
                    this.ray!![index] = (Math.round(angle / GDLightMap.ANGLE).toInt() and GDLightMap.RAYS - 1).toShort()
                    val pixel: Int = source!![y * height / side * width + x * width / side]
                    val strength: Double = (1.0 - distance / radius.toDouble()) * (pixel ushr 24).toDouble() * (pixel and 255).toDouble() / 65025.0
                    this.tint!![index] = (((red.toDouble() * strength).toInt() shl 16) or ((green.toDouble() * strength).toInt() shl 8)) or (blue.toDouble() * strength).toInt()
                }
                y++
            }
        }

        open fun shadow(points: DoubleArray?) {
            val x: Int = this.layer!!.getXP()
            val y: Int = this.layer!!.getYP()
            var i: Int = 0
            while (i < points!!.size) {
                val j: Int = (i + 2) % points!!.size
                val ax: Double = points!![i] - x.toDouble()
                val ay: Double = points!![i + 1] - y.toDouble()
                val ex: Double = points!![j] - points!![i]
                val ey: Double = points!![j + 1] - points!![i + 1]
                val cross: Double = ax * ey - ay * ex
                var rayIndex: Int = 0
                var first = true
                while (true) {
                    if (first) {
                        first = false
                    } else {
                        rayIndex++
                    }
                    if (!(rayIndex < GDLightMap.RAYS)) {
                        break
                    }
                    val determinant: Double = this.dx[rayIndex] * ey - this.dy[rayIndex] * ex
                    if (Math.abs(determinant) < 1.0E-6) {
                        continue
                    }
                    val distance: Double = cross / determinant
                    if (distance < 0.0 || distance * distance >= this.reach[rayIndex]) {
                        continue
                    }
                    val position: Double = (ax * this.dy[rayIndex] - ay * this.dx[rayIndex]) / determinant
                    if (position >= 0.0 && position <= 1.0) {
                        this.reach[rayIndex] = distance * distance
                    }
                }
                i += 2
            }
        }

    }

    open class Obstacle : java.lang.Object {
        @JvmField var layer: GDGameLayer? = null

        @JvmField var vertices: DoubleArray? = null

        @JvmField var world: DoubleArray? = null

        @JvmField var width: Double = 0.0

        @JvmField var height: Double = 0.0

        constructor(layer: GDGameLayer?, width: Double, height: Double, vertices: DoubleArray?) : super() {
            this.layer = layer
            this.width = width
            this.height = height
            this.vertices = vertices
            this.world = DoubleArray(vertices!!.size)
        }

        open fun update() {
            val angle: Double = Math.toRadians(this.layer!!.gdObject.Angle().toDouble())
            val cos: Double = Math.cos(angle)
            val sin: Double = Math.sin(angle)
            val w: Int = this.layer!!.gdObject.width
            val h: Int = this.layer!!.gdObject.height
            var i: Int = 0
            while (i < this.vertices!!.size) {
                val x: Double = (this.vertices!![i] / this.width - 0.5) * w.toDouble()
                val y: Double = (this.vertices!![i + 1] / this.height - 0.5) * h.toDouble()
                this.world!![i] = this.layer!!.getXP().toDouble() + w.toDouble() * 0.5 + cos * x - sin * y
                this.world!![i + 1] = this.layer!!.getYP().toDouble() + h.toDouble() * 0.5 + sin * x + cos * y
                i += 2
            }
        }

    }

}


