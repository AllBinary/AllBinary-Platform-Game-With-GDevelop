/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.java.util.Arrays
import _root_.java.util.Random
import _root_.javax.microedition.lcdui.Graphics
import _root_.javax.microedition.lcdui.Image

/** Software particles in scene coordinates. Active particles occupy the start of the array. */
final class GDParticleEmitter(param_capacity : Int, param_tank : Int, param_flow : Double, param_autoDestroy : Boolean, param_radius : Double, param_fromAngle : Double, param_toAngle : Double, param_minForce : Double, param_maxForce : Double, param_minLife : Double, param_maxLife : Double, param_gravityX : Double, param_gravityY : Double, param_start : Array[Int], param_end : Array[Int], param_additive : Boolean, param_line : Boolean, param_width : Double, param_height : Double, param_initialSize : Double, param_finalSize : Double, param_resource : String) {
    import _root_.org.allbinary.game.layer.GDParticleEmitter.{*}

    private var particles : Array[Particle] = scala.compiletime.uninitialized

    private val random : Random = new Random()

    private var count : Int = scala.compiletime.uninitialized

    private var remaining : Int = scala.compiletime.uninitialized

    private var credit : Double = scala.compiletime.uninitialized

    private var flow : Double = scala.compiletime.uninitialized

    private var autoDestroy : Boolean = scala.compiletime.uninitialized

    private var radius : Double = scala.compiletime.uninitialized

    private var angle : Double = scala.compiletime.uninitialized

    private var arc : Double = scala.compiletime.uninitialized

    private var force : Double = scala.compiletime.uninitialized

    private var forceRange : Double = scala.compiletime.uninitialized

    private var lifetime : Double = scala.compiletime.uninitialized

    private var lifeRange : Double = scala.compiletime.uninitialized

    private var gravityX : Double = scala.compiletime.uninitialized

    private var gravityY : Double = scala.compiletime.uninitialized

    private var start : Array[Int] = scala.compiletime.uninitialized

    private var end : Array[Int] = scala.compiletime.uninitialized

    private var additive : Boolean = scala.compiletime.uninitialized

    private var line : Boolean = scala.compiletime.uninitialized

    private var width : Double = scala.compiletime.uninitialized

    private var height : Double = scala.compiletime.uninitialized

    private var initialSize : Double = scala.compiletime.uninitialized

    private var sizeChange : Double = scala.compiletime.uninitialized

    private var texture : Array[Int] = Array[Int](-1)

    private var textureWidth : Int = 1

    private var textureHeight : Int = 1

    private var pixels : Array[Int] = new Array[Int](0)

    private var disk : Boolean = scala.compiletime.uninitialized

    private var minSpin : Double = scala.compiletime.uninitialized

    private var spinRange : Double = scala.compiletime.uninitialized

    //Constructor
    {
        val capacity : Int = param_capacity
        val tank : Int = param_tank
        val flow : Double = param_flow
        val autoDestroy : Boolean = param_autoDestroy
        val radius : Double = param_radius
        val fromAngle : Double = param_fromAngle
        val toAngle : Double = param_toAngle
        val minForce : Double = param_minForce
        val maxForce : Double = param_maxForce
        val minLife : Double = param_minLife
        val maxLife : Double = param_maxLife
        val gravityX : Double = param_gravityX
        val gravityY : Double = param_gravityY
        val start : Array[Int] = param_start
        val end : Array[Int] = param_end
        val additive : Boolean = param_additive
        val line : Boolean = param_line
        val width : Double = param_width
        val height : Double = param_height
        val initialSize : Double = param_initialSize
        val finalSize : Double = param_finalSize
        val resource : String = param_resource
        this.particles = new Array[Particle](Math.max(1, capacity))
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
        if (!line && !resource.isEmpty()) {
            val image : Image = GDWorldImage.load(resource)
            this.textureWidth = image.getWidth()
            this.textureHeight = image.getHeight()
            this.texture = new Array[Int](this.textureWidth * this.textureHeight)
            image.getRGB(this.texture, 0, this.textureWidth, 0, 0, this.textureWidth, this.textureHeight)
        }
        this.remaining = tank
    }

    def configureRendering(disk : Boolean, minSpin : Double, maxSpin : Double) : Unit = {
        this.disk = disk
        this.minSpin = Math.toRadians(minSpin)
        this.spinRange = Math.toRadians(maxSpin - minSpin)
    }

    def size() : Int = {
        return this.count
    }

    private def emit() : Unit = {
        if (this.particles(this.count) == null) {
            this.particles(this.count) = new Particle()
        }
        val particle : Particle = this.particles({ val value_N74071 = this.count; this.count += 1; value_N74071 })
        val direction : Double = Math.toRadians(this.angle + (this.arc * this.random.nextDouble()))
        val speed : Double = this.force + (this.forceRange * this.random.nextDouble())
        val distance : Double = this.radius * Math.sqrt(this.random.nextDouble())
        val bearing : Double = (this.random.nextDouble() * 2) * Math.PI
        particle.x = distance * Math.cos(bearing)
        particle.y = distance * Math.sin(bearing)
        particle.vx = speed * Math.cos(direction)
        particle.vy = speed * Math.sin(direction)
        particle.age = 0
        particle.spin = this.minSpin + (this.spinRange * this.random.nextDouble())
        particle.bearing = direction
        particle.life = Math.max(0.001, this.lifetime + (this.lifeRange * this.random.nextDouble()))
        if (this.remaining > 0) {
            this.remaining -= 1
        }
    }

    def step(elapsed : Long) : Boolean = {
        val seconds : Double = elapsed * 0.001

        {
            var i : Int = this.count - 1
            while (i >= 0) {
                scala.util.boundary { (continue_N75079 : scala.util.boundary.Label[Unit]) ?=>
                    val particle : Particle = this.particles(i)
                    particle.age += seconds
                    if (particle.age >= particle.life) {
                        this.particles(i) = this.particles({ this.count -= 1; this.count })
                        this.particles(this.count) = particle
                        scala.util.boundary.break()(using continue_N75079)
                    }
                    particle.x += (particle.vx + ((this.gravityX * seconds) * 0.5)) * seconds
                    particle.y += (particle.vy + ((this.gravityY * seconds) * 0.5)) * seconds
                    particle.vx += this.gravityX * seconds
                    particle.vy += this.gravityY * seconds
                }
                i -= 1
            }
        }
        this.credit += (if (this.flow < 0) this.particles.length.toDouble else this.flow * seconds)
        val requested : Int = this.credit.toInt
        this.credit -= requested

        {
            var i : Int = 0
            while (((i < requested) && (this.remaining != 0)) && (this.count < this.particles.length)) {
                this.emit()
                i += 1
            }
        }
        return (this.autoDestroy && (this.remaining == 0)) && (this.count == 0)
    }

    private def channel(index : Int, t : Double) : Int = {
        return Math.max(0, Math.min(255, (this.start(index) + ((this.end(index) - this.start(index)) * t)).toInt))
    }

    private def blend(index : Int, alpha : Int, red : Int, green : Int, blue : Int) : Unit = {
        if (alpha == 0) {
            return
        }
        val previous : Int = this.pixels(index)
        val weight : Int = (if (this.additive) 255 else 255 - alpha)
        val a : Int = Math.min(255, alpha + (((previous >>> 24) * weight) / 255))
        val r : Int = Math.min(255, ((red * alpha) + (((previous >>> 16) & 255) * weight)) / 255)
        val g : Int = Math.min(255, ((green * alpha) + (((previous >>> 8) & 255) * weight)) / 255)
        val b : Int = Math.min(255, ((blue * alpha) + ((previous & 255) * weight)) / 255)
        this.pixels(index) = (((a << 24) | (r << 16)) | (g << 8)) | b
    }

    def paint(graphics : Graphics, x : Int, y : Int) : Unit = {
        if (this.count == 0) {
            return
        }
        var left : Int = Integer.MAX_VALUE
        var top : Int = Integer.MAX_VALUE
        var right : Int = Integer.MIN_VALUE
        var bottom : Int = Integer.MIN_VALUE
        val pad : Int = 2 + Math.ceil((this.width + this.height) * Math.max(this.initialSize, this.initialSize + this.sizeChange)).toInt

        {
            var i : Int = 0
            while (i < this.count) {
                val p : Particle = this.particles(i)
                left = Math.min(left, p.x.toInt - pad)
                right = Math.max(right, p.x.toInt + pad)
                top = Math.min(top, p.y.toInt - pad)
                bottom = Math.max(bottom, p.y.toInt + pad)
                i += 1
            }
        }
        left = Math.max(left, graphics.getClipX() - x)
        top = Math.max(top, graphics.getClipY() - y)
        right = Math.min(right, (graphics.getClipX() + graphics.getClipWidth()) - x)
        bottom = Math.min(bottom, (graphics.getClipY() + graphics.getClipHeight()) - y)
        val stride : Int = right - left
        val rows : Int = bottom - top
        if ((stride <= 0) || (rows <= 0)) {
            return
        }
        val length : Int = stride * rows
        if (this.pixels.length < length) {
            this.pixels = new Array[Int](length + (length / 4))
        }
        Arrays.fill(this.pixels, 0, length, Integer.valueOf(0))

        {
            var i : Int = 0
            while (i < this.count) {
                val p : Particle = this.particles(i)
                val t : Double = p.age / p.life
                val alpha : Int = this.channel(3, t)
                val red : Int = this.channel(0, t)
                val green : Int = this.channel(1, t)
                val blue : Int = this.channel(2, t)
                val scale : Double = this.initialSize + (t * this.sizeChange)
                val w : Int = Math.max(1, Math.round(this.width * scale).toInt)
                val h : Int = Math.max(1, Math.round(this.height * scale).toInt)
                val cx : Int = Math.round(p.x).toInt - left
                val cy : Int = Math.round(p.y).toInt - top
                if (this.disk) {

                    {
                        var dy : Int = Math.max(-w, -cy)
                        while (dy <= Math.min(w, (rows - 1) - cy)) {
                            val extent : Int = Math.sqrt((w.toDouble * w) - (dy.toDouble * dy)).toInt

                            {
                                var dx : Int = Math.max(-extent, -cx)
                                while (dx <= Math.min(extent, (stride - 1) - cx)) {
                                    this.blend((((cy + dy) * stride) + cx) + dx, alpha, red, green, blue)
                                    dx += 1
                                }
                            }
                            dy += 1
                        }
                    }
                } else if (this.line) {
                    val direction : Double = (if ((p.spin == 0) && ((p.vx != 0) || (p.vy != 0))) Math.atan2(p.vy, p.vx) else p.bearing + (p.age * p.spin))
                    val cos : Double = Math.cos(direction)
                    val sin : Double = Math.sin(direction)

                    {
                        var j : Int = -w / 2
                        while (j < (w - (w / 2))) {

                            {
                                var k : Int = -h / 2
                                while (k < (h - (h / 2))) {
                                    val px : Int = cx + Math.round((cos * j) - (sin * k)).toInt
                                    val py : Int = cy + Math.round((sin * j) + (cos * k)).toInt
                                    if ((((px >= 0) && (py >= 0)) && (px < stride)) && (py < rows)) {
                                        this.blend((py * stride) + px, alpha, red, green, blue)
                                    }
                                    k += 1
                                }
                            }
                            j += 1
                        }
                    }
                } else if (p.spin != 0) {
                    val cos : Double = Math.cos(p.age * p.spin)
                    val sin : Double = Math.sin(p.age * p.spin)
                    val radius : Int = Math.ceil(Math.hypot(w, h) / 2).toInt

                    {
                        var py : Int = Math.max(0, cy - radius)
                        while (py < Math.min(rows, cy + radius)) {

                            {
                                var px : Int = Math.max(0, cx - radius)
                                while (px < Math.min(stride, cx + radius)) {
                                    scala.util.boundary { (continue_N80794 : scala.util.boundary.Label[Unit]) ?=>
                                        val dx : Double = (px - cx) + 0.5
                                        val dy : Double = (py - cy) + 0.5
                                        val sx : Int = Math.floor((0.5 + (((dx * cos) + (dy * sin)) / w)) * this.textureWidth).toInt
                                        val sy : Int = Math.floor((0.5 + (((dy * cos) - (dx * sin)) / h)) * this.textureHeight).toInt
                                        if ((((sx < 0) || (sy < 0)) || (sx >= this.textureWidth)) || (sy >= this.textureHeight)) {
                                            scala.util.boundary.break()(using continue_N80794)
                                        }
                                        val sample : Int = this.texture((sy * this.textureWidth) + sx)
                                        this.blend((py * stride) + px, (alpha * (sample >>> 24)) / 255, (red * ((sample >>> 16) & 255)) / 255, (green * ((sample >>> 8) & 255)) / 255, (blue * (sample & 255)) / 255)
                                    }
                                    px += 1
                                }
                            }
                            py += 1
                        }
                    }
                } else {
                    val ox : Int = cx - (w / 2)
                    val oy : Int = cy - (h / 2)

                    {
                        var py : Int = Math.max(0, oy)
                        while (py < Math.min(rows, oy + h)) {
                            val sy : Int = ((py - oy) * this.textureHeight) / h

                            {
                                var px : Int = Math.max(0, ox)
                                while (px < Math.min(stride, ox + w)) {
                                    val sample : Int = this.texture((sy * this.textureWidth) + (((px - ox) * this.textureWidth) / w))
                                    this.blend((py * stride) + px, (alpha * (sample >>> 24)) / 255, (red * ((sample >>> 16) & 255)) / 255, (green * ((sample >>> 8) & 255)) / 255, (blue * (sample & 255)) / 255)
                                    px += 1
                                }
                            }
                            py += 1
                        }
                    }
                }
                i += 1
            }
        }

        {
            var i : Int = 0
            while (i < length) {
                val pixel : Int = this.pixels(i)
                val alpha : Int = pixel >>> 24
                if ((alpha > 0) && (alpha < 255)) {
                    this.pixels(i) = (((alpha << 24) | (((((pixel >>> 16) & 255) * 255) / alpha) << 16)) | (((((pixel >>> 8) & 255) * 255) / alpha) << 8)) | (((pixel & 255) * 255) / alpha)
                }
                i += 1
            }
        }
        graphics.drawRGB(this.pixels, 0, stride, x + left, y + top, stride, rows, true)
    }

}

object GDParticleEmitter {
    final class Particle {

        var x : Double = scala.compiletime.uninitialized

        var y : Double = scala.compiletime.uninitialized

        var vx : Double = scala.compiletime.uninitialized

        var vy : Double = scala.compiletime.uninitialized

        var age : Double = scala.compiletime.uninitialized

        var life : Double = scala.compiletime.uninitialized

        var spin : Double = scala.compiletime.uninitialized

        var bearing : Double = scala.compiletime.uninitialized

    }

}


