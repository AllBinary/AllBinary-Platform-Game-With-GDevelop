# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDDungeonGenerator
extends JObject

const jinterfaces_GDDungeonGenerator = " "
const jclassname_GDDungeonGenerator = "org.allbinary.game.canvas.GDDungeonGenerator"
var random_pGDDungeonGenerator = null
var width = 0
var height = 0
var tiles = null
var rooms = null
var steps = 0
var restarts = 0
static var CORRIDOR = J.jint(-1)
static func jget_CORRIDOR():
    return CORRIDOR
static func jset_CORRIDOR(value):
    CORRIDOR = value
    return value
static var FLOOR = J.jint(-2)
static func jget_FLOOR():
    return FLOOR
static func jset_FLOOR(value):
    FLOOR = value
    return value
static var MAX_CELLS = 65536
static func jget_MAX_CELLS():
    return MAX_CELLS
static func jset_MAX_CELLS(value):
    MAX_CELLS = value
    return value

func jfields_GDDungeonGenerator():
    self.rooms = ArrayList.new().jinit_ArrayList_0()
    return self

func jinit_GDDungeonGenerator_3(width, height, random):
    super.jinit_JObject_0()
    self.jfields_GDDungeonGenerator()
    if (((width < 3) or (height < 3)) or (width > J.jdiv(GDDungeonGenerator.MAX_CELLS, height))):
        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1("Invalid dungeon grid"))
        return self
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.width = width
    self.height = height
    self.tiles = J.jnewarray((((int(width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    self.random_pGDDungeonGenerator = random
    return self

func range_2(min, max):
    return (((int(min + self.random_pGDDungeonGenerator.nextInt_1(Math.max_2(1, (((int((((int(max - min) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func free_4(x, y, w, h):
    if true:
        var row = (((int(y - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while ((row <= (((int(y + h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
            if true:
                var col = (((int(x - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                while ((col <= (((int(x + w) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
                    if (self.tiles[(((int((((int(row * self.width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + col) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] != 0):
                        return false
                    col = J.jint(col + 1)
            row = J.jint(row + 1)
    return true

func rooms_9(count, minW, maxW, minH, maxH, attempts, thickness, loop, extra):
    if ((minW > (((int(self.width - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) or (minH > (((int(self.height - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
        return
    if true:
        var attempt = 0
        var jfor2 = true
        while true:
            if jfor2:
                jfor2 = false
            else:
                attempt = J.jint(attempt + 1)
            if not ((((attempt < attempts) and (self.rooms.size_0() < count))) and not (jexc_pending[0] and JThrowable.pending != null)): break
            var w = range_2(Math.max_2(1, minW), Math.min_2((((int(self.width - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), maxW))
            if jexc_pending[0] and JThrowable.pending != null: return
            var h = range_2(Math.max_2(1, minH), Math.min_2((((int(self.height - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), maxH))
            if jexc_pending[0] and JThrowable.pending != null: return
            var x = range_2(1, (((int((((int(self.width - w) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            var y = range_2(1, (((int((((int(self.height - h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((not free_4(x, y, w, h))) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            self.rooms.add_1([x, y, w, h])
            if jexc_pending[0] and JThrowable.pending != null: return
            if true:
                var row = y
                while ((row < (((int(y + h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
                    if true:
                        var col = x
                        while ((col < (((int(x + w) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
                            var jcN125627 = self.rooms.size_0()
                            if jexc_pending[0] and JThrowable.pending != null: return
                            self.tiles[(((int((((int(row * self.width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + col) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = jcN125627
                            if jexc_pending[0] and JThrowable.pending != null: return
                            col = J.jint(col + 1)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    row = J.jint(row + 1)
            if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var size = self.rooms.size_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (size < 2):
        return
    if true:
        var i = 1
        while ((i < size)):
            join_3((((int(i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), i, thickness)
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (loop and (size > 2)):
        join_3((((int(size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0, thickness)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = 0
        while ((i < extra)):
            var start = self.random_pGDDungeonGenerator.nextInt_1(size)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN126320 = range_2(1, (((int(size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN126301 = J.jrem(((((int(start + jcN126320) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), size)
            if jexc_pending[0] and JThrowable.pending != null: return
            join_3(start, jcN126301, thickness)
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func join_3(from, to, thickness):
    var a = self.rooms.get_1(from)
    if jexc_pending[0] and JThrowable.pending != null: return
    var b = self.rooms.get_1(to)
    if jexc_pending[0] and JThrowable.pending != null: return
    var x = (((int(a[0] + J.jdiv(a[2], 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var y = (((int(a[1] + J.jdiv(a[3], 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var targetX = (((int(b[0] + J.jdiv(b[2], 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var targetY = (((int(b[1] + J.jdiv(b[3], 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var horizontal = self.random_pGDDungeonGenerator.nextBoolean_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var size = Math.max_2(1, Math.min_2(thickness, Math.min_2(self.width, self.height)))
    if jexc_pending[0] and JThrowable.pending != null: return
    while (((x != targetX) or (y != targetY))):
        if ((x != targetX) and ((horizontal or (y == targetY)))):
            x = (((int(x + (1 if (x < targetX) else J.jint(-1))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        else:
            y = (((int(y + (1 if (y < targetY) else J.jint(-1))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if true:
            var row = Math.max_2(1, (((int(y - J.jdiv(size, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            while ((row < Math.min_2((((int(self.height - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + J.jdiv(((((int(size + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and not (jexc_pending[0] and JThrowable.pending != null):
                if true:
                    var col = Math.max_2(1, (((int(x - J.jdiv(size, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    while ((col < Math.min_2((((int(self.width - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(x + J.jdiv(((((int(size + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and not (jexc_pending[0] and JThrowable.pending != null):
                        var cell = (((int((((int(row * self.width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + col) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        if (self.tiles[cell] == 0):
                            self.tiles[cell] = GDDungeonGenerator.CORRIDOR
                        col = J.jint(col + 1)
                if jexc_pending[0] and JThrowable.pending != null: return
                row = J.jint(row + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.steps = J.jint(self.steps + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func cave_3(fraction, brush, border):
    var margin = Math.max_2(1, border)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((margin > J.jdiv(((((int(Math.min_2(self.width, self.height) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var target = Math.min_2((((int(((((int(self.width - (((int(2 * margin) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * ((((int(self.height - (((int(2 * margin) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), J.jd2i(Math.round_1((Math.min_2(1, fraction) * float(J.jlen(self.tiles))))))
    if jexc_pending[0] and JThrowable.pending != null: return
    var frontier = J.jnewarray(J.jlen(self.tiles), 0)
    var queued = J.jnewarray(J.jlen(self.tiles), false)
    var center = (((int((((int(J.jdiv(self.height, 2) * self.width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv(self.width, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var head = center
    frontier[0] = head
    queued[head] = true
    var active = 1
    var carved = 0
    var retraced = 0
    var directions = [1, J.jint(-1), self.width, J.jint(-self.width)]
    var size = Math.max_2(1, Math.min_2(brush, Math.min_2(self.width, self.height)))
    if jexc_pending[0] and JThrowable.pending != null: return
    while (((carved < target) and (active > 0))):
        if (retraced >= (((int(size * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
            var index = self.random_pGDDungeonGenerator.nextInt_1(active)
            if jexc_pending[0] and JThrowable.pending != null: return
            head = frontier[index]
            active = J.jint(active - 1)
            var jtemp1 = active
            frontier[index] = frontier[jtemp1]
            if (self.tiles[head] != 0):
                continue
            self.restarts = J.jint(self.restarts + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
        var previous = carved
        var x = J.jrem(head, self.width)
        if jexc_pending[0] and JThrowable.pending != null: return
        var y = J.jdiv(head, self.width)
        if jexc_pending[0] and JThrowable.pending != null: return
        if true:
            var row = Math.max_2(margin, (((int(y - J.jdiv(size, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            while ((row < Math.min_2((((int(self.height - margin) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + J.jdiv(((((int(size + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and not (jexc_pending[0] and JThrowable.pending != null):
                if true:
                    var col = Math.max_2(margin, (((int(x - J.jdiv(size, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jfor10 = true
                    while true:
                        if jfor10:
                            jfor10 = false
                        else:
                            col = J.jint(col + 1)
                        if not (((col < Math.min_2((((int(self.width - margin) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(x + J.jdiv(((((int(size + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and not (jexc_pending[0] and JThrowable.pending != null)): break
                        var cell = (((int((((int(row * self.width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + col) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        if (self.tiles[cell] != 0):
                            continue
                        self.tiles[cell] = GDDungeonGenerator.FLOOR
                        carved = J.jint(carved + 1)
                        for delta in J.jiterable(directions):
                            var next = (((int(cell + delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                            var nx = J.jrem(next, self.width)
                            if jexc_pending[0] and JThrowable.pending != null: return
                            var ny = J.jdiv(next, self.width)
                            if jexc_pending[0] and JThrowable.pending != null: return
                            if ((((((not queued[next]) and (self.tiles[next] == 0)) and (nx >= margin)) and (nx < (((int(self.width - margin) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and (ny >= margin)) and (ny < (((int(self.height - margin) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
                                var jtemp2 = active
                                active = J.jint(active + 1)
                                frontier[jtemp2] = next
                                queued[next] = true
                        if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                row = J.jint(row + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.steps = J.jint(self.steps + 1)
        retraced = ((((int(retraced + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if (previous == carved) else 0)
        var next = (((int(head + directions[self.random_pGDDungeonGenerator.nextInt_1(4)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN130790 = J.jrem(next, self.width)
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((((jcN130790 < margin) or (J.jrem(next, self.width) >= (((int(self.width - margin) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) or (J.jdiv(next, self.width) < margin)) or (J.jdiv(next, self.width) >= (((int(self.height - margin) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
            head = center
            self.restarts = J.jint(self.restarts + 1)
        else:
            head = next
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func neighbors_1(cell):
    var count = 0
    if true:
        var dy = J.jint(-1)
        while ((dy <= 1)):
            if true:
                var dx = J.jint(-1)
                var jfor12 = true
                while true:
                    if jfor12:
                        jfor12 = false
                    else:
                        dx = J.jint(dx + 1)
                    if not (((dx <= 1))): break
                    var x = (((int(J.jrem(cell, self.width) + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if jexc_pending[0] and JThrowable.pending != null: return 0
                    var y = (((int(J.jdiv(cell, self.width) + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if jexc_pending[0] and JThrowable.pending != null: return 0
                    if (((((((dx == 0) and (dy == 0))) or (x < 0)) or (y < 0)) or (x >= self.width)) or (y >= self.height)):
                        continue
                    var adjacent = self.tiles[(((int((((int(y * self.width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
                    if (adjacent != 0):
                        count = J.jint(count + 1)
            if jexc_pending[0] and JThrowable.pending != null: return 0
            dy = J.jint(dy + 1)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return count

func entrance_1(cell):
    return ((self.tiles[cell] == GDDungeonGenerator.CORRIDOR) and (((((self.tiles[(((int(cell - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] > 0) or (self.tiles[(((int(cell + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] > 0)) or (self.tiles[(((int(cell - self.width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] > 0)) or (self.tiles[(((int(cell + self.width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] > 0))))

static func enabled_1(value):
    var jcN132139 = J.s_equalsIgnoreCase_1("yes", value)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return ((jcN132139 or J.s_equalsIgnoreCase_1("true", value)) or J.s_equals_1("1", value))

static func generate_4(call, cave, objects, images):
    var tile = J.jd2i(call.n_1(1))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var width = J.jd2i(call.n_1(2))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var height = J.jd2i(call.n_1(3))
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((((((tile <= 0) or (width < 3)) or (height < 3)) or (width > J.jdiv(GDDungeonGenerator.MAX_CELLS, height))) or (tile > J.jdiv(Integer.MAX_VALUE, Math.max_2(width, height))))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var map = GDDungeonGenerator.new().jinit_GDDungeonGenerator_3(width, height, call.state.instanceRandom)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN132776 = call.p_1((6 if cave else 8))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var layer = GDInstructionOperands.unquote_1(jcN132776)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN132868 = call.p_1((11 if cave else 19))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var clear = GDDungeonGenerator.enabled_1(jcN132868)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var floor = call.p_1(5)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var wall = call.p_1((12 if cave else 20))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN133062 = objects.containsKey_1(floor)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (((not jcN133062) or (((not cave) and (not objects.containsKey_1(call.p_1(6))))))) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if cave:
        var jcN133532 = call.n_1(8)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN133558 = call.n_1(9)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN133589 = call.n_1(10)
        if jexc_pending[0] and JThrowable.pending != null: return false
        map.cave_3(jcN133532, J.jd2i(jcN133558), J.jd2i(jcN133589))
        if jexc_pending[0] and JThrowable.pending != null: return false
    else:
        var jcN133215 = call.n_1(7)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN133246 = call.n_1(9)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN133277 = call.n_1(10)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN133308 = call.n_1(11)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN133339 = call.n_1(12)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN133370 = call.n_1(15)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN133401 = call.n_1(17)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN133446 = call.p_1(16)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN133429 = GDDungeonGenerator.enabled_1(jcN133446)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN133474 = call.n_1(18)
        if jexc_pending[0] and JThrowable.pending != null: return false
        map.rooms_9(J.jd2i(jcN133215), J.jd2i(jcN133246), J.jd2i(jcN133277), J.jd2i(jcN133308), J.jd2i(jcN133339), J.jd2i(jcN133370), J.jd2i(jcN133401), jcN133429, J.jd2i(jcN133474))
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    call.variables.set_3(call.scene, "__DungeonGenerator.StepsTaken", map.steps)
    if jexc_pending[0] and JThrowable.pending != null: return false
    call.variables.set_3(call.scene, "__DungeonGenerator.WalkerRestarts", map.restarts)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var state = call.state
    if state.dungeonLayers.add_1(layer):
        var jrN133917 = call.util
        var jcN133910 = jrN133917.SceneWindowWidth_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN133973 = call.util.SceneWindowHeight_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        state.centerWorldView_3(layer, J.jdiv(((((int((((int(width * tile) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - jcN133910) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2), J.jdiv(((((int((((int(height * tile) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - jcN133973) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2))
        if jexc_pending[0] and JThrowable.pending != null: return false
        var preview = call.numericVariable_2(call.scene, "ZoomTarget")
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (preview > 0.0):
            state.setCameraZoom_2(layer, preview)
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if true:
        var i = 0
        while ((i < map.rooms.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var bounds = map.rooms.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN134267 = objects.get_1(floor)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN134294 = images.get_1(floor)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var room = GDDungeonGenerator.place_8(state, jcN134267, jcN134294, layer, (((int(tile * bounds[0]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(tile * bounds[1]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(tile * bounds[2]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(tile * bounds[3]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return false
            state.variables.set_3(room.gdObject, "__DungeonGenerator.RoomID", (((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return false
            state.variables.set_3(room.gdObject, "__DungeonGenerator.RoomWidth", bounds[2])
            if jexc_pending[0] and JThrowable.pending != null: return false
            state.variables.set_3(room.gdObject, "__DungeonGenerator.RoomHeight", bounds[3])
            if jexc_pending[0] and JThrowable.pending != null: return false
            state.variables.set_3(room.gdObject, "__DungeonGenerator.Visited", true)
            if jexc_pending[0] and JThrowable.pending != null: return false
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if true:
        var cell = 0
        var jfor14 = true
        while true:
            if jfor14:
                jfor14 = false
            else:
                cell = J.jint(cell + 1)
            if not (((cell < J.jlen(map.tiles)))): break
            var kind = map.tiles[cell]
            if (kind > 0):
                continue
            var name = null
            if (kind == GDDungeonGenerator.FLOOR):
                name = floor
            elif (kind == GDDungeonGenerator.CORRIDOR):
                name = call.p_1(6)
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif ((objects.containsKey_1(wall) and (map.neighbors_1(cell) != 0))) and not (jexc_pending[0] and JThrowable.pending != null):
                name = wall
            elif jexc_pending[0] and JThrowable.pending != null: return false
            elif (((not clear) and objects.containsKey_1(call.p_1(4)))) and not (jexc_pending[0] and JThrowable.pending != null):
                name = call.p_1(4)
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            else:
                continue
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN135346 = objects.get_1(name)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN135373 = images.get_1(name)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN135423 = J.jrem(cell, width)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN135461 = J.jdiv(cell, width)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var item = GDDungeonGenerator.place_8(state, jcN135346, jcN135373, layer, (((int(tile * (jcN135423)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(tile * (jcN135461)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), tile, tile)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (kind == GDDungeonGenerator.CORRIDOR):
                var jrN135730 = state.variables
                var jrN135748 = item.gdObject
                var jcN135771 = map.entrance_1(cell)
                if jexc_pending[0] and JThrowable.pending != null: return false
                jrN135730.set_3(jrN135748, "__DungeonGenerator.IsRoomEntrance", (1 if jcN135771 else 0))
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif (((kind == GDDungeonGenerator.FLOOR) and GDDungeonGenerator.enabled_1(call.p_1(13)))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jrN135644 = state.variables
                var jrN135662 = item.gdObject
                var jcN135682 = map.neighbors_1(cell)
                if jexc_pending[0] and JThrowable.pending != null: return false
                jrN135644.set_3(jrN135662, "__DungeonGenerator.Neighbors", jcN135682)
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

static func place_8(state, factory, image, layer, x, y, width, height):
    var jcN136159 = J.s_isEmpty_0(image)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var item = factory.createSized_7(state, x, y, layer, width, height, (GDObject.jget_NO_SHARED_FRAME() if jcN136159 else state.worldImage_1(image)))
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    item.setTextGeometry_2(width, height)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN136299 = state.cameraZoom_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    item.viewZoom = jcN136299
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN136351 = state.cameraLeft_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    item.viewOriginX = jcN136351
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN136403 = state.cameraTop_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    item.viewOriginY = jcN136403
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return item

