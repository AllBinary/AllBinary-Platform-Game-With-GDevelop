/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.java.util.HashMap
import _root_.java.util.Arrays
import _root_.javax.microedition.lcdui.Image

/** Projects the imported Tiled layers and per-cell animation sequences. */
final class GDTiledScene private() {
    import _root_.org.allbinary.game.layer.GDTiledScene.{EMPTY as _, *}
    def EMPTY : GDTiledScene = _root_.org.allbinary.game.layer.GDTiledScene.EMPTY

    private val maps : HashMap[String, MapData] = new HashMap()

    private var atlas : Array[Int] = new Array[Int](0)

    private var frame : Array[Int] = new Array[Int](0)

    private var stride : Int = scala.compiletime.uninitialized

    private var width : Int = scala.compiletime.uninitialized

    private var height : Int = scala.compiletime.uninitialized

    private var fps : Double = scala.compiletime.uninitialized

    private var elapsed : Double = scala.compiletime.uninitialized

    private var lastIndex : Int = -1

    private var lastMode : String = ""

    private var lastFile : String = ""

    private var lastFrame : Int = -1

    var tick : Int = scala.compiletime.uninitialized

    var file : String = ""

    var mode : String = ""

    var index : Int = scala.compiletime.uninitialized

    var speed : Double = scala.compiletime.uninitialized

    def this(file : String, mode : String, index : Int, fps : Double, speed : Double) = {
        this()
        this.file = file
        this.mode = mode
        this.index = index
        this.fps = fps
        this.speed = speed
    }

    def add(file : String, texture : String, w : Int, h : Int, tileSize : Int, animated : Boolean, layers : Array[String]) : Unit = {
        if (this.atlas.length == 0) {
            val source : Image = GDWorldImage.load(texture)
            this.stride = source.getWidth()
            this.atlas = new Array[Int](this.stride * source.getHeight())
            source.getRGB(this.atlas, 0, this.stride, 0, 0, this.stride, source.getHeight())
            this.width = w
            this.height = h
            this.frame = new Array[Int](w * h)
        }
        if ((this.width != w) || (this.height != h)) {
            throw new IllegalArgumentException("Inconsistent map size " + file)
        }
        this.maps.put(file, new MapData(tileSize, animated, layers))
    }

    def update(image : GDWorldImage, milliseconds : Long) : Unit = {
        val map : MapData = this.maps.get(this.file)
        if (map == null) {
            throw new IllegalArgumentException("Unknown Tiled map " + this.file)
        }
        if ((map.animated && (this.speed > 0)) && (this.fps > 0)) {
            this.elapsed += ((milliseconds * 0.001) * this.fps) * this.speed
            val frames : Int = this.elapsed.toInt
            this.tick += frames
            this.elapsed -= frames
        }
        if ((((this.tick == this.lastFrame) && (this.index == this.lastIndex)) && this.mode.equals(this.lastMode)) && this.file.equals(this.lastFile)) {
            return
        }
        Arrays.fill(this.frame, 0)

        {
            var i : Int = 0
            while (i < map.layers.length) {
                scala.util.boundary { (continue_N74129 : scala.util.boundary.Label[Unit]) ?=>
                    val layer : Array[Int] = map.layers(i)
                    if ((if ("index".equals(this.mode)) i != this.index else "visible".equals(this.mode) && (layer(0) == 0))) {
                        scala.util.boundary.break()(using continue_N74129)
                    }
                    val size : Int = map.tileSize
                    var offset : Int = 1

                    {
                        while (offset < layer.length) {
                            val x : Int = layer({ val value_N74426 = offset; offset += 1; value_N74426 })
                            val y : Int = layer({ val value_N74481 = offset; offset += 1; value_N74481 })
                            val flags : Int = layer({ val value_N74536 = offset; offset += 1; value_N74536 })
                            val count : Int = layer({ val value_N74591 = offset; offset += 1; value_N74591 })
                            val sample : Int = offset + (Math.floorMod(this.tick, count) * 2)
                            val u : Int = layer(sample)
                            val v : Int = layer(sample + 1)
                            offset += count * 2

                            {
                                var dy : Int = 0
                                while (dy < size) {
                                    scala.util.boundary { (continue_N74858 : scala.util.boundary.Label[Unit]) ?=>
                                        if (((y + dy) < 0) || ((y + dy) >= this.height)) {
                                            scala.util.boundary.break()(using continue_N74858)
                                        }
                                        val iy : Int = (if ((flags & 2) == 0) dy else (size - 1) - dy)

                                        {
                                            var dx : Int = 0
                                            while (dx < size) {
                                                scala.util.boundary { (continue_N75054 : scala.util.boundary.Label[Unit]) ?=>
                                                    if (((x + dx) < 0) || ((x + dx) >= this.width)) {
                                                        scala.util.boundary.break()(using continue_N75054)
                                                    }
                                                    val ix : Int = (if ((flags & 4) == 0) dx else (size - 1) - dx)
                                                    val pixel : Int = (if ((flags & 1) == 0) this.atlas((((v + iy) * this.stride) + u) + ix) else this.atlas((((v + ix) * this.stride) + u) + iy))
                                                    if ((pixel >>> 24) != 0) {
                                                        this.frame((((y + dy) * this.width) + x) + dx) = pixel
                                                    }
                                                }
                                                dx += 1
                                            }
                                        }
                                    }
                                    dy += 1
                                }
                            }
                        }
                    }
                }
                i += 1
            }
        }
        this.lastFrame = this.tick
        this.lastIndex = this.index
        this.lastMode = this.mode
        this.lastFile = this.file
        image.setFrame(this.frame)
    }

}

object GDTiledScene {
    val EMPTY : GDTiledScene = new GDTiledScene()

    final class MapData(param_tileSize : Int, param_animated : Boolean, param_layers : Array[String]) {

        var layers : Array[Array[Int]] = scala.compiletime.uninitialized

        var animated : Boolean = scala.compiletime.uninitialized

        var tileSize : Int = scala.compiletime.uninitialized

        //Constructor
        {
            val tileSize : Int = param_tileSize
            val animated : Boolean = param_animated
            val layers : Array[String] = param_layers
            this.tileSize = tileSize
            this.animated = animated
            this.layers = new Array[Array[Int]](layers.length)

            {
                var i : Int = 0
                while (i < layers.length) {
                    val tokens : Array[String] = layers(i).split(",")
                    this.layers(i) = new Array[Int](tokens.length)

                    {
                        var k : Int = 0
                        while (k < tokens.length) {
                            this.layers(i)(k) = Integer.parseInt(tokens(k))
                            k += 1
                        }
                    }
                    i += 1
                }
            }
        }

    }

}


