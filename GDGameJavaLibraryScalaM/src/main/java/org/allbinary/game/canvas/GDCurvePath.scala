/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.ArrayList
import _root_.java.util.HashMap
import _root_.java.util.WeakHashMap
import _root_.org.allbinary.game.layer.GDGameLayer

/** Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior. */
final class GDCurvePath {
    import _root_.org.allbinary.game.canvas.GDCurvePath.{*}

    private val paths : HashMap[String, Track] = new HashMap()

    private val motions : WeakHashMap[GDGameLayer, Motion] = new WeakHashMap()

    def create(name : String, svg : String) : Unit = {
        val track : Track = new Track()
        track.parse(svg)
        this.paths.put(name, track)
    }

    def endpoint(name : String, horizontal : Boolean) : Double = {
        if (!this.paths.containsKey(name)) {
            return 0
        }
        val track : Track = this.paths.get(name)
        return (if (horizontal) track.x else track.y)
    }

    def scale(name : String, x : Double, y : Double) : Unit = {
        val result : Track = new Track()

        {
            val iterator_N84593 = this.paths.get(name).points.iterator()
            while (iterator_N84593.hasNext()) {
                val point : Array[Double] = iterator_N84593.next().asInstanceOf[Array[Double]]
                result.add(x * point(0), y * point(1))
            }
        }
        this.paths.put(name, result)
    }

    def assign(owner : GDGameLayer, name : String, repeat : Boolean) : Unit = {
        this.motions.put(owner, new Motion(this.paths.get(name), owner, repeat))
    }

    def position(owner : GDGameLayer, offset : Double) : Unit = {
        if (this.motions.containsKey(owner)) {
            this.motions.get(owner).offset = offset
        }
    }

    def accelerate(owner : GDGameLayer, target : Double, amount : Double) : Unit = {
        if (!this.motions.containsKey(owner)) {
            return
        }
        val motion : Motion = this.motions.get(owner)
        motion.target = target
        motion.acceleration = Math.abs(amount)
    }

    def speed(owner : GDGameLayer) : Double = {
        return (if (this.motions.containsKey(owner)) this.motions.get(owner).speed else 0)
    }

    def angle(owner : GDGameLayer) : Double = {
        return (if (this.motions.containsKey(owner)) this.motions.get(owner).angle else 0)
    }

    def step(layer : GDGameLayer, delta : Long) : Unit = {
        if (!this.motions.containsKey(layer)) {
            return
        }
        val motion : Motion = this.motions.get(layer)
        val change : Double = (motion.acceleration * delta) / 1000.0
        motion.speed += Math.max(-change, Math.min(change, motion.target - motion.speed))
        val track : Track = motion.track
        motion.offset += (motion.speed * delta) / 1000.0
        if (motion.repeat) {
            motion.offset -= Math.floor(motion.offset / track.length) * track.length
        } else {
            motion.offset = Math.max(0, Math.min(track.length, motion.offset))
        }
        var high : Int = track.points.size() - 1
        var low : Int = 0

        {
            while ((high - low) > 1) {
                val middle : Int = (high + low) / 2
                if (track.points.get(middle)(2) < motion.offset) {
                    low = middle
                } else {
                    high = middle
                }
            }
        }
        val a : Array[Double] = track.points.get(low)
        val b : Array[Double] = track.points.get(high)
        val t : Double = (motion.offset - a(2)) / Math.max(0.000001, b(2) - a(2))
        motion.angle = Math.toDegrees(Math.atan2(b(1) - a(1), b(0) - a(0))) + ((if (motion.speed < 0) 180 else 0))
        if (motion.angle < 0) {
            motion.angle += 360
        }
        layer.gdObject.setX(Math.round((motion.x + a(0)) + ((b(0) - a(0)) * t)).toInt)
        layer.gdObject.setY(Math.round((motion.y + a(1)) + ((b(1) - a(1)) * t)).toInt)
        layer.updatePosition()
    }

}

object GDCurvePath {
    final class Track {

        val points : ArrayList[Array[Double]] = new ArrayList()

        var length : Double = scala.compiletime.uninitialized

        var x : Double = scala.compiletime.uninitialized

        var y : Double = scala.compiletime.uninitialized

        var cx : Double = scala.compiletime.uninitialized

        var cy : Double = scala.compiletime.uninitialized

        def add(x : Double, y : Double) : Unit = {
            if (!this.points.isEmpty()) {
                this.length += Math.hypot(x - this.x, y - this.y)
            }
            this.x = x
            this.y = y
            this.points.add(Array[Double](x, y, this.length))
        }

        def cubic(a : Double, b : Double, c : Double, d : Double, e : Double, f : Double) : Unit = {
            val startX : Double = this.x
            val startY : Double = this.y

            {
                var i : Int = 1
                while (i <= 48) {
                    val t : Double = i / 48.0
                    val u : Double = 1 - t
                    this.add((((((u * u) * u) * startX) + ((((3 * u) * u) * t) * a)) + ((((3 * u) * t) * t) * c)) + (((t * t) * t) * e), (((((u * u) * u) * startY) + ((((3 * u) * u) * t) * b)) + ((((3 * u) * t) * t) * d)) + (((t * t) * t) * f))
                    i += 1
                }
            }
            this.cx = c
            this.cy = d
        }

        def parse(svg : String) : Unit = {
            var index : Int = 0
            var mode : Char = 'M'
            val values : Array[Double] = new Array[Double](6)
            var count : Int = 0

            {
                while (index < svg.length()) {
                    scala.util.boundary { (continue_N81672 : scala.util.boundary.Label[Unit]) ?=>
                        val first : Char = svg.charAt(index)
                        if (Character.isWhitespace(first) || (first == ',')) {
                            index += 1
                            scala.util.boundary.break()(using continue_N81672)
                        }
                        if (Character.isLetter(first)) {
                            mode = first
                            index += 1
                            if ((mode == 'z') || (mode == 'Z')) {
                                this.add(this.points.get(0)(0), this.points.get(0)(1))
                            }
                            scala.util.boundary.break()(using continue_N81672)
                        }
                        val start : Int = index
                        if ((first == '-') || (first == '+')) {
                            index += 1
                        }

                        {
                            while ((index < svg.length()) && Character.isDigit(svg.charAt(index))) {
                                index += 1
                            }
                        }
                        if ((index < svg.length()) && (svg.charAt(index) == '.')) {
                            index += 1

                            {
                                while ((index < svg.length()) && Character.isDigit(svg.charAt(index))) {
                                    index += 1
                                }
                            }
                        }
                        val base : Double = (if (Character.isLowerCase(mode)) ((if ((count % 2) == 0) this.x else this.y)) else 0)
                        values({ val value_N82586 = count; count += 1; value_N82586 }) = base + _root_.java.lang.Double.parseDouble(svg.substring(start, index))
                        Character.toUpperCase(mode) match {
                            case jcase if (jcase == 'M' || jcase == 'L') => {
                                if (count == 2) {
                                    this.add(values(0), values(1))
                                    count = 0
                                }

                            }
                            case jcase if (jcase == 'C') => {
                                if (count == 6) {
                                    this.cubic(values(0), values(1), values(2), values(3), values(4), values(5))
                                    count = 0
                                }

                            }
                            case jcase if (jcase == 'S') => {
                                if (count == 4) {
                                    this.cubic((2 * this.x) - this.cx, (2 * this.y) - this.cy, values(0), values(1), values(2), values(3))
                                    count = 0
                                }

                            }
                            case _ => {
                                throw new IllegalArgumentException("Unsupported SVG command " + mode)
                            }
                        }
                    }
                }
            }
            if ((count != 0) || (this.length == 0)) {
                throw new IllegalArgumentException("Incomplete SVG path")
            }
        }

    }

    final class Motion(param_track : GDCurvePath.Track, param_layer : GDGameLayer, param_repeat : Boolean) {

        var track : Track = scala.compiletime.uninitialized

        var x : Double = scala.compiletime.uninitialized

        var y : Double = scala.compiletime.uninitialized

        var repeat : Boolean = scala.compiletime.uninitialized

        var speed : Double = scala.compiletime.uninitialized

        var target : Double = scala.compiletime.uninitialized

        var acceleration : Double = scala.compiletime.uninitialized

        var offset : Double = scala.compiletime.uninitialized

        var angle : Double = scala.compiletime.uninitialized

        //Constructor
        {
            val track : GDCurvePath.Track = param_track
            val layer : GDGameLayer = param_layer
            val repeat : Boolean = param_repeat
            this.track = track
            this.x = layer.getXP() - track.points.get(0)(0)
            this.y = layer.getYP() - track.points.get(0)(1)
            this.repeat = repeat
        }

    }

}


