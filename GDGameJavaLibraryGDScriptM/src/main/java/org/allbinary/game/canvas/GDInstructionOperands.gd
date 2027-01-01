# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDInstructionOperands
extends JObject

const jinterfaces_GDInstructionOperands = " "
const jclassname_GDInstructionOperands = "org.allbinary.game.canvas.GDInstructionOperands"
var scene = null
var game = null
var state = null
var variables = null
var util = null
var arguments = null
var selection = null
var other_pGDInstructionOperands = null
var context = null
var selected = 0
var nearestNode = J.jint(-1)
var instanceFilters = null
var pointerSource = false
var pointerSelection = ""
var countLayers_pGDInstructionOperands = null
var positionFilters_pGDInstructionOperands = null
var pointOffsetX = 0
var pointOffsetY = 0
static var RANKS_PER_SUIT = 13
static func jget_RANKS_PER_SUIT():
    jclinit_GDInstructionOperands()
    return RANKS_PER_SUIT
static func jset_RANKS_PER_SUIT(value):
    jclinit_GDInstructionOperands()
    RANKS_PER_SUIT = value
    return value
static var SUITS = 4
static func jget_SUITS():
    jclinit_GDInstructionOperands()
    return SUITS
static func jset_SUITS(value):
    jclinit_GDInstructionOperands()
    SUITS = value
    return value
static var GRID_NEIGHBORS = "__Minesweeper.Neighbors"
static func jget_GRID_NEIGHBORS():
    jclinit_GDInstructionOperands()
    return GRID_NEIGHBORS
static func jset_GRID_NEIGHBORS(value):
    jclinit_GDInstructionOperands()
    GRID_NEIGHBORS = value
    return value
static var NO_FILTERS = null
static func jget_NO_FILTERS():
    jclinit_GDInstructionOperands()
    return NO_FILTERS
static func jset_NO_FILTERS(value):
    jclinit_GDInstructionOperands()
    NO_FILTERS = value
    return value

static var jclinitstate_GDInstructionOperands = false
static func jclinit_GDInstructionOperands():
    if jclinitstate_GDInstructionOperands:
        return
    jclinitstate_GDInstructionOperands = true
    NO_FILTERS = J.jnewarray(0, 0)

func jfields_GDInstructionOperands():
    self.util = GDUtil.getInstance_0()
    self.arguments = HashMap.new().jinit_HashMap_0()
    self.selection = ArrayList.new().jinit_ArrayList_0()
    self.other_pGDInstructionOperands = ArrayList.new().jinit_ArrayList_0()
    self.context = J.jnewarray(0, null)
    self.instanceFilters = GDInstructionOperands.NO_FILTERS
    self.countLayers_pGDInstructionOperands = ArrayList.new().jinit_ArrayList_0()
    self.positionFilters_pGDInstructionOperands = ArrayList.new().jinit_ArrayList_0()
    return self

static func cardColor_1(id):
    jclinit_GDInstructionOperands()
    return ("Red" if (id <= float((((int((((int(2 * GDInstructionOperands.RANKS_PER_SUIT) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) else "Black")

func cardId_2(layer, behavior):
    var path = (J.jstrs((J.jstrs("__behavior.") + J.jstrs(behavior))) + J.jstrs(".CardId"))
    if ((not self.variables.has_2(layer.gdObject, path))) and not (jexc_pending[0] and JThrowable.pending != null):
        return 0.0
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return numericVariable_2(layer.gdObject, path)

func setCardId_3(layer, behavior, id):
    self.variables.set_3(layer.gdObject, (J.jstrs((J.jstrs("__behavior.") + J.jstrs(behavior))) + J.jstrs(".CardId")), id)
    if jexc_pending[0] and JThrowable.pending != null: return

static func cardNumber_2(id, member):
    jclinit_GDInstructionOperands()
    if J.s_equals_1("Value", member):
        return J.jfrem(id, float(GDInstructionOperands.RANKS_PER_SUIT))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.s_equals_1("SuiteId", member):
        var jcN130848 = (float(id) / float(GDInstructionOperands.RANKS_PER_SUIT))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        return Math.floor_1(jcN130848)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.s_equals_1("Id", member):
        return id
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs("Unknown card property ") + J.jstrs(member))))
    return 0.0

func checkCard_4(layer, type, behavior, expression):
    var id = cardId_2(layer, behavior)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_endsWith_1(type, "::CheckColor"):
        var jcN131139 = GDInstructionOperands.cardColor_1(id)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN131168 = text_1(expression)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return J.s_equals_1(jcN131139, jcN131168)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN131249 = J.s_lastIndexOf_1(type, "::Check")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN131228 = J.s_substring_1(type, (((int(jcN131249 + 7) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN131203 = GDInstructionOperands.cardNumber_2(id, jcN131228)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (jcN131203 == number_1(expression))

func sourceLayer_1(candidates):
    if self.pointerSource:
        for candidate in J.jiterable(candidates):
            var jcN132115 = self.util.MouseX_0()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN132134 = self.util.MouseY_0()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if (self.state.overPointer_3(candidate, jcN132115, jcN132134)) and not (jexc_pending[0] and JThrowable.pending != null):
                return candidate
            elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (((self.nearestNode >= 0) and self.state.nearestByNode.containsKey_1(self.nearestNode))) and not (jexc_pending[0] and JThrowable.pending != null):
        var nearest = self.state.nearestByNode.get_1(self.nearestNode)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if candidates.contains_1(nearest):
            return nearest
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN132443 = self.selection.size_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (((self.selected < jcN132443) and candidates.contains_1(self.selection.get_1(self.selected)))) and not (jexc_pending[0] and JThrowable.pending != null):
        return self.selection.get_1(self.selected)
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    for candidate in J.jiterable(self.context):
        if (((candidate != null) and candidates.contains_1(candidate))) and not (jexc_pending[0] and JThrowable.pending != null):
            return candidate
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return candidates.get_1(0)

func addPositionFilter_5(target, horizontal, op, threshold, inverted):
    var jcN133352 = PositionFilter.new().jinit_PositionFilter_5(target, horizontal, op, threshold, inverted)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.positionFilters_pGDInstructionOperands.add_1(jcN133352)
    if jexc_pending[0] and JThrowable.pending != null: return

func pickedCount_2(target, candidates):
    if self.positionFilters_pGDInstructionOperands.isEmpty_0():
        return candidates.size_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var count = 0
    for candidate in J.jiterable(candidates):
        var picked = true
        for filter in J.jiterable(self.positionFilters_pGDInstructionOperands):
            if J.d_equals_1(filter.target, target):
                var position = float((candidate.gdObject.X_0() if filter.horizontal else candidate.gdObject.Y_0()))
                if jexc_pending[0] and JThrowable.pending != null: return 0
                var jrN133811 = filter.inverted
                var jrN133852 = filter.op
                var jcN133868 = number_1(filter.threshold)
                if jexc_pending[0] and JThrowable.pending != null: return 0
                if ((jrN133811 == GDInstructionOperands.compare_3(position, jrN133852, jcN133868))) and not (jexc_pending[0] and JThrowable.pending != null):
                    picked = false
                    break
                elif jexc_pending[0] and JThrowable.pending != null: return 0
                if jexc_pending[0] and JThrowable.pending != null: return 0
            if jexc_pending[0] and JThrowable.pending != null: return 0
        if jexc_pending[0] and JThrowable.pending != null: return 0
        if picked:
            count = J.jint(count + 1)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return count

func countInstances_2(target, picked):
    if picked:
        collect_2(target, self.countLayers_pGDInstructionOperands)
        if jexc_pending[0] and JThrowable.pending != null: return 0
    else:
        collectScene_2(target, self.countLayers_pGDInstructionOperands)
        if jexc_pending[0] and JThrowable.pending != null: return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (pickedCount_2(target, self.countLayers_pGDInstructionOperands) if picked else self.countLayers_pGDInstructionOperands.size_0())

func jinit_GDInstructionOperands_2(scene, game):
    jclinit_GDInstructionOperands()
    super.jinit_JObject_0()
    self.jfields_GDInstructionOperands()
    self.scene = scene
    self.game = game
    self.state = scene.instructions
    self.variables = self.state.variables
    return self

func collect_2(name, list):
    collectScene_2(name, list)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN134648 = J.s_isEmpty_0(self.pointerSelection)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((not jcN134648) and J.s_equals_1(self.pointerSelection, name))) and not (jexc_pending[0] and JThrowable.pending != null):
        if true:
            var n = (((int(list.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return
            while ((n >= 0)):
                var jcN134739 = list.get_1(n)
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN134766 = self.util.MouseX_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN134785 = self.util.MouseY_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                if ((not self.state.overPointer_3(jcN134739, jcN134766, jcN134785))) and not (jexc_pending[0] and JThrowable.pending != null):
                    list.remove_1(n)
                    if jexc_pending[0] and JThrowable.pending != null: return
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                n = J.jint(n - 1)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    for node in J.jiterable(self.instanceFilters):
        var jcN134950 = self.state.picks_1(node)
        if jexc_pending[0] and JThrowable.pending != null: return
        jcN134950.restrict_1(list)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func copyGridFields_3(source, target, fields):
    if (((((source == null) or (target == null)) or source.isDestroyed_0()) or target.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    for field in J.jiterable(fields):
        if ((not J.d_equals_1(source.gdObject.name, field[0]))) and not (jexc_pending[0] and JThrowable.pending != null):
            continue
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        var path = field[1]
        var jcN135371 = self.variables.has_2(source.gdObject, path)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var value = (self.variables.get_2(source.gdObject, path) if jcN135371 else field[2])
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.variables.set_3(target.gdObject, path, value)
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

func collectScene_2(name, list):
    list.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if self.state.releasedGroups.containsKey_1(name):
        var picked = self.state.releasedGroups.get_1(name)
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((not picked.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            list.add_1(picked)
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.variables.collect_3(self.scene, name, list)
    if jexc_pending[0] and JThrowable.pending != null: return
    if list.isEmpty_0():
        self.variables.collect_3(self.game, name, list)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func owner_1(path):
    var dot = J.s_indexOf_1(path, 46)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var bracket = J.s_indexOf_1(path, 91)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var end = (dot if (bracket < 0) else (bracket if (dot < 0) else Math.min_2(dot, bracket)))
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var root = (path if (end < 0) else J.s_substring_2(path, 0, end))
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN136499 = self.variables.has_2(self.scene, root)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (((not jcN136499) and self.variables.has_2(self.game, root))) and not (jexc_pending[0] and JThrowable.pending != null):
        return self.game
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self.scene

static func unquote_1(value):
    jclinit_GDInstructionOperands()
    var jcN136697 = J.s_length_0(value)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if ((((jcN136697 >= 2) and J.s_startsWith_1(value, "\"")) and J.s_endsWith_1(value, "\""))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN136814 = J.s_length_0(value)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var literal = J.s_substring_2(value, 1, (((int(jcN136814 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if ((J.s_indexOf_1(literal, 92) < 0)) and not (jexc_pending[0] and JThrowable.pending != null):
            return literal
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var text = StringBuilder.new().jinit_StringBuilder_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if true:
            var i = 0
            while ((i < J.s_length_0(literal))) and not (jexc_pending[0] and JThrowable.pending != null):
                var ch = J.s_charAt_1(literal, i)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if (((ch == 92) and ((((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < J.s_length_0(literal)))) and not (jexc_pending[0] and JThrowable.pending != null):
                    i = J.jint(i + 1)
                    var jtemp3 = i
                    var escaped = J.s_charAt_1(literal, jtemp3)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    if ((escaped != 92) and (escaped != 34)):
                        text.append_1(J.jcharstr(92))
                        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    text.append_1(J.jcharstr(escaped))
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                else:
                    text.append_1(J.jcharstr(ch))
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                i = J.jint(i + 1)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return J.d_toString_0(text)
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return value

static func compare_3(left, op, right):
    jclinit_GDInstructionOperands()
    var jsw0 = op
    var jfall0 = false
    while true:
        if jfall0 or jsw0 == "=":
            jfall0 = true
        if jfall0 or jsw0 == "==":
            jfall0 = true
            return (left == right)
        if jfall0 or jsw0 == "!=":
            jfall0 = true
        if jfall0 or jsw0 == "<>":
            jfall0 = true
            return (left != right)
        if jfall0 or jsw0 == "<":
            jfall0 = true
            return (left < right)
        if jfall0 or jsw0 == "<=":
            jfall0 = true
            return (left <= right)
        if jfall0 or jsw0 == ">":
            jfall0 = true
            return (left > right)
        if jfall0 or jsw0 == ">=":
            jfall0 = true
            return (left >= right)
        if jfall0 or not (jsw0 in ["=", "==", "!=", "<>", "<", "<=", ">", ">="]):
            jfall0 = true
            JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs("Comparison ") + J.jstrs(op))))
            return false
        break
    if jexc_pending[0] and JThrowable.pending != null: return false

func expressionProperty_2(anyType, name):
    return GDInstructionOperands.property_2(anyType, name)

static func halfExtent_2(anyType, horizontal):
    jclinit_GDInstructionOperands()
    var width = float((anyType.width if horizontal else anyType.height))
    var height = float((anyType.height if horizontal else anyType.width))
    var angle = J.jrem(anyType.Angle_0(), 180)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if (angle == 0):
        return (width * 0.5)
    if ((Math.abs_1(angle) == 90)) and not (jexc_pending[0] and JThrowable.pending != null):
        return (height * 0.5)
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var radians = Math.toRadians_1(float(angle))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return ((((Math.abs_1(Math.cos_1(radians)) * width) + (Math.abs_1(Math.sin_1(radians)) * height))) * 0.5)

static func edgeCoordinate_2(layer, side):
    jclinit_GDInstructionOperands()
    var jcN138652 = J.s_equals_1("BoundingBoxLeft", side)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var horizontal = (jcN138652 or J.s_equals_1("BoundingBoxRight", side))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN138718 = GDInstructionOperands.property_2(layer.gdObject, side)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return (jcN138718 - ((layer.spriteOriginX_0() if horizontal else layer.spriteOriginY_0())))

static func movingCenter_2(layer, horizontal):
    jclinit_GDInstructionOperands()
    var origin = (layer.spriteOriginX_0() if horizontal else layer.spriteOriginY_0())
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if (origin == 0):
        return GDInstructionOperands.property_2(layer.gdObject, ("BoundingBoxCenterX" if horizontal else "BoundingBoxCenterY"))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return ((((float(layer.gdObject.X_0()) + (float(layer.gdObject.width) * 0.5)) if horizontal else (float(layer.gdObject.Y_0()) + (float(layer.gdObject.height) * 0.5)))) - float(origin))

static func distanceToClosestEdge_2(center, moving):
    jclinit_GDInstructionOperands()
    var x = GDInstructionOperands.movingCenter_2(moving, true)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var y = GDInstructionOperands.movingCenter_2(moving, false)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var left = GDInstructionOperands.edgeCoordinate_2(center, "BoundingBoxLeft")
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var right = GDInstructionOperands.edgeCoordinate_2(center, "BoundingBoxRight")
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var top = GDInstructionOperands.edgeCoordinate_2(center, "BoundingBoxTop")
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var bottom = GDInstructionOperands.edgeCoordinate_2(center, "BoundingBoxBottom")
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if ((((x >= left) and (x <= right)) and (y >= top)) and (y <= bottom)):
        return Math.min_2(Math.min_2((x - left), (right - x)), Math.min_2((y - top), (bottom - y)))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return Math.hypot_2((x - Math.max_2(left, Math.min_2(right, x))), (y - Math.max_2(top, Math.min_2(bottom, y))))

func rectangleObjects_1(name):
    if (J.jinstanceof(self.arguments.get_1(name), "GDGameLayer")) and not (jexc_pending[0] and JThrowable.pending != null):
        self.other_pGDInstructionOperands.clear_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN140293 = self.arguments.get_1(name)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.other_pGDInstructionOperands.add_1(jcN140293)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    else:
        collect_2(name, self.other_pGDInstructionOperands)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

static func property_2(anyType, name):
    jclinit_GDInstructionOperands()
    var jsw1 = name
    var jfall1 = false
    while true:
        if jfall1 or jsw1 == "Opacity":
            jfall1 = true
            return float(anyType.opacity)
        if jfall1 or jsw1 == "CurrentTime":
            jfall1 = true
            return anyType.video.time_0()
        if jfall1 or jsw1 == "Duration":
            jfall1 = true
            return anyType.video.duration_0()
        if jfall1 or jsw1 == "Volume":
            jfall1 = true
            return anyType.video.volume_0()
        if jfall1 or jsw1 == "PlaybackSpeed":
            jfall1 = true
            return 1.0
        if jfall1 or jsw1 == "Width":
            jfall1 = true
            return float(anyType.width)
        if jfall1 or jsw1 == "Height":
            jfall1 = true
            return float(anyType.height)
        if jfall1 or jsw1 == "X":
            jfall1 = true
            return float(anyType.X_0())
        if jfall1 or jsw1 == "Y":
            jfall1 = true
            return float(anyType.Y_0())
        if jfall1 or jsw1 == "BoundingBoxLeft":
            jfall1 = true
            var jcN140775 = anyType.X_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return ((float(jcN140775) + (float(anyType.width) * 0.5)) - GDInstructionOperands.halfExtent_2(anyType, true))
        if jfall1 or jsw1 == "BoundingBoxTop":
            jfall1 = true
            var jcN140877 = anyType.Y_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return ((float(jcN140877) + (float(anyType.height) * 0.5)) - GDInstructionOperands.halfExtent_2(anyType, false))
        if jfall1 or jsw1 == "CenterX":
            jfall1 = true
        if jfall1 or jsw1 == "BoundingBoxCenterX":
            jfall1 = true
            return (float(anyType.X_0()) + (float(anyType.width) * ((0.5 - anyType.maskAnchorX))))
        if jfall1 or jsw1 == "CenterY":
            jfall1 = true
        if jfall1 or jsw1 == "BoundingBoxCenterY":
            jfall1 = true
            return (float(anyType.Y_0()) + (float(anyType.height) * ((0.5 - anyType.maskAnchorY))))
        if jfall1 or jsw1 == "BoundingBoxRight":
            jfall1 = true
            var jcN141187 = anyType.X_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return ((float(jcN141187) + (float(anyType.width) * 0.5)) + GDInstructionOperands.halfExtent_2(anyType, true))
        if jfall1 or jsw1 == "BoundingBoxBottom":
            jfall1 = true
            var jcN141289 = anyType.Y_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return ((float(jcN141289) + (float(anyType.height) * 0.5)) + GDInstructionOperands.halfExtent_2(anyType, false))
        if jfall1 or jsw1 == "Animation":
            jfall1 = true
            return float(anyType.animation)
        if jfall1 or jsw1 == "AnimationSpeedScale":
            jfall1 = true
            return float(anyType.timeScale)
        if jfall1 or jsw1 == "SpineObject::Animation":
            jfall1 = true
        if jfall1 or jsw1 == "SpineObject::SpineObject::Animation":
            jfall1 = true
            return float(anyType.animationMixingDuration)
        if jfall1 or jsw1 == "ZOrder":
            jfall1 = true
            return float((((int(anyType.zOrder - anyType.placementDepthBase) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jfall1 or jsw1 == "Direction":
            jfall1 = true
            return float(anyType.directionOrAngle_0())
        if jfall1 or jsw1 == "ScaleX":
            jfall1 = true
            return float(anyType.scaleX)
        if jfall1 or jsw1 == "ScaleY":
            jfall1 = true
            return float(anyType.scaleY)
        if jfall1 or jsw1 == "Angle":
            jfall1 = true
            return float(anyType.Angle_0())
        if jfall1 or not (jsw1 in ["Opacity", "CurrentTime", "Duration", "Volume", "PlaybackSpeed", "Width", "Height", "X", "Y", "BoundingBoxLeft", "BoundingBoxTop", "CenterX", "BoundingBoxCenterX", "CenterY", "BoundingBoxCenterY", "BoundingBoxRight", "BoundingBoxBottom", "Animation", "AnimationSpeedScale", "SpineObject::Animation", "SpineObject::SpineObject::Animation", "ZOrder", "Direction", "ScaleX", "ScaleY", "Angle"]):
            jfall1 = true
            JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs("Object property ") + J.jstrs(name))))
            return 0.0
        break
    if jexc_pending[0] and JThrowable.pending != null: return 0.0

static func operator_2(expression, operators):
    jclinit_GDInstructionOperands()
    var depth = 0
    var last = J.jint(-1)
    var quoted = false
    if true:
        var i = 0
        var jfor2 = true
        while true:
            if jfor2:
                jfor2 = false
            else:
                i = J.jint(i + 1)
            if not (((i < J.s_length_0(expression))) and not (jexc_pending[0] and JThrowable.pending != null)): break
            var ch = J.s_charAt_1(expression, i)
            if jexc_pending[0] and JThrowable.pending != null: return 0
            if (quoted and (ch == 92)):
                i = J.jint(i + 1)
                continue
            if (ch == 34):
                quoted = (not quoted)
            if quoted:
                continue
            if ((ch == 40) or (ch == 91)):
                depth = J.jint(depth + 1)
            if ((ch == 41) or (ch == 93)):
                depth = J.jint(depth - 1)
            if (depth < 0):
                JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs("Unbalanced expression ") + J.jstrs(expression))))
                return 0
            if jexc_pending[0] and JThrowable.pending != null: return 0
            if (((depth == 0) and (J.s_indexOf_1(operators, ch) >= 0))) and not (jexc_pending[0] and JThrowable.pending != null):
                var previous = (((int(i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                while (((previous >= 0) and Character.isWhitespace_1(J.s_charAt_1(expression, previous)))) and not (jexc_pending[0] and JThrowable.pending != null):
                    previous = J.jint(previous - 1)
                if jexc_pending[0] and JThrowable.pending != null: return 0
                if (((previous < 0) or (J.s_indexOf_1("+-*/(", J.s_charAt_1(expression, previous)) >= 0))) and not (jexc_pending[0] and JThrowable.pending != null):
                    continue
                elif jexc_pending[0] and JThrowable.pending != null: return 0
                if jexc_pending[0] and JThrowable.pending != null: return 0
                if (((((previous > 0) and (J.s_indexOf_1("eE", J.s_charAt_1(expression, previous)) >= 0)) and Character.isDigit_1(J.s_charAt_1(expression, (((int(previous - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and (((ch == 43) or (ch == 45))))) and not (jexc_pending[0] and JThrowable.pending != null):
                    continue
                elif jexc_pending[0] and JThrowable.pending != null: return 0
                if jexc_pending[0] and JThrowable.pending != null: return 0
                last = i
            elif jexc_pending[0] and JThrowable.pending != null: return 0
            if jexc_pending[0] and JThrowable.pending != null: return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    if ((depth != 0) or quoted):
        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs("Unbalanced expression ") + J.jstrs(expression))))
        return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return last

static func term_1(value):
    jclinit_GDInstructionOperands()
    var term = J.s_trim_0(value)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if J.s_startsWith_1(term, "this.gdUtil."):
        var jcN143155 = J.s_length_0("this.gdUtil.")
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return J.s_substring_1(term, jcN143155)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if J.s_startsWith_1(term, "gdUtil."):
        var jcN143224 = J.s_length_0("gdUtil.")
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return J.s_substring_1(term, jcN143224)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return term

static func path_1(value):
    jclinit_GDInstructionOperands()
    var name = J.s_trim_0(value)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if J.s_startsWith_1(name, "this.globals."):
        var jcN143420 = J.s_length_0("this.globals.")
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return J.s_substring_1(name, jcN143420)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if J.s_startsWith_1(name, "this.gameGlobals."):
        var jcN143489 = J.s_length_0("this.gameGlobals.")
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return J.s_substring_1(name, jcN143489)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if J.s_startsWith_1(name, "globals."):
        var jcN143558 = J.s_length_0("globals.")
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return J.s_substring_1(name, jcN143558)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if J.s_startsWith_1(name, "gameGlobals."):
        var jcN143627 = J.s_length_0("gameGlobals.")
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return J.s_substring_1(name, jcN143627)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if J.s_startsWith_1(name, "this."):
        var jcN143696 = J.s_length_0("this.")
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return J.s_substring_1(name, jcN143696)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return name

func scope_1(expression):
    var jcN143794 = J.s_startsWith_1(expression, "this.gameGlobals.")
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if ((jcN143794 or J.s_startsWith_1(expression, "gameGlobals."))) and not (jexc_pending[0] and JThrowable.pending != null):
        return self.game
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN143871 = J.s_startsWith_1(expression, "this.")
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if ((jcN143871 or J.s_startsWith_1(expression, "globals."))) and not (jexc_pending[0] and JThrowable.pending != null):
        return self.scene
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return owner_1(expression)

static func stringValue_1(value):
    jclinit_GDInstructionOperands()
    if J.jinstanceof(value, "Number"):
        var number = value
        var jcN144124 = J.d_doubleValue_0(number)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if ((jcN144124 == float(J.d_longValue_0(number)))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN144182 = J.d_longValue_0(number)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            return Long.toString_1(jcN144182)
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return J.jstr(value)

func variableText_2(owner, path):
    var open = J.s_indexOf_1(path, 91)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if ((((open > 0) and J.s_endsWith_1(path, "]")) and (not J.s_contains_1(path, "][")))) and not (jexc_pending[0] and JThrowable.pending != null):
        var base = J.s_substring_2(path, 0, open)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if self.variables.has_2(owner, base):
            var array = self.variables.get_2(owner, base)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN144627 = J.d_getClass_0(array)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if (jcN144627.isArray_0()) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN144720 = J.s_length_0(path)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN144682 = J.s_substring_2(path, (((int(open + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN144720 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var index = J.jd2i(number_1(jcN144682))
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if (((index < 0) or (index >= JArray.getLength_1(array)))) and not (jexc_pending[0] and JThrowable.pending != null):
                    return ""
                elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN144863 = JArray.get_2(array, index)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                return GDInstructionOperands.stringValue_1(jcN144863)
            elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if ((not self.variables.has_2(owner, path))) and not (jexc_pending[0] and JThrowable.pending != null):
        return ""
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN144992 = self.variables.get_2(owner, path)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return GDInstructionOperands.stringValue_1(jcN144992)

static func channel_4(hue, saturation, lightness, offset):
    jclinit_GDInstructionOperands()
    var k = J.jfrem(((float(offset) + (float(hue) / 30.0))), 12.0)
    var amplitude = (saturation * Math.min_2(lightness, (1.0 - lightness)))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var factor = Math.max_2(J.jint(-1), Math.min_2(1, Math.min_2((k - 3.0), (9.0 - k))))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return J.jd2i(Math.round_1((255.0 * ((lightness - (amplitude * factor))))))

func rgbMean_1(arguments):
    var last = GDInstructionOperands.operator_2(arguments, ",")
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN145702 = J.s_substring_2(arguments, 0, last)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var first = GDInstructionOperands.operator_2(jcN145702, ",")
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN145798 = J.s_substring_2(arguments, 0, first)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN145786 = text_1(jcN145798)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var low = GDRichText.rgb_1(jcN145786)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN145892 = J.s_substring_2(arguments, (((int(first + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), last)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN145880 = text_1(jcN145892)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var high = GDRichText.rgb_1(jcN145880)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN145982 = J.s_substring_1(arguments, (((int(last + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var ratio = number_1(jcN145982)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var color = StringBuilder.new().jinit_StringBuilder_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if true:
        var shift = 16
        while ((shift >= 0)):
            if (shift < 16):
                color.append_1(J.jcharstr(59))
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var a = ((J.jushr(low, shift)) & 255)
            var b = ((J.jushr(high, shift)) & 255)
            color.append_1(Math.max_2(0, Math.min_2(255, J.jd2i(Math.round_1((float(a) + (ratio * float(((((int(b - a) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))))))))
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            shift = (((int(shift - 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(color)

func hslToRgb_1(arguments):
    var last = GDInstructionOperands.operator_2(arguments, ",")
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (last <= 0):
        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1("Expected HSL components"))
        return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN146717 = J.s_substring_2(arguments, 0, last)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var first = GDInstructionOperands.operator_2(jcN146717, ",")
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (((first <= 0) or (GDInstructionOperands.operator_2(J.s_substring_2(arguments, 0, first), ",") >= 0))) and not (jexc_pending[0] and JThrowable.pending != null):
        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1("Expected three HSL components"))
        return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN146930 = J.s_substring_2(arguments, 0, first)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var hue = J.jfrem(((J.jfrem(number_1(jcN146930), 360.0) + 360.0)), 360.0)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN147067 = J.s_substring_2(arguments, (((int(first + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), last)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN147055 = number_1(jcN147067)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var saturation = (float(Math.max_2(0, Math.min_2(100, jcN147055))) / 100.0)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN147210 = J.s_substring_1(arguments, (((int(last + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN147198 = number_1(jcN147210)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var lightness = (float(Math.max_2(0, Math.min_2(100, jcN147198))) / 100.0)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN147288 = GDInstructionOperands.channel_4(hue, saturation, lightness, 0)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN147340 = GDInstructionOperands.channel_4(hue, saturation, lightness, 8)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return (J.jstrs((J.jstrs((J.jstrs((J.jstr(jcN147288) + J.jstrs(";"))) + J.jstr(jcN147340))) + J.jstrs(";"))) + J.jstr(GDInstructionOperands.channel_4(hue, saturation, lightness, 4)))

func cameraLayer_1(arguments):
    var comma = GDInstructionOperands.operator_2(arguments, ",")
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return text_1((arguments if (comma < 0) else J.s_substring_2(arguments, 0, comma)))

func structurePath_1(raw):
    var path = GDInstructionOperands.path_1(raw)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var result = StringBuilder.new().jinit_StringBuilder_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var start = 0
    var open = J.s_indexOf_1(path, 91)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    while ((open >= 0)):
        var end = J.s_indexOf_2(path, 93, open)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if (end == J.jint(-1)):
            return path
        var identifier = J.s_substring_2(path, (((int(open + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), end)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var base = J.s_substring_2(path, 0, open)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var arrayOwner = owner_1(base)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if ((((start == 0) and self.variables.has_2(arrayOwner, base)) and J.d_getClass_0(self.variables.get_2(arrayOwner, base)).isArray_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN148954 = number_1(identifier)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            result.append_1(base).append_1(J.jcharstr(46)).append_1(J.jd2i(jcN148954))
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        elif (((J.s_indexOf_1(identifier, 46) > 0) and (not J.s_startsWith_1(identifier, "\"")))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN148864 = text_1(identifier)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            result.append_3(path, start, open).append_1(J.jcharstr(46)).append_1(jcN148864)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        elif self.arguments.containsKey_1(identifier):
            var jcN148753 = self.arguments.get_1(identifier)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            result.append_3(path, start, open).append_1(J.jcharstr(46)).append_1(jcN148753)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        elif ((J.s_startsWith_1(identifier, "\"") or J.s_endsWith_1(identifier, ")"))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN148650 = text_1(identifier)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            result.append_3(path, start, open).append_1(J.jcharstr(46)).append_1(jcN148650)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        else:
            result.append_3(path, start, open).append_1(J.jcharstr(46)).append_1(identifier)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        start = (((int(end + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        open = J.s_indexOf_2(path, 91, start)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN149116 = J.s_substring_1(path, start)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(result.append_1(jcN149116))

func objectText_2(name, field):
    collect_2(name, self.other_pGDInstructionOperands)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if self.other_pGDInstructionOperands.isEmpty_0():
        return ""
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var owner = sourceLayer_1(self.other_pGDInstructionOperands).gdObject
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN149356 = self.variables.has_2(owner, field)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return (variableText_2(owner, field) if jcN149356 else "")

func choose_1(argument):
    var jcN149547 = text_1(argument)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var choices = J.s_split_2(jcN149547, ",", J.jint(-1))
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return choices[self.util.Random_1_int((((int(J.jlen(choices) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))]

static func parseChoice_1(raw):
    jclinit_GDInstructionOperands()
    var value = J.s_trim_0(raw)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN149806 = J.s_startsWith_1(value, "+")
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var index = (1 if (jcN149806 or J.s_startsWith_1(value, "-")) else 0)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var start = index
    while ((((index < J.s_length_0(value)) and (J.s_charAt_1(value, index) >= 48)) and (J.s_charAt_1(value, index) <= 57))) and not (jexc_pending[0] and JThrowable.pending != null):
        index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var digits = (((int(index - start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var jcN150114 = J.s_length_0(value)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if (((index < jcN150114) and (J.s_charAt_1(value, index) == 46))) and not (jexc_pending[0] and JThrowable.pending != null):
        index = J.jint(index + 1)
        while ((((index < J.s_length_0(value)) and (J.s_charAt_1(value, index) >= 48)) and (J.s_charAt_1(value, index) <= 57))) and not (jexc_pending[0] and JThrowable.pending != null):
            index = J.jint(index + 1)
            digits = J.jint(digits + 1)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if (digits == 0):
        return Double.NaN
    var jcN150416 = J.s_length_0(value)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if (((index < jcN150416) and (((J.s_charAt_1(value, index) == 69) or (J.s_charAt_1(value, index) == 101))))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jtemp20 = index
        index = J.jint(index + 1)
        var exp = jtemp20
        var jcN150582 = J.s_length_0(value)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if (((index < jcN150582) and (((J.s_charAt_1(value, index) == 45) or (J.s_charAt_1(value, index) == 43))))) and not (jexc_pending[0] and JThrowable.pending != null):
            index = J.jint(index + 1)
        elif jexc_pending[0] and JThrowable.pending != null: return 0.0
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var after = index
        while ((((index < J.s_length_0(value)) and (J.s_charAt_1(value, index) >= 48)) and (J.s_charAt_1(value, index) <= 57))) and not (jexc_pending[0] and JThrowable.pending != null):
            index = J.jint(index + 1)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if (index == after):
            index = exp
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN150963 = J.s_substring_2(value, 0, index)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return Double.parseDouble_1(jcN150963)

func digits_2(value, size):
    var text = Long.toString_1(value)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN151129 = J.s_length_0(text)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return ((J.jstrs(J.s_substring_2("000", 0, (((int(size - J.s_length_0(text)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + J.jstrs(text)) if (jcN151129 < size) else text)

func text_1(value):
    var expression = GDInstructionOperands.term_1(value)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN151366 = J.s_isEmpty_0(expression)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if ((jcN151366 or J.s_equals_1(expression, "EMPTY_STRING"))) and not (jexc_pending[0] and JThrowable.pending != null):
        return ""
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var plus = GDInstructionOperands.operator_2(expression, "+")
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (plus > 0):
        var jcN151527 = J.s_substring_2(expression, 0, plus)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN151515 = text_1(jcN151527)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN151572 = J.s_substring_1(expression, (((int(plus + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return (jcN151515 + text_1(jcN151572))
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if J.s_startsWith_1(expression, "\""):
        return GDInstructionOperands.unquote_1(expression)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if J.s_endsWith_1(expression, ".ClickedButtonId()"):
        var jcN151767 = J.s_indexOf_1(expression, ".ClickedButtonId()")
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN151746 = J.s_substring_2(expression, 0, jcN151767)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var objectName = GDInstructionOperands.path_1(jcN151746)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return self.state.titleClicks.getOrDefault_2(objectName, "")
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var open = J.s_indexOf_1(expression, 40)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (((open >= 0) and J.s_endsWith_1(expression, ")"))) and not (jexc_pending[0] and JThrowable.pending != null):
        var function = J.s_substring_2(expression, 0, open)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN152093 = J.s_length_0(expression)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN152055 = J.s_substring_2(expression, (((int(open + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN152093 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var arg = J.s_trim_0(jcN152055)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if J.s_startsWith_1(function, "DialogueTree::"):
            var jcN152216 = J.s_length_0("DialogueTree::")
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN152199 = J.s_substring_1(function, jcN152216)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var operation = GDInstructionOperands.term_1(jcN152199)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if J.s_equals_1("Option", operation):
                var jcN152313 = number_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                return self.state.dialogue.option_1(J.jd2i(jcN152313))
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if J.s_equals_1("OptionsCount", operation):
                var jcN152397 = self.state.dialogue.optionCount_0()
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                return Integer.toString_1(jcN152397)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN152469 = GDInstructionOperands.unquote_1(arg)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            return self.state.dialogue.expression_2(operation, jcN152469)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN152517 = J.s_endsWith_1(function, ".PickedChoice")
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if ((((jcN152517 or J.s_endsWith_1(function, ".FocusedChoice")) or J.s_endsWith_1(function, ".Speaker")) or J.s_endsWith_1(function, ".Portrait"))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN152653 = J.s_indexOf_1(function, 46)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN152632 = J.s_substring_2(function, 0, jcN152653)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            collect_2(jcN152632, self.other_pGDInstructionOperands)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if ((not self.other_pGDInstructionOperands.isEmpty_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                var box = sourceLayer_1(self.other_pGDInstructionOperands).dialogueBox
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if not J.jsame(box, GDDialogueBox.jget_EMPTY()):
                    if J.s_endsWith_1(function, ".PickedChoice"):
                        var jcN152879 = self.state.frameIndex_0()
                        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                        return box.picked_1(jcN152879)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    if J.s_endsWith_1(function, ".FocusedChoice"):
                        return box.focusedChoice_0()
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    if J.s_endsWith_1(function, ".Speaker"):
                        return box.speaker_0()
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    return box.portrait_0()
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN153052 = J.s_endsWith_1(function, ".SelectedItem")
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if (((jcN153052 or J.s_endsWith_1(function, ".LockedItemChoice")) or J.s_endsWith_1(function, ".FocusedItem"))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN153164 = J.s_indexOf_1(function, 46)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN153143 = J.s_substring_2(function, 0, jcN153164)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            collect_2(jcN153143, self.other_pGDInstructionOperands)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if self.other_pGDInstructionOperands.isEmpty_0():
                return ""
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var owner = sourceLayer_1(self.other_pGDInstructionOperands)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if not J.jsame(owner.characterSelector, GDCharacterSelector.jget_EMPTY()):
                if J.s_endsWith_1(function, ".LockedItemChoice"):
                    return owner.characterSelector.lockedChoice_0()
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if J.s_endsWith_1(function, ".FocusedItem"):
                    return owner.characterSelector.focused_0()
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                return owner.characterSelector.selected_0()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            return variableText_2(owner.gdObject, "SelectedItemId")
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN153552 = J.s_endsWith_1(function, ".ItemIcon")
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if (((jcN153552 or J.s_endsWith_1(function, ".EquippedItem")) or J.s_endsWith_1(function, ".FailureReason"))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN153664 = J.s_indexOf_1(function, 46)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN153643 = J.s_substring_2(function, 0, jcN153664)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            collect_2(jcN153643, self.other_pGDInstructionOperands)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if self.other_pGDInstructionOperands.isEmpty_0():
                return ""
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var shop = self.other_pGDInstructionOperands.get_1(0).shop
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if J.s_endsWith_1(function, ".FailureReason"):
                return shop.failure_0()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var jcN153869 = J.s_endsWith_1(function, ".ItemIcon")
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            return (shop.image_1(text_1(arg)) if jcN153869 else shop.equipped_1(text_1(arg)))
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN153986 = J.s_equals_1(function, "SettingsDialog::ChoiceValue")
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if ((jcN153986 or J.s_equals_1(function, "SettingsDialog::this.gdUtil.ChoiceValue"))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN154069 = text_1(arg)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            return self.state.dialogs.label_1(jcN154069)
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN154104 = J.s_contains_1(function, ".Swipe::")
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if ((jcN154104 and J.s_endsWith_1(function, "Average4Direction"))) and not (jexc_pending[0] and JThrowable.pending != null):
            return self.state.objectSwipe.average_1(false)
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN154204 = J.s_contains_1(function, ".Swipe::")
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if ((jcN154204 and J.s_endsWith_1(function, "Average8Direction"))) and not (jexc_pending[0] and JThrowable.pending != null):
            return self.state.objectSwipe.average_1(true)
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jsw2 = function
        var jfall2 = false
        var globalTextPath = null
        var comma = null
        var source = null
        var values = null
        var last = null
        var first = null
        var whole = null
        var find = null
        var replacement = null
        var found = null
        var end = null
        var split = null
        var original = null
        var begin = null
        var length = null
        var layoutComma = null
        var millis = null
        var clock = null
        while true:
            if jfall2 or jsw2 == "":
                jfall2 = true
                return text_1(arg)
            if jfall2 or jsw2 == "FileSystem.DesktopPath":
                jfall2 = true
            if jfall2 or jsw2 == "FileSystem::DesktopPath":
                jfall2 = true
            if jfall2 or jsw2 == "FileSystem::this.gdUtil.DesktopPath":
                jfall2 = true
                var jcN154402 = GDDirectories.getInstance_0()
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                return jcN154402.desktopPath_0()
            if jfall2 or jsw2 == "FileSystem.DocumentsPath":
                jfall2 = true
            if jfall2 or jsw2 == "FileSystem::DocumentsPath":
                jfall2 = true
            if jfall2 or jsw2 == "FileSystem::this.gdUtil.DocumentsPath":
                jfall2 = true
                var jcN154472 = GDDirectories.getInstance_0()
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                return jcN154472.documentsPath_0()
            if jfall2 or jsw2 == "FileSystem.PathDelimiter":
                jfall2 = true
            if jfall2 or jsw2 == "FileSystem::PathDelimiter":
                jfall2 = true
            if jfall2 or jsw2 == "FileSystem::this.gdUtil.PathDelimiter":
                jfall2 = true
                var jcN154552 = FileSystem.PathDelimiter_0()
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                return J.jcharstr(jcN154552)
            if jfall2 or jsw2 == "FileSystem.UserHomePath":
                jfall2 = true
            if jfall2 or jsw2 == "FileSystem::UserHomePath":
                jfall2 = true
            if jfall2 or jsw2 == "FileSystem::this.gdUtil.UserHomePath":
                jfall2 = true
                return FileSystem.UserHomePath_0()
            if jfall2 or jsw2 == "FileSystem.DirectoryName":
                jfall2 = true
            if jfall2 or jsw2 == "FileSystem::DirectoryName":
                jfall2 = true
            if jfall2 or jsw2 == "FileSystem::this.gdUtil.DirectoryName":
                jfall2 = true
                var jcN154695 = text_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                return FileSystem.DirectoryName_1(jcN154695)
            if jfall2 or jsw2 == "FileSystem.ExtensionName":
                jfall2 = true
            if jfall2 or jsw2 == "FileSystem::ExtensionName":
                jfall2 = true
            if jfall2 or jsw2 == "FileSystem::this.gdUtil.ExtensionName":
                jfall2 = true
                var jcN154782 = text_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                return FileSystem.ExtensionName_1(jcN154782)
            if jfall2 or jsw2 == "LastPressedKey":
                jfall2 = true
                return self.state.lastPressedKey_0()
            if jfall2 or jsw2 == "Toolbar::SelectedTool":
                jfall2 = true
            if jfall2 or jsw2 == "Toolbar::this.gdUtil.SelectedTool":
                jfall2 = true
                return self.state.selectedTool
            if jfall2 or jsw2 == "NewLine":
                jfall2 = true
                return "\n"
            if jfall2 or jsw2 == "GetArgumentAsString":
                jfall2 = true
                var jcN154978 = GDInstructionOperands.unquote_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN154958 = self.arguments.getOrDefault_2(jcN154978, "")
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                return GDInstructionOperands.stringValue_1(jcN154958)
            if jfall2 or jsw2 == "VariableString":
                jfall2 = true
                var jcN155045 = scope_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN155070 = J.s_contains_1(arg, "[")
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                return variableText_2(jcN155045, (structurePath_1(arg) if jcN155070 else GDInstructionOperands.path_1(arg)))
            if jfall2 or jsw2 == "GlobalVariableString":
                jfall2 = true
                var jcN155187 = J.s_contains_1(arg, "][")
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                globalTextPath = (structurePath_1(arg) if (jcN155187 or J.s_contains_1(arg, ".")) else GDInstructionOperands.path_1(arg))
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if self.game.implicitStructureStrings.containsKey_1(globalTextPath):
                    return self.game.implicitStructureStrings.get_1(globalTextPath)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                return variableText_2(self.game, globalTextPath)
            if jfall2 or jsw2 == "Choose::RandomString":
                jfall2 = true
            if jfall2 or jsw2 == "Choose::this.gdUtil.RandomString":
                jfall2 = true
                return choose_1(arg)
            if jfall2 or jsw2 == "ArrayTools::Join":
                jfall2 = true
            if jfall2 or jsw2 == "ArrayTools::this.gdUtil.Join":
                jfall2 = true
                comma = GDInstructionOperands.operator_2(arg, ",")
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN155598 = J.s_substring_2(arg, 0, comma)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                source = J.s_trim_0(jcN155598)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN155684 = scope_1(source)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN155706 = GDInstructionOperands.path_1(source)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                values = self.variables.get_2(jcN155684, jcN155706)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if (not ((typeof(values) >= TYPE_ARRAY))):
                    return ""
                var jcN155836 = J.s_substring_1(arg, (((int(comma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN155824 = text_1(jcN155836)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                return JString.join_2(jcN155824, values)
            if jfall2 or jsw2 == "StrReplaceAll":
                jfall2 = true
            if jfall2 or jsw2 == "StrReplaceOne":
                jfall2 = true
                last = GDInstructionOperands.operator_2(arg, ",")
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN156027 = J.s_substring_2(arg, 0, last)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                first = GDInstructionOperands.operator_2(jcN156027, ",")
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN156106 = J.s_substring_2(arg, 0, first)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                whole = text_1(jcN156106)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN156185 = J.s_substring_2(arg, (((int(first + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), last)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                find = text_1(jcN156185)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN156277 = J.s_substring_1(arg, (((int(last + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                replacement = text_1(jcN156277)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if J.s_equals_1(function, "StrReplaceAll"):
                    return J.s_replace_2(whole, find, replacement)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                found = J.s_indexOf_1(whole, find)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                return (whole if (found < 0) else (J.jstrs((J.jstrs(J.s_substring_2(whole, 0, found)) + J.jstrs(replacement))) + J.jstrs(J.s_substring_1(whole, (((int(found + J.s_length_0(find)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))))
            if jfall2 or jsw2 == "SubStr":
                jfall2 = true
                end = GDInstructionOperands.operator_2(arg, ",")
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN156703 = J.s_substring_2(arg, 0, end)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                split = GDInstructionOperands.operator_2(jcN156703, ",")
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN156782 = J.s_substring_2(arg, 0, split)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                original = text_1(jcN156782)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN156866 = J.s_length_0(original)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN156918 = J.s_substring_2(arg, (((int(split + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), end)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN156906 = number_1(jcN156918)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                begin = Math.min_2(jcN156866, Math.max_2(0, J.jd2i(jcN156906)))
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN157039 = J.s_substring_1(arg, (((int(end + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN157027 = number_1(jcN157039)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                length = Math.max_2(0, J.jd2i(jcN157027))
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN157165 = J.s_length_0(original)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                return J.s_substring_2(original, begin, (((int(begin + Math.min_2(length, (((int(jcN157165 - begin) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jfall2 or jsw2 == "VoiceRecognition::RetrieveStatus":
                jfall2 = true
            if jfall2 or jsw2 == "VoiceRecognition::this.gdUtil.RetrieveStatus":
                jfall2 = true
                return self.state.voiceRecognition.status_0()
            if jfall2 or jsw2 == "VoiceRecognition::RetrieveError":
                jfall2 = true
            if jfall2 or jsw2 == "VoiceRecognition::this.gdUtil.RetrieveError":
                jfall2 = true
                return self.state.voiceRecognition.error_0()
            if jfall2 or jsw2 == "VoiceRecognition::RetrievetResultText":
                jfall2 = true
            if jfall2 or jsw2 == "VoiceRecognition::this.gdUtil.RetrievetResultText":
                jfall2 = true
                return self.state.voiceRecognition.result_0()
            if jfall2 or jsw2 == "Gamepads::this.gdUtil.GamepadType":
                jfall2 = true
                var jcN157418 = number_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                return self.state.gamepadType_1(J.jd2i(jcN157418))
            if jfall2 or jsw2 == "Gamepads::this.gdUtil.LastButtonString":
                jfall2 = true
                layoutComma = GDInstructionOperands.operator_2(arg, ",")
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN157563 = J.s_substring_2(arg, 0, layoutComma)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN157551 = number_1(jcN157563)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN157613 = J.s_substring_1(arg, (((int(layoutComma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN157601 = text_1(jcN157613)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                return self.state.lastGamepadButton_2(J.jd2i(jcN157551), jcN157601)
            if jfall2 or jsw2 == "CommonUtils::this.gdUtil.ToLocaleString":
                jfall2 = true
                var jcN157680 = NumberFormat.getNumberInstance_0()
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN157698 = number_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                return jcN157680.format_1(jcN157698)
            if jfall2 or jsw2 == "TimeFormatter::ClipTime":
                jfall2 = true
            if jfall2 or jsw2 == "TimeFormatter::this.gdUtil.ClipTime":
                jfall2 = true
                if true:
                    var jcN157813 = number_1(arg)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var seconds = Math.max_2(0, Math.round_1(jcN157813))
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN157877 = digits_2(J.jlrem(J.jldiv(seconds, 60), 60), 2)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var partial = (J.jstrs((J.jstr(jcN157877) + J.jstrs(":"))) + J.jstr(digits_2(J.jlrem(seconds, 60), 2)))
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    return (partial if (seconds < 3600) else (J.jstrs((J.jstr(digits_2(J.jldiv(seconds, 3600), 2)) + J.jstrs(":"))) + J.jstrs(partial)))
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if jfall2 or jsw2 == "TimeFormatter::this.gdUtil.SecondsToHHMMSS000":
                jfall2 = true
                var jcN158131 = number_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                millis = Math.floorMod_2(J.jd2l(((jcN158131 * 1000.0))), 86400000)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN158224 = digits_2(J.jldiv(millis, 3600000), 2)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN158264 = digits_2(J.jlrem(J.jldiv(millis, 60000), 60), 2)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN158314 = digits_2(J.jlrem(J.jldiv(millis, 1000), 60), 2)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                clock = (J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstr(jcN158224) + J.jstrs(":"))) + J.jstr(jcN158264))) + J.jstrs(":"))) + J.jstr(jcN158314))) + J.jstrs("."))) + J.jstr(digits_2(J.jlrem(millis, 1000), 3)))
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                return (J.s_substring_1(clock, 3) if (millis < 3600000) else clock)
            if jfall2 or jsw2 == "PlayerAuthentication::this.gdUtil.Username":
                jfall2 = true
                return ""
            if jfall2 or jsw2 == "SwipeGesture::Layer":
                jfall2 = true
            if jfall2 or jsw2 == "SwipeGesture::this.gdUtil.Layer":
                jfall2 = true
                return self.state.swipe.layer
            if jfall2 or jsw2 == "LargeNumberToString":
                jfall2 = true
            if jfall2 or jsw2 == "ToString":
                jfall2 = true
                var jcN158609 = number_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                return GDInstructionOperands.stringValue_1(jcN158609)
            if jfall2 or jsw2 == "PlayingCard::Color":
                jfall2 = true
            if jfall2 or jsw2 == "PlayingCard::this.gdUtil.Color":
                jfall2 = true
                var jcN158683 = number_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                return GDInstructionOperands.cardColor_1(jcN158683)
            if jfall2 or jsw2 == "ColorConversion::HslToRgb":
                jfall2 = true
            if jfall2 or jsw2 == "ColorConversion::this.gdUtil.HslToRgb":
                jfall2 = true
                return hslToRgb_1(arg)
            if jfall2 or jsw2 == "ColorConversion::RgbMean":
                jfall2 = true
            if jfall2 or jsw2 == "ColorConversion::this.gdUtil.RgbMean":
                jfall2 = true
                return rgbMean_1(arg)
            if jfall2 or not (jsw2 in ["", "FileSystem.DesktopPath", "FileSystem::DesktopPath", "FileSystem::this.gdUtil.DesktopPath", "FileSystem.DocumentsPath", "FileSystem::DocumentsPath", "FileSystem::this.gdUtil.DocumentsPath", "FileSystem.PathDelimiter", "FileSystem::PathDelimiter", "FileSystem::this.gdUtil.PathDelimiter", "FileSystem.UserHomePath", "FileSystem::UserHomePath", "FileSystem::this.gdUtil.UserHomePath", "FileSystem.DirectoryName", "FileSystem::DirectoryName", "FileSystem::this.gdUtil.DirectoryName", "FileSystem.ExtensionName", "FileSystem::ExtensionName", "FileSystem::this.gdUtil.ExtensionName", "LastPressedKey", "Toolbar::SelectedTool", "Toolbar::this.gdUtil.SelectedTool", "NewLine", "GetArgumentAsString", "VariableString", "GlobalVariableString", "Choose::RandomString", "Choose::this.gdUtil.RandomString", "ArrayTools::Join", "ArrayTools::this.gdUtil.Join", "StrReplaceAll", "StrReplaceOne", "SubStr", "VoiceRecognition::RetrieveStatus", "VoiceRecognition::this.gdUtil.RetrieveStatus", "VoiceRecognition::RetrieveError", "VoiceRecognition::this.gdUtil.RetrieveError", "VoiceRecognition::RetrievetResultText", "VoiceRecognition::this.gdUtil.RetrievetResultText", "Gamepads::this.gdUtil.GamepadType", "Gamepads::this.gdUtil.LastButtonString", "CommonUtils::this.gdUtil.ToLocaleString", "TimeFormatter::ClipTime", "TimeFormatter::this.gdUtil.ClipTime", "TimeFormatter::this.gdUtil.SecondsToHHMMSS000", "PlayerAuthentication::this.gdUtil.Username", "SwipeGesture::Layer", "SwipeGesture::this.gdUtil.Layer", "LargeNumberToString", "ToString", "PlayingCard::Color", "PlayingCard::this.gdUtil.Color", "ColorConversion::HslToRgb", "ColorConversion::this.gdUtil.HslToRgb", "ColorConversion::RgbMean", "ColorConversion::this.gdUtil.RgbMean"]):
                jfall2 = true
                var jcN158834 = J.s_endsWith_1(function, ".VariableString")
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if ((jcN158834 and (self.selected < self.selection.size_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
                    var anyType = self.selection.get_1(self.selected).gdObject
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    if J.s_equals_1(function, (J.jstr(anyType.name) + J.jstrs(".VariableString"))):
                        var jcN159048 = GDInstructionOperands.path_1(arg)
                        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                        return variableText_2(anyType, jcN159048)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if J.s_endsWith_1(function, ".AnimationName"):
                    var jcN159155 = J.s_length_0(function)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN159171 = J.s_length_0(".AnimationName")
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN159130 = J.s_substring_2(function, 0, (((int(jcN159155 - jcN159171) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    collect_2(jcN159130, self.other_pGDInstructionOperands)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    if self.other_pGDInstructionOperands.isEmpty_0():
                        return ""
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var anyType = sourceLayer_1(self.other_pGDInstructionOperands).gdObject
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    return anyType.getAnimationFromIndex_1(anyType.animation)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if J.s_endsWith_1(function, ".ObjectName"):
                    var jcN159418 = J.s_length_0(function)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN159434 = J.s_length_0(".ObjectName")
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN159393 = J.s_substring_2(function, 0, (((int(jcN159418 - jcN159434) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    collect_2(jcN159393, self.other_pGDInstructionOperands)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN159469 = self.other_pGDInstructionOperands.isEmpty_0()
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    return ("" if jcN159469 else self.other_pGDInstructionOperands.get_1(0).gdObject.name)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if J.s_endsWith_1(function, ".String"):
                    var jcN159610 = J.s_length_0(function)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN159626 = J.s_length_0(".String")
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN159585 = J.s_substring_2(function, 0, (((int(jcN159610 - jcN159626) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    collect_2(jcN159585, self.other_pGDInstructionOperands)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN159661 = self.other_pGDInstructionOperands.isEmpty_0()
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    return ("" if jcN159661 else self.other_pGDInstructionOperands.get_1(0).Text_0())
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if J.s_endsWith_1(function, "GDGameLayer.Text"):
                    var jcN159794 = J.s_length_0(function)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN159810 = J.s_length_0("GDGameLayer.Text")
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN159769 = J.s_substring_2(function, 0, (((int(jcN159794 - jcN159810) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    collect_2(jcN159769, self.other_pGDInstructionOperands)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN159845 = self.other_pGDInstructionOperands.isEmpty_0()
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    return ("" if jcN159845 else sourceLayer_1(self.other_pGDInstructionOperands).Text_0())
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if J.s_endsWith_1(function, ".VariableString"):
                    var jcN159973 = J.s_indexOf_1(function, 46)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN159952 = J.s_substring_2(function, 0, jcN159973)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    return objectText_2(jcN159952, arg)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN160019 = J.s_endsWith_1(function, ".Animation::Name")
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if ((jcN160019 or J.s_endsWith_1(function, ".Animation::this.gdUtil.Name"))) and not (jexc_pending[0] and JThrowable.pending != null):
                    var jcN160107 = J.s_indexOf_1(function, 46)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN160086 = J.s_substring_2(function, 0, jcN160107)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    collect_2(jcN160086, self.other_pGDInstructionOperands)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    if self.other_pGDInstructionOperands.isEmpty_0():
                        return ""
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var animated = sourceLayer_1(self.other_pGDInstructionOperands).gdObject
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    return animated.getAnimationFromIndex_1(animated.animation)
                elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if J.s_endsWith_1(function, ".AnimationName"):
                    var jcN160364 = J.s_length_0(function)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN160380 = J.s_length_0(".AnimationName")
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN160339 = J.s_substring_2(function, 0, (((int(jcN160364 - jcN160380) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    collect_2(jcN160339, self.other_pGDInstructionOperands)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    if self.other_pGDInstructionOperands.isEmpty_0():
                        return ""
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var anyType = sourceLayer_1(self.other_pGDInstructionOperands).gdObject
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    return anyType.getAnimationFromIndex_1(anyType.animation)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if J.s_endsWith_1(function, ".ObjectName"):
                    if ((not J.s_isEmpty_0(self.state.clickedObject))) and not (jexc_pending[0] and JThrowable.pending != null):
                        return self.state.clickedObject
                    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN160693 = J.s_length_0(function)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN160668 = J.s_substring_2(function, 0, (((int(jcN160693 - 11) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    collect_2(jcN160668, self.other_pGDInstructionOperands)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN160736 = self.other_pGDInstructionOperands.isEmpty_0()
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    return ("" if jcN160736 else self.other_pGDInstructionOperands.get_1(0).gdObject.name)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if J.s_endsWith_1(function, ".Layer"):
                    var jcN160880 = J.s_length_0(function)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var name = J.s_substring_2(function, 0, (((int(jcN160880 - 6) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    if (J.jinstanceof(self.arguments.get_1(name), "GDGameLayer")) and not (jexc_pending[0] and JThrowable.pending != null):
                        return (self.arguments.get_1(name)).gdObject.gdLayerName
                    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN161060 = self.selection.size_0()
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    if (((self.selected < jcN161060) and J.s_equals_1(name, self.selection.get_1(self.selected).gdObject.name))) and not (jexc_pending[0] and JThrowable.pending != null):
                        return self.selection.get_1(self.selected).gdObject.gdLayerName
                    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    collect_2(name, self.other_pGDInstructionOperands)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN161253 = self.other_pGDInstructionOperands.isEmpty_0()
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    return ("" if jcN161253 else self.other_pGDInstructionOperands.get_1(0).gdObject.gdLayerName)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                var jcN161343 = number_1(expression)
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                return GDInstructionOperands.stringValue_1(jcN161343)
            break
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if self.state.eventNumbers.containsKey_1(expression):
        var jcN161441 = self.state.eventNumbers.get_1(expression)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return GDInstructionOperands.stringValue_1(jcN161441)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if self.arguments.containsKey_1(expression):
        var jcN161543 = self.arguments.get_1(expression)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return GDInstructionOperands.stringValue_1(jcN161543)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var name = GDInstructionOperands.path_1(expression)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var separator = J.s_indexOf_1(expression, 46)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (((((separator > 0) and (not J.s_startsWith_1(expression, "this."))) and (not J.s_startsWith_1(expression, "globals."))) and (not J.s_startsWith_1(expression, "gameGlobals.")))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN161832 = J.s_substring_2(expression, 0, separator)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        collect_2(jcN161832, self.other_pGDInstructionOperands)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if ((not self.other_pGDInstructionOperands.isEmpty_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var data = sourceLayer_1(self.other_pGDInstructionOperands).gdObject
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var property = J.s_substring_1(expression, (((int(separator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            var arrayStart = J.s_indexOf_1(property, 91)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if ((((arrayStart > 0) and J.s_endsWith_1(property, "]")) and self.variables.has_2(data, J.s_substring_2(property, 0, arrayStart)))) and not (jexc_pending[0] and JThrowable.pending != null):
                return variableText_2(data, property)
            elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if self.variables.has_2(data, property):
                return variableText_2(data, property)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var bracket = J.s_indexOf_1(name, 91)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if ((((bracket > 0) and J.s_endsWith_1(name, "]")) and self.variables.has_2(owner_1(name), J.s_substring_2(name, 0, bracket)))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN162545 = owner_1(name)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return variableText_2(jcN162545, name)
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var close = J.s_indexOf_2(name, "].", (((int(bracket + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if ((bracket > 0) and (close > bracket)):
        var jcN162735 = J.s_substring_2(name, (((int(bracket + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), close)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var index = J.jd2i(number_1(jcN162735))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN162824 = J.s_substring_2(name, 0, (((int(bracket + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var field = (J.jstrs((J.jstrs(jcN162824) + J.jstr(index))) + J.jstrs(J.s_substring_1(name, close)))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if self.state.structureStrings.containsKey_1(field):
            return self.state.structureStrings.get_1(field)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var childPath = structurePath_1(field)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var childOwner = scope_1(expression)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if self.variables.has_2(childOwner, childPath):
            return variableText_2(childOwner, childPath)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var scope = scope_1(expression)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if self.variables.has_2(scope, name):
        return variableText_2(scope, name)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var field = J.s_indexOf_1(expression, 46)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (((field > 0) and Character.isJavaIdentifierStart_1(J.s_charAt_1(expression, 0)))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN163485 = J.s_substring_2(expression, 0, field)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var jcN163516 = J.s_substring_1(expression, (field + 1))
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        return objectText_2(jcN163485, jcN163516)
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return expression

func numericVariable_2(scope, path):
    if ((J.jsame(scope, self.scene) and self.state.sliderNumbers.containsKey_1(path))) and not (jexc_pending[0] and JThrowable.pending != null):
        return self.state.sliderNumbers.get_1(path)
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if ((not self.variables.has_2(scope, path))) and not (jexc_pending[0] and JThrowable.pending != null):
        return 0.0
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var value = self.variables.get_2(scope, path)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.jinstanceof(value, "Number"):
        return J.d_doubleValue_0((value))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.jinstanceof(value, "Boolean"):
        return float((1 if J.d_equals_1(true, value) else 0))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN164059 = J.d_toString_0(value)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var literal = J.s_trim_0(jcN164059)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.s_isEmpty_0(literal):
        return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return Double.parseDouble_1(literal)

func behaviorValue_3(layer, function, argument):
    var method = J.s_replace_2(function, "::this.gdUtil.", "::")
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.s_contains_1(method, ".PlayingCard::"):
        var jcN164351 = cardId_2(layer, "PlayingCard")
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN164398 = J.s_lastIndexOf_1(method, "::")
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN164377 = J.s_substring_1(method, (((int(jcN164398 + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        return GDInstructionOperands.cardNumber_2(jcN164351, jcN164377)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.s_endsWith_1(method, "::AimingAngle"):
        var jrN164482 = layer.gdObject
        var jcN164521 = J.s_indexOf_1(method, 46)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN164549 = J.s_indexOf_1(method, "::")
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN164500 = J.s_substring_2(method, (((int(jcN164521 + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), jcN164549)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN164475 = jrN164482.turret_1(jcN164500)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        return jcN164475.angle_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN164588 = J.s_endsWith_1(method, ".PathPainter::IntersectionX")
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if ((jcN164588 or J.s_endsWith_1(method, ".PathPainter::IntersectionY"))) and not (jexc_pending[0] and JThrowable.pending != null):
        if self.state.fieldPaths.containsKey_1(layer):
            var path = self.state.fieldPaths.get_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return (path.hitX if J.s_endsWith_1(method, "IntersectionX") else path.hitY)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN164871 = J.s_indexOf_1(method, "::")
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var field = (J.jstrs("__behavior.PathPainter.MarchingSquare") + J.jstrs(J.s_substring_1(method, (((int(jcN164871 + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if self.variables.has_2(layer.gdObject, field):
            return numericVariable_2(layer.gdObject, field)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs("Unknown behavior expression ") + J.jstrs(function))))
    return 0.0

func groupCenter_2(group, horizontal):
    var layers = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN165235 = J.s_trim_0(group)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    collect_2(jcN165235, layers)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var min = Double.POSITIVE_INFINITY
    var max = Double.NEGATIVE_INFINITY
    for layer in J.jiterable(layers):
        if layer.isDestroyed_0():
            continue
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN165418 = GDInstructionOperands.property_2(layer.gdObject, ("BoundingBoxLeft" if horizontal else "BoundingBoxTop"))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        min = Math.min_2(min, jcN165418)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN165517 = GDInstructionOperands.property_2(layer.gdObject, ("BoundingBoxRight" if horizontal else "BoundingBoxBottom"))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        max = Math.max_2(max, jcN165517)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return ((((min + max)) * 0.5) if (min <= max) else float(0))

func betweenPositions_2(coordinates, distance):
    var third = GDInstructionOperands.operator_2(coordinates, ",")
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN165864 = J.s_substring_2(coordinates, 0, third)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var second = GDInstructionOperands.operator_2(jcN165864, ",")
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN165948 = J.s_substring_2(coordinates, 0, second)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var first = GDInstructionOperands.operator_2(jcN165948, ",")
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN166027 = J.s_substring_2(coordinates, 0, first)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var x1 = number_1(jcN166027)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN166102 = J.s_substring_2(coordinates, (((int(first + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), second)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var y1 = number_1(jcN166102)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN166190 = J.s_substring_2(coordinates, (((int(second + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), third)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var x2 = number_1(jcN166190)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN166278 = J.s_substring_1(coordinates, (((int(third + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var y2 = number_1(jcN166278)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if distance:
        return Math.hypot_2((x2 - x1), (y2 - y1))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return Math.toDegrees_1(Math.atan2_2((y2 - y1), (x2 - x1)))

func number_1(value):
    var expression = GDInstructionOperands.term_1(value)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.s_isEmpty_0(expression):
        return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN166683 = J.s_equals_1(expression, "gameTickTimeDelayHelper.startTime")
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if ((jcN166683 or J.s_equals_1(expression, "this.gameTickTimeDelayHelper.startTime"))) and not (jexc_pending[0] and JThrowable.pending != null):
        return float(self.util.globalsGameTickTimeDelayHelper.startTime)
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    while true:
        var jreturnN166777 = Double.parseDouble_1(expression)
        if jexc_pending[0] and JThrowable.pending != null: break
        return jreturnN166777
        break
    if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "NumberFormatException")):
        var notLiteral = JThrowable.take()
        pass
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var split = GDInstructionOperands.operator_2(expression, "+-")
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if (split < 0):
        split = GDInstructionOperands.operator_2(expression, "*/")
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if (split > 0):
        var jcN167030 = J.s_substring_2(expression, 0, split)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var left = number_1(jcN167030)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN167105 = J.s_substring_1(expression, (((int(split + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var right = number_1(jcN167105)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jsw3 = J.s_charAt_1(expression, split)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jfall3 = false
        while true:
            if jfall3 or jsw3 == 43:
                jfall3 = true
                return (left + right)
            if jfall3 or jsw3 == 45:
                jfall3 = true
                return (left - right)
            if jfall3 or jsw3 == 42:
                jfall3 = true
                return (left * right)
            if jfall3 or not (jsw3 in [43, 45, 42]):
                jfall3 = true
                return (float(left) / right)
            break
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.s_startsWith_1(expression, "-"):
        var jcN167399 = J.s_substring_1(expression, 1)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        return (-number_1(jcN167399))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var open = J.s_indexOf_1(expression, 40)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if (((open >= 0) and J.s_endsWith_1(expression, ")"))) and not (jexc_pending[0] and JThrowable.pending != null):
        var function = J.s_substring_2(expression, 0, open)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN167656 = J.s_length_0(expression)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var arg = J.s_substring_2(expression, (((int(open + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN167656 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_contains_1(function, ".Swipe::"):
            return self.state.objectSwipe.measure_1(function)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if J.s_startsWith_1(function, "SwipeGesture::"):
            var jcN167841 = self.state.sceneTime_0()
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return self.state.swipe.value_2(function, jcN167841)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jsw4 = function
        var jfall4 = false
        var axes = null
        var centerX = null
        var mouseLayerX = null
        var centerY = null
        var mouseLayerY = null
        var divider = null
        var lhs = null
        var rhs = null
        var weight = null
        var boundary = null
        var from = null
        var last = null
        var first = null
        var idExpression = null
        var touchSeparator = null
        var touchId = null
        var moduloComma = null
        var divisor = null
        var powerComma = null
        var pixelComma = null
        var px = null
        var py = null
        var roundSeparator = null
        var precision = null
        var stepSeparator = null
        var limitSeparator = null
        var floatComma = null
        var comma = null
        var angleSeparator = null
        var axis = null
        var music = null
        var splitAt = null
        var sourceName = null
        var items = null
        var sought = null
        var separator = null
        var inventoryName = null
        var itemName = null
        var dot = null
        while true:
            if jfall4 or jsw4 == "Gamepads::GamepadCount":
                jfall4 = true
            if jfall4 or jsw4 == "Gamepads::this.gdUtil.GamepadCount":
                jfall4 = true
                return float(self.state.gamepadCount_0())
            if jfall4 or jsw4 == "SpriteMultitouchJoystick::StickAngle":
                jfall4 = true
            if jfall4 or jsw4 == "SpriteMultitouchJoystick::this.gdUtil.StickAngle":
                jfall4 = true
            if jfall4 or jsw4 == "SpriteMultitouchJoystick::StickForce":
                jfall4 = true
            if jfall4 or jsw4 == "SpriteMultitouchJoystick::this.gdUtil.StickForce":
                jfall4 = true
                if true:
                    separator = GDInstructionOperands.operator_2(arg, ",")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if (separator < 0):
                        return 0.0
                    var jcN168124 = J.s_substring_2(arg, 0, separator)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN168112 = number_1(jcN168124)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN168174 = J.s_substring_1(arg, (((int(separator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN168162 = text_1(jcN168174)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN168212 = J.s_endsWith_1(function, "StickAngle")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    return self.state.touchStick_3(J.jd2i(jcN168112), jcN168162, jcN168212)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
            if jfall4 or jsw4 == "Gamepads::StickAngle":
                jfall4 = true
            if jfall4 or jsw4 == "Gamepads::this.gdUtil.StickAngle":
                jfall4 = true
            if jfall4 or jsw4 == "Gamepads::StickForce":
                jfall4 = true
            if jfall4 or jsw4 == "Gamepads::this.gdUtil.StickForce":
                jfall4 = true
                if true:
                    var stickComma = GDInstructionOperands.operator_2(arg, ",")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN168399 = J.s_substring_2(arg, 0, stickComma)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN168387 = number_1(jcN168399)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN168449 = J.s_substring_1(arg, (((int(stickComma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN168437 = text_1(jcN168449)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN168487 = J.s_endsWith_1(function, "StickAngle")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    return self.state.stick_3(J.jd2i(jcN168387), jcN168437, jcN168487)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
            if jfall4 or jsw4 == "Gamepads::LastButtonID":
                jfall4 = true
            if jfall4 or jsw4 == "Gamepads::this.gdUtil.LastButtonID":
                jfall4 = true
                var jcN168570 = number_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return float(self.state.lastButtonId_1(J.jd2i(jcN168570)))
            if jfall4 or jsw4 == "Gamepads::AxisValue":
                jfall4 = true
            if jfall4 or jsw4 == "Gamepads::this.gdUtil.AxisValue":
                jfall4 = true
                if true:
                    var lastComma = GDInstructionOperands.operator_2(arg, ",")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN168730 = J.s_substring_2(arg, 0, lastComma)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var firstComma = GDInstructionOperands.operator_2(jcN168730, ",")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN168817 = J.s_substring_2(arg, 0, firstComma)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN168805 = number_1(jcN168817)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN168867 = J.s_substring_2(arg, (((int(firstComma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), lastComma)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN168855 = text_1(jcN168867)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN168925 = J.s_substring_1(arg, (((int(lastComma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN168913 = text_1(jcN168925)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    return float(self.state.axisValue_3(J.jd2i(jcN168805), jcN168855, jcN168913))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
            if jfall4 or jsw4 == "SettingsDialog::NumberValue":
                jfall4 = true
            if jfall4 or jsw4 == "SettingsDialog::this.gdUtil.NumberValue":
                jfall4 = true
                var jcN169028 = text_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return self.state.dialogs.number_1(jcN169028)
            if jfall4 or jsw4 == "StrFind":
                jfall4 = true
                if true:
                    separator = GDInstructionOperands.operator_2(arg, ",")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if (separator < 0):
                        return float(J.jint(-1))
                    var jcN169206 = J.s_substring_2(arg, 0, separator)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var searched = text_1(jcN169206)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN169287 = J.s_substring_1(arg, (((int(separator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN169275 = text_1(jcN169287)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    return float(J.s_indexOf_1(searched, jcN169275))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
            if jfall4 or jsw4 == "StrLength":
                jfall4 = true
                var jcN169356 = text_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return float(J.s_length_0(jcN169356))
            if jfall4 or jsw4 == "DistanceBetweenPositions":
                jfall4 = true
                return betweenPositions_2(arg, true)
            if jfall4 or jsw4 == "DeviceSensors::OrientationAlpha":
                jfall4 = true
            if jfall4 or jsw4 == "DeviceSensors::this.gdUtil.OrientationAlpha":
                jfall4 = true
                return self.state.orientationAlpha_0()
            if jfall4 or jsw4 == "DeviceSensors::OrientationBeta":
                jfall4 = true
            if jfall4 or jsw4 == "DeviceSensors::this.gdUtil.OrientationBeta":
                jfall4 = true
                return self.state.orientationBeta_0()
            if jfall4 or jsw4 == "DeviceSensors::OrientationGamma":
                jfall4 = true
            if jfall4 or jsw4 == "DeviceSensors::this.gdUtil.OrientationGamma":
                jfall4 = true
                return self.state.orientationGamma_0()
            if jfall4 or jsw4 == "SaveState::TimeSinceLastSave":
                jfall4 = true
            if jfall4 or jsw4 == "SaveState::this.gdUtil.TimeSinceLastSave":
                jfall4 = true
                var jcN169646 = self.state.sceneTime_0()
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return self.state.saves.elapsed_2(true, jcN169646)
            if jfall4 or jsw4 == "SaveState::TimeSinceLastLoad":
                jfall4 = true
            if jfall4 or jsw4 == "SaveState::this.gdUtil.TimeSinceLastLoad":
                jfall4 = true
                var jcN169732 = self.state.sceneTime_0()
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return self.state.saves.elapsed_2(false, jcN169732)
            if jfall4 or jsw4 == "ToRad":
                jfall4 = true
                var jcN169790 = number_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return Math.toRadians_1(jcN169790)
            if jfall4 or jsw4 == "ToDeg":
                jfall4 = true
                var jcN169851 = number_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return Math.toDegrees_1(jcN169851)
            if jfall4 or jsw4 == "cos":
                jfall4 = true
                var jcN169912 = number_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return Math.cos_1(jcN169912)
            if jfall4 or jsw4 == "sign":
                jfall4 = true
                var jcN169973 = number_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return Math.signum_1(jcN169973)
            if jfall4 or jsw4 == "sin":
                jfall4 = true
                var jcN170034 = number_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return Math.sin_1(jcN170034)
            if jfall4 or jsw4 == "atan2":
                jfall4 = true
                axes = GDInstructionOperands.operator_2(arg, ",")
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN170168 = J.s_substring_2(arg, 0, axes)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN170156 = number_1(jcN170168)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN170213 = J.s_substring_1(arg, (((int(axes + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN170201 = number_1(jcN170213)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return Math.atan2_2(jcN170156, jcN170201)
            if jfall4 or jsw4 == "AngleBetweenPositions":
                jfall4 = true
                return betweenPositions_2(arg, false)
            if jfall4 or jsw4 == "FindCenterOfObjects::CenterOfObjectsX":
                jfall4 = true
            if jfall4 or jsw4 == "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX":
                jfall4 = true
            if jfall4 or jsw4 == "FindCenterOfObjects::CenterOfObjectsY":
                jfall4 = true
            if jfall4 or jsw4 == "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY":
                jfall4 = true
                if true:
                    var jcN170375 = GDInstructionOperands.path_1(arg)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    collect_2(jcN170375, self.other_pGDInstructionOperands)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var horizontal = J.s_endsWith_1(function, "X")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var min = Integer.MAX_VALUE
                    var max = Integer.MIN_VALUE
                    for item in J.jiterable(self.other_pGDInstructionOperands):
                        if ((not item.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                            min = Math.min_2(min, (item.getXP_0() if horizontal else item.getYP_0()))
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            max = Math.max_2(max, (item.getX2_0() if horizontal else item.getY2_0()))
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if (max < min):
                        return float((((((int(self.state.cameraLeft_1("") + J.jdiv(self.util.SceneWindowWidth_0(), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if horizontal else (((int(self.state.cameraTop_1("") + J.jdiv(self.util.SceneWindowHeight_0(), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    return (float(((float(max) + float(min)))) / 2.0)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
            if jfall4 or jsw4 == "DungeonGenerator::RoomID":
                jfall4 = true
            if jfall4 or jsw4 == "DungeonGenerator::this.gdUtil.RoomID":
                jfall4 = true
            if jfall4 or jsw4 == "DungeonGenerator::NeighborCount":
                jfall4 = true
            if jfall4 or jsw4 == "DungeonGenerator::this.gdUtil.NeighborCount":
                jfall4 = true
                var jcN171095 = GDInstructionOperands.path_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                collect_2(jcN171095, self.other_pGDInstructionOperands)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN171142 = self.other_pGDInstructionOperands.isEmpty_0()
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return (float(0) if jcN171142 else numericVariable_2(sourceLayer_1(self.other_pGDInstructionOperands).gdObject, ("__DungeonGenerator.RoomID" if J.s_endsWith_1(function, "RoomID") else "__DungeonGenerator.Neighbors")))
            if jfall4 or jsw4 == "MinesweeperFunctions::NeighborCount":
                jfall4 = true
            if jfall4 or jsw4 == "MinesweeperFunctions::this.gdUtil.NeighborCount":
                jfall4 = true
                var jcN171293 = GDInstructionOperands.path_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                collect_2(jcN171293, self.other_pGDInstructionOperands)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN171340 = self.other_pGDInstructionOperands.isEmpty_0()
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return (float(0) if jcN171340 else numericVariable_2(sourceLayer_1(self.other_pGDInstructionOperands).gdObject, GDInstructionOperands.GRID_NEIGHBORS))
            if jfall4 or jsw4 == "Count":
                jfall4 = true
                var jcN171459 = GDInstructionOperands.path_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return float(countInstances_2(jcN171459, true))
            if jfall4 or jsw4 == "":
                jfall4 = true
            if jfall4 or jsw4 == "Variable":
                jfall4 = true
            if jfall4 or jsw4 == "VariableNumber":
                jfall4 = true
                var jcN171550 = J.s_contains_1(arg, "][")
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                if ((((jcN171550 or J.s_contains_1(arg, "].")) or J.s_contains_1(arg, ".VariableString(")) or J.s_contains_1(arg, "[\""))) and not (jexc_pending[0] and JThrowable.pending != null):
                    var jcN171665 = scope_1(arg)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN171687 = structurePath_1(arg)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    return numericVariable_2(jcN171665, jcN171687)
                elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return number_1(arg)
            if jfall4 or jsw4 == "GlobalVariable":
                jfall4 = true
                var jcN171783 = GDInstructionOperands.path_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return numericVariable_2(self.game, jcN171783)
            if jfall4 or jsw4 == "GetArgumentAsNumber":
                jfall4 = true
                if true:
                    var jcN171886 = GDInstructionOperands.unquote_1(arg)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN171866 = self.arguments.getOrDefault_2(jcN171886, 0)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN171859 = J.d_toString_0(jcN171866)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var argument = J.s_trim_0(jcN171859)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN171943 = J.s_isEmpty_0(argument)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    return (0.0 if jcN171943 else Double.parseDouble_1(argument))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
            if jfall4 or jsw4 == "SceneWindowWidth":
                jfall4 = true
            if jfall4 or jsw4 == "CameraWidth":
                jfall4 = true
                return float(self.util.SceneWindowWidth_0())
            if jfall4 or jsw4 == "ScreenHeight":
                jfall4 = true
            if jfall4 or jsw4 == "SceneWindowHeight":
                jfall4 = true
            if jfall4 or jsw4 == "CameraHeight":
                jfall4 = true
                return float(self.util.SceneWindowHeight_0())
            if jfall4 or jsw4 == "MouseX":
                jfall4 = true
            if jfall4 or jsw4 == "CursorX":
                jfall4 = true
                centerX = (float(float(self.util.SceneWindowWidth_0())) / 2.0)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                mouseLayerX = cameraLayer_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN172265 = self.state.projectedOrigin_2(mouseLayerX, true)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN172319 = self.util.MouseX_0()
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN172348 = self.state.cameraZoom_1(mouseLayerX)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return ((float(jcN172265) + centerX) + (float(((float(jcN172319) - centerX))) / jcN172348))
            if jfall4 or jsw4 == "MouseY":
                jfall4 = true
            if jfall4 or jsw4 == "CursorY":
                jfall4 = true
                centerY = (float(float(self.util.SceneWindowHeight_0())) / 2.0)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                mouseLayerY = cameraLayer_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN172535 = self.state.projectedOrigin_2(mouseLayerY, false)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN172589 = self.util.MouseY_0()
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN172618 = self.state.cameraZoom_1(mouseLayerY)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return ((float(jcN172535) + centerY) + (float(((float(jcN172589) - centerY))) / jcN172618))
            if jfall4 or jsw4 == "min":
                jfall4 = true
            if jfall4 or jsw4 == "max":
                jfall4 = true
                divider = GDInstructionOperands.operator_2(arg, ",")
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN172771 = J.s_substring_2(arg, 0, divider)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                lhs = number_1(jcN172771)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN172846 = J.s_substring_1(arg, (((int(divider + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                rhs = number_1(jcN172846)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN172902 = J.s_equals_1("min", function)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return (Math.min_2(lhs, rhs) if jcN172902 else Math.max_2(lhs, rhs))
            if jfall4 or jsw4 == "lerp":
                jfall4 = true
                weight = GDInstructionOperands.operator_2(arg, ",")
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN173109 = J.s_substring_2(arg, 0, weight)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                boundary = GDInstructionOperands.operator_2(jcN173109, ",")
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN173188 = J.s_substring_2(arg, 0, boundary)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                from = number_1(jcN173188)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN173271 = J.s_substring_2(arg, (((int(boundary + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), weight)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN173259 = number_1(jcN173271)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN173339 = J.s_substring_1(arg, (((int(weight + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return (from + (((jcN173259 - from)) * number_1(jcN173339)))
            if jfall4 or jsw4 == "clamp":
                jfall4 = true
                last = GDInstructionOperands.operator_2(arg, ",")
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN173492 = J.s_substring_2(arg, 0, last)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                first = GDInstructionOperands.operator_2(jcN173492, ",")
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN173573 = J.s_substring_2(arg, (((int(first + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), last)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN173561 = number_1(jcN173573)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN173648 = J.s_substring_1(arg, (((int(last + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN173636 = number_1(jcN173648)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN173698 = J.s_substring_2(arg, 0, first)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN173686 = number_1(jcN173698)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return Math.max_2(jcN173561, Math.min_2(jcN173636, jcN173686))
            if jfall4 or jsw4 == "PinchGesture::CurrentCenterX":
                jfall4 = true
            if jfall4 or jsw4 == "PinchGesture::this.gdUtil.CurrentCenterX":
                jfall4 = true
                var jcN173792 = text_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return self.state.pinchCenter_2(true, jcN173792)
            if jfall4 or jsw4 == "PinchGesture::CurrentCenterY":
                jfall4 = true
            if jfall4 or jsw4 == "PinchGesture::this.gdUtil.CurrentCenterY":
                jfall4 = true
                var jcN173873 = text_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return self.state.pinchCenter_2(false, jcN173873)
            if jfall4 or jsw4 == "StartedTouchOrMouseCount":
                jfall4 = true
            if jfall4 or jsw4 == "StartedTouchCount":
                jfall4 = true
                return float(self.state.startedTouches_0())
            if jfall4 or jsw4 == "StartedTouchOrMouseId":
                jfall4 = true
            if jfall4 or jsw4 == "StartedTouchId":
                jfall4 = true
                var jcN174005 = number_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return float(self.state.startedId_1(J.jd2i(jcN174005)))
            if jfall4 or jsw4 == "TouchX":
                jfall4 = true
            if jfall4 or jsw4 == "TouchY":
                jfall4 = true
                idExpression = arg
                touchSeparator = GDInstructionOperands.operator_2(idExpression, ",")
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                while ((touchSeparator >= 0)):
                    idExpression = J.s_substring_2(idExpression, 0, touchSeparator)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    touchSeparator = GDInstructionOperands.operator_2(idExpression, ",")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                touchId = J.jd2i(number_1(idExpression))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN174372 = J.s_equals_1("TouchX", function)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return float(self.state.touchCoordinate_2(touchId, jcN174372))
            if jfall4 or jsw4 == "ToNumber":
                jfall4 = true
                while true:
                    var jcN174442 = text_1(arg)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var jreturnN174422 = Double.parseDouble_1(jcN174442)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    return jreturnN174422
                    break
                if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "NumberFormatException")):
                    var invalid = JThrowable.take()
                    return 0.0
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
            if jfall4 or jsw4 == "sqrt":
                jfall4 = true
                var jcN174552 = number_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return Math.sqrt_1(jcN174552)
            if jfall4 or jsw4 == "mod":
                jfall4 = true
                moduloComma = GDInstructionOperands.operator_2(arg, ",")
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN174684 = J.s_substring_1(arg, (((int(moduloComma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                divisor = number_1(jcN174684)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return (float(0) if (divisor == 0.0) else J.jfrem(number_1(J.s_substring_2(arg, 0, moduloComma)), divisor))
            if jfall4 or jsw4 == "pow":
                jfall4 = true
                powerComma = GDInstructionOperands.operator_2(arg, ",")
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN174930 = J.s_substring_2(arg, 0, powerComma)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN174918 = number_1(jcN174930)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN174975 = J.s_substring_1(arg, (((int(powerComma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN174963 = number_1(jcN174975)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return Math.pow_2(jcN174918, jcN174963)
            if jfall4 or jsw4 == "floor":
                jfall4 = true
                var jcN175052 = number_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return Math.floor_1(jcN175052)
            if jfall4 or jsw4 == "ReadPixels::this.gdUtil.ReadPixelRed":
                jfall4 = true
            if jfall4 or jsw4 == "ReadPixels::this.gdUtil.ReadPixelGreen":
                jfall4 = true
            if jfall4 or jsw4 == "ReadPixels::this.gdUtil.ReadPixelBlue":
                jfall4 = true
            if jfall4 or jsw4 == "ReadPixels::this.gdUtil.ReadPixelAlpha":
                jfall4 = true
            if jfall4 or jsw4 == "ReadPixels::ReadPixelRed":
                jfall4 = true
            if jfall4 or jsw4 == "ReadPixels::ReadPixelGreen":
                jfall4 = true
            if jfall4 or jsw4 == "ReadPixels::ReadPixelBlue":
                jfall4 = true
            if jfall4 or jsw4 == "ReadPixels::ReadPixelAlpha":
                jfall4 = true
                pixelComma = GDInstructionOperands.operator_2(arg, ",")
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN175278 = J.s_substring_2(arg, 0, pixelComma)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                px = J.jd2i(number_1(jcN175278))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN175361 = J.s_substring_1(arg, (((int(pixelComma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                py = J.jd2i(number_1(jcN175361))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return self.state.channel_3(function, px, py)
            if jfall4 or jsw4 == "roundTo":
                jfall4 = true
                roundSeparator = GDInstructionOperands.operator_2(arg, ",")
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN175594 = J.s_substring_1(arg, (((int(roundSeparator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN175582 = number_1(jcN175594)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                precision = Math.pow_2(10, jcN175582)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN175690 = J.s_substring_2(arg, 0, roundSeparator)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN175678 = number_1(jcN175690)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return (float(Math.floor_1(((jcN175678 * precision) + 0.5))) / precision)
            if jfall4 or jsw4 == "round":
                jfall4 = true
                var jcN175789 = number_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return Math.floor_1((jcN175789 + 0.5))
            if jfall4 or jsw4 == "ceil":
                jfall4 = true
                var jcN175855 = number_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return Math.ceil_1(jcN175855)
            if jfall4 or jsw4 == "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX":
                jfall4 = true
            if jfall4 or jsw4 == "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY":
                jfall4 = true
            if jfall4 or jsw4 == "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX":
                jfall4 = true
            if jfall4 or jsw4 == "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY":
                jfall4 = true
                var jcN175958 = J.s_endsWith_1(function, "X")
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return groupCenter_2(arg, jcN175958)
            if jfall4 or jsw4 == "PlayingCard::Value":
                jfall4 = true
            if jfall4 or jsw4 == "PlayingCard::this.gdUtil.Value":
                jfall4 = true
            if jfall4 or jsw4 == "PlayingCard::SuiteId":
                jfall4 = true
            if jfall4 or jsw4 == "PlayingCard::this.gdUtil.SuiteId":
                jfall4 = true
                var jcN176059 = number_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN176109 = J.s_lastIndexOf_1(function, "::")
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN176088 = J.s_substring_1(function, (((int(jcN176109 + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN176081 = J.s_replace_2(jcN176088, "this.gdUtil.", "")
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return GDInstructionOperands.cardNumber_2(jcN176059, jcN176081)
            if jfall4 or jsw4 == "PlayingCard::Count":
                jfall4 = true
            if jfall4 or jsw4 == "PlayingCard::this.gdUtil.Count":
                jfall4 = true
                return float((((int(GDInstructionOperands.RANKS_PER_SUIT * GDInstructionOperands.SUITS) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jfall4 or jsw4 == "RectangleMovement::DistanceToClosestEdge":
                jfall4 = true
            if jfall4 or jsw4 == "RectangleMovement::this.gdUtil.DistanceToClosestEdge":
                jfall4 = true
                if true:
                    var edgeSeparator = GDInstructionOperands.operator_2(arg, ",")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if (edgeSeparator < 0):
                        return 0.0
                    var jcN176377 = J.s_substring_2(arg, 0, edgeSeparator)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN176370 = J.s_trim_0(jcN176377)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    rectangleObjects_1(jcN176370)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if self.other_pGDInstructionOperands.isEmpty_0():
                        return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var center = sourceLayer_1(self.other_pGDInstructionOperands)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN176531 = J.s_substring_1(arg, (((int(edgeSeparator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN176524 = J.s_trim_0(jcN176531)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    rectangleObjects_1(jcN176524)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if self.other_pGDInstructionOperands.isEmpty_0():
                        return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN176637 = sourceLayer_1(self.other_pGDInstructionOperands)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    return GDInstructionOperands.distanceToClosestEdge_2(center, jcN176637)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
            if jfall4 or jsw4 == "PlayingCard::MaxValue":
                jfall4 = true
            if jfall4 or jsw4 == "PlayingCard::this.gdUtil.MaxValue":
                jfall4 = true
                return float((((int(GDInstructionOperands.RANKS_PER_SUIT - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jfall4 or jsw4 == "CurvedMovement::PathEndX":
                jfall4 = true
            if jfall4 or jsw4 == "CurvedMovement::PathEndY":
                jfall4 = true
            if jfall4 or jsw4 == "CurvedMovement::this.gdUtil.PathEndX":
                jfall4 = true
            if jfall4 or jsw4 == "CurvedMovement::this.gdUtil.PathEndY":
                jfall4 = true
                var jcN176811 = text_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN176833 = J.s_endsWith_1(function, "X")
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return self.state.curves.endpoint_2(jcN176811, jcN176833)
            if jfall4 or jsw4 == "XFromAngleAndDistance":
                jfall4 = true
            if jfall4 or jsw4 == "YFromAngleAndDistance":
                jfall4 = true
                if true:
                    splitAt = GDInstructionOperands.operator_2(arg, ",")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if (splitAt < 0):
                        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1("Expected angle and distance"))
                        return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN177052 = J.s_substring_2(arg, 0, splitAt)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN177040 = number_1(jcN177052)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var radians = Math.toRadians_1(jcN177040)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN177129 = J.s_substring_1(arg, (((int(splitAt + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var distance = number_1(jcN177129)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN177200 = J.s_startsWith_1(function, "X")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    return (distance * ((Math.cos_1(radians) if jcN177200 else Math.sin_1(radians))))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
            if jfall4 or jsw4 == "Choose::RandomNumber":
                jfall4 = true
            if jfall4 or jsw4 == "Choose::this.gdUtil.RandomNumber":
                jfall4 = true
                var jcN177332 = choose_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return GDInstructionOperands.parseChoice_1(jcN177332)
            if jfall4 or jsw4 == "RandomWithStep":
                jfall4 = true
                stepSeparator = GDInstructionOperands.operator_2(arg, ",")
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN177469 = J.s_substring_2(arg, 0, stepSeparator)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                limitSeparator = GDInstructionOperands.operator_2(jcN177469, ",")
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN177556 = J.s_substring_2(arg, 0, limitSeparator)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN177544 = number_1(jcN177556)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN177609 = J.s_substring_2(arg, (((int(limitSeparator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), stepSeparator)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN177597 = number_1(jcN177609)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN177675 = J.s_substring_1(arg, (((int(stepSeparator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN177663 = number_1(jcN177675)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return self.util.RandomWithStep_3_int_int_int(J.jd2i(jcN177544), J.jd2i(jcN177597), J.jd2i(jcN177663))
            if jfall4 or jsw4 == "Noise::Seed":
                jfall4 = true
            if jfall4 or jsw4 == "Noise::this.gdUtil.Seed":
                jfall4 = true
                return float(self.state.noise.seed_0())
            if jfall4 or jsw4 == "Noise::Simplex2":
                jfall4 = true
            if jfall4 or jsw4 == "Noise::this.gdUtil.Simplex2":
                jfall4 = true
                if true:
                    var noiseSeparator = GDInstructionOperands.operator_2(arg, ",")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN177915 = J.s_substring_2(arg, 0, noiseSeparator)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN177903 = number_1(jcN177915)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN177960 = J.s_substring_1(arg, (((int(noiseSeparator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN177948 = number_1(jcN177960)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    return self.state.noise2d_3("", jcN177903, jcN177948)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
            if jfall4 or jsw4 == "Noise::Noise2d":
                jfall4 = true
            if jfall4 or jsw4 == "Noise::this.gdUtil.Noise2d":
                jfall4 = true
                if true:
                    var noiseSecondComma = GDInstructionOperands.operator_2(arg, ",")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN178133 = J.s_substring_2(arg, 0, noiseSecondComma)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var noiseFirstComma = GDInstructionOperands.operator_2(jcN178133, ",")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN178212 = J.s_substring_2(arg, 0, noiseFirstComma)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var generator = text_1(jcN178212)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN178304 = J.s_substring_2(arg, (((int(noiseFirstComma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), noiseSecondComma)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN178292 = number_1(jcN178304)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN178362 = J.s_substring_1(arg, (((int(noiseSecondComma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN178350 = number_1(jcN178362)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    return self.state.noise2d_3(generator, jcN178292, jcN178350)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
            if jfall4 or jsw4 == "ExtendedMath::Map":
                jfall4 = true
            if jfall4 or jsw4 == "ExtendedMath::this.gdUtil.Map":
                jfall4 = true
                if true:
                    var numbers = J.jnewarray(5, 0.0)
                    var end = J.s_length_0(arg)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if true:
                        var index = 4
                        while ((index >= 0)):
                            var jcN178575 = J.s_substring_2(arg, 0, end)
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            var start = GDInstructionOperands.operator_2(jcN178575, ",")
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            var jcN178663 = J.s_substring_2(arg, (((int(start + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), end)
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            var jcN178651 = number_1(jcN178663)
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            numbers[index] = jcN178651
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            end = start
                            index = J.jint(index - 1)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if (numbers[2] == numbers[1]):
                        return numbers[3]
                    return (numbers[3] + (float((((numbers[0] - numbers[1])) * ((numbers[4] - numbers[3])))) / ((numbers[2] - numbers[1]))))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
            if jfall4 or jsw4 == "RandomFloat":
                jfall4 = true
                var jcN179065 = number_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return float(self.util.RandomFloat_1(jcN179065))
            if jfall4 or jsw4 == "RandomFloatInRange":
                jfall4 = true
                floatComma = GDInstructionOperands.operator_2(arg, ",")
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN179202 = J.s_substring_2(arg, 0, floatComma)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN179190 = number_1(jcN179202)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN179247 = J.s_substring_1(arg, (((int(floatComma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN179235 = number_1(jcN179247)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return float(self.util.RandomFloatInRange_2_double_double(jcN179190, jcN179235))
            if jfall4 or jsw4 == "RandomInRange":
                jfall4 = true
                comma = GDInstructionOperands.operator_2(arg, ",")
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN179403 = J.s_substring_2(arg, 0, comma)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN179391 = number_1(jcN179403)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN179456 = J.s_substring_1(arg, (((int(comma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN179444 = number_1(jcN179456)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return float(self.util.RandomInRange_2(J.jd2i(jcN179391), J.jd2i(jcN179444)))
            if jfall4 or jsw4 == "Random":
                jfall4 = true
                var jcN179544 = number_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return self.util.Random_1_int(J.jd2i(jcN179544))
            if jfall4 or jsw4 == "DialogueTree::OptionsCount":
                jfall4 = true
            if jfall4 or jsw4 == "DialogueTree::this.gdUtil.OptionsCount":
                jfall4 = true
                return float(self.state.dialogue.optionCount_0())
            if jfall4 or jsw4 == "AngleDifference":
                jfall4 = true
                angleSeparator = GDInstructionOperands.operator_2(arg, ",")
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN179747 = J.s_substring_2(arg, 0, angleSeparator)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN179735 = number_1(jcN179747)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN179792 = J.s_substring_1(arg, (((int(angleSeparator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN179780 = number_1(jcN179792)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return Math.IEEEremainder_2((jcN179735 - jcN179780), 360.0)
            if jfall4 or jsw4 == "exp":
                jfall4 = true
                var jcN179874 = number_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return Math.exp_1(jcN179874)
            if jfall4 or jsw4 == "abs":
                jfall4 = true
                var jcN179935 = number_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return Math.abs_1(jcN179935)
            if jfall4 or jsw4 == "MousePointerLock::MovementX":
                jfall4 = true
            if jfall4 or jsw4 == "MousePointerLock::this.gdUtil.MovementX":
                jfall4 = true
            if jfall4 or jsw4 == "MousePointerLock::MovementY":
                jfall4 = true
            if jfall4 or jsw4 == "MousePointerLock::this.gdUtil.MovementY":
                jfall4 = true
                var jcN180046 = self.util.MouseX_0()
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN180065 = self.util.MouseY_0()
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                self.state.relativePointer.hover_2(jcN180046, jcN180065)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return (self.state.relativePointer.dx if J.s_endsWith_1(function, "MovementX") else self.state.relativePointer.dy)
            if jfall4 or jsw4 == "MousePointerLock::TouchSpeedFactor":
                jfall4 = true
            if jfall4 or jsw4 == "MousePointerLock::this.gdUtil.TouchSpeedFactor":
                jfall4 = true
                return self.state.relativePointer.touchSpeed
            if jfall4 or jsw4 == "MousePointerLock::TouchX":
                jfall4 = true
            if jfall4 or jsw4 == "MousePointerLock::this.gdUtil.TouchX":
                jfall4 = true
            if jfall4 or jsw4 == "MousePointerLock::TouchY":
                jfall4 = true
            if jfall4 or jsw4 == "MousePointerLock::this.gdUtil.TouchY":
                jfall4 = true
                var jcN180313 = number_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN180340 = J.s_endsWith_1(function, "TouchX")
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return float(self.state.touchCoordinate_2(J.jd2i(jcN180313), jcN180340))
            if jfall4 or jsw4 == "WithThreeJS::this.gdUtil.CameraAngle":
                jfall4 = true
                axis = text_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                if J.s_equals_1("X", axis):
                    return (-Math.IEEEremainder_2(self.state.cameraPitch, 360))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                if J.s_equals_1("Y", axis):
                    return Math.IEEEremainder_2(self.state.cameraYaw, 360)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                JThrowable.jraise(UnsupportedOperationException.new().jinit_UnsupportedOperationException_1((J.jstrs("Camera axis ") + J.jstrs(axis))))
                return 0.0
            if jfall4 or jsw4 == "TimerElapsedTime":
                jfall4 = true
                var jcN180678 = text_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return self.state.timerSeconds_1(jcN180678)
            if jfall4 or jsw4 == "Raycaster3D::IntersectionX":
                jfall4 = true
            if jfall4 or jsw4 == "Raycaster3D::this.gdUtil.IntersectionX":
                jfall4 = true
                return self.state.intersectionX
            if jfall4 or jsw4 == "Raycaster3D::IntersectionY":
                jfall4 = true
            if jfall4 or jsw4 == "Raycaster3D::this.gdUtil.IntersectionY":
                jfall4 = true
                return self.state.intersectionY
            if jfall4 or jsw4 == "ColorConversion::Hue":
                jfall4 = true
            if jfall4 or jsw4 == "ColorConversion::this.gdUtil.Hue":
                jfall4 = true
                var jcN180888 = text_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN180871 = GDInstruction.tintColor_1(jcN180888)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return (GDRecolorizer.Hsl.new().jinit_Hsl_1(jcN180871).hue * 360.0)
            if jfall4 or jsw4 == "ColorConversion::Saturation":
                jfall4 = true
            if jfall4 or jsw4 == "ColorConversion::this.gdUtil.Saturation":
                jfall4 = true
                var jcN181002 = text_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN180985 = GDInstruction.tintColor_1(jcN181002)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return (GDRecolorizer.Hsl.new().jinit_Hsl_1(jcN180985).saturation * 100.0)
            if jfall4 or jsw4 == "ColorConversion::Lightness":
                jfall4 = true
            if jfall4 or jsw4 == "ColorConversion::this.gdUtil.Lightness":
                jfall4 = true
                var jcN181116 = text_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN181099 = GDInstruction.tintColor_1(jcN181116)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return (GDRecolorizer.Hsl.new().jinit_Hsl_1(jcN181099).lightness * 100.0)
            if jfall4 or jsw4 == "LinkTools::CostSum":
                jfall4 = true
            if jfall4 or jsw4 == "LinkTools::this.gdUtil.CostSum":
                jfall4 = true
                var jcN181193 = J.s_trim_0(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                collect_2(jcN181193, self.other_pGDInstructionOperands)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                if self.other_pGDInstructionOperands.isEmpty_0():
                    return 0.0
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN181283 = sourceLayer_1(self.other_pGDInstructionOperands)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return numericVariable_2(jcN181283.gdObject, GDLinkedGrid.jget_DISTANCE())
            if jfall4 or jsw4 == "FPS::FPS":
                jfall4 = true
            if jfall4 or jsw4 == "FPS::PreciseFPS":
                jfall4 = true
                return self.state.frameRate_0()
            if jfall4 or jsw4 == "TimeDelta":
                jfall4 = true
                return self.util.TimeDelta_0()
            if jfall4 or jsw4 == "SoundChannelVolume":
                jfall4 = true
            if jfall4 or jsw4 == "MusicChannelVolume":
                jfall4 = true
                if true:
                    var jcN181484 = J.s_equals_1("SoundChannelVolume", function)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN181552 = number_1(arg)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var volumeChannel = ((self.game.soundChannels if jcN181484 else self.game.musicChannels)).get_1(J.jd2i(jcN181552))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    return (float(0) if (volumeChannel == null) else (float(volumeChannel.volume) + volumeChannel.volumeFraction))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
            if jfall4 or jsw4 == "MusicChannelPlayingOffset":
                jfall4 = true
                var jcN181737 = number_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                music = self.game.musicChannels.get_1(J.jd2i(jcN181737))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return (float(0) if (music == null) else (float(float(music.player.getMediaTime_0())) / 1000000.0))
            if jfall4 or jsw4 == "TimeFromStart":
                jfall4 = true
                return (float(self.state.sceneTime_0()) * 0.001)
            if jfall4 or jsw4 == "TimeScale":
                jfall4 = true
                return self.state.timeScale
            if jfall4 or jsw4 == "LayerTimeScale":
                jfall4 = true
                var jcN181985 = text_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return self.state.layerTimeScale.getOrDefault_2(jcN181985, 1.0)
            if jfall4 or jsw4 == "Time":
                jfall4 = true
                var jcN182053 = text_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return float(self.util.Time__1(jcN182053))
            if jfall4 or jsw4 == "CameraZoom":
                jfall4 = true
                var jcN182117 = cameraLayer_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return self.state.cameraZoom_1(jcN182117)
            if jfall4 or jsw4 == "CameraX":
                jfall4 = true
            if jfall4 or jsw4 == "CameraCenterX":
                jfall4 = true
                var jcN182198 = cameraLayer_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN182178 = self.state.cameraLeft_1(jcN182198)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return (float(jcN182178) + (float(float(self.util.SceneWindowWidth_0())) / 2.0))
            if jfall4 or jsw4 == "CameraY":
                jfall4 = true
            if jfall4 or jsw4 == "CameraCenterY":
                jfall4 = true
                var jcN182308 = cameraLayer_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN182288 = self.state.cameraTop_1(jcN182308)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return (float(jcN182288) + (float(float(self.util.SceneWindowHeight_0())) / 2.0))
            if jfall4 or jsw4 == "CameraRotation":
                jfall4 = true
            if jfall4 or jsw4 == "VueRotation":
                jfall4 = true
            if jfall4 or jsw4 == "CameraAngle":
                jfall4 = true
                var jcN182435 = cameraLayer_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return self.state.cameraAngles.getOrDefault_2(jcN182435, 0.0)
            if jfall4 or jsw4 == "CameraBorderLeft":
                jfall4 = true
                var jcN182503 = cameraLayer_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return float(self.state.cameraLeft_1(jcN182503))
            if jfall4 or jsw4 == "CameraBorderTop":
                jfall4 = true
                var jcN182567 = cameraLayer_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return float(self.state.cameraTop_1(jcN182567))
            if jfall4 or jsw4 == "CameraBorderRight":
                jfall4 = true
                var jcN182635 = cameraLayer_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN182615 = self.state.cameraLeft_1(jcN182635)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return float((((int(jcN182615 + self.util.SceneWindowWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jfall4 or jsw4 == "CameraBorderBottom":
                jfall4 = true
                var jcN182723 = cameraLayer_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN182703 = self.state.cameraTop_1(jcN182723)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return float((((int(jcN182703 + self.util.SceneWindowHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jfall4 or jsw4 == "ArrayTools::IndexOf":
                jfall4 = true
            if jfall4 or jsw4 == "ArrayTools::this.gdUtil.IndexOf":
                jfall4 = true
                splitAt = GDInstructionOperands.operator_2(arg, ",")
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                if (splitAt < 0):
                    return float(J.jint(-1))
                var jcN182941 = J.s_substring_2(arg, 0, splitAt)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN182934 = J.s_trim_0(jcN182941)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                sourceName = GDInstructionOperands.path_1(jcN182934)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN183029 = scope_1(sourceName)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                items = self.variables.get_2(jcN183029, sourceName)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN183091 = J.d_getClass_0(items)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                if ((not jcN183091.isArray_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                    return float(J.jint(-1))
                elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN183160 = J.s_substring_1(arg, (((int(splitAt + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                sought = number_1(jcN183160)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                if true:
                    var at = 0
                    while ((at < JArray.getLength_1(items))) and not (jexc_pending[0] and JThrowable.pending != null):
                        var item = JArray.get_2(items, at)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if ((J.jinstanceof(item, "Number") and (J.d_doubleValue_0((item)) == sought))) and not (jexc_pending[0] and JThrowable.pending != null):
                            return float(at)
                        elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        at = J.jint(at + 1)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return float(J.jint(-1))
            if jfall4 or jsw4 == "Inventory::Count":
                jfall4 = true
            if jfall4 or jsw4 == "Inventories::ItemCount":
                jfall4 = true
            if jfall4 or jsw4 == "Inventories::this.gdUtil.ItemCount":
                jfall4 = true
            if jfall4 or jsw4 == "Inventories::ItemCapacity":
                jfall4 = true
            if jfall4 or jsw4 == "Inventories::this.gdUtil.ItemCapacity":
                jfall4 = true
                separator = GDInstructionOperands.operator_2(arg, ",")
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                if (separator < 0):
                    return 0.0
                var jcN183673 = J.s_substring_2(arg, 0, separator)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                inventoryName = text_1(jcN183673)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN183752 = J.s_substring_1(arg, (((int(separator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                itemName = text_1(jcN183752)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                if J.s_isEmpty_0(itemName):
                    return 0.0
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN183916 = J.s_endsWith_1(function, "ItemCapacity")
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return numericVariable_2(self.scene, (J.jstrs((J.jstrs((J.jstrs((J.jstrs("Inventories.") + J.jstrs(inventoryName))) + J.jstrs("."))) + J.jstrs(itemName))) + J.jstr(((".Capacity" if jcN183916 else ".Count")))))
            if jfall4 or jsw4 == "SceneInstancesCount":
                jfall4 = true
                var jcN183984 = GDInstructionOperands.path_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return float(countInstances_2(jcN183984, false))
            if jfall4 or jsw4 == "PickedInstancesCount":
                jfall4 = true
                var jcN184049 = GDInstructionOperands.path_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return float(countInstances_2(jcN184049, true))
            if jfall4 or jsw4 == "VariableChildCount":
                jfall4 = true
                var jcN184122 = scope_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN184147 = J.s_contains_1(arg, "][")
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return float(self.variables.count_2(jcN184122, (structurePath_1(arg) if jcN184147 else GDInstructionOperands.path_1(arg))))
            if jfall4 or jsw4 == "GlobalVariableChildCount":
                jfall4 = true
                var jcN184273 = GDInstructionOperands.path_1(arg)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return float(self.variables.count_2(self.game, jcN184273))
            if jfall4 or not (jsw4 in ["Gamepads::GamepadCount", "Gamepads::this.gdUtil.GamepadCount", "SpriteMultitouchJoystick::StickAngle", "SpriteMultitouchJoystick::this.gdUtil.StickAngle", "SpriteMultitouchJoystick::StickForce", "SpriteMultitouchJoystick::this.gdUtil.StickForce", "Gamepads::StickAngle", "Gamepads::this.gdUtil.StickAngle", "Gamepads::StickForce", "Gamepads::this.gdUtil.StickForce", "Gamepads::LastButtonID", "Gamepads::this.gdUtil.LastButtonID", "Gamepads::AxisValue", "Gamepads::this.gdUtil.AxisValue", "SettingsDialog::NumberValue", "SettingsDialog::this.gdUtil.NumberValue", "StrFind", "StrLength", "DistanceBetweenPositions", "DeviceSensors::OrientationAlpha", "DeviceSensors::this.gdUtil.OrientationAlpha", "DeviceSensors::OrientationBeta", "DeviceSensors::this.gdUtil.OrientationBeta", "DeviceSensors::OrientationGamma", "DeviceSensors::this.gdUtil.OrientationGamma", "SaveState::TimeSinceLastSave", "SaveState::this.gdUtil.TimeSinceLastSave", "SaveState::TimeSinceLastLoad", "SaveState::this.gdUtil.TimeSinceLastLoad", "ToRad", "ToDeg", "cos", "sign", "sin", "atan2", "AngleBetweenPositions", "FindCenterOfObjects::CenterOfObjectsX", "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX", "FindCenterOfObjects::CenterOfObjectsY", "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY", "DungeonGenerator::RoomID", "DungeonGenerator::this.gdUtil.RoomID", "DungeonGenerator::NeighborCount", "DungeonGenerator::this.gdUtil.NeighborCount", "MinesweeperFunctions::NeighborCount", "MinesweeperFunctions::this.gdUtil.NeighborCount", "Count", "", "Variable", "VariableNumber", "GlobalVariable", "GetArgumentAsNumber", "SceneWindowWidth", "CameraWidth", "ScreenHeight", "SceneWindowHeight", "CameraHeight", "MouseX", "CursorX", "MouseY", "CursorY", "min", "max", "lerp", "clamp", "PinchGesture::CurrentCenterX", "PinchGesture::this.gdUtil.CurrentCenterX", "PinchGesture::CurrentCenterY", "PinchGesture::this.gdUtil.CurrentCenterY", "StartedTouchOrMouseCount", "StartedTouchCount", "StartedTouchOrMouseId", "StartedTouchId", "TouchX", "TouchY", "ToNumber", "sqrt", "mod", "pow", "floor", "ReadPixels::this.gdUtil.ReadPixelRed", "ReadPixels::this.gdUtil.ReadPixelGreen", "ReadPixels::this.gdUtil.ReadPixelBlue", "ReadPixels::this.gdUtil.ReadPixelAlpha", "ReadPixels::ReadPixelRed", "ReadPixels::ReadPixelGreen", "ReadPixels::ReadPixelBlue", "ReadPixels::ReadPixelAlpha", "roundTo", "round", "ceil", "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX", "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY", "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX", "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY", "PlayingCard::Value", "PlayingCard::this.gdUtil.Value", "PlayingCard::SuiteId", "PlayingCard::this.gdUtil.SuiteId", "PlayingCard::Count", "PlayingCard::this.gdUtil.Count", "RectangleMovement::DistanceToClosestEdge", "RectangleMovement::this.gdUtil.DistanceToClosestEdge", "PlayingCard::MaxValue", "PlayingCard::this.gdUtil.MaxValue", "CurvedMovement::PathEndX", "CurvedMovement::PathEndY", "CurvedMovement::this.gdUtil.PathEndX", "CurvedMovement::this.gdUtil.PathEndY", "XFromAngleAndDistance", "YFromAngleAndDistance", "Choose::RandomNumber", "Choose::this.gdUtil.RandomNumber", "RandomWithStep", "Noise::Seed", "Noise::this.gdUtil.Seed", "Noise::Simplex2", "Noise::this.gdUtil.Simplex2", "Noise::Noise2d", "Noise::this.gdUtil.Noise2d", "ExtendedMath::Map", "ExtendedMath::this.gdUtil.Map", "RandomFloat", "RandomFloatInRange", "RandomInRange", "Random", "DialogueTree::OptionsCount", "DialogueTree::this.gdUtil.OptionsCount", "AngleDifference", "exp", "abs", "MousePointerLock::MovementX", "MousePointerLock::this.gdUtil.MovementX", "MousePointerLock::MovementY", "MousePointerLock::this.gdUtil.MovementY", "MousePointerLock::TouchSpeedFactor", "MousePointerLock::this.gdUtil.TouchSpeedFactor", "MousePointerLock::TouchX", "MousePointerLock::this.gdUtil.TouchX", "MousePointerLock::TouchY", "MousePointerLock::this.gdUtil.TouchY", "WithThreeJS::this.gdUtil.CameraAngle", "TimerElapsedTime", "Raycaster3D::IntersectionX", "Raycaster3D::this.gdUtil.IntersectionX", "Raycaster3D::IntersectionY", "Raycaster3D::this.gdUtil.IntersectionY", "ColorConversion::Hue", "ColorConversion::this.gdUtil.Hue", "ColorConversion::Saturation", "ColorConversion::this.gdUtil.Saturation", "ColorConversion::Lightness", "ColorConversion::this.gdUtil.Lightness", "LinkTools::CostSum", "LinkTools::this.gdUtil.CostSum", "FPS::FPS", "FPS::PreciseFPS", "TimeDelta", "SoundChannelVolume", "MusicChannelVolume", "MusicChannelPlayingOffset", "TimeFromStart", "TimeScale", "LayerTimeScale", "Time", "CameraZoom", "CameraX", "CameraCenterX", "CameraY", "CameraCenterY", "CameraRotation", "VueRotation", "CameraAngle", "CameraBorderLeft", "CameraBorderTop", "CameraBorderRight", "CameraBorderBottom", "ArrayTools::IndexOf", "ArrayTools::this.gdUtil.IndexOf", "Inventory::Count", "Inventories::ItemCount", "Inventories::this.gdUtil.ItemCount", "Inventories::ItemCapacity", "Inventories::this.gdUtil.ItemCapacity", "SceneInstancesCount", "PickedInstancesCount", "VariableChildCount", "GlobalVariableChildCount"]):
                jfall4 = true
                dot = J.s_indexOf_1(function, 46)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                if (dot > 0):
                    var name = J.s_substring_2(function, 0, dot)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var method = J.s_substring_1(function, (((int(dot + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var layer = null
                    var jcN184581 = self.selection.size_0()
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if (((self.selected < jcN184581) and J.s_equals_1(name, self.selection.get_1(self.selected).gdObject.name))) and not (jexc_pending[0] and JThrowable.pending != null):
                        layer = self.selection.get_1(self.selected)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                    else:
                        collect_2(name, self.other_pGDInstructionOperands)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if self.other_pGDInstructionOperands.isEmpty_0():
                            return 0.0
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        layer = sourceLayer_1(self.other_pGDInstructionOperands)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var behaviorSeparator = J.s_indexOf_1(method, "::")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if not J.jsame(layer.dialogueBox, GDDialogueBox.jget_EMPTY()):
                        if J.s_equals_1(method, "LineCount"):
                            return float(layer.dialogueBox.lineCount_0())
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if J.s_equals_1(method, "CurrentLineIndex"):
                            return float(layer.dialogueBox.lineIndex_0())
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if ((not J.jsame(layer.weaponHud, GDWeaponHud.jget_EMPTY()) and J.s_equals_1(method, "ActiveSlot"))) and not (jexc_pending[0] and JThrowable.pending != null):
                        return layer.weaponHud.selected_0()
                    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if J.s_startsWith_1(method, "FireBullet::"):
                        var jcN185264 = J.s_length_0("FireBullet::")
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN185247 = J.s_substring_1(method, jcN185264)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var stat = GDInstructionOperands.term_1(jcN185247)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if J.s_equals_1(stat, "ReloadTimeLeft"):
                            var jrN185367 = layer.gdObject
                            var jcN185355 = numericVariable_2(jrN185367, "__behavior.FireBullet.ReloadDuration")
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            var jcN185389 = self.state.readObjectTimer_2(layer, "__FireBullet.ReloadingTimer")
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            return Math.max_2(0, (jcN185355 - jcN185389))
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN185445 = J.s_equals_1(stat, "ShotsPerReload")
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if ((((jcN185445 or J.s_equals_1(stat, "ShotsBeforeNextReload")) or J.s_equals_1(stat, "AmmoQuantity")) or J.s_equals_1(stat, "ReloadDuration"))) and not (jexc_pending[0] and JThrowable.pending != null):
                            return numericVariable_2(layer.gdObject, (J.jstrs("__behavior.FireBullet.") + J.jstrs(stat)))
                        elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if not J.jsame(layer.upgradePicker, GDUpgradePicker.jget_EMPTY()):
                        var jcN185654 = J.s_equals_1(method, "RerollCount")
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if ((jcN185654 or J.s_equals_1(method, "this.gdUtil.RerollCount"))) and not (jexc_pending[0] and JThrowable.pending != null):
                            return float(layer.upgradePicker.rerolls)
                        elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN185744 = J.s_equals_1(method, "CardCount")
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if ((jcN185744 or J.s_equals_1(method, "this.gdUtil.CardCount"))) and not (jexc_pending[0] and JThrowable.pending != null):
                            return float(layer.upgradePicker.count_0())
                        elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if J.s_startsWith_1(method, "PlayingCard::"):
                        return behaviorValue_3(layer, function, arg)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if ((((behaviorSeparator > 0) and J.s_endsWith_1(method, "Id")) and J.s_isEmpty_0(arg))) and not (jexc_pending[0] and JThrowable.pending != null):
                        var behavior = J.s_substring_2(method, 0, (((int(behaviorSeparator + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN186093 = J.s_substring_1(method, (((int(behaviorSeparator + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var property = GDInstructionOperands.term_1(jcN186093)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        return numericVariable_2(layer.gdObject, (J.jstrs(behavior) + J.jstrs(property)))
                    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN186212 = J.s_equals_1(method, "TweenBehavior::Progress")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if ((jcN186212 or J.s_equals_1(method, "TweenBehavior::this.gdUtil.Progress"))) and not (jexc_pending[0] and JThrowable.pending != null):
                        var jcN186303 = text_1(arg)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN186325 = self.state.sceneTime_0()
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        return self.state.tweens.progress_3(layer, jcN186303, jcN186325)
                    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN186361 = J.s_equals_1("JoystickAngle", method)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if (((jcN186361 or J.s_equals_1("JoystickForce", method)) or J.s_equals_1("StickAngle", method))) and not (jexc_pending[0] and JThrowable.pending != null):
                        var jcN186472 = J.s_equals_1("JoystickForce", method)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        return self.state.joystick_2(layer, (not jcN186472))
                    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if ((J.s_equals_1("StickForce", method) and J.jinstanceof(layer.gdObject, "SoftJoystickInterface"))) and not (jexc_pending[0] and JThrowable.pending != null):
                        return self.state.joystick_2(layer, false)
                    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN186614 = J.s_equals_1(method, "PlatformerObject::MaxSpeed")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if ((jcN186614 or J.s_equals_1(method, "PlatformerObject::this.gdUtil.MaxSpeed"))) and not (jexc_pending[0] and JThrowable.pending != null):
                        return self.state.platforms.maximumSpeed_1(layer)
                    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if J.s_startsWith_1(method, "PlatformerObject::"):
                        var jcN186767 = J.s_substring_1(method, (((int(behaviorSeparator + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var setting = J.s_replace_2(jcN186767, "this.gdUtil.", "")
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jsw5 = setting
                        var jfall5 = false
                        while true:
                            if jfall5 or jsw5 == "Gravity":
                                jfall5 = true
                                return self.state.platforms.gravity_1(layer)
                            if jfall5 or jsw5 == "MaxFallingSpeed":
                                jfall5 = true
                                return self.state.platforms.maxFall_1(layer)
                            if jfall5 or jsw5 == "JumpSustainTime":
                                jfall5 = true
                                return self.state.platforms.sustain_1(layer)
                            if jfall5 or jsw5 == "JumpSpeed":
                                jfall5 = true
                                return self.state.platforms.jumpSpeed_1(layer)
                            break
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if J.s_startsWith_1(method, "PlatformerEvaluator::"):
                        var jcN187137 = J.s_substring_1(method, (((int(behaviorSeparator + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var measurement = J.s_replace_2(jcN187137, "this.gdUtil.", "")
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jumpSeparator = GDInstructionOperands.operator_2(arg, ",")
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN187269 = J.s_equals_1(measurement, "JumpPeakY")
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if ((jcN187269 or J.s_equals_1(measurement, "JumpPeakTime"))) and not (jexc_pending[0] and JThrowable.pending != null):
                            var jcN187372 = number_1(arg)
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            return self.state.platforms.evaluateJump_4(layer, measurement, 0.0, jcN187372)
                        elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if (((jumpSeparator >= 0) and (((J.s_equals_1(measurement, "JumpY") or J.s_equals_1(measurement, "JumpUpTime")) or J.s_equals_1(measurement, "JumpDownTime"))))) and not (jexc_pending[0] and JThrowable.pending != null):
                            var jcN187572 = J.s_substring_2(arg, 0, jumpSeparator)
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            var jcN187560 = number_1(jcN187572)
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            var jcN187617 = J.s_substring_1(arg, (((int(jumpSeparator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            var jcN187605 = number_1(jcN187617)
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            return self.state.platforms.evaluateJump_4(layer, measurement, jcN187560, jcN187605)
                        elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN187671 = J.s_endsWith_1(method, "::CurrentSpeed")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if ((jcN187671 or J.s_endsWith_1(method, "::this.gdUtil.CurrentSpeed"))) and not (jexc_pending[0] and JThrowable.pending != null):
                        return self.state.platforms.horizontalSpeed_1(layer)
                    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN187775 = J.s_startsWith_1(method, "Physics2::")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if ((jcN187775 or J.s_startsWith_1(method, "Physics2Behavior::"))) and not (jexc_pending[0] and JThrowable.pending != null):
                        var jcN187873 = J.s_indexOf_1(method, "::")
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN187852 = J.s_substring_1(method, (((int(jcN187873 + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var property = J.s_replace_2(jcN187852, "this.gdUtil.", "")
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if J.s_equals_1(property, "TimeScale"):
                            var jcN187972 = self.state.physics_0()
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            return jcN187972.timeScale_0()
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN188003 = J.s_contains_1(property, "Joint")
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if ((jcN188003 and (not J.s_equals_1(property, "JointReactionForce")))) and not (jexc_pending[0] and JThrowable.pending != null):
                            var jcN188070 = self.state.physics_0()
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            var jcN188102 = number_1(arg)
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            return jcN188070.jointValue_2(property, J.jd2i(jcN188102))
                        elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if J.s_equals_1(property, "Mass"):
                            var jcN188176 = self.state.physics_0()
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            return jcN188176.mass_1(layer)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if J.s_equals_1(property, "MassCenterX"):
                            var jcN188252 = self.state.physics_0()
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            return jcN188252.massCenter_2(layer, true)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if J.s_equals_1(property, "MassCenterY"):
                            var jcN188332 = self.state.physics_0()
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            return jcN188332.massCenter_2(layer, false)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if J.s_equals_1(property, "LinearVelocityAngle"):
                            var jcN188416 = self.state.physics_0()
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            if ((not jcN188416.ready_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                                return 0.0
                            elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            var jcN188497 = self.state.physics_0()
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            var jcN188490 = jcN188497.velocity_2(layer, false)
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            var jcN188539 = self.state.physics_0()
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            var jcN188532 = jcN188539.velocity_2(layer, true)
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            return Math.toDegrees_1(Math.atan2_2(jcN188490, jcN188532))
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN188589 = J.s_equals_1(property, "LinearVelocity")
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if ((jcN188589 or J.s_equals_1(property, "LinearVelocityLength"))) and not (jexc_pending[0] and JThrowable.pending != null):
                            var jcN188655 = self.state.physics_0()
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            if ((not jcN188655.ready_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                                return 0.0
                            elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            var jcN188719 = self.state.physics_0()
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            var jcN188712 = jcN188719.velocity_2(layer, true)
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            var jcN188761 = self.state.physics_0()
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            var jcN188754 = jcN188761.velocity_2(layer, false)
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            return Math.hypot_2(jcN188712, jcN188754)
                        elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN188809 = J.s_equals_1(property, "LinearVelocityX")
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if ((jcN188809 or J.s_equals_1(property, "LinearVelocityY"))) and not (jexc_pending[0] and JThrowable.pending != null):
                            var jcN188871 = self.state.physics_0()
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            if (jcN188871.ready_0()) and not (jexc_pending[0] and JThrowable.pending != null):
                                var jcN188906 = self.state.physics_0()
                                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                                var jcN188935 = J.s_endsWith_1(property, "X")
                                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                                return jcN188906.velocity_2(layer, jcN188935)
                            elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN188977 = J.s_endsWith_1(method, "::JointReactionForce")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if ((jcN188977 or J.s_endsWith_1(method, "::this.gdUtil.JointReactionForce"))) and not (jexc_pending[0] and JThrowable.pending != null):
                        var jcN189039 = self.state.physics_0()
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN189063 = number_1(arg)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        return jcN189039.reactionForce_1(J.jd2i(jcN189063))
                    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if J.s_startsWith_1(method, "RectangleMovement::"):
                        var jrN189137 = layer.rectanglePath
                        var jcN189183 = J.s_lastIndexOf_1(method, 58)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN189162 = J.s_substring_1(method, (((int(jcN189183 + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN189155 = J.s_replace_2(jcN189162, "this.gdUtil.", "")
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        return jrN189137.value_1(jcN189155)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN189238 = J.s_startsWith_1(method, "SpeedPathMovement::")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if ((jcN189238 and J.s_endsWith_1(method, "MovementAngle"))) and not (jexc_pending[0] and JThrowable.pending != null):
                        return self.state.curves.angle_1(layer)
                    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN189342 = J.s_startsWith_1(method, "SpeedPathMovement::")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if ((jcN189342 and J.s_endsWith_1(method, "Speed"))) and not (jexc_pending[0] and JThrowable.pending != null):
                        return self.state.curves.speed_1(layer)
                    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN189446 = J.s_equals_1("TopDownMovement::Angle", method)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if ((jcN189446 or J.s_equals_1("TopDownMovement::this.gdUtil.Angle", method))) and not (jexc_pending[0] and JThrowable.pending != null):
                        return self.state.topDown.angle_1(layer)
                    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN189550 = J.s_equals_1(method, "Territory::Completion")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if ((jcN189550 or J.s_equals_1(method, "Territory::this.gdUtil.Completion"))) and not (jexc_pending[0] and JThrowable.pending != null):
                        return float(layer.field.completion_0())
                    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if J.s_startsWith_1(method, "MarchingSquaresBehavior::"):
                        var jcN189720 = J.s_indexOf_1(method, "::")
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN189699 = J.s_substring_1(method, (((int(jcN189720 + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var fieldMethod = GDInstructionOperands.term_1(jcN189699)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if J.s_equals_1("CellWidth", fieldMethod):
                            return layer.field.cellWidth_0()
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if J.s_equals_1("CellHeight", fieldMethod):
                            return layer.field.cellHeight_0()
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if J.s_equals_1("ContourThreshold", fieldMethod):
                            return layer.field.threshold_0()
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if J.s_equals_1("DimensionX", fieldMethod):
                            return float(layer.field.columns_0())
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if J.s_equals_1("DimensionY", fieldMethod):
                            return float(layer.field.rows_0())
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN190085 = J.s_equals_1("AreaLeft", fieldMethod)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if ((jcN190085 or J.s_equals_1("AreaTop", fieldMethod))) and not (jexc_pending[0] and JThrowable.pending != null):
                            return 0.0
                        elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if J.s_equals_1("AreaRight", fieldMethod):
                            return float(layer.field.width_0())
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if J.s_equals_1("AreaBottom", fieldMethod):
                            return float(layer.field.height_0())
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN190283 = J.s_equals_1("NormalX", fieldMethod)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if (((jcN190283 or J.s_equals_1("NormalY", fieldMethod)) or J.s_equals_1("NormalZ", fieldMethod))) and not (jexc_pending[0] and JThrowable.pending != null):
                            var normalSeparator = GDInstructionOperands.operator_2(arg, ",")
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            var jrN190430 = layer.field
                            var jcN190460 = J.s_substring_2(arg, 0, normalSeparator)
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            var jcN190448 = number_1(jcN190460)
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            var jcN190505 = J.s_substring_1(arg, (((int(normalSeparator + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            var jcN190493 = number_1(jcN190505)
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            var jcN190547 = J.s_charAt_1(fieldMethod, 6)
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            return jrN190430.normal_3(jcN190448, jcN190493, J.jint(jcN190547 - 88))
                        elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if J.s_equals_1("FieldValue", fieldMethod):
                            var pointComma = GDInstructionOperands.operator_2(arg, ",")
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            var jrN190683 = layer.field
                            var jcN190713 = J.s_substring_2(arg, 0, pointComma)
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            var jcN190701 = number_1(jcN190713)
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            var jcN190758 = J.s_substring_1(arg, (((int(pointComma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            var jcN190746 = number_1(jcN190758)
                            if jexc_pending[0] and JThrowable.pending != null: return 0.0
                            return jrN190683.valueAt_2(jcN190701, jcN190746)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN190816 = J.s_contains_1(method, "::")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if (((jcN190816 and (not J.s_startsWith_1(method, "DraggableSliderControl::"))) and (not J.s_startsWith_1(method, "Physics2::this.gdUtil.LinearVelocity")))) and not (jexc_pending[0] and JThrowable.pending != null):
                        return behaviorValue_3(layer, function, arg)
                    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN190954 = J.s_equals_1(method, "Charges")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if ((jcN190954 or J.s_equals_1(method, "this.gdUtil.Charges"))) and not (jexc_pending[0] and JThrowable.pending != null):
                        var jrN191016 = layer.abilities
                        var jcN191034 = text_1(arg)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        return float(jrN191016.charges_1(jcN191034))
                    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if J.s_equals_1(method, "ForceLength"):
                        return self.state.eventForces.speed_1(layer)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN191145 = J.s_equals_1(method, "ForceX")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if ((jcN191145 or J.s_equals_1(method, "ForceY"))) and not (jexc_pending[0] and JThrowable.pending != null):
                        var jcN191236 = J.s_equals_1(method, "ForceX")
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN191259 = self.state.frameIndex_0()
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        return self.state.eventForces.component_3(layer, jcN191236, jcN191259)
                    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if J.s_equals_1(method, "ForceAngle"):
                        return self.state.eventForces.angle_1(layer)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if J.s_equals_1(method, "ObjectTimerElapsedTime"):
                        var jcN191422 = text_1(arg)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        return self.state.readObjectTimer_2(layer, jcN191422)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if J.s_equals_1(method, "AngleToObject"):
                        var jcN191496 = J.s_trim_0(arg)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        collect_2(jcN191496, self.other_pGDInstructionOperands)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if self.other_pGDInstructionOperands.isEmpty_0():
                            return 0.0
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var center = sourceLayer_1(self.other_pGDInstructionOperands).gdObject
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN191672 = center.CenterY_0()
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jrN191695 = layer.gdObject
                        var jcN191688 = jrN191695.CenterY_0()
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN191717 = center.CenterX_0()
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN191733 = layer.gdObject.CenterX_0()
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        return Math.toDegrees_1(Math.atan2_2((((int(jcN191672 - jcN191688) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN191717 - jcN191733) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if J.s_equals_1(method, "AngleToPosition"):
                        var angleSeparatorForPoint = GDInstructionOperands.operator_2(arg, ",")
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN191911 = J.s_substring_1(arg, (((int(angleSeparatorForPoint + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN191899 = number_1(jcN191911)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jrN191956 = layer.gdObject
                        var jcN191949 = jrN191956.CenterY_0()
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN191990 = J.s_substring_2(arg, 0, angleSeparatorForPoint)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN191978 = number_1(jcN191990)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN192023 = layer.gdObject.CenterX_0()
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        return Math.toDegrees_1(Math.atan2_2((jcN191899 - float(jcN191949)), (jcN191978 - float(jcN192023))))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if J.s_equals_1(method, "VariableChildCount"):
                        var jrN192110 = layer.gdObject
                        var jcN192126 = GDInstructionOperands.path_1(arg)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        return float(self.variables.count_2(jrN192110, jcN192126))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if J.s_equals_1(method, "Sprite"):
                        var jcN192200 = layer.getIndexedAnimationInterface_0()
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        return jcN192200.getFrame_0()
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if J.s_equals_1(method, "XOffset"):
                        return layer.textureOffsetX
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if J.s_equals_1(method, "YOffset"):
                        return layer.textureOffsetY
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if J.s_equals_1(method, "ClaimedReward"):
                        return numericVariable_2(layer.gdObject, "ClaimedAmount")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if J.s_equals_1(method, "ActiveSlot"):
                        return numericVariable_2(layer.gdObject, "ActiveSlotNum")
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if J.s_equals_1(method, "Variable"):
                        return numericVariable_2(layer.gdObject, arg)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if J.s_equals_1("Physics2::this.gdUtil.LinearVelocityX", method):
                        return float(layer.isMovingX_0())
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if J.s_equals_1("Physics2::this.gdUtil.LinearVelocityY", method):
                        return float(layer.isMovingY_0())
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if J.s_equals_1("DistanceToPosition", method):
                        var distanceComma = GDInstructionOperands.operator_2(arg, ",")
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN192785 = J.s_substring_2(arg, 0, distanceComma)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN192773 = number_1(jcN192785)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jrN192825 = layer.gdObject
                        var jcN192818 = jrN192825.CenterX_0()
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN192859 = J.s_substring_1(arg, (((int(distanceComma + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN192847 = number_1(jcN192859)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN192897 = layer.gdObject.CenterY_0()
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        return Math.hypot_2((jcN192773 - float(jcN192818)), (jcN192847 - float(jcN192897)))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if J.s_equals_1("Distance", method):
                        collect_2(arg, self.other_pGDInstructionOperands)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if self.other_pGDInstructionOperands.isEmpty_0():
                            return 0.0
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var target = self.other_pGDInstructionOperands.get_1(0).gdObject
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN193126 = target.CenterX_0()
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jrN193149 = layer.gdObject
                        var jcN193142 = jrN193149.CenterX_0()
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN193171 = target.CenterY_0()
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN193187 = layer.gdObject.CenterY_0()
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        return Math.hypot_2((((int(jcN193126 - jcN193142) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN193171 - jcN193187) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if J.s_equals_1("ChosenLevel", method):
                        return float(layer.selector.chosen)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if J.s_equals_1("ItemLevel", method):
                        var jrN193321 = layer.shop
                        var jcN193339 = text_1(arg)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        return float(jrN193321.level_1(jcN193339))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if J.s_equals_1("Money", method):
                        var jrN193408 = layer.shop
                        var jcN193426 = text_1(arg)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        return float(jrN193408.money_1(jcN193426))
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN193461 = J.s_equals_1("Scale::Value", method)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if ((jcN193461 or J.s_equals_1("Scale::this.gdUtil.Value", method))) and not (jexc_pending[0] and JThrowable.pending != null):
                        return float(layer.gdObject.scaleX)
                    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN193551 = J.s_equals_1("Value", method)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if ((jcN193551 or J.s_equals_1("this.gdUtil.Value", method))) and not (jexc_pending[0] and JThrowable.pending != null):
                        return self.state.panelControls.get_1(layer)
                    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN193655 = J.s_equals_1("DraggableSliderControl::this.gdUtil.Value", method)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if ((jcN193655 or J.s_equals_1("DraggableSliderControl::Value", method))) and not (jexc_pending[0] and JThrowable.pending != null):
                        return self.state.sliderValues.getOrDefault_2(layer, 0.0)
                    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN193774 = J.s_equals_1("PointX", method)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if (((((jcN193774 or J.s_equals_1("PointY", method))) and self.state.hasPhysics_0()) and self.state.physics_0().hasAnchor_2(layer, GDInstructionOperands.path_1(GDInstructionOperands.unquote_1(arg))))) and not (jexc_pending[0] and JThrowable.pending != null):
                        var jcN193942 = self.state.physics_0()
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN193988 = GDInstructionOperands.unquote_1(arg)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN193971 = GDInstructionOperands.path_1(jcN193988)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN194017 = J.s_equals_1("PointX", method)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        return jcN193942.anchorValue_3(layer, jcN193971, jcN194017)
                    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    var jcN194053 = J.s_equals_1("PointX", method)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if ((jcN194053 or J.s_equals_1("PointY", method))) and not (jexc_pending[0] and JThrowable.pending != null):
                        var horizontal = J.s_equals_1("PointX", method)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN194193 = GDInstructionOperands.unquote_1(arg)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var point = GDInstructionOperands.path_1(jcN194193)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var jcN194245 = self.state.hasOffsetOrigin_2(layer.gdObject, point)
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if ((jcN194245 and (not self.state.platforms.usesLayerBounds_1(layer)))) and not (jexc_pending[0] and JThrowable.pending != null):
                            return float(self.state.spriteWorldPoint_3(layer.gdObject, point, horizontal))
                        elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var coordinate = self.state.pointOffset_4(layer, point, (0 if horizontal else 1), (self.pointOffsetX if horizontal else self.pointOffsetY))
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var scale = (layer.gdObject.scaleX if horizontal else layer.gdObject.scaleY)
                        var offset = Math.round_f(J.jtofloat(Math.abs_1(scale) * J.jtofloat(coordinate)))
                        if jexc_pending[0] and JThrowable.pending != null: return 0.0
                        var dimension = (layer.gdObject.width if horizontal else layer.gdObject.height)
                        return float((((int(((layer.getXP_0() if horizontal else layer.getYP_0())) + (((((int(dimension - offset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if (scale < 0.0) else offset))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                    return expressionProperty_2(layer.gdObject, method)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
            break
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs("Unsupported numeric expression ") + J.jstrs(expression))))
        return 0.0
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if self.arguments.containsKey_1(expression):
        var jcN195059 = self.arguments.get_1(expression)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN195052 = J.d_toString_0(jcN195059)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        return Double.parseDouble_1(jcN195052)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if self.state.eventNumbers.containsKey_1(expression):
        return self.state.eventNumbers.get_1(expression)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var arrayStart = J.s_indexOf_1(expression, 91)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var arrayEnd = J.s_indexOf_2(expression, "].", (((int(arrayStart + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if ((((arrayStart > 0) and (arrayEnd > arrayStart)) and (not J.d_isEmpty_0(self.state.structureStrings)))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN195433 = J.s_substring_2(expression, 0, arrayStart)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var arrayName = GDInstructionOperands.path_1(jcN195433)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN195515 = J.s_substring_2(expression, (((int(arrayStart + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), arrayEnd)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var item = J.jd2i(number_1(jcN195515))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN195621 = J.jstr(item)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var key = (J.jstrs((J.jstrs((J.jstrs(arrayName) + J.jcharstr(91))) + J.jstrs(jcN195621))) + J.jstrs(J.s_substring_1(expression, arrayEnd)))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if self.state.structureStrings.containsKey_1(key):
            var valueText = self.state.structureStrings.get_1(key)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var jcN195809 = J.s_isEmpty_0(valueText)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return (float(0) if jcN195809 else Double.parseDouble_1(valueText))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var dot = J.s_indexOf_1(expression, 46)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if (((dot > 0) and (not J.s_startsWith_1(expression, "this.")))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN195990 = J.s_substring_2(expression, 0, dot)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        collect_2(jcN195990, self.other_pGDInstructionOperands)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if ((not self.other_pGDInstructionOperands.isEmpty_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var owner = sourceLayer_1(self.other_pGDInstructionOperands).gdObject
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var path = J.s_substring_1(expression, (((int(dot + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var bracket = J.s_indexOf_1(path, 91)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            if (((bracket > 0) and J.s_endsWith_1(path, "]"))) and not (jexc_pending[0] and JThrowable.pending != null):
                var fieldName = J.s_substring_2(path, 0, bracket)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                if ((not self.variables.has_2(owner, fieldName))) and not (jexc_pending[0] and JThrowable.pending != null):
                    return 0.0
                elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var array = self.variables.get_2(owner, fieldName)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN196580 = J.s_length_0(path)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN196542 = J.s_substring_2(path, (((int(bracket + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN196580 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var index = J.jd2i(number_1(jcN196542))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN196644 = J.d_getClass_0(array)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN196637 = jcN196644.isArray_0()
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                if ((((not jcN196637) or (index < 0)) or (index >= JArray.getLength_1(array)))) and not (jexc_pending[0] and JThrowable.pending != null):
                    return 0.0
                elif jexc_pending[0] and JThrowable.pending != null: return 0.0
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN196764 = JArray.get_2(array, index)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                var jcN196757 = J.d_toString_0(jcN196764)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                return Double.parseDouble_1(jcN196757)
            elif jexc_pending[0] and JThrowable.pending != null: return 0.0
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return numericVariable_2(owner, path)
        elif jexc_pending[0] and JThrowable.pending != null: return 0.0
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var bracketStart = J.s_indexOf_1(expression, 91)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if (((bracketStart > 0) and J.s_endsWith_1(expression, "]"))) and not (jexc_pending[0] and JThrowable.pending != null):
        var container = J.s_substring_2(expression, 0, bracketStart)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var parent = scope_1(container)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var field = GDInstructionOperands.path_1(container)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if ((not self.variables.has_2(parent, field))) and not (jexc_pending[0] and JThrowable.pending != null):
            return 0.0
        elif jexc_pending[0] and JThrowable.pending != null: return 0.0
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var values = self.variables.get_2(parent, field)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN197286 = J.d_getClass_0(values)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN197279 = jcN197286.isArray_0()
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if (((not jcN197279) and J.s_contains_1(J.s_substring_1(expression, bracketStart), "."))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN197375 = structurePath_1(expression)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            return numericVariable_2(parent, jcN197375)
        elif jexc_pending[0] and JThrowable.pending != null: return 0.0
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var nested = J.s_indexOf_2(expression, "][", (((int(bracketStart + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if ((nested > 0) and (typeof(values) >= TYPE_ARRAY)):
            var jcN197566 = J.s_substring_2(expression, (((int(bracketStart + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), nested)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var row = J.jd2i(number_1(jcN197566))
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var jcN197700 = J.s_length_0(expression)
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var jcN197662 = J.s_substring_2(expression, (((int(nested + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN197700 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var col = J.jd2i(number_1(jcN197662))
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            var rows = values
            if ((((row < 0) or (row >= J.jlen(rows))) or (col < 0)) or (col >= J.jlen(rows[row]))):
                return 0.0
            return Double.parseDouble_1(rows[row][col])
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN198083 = J.s_length_0(expression)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN198045 = J.s_substring_2(expression, (((int(bracketStart + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN198083 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var index = J.jd2i(number_1(jcN198045))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN198147 = J.d_getClass_0(values)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN198140 = jcN198147.isArray_0()
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if ((((not jcN198140) or (index < 0)) or (index >= JArray.getLength_1(values)))) and not (jexc_pending[0] and JThrowable.pending != null):
            return 0.0
        elif jexc_pending[0] and JThrowable.pending != null: return 0.0
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var entry = JArray.get_2(values, index)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if (entry == null):
            return 0.0
        if J.jinstanceof(entry, "Number"):
            return J.d_doubleValue_0((entry))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN198431 = J.d_toString_0(entry)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        return Double.parseDouble_1(jcN198431)
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN198468 = scope_1(expression)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN198490 = GDInstructionOperands.path_1(expression)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return numericVariable_2(jcN198468, jcN198490)
class PositionFilter extends JObject:
    const jinterfaces_PositionFilter = " "
    const jclassname_PositionFilter = "org.allbinary.game.canvas.PositionFilter"
    var target = null
    var horizontal = false
    var op = null
    var threshold = null
    var inverted = false
    
    func jfields_PositionFilter():
        return self
    
    func jinit_PositionFilter_5(target, horizontal, op, threshold, inverted):
        super.jinit_JObject_0()
        self.jfields_PositionFilter()
        self.target = target
        self.horizontal = horizontal
        self.op = op
        self.threshold = threshold
        self.inverted = inverted
        return self

