
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import org.allbinary.util.BasicArrayList
import java.util.Collections
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layout.GDObject
import javax.microedition.lcdui.Graphics
import java.util.PriorityQueue
import java.util.WeakHashMap

open class GDPathMotion : java.lang.Object {
    companion object {
        private val GRID: GDPathMotion.Navigation = GDPathMotion.GridNavigation()

        private var factory: GDPathMotion.NavigationFactory? = GDPathMotion.GridNavigationFactory()

        fun registerNavigation(factory: GDPathMotion.NavigationFactory?) {
            GDPathMotion.factory = factory
        }

        @JvmField val EMPTY: GDPathMotion = GDPathMotion()

    }

    constructor() : super()

    interface Navigation {
        fun findPath(startX: Float, startY: Float, endX: Float, endY: Float): FloatArray?

    }

    interface NavigationFactory {
        fun bake(cells: String?, columns: Int, rows: Int): GDPathMotion.Navigation?

    }

    open class GridNavigation : java.lang.Object, GDPathMotion.Navigation {
        constructor() : super()

        public override fun findPath(startX: Float, startY: Float, endX: Float, endY: Float): FloatArray? {
            return FloatArray(0)
        }

    }

    open class GridNavigationFactory : java.lang.Object, GDPathMotion.NavigationFactory {
        constructor() : super()

        public override fun bake(cells: String?, columns: Int, rows: Int): GDPathMotion.Navigation? {
            return GDPathMotion.GRID
        }

    }

    private var provider: GDPathMotion.Navigation? = GDPathMotion.GRID

    open class Obstacle : java.lang.Object {
        @JvmField var objects: BasicArrayList? = null

        @JvmField var cost: Double = 0.0

        constructor(objects: BasicArrayList?, cost: Double) : super() {
            this.objects = objects
            this.cost = cost
        }

    }

    open class Node : java.lang.Object, Comparable<GDPathMotion.Node?> {
        @JvmField var id: Int = 0

        @JvmField var score: Double = 0.0

        constructor(id: Int, score: Double) : super() {
            this.id = id
            this.score = score
        }

        public override fun compareTo(other: GDPathMotion.Node?): Int {
            return java.lang.Double.compare(this.score, other!!.score)
        }

    }

    open class Route : java.lang.Object {
        @JvmField val points: ArrayList<IntArray?> = ArrayList<IntArray?>()

        @JvmField var x: Double = 0.0

        @JvmField var y: Double = 0.0

        @JvmField var speed: Double = 0.0

        @JvmField var angle: Double = 0.0

        @JvmField var heading: Double = 0.0

        @JvmField var targetX: Int = 0

        @JvmField var targetY: Int = 0

        @JvmField var next: Int = 0

        @JvmField var pending: Boolean = true

        @JvmField var failedRefresh: Boolean = false

        constructor(anyType: GDObject?, x: Int, y: Int) : super() {
            this.x = anyType!!.X().toDouble()
            this.y = anyType!!.Y().toDouble()
            this.angle = anyType!!.Angle().toDouble()
            this.targetX = x
            this.targetY = y
        }

    }

    open fun movingAround(layer: GDGameLayer?, angle: Double, tolerance: Double): Boolean {
        val route: GDPathMotion.Route? = this.routes.get(layer)
        return route != null && route!!.speed > 0.0 && Math.abs(Math.IEEEremainder(route!!.heading - angle, 360.0)) <= tolerance
    }

    open fun speed(layer: GDGameLayer?): Double {
        val route: GDPathMotion.Route? = this.routes.get(layer)
        return if (route == null) 0.0 else route!!.speed
    }

    open fun found(layer: GDGameLayer?): Boolean {
        val route: GDPathMotion.Route? = this.routes.get(layer)
        return route != null && !route!!.pending && !route!!.failedRefresh && !route!!.points.isEmpty()
    }

    open fun paint(layer: GDGameLayer?, graphics: Graphics?, x: Int, y: Int) {
        val route: GDPathMotion.Route? = this.routes.get(layer)
        if (route == null || route!!.pending) {
            return
        }
        val previous: Int = graphics!!.getColor()
        graphics!!.setColor(4868682)
        var startX: Int = x + layer!!.gdObject.width / 2
        var startY: Int = y + layer!!.gdObject.height / 2
        var index: Int = route!!.next
        while (index < route!!.points.size) {
            val node: IntArray? = route!!.points.get(index)
            val nextX: Int = x + node!![0] - layer!!.gdObject.X() + layer!!.gdObject.width / 2
            val nextY: Int = y + node!![1] - layer!!.gdObject.Y() + layer!!.gdObject.height / 2
            graphics!!.drawLine(startX, startY, nextX, nextY)
            graphics!!.drawLine(startX, startY + 1, nextX, nextY + 1)
            startX = nextX
            startY = nextY
            index++
        }
        graphics!!.setColor(previous)
    }

    private val obstacles: ArrayList<GDPathMotion.Obstacle?> = ArrayList<GDPathMotion.Obstacle?>()

    private val speedLimits: WeakHashMap<GDGameLayer?, Double?> = WeakHashMap<GDGameLayer?, Double?>()

    open fun limit(layer: GDGameLayer?): Double {
        return this.speedLimits.getOrDefault(layer, 0.0)!!
    }

    open fun setSpeedLimit(layer: GDGameLayer?, limit: Double) {
        this.speedLimits.put(layer, Math.max(0.0, limit))
    }

    private val grids: WeakHashMap<GDGameLayer?, IntArray?> = WeakHashMap<GDGameLayer?, IntArray?>()

    private val routes: WeakHashMap<GDGameLayer?, GDPathMotion.Route?> = WeakHashMap<GDGameLayer?, GDPathMotion.Route?>()

    private var navigationCells: String? = ""

    private var originX: Int = 0

    private var originY: Int = 0

    private var columns: Int = 0

    private var rows: Int = 0

    private var cellWidth: Int = 0

    private var cellHeight: Int = 0

    private var navigationObstacles: String? = ""

    open fun containsObstacle(obstacle: GDGameLayer?): Boolean {
        return !this.navigationCells!!.isEmpty() && this.navigationObstacles!!.contains("|" + obstacle!!.gdObject.name + "|")
    }

    open fun traversable(x: Int, y: Int): Boolean {
        return this.cost(x, y, 0, 0) > 0.0
    }

    open fun setNavigation(cells: String?, x: Int, y: Int, width: Int, height: Int, cellWidth: Int, cellHeight: Int, obstacles: String?) {
        if (this.columns == width && this.rows == height && this.originX == x && this.originY == y && this.cellWidth == cellWidth && this.cellHeight == cellHeight && this.navigationCells!!.equals(cells) && this.navigationObstacles!!.equals(obstacles)) {
            return
        }
        if (cells!!.length != width * height || cellWidth < 1 || cellHeight < 1) {
            throw IllegalArgumentException("Invalid scene navigation dimensions")
        }
        this.provider = GDPathMotion.factory!!.bake(cells, width, height)
        this.navigationCells = cells
        this.navigationObstacles = obstacles
        this.originX = x
        this.originY = y
        this.columns = width
        this.rows = height
        this.cellWidth = cellWidth
        this.cellHeight = cellHeight
    }

    open fun distanceSquared(layer: GDGameLayer?): Int {
        val route: GDPathMotion.Route? = this.routes.get(layer)
        if (route == null) {
            return 0
        }
        val dx: Double = (layer!!.gdObject.X() - route!!.targetX).toDouble()
        val dy: Double = (layer!!.gdObject.Y() - route!!.targetY).toDouble()
        return (dx * dx + dy * dy).toInt()
    }

    open fun moving(layer: GDGameLayer?): Boolean {
        return this.found(layer) && this.speed(layer) > 0.0
    }

    open fun reached(layer: GDGameLayer?): Boolean {
        return !this.routes.containsKey(layer)
    }

    open fun stepNavigation(layer: GDGameLayer?, state: GDInstructionState?, behavior: String?, elapsed: Long, speed: Double, acceleration: Double, rotate: Boolean, rotation: Double, offset: Double, prefix: String?, directions: Int, directionOffset: Double) {
        if (!state!!.enabled(layer, behavior)) {
            this.routes.remove(layer)
            return
        }
        val width: Int = Math.max(1, this.cellWidth)
        val height: Int = Math.max(1, this.cellHeight)
        this.step(layer, elapsed, width, height, true, speed, acceleration, rotate, rotation, offset, 0, this.originX, this.originY)
        if (!this.moving(layer) || directions <= 0 || prefix!!.isEmpty()) {
            return
        }
        val route: GDPathMotion.Route? = this.routes.get(layer)
        val angle: Double = route!!.heading - directionOffset
        val direction: Int = Math.floorMod(Math.round(angle * directions.toDouble() / 360.0).toInt(), directions)
        val animation: String = layer!!.gdObject.getAnimation(prefix + direction)
        if (layer!!.gdObject.setAnimation(animation)) {
            layer!!.resetAnimation()
        }
    }

    open fun clear() {
        this.provider = GDPathMotion.GRID
        this.navigationCells = ""
        this.obstacles.clear()
        this.speedLimits.clear()
        this.grids.clear()
        this.routes.clear()
    }

    open fun beginFrame() {
        this.obstacles.clear()
    }

    open fun obstacles(objects: BasicArrayList?, blocked: Boolean, cost: Double) {
        this.obstacles.add(GDPathMotion.Obstacle(objects, if (blocked) -1.0 else Math.max(1.0, cost)))
    }

    open fun destination(layer: GDGameLayer?, x: Int, y: Int) {
        val previous: GDPathMotion.Route? = this.routes.get(layer)
        if (previous != null && previous!!.targetX == x && previous!!.targetY == y) {
            previous!!.failedRefresh = false
            return
        }
        val route: GDPathMotion.Route = GDPathMotion.Route(layer!!.gdObject, x, y)
        if (previous != null && Math.round(previous!!.x) == layer!!.gdObject.X().toLong() && Math.round(previous!!.y) == layer!!.gdObject.Y().toLong()) {
            route.x = previous!!.x
            route.y = previous!!.y
            route.speed = previous!!.speed
            route.angle = previous!!.angle
            route.heading = previous!!.heading
        }
        this.routes.put(layer, route)
        val grid: IntArray? = this.grids.get(layer)
        if (grid != null) {
            this.plan(route, layer, grid!![0], grid!![1], grid!![2] != 0, grid!![3], grid!![4], grid!![5])
            if (route.points.isEmpty() && previous != null && previous!!.next < previous!!.points.size && Math.round(previous!!.x) == layer!!.gdObject.X().toLong() && Math.round(previous!!.y) == layer!!.gdObject.Y().toLong()) {
                previous!!.failedRefresh = true
                this.routes.put(layer, previous)
            }
        }
    }

    private fun cellCost(costs: DoubleArray?, index: Int, x: Int, y: Int, borderX: Int, borderY: Int): Double {
        if (costs!![index] == 0.0) {
            costs!![index] = this.cost(x, y, borderX, borderY)
        }
        return costs!![index]
    }

    private fun cost(x: Int, y: Int, borderX: Int, borderY: Int): Double {
        if (!this.navigationCells!!.isEmpty()) {
            val col: Int = Math.floorDiv(x - this.originX, this.cellWidth)
            val row: Int = Math.floorDiv(y - this.originY, this.cellHeight)
            if (col < 0 || row < 0 || col >= this.columns || row >= this.rows) {
                return -1.0
            }
            return (if (this.navigationCells!![row * this.columns + col].code == 49) -1 else 1).toDouble()
        }
        var rate: Double = 1.0
        for (set in this.obstacles) {
            var i: Int = 0
            var first = true
            while (true) {
                if (first) {
                    first = false
                } else {
                    i++
                }
                if (!(i < set!!.objects!!.size())) {
                    break
                }
                val obstacle: GDGameLayer = set!!.objects!!.get(i) as GDGameLayer
                if (obstacle.isDestroyed()) {
                    continue
                }
                val obj: GDObject = obstacle.gdObject
                if (x >= obj.X() - borderX && x < obj.X() + obj.width + borderX && y >= obj.Y() - borderY && y < obj.Y() + obj.height + borderY) {
                    if (set!!.cost < 0.0) {
                        return -1.0
                    }
                    rate = Math.max(rate, set!!.cost)
                }
            }
        }
        return rate
    }

    private fun plan(route: GDPathMotion.Route?, layer: GDGameLayer?, width: Int, height: Int, diagonal: Boolean, border: Int, offsetX: Int, offsetY: Int) {
        route!!.pending = false
        val obj: GDObject = layer!!.gdObject
        if (this.provider !== GDPathMotion.GRID) {
            this.findRoute(obj.X(), obj.Y(), route!!.targetX, route!!.targetY, route!!.points)
            return
        }
        val halfWidth: Int = if (layer!!.hasPathOrigin() || !this.navigationCells!!.isEmpty()) 0 else obj.width / 2
        val halfHeight: Int = if (layer!!.hasPathOrigin() || !this.navigationCells!!.isEmpty()) 0 else obj.height / 2
        val borderX: Int = halfWidth + border
        val borderY: Int = halfHeight + border
        val sx: Int = Math.floorDiv(obj.X() + halfWidth - offsetX, width)
        val sy: Int = Math.floorDiv(obj.Y() + halfHeight - offsetY, height)
        val tx: Int = Math.floorDiv(route!!.targetX + halfWidth - offsetX, width)
        val ty: Int = Math.floorDiv(route!!.targetY + halfHeight - offsetY, height)
        if ((sx != tx || sy != ty) && this.cost(offsetX + tx * width + width / 2, offsetY + ty * height + height / 2, borderX, borderY) < 0.0) {
            return
        }
        val left: Int = Math.min(sx, tx) - 32
        val top: Int = Math.min(sy, ty) - 32
        val cols: Int = Math.abs(tx - sx) + 65
        val rows: Int = Math.abs(ty - sy) + 65
        if (cols < 1 || rows < 1 || cols.toLong() * rows.toLong() > 1000000L) {
            return
        }
        val size: Int = cols * rows
        val start: Int = (sy - top) * cols + sx - left
        val end: Int = (ty - top) * cols + tx - left
        val distances: DoubleArray = DoubleArray(size)
        val costs: DoubleArray = DoubleArray(size)
        val parent: IntArray = IntArray(size)
        val visited: BooleanArray = BooleanArray(size)
        val queue: PriorityQueue<GDPathMotion.Node?> = PriorityQueue<GDPathMotion.Node?>()
        queue.add(GDPathMotion.Node(start, 0.0))
        while (!queue.isEmpty()) {
            val id: Int = queue.remove()!!.id
            if (visited[id]) {
                continue
            }
            visited[id] = true
            if (id == end) {
                break
            }
            val x: Int = id % cols
            val y: Int = id / cols
            var dy: Int = -1
            while (dy <= 1) {
                var dx: Int = -1
                var first = true
                while (true) {
                    if (first) {
                        first = false
                    } else {
                        dx++
                    }
                    if (!(dx <= 1)) {
                        break
                    }
                    if (!diagonal && dx * dy != 0 || x + dx < 0 || x + dx >= cols || y + dy < 0 || y + dy >= rows) {
                        continue
                    }
                    val next: Int = id + dx + dy * cols
                    if (visited[next]) {
                        continue
                    }
                    val px: Int = offsetX + (x + dx + left) * width + width / 2
                    val py: Int = offsetY + (y + dy + top) * height + height / 2
                    val cost: Double = this.cellCost(costs, next, px, py, borderX, borderY)
                    if (cost < 0.0 || dx * dy != 0 && (this.cellCost(costs, next - dx, px - dx * width, py, borderX, borderY) < 0.0 || this.cellCost(costs, next - dy * cols, px, py - dy * height, borderX, borderY) < 0.0)) {
                        continue
                    }
                    val d: Double = distances[id] + Math.hypot((dx * width).toDouble(), (dy * height).toDouble()) * cost
                    if (distances[next] != 0.0 && distances[next] <= d) {
                        continue
                    }
                    distances[next] = d
                    parent[next] = id
                    queue.add(GDPathMotion.Node(next, d + Math.hypot(((tx - x - dx - left) * width).toDouble(), ((ty - y - dy - top) * height).toDouble())))
                }
                dy++
            }
        }
        if (!visited[end]) {
            return
        }
        route!!.points.add(intArrayOf(route!!.targetX, route!!.targetY))
        if (end != start) {
            var v: Int = parent[end]
            while (v != start) {
                route!!.points.add(intArrayOf(offsetX + (v % cols + left) * width + width / 2 - halfWidth, offsetY + (v / cols + top) * height + height / 2 - halfHeight))
                v = parent[v]
            }
        }
        Collections.reverse(route!!.points)
    }

    open fun findRoute(x: Int, y: Int, tx: Int, ty: Int, points: ArrayList<IntArray?>?) {
        if (!this.traversable(x, y) || !this.traversable(tx, ty)) {
            return
        }
        val path: FloatArray? = this.provider!!.findPath(Math.floorDiv(x - this.originX, this.cellWidth).toFloat() + 0.5f, Math.floorDiv(y - this.originY, this.cellHeight).toFloat() + 0.5f, Math.floorDiv(tx - this.originX, this.cellWidth).toFloat() + 0.5f, Math.floorDiv(ty - this.originY, this.cellHeight).toFloat() + 0.5f)
        if (path!!.size == 0) {
            return
        }
        var i: Int = 3
        while (i < path!!.size - 3) {
            points!!.add(intArrayOf(this.originX + Math.round(path!![i] * this.cellWidth.toFloat()), this.originY + Math.round(path!![i + 1] * this.cellHeight.toFloat())))
            i += 3
        }
        points!!.add(intArrayOf(tx, ty))
    }

    open fun step(layer: GDGameLayer?, milliseconds: Long, cellWidth: Int, cellHeight: Int, diagonal: Boolean, speed: Double, acceleration: Double, rotate: Boolean, rotationSpeed: Double, offset: Double, border: Int, offsetX: Int, offsetY: Int) {
        val route: GDPathMotion.Route? = this.routes.get(layer)
        if (!this.grids.containsKey(layer)) {
            this.grids.put(layer, intArrayOf(Math.max(1, cellWidth), Math.max(1, cellHeight), if (diagonal) 1 else 0, border, offsetX, offsetY))
        }
        if (route == null || milliseconds <= 0L) {
            return
        }
        val obj: GDObject = layer!!.gdObject
        if (route!!.pending) {
            this.plan(route, layer, Math.max(1, cellWidth), Math.max(1, cellHeight), diagonal, border, offsetX, offsetY)
        }
        val seconds: Double = milliseconds.toDouble() * 0.001
        val limitSpeed: Double = this.speedLimits.getOrDefault(layer, speed)!!
        route!!.speed = if (acceleration > 0.0) Math.min(limitSpeed, route!!.speed + acceleration * seconds) else limitSpeed
        var remaining: Double = route!!.speed * seconds
        while (route!!.next < route!!.points.size && remaining > 0.0) {
            val point: IntArray? = route!!.points.get(route!!.next)
            val dx: Double = point!![0].toDouble() - route!!.x
            val dy: Double = point!![1].toDouble() - route!!.y
            val distance: Double = Math.hypot(dx, dy)
            if (distance > 0.0) {
                route!!.heading = Math.toDegrees(Math.atan2(dy, dx))
            }
            if (rotate && distance > 0.0) {
                val turn: Double = Math.IEEEremainder(route!!.heading + offset - route!!.angle, 360.0)
                val limit: Double = rotationSpeed * seconds
                route!!.angle += Math.max(-limit, Math.min(turn, limit))
                obj.setAngle(Math.round(route!!.angle).toShort(), layer)
            }
            if (distance <= remaining) {
                route!!.x = point!![0].toDouble()
                route!!.y = point!![1].toDouble()
                remaining -= distance
                route!!.next++
            } else {
                route!!.x += dx * remaining / distance
                route!!.y += dy * remaining / distance
                break
            }
        }
        if (!route!!.points.isEmpty()) {
            obj.setX(Math.round(route!!.x).toInt())
            obj.setY(Math.round(route!!.y).toInt())
            layer!!.updatePosition()
        }
        if (route!!.next >= route!!.points.size) {
            this.routes.remove(layer)
        }
    }

}


