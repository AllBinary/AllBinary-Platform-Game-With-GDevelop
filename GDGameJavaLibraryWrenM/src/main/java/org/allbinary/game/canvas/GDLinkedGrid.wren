// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// LinkTools searches expand from the targets through the caller's eligible objects. 
class GDLinkedGrid is JObject {
  javaClassName { "org.allbinary.game.canvas.GDLinkedGrid" }
  static Motion { GDLinkedGrid_Motion }

    static DISTANCE { "__linkTools.weightSum" }

  initZeroes_GDLinkedGrid() {
  }
  initFields_GDLinkedGrid() {
  }
    
    construct new() {
    initZeroes_GDLinkedGrid()
        super()
        initFields_GDLinkedGrid()
    }
    

    static enqueue(open, node) {
        var left = 0
        var right = open.size()
        while ((left < right)) {
            var middle = JR.idiv((JR.i32(left + right)), 2)
            var current = open.get(middle)
            if (((current.cost < node.cost) || (((current.cost == node.cost) && (current.depth < node.depth))))) {
                right = middle
            } else {
                left = JR.i32(middle + 1)
            }
        }
        open.add(left, node)
    }
    

    static pathAction(data, operation) {
        data.collect(data.p(0), data.selection)
        var terrain = ArrayList.new()
        var destinations = ArrayList.new()
        if (JR.objectEquals(operation, "MoveTo")) {
            data.collect(data.p(2), terrain)
            data.collect(data.p(3), destinations)
        }
        var result = false
        if (true) {
            data.selected = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    data.selected = JR.i32(data.selected + 1)
                }
                jfirst = false
                if (!((data.selected < data.selection.size()))) break
            var actor = data.selection.get(data.selected)
            if (actor.isDestroyed()) {
                continue
            }
            if (JR.objectEquals(operation, "MoveTo")) {
                var motion = GDLinkedGrid_Motion.new()
                if (motion.route(data, actor, terrain, destinations, data.text(data.p(4)))) {
                    data.state.linkMotion.put(actor, motion)
                    result = true
                } else {
                    data.state.linkMotion.remove(actor)
                }
                continue
            }
            var motion = data.state.linkMotion.get(actor)
            if ((motion == null)) {
                continue
            }
            if (JR.objectEquals(operation, "ForgetPath")) {
                data.state.linkMotion.remove(actor)
                result = true
            } else if ((((JR.objectEquals(operation, "HasReachedNode") && motion.atNode) || (JR.objectEquals(operation, "HasReachedDestination") && motion.arrived())) || (JR.objectEquals(operation, "IsMoving") && motion.moving()))) {
                result = true
            }
            }
        }
        return result
    }
    

    static reach(data, node, weighted) {
        var matches = data.state.picks(node)
        matches.reset()
        var candidates = ArrayList.new()
        data.collectScene(data.p(1), candidates)
        for (layer in JR.iterable(candidates)) {
            matches.consider(layer)
        }
        data.collect(data.p(1), candidates)
        var available = IdentityHashMap.new()
        for (layer in JR.iterable(candidates)) {
            if (!layer.isDestroyed()) {
                available.put(layer, true)
            }
        }
        var targets = ArrayList.new()
        data.collect(data.p(2), targets)
        if ((targets.isEmpty() || available.isEmpty())) {
            return false
        }
        var initial = (weighted ? data.text(data.p(3)) : "")
        var limit = data.n((weighted ? 4 : 3))
        var costClass = data.text(data.p((weighted ? 5 : 4)))
        var maxDepth = (weighted ? data.n(6) : Integer.MAX_VALUE)
        var skipFirst = (weighted && ((JR.equalsIgnoreCase("yes", data.p(7)) || JR.equalsIgnoreCase("true", data.p(7)))))
        var path = "linktools_Cost." + JR.str(costClass)
        var open = ArrayList.new()
        for (target in JR.iterable(targets)) {
            if (target.isDestroyed()) {
                continue
            }
            var start = (initial.isEmpty ? 0 : data.numericVariable(target.gdObject, initial))
            data.variables.set(target.gdObject, GDLinkedGrid.DISTANCE, start)
            GDLinkedGrid.enqueue(open, GDLinkedGrid_Node.new(target, start, 0))
        }
        var found = false
        while (!open.isEmpty()) {
            var current = open.remove(JR.i32(open.size() - 1))
            if ((current.depth >= maxDepth)) {
                continue
            }
            var links = current.layer.linkedGDGameLayerList
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < links.size()))) break
                var next = links.get(i)
                if (!available.containsKey(next)) {
                    continue
                }
                if ((!costClass.isEmpty && !data.variables.has(next.gdObject, path))) {
                    continue
                }
                var terrain = (costClass.isEmpty ? 1 : data.numericVariable(next.gdObject, path))
                var cost = (((terrain == 0) || weighted) ? terrain : 1)
                if (((current.cost + cost) > limit)) {
                    continue
                }
                var sum = ((skipFirst && (current.depth == 0)) ? current.cost : (current.cost + cost))
                available.remove(next)
                matches.include(next)
                found = true
                data.variables.set(next.gdObject, GDLinkedGrid.DISTANCE, sum)
                GDLinkedGrid.enqueue(open, GDLinkedGrid_Node.new(next, sum, (current.depth + 1)))
                }
            }
        }
        return found
    }
    

    static snap(data) {
        var width = data.n(2)
        var height = data.n(3)
        if (!(((width > 0) && (height > 0)))) {
            return false
        }
        var offsetX = data.n(4)
        var offsetY = data.n(5)
        data.collect(data.p(1), data.selection)
        for (layer in JR.iterable(data.selection)) {
            if (layer.isDestroyed()) {
                continue
            }
            var x = (((layer.gdObject.X() - offsetX)) / width)
            var y = (((layer.gdObject.Y() - offsetY)) / height)
            var col = JR.round((2 * x))
            var row = JR.round((2 * y))
            if ((JR.lrem((JR.i64(col + row)), 2) != 0)) {
                var dx = (x - (col * 0.5))
                var dy = (y - (row * 0.5))
                if (((dx).abs > (dy).abs)) {
                    col = JR.i64(col + ((dx > 0) ? 1 : -1))
                } else {
                    row = JR.i64(row + ((dy > 0) ? 1 : -1))
                }
            }
            layer.setPosition(JR.i32(JR.round((offsetX + ((col * 0.5) * width)))), JR.i32(JR.round((offsetY + ((row * 0.5) * height)))), layer.getZP())
            layer.updateGDObject(0)
        }
        return true
    }
    

    static linkIsometric(data) {
        var width = data.n(3)
        var height = data.n(4)
        if (!(((width > 0) && (height > 0)))) {
            return false
        }
        var diagonal = (JR.equalsIgnoreCase("yes", data.p(5)) || JR.equalsIgnoreCase("true", data.p(5)))
        var neighbors = ArrayList.new()
        data.collect(data.p(1), data.selection)
        data.collect(data.p(2), neighbors)
        for (source in JR.iterable(data.selection)) {
            if (source.isDestroyed()) {
                continue
            }
            for (neighbor in JR.iterable(neighbors)) {
                if (((source == neighbor) || neighbor.isDestroyed())) {
                    continue
                }
                var x = JR.i32((JR.i32(source.gdObject.X() - neighbor.gdObject.X())).abs)
                var y = JR.i32((JR.i32(source.gdObject.Y() - neighbor.gdObject.Y())).abs)
                if ((GDLinkedGrid.inCell((x - (width * 0.5)), (y - (height * 0.5)), width, height) || ((diagonal && ((GDLinkedGrid.inCell((x - width), y, width, height) || GDLinkedGrid.inCell(x, (y - height), width, height))))))) {
                    GDInstruction.link(source, neighbor)
                }
            }
        }
        return true
    }
    

    static inCell(x, y, width, height) {
        return ((((x).abs / width) + ((y).abs / height)) < 0.5)
    }
}

import "../../../../java/util/ArrayList" for ArrayList
import "../../../../java/util/IdentityHashMap" for IdentityHashMap
import "../../../../java/lang/Integer" for Integer
import "./GDInstruction" for GDInstruction

class GDLinkedGrid_Node is JObject {
  javaClassName { "org.allbinary.game.canvas.GDLinkedGrid_Node" }

  layer { _layer }
  layer=(value) { _layer = value }
  cost { _cost }
  cost=(value) { _cost = value }
  depth { _depth }
  depth=(value) { _depth = value }

  initZeroes_GDLinkedGrid_Node() {
    _layer = null
    _cost = 0.0
    _depth = 0
  }
  initFields_GDLinkedGrid_Node() {
            
            
            
  }
        
        construct new(layer, cost, depth) {
    initZeroes_GDLinkedGrid_Node()
        super()
        initFields_GDLinkedGrid_Node()
            _layer = layer
            _cost = cost
            _depth = depth
        }
}

class GDLinkedGrid_Motion is JObject {
  javaClassName { "org.allbinary.game.canvas.GDLinkedGrid_Motion" }

  path { _path }
  path=(value) { _path = value }
  next { _next }
  next=(value) { _next = value }
  x { _x }
  x=(value) { _x = value }
  y { _y }
  y=(value) { _y = value }
  speed { _speed }
  speed=(value) { _speed = value }
  atNode { _atNode }
  atNode=(value) { _atNode = value }

  initZeroes_GDLinkedGrid_Motion() {
    _path = null
    _next = 0
    _x = 0.0
    _y = 0.0
    _speed = 0.0
    _atNode = false
  }
  initFields_GDLinkedGrid_Motion() {
            _path = ArrayList.new()
            
            
            
            
            
  }

  construct new() {
    initZeroes_GDLinkedGrid_Motion()
    super()
    initFields_GDLinkedGrid_Motion()
  }
        

        moving() {
            return (_next < _path.size())
        }
        

        arrived() {
            return (_atNode && !this.moving())
        }
        

        route(data, actor, terrain, destinations, costClass) {
            _path.clear()
            _next = 0
            _atNode = false
            _speed = 0
            _x = actor.gdObject.X()
            _y = actor.gdObject.Y()
            var toward = IdentityHashMap.new()
            var available = IdentityHashMap.new()
            for (cell in JR.iterable(terrain)) {
                if (!cell.isDestroyed()) {
                    available.put(cell, true)
                }
            }
            var open = ArrayList.new()
            for (destination in JR.iterable(destinations)) {
                if (!destination.isDestroyed()) {
                    open.add(GDLinkedGrid_Node.new(destination, 0, 0))
                    available.remove(destination)
                }
            }
            var field = "linktools_Cost." + JR.str(costClass)
            while ((!open.isEmpty() && !toward.containsKey(actor))) {
                var current = open.remove(JR.i32(open.size() - 1))
                var linked = current.layer.linkedGDGameLayerList
                if (true) {
                    var i = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            i = JR.i32(i + 1)
                        }
                        jfirst = false
                        if (!((i < linked.size()))) break
                    var adjacent = linked.get(i)
                    if ((adjacent == actor)) {
                        toward.put(actor, current.layer)
                        break
                    }
                    if ((available.remove(adjacent) == null)) {
                        continue
                    }
                    if ((!costClass.isEmpty && !data.variables.has(adjacent.gdObject, field))) {
                        continue
                    }
                    var weight = (costClass.isEmpty ? 1 : data.numericVariable(adjacent.gdObject, field))
                    toward.put(adjacent, current.layer)
                    GDLinkedGrid.enqueue(open, GDLinkedGrid_Node.new(adjacent, (current.cost + weight), (current.depth + 1)))
                    }
                }
            }
            var step = actor
            while (toward.containsKey(step)) {
                var destination = toward.get(step)
                if (((destination.gdObject.X() != step.gdObject.X()) || (destination.gdObject.Y() != step.gdObject.Y()))) {
                    _path.add([destination.gdObject.X(), destination.gdObject.Y()])
                }
                step = destination
            }
            return this.moving()
        }
        

        step(actor, millis, acceleration, maximum, rotate, rotationSpeed, offset) {
            if (!this.moving()) {
                return
            }
            var dt = (millis / 1000.0)
            _speed = JR.dmin(maximum, (_speed + (acceleration * dt)))
            var target = _path.get(_next)
            var dx = (target[0] - _x)
            var dy = (target[1] - _y)
            var remaining = JR.hypot(dx, dy)
            var travel = (_speed * dt)
            _atNode = (remaining <= travel)
            if (_atNode) {
                _x = target[0]
                _y = target[1]
                _next = JR.i32(_next + 1)
                if (!this.moving()) {
                    _speed = 0
                }
            } else {
                _x = (_x + ((dx * travel) / remaining))
                _y = (_y + ((dy * travel) / remaining))
            }
            if (rotate) {
                var heading = ((((dy).atan(dx)) * 180 / Num.pi) + offset)
                var angle = actor.gdObject.Angle()
                var turn = JR.IEEEremainder((heading - angle), 360)
                var maxTurn = (rotationSpeed * dt)
                actor.gdObject.setAngle(JR.i16(JR.round((angle + JR.dmax(-maxTurn, JR.dmin(maxTurn, turn))))), actor)
            }
            actor.setPosition(JR.i32(JR.round(_x)), JR.i32(JR.round(_y)), actor.getZP())
            actor.updateGDObject(0)
        }
}

