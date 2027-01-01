# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDPathMotion
extends JObject

const jinterfaces_GDPathMotion = " "
const jclassname_GDPathMotion = "org.allbinary.game.canvas.GDPathMotion"
var provider_pGDPathMotion = null
var obstacles_pGDPathMotion = null
var speedLimits_pGDPathMotion = null
var grids_pGDPathMotion = null
var routes_pGDPathMotion = null
var navigationCells_pGDPathMotion = ""
var originX_pGDPathMotion = 0
var originY_pGDPathMotion = 0
var columns_pGDPathMotion = 0
var rows_pGDPathMotion = 0
var cellWidth_pGDPathMotion = 0
var cellHeight_pGDPathMotion = 0
var navigationObstacles_pGDPathMotion = ""
static var GRID = null
static func jget_GRID():
    jclinit_GDPathMotion()
    return GRID
static func jset_GRID(value):
    jclinit_GDPathMotion()
    GRID = value
    return value
static var factory = null
static func jget_factory():
    jclinit_GDPathMotion()
    return factory
static func jset_factory(value):
    jclinit_GDPathMotion()
    factory = value
    return value
static var EMPTY = null
static func jget_EMPTY():
    jclinit_GDPathMotion()
    return EMPTY
static func jset_EMPTY(value):
    jclinit_GDPathMotion()
    EMPTY = value
    return value

static var jclinitstate_GDPathMotion = false
static func jclinit_GDPathMotion():
    if jclinitstate_GDPathMotion:
        return
    jclinitstate_GDPathMotion = true
    GRID = GridNavigation.new().jinit_GridNavigation_0()
    factory = GridNavigationFactory.new().jinit_GridNavigationFactory_0()
    EMPTY = GDPathMotion.new().jinit_GDPathMotion_0()

func jfields_GDPathMotion():
    self.provider_pGDPathMotion = GDPathMotion.GRID
    self.obstacles_pGDPathMotion = ArrayList.new().jinit_ArrayList_0()
    self.speedLimits_pGDPathMotion = WeakHashMap.new().jinit_WeakHashMap_0()
    self.grids_pGDPathMotion = WeakHashMap.new().jinit_WeakHashMap_0()
    self.routes_pGDPathMotion = WeakHashMap.new().jinit_WeakHashMap_0()
    return self

func jinit_GDPathMotion_0():
    jclinit_GDPathMotion()
    super.jinit_JObject_0()
    self.jfields_GDPathMotion()
    return self

static func registerNavigation_1(factory):
    jclinit_GDPathMotion()
    GDPathMotion.factory = factory

func movingAround_3(layer, angle, tolerance):
    var route = self.routes_pGDPathMotion.get_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (((route != null) and (route.speed > 0.0)) and (Math.abs_1(Math.IEEEremainder_2((route.heading - angle), 360)) <= tolerance))

func speed_1(layer):
    var route = self.routes_pGDPathMotion.get_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return (0.0 if (route == null) else route.speed)

func found_1(layer):
    var route = self.routes_pGDPathMotion.get_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return ((((route != null) and (not route.pending)) and (not route.failedRefresh)) and (not J.d_isEmpty_0(route.points)))

func paint_4(layer, graphics, x, y):
    var route = self.routes_pGDPathMotion.get_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((route == null) or route.pending):
        return
    var previous = graphics.getColor_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    graphics.setColor_1(0x4a4a4a)
    if jexc_pending[0] and JThrowable.pending != null: return
    var startX = (((int(x + J.jdiv(layer.gdObject.width, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var startY = (((int(y + J.jdiv(layer.gdObject.height, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if true:
        var index = route.next
        while ((index < route.points.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var node = route.points.get_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return
            var nextX = (((int((((int((((int(x + node[0]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - layer.gdObject.X_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv(layer.gdObject.width, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return
            var nextY = (((int((((int((((int(y + node[1]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - layer.gdObject.Y_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv(layer.gdObject.height, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return
            graphics.drawLine_4(startX, startY, nextX, nextY)
            if jexc_pending[0] and JThrowable.pending != null: return
            graphics.drawLine_4(startX, (((int(startY + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), nextX, (((int(nextY + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            startX = nextX
            startY = nextY
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    graphics.setColor_1(previous)
    if jexc_pending[0] and JThrowable.pending != null: return

func limit_1(layer):
    return self.speedLimits_pGDPathMotion.getOrDefault_2(layer, 0.0)

func setSpeedLimit_2(layer, limit):
    self.speedLimits_pGDPathMotion.put_2(layer, Math.max_2(0, limit))
    if jexc_pending[0] and JThrowable.pending != null: return

func containsObstacle_1(obstacle):
    var jcN124061 = J.s_isEmpty_0(self.navigationCells_pGDPathMotion)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return ((not jcN124061) and J.s_contains_1(self.navigationObstacles_pGDPathMotion, (J.jstrs((J.jstrs("|") + J.jstr(obstacle.gdObject.name))) + J.jstrs("|"))))

func traversable_2(x, y):
    return (cost_4(x, y, 0, 0) > 0.0)

func setNavigation_8(cells, x, y, width, height, cellWidth, cellHeight, obstacles):
    if (((((((((self.columns_pGDPathMotion == width) and (self.rows_pGDPathMotion == height)) and (self.originX_pGDPathMotion == x)) and (self.originY_pGDPathMotion == y)) and (self.cellWidth_pGDPathMotion == cellWidth)) and (self.cellHeight_pGDPathMotion == cellHeight)) and J.s_equals_1(self.navigationCells_pGDPathMotion, cells)) and J.s_equals_1(self.navigationObstacles_pGDPathMotion, obstacles))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((((J.s_length_0(cells) != (((int(width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) or (cellWidth < 1)) or (cellHeight < 1))) and not (jexc_pending[0] and JThrowable.pending != null):
        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1("Invalid scene navigation dimensions"))
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN124708 = GDPathMotion.factory.bake_3(cells, width, height)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.provider_pGDPathMotion = jcN124708
    if jexc_pending[0] and JThrowable.pending != null: return
    self.navigationCells_pGDPathMotion = cells
    self.navigationObstacles_pGDPathMotion = obstacles
    self.originX_pGDPathMotion = x
    self.originY_pGDPathMotion = y
    self.columns_pGDPathMotion = width
    self.rows_pGDPathMotion = height
    self.cellWidth_pGDPathMotion = cellWidth
    self.cellHeight_pGDPathMotion = cellHeight

func distanceSquared_1(layer):
    var route = self.routes_pGDPathMotion.get_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    if (route == null):
        return 0
    var dx = float((((int(layer.gdObject.X_0() - route.targetX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var dy = float((((int(layer.gdObject.Y_0() - route.targetY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return J.jd2i((((dx * dx) + (dy * dy))))

func moving_1(layer):
    var jcN125553 = found_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (jcN125553 and (speed_1(layer) > 0.0))

func reached_1(layer):
    return (not self.routes_pGDPathMotion.containsKey_1(layer))

func stepNavigation_12(layer, state, behavior, elapsed, speed, acceleration, rotate, rotation, offset, prefix, directions, directionOffset):
    if ((not state.enabled_2(layer, behavior))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.routes_pGDPathMotion.remove_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var width = Math.max_2(1, self.cellWidth_pGDPathMotion)
    if jexc_pending[0] and JThrowable.pending != null: return
    var height = Math.max_2(1, self.cellHeight_pGDPathMotion)
    if jexc_pending[0] and JThrowable.pending != null: return
    step_13(layer, elapsed, width, height, true, speed, acceleration, rotate, rotation, offset, 0, self.originX_pGDPathMotion, self.originY_pGDPathMotion)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN126104 = moving_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((((not jcN126104) or (directions <= 0)) or J.s_isEmpty_0(prefix))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var route = self.routes_pGDPathMotion.get_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    var angle = (route.heading - directionOffset)
    var direction = Math.floorMod_2(J.jd2i(Math.round_1((float((angle * float(directions))) / 360.0))), directions)
    if jexc_pending[0] and JThrowable.pending != null: return
    var animation = layer.gdObject.getAnimation_1((J.jstrs(prefix) + J.jstr(direction)))
    if jexc_pending[0] and JThrowable.pending != null: return
    if layer.gdObject.setAnimation_1(animation):
        layer.resetAnimation_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func clear_0():
    self.provider_pGDPathMotion = GDPathMotion.GRID
    self.navigationCells_pGDPathMotion = ""
    self.obstacles_pGDPathMotion.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.speedLimits_pGDPathMotion.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.grids_pGDPathMotion.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.routes_pGDPathMotion.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return

func beginFrame_0():
    self.obstacles_pGDPathMotion.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return

func obstacles_3(objects, blocked, cost):
    var jcN127101 = Obstacle.new().jinit_Obstacle_2(objects, (float(J.jint(-1)) if blocked else Math.max_2(1, cost)))
    if jexc_pending[0] and JThrowable.pending != null: return
    self.obstacles_pGDPathMotion.add_1(jcN127101)
    if jexc_pending[0] and JThrowable.pending != null: return

func destination_3(layer, x, y):
    var previous = self.routes_pGDPathMotion.get_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((previous != null) and (previous.targetX == x)) and (previous.targetY == y)):
        previous.failedRefresh = false
        return
    var route = Route.new().jinit_Route_3(layer.gdObject, x, y)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((((previous != null) and (Math.round_1(previous.x) == layer.gdObject.X_0())) and (Math.round_1(previous.y) == layer.gdObject.Y_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
        route.x = previous.x
        route.y = previous.y
        route.speed = previous.speed
        route.angle = previous.angle
        route.heading = previous.heading
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.routes_pGDPathMotion.put_2(layer, route)
    if jexc_pending[0] and JThrowable.pending != null: return
    var grid = self.grids_pGDPathMotion.get_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (grid != null):
        plan_8(route, layer, grid[0], grid[1], (grid[2] != 0), grid[3], grid[4], grid[5])
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN128206 = J.d_isEmpty_0(route.points)
        if jexc_pending[0] and JThrowable.pending != null: return
        if (((((jcN128206 and (previous != null)) and (previous.next < previous.points.size_0())) and (Math.round_1(previous.x) == layer.gdObject.X_0())) and (Math.round_1(previous.y) == layer.gdObject.Y_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
            previous.failedRefresh = true
            self.routes_pGDPathMotion.put_2(layer, previous)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func cellCost_6(costs, index, x, y, borderX, borderY):
    if (costs[index] == 0.0):
        var jcN128676 = cost_4(x, y, borderX, borderY)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        costs[index] = jcN128676
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return costs[index]

func cost_4(x, y, borderX, borderY):
    if ((not J.s_isEmpty_0(self.navigationCells_pGDPathMotion))) and not (jexc_pending[0] and JThrowable.pending != null):
        var col = Math.floorDiv_2((((int(x - self.originX_pGDPathMotion) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.cellWidth_pGDPathMotion)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var row = Math.floorDiv_2((((int(y - self.originY_pGDPathMotion) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.cellHeight_pGDPathMotion)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if ((((col < 0) or (row < 0)) or (col >= self.columns_pGDPathMotion)) or (row >= self.rows_pGDPathMotion)):
            return float(J.jint(-1))
        return float((J.jint(-1) if (J.s_charAt_1(self.navigationCells_pGDPathMotion, (((int((((int(row * self.columns_pGDPathMotion) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + col) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) == 49) else 1))
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var rate = 1.0
    for set in J.jiterable(self.obstacles_pGDPathMotion):
        if true:
            var i = 0
            var jfor1 = true
            while true:
                if jfor1:
                    jfor1 = false
                else:
                    i = J.jint(i + 1)
                if not (((i < set.objects.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
                var obstacle = set.objects.get_1(i)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                if obstacle.isDestroyed_0():
                    continue
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var obj = obstacle.gdObject
                var jcN129568 = obj.X_0()
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                if (((((x >= (((int(jcN129568 - borderX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) and (x < (((int((((int(obj.X_0() + obj.width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + borderX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and (y >= (((int(obj.Y_0() - borderY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and (y < (((int((((int(obj.Y_0() + obj.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + borderY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and not (jexc_pending[0] and JThrowable.pending != null):
                    if (set.cost < 0.0):
                        return float(J.jint(-1))
                    rate = Math.max_2(rate, set.cost)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return rate

func plan_8(route, layer, width, height, diagonal, border, offsetX, offsetY):
    route.pending = false
    var obj = layer.gdObject
    if not J.jsame(self.provider_pGDPathMotion, GDPathMotion.GRID):
        var jcN130274 = obj.X_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN130290 = obj.Y_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        findRoute_5(jcN130274, jcN130290, route.targetX, route.targetY, route.points)
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN130388 = layer.hasPathOrigin_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var halfWidth = (0 if (jcN130388 or (not J.s_isEmpty_0(self.navigationCells_pGDPathMotion))) else J.jdiv(obj.width, 2))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN130500 = layer.hasPathOrigin_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var halfHeight = (0 if (jcN130500 or (not J.s_isEmpty_0(self.navigationCells_pGDPathMotion))) else J.jdiv(obj.height, 2))
    if jexc_pending[0] and JThrowable.pending != null: return
    var borderX = (((int(halfWidth + border) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var borderY = (((int(halfHeight + border) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var jcN130728 = obj.X_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var sx = Math.floorDiv_2((((int((((int(jcN130728 + halfWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - offsetX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), width)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN130827 = obj.Y_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var sy = Math.floorDiv_2((((int((((int(jcN130827 + halfHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - offsetY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), height)
    if jexc_pending[0] and JThrowable.pending != null: return
    var tx = Math.floorDiv_2((((int((((int(route.targetX + halfWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - offsetX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), width)
    if jexc_pending[0] and JThrowable.pending != null: return
    var ty = Math.floorDiv_2((((int((((int(route.targetY + halfHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - offsetY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), height)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((((sx != tx) or (sy != ty))) and (cost_4((((int((((int(offsetX + (((int(tx * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv(width, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(offsetY + (((int(ty * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv(height, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), borderX, borderY) < 0.0))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var left = (((int(Math.min_2(sx, tx) - 32) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var top = (((int(Math.min_2(sy, ty) - 32) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var cols = (((int(Math.abs_1((((int(tx - sx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 65) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var rows = (((int(Math.abs_1((((int(ty - sy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 65) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((cols < 1) or (rows < 1)) or ((J.jd2l(cols) * rows) > 1000000)):
        return
    var size = (((int(cols * rows) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var start = (((int((((int((((int(((((int(sy - top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * cols) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + sx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var end = (((int((((int((((int(((((int(ty - top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * cols) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + tx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var distances = J.jnewarray(size, 0.0)
    var costs = J.jnewarray(size, 0.0)
    var parent = J.jnewarray(size, 0)
    var visited = J.jnewarray(size, false)
    var queue = PriorityQueue.new().jinit_PriorityQueue_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN132254 = Node_.new().jinit_Node__2(start, 0.0)
    if jexc_pending[0] and JThrowable.pending != null: return
    queue.add_1(jcN132254)
    if jexc_pending[0] and JThrowable.pending != null: return
    while ((not queue.isEmpty_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        var id = queue.remove_0().id
        if jexc_pending[0] and JThrowable.pending != null: return
        if visited[id]:
            continue
        visited[id] = true
        if (id == end):
            break
        var x = J.jrem(id, cols)
        if jexc_pending[0] and JThrowable.pending != null: return
        var y = J.jdiv(id, cols)
        if jexc_pending[0] and JThrowable.pending != null: return
        if true:
            var dy = J.jint(-1)
            while ((dy <= 1)):
                if true:
                    var dx = J.jint(-1)
                    var jfor3 = true
                    while true:
                        if jfor3:
                            jfor3 = false
                        else:
                            dx = J.jint(dx + 1)
                        if not (((dx <= 1))): break
                        if (((((((not diagonal) and ((((int(dx * dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) != 0))) or ((((int(x + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < 0)) or ((((int(x + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= cols)) or ((((int(y + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < 0)) or ((((int(y + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= rows)):
                            continue
                        var next = (((int((((int(id + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + (((int(dy * cols) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        if visited[next]:
                            continue
                        var px = (((int((((int(offsetX + (((int(((((int((((int(x + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv(width, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        var py = (((int((((int(offsetY + (((int(((((int((((int(y + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv(height, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        var cost = cellCost_6(costs, next, px, py, borderX, borderY)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        if (((cost < 0.0) or ((((((int(dx * dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) != 0) and (((cellCost_6(costs, (((int(next - dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(px - (((int(dx * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), py, borderX, borderY) < 0.0) or (cellCost_6(costs, (((int(next - (((int(dy * cols) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), px, (((int(py - (((int(dy * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), borderX, borderY) < 0.0))))))) and not (jexc_pending[0] and JThrowable.pending != null):
                            continue
                        elif jexc_pending[0] and JThrowable.pending != null: return
                        if jexc_pending[0] and JThrowable.pending != null: return
                        var d = (distances[id] + (Math.hypot_2((((int(dx * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(dy * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * cost))
                        if jexc_pending[0] and JThrowable.pending != null: return
                        if ((distances[next] != 0.0) and (distances[next] <= d)):
                            continue
                        distances[next] = d
                        parent[next] = id
                        var jcN133836 = Node_.new().jinit_Node__2(next, (d + Math.hypot_2((((int(((((int((((int((((int(tx - x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(((((int((((int((((int(ty - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
                        if jexc_pending[0] and JThrowable.pending != null: return
                        queue.add_1(jcN133836)
                        if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                dy = J.jint(dy + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if (not visited[end]):
        return
    route.points.add_1([route.targetX, route.targetY])
    if jexc_pending[0] and JThrowable.pending != null: return
    if (end != start):
        if true:
            var v = parent[end]
            while ((v != start)):
                var jrN134350 = route.points
                var jcN134411 = J.jrem(v, cols)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN134510 = J.jdiv(v, cols)
                if jexc_pending[0] and JThrowable.pending != null: return
                jrN134350.add_1([(((int((((int((((int(offsetX + (((int(((((int(jcN134411 + left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv(width, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - halfWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int((((int(offsetY + (((int(((((int(jcN134510 + top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv(height, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - halfHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])
                if jexc_pending[0] and JThrowable.pending != null: return
                v = parent[v]
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    Collections.reverse_1(route.points)
    if jexc_pending[0] and JThrowable.pending != null: return

func findRoute_5(x, y, tx, ty, points):
    var jcN134952 = traversable_2(x, y)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((not jcN134952) or (not traversable_2(tx, ty)))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var path = self.provider_pGDPathMotion.findPath_4((Math.floorDiv_2((((int(x - self.originX_pGDPathMotion) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.cellWidth_pGDPathMotion) + 0.5), (Math.floorDiv_2((((int(y - self.originY_pGDPathMotion) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.cellHeight_pGDPathMotion) + 0.5), (Math.floorDiv_2((((int(tx - self.originX_pGDPathMotion) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.cellWidth_pGDPathMotion) + 0.5), (Math.floorDiv_2((((int(ty - self.originY_pGDPathMotion) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.cellHeight_pGDPathMotion) + 0.5))
    if jexc_pending[0] and JThrowable.pending != null: return
    if (J.jlen(path) == 0):
        return
    if true:
        var i = 3
        while ((i < (((int(J.jlen(path) - 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
            points.add_1([(((int(self.originX_pGDPathMotion + Math.round_f(J.jtofloat(path[i] * J.jtofloat(self.cellWidth_pGDPathMotion)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(self.originY_pGDPathMotion + Math.round_f(J.jtofloat(path[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] * J.jtofloat(self.cellHeight_pGDPathMotion)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])
            if jexc_pending[0] and JThrowable.pending != null: return
            i = (((int(i + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    points.add_1([tx, ty])
    if jexc_pending[0] and JThrowable.pending != null: return

func step_13(layer, milliseconds, cellWidth, cellHeight, diagonal, speed, acceleration, rotate, rotationSpeed, offset, border, offsetX, offsetY):
    var route = self.routes_pGDPathMotion.get_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not self.grids_pGDPathMotion.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.grids_pGDPathMotion.put_2(layer, [Math.max_2(1, cellWidth), Math.max_2(1, cellHeight), (1 if diagonal else 0), border, offsetX, offsetY])
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((route == null) or (milliseconds <= 0)):
        return
    var obj = layer.gdObject
    if route.pending:
        plan_8(route, layer, Math.max_2(1, cellWidth), Math.max_2(1, cellHeight), diagonal, border, offsetX, offsetY)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var seconds = (float(milliseconds) * 0.001)
    var limitSpeed = self.speedLimits_pGDPathMotion.getOrDefault_2(layer, speed)
    if jexc_pending[0] and JThrowable.pending != null: return
    route.speed = (Math.min_2(limitSpeed, (route.speed + (acceleration * seconds))) if (acceleration > 0.0) else limitSpeed)
    if jexc_pending[0] and JThrowable.pending != null: return
    var remaining = (route.speed * seconds)
    while (((route.next < route.points.size_0()) and (remaining > 0.0))) and not (jexc_pending[0] and JThrowable.pending != null):
        var point = route.points.get_1(route.next)
        if jexc_pending[0] and JThrowable.pending != null: return
        var dx = (float(point[0]) - route.x)
        var dy = (float(point[1]) - route.y)
        var distance = Math.hypot_2(dx, dy)
        if jexc_pending[0] and JThrowable.pending != null: return
        if (distance > 0.0):
            route.heading = Math.toDegrees_1(Math.atan2_2(dy, dx))
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if (rotate and (distance > 0.0)):
            var turn = Math.IEEEremainder_2(((route.heading + offset) - route.angle), 360)
            if jexc_pending[0] and JThrowable.pending != null: return
            var limit = (rotationSpeed * seconds)
            route.angle = (route.angle + Math.max_2((-limit), Math.min_2(turn, limit)))
            if jexc_pending[0] and JThrowable.pending != null: return
            obj.setAngle_2(J.jshort(Math.round_1(route.angle)), layer)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if (distance <= remaining):
            route.x = float(point[0])
            route.y = float(point[1])
            remaining = (remaining - distance)
            route.next = J.jint(route.next + 1)
        else:
            var jrN137487 = route.x
            var jcN137503 = (float((dx * remaining)) / distance)
            if jexc_pending[0] and JThrowable.pending != null: return
            route.x = (jrN137487 + jcN137503)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN137546 = route.y
            var jcN137562 = (float((dy * remaining)) / distance)
            if jexc_pending[0] and JThrowable.pending != null: return
            route.y = (jrN137546 + jcN137562)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not J.d_isEmpty_0(route.points))) and not (jexc_pending[0] and JThrowable.pending != null):
        obj.setX_1_int(J.jd2i(Math.round_1(route.x)))
        if jexc_pending[0] and JThrowable.pending != null: return
        obj.setY_1_int(J.jd2i(Math.round_1(route.y)))
        if jexc_pending[0] and JThrowable.pending != null: return
        layer.updatePosition_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((route.next >= route.points.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        self.routes_pGDPathMotion.remove_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
class Navigation extends JObject:
    const jinterfaces_Navigation = " "
    const jclassname_Navigation = "org.allbinary.game.canvas.Navigation"
    
    func jinit_Navigation_0():
        return self
    
class NavigationFactory extends JObject:
    const jinterfaces_NavigationFactory = " "
    const jclassname_NavigationFactory = "org.allbinary.game.canvas.NavigationFactory"
    
    func jinit_NavigationFactory_0():
        return self
    
class GridNavigation extends JObject:
    const jinterfaces_GridNavigation = " Navigation "
    const jclassname_GridNavigation = "org.allbinary.game.canvas.GridNavigation"
    
    func jfields_GridNavigation():
        return self
    
    func jinit_GridNavigation_0():
        super.jinit_JObject_0()
        self.jfields_GridNavigation()
        return self
    
    func findPath_4(startX, startY, endX, endY):
        return J.jnewarray(0, 0.0)
    func findPath_4_float_float_float_float(startX, startY, endX, endY):
        return findPath_4(startX, startY, endX, endY)
class GridNavigationFactory extends JObject:
    const jinterfaces_GridNavigationFactory = " NavigationFactory "
    const jclassname_GridNavigationFactory = "org.allbinary.game.canvas.GridNavigationFactory"
    
    func jfields_GridNavigationFactory():
        return self
    
    func jinit_GridNavigationFactory_0():
        super.jinit_JObject_0()
        self.jfields_GridNavigationFactory()
        return self
    
    func bake_3(cells, columns, rows):
        return GDPathMotion.jget_GRID()
    func bake_3_String_int_int(cells, columns, rows):
        return bake_3(cells, columns, rows)
class Obstacle extends JObject:
    const jinterfaces_Obstacle = " "
    const jclassname_Obstacle = "org.allbinary.game.canvas.Obstacle"
    var objects = null
    var cost = 0.0
    
    func jfields_Obstacle():
        return self
    
    func jinit_Obstacle_2(objects, cost):
        super.jinit_JObject_0()
        self.jfields_Obstacle()
        self.objects = objects
        self.cost = cost
        return self
class Node_ extends JObject:
    const jinterfaces_Node_ = " Comparable "
    const jclassname_Node_ = "org.allbinary.game.canvas.Node"
    var id = 0
    var score = 0.0
    
    func jfields_Node_():
        return self
    
    func jinit_Node__2(id, score):
        super.jinit_JObject_0()
        self.jfields_Node_()
        self.id = id
        self.score = score
        return self
    
    func compareTo_1(other):
        return Double.compare_2(self.score, other.score)
class Route extends JObject:
    const jinterfaces_Route = " "
    const jclassname_Route = "org.allbinary.game.canvas.Route"
    var points = null
    var x = 0.0
    var y = 0.0
    var speed = 0.0
    var angle = 0.0
    var heading = 0.0
    var targetX = 0
    var targetY = 0
    var next = 0
    var pending = true
    var failedRefresh = false
    
    func jfields_Route():
        self.points = ArrayList.new().jinit_ArrayList_0()
        return self
    
    func jinit_Route_3(anyType, x, y):
        super.jinit_JObject_0()
        self.jfields_Route()
        var jcN121287 = anyType.X_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.x = float(jcN121287)
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN121323 = anyType.Y_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.y = float(jcN121323)
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN121359 = anyType.Angle_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.angle = float(jcN121359)
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.targetX = x
        self.targetY = y
        return self

