// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception, IllegalArgumentException

// Cell paths with rectangular obstacle costs, in layer coordinates. 
class GDPathMotion is JObject {
  javaClassName { "org.allbinary.game.canvas.GDPathMotion" }

    static GRID {
    if (__GRID_set == null) {
      __GRID_set = true
      __GRID = GDPathMotion_GridNavigation.new()
    }
    return __GRID
  }
  static GRID=(value) {
    __GRID_set = true
    __GRID = value
  }
    static factory {
    if (__factory_set == null) {
      __factory_set = true
      __factory = GDPathMotion_GridNavigationFactory.new()
    }
    return __factory
  }
  static factory=(value) {
    __factory_set = true
    __factory = value
  }
    static EMPTY {
    if (__EMPTY_set == null) {
      __EMPTY_set = true
      __EMPTY = GDPathMotion.new()
    }
    return __EMPTY
  }
  static EMPTY=(value) {
    __EMPTY_set = true
    __EMPTY = value
  }
  provider { _provider }
  provider=(value) { _provider = value }
  obstacles { _obstacles }
  obstacles=(value) { _obstacles = value }
  speedLimits { _speedLimits }
  speedLimits=(value) { _speedLimits = value }
  grids { _grids }
  grids=(value) { _grids = value }
  routes { _routes }
  routes=(value) { _routes = value }
  navigationCells { _navigationCells }
  navigationCells=(value) { _navigationCells = value }
  originX { _originX }
  originX=(value) { _originX = value }
  originY { _originY }
  originY=(value) { _originY = value }
  columns { _columns }
  columns=(value) { _columns = value }
  rows { _rows }
  rows=(value) { _rows = value }
  cellWidth { _cellWidth }
  cellWidth=(value) { _cellWidth = value }
  cellHeight { _cellHeight }
  cellHeight=(value) { _cellHeight = value }
  navigationObstacles { _navigationObstacles }
  navigationObstacles=(value) { _navigationObstacles = value }

  initZeroes_GDPathMotion() {
    _provider = null
    _obstacles = null
    _speedLimits = null
    _grids = null
    _routes = null
    _navigationCells = null
    _originX = 0
    _originY = 0
    _columns = 0
    _rows = 0
    _cellWidth = 0
    _cellHeight = 0
    _navigationObstacles = null
  }
  initFields_GDPathMotion() {
        _provider = GDPathMotion.GRID
        _obstacles = ArrayList.new()
        _speedLimits = WeakHashMap.new()
        _grids = WeakHashMap.new()
        _routes = WeakHashMap.new()
        _navigationCells = ""
        
        
        
        
        
        
        _navigationObstacles = ""
  }

  construct new() {
    initZeroes_GDPathMotion()
    super()
    initFields_GDPathMotion()
  }
    

    static registerNavigation(factory) {
        GDPathMotion.factory = factory
    }
    

    movingAround(layer, angle, tolerance) {
        var route = _routes.get(layer)
        return (((route != null) && (route.speed > 0)) && ((JR.IEEEremainder((route.heading - angle), 360)).abs <= tolerance))
    }
    

    speed(layer) {
        var route = _routes.get(layer)
        return ((route == null) ? 0.0 : route.speed)
    }
    

    found(layer) {
        var route = _routes.get(layer)
        return ((((route != null) && !route.pending) && !route.failedRefresh) && !route.points.isEmpty())
    }
    

    paint(layer, graphics, x, y) {
        var route = _routes.get(layer)
        if (((route == null) || route.pending)) {
            return
        }
        var previous = graphics.getColor()
        graphics.setColor(0x4a4a4a)
        var startX = JR.i32(x + JR.idiv(layer.gdObject.width, 2))
        var startY = JR.i32(y + JR.idiv(layer.gdObject.height, 2))
        if (true) {
            var index = route.next
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < route.points.size()))) break
            var node = route.points.get(index)
            var nextX = JR.i32(JR.i32(JR.i32(x + node[0]) - layer.gdObject.X()) + JR.idiv(layer.gdObject.width, 2))
            var nextY = JR.i32(JR.i32(JR.i32(y + node[1]) - layer.gdObject.Y()) + JR.idiv(layer.gdObject.height, 2))
            graphics.drawLine(startX, startY, nextX, nextY)
            graphics.drawLine(startX, JR.i32(startY + 1), nextX, JR.i32(nextY + 1))
            startX = nextX
            startY = nextY
            }
        }
        graphics.setColor(previous)
    }
    

    limit(layer) {
        return _speedLimits.getOrDefault(layer, 0.0)
    }
    

    setSpeedLimit(layer, limit) {
        _speedLimits.put(layer, JR.dmax(0, limit))
    }
    

    containsObstacle(obstacle) {
        return (!_navigationCells.isEmpty && _navigationObstacles.contains(JR.str("|" + JR.str(obstacle.gdObject.name)) + "|"))
    }
    

    traversable(x, y) {
        return (this.cost(x, y, 0, 0) > 0)
    }
    

    setNavigation(cells, x, y, width, height, cellWidth, cellHeight, obstacles) {
        if (((((((((_columns == width) && (_rows == height)) && (_originX == x)) && (_originY == y)) && (_cellWidth == cellWidth)) && (_cellHeight == cellHeight)) && JR.objectEquals(_navigationCells, cells)) && JR.objectEquals(_navigationObstacles, obstacles))) {
            return
        }
        if ((((JR.length(cells) != JR.imul(width, height)) || (cellWidth < 1)) || (cellHeight < 1))) {
            Fiber.abort(JR.exception("IllegalArgumentException", "Invalid scene navigation dimensions"))
        }
        _provider = GDPathMotion.factory.bake(cells, width, height)
        _navigationCells = cells
        _navigationObstacles = obstacles
        _originX = x
        _originY = y
        _columns = width
        _rows = height
        _cellWidth = cellWidth
        _cellHeight = cellHeight
    }
    

    distanceSquared(layer) {
        var route = _routes.get(layer)
        if ((route == null)) {
            return 0
        }
        var dx = (layer.gdObject.X() - route.targetX)
        var dy = (layer.gdObject.Y() - route.targetY)
        return JR.d2i((((dx * dx) + (dy * dy))))
    }
    

    moving(layer) {
        return (this.found(layer) && (this.speed(layer) > 0))
    }
    

    reached(layer) {
        return !_routes.containsKey(layer)
    }
    

    stepNavigation(layer, state, behavior, elapsed, speed, acceleration, rotate, rotation, offset, prefix, directions, directionOffset) {
        if (!state.enabled(layer, behavior)) {
            _routes.remove(layer)
            return
        }
        var width = (1).max(_cellWidth)
        var height = (1).max(_cellHeight)
        this.step(layer, elapsed, width, height, true, speed, acceleration, rotate, rotation, offset, 0, _originX, _originY)
        if (((!this.moving(layer) || (directions <= 0)) || prefix.isEmpty)) {
            return
        }
        var route = _routes.get(layer)
        var angle = (route.heading - directionOffset)
        var direction = JR.floorMod(JR.i32(JR.round(((angle * directions) / 360.0))), directions)
        var animation = layer.gdObject.getAnimation(JR.str(prefix) + JR.str(direction))
        if (layer.gdObject.setAnimation(animation)) {
            layer.resetAnimation()
        }
    }
    

    clear() {
        _provider = GDPathMotion.GRID
        _navigationCells = ""
        _obstacles.clear()
        _speedLimits.clear()
        _grids.clear()
        _routes.clear()
    }
    

    beginFrame() {
        _obstacles.clear()
    }
    

    obstacles(objects, blocked, cost) {
        _obstacles.add(GDPathMotion_Obstacle.new(objects, (blocked ? -1 : JR.dmax(1, cost))))
    }
    

    destination(layer, x, y) {
        var previous = _routes.get(layer)
        if ((((previous != null) && (previous.targetX == x)) && (previous.targetY == y))) {
            previous.failedRefresh = false
            return
        }
        var route = GDPathMotion_Route.new(layer.gdObject, x, y)
        if ((((previous != null) && (JR.round(previous.x) == layer.gdObject.X())) && (JR.round(previous.y) == layer.gdObject.Y()))) {
            route.x = previous.x
            route.y = previous.y
            route.speed = previous.speed
            route.angle = previous.angle
            route.heading = previous.heading
        }
        _routes.put(layer, route)
        var grid = _grids.get(layer)
        if ((grid != null)) {
            this.plan(route, layer, grid[0], grid[1], (grid[2] != 0), grid[3], grid[4], grid[5])
            if (((((route.points.isEmpty() && (previous != null)) && (previous.next < previous.points.size())) && (JR.round(previous.x) == layer.gdObject.X())) && (JR.round(previous.y) == layer.gdObject.Y()))) {
                previous.failedRefresh = true
                _routes.put(layer, previous)
            }
        }
    }
    

    cellCost(costs, index, x, y, borderX, borderY) {
        if ((costs[index] == 0)) {
            costs[index] = this.cost(x, y, borderX, borderY)
        }
        return costs[index]
    }
    

    cost(x, y, borderX, borderY) {
        if (!_navigationCells.isEmpty) {
            var col = JR.floorDiv(JR.i32(x - _originX), _cellWidth)
            var row = JR.floorDiv(JR.i32(y - _originY), _cellHeight)
            if (((((col < 0) || (row < 0)) || (col >= _columns)) || (row >= _rows))) {
                return -1
            }
            return ((JR.charAt(_navigationCells, JR.i32(JR.imul(row, _columns) + col)) == "1".bytes[0]) ? -1 : 1)
        }
        var rate = 1
        for (set in JR.iterable(_obstacles)) {
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < set.objects.size()))) break
                var obstacle = set.objects.get(i)
                if (obstacle.isDestroyed()) {
                    continue
                }
                var obj = obstacle.gdObject
                if (((((x >= JR.i32(obj.X() - borderX)) && (x < JR.i32(JR.i32(obj.X() + obj.width) + borderX))) && (y >= JR.i32(obj.Y() - borderY))) && (y < JR.i32(JR.i32(obj.Y() + obj.height) + borderY)))) {
                    if ((set.cost < 0)) {
                        return -1
                    }
                    rate = JR.dmax(rate, set.cost)
                }
                }
            }
        }
        return rate
    }
    

    plan(route, layer, width, height, diagonal, border, offsetX, offsetY) {
        route.pending = false
        var obj = layer.gdObject
        if ((_provider != GDPathMotion.GRID)) {
            this.findRoute(obj.X(), obj.Y(), route.targetX, route.targetY, route.points)
            return
        }
        var halfWidth = ((layer.hasPathOrigin() || !_navigationCells.isEmpty) ? 0 : JR.idiv(obj.width, 2))
        var halfHeight = ((layer.hasPathOrigin() || !_navigationCells.isEmpty) ? 0 : JR.idiv(obj.height, 2))
        var borderX = JR.i32(halfWidth + border)
        var borderY = JR.i32(halfHeight + border)
        var sx = JR.floorDiv(JR.i32(JR.i32(obj.X() + halfWidth) - offsetX), width)
        var sy = JR.floorDiv(JR.i32(JR.i32(obj.Y() + halfHeight) - offsetY), height)
        var tx = JR.floorDiv(((route.targetX + halfWidth) - offsetX), width)
        var ty = JR.floorDiv(((route.targetY + halfHeight) - offsetY), height)
        if (((((sx != tx) || (sy != ty))) && (this.cost(JR.i32(JR.i32(offsetX + JR.imul(tx, width)) + JR.idiv(width, 2)), JR.i32(JR.i32(offsetY + JR.imul(ty, height)) + JR.idiv(height, 2)), borderX, borderY) < 0))) {
            return
        }
        var left = JR.i32((sx).min(tx) - 32)
        var top = JR.i32((sy).min(ty) - 32)
        var cols = JR.i32(JR.i32((JR.i32(tx - sx)).abs) + 65)
        var rows = JR.i32(JR.i32((JR.i32(ty - sy)).abs) + 65)
        if ((((cols < 1) || (rows < 1)) || (JR.lmul(cols, rows) > 1000000))) {
            return
        }
        var size = JR.imul(cols, rows)
        var start = JR.i32(JR.i32(JR.imul((JR.i32(sy - top)), cols) + sx) - left)
        var end = JR.i32(JR.i32(JR.imul((JR.i32(ty - top)), cols) + tx) - left)
        var distances = List.filled(size, 0.0)
        var costs = List.filled(size, 0.0)
        var parent = List.filled(size, 0)
        var visited = List.filled(size, false)
        var queue = PriorityQueue.new()
        queue.add(GDPathMotion_Node.new(start, 0))
        while (!queue.isEmpty()) {
            var id = queue.remove().id
            if (visited[id]) {
                continue
            }
            visited[id] = true
            if ((id == end)) {
                break
            }
            var x = JR.irem(id, cols)
            var y = JR.idiv(id, cols)
            if (true) {
                var dy = -1
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        dy = JR.i32(dy + 1)
                    }
                    jfirst = false
                    if (!((dy <= 1))) break
                if (true) {
                    var dx = -1
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            dx = JR.i32(dx + 1)
                        }
                        jfirst = false
                        if (!((dx <= 1))) break
                    if (((((((!diagonal && (JR.imul(dx, dy) != 0))) || (JR.i32(x + dx) < 0)) || (JR.i32(x + dx) >= cols)) || (JR.i32(y + dy) < 0)) || (JR.i32(y + dy) >= rows))) {
                        continue
                    }
                    var next = JR.i32(JR.i32(id + dx) + JR.imul(dy, cols))
                    if (visited[next]) {
                        continue
                    }
                    var px = JR.i32(JR.i32(offsetX + JR.imul((JR.i32(JR.i32(x + dx) + left)), width)) + JR.idiv(width, 2))
                    var py = JR.i32(JR.i32(offsetY + JR.imul((JR.i32(JR.i32(y + dy) + top)), height)) + JR.idiv(height, 2))
                    var cost = this.cellCost(costs, next, px, py, borderX, borderY)
                    if (((cost < 0) || (((JR.imul(dx, dy) != 0) && (((this.cellCost(costs, JR.i32(next - dx), JR.i32(px - JR.imul(dx, width)), py, borderX, borderY) < 0) || (this.cellCost(costs, JR.i32(next - JR.imul(dy, cols)), px, JR.i32(py - JR.imul(dy, height)), borderX, borderY) < 0))))))) {
                        continue
                    }
                    var d = (distances[id] + (JR.hypot(JR.imul(dx, width), JR.imul(dy, height)) * cost))
                    if (((distances[next] != 0) && (distances[next] <= d))) {
                        continue
                    }
                    distances[next] = d
                    parent[next] = id
                    queue.add(GDPathMotion_Node.new(next, (d + JR.hypot(JR.imul((JR.i32(JR.i32(JR.i32(tx - x) - dx) - left)), width), JR.imul((JR.i32(JR.i32(JR.i32(ty - y) - dy) - top)), height)))))
                    }
                }
                }
            }
        }
        if (!visited[end]) {
            return
        }
        route.points.add([route.targetX, route.targetY])
        if ((end != start)) {
            if (true) {
                var v = parent[end]
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        v = parent[v]
                    }
                    jfirst = false
                    if (!((v != start))) break
                route.points.add([JR.i32(JR.i32(JR.i32(offsetX + JR.imul((JR.i32(JR.irem(v, cols) + left)), width)) + JR.idiv(width, 2)) - halfWidth), JR.i32(JR.i32(JR.i32(offsetY + JR.imul((JR.i32(JR.idiv(v, cols) + top)), height)) + JR.idiv(height, 2)) - halfHeight)])
                }
            }
        }
        Collections.reverse(route.points)
    }
    

    findRoute(x, y, tx, ty, points) {
        if ((!this.traversable(x, y) || !this.traversable(tx, ty))) {
            return
        }
        var path = _provider.findPath((JR.floorDiv(JR.i32(x - _originX), _cellWidth) + 0.5), (JR.floorDiv(JR.i32(y - _originY), _cellHeight) + 0.5), (JR.floorDiv(JR.i32(tx - _originX), _cellWidth) + 0.5), (JR.floorDiv(JR.i32(ty - _originY), _cellHeight) + 0.5))
        if ((path.count == 0)) {
            return
        }
        if (true) {
            var i = 3
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 3)
                }
                jfirst = false
                if (!((i < JR.i32(path.count - 3)))) break
            points.add([JR.i32(_originX + JR.roundf((path[i] * _cellWidth))), JR.i32(_originY + JR.roundf((path[JR.i32(i + 1)] * _cellHeight)))])
            }
        }
        points.add([tx, ty])
    }
    

    step(layer, milliseconds, cellWidth, cellHeight, diagonal, speed, acceleration, rotate, rotationSpeed, offset, border, offsetX, offsetY) {
        var route = _routes.get(layer)
        if (!_grids.containsKey(layer)) {
            _grids.put(layer, [(1).max(cellWidth), (1).max(cellHeight), (diagonal ? 1 : 0), border, offsetX, offsetY])
        }
        if (((route == null) || (milliseconds <= 0))) {
            return
        }
        var obj = layer.gdObject
        if (route.pending) {
            this.plan(route, layer, (1).max(cellWidth), (1).max(cellHeight), diagonal, border, offsetX, offsetY)
        }
        var seconds = (milliseconds * 0.001)
        var limitSpeed = _speedLimits.getOrDefault(layer, speed)
        route.speed = ((acceleration > 0) ? JR.dmin(limitSpeed, (route.speed + (acceleration * seconds))) : limitSpeed)
        var remaining = (route.speed * seconds)
        while (((route.next < route.points.size()) && (remaining > 0))) {
            var point = route.points.get(route.next)
            var dx = (point[0] - route.x)
            var dy = (point[1] - route.y)
            var distance = JR.hypot(dx, dy)
            if ((distance > 0)) {
                route.heading = (((dy).atan(dx)) * 180 / Num.pi)
            }
            if ((rotate && (distance > 0))) {
                var turn = JR.IEEEremainder(((route.heading + offset) - route.angle), 360)
                var limit = (rotationSpeed * seconds)
                route.angle = (route.angle + JR.dmax(-limit, JR.dmin(turn, limit)))
                obj.setAngle(JR.i16(JR.round(route.angle)), layer)
            }
            if ((distance <= remaining)) {
                route.x = point[0]
                route.y = point[1]
                remaining = (remaining - distance)
                route.next = JR.i32(route.next + 1)
            } else {
                route.x = (route.x + ((dx * remaining) / distance))
                route.y = (route.y + ((dy * remaining) / distance))
                break
            }
        }
        if (!route.points.isEmpty()) {
            obj.setX(JR.i32(JR.round(route.x)))
            obj.setY(JR.i32(JR.round(route.y)))
            layer.updatePosition()
        }
        if ((route.next >= route.points.size())) {
            _routes.remove(layer)
        }
    }
}

import "../../../../java/util/ArrayList" for ArrayList
import "../../../../java/util/Collections" for Collections
import "../../../../java/util/PriorityQueue" for PriorityQueue
import "../../../../java/util/WeakHashMap" for WeakHashMap
import "../../../../java/lang/Double" for Double

// Optional mesh providers work in grid units and return XYZ triples with both endpoints. 
class GDPathMotion_Navigation is JObject {
  javaClassName { "org.allbinary.game.canvas.GDPathMotion_Navigation" }

        

        findPath(startX, startY, endX, endY) {
            Fiber.abort(JR.exception("AbstractMethodError", "findPath"))
        }
}

class GDPathMotion_NavigationFactory is JObject {
  javaClassName { "org.allbinary.game.canvas.GDPathMotion_NavigationFactory" }

        

        bake(cells, columns, rows) {
            Fiber.abort(JR.exception("AbstractMethodError", "bake"))
        }
}

// No mesh provider: the cells are searched here. 
class GDPathMotion_GridNavigation is JObject {
  javaClassName { "org.allbinary.game.canvas.GDPathMotion_GridNavigation" }


  initZeroes_GDPathMotion_GridNavigation() {
  }
  initFields_GDPathMotion_GridNavigation() {
  }

  construct new() {
    initZeroes_GDPathMotion_GridNavigation()
    super()
    initFields_GDPathMotion_GridNavigation()
  }
        

        findPath(startX, startY, endX, endY) {
            return List.filled(0, 0.0)
        }
}

class GDPathMotion_GridNavigationFactory is JObject {
  javaClassName { "org.allbinary.game.canvas.GDPathMotion_GridNavigationFactory" }


  initZeroes_GDPathMotion_GridNavigationFactory() {
  }
  initFields_GDPathMotion_GridNavigationFactory() {
  }

  construct new() {
    initZeroes_GDPathMotion_GridNavigationFactory()
    super()
    initFields_GDPathMotion_GridNavigationFactory()
  }
        

        bake(cells, columns, rows) {
            return GDPathMotion.GRID
        }
}

class GDPathMotion_Obstacle is JObject {
  javaClassName { "org.allbinary.game.canvas.GDPathMotion_Obstacle" }

  objects { _objects }
  objects=(value) { _objects = value }
  cost { _cost }
  cost=(value) { _cost = value }

  initZeroes_GDPathMotion_Obstacle() {
    _objects = null
    _cost = 0.0
  }
  initFields_GDPathMotion_Obstacle() {
            
            
  }
        
        construct new(objects, cost) {
    initZeroes_GDPathMotion_Obstacle()
        super()
        initFields_GDPathMotion_Obstacle()
            _objects = objects
            _cost = cost
        }
}

class GDPathMotion_Node is JObject {
  javaClassName { "org.allbinary.game.canvas.GDPathMotion_Node" }

  id { _id }
  id=(value) { _id = value }
  score { _score }
  score=(value) { _score = value }

  initZeroes_GDPathMotion_Node() {
    _id = 0
    _score = 0.0
  }
  initFields_GDPathMotion_Node() {
            
            
  }
        
        construct new(id, score) {
    initZeroes_GDPathMotion_Node()
        super()
        initFields_GDPathMotion_Node()
            _id = id
            _score = score
        }
        

        compareTo(other) {
            return Double.compare(_score, other.score)
        }
}

class GDPathMotion_Route is JObject {
  javaClassName { "org.allbinary.game.canvas.GDPathMotion_Route" }

  points { _points }
  points=(value) { _points = value }
  x { _x }
  x=(value) { _x = value }
  y { _y }
  y=(value) { _y = value }
  speed { _speed }
  speed=(value) { _speed = value }
  angle { _angle }
  angle=(value) { _angle = value }
  heading { _heading }
  heading=(value) { _heading = value }
  targetX { _targetX }
  targetX=(value) { _targetX = value }
  targetY { _targetY }
  targetY=(value) { _targetY = value }
  next { _next }
  next=(value) { _next = value }
  pending { _pending }
  pending=(value) { _pending = value }
  failedRefresh { _failedRefresh }
  failedRefresh=(value) { _failedRefresh = value }

  initZeroes_GDPathMotion_Route() {
    _points = null
    _x = 0.0
    _y = 0.0
    _speed = 0.0
    _angle = 0.0
    _heading = 0.0
    _targetX = 0
    _targetY = 0
    _next = 0
    _pending = false
    _failedRefresh = false
  }
  initFields_GDPathMotion_Route() {
            _points = ArrayList.new()
            
            
            
            
            
            
            
            
            _pending = true
            
  }
        
        construct new(anyType, x, y) {
    initZeroes_GDPathMotion_Route()
        super()
        initFields_GDPathMotion_Route()
            _x = anyType.X()
            _y = anyType.Y()
            _angle = anyType.Angle()
            _targetX = x
            _targetY = y
        }
}

