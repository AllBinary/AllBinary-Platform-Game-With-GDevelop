/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.java.util.ArrayList
import _root_.java.util.Arrays
import _root_.javax.microedition.lcdui.Graphics
import _root_.javax.microedition.lcdui.Image
import _root_.org.allbinary.util.BasicArrayList

/** Additive colored lights with a polar depth buffer for polygon shadows. */
final class GDLightMap {
    import _root_.org.allbinary.game.layer.GDLightMap.{NONE as _, *}
    def NONE : GDLightMap = _root_.org.allbinary.game.layer.GDLightMap.NONE

    private val lights : ArrayList[Light] = new ArrayList()

    private val obstacles : ArrayList[Obstacle] = new ArrayList()

    private var pixels : Array[Int] = new Array[Int](0)

    private var colors : Array[Int] = new Array[Int](0)

    private var width : Int = scala.compiletime.uninitialized

    private var height : Int = scala.compiletime.uninitialized

    private var ambient : Int = scala.compiletime.uninitialized

    @volatile
    private var ready : Boolean = scala.compiletime.uninitialized

    def reset() : Unit = this.synchronized {
        this.ready = false
        this.lights.clear()
        this.obstacles.clear()
        this.width = 0
    }

    def initialized() : Boolean = {
        return this.width > 0
    }

    def begin(width : Int, height : Int, red : Int, green : Int, blue : Int) : Unit = {
        this.width = width
        this.height = height
        this.ambient = ((red << 16) | (green << 8)) | blue
        this.pixels = new Array[Int](width * height)
        this.colors = new Array[Int](width * height)
    }

    def addLight(layers : BasicArrayList, radius : Int, red : Int, green : Int, blue : Int, texture : String) : Unit = {

        {
            var i : Int = 0
            while (i < layers.size()) {
                val layer : GDGameLayer = layers.get(i).asInstanceOf[GDGameLayer]
                if (this.lights.isEmpty()) {
                    layer.lightMap = this
                }
                this.lights.add(new Light(layer, radius, red, green, blue, texture))
                i += 1
            }
        }
    }

    def addObstacle(layers : BasicArrayList, width : Double, height : Double, points : Array[Double]) : Unit = {

        {
            var i : Int = 0
            while (i < layers.size()) {
                this.obstacles.add(new Obstacle(layers.get(i).asInstanceOf[GDGameLayer], width, height, points))
                i += 1
            }
        }
    }

    def finish() : Unit = {
        this.ready = true
    }

    def paint(graphics : Graphics) : Unit = this.synchronized {
        if ((!this.ready || (this.width == 0)) || !GDCameraProjection.getInstance().readFrame(graphics, this.pixels, this.width, this.height)) {
            return
        }
        Arrays.fill(this.colors, this.ambient)

        {
            val iterator_N85315 = this.obstacles.iterator()
            while (iterator_N85315.hasNext()) {
                val obstacle : Obstacle = iterator_N85315.next().asInstanceOf[Obstacle]
                obstacle.update()
            }
        }

        {
            val iterator_N85387 = this.lights.iterator()
            while (iterator_N85387.hasNext()) {
                val light : Light = iterator_N85387.next().asInstanceOf[Light]
                scala.util.boundary { (continue_N85387 : scala.util.boundary.Label[Unit]) ?=>
                    if (!light.layer.isVisible() || !light.layer.sceneLayerVisible) {
                        scala.util.boundary.break()(using continue_N85387)
                    }
                    val radius : Int = light.radius
                    Arrays.fill(light.reach, radius * radius)

                    {
                        val iterator_N85578 = this.obstacles.iterator()
                        while (iterator_N85578.hasNext()) {
                            val obstacle : Obstacle = iterator_N85578.next().asInstanceOf[Obstacle]
                            if (obstacle.layer.isVisible() && obstacle.layer.sceneLayerVisible) {
                                light.shadow(obstacle.world)
                            }
                        }
                    }
                    val cx : Int = light.layer.getXP()
                    val cy : Int = light.layer.getYP()
                    // the world and must remain aligned with the obstacle geometry.
                    val angle : Int = (if (light.textured) light.layer.gdObject.Angle() else 0)
                    val cos : Double = Math.cos(Math.toRadians(angle))
                    val sin : Double = Math.sin(Math.toRadians(angle))
                    val right : Int = Math.min(cx + radius, this.width)
                    val bottom : Int = Math.min(cy + radius, this.height)
                    val left : Int = Math.max(0, cx - radius)

                    {
                        var y : Int = Math.max(0, cy - radius)
                        while (y < bottom) {
                            val dy : Int = y - cy
                            var index : Int = (y * this.width) + left
                            var sample : Int = (((((dy + radius) * radius) * 2) + left) - cx) + radius

                            {
                                var x : Int = left
                                while (x < right) {
                                    scala.util.boundary { (continue_N86547 : scala.util.boundary.Label[Unit]) ?=>
                                        val dx : Int = x - cx
                                        var rgb : Int = 0
                                        if (angle == 0) {
                                            rgb = light.tint(sample)
                                        } else {
                                            val u : Int = radius + Math.round((dx * cos) + (dy * sin)).toInt
                                            val v : Int = radius + Math.round((dy * cos) - (dx * sin)).toInt
                                            if ((((u < 0) || (v < 0)) || (u >= (radius * 2))) || (v >= (radius * 2))) {
                                                scala.util.boundary.break()(using continue_N86547)
                                            }
                                            rgb = light.tint(((v * radius) * 2) + u)
                                        }
                                        if ((rgb == 0) || (((dx * dx) + (dy * dy)) > light.reach(light.ray(sample)))) {
                                            scala.util.boundary.break()(using continue_N86547)
                                        }
                                        val old : Int = this.colors(index)
                                        this.colors(index) = ((Math.min(255, (old >> 16) + (rgb >> 16)) << 16) | (Math.min(255, ((old >> 8) & 255) + ((rgb >> 8) & 255)) << 8)) | Math.min(255, (old & 255) + (rgb & 255))
                                    }
                                    x += 1
                                    index += 1
                                    sample += 1
                                }
                            }
                            y += 1
                        }
                    }
                }
            }
        }

        {
            var index : Int = 0
            while (index < this.pixels.length) {
                val pixel : Int = this.pixels(index)
                val color : Int = this.colors(index)
                this.pixels(index) = ((0xff000000 | (((((pixel >> 16) & 255) * (color >> 16)) / 255) << 16)) | (((((pixel >> 8) & 255) * ((color >> 8) & 255)) / 255) << 8)) | (((pixel & 255) * (color & 255)) / 255)
                index += 1
            }
        }
        graphics.drawRGB(this.pixels, 0, this.width, 0, 0, this.width, this.height, false)
    }

}

object GDLightMap {
    val NONE : GDLightMap = new GDLightMap()

    private val RAYS : Int = 1024

    private val ANGLE : Double = (2 * Math.PI) / GDLightMap.RAYS

    final class Light(param_layer : GDGameLayer, param_radius : Int, param_red : Int, param_green : Int, param_blue : Int, param_texture : String) {

        var layer : GDGameLayer = scala.compiletime.uninitialized

        var textured : Boolean = scala.compiletime.uninitialized

        var radius : Int = scala.compiletime.uninitialized

        var tint : Array[Int] = scala.compiletime.uninitialized

        var ray : Array[Short] = scala.compiletime.uninitialized

        val reach : Array[Double] = new Array[Double](GDLightMap.RAYS)

        val dx : Array[Double] = new Array[Double](GDLightMap.RAYS)

        val dy : Array[Double] = new Array[Double](GDLightMap.RAYS)

        //Constructor
        {
            val layer : GDGameLayer = param_layer
            val radius : Int = param_radius
            val red : Int = param_red
            val green : Int = param_green
            val blue : Int = param_blue
            val texture : String = param_texture
            this.layer = layer
            this.textured = !texture.isEmpty()
            this.radius = radius
            val side : Int = radius * 2
            this.tint = new Array[Int](side * side)
            this.ray = new Array[Short](side * side)
            var width : Int = 1
            var height : Int = 1
            var source : Array[Int] = Array[Int](-1)
            if (!texture.isEmpty()) {
                val image : Image = GDWorldImage.load(texture)
                width = image.getWidth()
                height = image.getHeight()
                source = new Array[Int](width * height)
                image.getRGB(source, 0, width, 0, 0, width, height)
            }

            {
                var i : Int = 0
                while (i < GDLightMap.RAYS) {
                    this.dx(i) = Math.cos(i * GDLightMap.ANGLE)
                    this.dy(i) = Math.sin(i * GDLightMap.ANGLE)
                    i += 1
                }
            }

            {
                var y : Int = 0
                while (y < side) {

                    {
                        var x : Int = 0
                        while (x < side) {
                            scala.util.boundary { (continue_N89739 : scala.util.boundary.Label[Unit]) ?=>
                                val index : Int = (y * side) + x
                                val distance : Double = Math.hypot(x - radius, y - radius)
                                if (distance >= radius) {
                                    scala.util.boundary.break()(using continue_N89739)
                                }
                                val angle : Double = Math.atan2(y - radius, x - radius)
                                this.ray(index) = (Math.round(angle / GDLightMap.ANGLE).toInt & (GDLightMap.RAYS - 1)).toShort
                                val pixel : Int = source((((y * height) / side) * width) + ((x * width) / side))
                                val strength : Double = (((1 - (distance / radius)) * (pixel >>> 24)) * (pixel & 255)) / 65025.0
                                this.tint(index) = (((red * strength).toInt << 16) | ((green * strength).toInt << 8)) | (blue * strength).toInt
                            }
                            x += 1
                        }
                    }
                    y += 1
                }
            }
        }

        def shadow(points : Array[Double]) : Unit = {
            val x : Int = this.layer.getXP()
            val y : Int = this.layer.getYP()

            {
                var i : Int = 0
                while (i < points.length) {
                    val j : Int = (i + 2) % points.length
                    val ax : Double = points(i) - x
                    val ay : Double = points(i + 1) - y
                    val ex : Double = points(j) - points(i)
                    val ey : Double = points(j + 1) - points(i + 1)
                    val cross : Double = (ax * ey) - (ay * ex)

                    {
                        var rayIndex : Int = 0
                        while (rayIndex < GDLightMap.RAYS) {
                            scala.util.boundary { (continue_N91433 : scala.util.boundary.Label[Unit]) ?=>
                                val determinant : Double = (this.dx(rayIndex) * ey) - (this.dy(rayIndex) * ex)
                                if (Math.abs(determinant) < 0.000001) {
                                    scala.util.boundary.break()(using continue_N91433)
                                }
                                val distance : Double = cross / determinant
                                if ((distance < 0) || ((distance * distance) >= this.reach(rayIndex))) {
                                    scala.util.boundary.break()(using continue_N91433)
                                }
                                val position : Double = ((ax * this.dy(rayIndex)) - (ay * this.dx(rayIndex))) / determinant
                                if ((position >= 0) && (position <= 1)) {
                                    this.reach(rayIndex) = distance * distance
                                }
                            }
                            rayIndex += 1
                        }
                    }
                    i += 2
                }
            }
        }

    }

    final class Obstacle(param_layer : GDGameLayer, param_width : Double, param_height : Double, param_vertices : Array[Double]) {

        var layer : GDGameLayer = scala.compiletime.uninitialized

        var vertices : Array[Double] = scala.compiletime.uninitialized

        var world : Array[Double] = scala.compiletime.uninitialized

        var width : Double = scala.compiletime.uninitialized

        var height : Double = scala.compiletime.uninitialized

        //Constructor
        {
            val layer : GDGameLayer = param_layer
            val width : Double = param_width
            val height : Double = param_height
            val vertices : Array[Double] = param_vertices
            this.layer = layer
            this.width = width
            this.height = height
            this.vertices = vertices
            this.world = new Array[Double](vertices.length)
        }

        def update() : Unit = {
            val angle : Double = Math.toRadians(this.layer.gdObject.Angle())
            val cos : Double = Math.cos(angle)
            val sin : Double = Math.sin(angle)
            val w : Int = this.layer.gdObject.width
            val h : Int = this.layer.gdObject.height

            {
                var i : Int = 0
                while (i < this.vertices.length) {
                    val x : Double = ((this.vertices(i) / this.width) - 0.5) * w
                    val y : Double = ((this.vertices(i + 1) / this.height) - 0.5) * h
                    this.world(i) = ((this.layer.getXP() + (w * 0.5)) + (cos * x)) - (sin * y)
                    this.world(i + 1) = ((this.layer.getYP() + (h * 0.5)) + (sin * x)) + (cos * y)
                    i += 2
                }
            }
        }

    }

}


