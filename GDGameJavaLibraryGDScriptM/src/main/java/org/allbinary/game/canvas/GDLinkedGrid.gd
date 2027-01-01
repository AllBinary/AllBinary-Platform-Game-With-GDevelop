# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDLinkedGrid
extends JObject

const jinterfaces_GDLinkedGrid = " "
const jclassname_GDLinkedGrid = "org.allbinary.game.canvas.GDLinkedGrid"
static var DISTANCE = "__linkTools.weightSum"
static func jget_DISTANCE():
    return DISTANCE
static func jset_DISTANCE(value):
    DISTANCE = value
    return value

func jfields_GDLinkedGrid():
    return self

func jinit_GDLinkedGrid_0():
    super.jinit_JObject_0()
    self.jfields_GDLinkedGrid()
    pass
    return self

static func enqueue_2(open, node):
    var left = 0
    var right = open.size_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    while ((left < right)):
        var middle = J.jdiv(((((int(left + right) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)
        var current = open.get_1(middle)
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((current.cost < node.cost) or (((current.cost == node.cost) and (current.depth < node.depth)))):
            right = middle
        else:
            left = (((int(middle + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    open.add_2(left, node)
    if jexc_pending[0] and JThrowable.pending != null: return

static func pathAction_2(data, operation):
    var jcN128512 = data.p_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return false
    data.collect_2(jcN128512, data.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var terrain = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var destinations = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1(operation, "MoveTo"):
        var jcN128723 = data.p_1(2)
        if jexc_pending[0] and JThrowable.pending != null: return false
        data.collect_2(jcN128723, terrain)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN128777 = data.p_1(3)
        if jexc_pending[0] and JThrowable.pending != null: return false
        data.collect_2(jcN128777, destinations)
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var result = false
    if true:
        data.selected = 0
        var jfor1 = true
        while true:
            if jfor1:
                jfor1 = false
            else:
                data.selected = J.jint(data.selected + 1)
            if not (((data.selected < data.selection.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
            var actor = data.selection.get_1(data.selected)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if actor.isDestroyed_0():
                continue
            if jexc_pending[0] and JThrowable.pending != null: return false
            if J.s_equals_1(operation, "MoveTo"):
                var motion = Motion.new().jinit_Motion_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN129102 = data.p_1(4)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN129085 = data.text_1(jcN129102)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if (motion.route_5(data, actor, terrain, destinations, jcN129085)) and not (jexc_pending[0] and JThrowable.pending != null):
                    data.state.linkMotion.put_2(actor, motion)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    result = true
                elif jexc_pending[0] and JThrowable.pending != null: return false
                else:
                    data.state.linkMotion.remove_1(actor)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                continue
            if jexc_pending[0] and JThrowable.pending != null: return false
            var motion = data.state.linkMotion.get_1(actor)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (motion == null):
                continue
            if J.s_equals_1(operation, "ForgetPath"):
                data.state.linkMotion.remove_1(actor)
                if jexc_pending[0] and JThrowable.pending != null: return false
                result = true
            elif ((((J.s_equals_1(operation, "HasReachedNode") and motion.atNode) or (J.s_equals_1(operation, "HasReachedDestination") and motion.arrived_0())) or (J.s_equals_1(operation, "IsMoving") and motion.moving_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
                result = true
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return result

static func reach_3(data, node, weighted):
    var matches = data.state.picks_1(node)
    if jexc_pending[0] and JThrowable.pending != null: return false
    matches.reset_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var candidates = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN130024 = data.p_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    data.collectScene_2(jcN130024, candidates)
    if jexc_pending[0] and JThrowable.pending != null: return false
    for layer in J.jiterable(candidates):
        matches.consider_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN130158 = data.p_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    data.collect_2(jcN130158, candidates)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var available = IdentityHashMap.new().jinit_IdentityHashMap_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    for layer in J.jiterable(candidates):
        if ((not layer.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            available.put_2(layer, true)
            if jexc_pending[0] and JThrowable.pending != null: return false
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var targets = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN130466 = data.p_1(2)
    if jexc_pending[0] and JThrowable.pending != null: return false
    data.collect_2(jcN130466, targets)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN130507 = targets.isEmpty_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((jcN130507 or available.isEmpty_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var initial = (data.text_1(data.p_1(3)) if weighted else "")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var limit = data.n_1((4 if weighted else 3))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN130752 = data.p_1((5 if weighted else 4))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var costClass = data.text_1(jcN130752)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var maxDepth = (data.n_1(6) if weighted else float(Integer.MAX_VALUE))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var skipFirst = (weighted and ((J.s_equalsIgnoreCase_1("yes", data.p_1(7)) or J.s_equalsIgnoreCase_1("true", data.p_1(7)))))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var path = (J.jstrs("linktools_Cost.") + J.jstrs(costClass))
    var open = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    for target in J.jiterable(targets):
        if target.isDestroyed_0():
            continue
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN131187 = J.s_isEmpty_0(initial)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var start = (float(0) if jcN131187 else data.numericVariable_2(target.gdObject, initial))
        if jexc_pending[0] and JThrowable.pending != null: return false
        data.variables.set_3(target.gdObject, GDLinkedGrid.DISTANCE, start)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN131362 = Node_.new().jinit_Node__3(target, start, 0)
        if jexc_pending[0] and JThrowable.pending != null: return false
        GDLinkedGrid.enqueue_2(open, jcN131362)
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var found = false
    while ((not open.isEmpty_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN131515 = open.size_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var current = open.remove_1((((int(jcN131515 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (float(current.depth) >= maxDepth):
            continue
        var links = current.layer.linkedGDGameLayerList
        if true:
            var i = 0
            var jfor2 = true
            while true:
                if jfor2:
                    jfor2 = false
                else:
                    i = J.jint(i + 1)
                if not (((i < links.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
                var next = links.get_1(i)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if ((not available.containsKey_1(next))) and not (jexc_pending[0] and JThrowable.pending != null):
                    continue
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN131793 = J.s_isEmpty_0(costClass)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if (((not jcN131793) and (not data.variables.has_2(next.gdObject, path)))) and not (jexc_pending[0] and JThrowable.pending != null):
                    continue
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN131899 = J.s_isEmpty_0(costClass)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var terrain = (float(1) if jcN131899 else data.numericVariable_2(next.gdObject, path))
                if jexc_pending[0] and JThrowable.pending != null: return false
                var cost = (terrain if ((terrain == 0.0) or weighted) else float(1))
                if ((current.cost + cost) > limit):
                    continue
                var sum = (current.cost if (skipFirst and (current.depth == 0)) else (current.cost + cost))
                available.remove_1(next)
                if jexc_pending[0] and JThrowable.pending != null: return false
                matches.include_1(next)
                if jexc_pending[0] and JThrowable.pending != null: return false
                found = true
                data.variables.set_3(next.gdObject, GDLinkedGrid.DISTANCE, sum)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN132410 = Node_.new().jinit_Node__3(next, sum, (((int(current.depth + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return false
                GDLinkedGrid.enqueue_2(open, jcN132410)
                if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return found

static func snap_1(data):
    var width = data.n_1(2)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var height = data.n_1(3)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (not (((width > 0.0) and (height > 0.0)))):
        return false
    var offsetX = data.n_1(4)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var offsetY = data.n_1(5)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN132982 = data.p_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    data.collect_2(jcN132982, data.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    for layer in J.jiterable(data.selection):
        if layer.isDestroyed_0():
            continue
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN133091 = layer.gdObject.X_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var x = (float(((float(jcN133091) - offsetX))) / width)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN133175 = layer.gdObject.Y_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var y = (float(((float(jcN133175) - offsetY))) / height)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var col = Math.round_1((2.0 * x))
        if jexc_pending[0] and JThrowable.pending != null: return false
        var row = Math.round_1((2.0 * y))
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (J.jlrem(((col + row)), 2) != 0):
            var dx = (x - (float(col) * 0.5))
            var dy = (y - (float(row) * 0.5))
            if ((Math.abs_1(dx) > Math.abs_1(dy))) and not (jexc_pending[0] and JThrowable.pending != null):
                col = (col + (1 if (dx > 0.0) else J.jint(-1)))
            elif jexc_pending[0] and JThrowable.pending != null: return false
            else:
                row = (row + (1 if (dy > 0.0) else J.jint(-1)))
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN133861 = layer.getZP_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        layer.setPosition_3(J.jd2i(Math.round_1((offsetX + ((float(col) * 0.5) * width)))), J.jd2i(Math.round_1((offsetY + ((float(row) * 0.5) * height)))), jcN133861)
        if jexc_pending[0] and JThrowable.pending != null: return false
        layer.updateGDObject_1(0)
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

static func linkIsometric_1(data):
    var width = data.n_1(3)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var height = data.n_1(4)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (not (((width > 0.0) and (height > 0.0)))):
        return false
    var jcN134236 = data.p_1(5)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN134223 = J.s_equalsIgnoreCase_1("yes", jcN134236)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var diagonal = (jcN134223 or J.s_equalsIgnoreCase_1("true", data.p_1(5)))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var neighbors = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN134391 = data.p_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    data.collect_2(jcN134391, data.selection)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN134453 = data.p_1(2)
    if jexc_pending[0] and JThrowable.pending != null: return false
    data.collect_2(jcN134453, neighbors)
    if jexc_pending[0] and JThrowable.pending != null: return false
    for source in J.jiterable(data.selection):
        if source.isDestroyed_0():
            continue
        if jexc_pending[0] and JThrowable.pending != null: return false
        for neighbor in J.jiterable(neighbors):
            if ((J.jsame(source, neighbor) or neighbor.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jrN134635 = source.gdObject
            var jcN134628 = jrN134635.X_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN134652 = neighbor.gdObject.X_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var x = float(Math.abs_1((((int(jcN134628 - jcN134652) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jrN134737 = source.gdObject
            var jcN134730 = jrN134737.Y_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN134754 = neighbor.gdObject.Y_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var y = float(Math.abs_1((((int(jcN134730 - jcN134754) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN134800 = GDLinkedGrid.inCell_4((x - (width * 0.5)), (y - (height * 0.5)), width, height)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((jcN134800 or ((diagonal and ((GDLinkedGrid.inCell_4((x - width), y, width, height) or GDLinkedGrid.inCell_4(x, (y - height), width, height))))))) and not (jexc_pending[0] and JThrowable.pending != null):
                GDInstruction.link_2(source, neighbor)
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

static func inCell_4(x, y, width, height):
    var jcN135274 = (float(Math.abs_1(x)) / width)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return ((jcN135274 + (float(Math.abs_1(y)) / height)) < 0.5)
class Node_ extends JObject:
    const jinterfaces_Node_ = " "
    const jclassname_Node_ = "org.allbinary.game.canvas.Node"
    var layer = null
    var cost = 0.0
    var depth = 0
    
    func jfields_Node_():
        return self
    
    func jinit_Node__3(layer, cost, depth):
        super.jinit_JObject_0()
        self.jfields_Node_()
        self.layer = layer
        self.cost = cost
        self.depth = depth
        return self
class Motion extends JObject:
    const jinterfaces_Motion = " "
    const jclassname_Motion = "org.allbinary.game.canvas.Motion"
    var path_pMotion = null
    var next_pMotion = 0
    var x_pMotion = 0.0
    var y_pMotion = 0.0
    var speed_pMotion = 0.0
    var atNode = false
    
    func jfields_Motion():
        self.path_pMotion = ArrayList.new().jinit_ArrayList_0()
        return self
    
    func jinit_Motion_0():
        super.jinit_JObject_0()
        self.jfields_Motion()
        return self
    
    func moving_0():
        return (self.next_pMotion < self.path_pMotion.size_0())
    
    func arrived_0():
        return (self.atNode and (not moving_0()))
    
    func route_5(data, actor, terrain, destinations, costClass):
        self.path_pMotion.clear_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.next_pMotion = 0
        self.atNode = false
        self.speed_pMotion = 0.0
        var jcN124914 = actor.gdObject.X_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.x_pMotion = float(jcN124914)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN124958 = actor.gdObject.Y_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.y_pMotion = float(jcN124958)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var toward = IdentityHashMap.new().jinit_IdentityHashMap_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var available = IdentityHashMap.new().jinit_IdentityHashMap_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        for cell in J.jiterable(terrain):
            if ((not cell.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                available.put_2(cell, true)
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        var open = ArrayList.new().jinit_ArrayList_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        for destination in J.jiterable(destinations):
            if ((not destination.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN125362 = Node_.new().jinit_Node__3(destination, 0.0, 0)
                if jexc_pending[0] and JThrowable.pending != null: return false
                open.add_1(jcN125362)
                if jexc_pending[0] and JThrowable.pending != null: return false
                available.remove_1(destination)
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        var field = (J.jstrs("linktools_Cost.") + J.jstrs(costClass))
        while (((not open.isEmpty_0()) and (not toward.containsKey_1(actor)))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN125569 = open.size_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var current = open.remove_1((((int(jcN125569 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var linked = current.layer.linkedGDGameLayerList
            if true:
                var i = 0
                var jfor0 = true
                while true:
                    if jfor0:
                        jfor0 = false
                    else:
                        i = J.jint(i + 1)
                    if not (((i < linked.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
                    var adjacent = linked.get_1(i)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    if J.jsame(adjacent, actor):
                        toward.put_2(actor, current.layer)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                        break
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    if ((available.remove_1(adjacent) == null)) and not (jexc_pending[0] and JThrowable.pending != null):
                        continue
                    elif jexc_pending[0] and JThrowable.pending != null: return false
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN125889 = J.s_isEmpty_0(costClass)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    if (((not jcN125889) and (not data.variables.has_2(adjacent.gdObject, field)))) and not (jexc_pending[0] and JThrowable.pending != null):
                        continue
                    elif jexc_pending[0] and JThrowable.pending != null: return false
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN125995 = J.s_isEmpty_0(costClass)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var weight = (float(1) if jcN125995 else data.numericVariable_2(adjacent.gdObject, field))
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    toward.put_2(adjacent, current.layer)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    var jcN126146 = Node_.new().jinit_Node__3(adjacent, (current.cost + weight), (((int(current.depth + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    GDLinkedGrid.enqueue_2(open, jcN126146)
                    if jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        var step = actor
        while (toward.containsKey_1(step)) and not (jexc_pending[0] and JThrowable.pending != null):
            var destination = toward.get_1(step)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jrN126483 = destination.gdObject
            var jcN126476 = jrN126483.X_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN126500 = step.gdObject.X_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (((jcN126476 != jcN126500) or (destination.gdObject.Y_0() != step.gdObject.Y_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jrN126626 = destination.gdObject
                var jcN126619 = jrN126626.X_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN126643 = destination.gdObject.Y_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                self.path_pMotion.add_1([jcN126619, jcN126643])
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            step = destination
        if jexc_pending[0] and JThrowable.pending != null: return false
        return moving_0()
    
    func step_7(actor, millis, acceleration, maximum, rotate, rotationSpeed, offset):
        if ((not moving_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var dt = (float(float(millis)) / 1000.0)
        self.speed_pMotion = Math.min_2(maximum, (self.speed_pMotion + (acceleration * dt)))
        if jexc_pending[0] and JThrowable.pending != null: return
        var target = self.path_pMotion.get_1(self.next_pMotion)
        if jexc_pending[0] and JThrowable.pending != null: return
        var dx = (float(target[0]) - self.x_pMotion)
        var dy = (float(target[1]) - self.y_pMotion)
        var remaining = Math.hypot_2(dx, dy)
        if jexc_pending[0] and JThrowable.pending != null: return
        var travel = (self.speed_pMotion * dt)
        self.atNode = (remaining <= travel)
        if self.atNode:
            self.x_pMotion = float(target[0])
            self.y_pMotion = float(target[1])
            self.next_pMotion = J.jint(self.next_pMotion + 1)
            if ((not moving_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                self.speed_pMotion = 0.0
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
        else:
            var jcN127477 = (float((dx * travel)) / remaining)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.x_pMotion = (self.x_pMotion + jcN127477)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN127531 = (float((dy * travel)) / remaining)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.y_pMotion = (self.y_pMotion + jcN127531)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if rotate:
            var heading = (Math.toDegrees_1(Math.atan2_2(dy, dx)) + offset)
            if jexc_pending[0] and JThrowable.pending != null: return
            var angle = float(actor.gdObject.Angle_0())
            if jexc_pending[0] and JThrowable.pending != null: return
            var turn = Math.IEEEremainder_2((heading - angle), 360)
            if jexc_pending[0] and JThrowable.pending != null: return
            var maxTurn = (rotationSpeed * dt)
            actor.gdObject.setAngle_2(J.jshort(Math.round_1((angle + Math.max_2((-maxTurn), Math.min_2(maxTurn, turn))))), actor)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN128257 = actor.getZP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        actor.setPosition_3(J.jd2i(Math.round_1(self.x_pMotion)), J.jd2i(Math.round_1(self.y_pMotion)), jcN128257)
        if jexc_pending[0] and JThrowable.pending != null: return
        actor.updateGDObject_1(0)
        if jexc_pending[0] and JThrowable.pending != null: return

