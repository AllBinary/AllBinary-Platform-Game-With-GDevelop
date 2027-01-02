
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import java.util.Arrays
import javax.microedition.lcdui.Graphics
import javax.microedition.lcdui.Image
import java.util.Random

open class GDParticleEmitter : java.lang.Object {
    open class Particle : java.lang.Object {
        constructor() : super()

        @JvmField var x: Double = 0.0

        @JvmField var y: Double = 0.0

        @JvmField var vx: Double = 0.0

        @JvmField var vy: Double = 0.0

        @JvmField var age: Double = 0.0

        @JvmField var life: Double = 0.0

        @JvmField var spin: Double = 0.0

        @JvmField var bearing: Double = 0.0

    }

    private var particles: Array<GDParticleEmitter.Particle?>? = null

    private val random: Random = Random()

    private var count: Int = 0

    private var remaining: Int = 0

    private var credit: Double = 0.0

    private var flow: Double = 0.0

    private var autoDestroy: Boolean = false

    private var radius: Double = 0.0

    private var angle: Double = 0.0

    private var arc: Double = 0.0

    private var force: Double = 0.0

    private var forceRange: Double = 0.0

    private var lifetime: Double = 0.0

    private var lifeRange: Double = 0.0

    private var gravityX: Double = 0.0

    private var gravityY: Double = 0.0

    private var start: IntArray? = null

    private var end: IntArray? = null

    private var additive: Boolean = false

    private var line: Boolean = false

    private var width: Double = 0.0

    private var height: Double = 0.0

    private var initialSize: Double = 0.0

    private var sizeChange: Double = 0.0

    private var texture: IntArray? = intArrayOf(-1)

    private var textureWidth: Int = 1

    private var textureHeight: Int = 1

    private var pixels: IntArray? = IntArray(0)

    constructor(capacity: Int, tank: Int, flow: Double, autoDestroy: Boolean, radius: Double, fromAngle: Double, toAngle: Double, minForce: Double, maxForce: Double, minLife: Double, maxLife: Double, gravityX: Double, gravityY: Double, start: IntArray?, end: IntArray?, additive: Boolean, line: Boolean, width: Double, height: Double, initialSize: Double, finalSize: Double, resource: String?) : super() {
        this.particles = arrayOfNulls<GDParticleEmitter.Particle>(Math.max(1, capacity))
        this.flow = flow
        this.autoDestroy = autoDestroy
        this.radius = radius
        this.angle = fromAngle
        this.arc = toAngle - fromAngle
        this.force = minForce
        this.forceRange = maxForce - minForce
        this.lifetime = minLife
        this.lifeRange = maxLife - minLife
        this.gravityX = gravityX
        this.gravityY = gravityY
        this.start = start
        this.end = end
        this.additive = additive
        this.line = line
        this.width = width
        this.height = height
        this.initialSize = initialSize * 0.01
        this.sizeChange = (finalSize - initialSize) * 0.01
        if (!line && !resource!!.isEmpty()) {
            val image: Image? = GDWorldImage.load(resource)
            this.textureWidth = image!!.getWidth()
            this.textureHeight = image!!.getHeight()
            this.texture = IntArray(this.textureWidth * this.textureHeight)
            image!!.getRGB(this.texture, 0, this.textureWidth, 0, 0, this.textureWidth, this.textureHeight)
        }
        this.remaining = tank
    }

    private var disk: Boolean = false

    private var minSpin: Double = 0.0

    private var spinRange: Double = 0.0

    open fun configureRendering(disk: Boolean, minSpin: Double, maxSpin: Double) {
        this.disk = disk
        this.minSpin = Math.toRadians(minSpin)
        this.spinRange = Math.toRadians(maxSpin - minSpin)
    }

    open fun size(): Int {
        return this.count
    }

    private fun emit() {
        if (this.particles!![this.count] == null) {
            this.particles!![this.count] = GDParticleEmitter.Particle()
        }
        val particle: GDParticleEmitter.Particle? = this.particles!![this.count++]
        val direction: Double = Math.toRadians(this.angle + this.arc * this.random.nextDouble())
        val speed: Double = this.force + this.forceRange * this.random.nextDouble()
        val distance: Double = this.radius * Math.sqrt(this.random.nextDouble())
        val bearing: Double = this.random.nextDouble() * 2.0 * Math.PI
        particle!!.x = distance * Math.cos(bearing)
        particle!!.y = distance * Math.sin(bearing)
        particle!!.vx = speed * Math.cos(direction)
        particle!!.vy = speed * Math.sin(direction)
        particle!!.age = 0.0
        particle!!.spin = this.minSpin + this.spinRange * this.random.nextDouble()
        particle!!.bearing = direction
        particle!!.life = Math.max(0.001, this.lifetime + this.lifeRange * this.random.nextDouble())
        if (this.remaining > 0) {
            this.remaining--
        }
    }

    open fun step(elapsed: Long): Boolean {
        val seconds: Double = elapsed.toDouble() * 0.001
        var i: Int = this.count - 1
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                i--
            }
            if (!(i >= 0)) {
                break
            }
            val particle: GDParticleEmitter.Particle? = this.particles!![i]
            particle!!.age += seconds
            if (particle!!.age >= particle!!.life) {
                this.particles!![i] = this.particles!![--this.count]
                this.particles!![this.count] = particle
                continue
            }
            particle!!.x += (particle!!.vx + this.gravityX * seconds * 0.5) * seconds
            particle!!.y += (particle!!.vy + this.gravityY * seconds * 0.5) * seconds
            particle!!.vx += this.gravityX * seconds
            particle!!.vy += this.gravityY * seconds
        }
        this.credit += if (this.flow < 0.0) this.particles!!.size.toDouble() else this.flow * seconds
        val requested: Int = this.credit.toInt()
        this.credit -= requested.toDouble()
        var i_1: Int = 0
        while (i_1 < requested && this.remaining != 0 && this.count < this.particles!!.size) {
            this.emit()
            i_1++
        }
        return this.autoDestroy && this.remaining == 0 && this.count == 0
    }

    private fun channel(index: Int, t: Double): Int {
        return Math.max(0, Math.min(255, (this.start!![index].toDouble() + (this.end!![index] - this.start!![index]).toDouble() * t).toInt()))
    }

    private fun blend(index: Int, alpha: Int, red: Int, green: Int, blue: Int) {
        if (alpha == 0) {
            return
        }
        val previous: Int = this.pixels!![index]
        val weight: Int = if (this.additive) 255 else 255 - alpha
        val a: Int = Math.min(255, alpha + (previous ushr 24) * weight / 255)
        val r: Int = Math.min(255, (red * alpha + ((previous ushr 16) and 255) * weight) / 255)
        val g: Int = Math.min(255, (green * alpha + ((previous ushr 8) and 255) * weight) / 255)
        val b: Int = Math.min(255, (blue * alpha + (previous and 255) * weight) / 255)
        this.pixels!![index] = (((a shl 24) or (r shl 16)) or (g shl 8)) or b
    }

    open fun paint(graphics: Graphics?, x: Int, y: Int) {
        if (this.count == 0) {
            return
        }
        var left: Int = java.lang.Integer.MAX_VALUE
        var top: Int = java.lang.Integer.MAX_VALUE
        var right: Int = java.lang.Integer.MIN_VALUE
        var bottom: Int = java.lang.Integer.MIN_VALUE
        val pad: Int = 2 + Math.ceil((this.width + this.height) * Math.max(this.initialSize, this.initialSize + this.sizeChange)).toInt()
        var i: Int = 0
        while (i < this.count) {
            val p: GDParticleEmitter.Particle? = this.particles!![i]
            left = Math.min(left, p!!.x.toInt() - pad)
            right = Math.max(right, p!!.x.toInt() + pad)
            top = Math.min(top, p!!.y.toInt() - pad)
            bottom = Math.max(bottom, p!!.y.toInt() + pad)
            i++
        }
        left = Math.max(left, graphics!!.getClipX() - x)
        top = Math.max(top, graphics!!.getClipY() - y)
        right = Math.min(right, graphics!!.getClipX() + graphics!!.getClipWidth() - x)
        bottom = Math.min(bottom, graphics!!.getClipY() + graphics!!.getClipHeight() - y)
        val stride: Int = right - left
        val rows: Int = bottom - top
        if (stride <= 0 || rows <= 0) {
            return
        }
        val length: Int = stride * rows
        if (this.pixels!!.size < length) {
            this.pixels = IntArray(length + length / 4)
        }
        Arrays.fill(this.pixels, 0, length, 0)
        var i_1: Int = 0
        while (i_1 < this.count) {
            val p_1: GDParticleEmitter.Particle? = this.particles!![i_1]
            val t: Double = p_1!!.age / p_1!!.life
            val alpha: Int = this.channel(3, t)
            val red: Int = this.channel(0, t)
            val green: Int = this.channel(1, t)
            val blue: Int = this.channel(2, t)
            val scale: Double = this.initialSize + t * this.sizeChange
            val w: Int = Math.max(1, Math.round(this.width * scale).toInt())
            val h: Int = Math.max(1, Math.round(this.height * scale).toInt())
            val cx: Int = Math.round(p_1!!.x).toInt() - left
            val cy: Int = Math.round(p_1!!.y).toInt() - top
            if (this.disk) {
                var dy: Int = Math.max(-w, -cy)
                while (dy <= Math.min(w, rows - 1 - cy)) {
                    val extent: Int = Math.sqrt(w.toDouble() * w.toDouble() - dy.toDouble() * dy.toDouble()).toInt()
                    var dx: Int = Math.max(-extent, -cx)
                    while (dx <= Math.min(extent, stride - 1 - cx)) {
                        this.blend((cy + dy) * stride + cx + dx, alpha, red, green, blue)
                        dx++
                    }
                    dy++
                }
            } else if (this.line) {
                val direction: Double = if (p_1!!.spin == 0.0 && (p_1!!.vx != 0.0 || p_1!!.vy != 0.0)) Math.atan2(p_1!!.vy, p_1!!.vx) else p_1!!.bearing + p_1!!.age * p_1!!.spin
                val cos: Double = Math.cos(direction)
                val sin: Double = Math.sin(direction)
                var j: Int = -w / 2
                while (j < w - w / 2) {
                    var k: Int = -h / 2
                    while (k < h - h / 2) {
                        val px: Int = cx + Math.round(cos * j.toDouble() - sin * k.toDouble()).toInt()
                        val py: Int = cy + Math.round(sin * j.toDouble() + cos * k.toDouble()).toInt()
                        if (px >= 0 && py >= 0 && px < stride && py < rows) {
                            this.blend(py * stride + px, alpha, red, green, blue)
                        }
                        k++
                    }
                    j++
                }
            } else if (p_1!!.spin != 0.0) {
                val cos_1: Double = Math.cos(p_1!!.age * p_1!!.spin)
                val sin_1: Double = Math.sin(p_1!!.age * p_1!!.spin)
                val radius: Int = Math.ceil(Math.hypot(w.toDouble(), h.toDouble()) / 2.0).toInt()
                var py_1: Int = Math.max(0, cy - radius)
                while (py_1 < Math.min(rows, cy + radius)) {
                    var px_1: Int = Math.max(0, cx - radius)
                    var first = true
                    while (true) {
                        if (first) {
                            first = false
                        } else {
                            px_1++
                        }
                        if (!(px_1 < Math.min(stride, cx + radius))) {
                            break
                        }
                        val dx_1: Double = (px_1 - cx).toDouble() + 0.5
                        val dy_1: Double = (py_1 - cy).toDouble() + 0.5
                        val sx: Int = Math.floor((0.5 + (dx_1 * cos_1 + dy_1 * sin_1) / w.toDouble()) * this.textureWidth.toDouble()).toInt()
                        val sy: Int = Math.floor((0.5 + (dy_1 * cos_1 - dx_1 * sin_1) / h.toDouble()) * this.textureHeight.toDouble()).toInt()
                        if (sx < 0 || sy < 0 || sx >= this.textureWidth || sy >= this.textureHeight) {
                            continue
                        }
                        val sample: Int = this.texture!![sy * this.textureWidth + sx]
                        this.blend(py_1 * stride + px_1, alpha * (sample ushr 24) / 255, red * ((sample ushr 16) and 255) / 255, green * ((sample ushr 8) and 255) / 255, blue * (sample and 255) / 255)
                    }
                    py_1++
                }
            } else {
                val ox: Int = cx - w / 2
                val oy: Int = cy - h / 2
                var py_2: Int = Math.max(0, oy)
                while (py_2 < Math.min(rows, oy + h)) {
                    val sy_1: Int = (py_2 - oy) * this.textureHeight / h
                    var px_2: Int = Math.max(0, ox)
                    while (px_2 < Math.min(stride, ox + w)) {
                        val sample_1: Int = this.texture!![sy_1 * this.textureWidth + (px_2 - ox) * this.textureWidth / w]
                        this.blend(py_2 * stride + px_2, alpha * (sample_1 ushr 24) / 255, red * ((sample_1 ushr 16) and 255) / 255, green * ((sample_1 ushr 8) and 255) / 255, blue * (sample_1 and 255) / 255)
                        px_2++
                    }
                    py_2++
                }
            }
            i_1++
        }
        var i_2: Int = 0
        while (i_2 < length) {
            val pixel: Int = this.pixels!![i_2]
            val alpha_1: Int = pixel ushr 24
            if (alpha_1 > 0 && alpha_1 < 255) {
                this.pixels!![i_2] = (((alpha_1 shl 24) or (((pixel ushr 16) and 255) * 255 / alpha_1 shl 16)) or (((pixel ushr 8) and 255) * 255 / alpha_1 shl 8)) or (pixel and 255) * 255 / alpha_1
            }
            i_2++
        }
        graphics!!.drawRGB(this.pixels!!, 0, stride, x + left, y + top, stride, rows, true)
    }

}


