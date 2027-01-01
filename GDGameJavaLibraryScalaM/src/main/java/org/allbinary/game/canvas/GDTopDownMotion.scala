/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.ArrayList
import _root_.java.util.HashMap
import _root_.java.util.WeakHashMap
import _root_.org.allbinary.game.layer.GDGameLayer

/** Top-down controls integrated in seconds, retaining subpixel motion between frames. */
final class GDTopDownMotion {
    import _root_.org.allbinary.game.canvas.GDTopDownMotion.{*}

    private val motions : WeakHashMap[GDGameLayer, Motion] = new WeakHashMap()

    private val bounds : HashMap[String, Array[Array[Int]]] = new HashMap()

    def reset() : Unit = {
        this.motions.clear()
        this.bounds.clear()
    }

    def grid(layer : GDGameLayer, cellSize : Int, offsetX : Int, offsetY : Int) : Unit = {
        val motion : Motion = this.motion(layer)
        motion.cellSize = cellSize
        motion.offsetX = offsetX
        motion.offsetY = offsetY
    }

    def usesGrid(layer : GDGameLayer) : Boolean = {
        return this.motions.containsKey(layer) && (this.motions.get(layer).cellSize > 0)
    }

    def velocity(layer : GDGameLayer, horizontal : Boolean) : Double = {
        val motion : Motion = this.motion(layer)
        return (if (horizontal) motion.vx else motion.vy)
    }

    def angle(layer : GDGameLayer) : Double = {
        return this.motion(layer).movementAngle
    }

    def animateDirection(layer : GDGameLayer, prefix : String, directions : Int, offset : Double) : Unit = {
        val body : Motion = this.motion(layer)
        if ((directions < 1) || !this.moving(layer)) {
            return
        }
        val degrees : Double = Math.toDegrees(Math.atan2(body.vy, body.vx)) - offset
        val heading : Int = Math.floorMod(Math.round((degrees * directions) / 360.0).toInt, directions)
        val animation : String = layer.gdObject.getAnimation(prefix + heading)
        if (layer.gdObject.setAnimation(animation)) {
            layer.resetAnimation()
        }
    }

    def active(layer : GDGameLayer, state : GDInstructionState, behavior : String) : Boolean = {
        if (state.enabled(layer, behavior)) {
            return true
        }
        val body : Motion = this.motion(layer)
        body.controls = 0
        body.vx = 0
        body.vy = 0
        body.remainderX = 0
        body.remainderY = 0
        body.brakingX = false
        body.brakingY = false
        body.barriers.clear()
        return false
    }

    def usePixelIsometry(layer : GDGameLayer) : Unit = {
        this.motion(layer).pixelIsometric = true
    }

    def needsBounds() : Boolean = {
        return this.bounds.isEmpty()
    }

    def registerBounds(name : String, animation : Int, originX : Double, originY : Double, polygons : Array[Array[Double]]) : Unit = {
        val rectangles : ArrayList[Array[Int]] = new ArrayList()

        {
            val array_N89378 = polygons
            var index_N89378 : Int = 0
            while (index_N89378 < array_N89378.length) {
                val points : Array[Double] = array_N89378(index_N89378)
                index_N89378 += 1
                scala.util.boundary { (continue_N89378 : scala.util.boundary.Label[Unit]) ?=>
                    if (points.length < 6) {
                        scala.util.boundary.break()(using continue_N89378)
                    }
                    var left : Double = points(0)
                    var right : Double = left
                    var top : Double = points(1)
                    var bottom : Double = top

                    {
                        var i : Int = 2
                        while (i < points.length) {
                            left = Math.min(left, points(i))
                            right = Math.max(right, points(i))
                            top = Math.min(top, points(i + 1))
                            bottom = Math.max(bottom, points(i + 1))
                            i += 2
                        }
                    }
                    if ((right > left) && (bottom > top)) {
                        rectangles.add(Array[Int](Math.floor(left - originX).toInt, Math.floor(top - originY).toInt, Math.ceil(right - originX).toInt, Math.ceil(bottom - originY).toInt))
                    }
                }
            }
        }
        this.bounds.put((name + "/") + animation, rectangles.toArray(new Array[Array[Int]](0)))
    }

    private def motion(layer : GDGameLayer) : Motion = {
        if (!this.motions.containsKey(layer)) {
            this.motions.put(layer, new Motion())
        }
        return this.motions.get(layer)
    }

    def movingAround(layer : GDGameLayer, center : Double, tolerance : Double) : Boolean = {
        if (!this.moving(layer)) {
            return false
        }
        val body : Motion = this.motion(layer)
        val delta : Double = Math.toDegrees(Math.atan2(body.vy, body.vx)) - center
        return Math.abs(Math.IEEEremainder(delta, 360.0)) <= tolerance
    }

    def moving(layer : GDGameLayer) : Boolean = {
        val body : Motion = this.motions.get(layer)
        return (body != null) && ((body.vx != 0) || (body.vy != 0))
    }

    def remappedControls(layer : GDGameLayer, state : GDInstructionState, behavior : String, up : String, left : String, down : String, right : String) : Unit = {
        if (!state.enabled(layer, behavior)) {
            return
        }
        if (!up.isEmpty() && state.held(up)) {
            this.control(layer, "Up")
        }
        if (!left.isEmpty() && state.held(left)) {
            this.control(layer, "Left")
        }
        if (!down.isEmpty() && state.held(down)) {
            this.control(layer, "Down")
        }
        if (!right.isEmpty() && state.held(right)) {
            this.control(layer, "Right")
        }
    }

    def control(layer : GDGameLayer, name : String) : Unit = {
        val body : Motion = this.motion(layer)
        if ("Left".equalsIgnoreCase(name)) {
            body.controls |= 1
        }
        if ("Right".equalsIgnoreCase(name)) {
            body.controls |= 2
        }
        if ("Up".equalsIgnoreCase(name)) {
            body.controls |= 4
        }
        if ("Down".equalsIgnoreCase(name)) {
            body.controls |= 8
        }
    }

    def useNavigationCollision(layer : GDGameLayer) : Unit = {
        this.motion(layer).navigationCollision = true
    }

    def separate(layer : GDGameLayer, obstacle : GDGameLayer) : Unit = {
        val body : Motion = this.motion(layer)
        if (!body.barriers.contains(obstacle)) {
            body.barriers.add(obstacle)
        }
        this.pushOut(layer, obstacle, body)
    }

    private def pushOut(layer : GDGameLayer, obstacle : GDGameLayer, body : Motion) : Unit = {
        val surfaces : Array[Int] = obstacle.tileSurfaces
        if (surfaces ne GDGameLayer.NO_TILE_SURFACES) {

            {
                var i : Int = 0
                while (i < surfaces.length) {
                    this.separateRectangle(layer, body, obstacle.getXP() + surfaces(i), obstacle.getYP() + surfaces(i + 1), obstacle.getXP() + surfaces(i + 2), obstacle.getYP() + surfaces(i + 3))
                    i += 4
                }
            }
            return
        }
        val key : String = (obstacle.gdObject.name + "/") + obstacle.gdObject.animation
        if (this.bounds.containsKey(key)) {

            {
                val array_N93295 = this.bounds.get(key)
                var index_N93295 : Int = 0
                while (index_N93295 < array_N93295.length) {
                    val rectangle : Array[Int] = array_N93295(index_N93295)
                    index_N93295 += 1
                    this.separateRectangle(layer, body, obstacle.getXP() + rectangle(0), obstacle.getYP() + rectangle(1), obstacle.getXP() + rectangle(2), obstacle.getYP() + rectangle(3))
                }
            }
        } else {
            this.separateRectangle(layer, body, obstacle.getXP(), obstacle.getYP(), obstacle.getXP() + obstacle.gdObject.width, obstacle.getYP() + obstacle.gdObject.height)
        }
    }

    private def separateRectangle(layer : GDGameLayer, body : Motion, minX : Int, minY : Int, maxX : Int, maxY : Int) : Unit = {
        val x : Int = layer.getXP()
        val y : Int = layer.getYP()
        val key : String = (layer.gdObject.name + "/") + layer.gdObject.animation
        val shapes : Array[Array[Int]] = this.bounds.get(key)
        // The moving sprite may have a small, offset collider such as a character's feet.
        if (shapes != null) {

            {
                val array_N94117 = shapes
                var index_N94117 : Int = 0
                while (index_N94117 < array_N94117.length) {
                    val shape : Array[Int] = array_N94117(index_N94117)
                    index_N94117 += 1
                    this.resolveOverlap(layer, body, (layer.getXP() + shape(2)) - minX, (maxX - layer.getXP()) - shape(0), (layer.getYP() + shape(3)) - minY, (maxY - layer.getYP()) - shape(1))
                }
            }
        } else {
            this.resolveOverlap(layer, body, (x + layer.gdObject.width) - minX, maxX - x, (y + layer.gdObject.height) - minY, maxY - y)
        }
    }

    private def resolveOverlap(layer : GDGameLayer, body : Motion, left : Int, right : Int, top : Int, bottom : Int) : Unit = {
        val x : Int = layer.getXP()
        val y : Int = layer.getYP()
        if ((((left <= 0) || (right <= 0)) || (top <= 0)) || (bottom <= 0)) {
            return
        }
        if (Math.min(left, right) < Math.min(top, bottom)) {
            layer.setPosition(x + ((if (left < right) -left else right)), y, layer.getZP())
            body.vx = 0
            body.remainderX = 0
        } else {
            layer.setPosition(x, y + ((if (top < bottom) -top else bottom)), layer.getZP())
            body.vy = 0
            body.remainderY = 0
        }
        layer.updateGDObject(0)
    }

    def ignoreDefaultControls(layer : GDGameLayer, ignore : Boolean) : Unit = {
        this.motion(layer).defaultControls = (if (ignore) 0 else 1)
    }

    def setting(layer : GDGameLayer, speed : Boolean, initial : Double) : Double = {
        val motion : Motion = this.motion(layer)
        val setting : Double = (if (speed) motion.speedSetting else motion.decelerationSetting)
        return (if (setting < 0) initial else setting)
    }

    def configure(layer : GDGameLayer, speed : Boolean, value : Double) : Unit = {
        if (speed) {
            this.motion(layer).speedSetting = Math.max(0, value)
        } else {
            this.motion(layer).decelerationSetting = Math.max(0, value)
        }
    }

    def step(layer : GDGameLayer, state : GDInstructionState, elapsed : Long, initialControls : Boolean, diagonals : Boolean, defaultSpeed : Double, acceleration : Double, defaultDeceleration : Double, rotate : Boolean, turnRate : Double, offset : Double, movementOffset : Double) : Unit = {
        val body : Motion = this.motion(layer)
        val speed : Double = (if (body.speedSetting < 0) defaultSpeed else body.speedSetting)
        val defaults : Boolean = (if (body.defaultControls < 0) initialControls else body.defaultControls == 1)
        val deceleration : Double = (if (body.decelerationSetting < 0) defaultDeceleration else body.decelerationSetting)
        val dt : Double = Math.max(0, elapsed) * 0.001
        val keys : Int = body.controls
        body.controls = 0
        val x : Int = ((if (((keys & 2) != 0) || (defaults && state.held("Right"))) 1 else 0)) - ((if (((keys & 1) != 0) || (defaults && state.held("Left"))) 1 else 0))
        val y : Int = (if (!diagonals && (x != 0)) 0 else ((if (((keys & 8) != 0) || (defaults && state.held("Down"))) 1 else 0)) - ((if (((keys & 4) != 0) || (defaults && state.held("Up"))) 1 else 0)))
        val grid : Boolean = (body.cellSize > 0) && (movementOffset == 0)
        val brakeX : Boolean = (grid && (x == 0)) && (Math.abs(body.vx) > 0.00001)
        val brakeY : Boolean = (grid && (y == 0)) && (Math.abs(body.vy) > 0.00001)
        if (brakeX && !body.brakingX) {
            body.targetX = GDTopDownMotion.stoppingCell(layer.getXP(), body.vx, deceleration, body.cellSize, body.offsetX)
        }
        if (brakeY && !body.brakingY) {
            body.targetY = GDTopDownMotion.stoppingCell(layer.getYP(), body.vy, deceleration, body.cellSize, body.offsetY)
        }
        body.brakingX = brakeX
        body.brakingY = brakeY
        val active : Boolean = (x != 0) || (y != 0)
        val heading : Double = Math.atan2(y, x) + Math.toRadians(movementOffset)
        val goalX : Double = (if (active) speed * Math.cos(heading) else 0)
        val goalY : Double = (if (active) speed * Math.sin(heading) else 0)
        val difference : Double = Math.hypot(goalX - body.vx, goalY - body.vy)
        val limit : Double = dt * ((if (active) acceleration else deceleration))
        if (difference <= limit) {
            body.vx = goalX
            body.vy = goalY
        } else {
            body.vx += ((goalX - body.vx) * limit) / difference
            body.vy += ((goalY - body.vy) * limit) / difference
        }
        if (brakeX) {
            body.vx = GDTopDownMotion.arrivalVelocity(body.targetX - layer.getXP(), speed, deceleration, dt)
            if (!diagonals) {
                body.vy = 0
            }
        }
        if (brakeY) {
            body.vy = GDTopDownMotion.arrivalVelocity(body.targetY - layer.getYP(), speed, deceleration, dt)
            if (!diagonals) {
                body.vx = 0
            }
        }
        if (!this.moving(layer)) {
            body.barriers.clear()
            return
        }
        body.movementAngle = Math.toDegrees(Math.atan2(body.vy, body.vx))
        if (body.pixelIsometric) {
            val projected : Double = Math.sqrt(0.5) * dt
            body.remainderX += (body.vx - body.vy) * projected
            body.remainderY += ((body.vx + body.vy) * projected) * 0.5
        } else {
            body.remainderX += body.vx * dt
            body.remainderY += body.vy * dt
        }
        val dx : Int = body.remainderX.toInt
        val dy : Int = body.remainderY.toInt
        body.remainderX -= dx
        body.remainderY -= dy
        if (rotate) {
            val diff : Double = Math.IEEEremainder((Math.toDegrees(Math.atan2(body.vy, body.vx)) + offset) - layer.gdObject.Angle(), 360)
            body.remainderAngle += Math.max(-turnRate * dt, Math.min(diff, turnRate * dt))
            val change : Int = body.remainderAngle.toInt
            body.remainderAngle -= change
            if (change != 0) {
                layer.gdObject.setAngle((layer.gdObject.Angle() + change).toShort, layer)
            }
        }
        if (brakeX && ((layer.getXP() + dx) == body.targetX)) {
            body.vx = 0
            body.remainderX = 0
        }
        if (brakeY && ((layer.getYP() + dy) == body.targetY)) {
            body.vy = 0
            body.remainderY = 0
        }
        var nextX : Int = layer.getXP() + dx
        var nextY : Int = layer.getYP() + dy
        if (body.navigationCollision && !state.navigation.traversable(nextX, nextY)) {
            if (state.navigation.traversable(nextX, layer.getYP())) {
                nextY = layer.getYP()
            } else if (state.navigation.traversable(layer.getXP(), nextY)) {
                nextX = layer.getXP()
            } else {
                nextX = layer.getXP()
                nextY = layer.getYP()
            }
        }
        body.navigationCollision = false
        layer.setPosition(nextX, nextY, layer.getZP())
        layer.updateGDObject(elapsed)

        {
            val iterator_N100791 = body.barriers.iterator()
            while (iterator_N100791.hasNext()) {
                val barrier : GDGameLayer = iterator_N100791.next().asInstanceOf[GDGameLayer]
                if (!barrier.isDestroyed()) {
                    this.pushOut(layer, barrier, body)
                }
            }
        }
        body.barriers.clear()
    }

}

object GDTopDownMotion {
    final class Motion {

        var vx : Double = scala.compiletime.uninitialized

        var vy : Double = scala.compiletime.uninitialized

        var remainderX : Double = scala.compiletime.uninitialized

        var remainderY : Double = scala.compiletime.uninitialized

        var remainderAngle : Double = scala.compiletime.uninitialized

        var movementAngle : Double = scala.compiletime.uninitialized

        var speedSetting : Double = -1

        var decelerationSetting : Double = -1

        var defaultControls : Int = -1

        var controls : Int = scala.compiletime.uninitialized

        var cellSize : Int = scala.compiletime.uninitialized

        var offsetX : Int = scala.compiletime.uninitialized

        var offsetY : Int = scala.compiletime.uninitialized

        var brakingX : Boolean = scala.compiletime.uninitialized

        var brakingY : Boolean = scala.compiletime.uninitialized

        var pixelIsometric : Boolean = scala.compiletime.uninitialized

        var navigationCollision : Boolean = scala.compiletime.uninitialized

        var targetX : Int = scala.compiletime.uninitialized

        var targetY : Int = scala.compiletime.uninitialized

        val barriers : ArrayList[GDGameLayer] = new ArrayList()

    }

    private def stoppingCell(position : Int, speed : Double, deceleration : Double, cellSize : Int, offset : Int) : Int = {
        val distance : Double = (if (deceleration > 0) (speed * Math.abs(speed)) / (2 * deceleration) else 0)
        val index : Double = ((position - offset) + distance) / cellSize
        return offset + (cellSize * ((if (speed < 0) Math.floor(index) else Math.ceil(index))).toInt)
    }

    private def arrivalVelocity(distance : Int, limit : Double, deceleration : Double, dt : Double) : Double = {
        if (dt <= 0) {
            return 0
        }
        val speed : Double = (if (deceleration > 0) Math.min(limit, Math.sqrt((2 * deceleration) * Math.abs(distance))) else limit)
        return Math.copySign(Math.min(speed, Math.abs(distance) / dt), distance)
    }

}


