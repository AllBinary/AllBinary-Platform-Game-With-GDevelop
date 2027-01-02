
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import java.util.Arrays
import java.util.HashMap
import javax.microedition.lcdui.Image

open class GDTiledScene : java.lang.Object {
    companion object {
        @JvmField val EMPTY: GDTiledScene = GDTiledScene()

    }

    open class MapData : java.lang.Object {
        @JvmField var layers: Array<IntArray?>? = null

        @JvmField var animated: Boolean = false

        @JvmField var tileSize: Int = 0

        constructor(tileSize: Int, animated: Boolean, layers: Array<String?>?) : super() {
            this.tileSize = tileSize
            this.animated = animated
            this.layers = arrayOfNulls<IntArray>(layers!!.size)
            var i: Int = 0
            while (i < layers!!.size) {
                val tokens: Array<String?> = (layers!![i]!! as java.lang.String).split(",")
                this.layers!![i] = IntArray(tokens.size)
                var k: Int = 0
                while (k < tokens.size) {
                    this.layers!![i]!![k] = java.lang.Integer.parseInt(tokens[k])
                    k++
                }
                i++
            }
        }

    }

    private val maps: HashMap<String?, GDTiledScene.MapData?> = HashMap<String?, GDTiledScene.MapData?>()

    private var atlas: IntArray? = IntArray(0)

    private var frame: IntArray? = IntArray(0)

    private var stride: Int = 0

    private var width: Int = 0

    private var height: Int = 0

    private var fps: Double = 0.0

    private var elapsed: Double = 0.0

    private var lastIndex: Int = -1

    private var lastMode: String? = ""

    private var lastFile: String? = ""

    private var lastFrame: Int = -1

    @JvmField var tick: Int = 0

    @JvmField var file: String? = ""

    @JvmField var mode: String? = ""

    @JvmField var index: Int = 0

    @JvmField var speed: Double = 0.0

    private constructor() : super() {
    }

    constructor(file: String?, mode: String?, index: Int, fps: Double, speed: Double) : super() {
        this.file = file
        this.mode = mode
        this.index = index
        this.fps = fps
        this.speed = speed
    }

    open fun add(file: String?, texture: String?, w: Int, h: Int, tileSize: Int, animated: Boolean, layers: Array<String?>?) {
        if (this.atlas!!.size == 0) {
            val source: Image? = GDWorldImage.load(texture)
            this.stride = source!!.getWidth()
            this.atlas = IntArray(this.stride * source!!.getHeight())
            source!!.getRGB(this.atlas, 0, this.stride, 0, 0, this.stride, source!!.getHeight())
            this.width = w
            this.height = h
            this.frame = IntArray(w * h)
        }
        if (this.width != w || this.height != h) {
            throw IllegalArgumentException("Inconsistent map size " + file)
        }
        this.maps.put(file, GDTiledScene.MapData(tileSize, animated, layers))
    }

    open fun update(image: GDWorldImage?, milliseconds: Long) {
        val map: GDTiledScene.MapData? = this.maps.get(this.file)
        if (map == null) {
            throw IllegalArgumentException("Unknown Tiled map " + this.file)
        }
        if (map!!.animated && this.speed > 0.0 && this.fps > 0.0) {
            this.elapsed += milliseconds.toDouble() * 0.001 * this.fps * this.speed
            val frames: Int = this.elapsed.toInt()
            this.tick += frames
            this.elapsed -= frames.toDouble()
        }
        if (this.tick == this.lastFrame && this.index == this.lastIndex && this.mode!!.equals(this.lastMode) && this.file!!.equals(this.lastFile)) {
            return
        }
        Arrays.fill(this.frame, 0)
        var i: Int = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                i++
            }
            if (!(i < map!!.layers!!.size)) {
                break
            }
            val layer: IntArray? = map!!.layers!![i]
            if (if ("index".equals(this.mode)) i != this.index else "visible".equals(this.mode) && layer!![0] == 0) {
                continue
            }
            val size: Int = map!!.tileSize
            var offset: Int = 1
            while (offset < layer!!.size) {
                val x: Int = layer!![offset++]
                val y: Int = layer!![offset++]
                val flags: Int = layer!![offset++]
                val count: Int = layer!![offset++]
                val sample: Int = offset + Math.floorMod(this.tick, count) * 2
                val u: Int = layer!![sample]
                val v: Int = layer!![sample + 1]
                offset += count * 2
                var dy: Int = 0
                var first_1 = true
                while (true) {
                    if (first_1) {
                        first_1 = false
                    } else {
                        dy++
                    }
                    if (!(dy < size)) {
                        break
                    }
                    if (y + dy < 0 || y + dy >= this.height) {
                        continue
                    }
                    val iy: Int = if (flags and 2 == 0) dy else size - 1 - dy
                    var dx: Int = 0
                    var first_2 = true
                    while (true) {
                        if (first_2) {
                            first_2 = false
                        } else {
                            dx++
                        }
                        if (!(dx < size)) {
                            break
                        }
                        if (x + dx < 0 || x + dx >= this.width) {
                            continue
                        }
                        val ix: Int = if (flags and 4 == 0) dx else size - 1 - dx
                        val pixel: Int = if (flags and 1 == 0) this.atlas!![(v + iy) * this.stride + u + ix] else this.atlas!![(v + ix) * this.stride + u + iy]
                        if (pixel ushr 24 != 0) {
                            this.frame!![(y + dy) * this.width + x + dx] = pixel
                        }
                    }
                }
            }
        }
        this.lastFrame = this.tick
        this.lastIndex = this.index
        this.lastMode = this.mode
        this.lastFile = this.file
        image!!.setFrame(this.frame)
    }

}


