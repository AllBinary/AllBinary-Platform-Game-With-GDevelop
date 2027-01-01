/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.javax.microedition.lcdui.Graphics
import _root_.java.util.ArrayList
import _root_.java.util.Collections
import _root_.java.util.PriorityQueue
import _root_.java.util.WeakHashMap
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layout.GDObject
import _root_.org.allbinary.util.BasicArrayList

/** Cell paths with rectangular obstacle costs, in layer coordinates. */
final class GDPathMotion {
    import _root_.org.allbinary.game.canvas.GDPathMotion.{EMPTY as _, *}
    def EMPTY : GDPathMotion = _root_.org.allbinary.game.canvas.GDPathMotion.EMPTY

    private var provider : Navigation = GDPathMotion.GRID

    private val obstacles_GDPathMotion : ArrayList[Obstacle] = new ArrayList()

    private val speedLimits : WeakHashMap[GDGameLayer, _root_.java.lang.Double] = new WeakHashMap()

    private val grids : WeakHashMap[GDGameLayer, Array[Int]] = new WeakHashMap()

    private val routes : WeakHashMap[GDGameLayer, Route] = new WeakHashMap()

    private var navigationCells : String = ""

    private var originX : Int = scala.compiletime.uninitialized

    private var originY : Int = scala.compiletime.uninitialized

    private var columns : Int = scala.compiletime.uninitialized

    private var rows : Int = scala.compiletime.uninitialized

    private var cellWidth : Int = scala.compiletime.uninitialized

    private var cellHeight : Int = scala.compiletime.uninitialized

    private var navigationObstacles : String = ""

    def movingAround(layer : GDGameLayer, angle : Double, tolerance : Double) : Boolean = {
        val route : Route = this.routes.get(layer)
        return ((route != null) && (route.speed > 0)) && (Math.abs(Math.IEEEremainder(route.heading - angle, 360)) <= tolerance)
    }

    def speed(layer : GDGameLayer) : Double = {
        val route : Route = this.routes.get(layer)
        return (if (route == null) 0.0 else route.speed)
    }

    def found(layer : GDGameLayer) : Boolean = {
        val route : Route = this.routes.get(layer)
        return (((route != null) && !route.pending) && !route.failedRefresh) && !route.points.isEmpty()
    }

    def paint(layer : GDGameLayer, graphics : Graphics, x : Int, y : Int) : Unit = {
        val route : Route = this.routes.get(layer)
        if ((route == null) || route.pending) {
            return
        }
        val previous : Int = graphics.getColor()
        graphics.setColor(0x4a4a4a)
        var startX : Int = x + (layer.gdObject.width / 2)
        var startY : Int = y + (layer.gdObject.height / 2)

        {
            var index : Int = route.next
            while (index < route.points.size()) {
                val node : Array[Int] = route.points.get(index)
                val nextX : Int = ((x + node(0)) - layer.gdObject.X()) + (layer.gdObject.width / 2)
                val nextY : Int = ((y + node(1)) - layer.gdObject.Y()) + (layer.gdObject.height / 2)
                graphics.drawLine(startX, startY, nextX, nextY)
                graphics.drawLine(startX, startY + 1, nextX, nextY + 1)
                startX = nextX
                startY = nextY
                index += 1
            }
        }
        graphics.setColor(previous)
    }

    def limit(layer : GDGameLayer) : Double = {
        return this.speedLimits.getOrDefault(layer, 0.0)
    }

    def setSpeedLimit(layer : GDGameLayer, limit : Double) : Unit = {
        this.speedLimits.put(layer, _root_.java.lang.Double.valueOf(Math.max(0, limit)))
    }

    def containsObstacle(obstacle : GDGameLayer) : Boolean = {
        return !this.navigationCells.isEmpty() && this.navigationObstacles.contains(("|" + obstacle.gdObject.name) + "|")
    }

    def traversable(x : Int, y : Int) : Boolean = {
        return this.cost(x, y, 0, 0) > 0
    }

    def setNavigation(cells : String, x : Int, y : Int, width : Int, height : Int, cellWidth : Int, cellHeight : Int, obstacles : String) : Unit = {
        if ((((((((this.columns == width) && (this.rows == height)) && (this.originX == x)) && (this.originY == y)) && (this.cellWidth == cellWidth)) && (this.cellHeight == cellHeight)) && this.navigationCells.equals(cells)) && this.navigationObstacles.equals(obstacles)) {
            return
        }
        if (((cells.length() != (width * height)) || (cellWidth < 1)) || (cellHeight < 1)) {
            throw new IllegalArgumentException("Invalid scene navigation dimensions")
        }
        this.provider = GDPathMotion.factory.bake(cells, width, height)
        this.navigationCells = cells
        this.navigationObstacles = obstacles
        this.originX = x
        this.originY = y
        this.columns = width
        this.rows = height
        this.cellWidth = cellWidth
        this.cellHeight = cellHeight
    }

    def distanceSquared(layer : GDGameLayer) : Int = {
        val route : Route = this.routes.get(layer)
        if (route == null) {
            return 0
        }
        val dx : Double = layer.gdObject.X() - route.targetX
        val dy : Double = layer.gdObject.Y() - route.targetY
        return ((dx * dx) + (dy * dy)).toInt
    }

    def moving(layer : GDGameLayer) : Boolean = {
        return this.found(layer) && (this.speed(layer) > 0)
    }

    def reached(layer : GDGameLayer) : Boolean = {
        return !this.routes.containsKey(layer)
    }

    def stepNavigation(layer : GDGameLayer, state : GDInstructionState, behavior : String, elapsed : Long, speed : Double, acceleration : Double, rotate : Boolean, rotation : Double, offset : Double, prefix : String, directions : Int, directionOffset : Double) : Unit = {
        if (!state.enabled(layer, behavior)) {
            this.routes.remove(layer)
            return
        }
        val width : Int = Math.max(1, this.cellWidth)
        val height : Int = Math.max(1, this.cellHeight)
        this.step(layer, elapsed, width, height, true, speed, acceleration, rotate, rotation, offset, 0, this.originX, this.originY)
        if ((!this.moving(layer) || (directions <= 0)) || prefix.isEmpty()) {
            return
        }
        val route : Route = this.routes.get(layer)
        val angle : Double = route.heading - directionOffset
        val direction : Int = Math.floorMod(Math.round((angle * directions) / 360.0).toInt, directions)
        val animation : String = layer.gdObject.getAnimation(prefix + direction)
        if (layer.gdObject.setAnimation(animation)) {
            layer.resetAnimation()
        }
    }

    def clear() : Unit = {
        this.provider = GDPathMotion.GRID
        this.navigationCells = ""
        this.obstacles_GDPathMotion.clear()
        this.speedLimits.clear()
        this.grids.clear()
        this.routes.clear()
    }

    def beginFrame() : Unit = {
        this.obstacles_GDPathMotion.clear()
    }

    def obstacles(objects : BasicArrayList, blocked : Boolean, cost : Double) : Unit = {
        this.obstacles_GDPathMotion.add(new Obstacle(objects, (if (blocked) (-1).toDouble else Math.max(1, cost))))
    }

    def destination(layer : GDGameLayer, x : Int, y : Int) : Unit = {
        val previous : Route = this.routes.get(layer)
        if (((previous != null) && (previous.targetX == x)) && (previous.targetY == y)) {
            previous.failedRefresh = false
            return
        }
        val route : Route = new Route(layer.gdObject, x, y)
        // without discarding acceleration, unless the actor was moved separately.
        if (((previous != null) && (Math.round(previous.x) == layer.gdObject.X())) && (Math.round(previous.y) == layer.gdObject.Y())) {
            route.x = previous.x
            route.y = previous.y
            route.speed = previous.speed
            route.angle = previous.angle
            route.heading = previous.heading
        }
        this.routes.put(layer, route)
        val grid : Array[Int] = this.grids.get(layer)
        if (grid != null) {
            this.plan(route, layer, grid(0), grid(1), grid(2) != 0, grid(3), grid(4), grid(5))
            // GDevelop reports a failed search but keeps following the last valid path.
            if ((((route.points.isEmpty() && (previous != null)) && (previous.next < previous.points.size())) && (Math.round(previous.x) == layer.gdObject.X())) && (Math.round(previous.y) == layer.gdObject.Y())) {
                previous.failedRefresh = true
                this.routes.put(layer, previous)
            }
        }
    }

    // Costs are either blocked (-1) or at least one. Zero means this cell has not been sampled.
    private def cellCost(costs : Array[Double], index : Int, x : Int, y : Int, borderX : Int, borderY : Int) : Double = {
        if (costs(index) == 0) {
            costs(index) = this.cost(x, y, borderX, borderY)
        }
        return costs(index)
    }

    private def cost(x : Int, y : Int, borderX : Int, borderY : Int) : Double = {
        if (!this.navigationCells.isEmpty()) {
            val col : Int = Math.floorDiv(x - this.originX, this.cellWidth)
            val row : Int = Math.floorDiv(y - this.originY, this.cellHeight)
            if ((((col < 0) || (row < 0)) || (col >= this.columns)) || (row >= this.rows)) {
                return -1
            }
            return (if (this.navigationCells.charAt((row * this.columns) + col) == '1') -1 else 1)
        }
        var rate : Double = 1

        {
            val iterator_N97635 = this.obstacles_GDPathMotion.iterator()
            while (iterator_N97635.hasNext()) {
                val set : Obstacle = iterator_N97635.next().asInstanceOf[Obstacle]

                {
                    var i : Int = 0
                    while (i < set.objects.size()) {
                        scala.util.boundary { (continue_N97643 : scala.util.boundary.Label[Unit]) ?=>
                            val obstacle : GDGameLayer = set.objects.get(i).asInstanceOf[GDGameLayer]
                            if (obstacle.isDestroyed()) {
                                scala.util.boundary.break()(using continue_N97643)
                            }
                            val obj : GDObject = obstacle.gdObject
                            if ((((x >= (obj.X() - borderX)) && (x < ((obj.X() + obj.width) + borderX))) && (y >= (obj.Y() - borderY))) && (y < ((obj.Y() + obj.height) + borderY))) {
                                if (set.cost < 0) {
                                    return -1
                                }
                                rate = Math.max(rate, set.cost)
                            }
                        }
                        i += 1
                    }
                }
            }
        }
        return rate
    }

    private def plan(route : Route, layer : GDGameLayer, width : Int, height : Int, diagonal : Boolean, border : Int, offsetX : Int, offsetY : Int) : Unit = {
        route.pending = false
        val obj : GDObject = layer.gdObject
        if (this.provider ne GDPathMotion.GRID) {
            this.findRoute(obj.X(), obj.Y(), route.targetX, route.targetY, route.points)
            return
        }
        // A sprite anchored at its feet follows the path at its origin.
        val halfWidth : Int = (if (layer.hasPathOrigin() || !this.navigationCells.isEmpty()) 0 else obj.width / 2)
        val halfHeight : Int = (if (layer.hasPathOrigin() || !this.navigationCells.isEmpty()) 0 else obj.height / 2)
        val borderX : Int = halfWidth + border
        val borderY : Int = halfHeight + border
        val sx : Int = Math.floorDiv((obj.X() + halfWidth) - offsetX, width)
        val sy : Int = Math.floorDiv((obj.Y() + halfHeight) - offsetY, height)
        val tx : Int = Math.floorDiv((route.targetX + halfWidth) - offsetX, width)
        val ty : Int = Math.floorDiv((route.targetY + halfHeight) - offsetY, height)
        if (((sx != tx) || (sy != ty)) && (this.cost((offsetX + (tx * width)) + (width / 2), (offsetY + (ty * height)) + (height / 2), borderX, borderY) < 0)) {
            return
        }
        val left : Int = Math.min(sx, tx) - 32
        val top : Int = Math.min(sy, ty) - 32
        val cols : Int = Math.abs(tx - sx) + 65
        val rows : Int = Math.abs(ty - sy) + 65
        if (((cols < 1) || (rows < 1)) || ((cols.toLong * rows) > 1000000)) {
            return
        }
        val size : Int = cols * rows
        val start : Int = (((sy - top) * cols) + sx) - left
        val end : Int = (((ty - top) * cols) + tx) - left
        val distances : Array[Double] = new Array[Double](size)
        val costs : Array[Double] = new Array[Double](size)
        val parent : Array[Int] = new Array[Int](size)
        val visited : Array[Boolean] = new Array[Boolean](size)
        val queue : PriorityQueue[Node] = new PriorityQueue()
        queue.add(new Node(start, 0))

        {
            scala.util.boundary { (break_N100559 : scala.util.boundary.Label[Unit]) ?=>
                while (!queue.isEmpty()) {
                    scala.util.boundary { (continue_N100559 : scala.util.boundary.Label[Unit]) ?=>
                        val id : Int = queue.remove().id
                        if (visited(id)) {
                            scala.util.boundary.break()(using continue_N100559)
                        }
                        visited(id) = true
                        if (id == end) {
                            scala.util.boundary.break()(using break_N100559)
                        }
                        val x : Int = id % cols
                        val y : Int = id / cols

                        {
                            var dy : Int = -1
                            while (dy <= 1) {

                                {
                                    var dx : Int = -1
                                    while (dx <= 1) {
                                        scala.util.boundary { (continue_N100833 : scala.util.boundary.Label[Unit]) ?=>
                                            if (((((!diagonal && ((dx * dy) != 0)) || ((x + dx) < 0)) || ((x + dx) >= cols)) || ((y + dy) < 0)) || ((y + dy) >= rows)) {
                                                scala.util.boundary.break()(using continue_N100833)
                                            }
                                            val next : Int = (id + dx) + (dy * cols)
                                            if (visited(next)) {
                                                scala.util.boundary.break()(using continue_N100833)
                                            }
                                            val px : Int = (offsetX + (((x + dx) + left) * width)) + (width / 2)
                                            val py : Int = (offsetY + (((y + dy) + top) * height)) + (height / 2)
                                            val cost : Double = this.cellCost(costs, next, px, py, borderX, borderY)
                                            if ((cost < 0) || (((dx * dy) != 0) && ((this.cellCost(costs, next - dx, px - (dx * width), py, borderX, borderY) < 0) || (this.cellCost(costs, next - (dy * cols), px, py - (dy * height), borderX, borderY) < 0)))) {
                                                scala.util.boundary.break()(using continue_N100833)
                                            }
                                            val d : Double = distances(id) + (Math.hypot(dx * width, dy * height) * cost)
                                            if ((distances(next) != 0) && (distances(next) <= d)) {
                                                scala.util.boundary.break()(using continue_N100833)
                                            }
                                            distances(next) = d
                                            parent(next) = id
                                            queue.add(new Node(next, d + Math.hypot((((tx - x) - dx) - left) * width, (((ty - y) - dy) - top) * height)))
                                        }
                                        dx += 1
                                    }
                                }
                                dy += 1
                            }
                        }
                    }
                }
            }
        }
        if (!visited(end)) {
            return
        }
        route.points.add(Array[Int](route.targetX, route.targetY))
        if (end != start) {

            {
                var v : Int = parent(end)
                while (v != start) {
                    route.points.add(Array[Int](((offsetX + (((v % cols) + left) * width)) + (width / 2)) - halfWidth, ((offsetY + (((v / cols) + top) * height)) + (height / 2)) - halfHeight))
                    v = parent(v)
                }
            }
        }
        Collections.reverse(route.points)
    }

    // Isometric maps have rectangular cells. Keep the authored origin and exact click position.
    def findRoute(x : Int, y : Int, tx : Int, ty : Int, points : ArrayList[Array[Int]]) : Unit = {
        if (!this.traversable(x, y) || !this.traversable(tx, ty)) {
            return
        }
        val path : Array[Float] = this.provider.findPath(Math.floorDiv(x - this.originX, this.cellWidth) + 0.5f, Math.floorDiv(y - this.originY, this.cellHeight) + 0.5f, Math.floorDiv(tx - this.originX, this.cellWidth) + 0.5f, Math.floorDiv(ty - this.originY, this.cellHeight) + 0.5f)
        if (path.length == 0) {
            return
        }

        {
            var i : Int = 3
            while (i < (path.length - 3)) {
                points.add(Array[Int](this.originX + Math.round(path(i) * this.cellWidth), this.originY + Math.round(path(i + 1) * this.cellHeight)))
                i += 3
            }
        }
        points.add(Array[Int](tx, ty))
    }

    def step(layer : GDGameLayer, milliseconds : Long, cellWidth : Int, cellHeight : Int, diagonal : Boolean, speed : Double, acceleration : Double, rotate : Boolean, rotationSpeed : Double, offset : Double, border : Int, offsetX : Int, offsetY : Int) : Unit = {
        val route : Route = this.routes.get(layer)
        if (!this.grids.containsKey(layer)) {
            this.grids.put(layer, Array[Int](Math.max(1, cellWidth), Math.max(1, cellHeight), (if (diagonal) 1 else 0), border, offsetX, offsetY))
        }
        if ((route == null) || (milliseconds <= 0)) {
            return
        }
        val obj : GDObject = layer.gdObject
        if (route.pending) {
            this.plan(route, layer, Math.max(1, cellWidth), Math.max(1, cellHeight), diagonal, border, offsetX, offsetY)
        }
        val seconds : Double = milliseconds * 0.001
        val limitSpeed : Double = this.speedLimits.getOrDefault(layer, speed)
        route.speed = (if (acceleration > 0) Math.min(limitSpeed, route.speed + (acceleration * seconds)) else limitSpeed)
        var remaining : Double = route.speed * seconds

        {
            scala.util.boundary { (break_N104973 : scala.util.boundary.Label[Unit]) ?=>
                while ((route.next < route.points.size()) && (remaining > 0)) {
                    val point : Array[Int] = route.points.get(route.next)
                    val dx : Double = point(0) - route.x
                    val dy : Double = point(1) - route.y
                    val distance : Double = Math.hypot(dx, dy)
                    if (distance > 0) {
                        route.heading = Math.toDegrees(Math.atan2(dy, dx))
                    }
                    if (rotate && (distance > 0)) {
                        val turn : Double = Math.IEEEremainder((route.heading + offset) - route.angle, 360)
                        val limit : Double = rotationSpeed * seconds
                        route.angle += Math.max(-limit, Math.min(turn, limit))
                        obj.setAngle(Math.round(route.angle).toShort, layer)
                    }
                    if (distance <= remaining) {
                        route.x = point(0)
                        route.y = point(1)
                        remaining -= distance
                        route.next += 1
                    } else {
                        route.x += (dx * remaining) / distance
                        route.y += (dy * remaining) / distance
                        scala.util.boundary.break()(using break_N104973)
                    }
                }
            }
        }
        if (!route.points.isEmpty()) {
            obj.setX(Math.round(route.x).toInt)
            obj.setY(Math.round(route.y).toInt)
            layer.updatePosition()
        }
        if (route.next >= route.points.size()) {
            this.routes.remove(layer)
        }
    }

}

object GDPathMotion {
    /** Optional mesh providers work in grid units and return XYZ triples with both endpoints. */
    trait Navigation {

        def findPath(startX : Float, startY : Float, endX : Float, endY : Float) : Array[Float]

    }

    trait NavigationFactory {

        def bake(cells : String, columns : Int, rows : Int) : Navigation

    }

    /** No mesh provider: the cells are searched here. */
    final class GridNavigation extends Navigation {

        override def findPath(startX : Float, startY : Float, endX : Float, endY : Float) : Array[Float] = {
            return new Array[Float](0)
        }

    }

    final class GridNavigationFactory extends NavigationFactory {

        override def bake(cells : String, columns : Int, rows : Int) : Navigation = {
            return GDPathMotion.GRID
        }

    }

    private val GRID : Navigation = new GridNavigation()

    private var factory : NavigationFactory = new GridNavigationFactory()

    def registerNavigation(factory : NavigationFactory) : Unit = {
        GDPathMotion.factory = factory
    }

    final class Obstacle(param_objects : BasicArrayList, param_cost : Double) {

        var objects : BasicArrayList = scala.compiletime.uninitialized

        var cost : Double = scala.compiletime.uninitialized

        //Constructor
        {
            val objects : BasicArrayList = param_objects
            val cost : Double = param_cost
            this.objects = objects
            this.cost = cost
        }

    }

    final class Node(param_id : Int, param_score : Double) extends Comparable[Node] {

        var id : Int = scala.compiletime.uninitialized

        var score : Double = scala.compiletime.uninitialized

        //Constructor
        {
            val id : Int = param_id
            val score : Double = param_score
            this.id = id
            this.score = score
        }

        override def compareTo(other : Node) : Int = {
            return _root_.java.lang.Double.compare(this.score, other.score)
        }

    }

    final class Route(param_anyType : GDObject, param_x : Int, param_y : Int) {

        val points : ArrayList[Array[Int]] = new ArrayList()

        var x : Double = scala.compiletime.uninitialized

        var y : Double = scala.compiletime.uninitialized

        var speed : Double = scala.compiletime.uninitialized

        var angle : Double = scala.compiletime.uninitialized

        var heading : Double = scala.compiletime.uninitialized

        var targetX : Int = scala.compiletime.uninitialized

        var targetY : Int = scala.compiletime.uninitialized

        var next : Int = scala.compiletime.uninitialized

        var pending : Boolean = true

        var failedRefresh : Boolean = scala.compiletime.uninitialized

        //Constructor
        {
            val anyType : GDObject = param_anyType
            val x : Int = param_x
            val y : Int = param_y
            this.x = anyType.X()
            this.y = anyType.Y()
            this.angle = anyType.Angle()
            this.targetX = x
            this.targetY = y
        }

    }

    val EMPTY : GDPathMotion = new GDPathMotion()

}


