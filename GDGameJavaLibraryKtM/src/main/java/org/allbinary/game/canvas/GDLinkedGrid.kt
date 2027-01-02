
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import org.allbinary.util.BasicArrayList
import org.allbinary.game.layer.GDGameLayer
import java.util.IdentityHashMap

open class GDLinkedGrid : java.lang.Object {
    companion object {
        @JvmField val DISTANCE: String = "__linkTools.weightSum"

        private fun enqueue(open: ArrayList<GDLinkedGrid.Node?>?, node: GDLinkedGrid.Node?) {
            var left: Int = 0
            var right: Int = open!!.size
            while (left < right) {
                val middle: Int = (left + right) / 2
                val current: GDLinkedGrid.Node? = open!!.get(middle)
                if (current!!.cost < node!!.cost || current!!.cost == node!!.cost && current!!.depth < node!!.depth) {
                    right = middle
                } else {
                    left = middle + 1
                }
            }
            open!!.add(left, node)
        }

        fun pathAction(data: GDInstruction?, operation: String?): Boolean {
            data!!.collect(data!!.p(0), data!!.selection)
            val terrain: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
            val destinations: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
            if (operation!!.equals("MoveTo")) {
                data!!.collect(data!!.p(2), terrain)
                data!!.collect(data!!.p(3), destinations)
            }
            var result: Boolean = false
            data!!.selected = 0
            var first = true
            while (true) {
                if (first) {
                    first = false
                } else {
                    data!!.selected++
                }
                if (!(data!!.selected < data!!.selection.size)) {
                    break
                }
                val actor: GDGameLayer? = data!!.selection.get(data!!.selected)
                if (actor!!.isDestroyed()) {
                    continue
                }
                if (operation!!.equals("MoveTo")) {
                    val motion: GDLinkedGrid.Motion = GDLinkedGrid.Motion()
                    if (motion.route(data, actor, terrain, destinations, data!!.text(data!!.p(4)))) {
                        data!!.state!!.linkMotion.put(actor, motion)
                        result = true
                    } else {
                        data!!.state!!.linkMotion.remove(actor)
                    }
                    continue
                }
                val motion_1: GDLinkedGrid.Motion? = data!!.state!!.linkMotion.get(actor)
                if (motion_1 == null) {
                    continue
                }
                if (operation!!.equals("ForgetPath")) {
                    data!!.state!!.linkMotion.remove(actor)
                    result = true
                } else if (operation!!.equals("HasReachedNode") && motion_1!!.atNode || operation!!.equals("HasReachedDestination") && motion_1!!.arrived() || operation!!.equals("IsMoving") && motion_1!!.moving()) {
                    result = true
                }
            }
            return result
        }

        fun reach(data: GDInstruction?, node: Int, weighted: Boolean): Boolean {
            val matches: GDInstanceSelection? = data!!.state!!.picks(node)
            matches!!.reset()
            val candidates: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
            data!!.collectScene(data!!.p(1), candidates)
            for (layer in candidates) {
                matches!!.consider(layer)
            }
            data!!.collect(data!!.p(1), candidates)
            val available: IdentityHashMap<GDGameLayer?, Boolean?> = IdentityHashMap<GDGameLayer?, Boolean?>()
            for (layer_1 in candidates) {
                if (!layer_1!!.isDestroyed()) {
                    available.put(layer_1, java.lang.Boolean.TRUE)
                }
            }
            val targets: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
            data!!.collect(data!!.p(2), targets)
            if (targets.isEmpty() || available.isEmpty()) {
                return false
            }
            val initial: String? = if (weighted) data!!.text(data!!.p(3)) else ""
            val limit: Double = data!!.n(if (weighted) 4 else 3)
            val costClass: String? = data!!.text(data!!.p(if (weighted) 5 else 4))
            val maxDepth: Double = if (weighted) data!!.n(6) else java.lang.Integer.MAX_VALUE.toDouble()
            val skipFirst: Boolean = weighted && ("yes".equals(data!!.p(7), ignoreCase = true) || "true".equals(data!!.p(7), ignoreCase = true))
            val path: String = "linktools_Cost." + costClass
            val open: ArrayList<GDLinkedGrid.Node?> = ArrayList<GDLinkedGrid.Node?>()
            for (target in targets) {
                if (target!!.isDestroyed()) {
                    continue
                }
                val start: Double = if (initial!!.isEmpty()) 0.0 else data!!.numericVariable(target!!.gdObject, initial)
                data!!.variables!!.set(target!!.gdObject, GDLinkedGrid.DISTANCE, start)
                GDLinkedGrid.enqueue(open, GDLinkedGrid.Node(target, start, 0))
            }
            var found: Boolean = false
            while (!open.isEmpty()) {
                val current: GDLinkedGrid.Node? = open.removeAt(open.size - 1)
                if (current!!.depth.toDouble() >= maxDepth) {
                    continue
                }
                val links: BasicArrayList = current!!.layer!!.linkedGDGameLayerList
                var i: Int = 0
                var first = true
                while (true) {
                    if (first) {
                        first = false
                    } else {
                        i++
                    }
                    if (!(i < links.size())) {
                        break
                    }
                    val next: GDGameLayer = links.get(i) as GDGameLayer
                    if (!available.containsKey(next)) {
                        continue
                    }
                    if (!costClass!!.isEmpty() && !data!!.variables!!.has(next.gdObject, path)) {
                        continue
                    }
                    val terrain: Double = if (costClass!!.isEmpty()) 1.0 else data!!.numericVariable(next.gdObject, path)
                    val cost: Double = if (terrain == 0.0 || weighted) terrain else 1.0
                    if (current!!.cost + cost > limit) {
                        continue
                    }
                    val sum: Double = if (skipFirst && current!!.depth == 0) current!!.cost else current!!.cost + cost
                    available.remove(next)
                    matches!!.include(next)
                    found = true
                    data!!.variables!!.set(next.gdObject, GDLinkedGrid.DISTANCE, sum)
                    GDLinkedGrid.enqueue(open, GDLinkedGrid.Node(next, sum, current!!.depth + 1))
                }
            }
            return found
        }

        fun snap(data: GDInstruction?): Boolean {
            val width: Double = data!!.n(2)
            val height: Double = data!!.n(3)
            if (!(width > 0.0 && height > 0.0)) {
                return false
            }
            val offsetX: Double = data!!.n(4)
            val offsetY: Double = data!!.n(5)
            data!!.collect(data!!.p(1), data!!.selection)
            for (layer in data!!.selection) {
                if (layer!!.isDestroyed()) {
                    continue
                }
                val x: Double = (layer!!.gdObject.X().toDouble() - offsetX) / width
                val y: Double = (layer!!.gdObject.Y().toDouble() - offsetY) / height
                var col: Long = Math.round(2.0 * x)
                var row: Long = Math.round(2.0 * y)
                if ((col + row) % 2L != 0L) {
                    val dx: Double = x - col.toDouble() * 0.5
                    val dy: Double = y - row.toDouble() * 0.5
                    if (Math.abs(dx) > Math.abs(dy)) {
                        col += (if (dx > 0.0) 1 else -1).toLong()
                    } else {
                        row += (if (dy > 0.0) 1 else -1).toLong()
                    }
                }
                layer!!.setPosition(Math.round(offsetX + col.toDouble() * 0.5 * width).toInt(), Math.round(offsetY + row.toDouble() * 0.5 * height).toInt(), layer!!.getZP())
                layer!!.updateGDObject(0L)
            }
            return true
        }

        fun linkIsometric(data: GDInstruction?): Boolean {
            val width: Double = data!!.n(3)
            val height: Double = data!!.n(4)
            if (!(width > 0.0 && height > 0.0)) {
                return false
            }
            val diagonal: Boolean = "yes".equals(data!!.p(5), ignoreCase = true) || "true".equals(data!!.p(5), ignoreCase = true)
            val neighbors: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
            data!!.collect(data!!.p(1), data!!.selection)
            data!!.collect(data!!.p(2), neighbors)
            for (source in data!!.selection) {
                if (source!!.isDestroyed()) {
                    continue
                }
                for (neighbor in neighbors) {
                    if (source === neighbor || neighbor!!.isDestroyed()) {
                        continue
                    }
                    val x: Double = Math.abs(source!!.gdObject.X() - neighbor!!.gdObject.X()).toDouble()
                    val y: Double = Math.abs(source!!.gdObject.Y() - neighbor!!.gdObject.Y()).toDouble()
                    if (GDLinkedGrid.inCell(x - width * 0.5, y - height * 0.5, width, height) || diagonal && (GDLinkedGrid.inCell(x - width, y, width, height) || GDLinkedGrid.inCell(x, y - height, width, height))) {
                        GDInstruction.link(source, neighbor)
                    }
                }
            }
            return true
        }

        private fun inCell(x: Double, y: Double, width: Double, height: Double): Boolean {
            return Math.abs(x) / width + Math.abs(y) / height < 0.5
        }

    }

    private constructor() : super() {
    }

    open class Node : java.lang.Object {
        @JvmField var layer: GDGameLayer? = null

        @JvmField var cost: Double = 0.0

        @JvmField var depth: Int = 0

        constructor(layer: GDGameLayer?, cost: Double, depth: Int) : super() {
            this.layer = layer
            this.cost = cost
            this.depth = depth
        }

    }

    open class Motion : java.lang.Object {
        constructor() : super()

        private val path: ArrayList<IntArray?> = ArrayList<IntArray?>()

        private var next: Int = 0

        private var x: Double = 0.0

        private var y: Double = 0.0

        private var speed: Double = 0.0

        @JvmField var atNode: Boolean = false

        open fun moving(): Boolean {
            return this.next < this.path.size
        }

        open fun arrived(): Boolean {
            return this.atNode && !this.moving()
        }

        open fun route(data: GDInstruction?, actor: GDGameLayer?, terrain: ArrayList<GDGameLayer?>?, destinations: ArrayList<GDGameLayer?>?, costClass: String?): Boolean {
            this.path.clear()
            this.next = 0
            this.atNode = false
            this.speed = 0.0
            this.x = actor!!.gdObject.X().toDouble()
            this.y = actor!!.gdObject.Y().toDouble()
            val toward: IdentityHashMap<GDGameLayer?, GDGameLayer?> = IdentityHashMap<GDGameLayer?, GDGameLayer?>()
            val available: IdentityHashMap<GDGameLayer?, Boolean?> = IdentityHashMap<GDGameLayer?, Boolean?>()
            for (cell in terrain!!) {
                if (!cell!!.isDestroyed()) {
                    available.put(cell, java.lang.Boolean.TRUE)
                }
            }
            val open: ArrayList<GDLinkedGrid.Node?> = ArrayList<GDLinkedGrid.Node?>()
            for (destination in destinations!!) {
                if (!destination!!.isDestroyed()) {
                    open.add(GDLinkedGrid.Node(destination, 0.0, 0))
                    available.remove(destination)
                }
            }
            val field: String = "linktools_Cost." + costClass
            while (!open.isEmpty() && !toward.containsKey(actor)) {
                val current: GDLinkedGrid.Node? = open.removeAt(open.size - 1)
                val linked: BasicArrayList = current!!.layer!!.linkedGDGameLayerList
                var i: Int = 0
                var first = true
                while (true) {
                    if (first) {
                        first = false
                    } else {
                        i++
                    }
                    if (!(i < linked.size())) {
                        break
                    }
                    val adjacent: GDGameLayer = linked.get(i) as GDGameLayer
                    if (adjacent === actor) {
                        toward.put(actor, current!!.layer)
                        break
                    }
                    if (available.remove(adjacent) == null) {
                        continue
                    }
                    if (!costClass!!.isEmpty() && !data!!.variables!!.has(adjacent.gdObject, field)) {
                        continue
                    }
                    val weight: Double = if (costClass!!.isEmpty()) 1.0 else data!!.numericVariable(adjacent.gdObject, field)
                    toward.put(adjacent, current!!.layer)
                    GDLinkedGrid.enqueue(open, GDLinkedGrid.Node(adjacent, current!!.cost + weight, current!!.depth + 1))
                }
            }
            var step: GDGameLayer? = actor
            while (toward.containsKey(step)) {
                val destination_1: GDGameLayer? = toward.get(step)
                if (destination_1!!.gdObject.X() != step!!.gdObject.X() || destination_1!!.gdObject.Y() != step!!.gdObject.Y()) {
                    this.path.add(intArrayOf(destination_1!!.gdObject.X(), destination_1!!.gdObject.Y()))
                }
                step = destination_1
            }
            return this.moving()
        }

        open fun step(actor: GDGameLayer?, millis: Long, acceleration: Double, maximum: Double, rotate: Boolean, rotationSpeed: Double, offset: Double) {
            if (!this.moving()) {
                return
            }
            val dt: Double = millis.toDouble() / 1000.0
            this.speed = Math.min(maximum, this.speed + acceleration * dt)
            val target: IntArray? = this.path.get(this.next)
            val dx: Double = target!![0].toDouble() - this.x
            val dy: Double = target!![1].toDouble() - this.y
            val remaining: Double = Math.hypot(dx, dy)
            val travel: Double = this.speed * dt
            this.atNode = remaining <= travel
            if (this.atNode) {
                this.x = target!![0].toDouble()
                this.y = target!![1].toDouble()
                this.next++
                if (!this.moving()) {
                    this.speed = 0.0
                }
            } else {
                this.x += dx * travel / remaining
                this.y += dy * travel / remaining
            }
            if (rotate) {
                val heading: Double = Math.toDegrees(Math.atan2(dy, dx)) + offset
                val angle: Double = actor!!.gdObject.Angle().toDouble()
                val turn: Double = Math.IEEEremainder(heading - angle, 360.0)
                val maxTurn: Double = rotationSpeed * dt
                actor!!.gdObject.setAngle(Math.round(angle + Math.max(-maxTurn, Math.min(maxTurn, turn))).toShort(), actor)
            }
            actor!!.setPosition(Math.round(this.x).toInt(), Math.round(this.y).toInt(), actor!!.getZP())
            actor!!.updateGDObject(0L)
        }

    }

}


