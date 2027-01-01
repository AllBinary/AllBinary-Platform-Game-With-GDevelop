/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.ArrayList
import _root_.java.util.IdentityHashMap
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.util.BasicArrayList

/** LinkTools searches expand from the targets through the caller's eligible objects. */
final class GDLinkedGrid private() {
    import _root_.org.allbinary.game.canvas.GDLinkedGrid.{DISTANCE as _, *}
    def DISTANCE : String = _root_.org.allbinary.game.canvas.GDLinkedGrid.DISTANCE

}

object GDLinkedGrid {
    val DISTANCE : String = "__linkTools.weightSum"

    final class Node(param_layer : GDGameLayer, param_cost : Double, param_depth : Int) {

        var layer : GDGameLayer = scala.compiletime.uninitialized

        var cost : Double = scala.compiletime.uninitialized

        var depth : Int = scala.compiletime.uninitialized

        //Constructor
        {
            val layer : GDGameLayer = param_layer
            val cost : Double = param_cost
            val depth : Int = param_depth
            this.layer = layer
            this.cost = cost
            this.depth = depth
        }

    }

    private def enqueue(open : ArrayList[Node], node : Node) : Unit = {
        var left : Int = 0
        var right : Int = open.size()

        {
            while (left < right) {
                val middle : Int = (left + right) / 2
                val current : Node = open.get(middle)
                if ((current.cost < node.cost) || ((current.cost == node.cost) && (current.depth < node.depth))) {
                    right = middle
                } else {
                    left = middle + 1
                }
            }
        }
        open.add(left, node)
    }

    /** Follow the best route from the actor to a destination. Store coordinates rather      * than sprite references since the selection markers are deleted after MoveTo. */
    final class Motion {

        private[GDLinkedGrid] val path : ArrayList[Array[Int]] = new ArrayList()

        private[GDLinkedGrid] var next : Int = scala.compiletime.uninitialized

        private[GDLinkedGrid] var x : Double = scala.compiletime.uninitialized

        private[GDLinkedGrid] var y : Double = scala.compiletime.uninitialized

        private[GDLinkedGrid] var speed : Double = scala.compiletime.uninitialized

        var atNode : Boolean = scala.compiletime.uninitialized

        def moving() : Boolean = {
            return this.next < this.path.size()
        }

        def arrived() : Boolean = {
            return this.atNode && !this.moving()
        }

        def route(data : GDInstruction, actor : GDGameLayer, terrain : ArrayList[GDGameLayer], destinations : ArrayList[GDGameLayer], costClass : String) : Boolean = {
            this.path.clear()
            this.next = 0
            this.atNode = false
            this.speed = 0
            this.x = actor.gdObject.X()
            this.y = actor.gdObject.Y()
            val toward : IdentityHashMap[GDGameLayer, GDGameLayer] = new IdentityHashMap()
            val available : IdentityHashMap[GDGameLayer, _root_.java.lang.Boolean] = new IdentityHashMap()

            {
                val iterator_N86636 = terrain.iterator()
                while (iterator_N86636.hasNext()) {
                    val cell : GDGameLayer = iterator_N86636.next().asInstanceOf[GDGameLayer]
                    if (!cell.isDestroyed()) {
                        available.put(cell, _root_.java.lang.Boolean.TRUE)
                    }
                }
            }
            val open : ArrayList[Node] = new ArrayList()

            {
                val iterator_N86823 = destinations.iterator()
                while (iterator_N86823.hasNext()) {
                    val destination : GDGameLayer = iterator_N86823.next().asInstanceOf[GDGameLayer]
                    if (!destination.isDestroyed()) {
                        open.add(new Node(destination, 0, 0))
                        available.remove(destination)
                    }
                }
            }
            val field : String = "linktools_Cost." + costClass

            {
                while (!open.isEmpty() && !toward.containsKey(actor)) {
                    val current : Node = open.remove(open.size() - 1)
                    val linked : BasicArrayList = current.layer.linkedGDGameLayerList

                    {
                        var i : Int = 0
                        scala.util.boundary { (break_N87184 : scala.util.boundary.Label[Unit]) ?=>
                            while (i < linked.size()) {
                                scala.util.boundary { (continue_N87184 : scala.util.boundary.Label[Unit]) ?=>
                                    val adjacent : GDGameLayer = linked.get(i).asInstanceOf[GDGameLayer]
                                    if (adjacent eq actor) {
                                        toward.put(actor, current.layer)
                                        scala.util.boundary.break()(using break_N87184)
                                    }
                                    if (available.remove(adjacent) == null) {
                                        scala.util.boundary.break()(using continue_N87184)
                                    }
                                    if (!costClass.isEmpty() && !data.variables.has(adjacent.gdObject, field)) {
                                        scala.util.boundary.break()(using continue_N87184)
                                    }
                                    val weight : Double = (if (costClass.isEmpty()) 1 else data.numericVariable(adjacent.gdObject, field))
                                    toward.put(adjacent, current.layer)
                                    GDLinkedGrid.enqueue(open, new Node(adjacent, current.cost + weight, current.depth + 1))
                                }
                                i += 1
                            }
                        }
                    }
                }
            }
            var step : GDGameLayer = actor

            {
                while (toward.containsKey(step)) {
                    val destination : GDGameLayer = toward.get(step)
                    if ((destination.gdObject.X() != step.gdObject.X()) || (destination.gdObject.Y() != step.gdObject.Y())) {
                        this.path.add(Array[Int](destination.gdObject.X(), destination.gdObject.Y()))
                    }
                    step = destination
                }
            }
            return this.moving()
        }

        def step(actor : GDGameLayer, millis : Long, acceleration : Double, maximum : Double, rotate : Boolean, rotationSpeed : Double, offset : Double) : Unit = {
            if (!this.moving()) {
                return
            }
            val dt : Double = millis / 1000.0
            this.speed = Math.min(maximum, this.speed + (acceleration * dt))
            val target : Array[Int] = this.path.get(this.next)
            val dx : Double = target(0) - this.x
            val dy : Double = target(1) - this.y
            val remaining : Double = Math.hypot(dx, dy)
            val travel : Double = this.speed * dt
            this.atNode = remaining <= travel
            if (this.atNode) {
                this.x = target(0)
                this.y = target(1)
                this.next += 1
                if (!this.moving()) {
                    this.speed = 0
                }
            } else {
                this.x += (dx * travel) / remaining
                this.y += (dy * travel) / remaining
            }
            if (rotate) {
                val heading : Double = Math.toDegrees(Math.atan2(dy, dx)) + offset
                val angle : Double = actor.gdObject.Angle()
                val turn : Double = Math.IEEEremainder(heading - angle, 360)
                val maxTurn : Double = rotationSpeed * dt
                actor.gdObject.setAngle(Math.round(angle + Math.max(-maxTurn, Math.min(maxTurn, turn))).toShort, actor)
            }
            actor.setPosition(Math.round(this.x).toInt, Math.round(this.y).toInt, actor.getZP())
            actor.updateGDObject(0)
        }

    }

    def pathAction(data : GDInstruction, operation : String) : Boolean = {
        data.collect(data.p(0), data.selection)
        val terrain : ArrayList[GDGameLayer] = new ArrayList()
        val destinations : ArrayList[GDGameLayer] = new ArrayList()
        if (operation.equals("MoveTo")) {
            data.collect(data.p(2), terrain)
            data.collect(data.p(3), destinations)
        }
        var result : Boolean = false

        {
            data.selected = 0
            while (data.selected < data.selection.size()) {
                scala.util.boundary { (continue_N90359 : scala.util.boundary.Label[Unit]) ?=>
                    val actor : GDGameLayer = data.selection.get(data.selected)
                    if (actor.isDestroyed()) {
                        scala.util.boundary.break()(using continue_N90359)
                    }
                    if (operation.equals("MoveTo")) {
                        val motion : Motion = new Motion()
                        if (motion.route(data, actor, terrain, destinations, data.text(data.p(4)))) {
                            data.state.linkMotion.put(actor, motion)
                            result = true
                        } else {
                            data.state.linkMotion.remove(actor)
                        }
                        scala.util.boundary.break()(using continue_N90359)
                    }
                    val motion : Motion = data.state.linkMotion.get(actor)
                    if (motion == null) {
                        scala.util.boundary.break()(using continue_N90359)
                    }
                    if (operation.equals("ForgetPath")) {
                        data.state.linkMotion.remove(actor)
                        result = true
                    } else if (((operation.equals("HasReachedNode") && motion.atNode) || (operation.equals("HasReachedDestination") && motion.arrived())) || (operation.equals("IsMoving") && motion.moving())) {
                        result = true
                    }
                }
                data.selected += 1
            }
        }
        return result
    }

    def reach(data : GDInstruction, node : Int, weighted : Boolean) : Boolean = {
        val matches : GDInstanceSelection = data.state.picks(node)
        matches.reset()
        val candidates : ArrayList[GDGameLayer] = new ArrayList()
        data.collectScene(data.p(1), candidates)

        {
            val iterator_N91576 = candidates.iterator()
            while (iterator_N91576.hasNext()) {
                val layer : GDGameLayer = iterator_N91576.next().asInstanceOf[GDGameLayer]
                matches.consider(layer)
            }
        }
        data.collect(data.p(1), candidates)
        val available : IdentityHashMap[GDGameLayer, _root_.java.lang.Boolean] = new IdentityHashMap()

        {
            val iterator_N91777 = candidates.iterator()
            while (iterator_N91777.hasNext()) {
                val layer : GDGameLayer = iterator_N91777.next().asInstanceOf[GDGameLayer]
                if (!layer.isDestroyed()) {
                    available.put(layer, _root_.java.lang.Boolean.TRUE)
                }
            }
        }
        val targets : ArrayList[GDGameLayer] = new ArrayList()
        data.collect(data.p(2), targets)
        if (targets.isEmpty() || available.isEmpty()) {
            return false
        }
        val initial : String = (if (weighted) data.text(data.p(3)) else "")
        val limit : Double = data.n((if (weighted) 4 else 3))
        val costClass : String = data.text(data.p((if (weighted) 5 else 4)))
        val maxDepth : Double = (if (weighted) data.n(6) else Integer.MAX_VALUE.toDouble)
        val skipFirst : Boolean = weighted && ("yes".equalsIgnoreCase(data.p(7)) || "true".equalsIgnoreCase(data.p(7)))
        val path : String = "linktools_Cost." + costClass
        val open : ArrayList[Node] = new ArrayList()

        {
            val iterator_N92646 = targets.iterator()
            while (iterator_N92646.hasNext()) {
                val target : GDGameLayer = iterator_N92646.next().asInstanceOf[GDGameLayer]
                scala.util.boundary { (continue_N92646 : scala.util.boundary.Label[Unit]) ?=>
                    if (target.isDestroyed()) {
                        scala.util.boundary.break()(using continue_N92646)
                    }
                    val start : Double = (if (initial.isEmpty()) 0 else data.numericVariable(target.gdObject, initial))
                    data.variables.set(target.gdObject, GDLinkedGrid.DISTANCE, _root_.java.lang.Double.valueOf(start))
                    GDLinkedGrid.enqueue(open, new Node(target, start, 0))
                }
            }
        }
        var found : Boolean = false

        {
            while (!open.isEmpty()) {
                scala.util.boundary { (continue_N92986 : scala.util.boundary.Label[Unit]) ?=>
                    val current : Node = open.remove(open.size() - 1)
                    if (current.depth >= maxDepth) {
                        scala.util.boundary.break()(using continue_N92986)
                    }
                    val links : BasicArrayList = current.layer.linkedGDGameLayerList

                    {
                        var i : Int = 0
                        while (i < links.size()) {
                            scala.util.boundary { (continue_N93173 : scala.util.boundary.Label[Unit]) ?=>
                                val next : GDGameLayer = links.get(i).asInstanceOf[GDGameLayer]
                                if (!available.containsKey(next)) {
                                    scala.util.boundary.break()(using continue_N93173)
                                }
                                if (!costClass.isEmpty() && !data.variables.has(next.gdObject, path)) {
                                    scala.util.boundary.break()(using continue_N93173)
                                }
                                val terrain : Double = (if (costClass.isEmpty()) 1 else data.numericVariable(next.gdObject, path))
                                val cost : Double = (if ((terrain == 0) || weighted) terrain else 1)
                                // The extension checks affordability before waiving the starting cell's cost.
                                if ((current.cost + cost) > limit) {
                                    scala.util.boundary.break()(using continue_N93173)
                                }
                                val sum : Double = (if (skipFirst && (current.depth == 0)) current.cost else current.cost + cost)
                                available.remove(next)
                                matches.include(next)
                                found = true
                                data.variables.set(next.gdObject, GDLinkedGrid.DISTANCE, _root_.java.lang.Double.valueOf(sum))
                                GDLinkedGrid.enqueue(open, new Node(next, sum, current.depth + 1))
                            }
                            i += 1
                        }
                    }
                }
            }
        }
        return found
    }

    def snap(data : GDInstruction) : Boolean = {
        val width : Double = data.n(2)
        val height : Double = data.n(3)
        if (!((width > 0) && (height > 0))) {
            return false
        }
        val offsetX : Double = data.n(4)
        val offsetY : Double = data.n(5)
        data.collect(data.p(1), data.selection)

        {
            val iterator_N94542 = data.selection.iterator()
            while (iterator_N94542.hasNext()) {
                val layer : GDGameLayer = iterator_N94542.next().asInstanceOf[GDGameLayer]
                scala.util.boundary { (continue_N94542 : scala.util.boundary.Label[Unit]) ?=>
                    if (layer.isDestroyed()) {
                        scala.util.boundary.break()(using continue_N94542)
                    }
                    val x : Double = (layer.gdObject.X() - offsetX) / width
                    val y : Double = (layer.gdObject.Y() - offsetY) / height
                    var col : Long = Math.round(2 * x)
                    var row : Long = Math.round(2 * y)
                    if (((col + row) % 2) != 0) {
                        val dx : Double = x - (col * 0.5)
                        val dy : Double = y - (row * 0.5)
                        if (Math.abs(dx) > Math.abs(dy)) {
                            col += (if (dx > 0) 1 else -1)
                        } else {
                            row += (if (dy > 0) 1 else -1)
                        }
                    }
                    layer.setPosition(Math.round(offsetX + ((col * 0.5) * width)).toInt, Math.round(offsetY + ((row * 0.5) * height)).toInt, layer.getZP())
                    layer.updateGDObject(0)
                }
            }
        }
        return true
    }

    def linkIsometric(data : GDInstruction) : Boolean = {
        val width : Double = data.n(3)
        val height : Double = data.n(4)
        if (!((width > 0) && (height > 0))) {
            return false
        }
        val diagonal : Boolean = "yes".equalsIgnoreCase(data.p(5)) || "true".equalsIgnoreCase(data.p(5))
        val neighbors : ArrayList[GDGameLayer] = new ArrayList()
        data.collect(data.p(1), data.selection)
        data.collect(data.p(2), neighbors)
        // Diamond cells have their origin at the center. Half-pixel rows may round either way.

        {
            val iterator_N96005 = data.selection.iterator()
            while (iterator_N96005.hasNext()) {
                val source : GDGameLayer = iterator_N96005.next().asInstanceOf[GDGameLayer]
                scala.util.boundary { (continue_N96005 : scala.util.boundary.Label[Unit]) ?=>
                    if (source.isDestroyed()) {
                        scala.util.boundary.break()(using continue_N96005)
                    }

                    {
                        val iterator_N96043 = neighbors.iterator()
                        while (iterator_N96043.hasNext()) {
                            val neighbor : GDGameLayer = iterator_N96043.next().asInstanceOf[GDGameLayer]
                            scala.util.boundary { (continue_N96043 : scala.util.boundary.Label[Unit]) ?=>
                                if ((source eq neighbor) || neighbor.isDestroyed()) {
                                    scala.util.boundary.break()(using continue_N96043)
                                }
                                val x : Double = Math.abs(source.gdObject.X() - neighbor.gdObject.X())
                                val y : Double = Math.abs(source.gdObject.Y() - neighbor.gdObject.Y())
                                if (GDLinkedGrid.inCell(x - (width * 0.5), y - (height * 0.5), width, height) || (diagonal && (GDLinkedGrid.inCell(x - width, y, width, height) || GDLinkedGrid.inCell(x, y - height, width, height)))) {
                                    GDInstruction.link(source, neighbor)
                                }
                            }
                        }
                    }
                }
            }
        }
        return true
    }

    private def inCell(x : Double, y : Double, width : Double, height : Double) : Boolean = {
        return ((Math.abs(x) / width) + (Math.abs(y) / height)) < 0.5
    }

}


