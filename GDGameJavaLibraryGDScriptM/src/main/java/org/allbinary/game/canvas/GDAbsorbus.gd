# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDAbsorbus
extends JObject

const jinterfaces_GDAbsorbus = " "
const jclassname_GDAbsorbus = "org.allbinary.game.canvas.GDAbsorbus"
static var REFERENCE_DIAMETER = 124.0
static func jget_REFERENCE_DIAMETER():
    return REFERENCE_DIAMETER
static func jset_REFERENCE_DIAMETER(value):
    REFERENCE_DIAMETER = value
    return value

func jfields_GDAbsorbus():
    return self

func jinit_GDAbsorbus_0():
    super.jinit_JObject_0()
    self.jfields_GDAbsorbus()
    pass
    return self

static func selected_4(candidates, picked, slot, newest):
    if ((((slot >= 0) and (slot < J.jlen(picked))) and candidates.contains_1(picked[slot]))) and not (jexc_pending[0] and JThrowable.pending != null):
        return picked[slot]
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    for candidate in J.jiterable(picked):
        if (((candidate != null) and candidates.contains_1(candidate))) and not (jexc_pending[0] and JThrowable.pending != null):
            return candidate
        elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return candidates.get_1(((((int(candidates.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if newest else 0))

static func execute_5(data, action, picked, sourceSlot, targetSlot):
    var place = J.s_equals_1(action, "Absorbus::PlaceImage")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var remove = J.s_equals_1(action, "Absorbus::RemoveWithImage")
    if jexc_pending[0] and JThrowable.pending != null: return false
    var sources = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var targets = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN127420 = data.p_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    data.collect_2(jcN127420, sources)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN127474 = data.p_1((2 if (place or remove) else 3))
    if jexc_pending[0] and JThrowable.pending != null: return false
    data.collect_2(jcN127474, targets)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN127544 = sources.isEmpty_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((jcN127544 or targets.isEmpty_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var first = GDAbsorbus.selected_4(sources, picked, sourceSlot, place)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if first.isDestroyed_0():
        return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if remove:
        var attached = false
        for image in J.jiterable(targets):
            var jcN127775 = image.isDestroyed_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            if (((not jcN127775) and data.state.attached_2(image, first))) and not (jexc_pending[0] and JThrowable.pending != null):
                image.setDestroyed_1(true)
                if jexc_pending[0] and JThrowable.pending != null: return false
                attached = true
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        if attached:
            first.setDestroyed_1(true)
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        return attached
    if jexc_pending[0] and JThrowable.pending != null: return false
    var second = GDAbsorbus.selected_4(targets, picked, targetSlot, place)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((J.jsame(second, first) or second.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if place:
        var scale = J.jtofloat(J.jtofloat(first.gdObject.width) / GDAbsorbus.REFERENCE_DIAMETER)
        if jexc_pending[0] and JThrowable.pending != null: return false
        second.gdObject.scaleX = scale
        second.gdObject.scaleY = scale
        second.setScalable_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jrN128368 = first.gdObject
        var jcN128361 = jrN128368.CenterX_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN128385 = first.gdObject.CenterY_0()
        if jexc_pending[0] and JThrowable.pending != null: return false
        GDAbsorbus.center_3(second, jcN128361, jcN128385)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    if jexc_pending[0] and JThrowable.pending != null: return false
    var physics = data.state.physics_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((not physics.ready_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN128543 = second.gdObject.CenterX_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var dx = float((((int(jcN128543 - first.gdObject.CenterX_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN128626 = second.gdObject.CenterY_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var dy = float((((int(jcN128626 - first.gdObject.CenterY_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var vx = physics.velocity_2(first, true)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var vy = physics.velocity_2(first, false)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var otherX = physics.velocity_2(second, true)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var otherY = physics.velocity_2(second, false)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1(action, "Absorbus::AreGoingNearer"):
        return (((dx * ((vx - otherX))) + (dy * ((vy - otherY)))) > 0.0)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var diameter = float(first.gdObject.width)
    var other = float(second.gdObject.width)
    var reduced = Math.max_2(0, ((2 * Math.hypot_2(dx, dy)) - diameter))
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((reduced >= other) or (diameter <= 0.0)):
        return false
    var original = (diameter * diameter)
    var transferred = ((other * other) - (reduced * reduced))
    var total = (original + transferred)
    GDAbsorbus.resize_3(physics, first, J.jd2i(Math.round_1(Math.sqrt_1(total))))
    if jexc_pending[0] and JThrowable.pending != null: return false
    GDAbsorbus.resize_3(physics, second, J.jd2i(Math.round_1(reduced)))
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN129713 = (float((((vx * original) + (otherX * transferred)))) / total)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN129777 = (float((((vy * original) + (otherY * transferred)))) / total)
    if jexc_pending[0] and JThrowable.pending != null: return false
    physics.velocity_3(first, jcN129713, jcN129777)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

static func center_3(layer, x, y):
    var jcN130037 = layer.getXP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jrN130069 = layer.gdObject
    var jcN130062 = jrN130069.CenterX_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN130095 = layer.getYP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jrN130127 = layer.gdObject
    var jcN130120 = jrN130127.CenterY_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN130145 = layer.getZP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    layer.setPosition_3((((int((((int(jcN130037 + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - jcN130062) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(jcN130095 + y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - jcN130120) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), jcN130145)
    if jexc_pending[0] and JThrowable.pending != null: return
    layer.updateGDObject_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return

static func resize_3(physics, layer, size):
    var anyType = layer.gdObject
    var x = anyType.CenterX_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var y = anyType.CenterY_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jrN130447 = anyType.scaleX
    var jcN130463 = J.jtofloat(J.jtofloat(size) / J.jtofloat(Math.max_2(1, anyType.width)))
    if jexc_pending[0] and JThrowable.pending != null: return
    anyType.scaleX = J.jtofloat(jrN130447 * jcN130463)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jrN130532 = anyType.scaleY
    var jcN130548 = J.jtofloat(J.jtofloat(size) / J.jtofloat(Math.max_2(1, anyType.height)))
    if jexc_pending[0] and JThrowable.pending != null: return
    anyType.scaleY = J.jtofloat(jrN130532 * jcN130548)
    if jexc_pending[0] and JThrowable.pending != null: return
    anyType.updateSize_2(size, size)
    if jexc_pending[0] and JThrowable.pending != null: return
    layer.updateSize_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    layer.setScalable_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    GDAbsorbus.center_3(layer, x, y)
    if jexc_pending[0] and JThrowable.pending != null: return
    physics.resizeCircle_2(layer, size)
    if jexc_pending[0] and JThrowable.pending != null: return

