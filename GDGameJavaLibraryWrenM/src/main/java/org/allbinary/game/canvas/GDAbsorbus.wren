// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// Native implementation of the supplied Absorbus event functions. 
class GDAbsorbus is JObject {
  javaClassName { "org.allbinary.game.canvas.GDAbsorbus" }

    static REFERENCE_DIAMETER { 124 }

  initZeroes_GDAbsorbus() {
  }
  initFields_GDAbsorbus() {
  }
    
    construct new() {
    initZeroes_GDAbsorbus()
        super()
        initFields_GDAbsorbus()
    }
    

    static selected(candidates, picked, slot, newest) {
        if ((((slot >= 0) && (slot < picked.count)) && candidates.contains(picked[slot]))) {
            return picked[slot]
        }
        for (candidate in JR.iterable(picked)) {
            if (((candidate != null) && candidates.contains(candidate))) {
                return candidate
            }
        }
        return candidates.get((newest ? JR.i32(candidates.size() - 1) : 0))
    }
    

    static execute(data, action, picked, sourceSlot, targetSlot) {
        var place = JR.objectEquals(action, "Absorbus::PlaceImage")
        var remove = JR.objectEquals(action, "Absorbus::RemoveWithImage")
        var sources = ArrayList.new()
        var targets = ArrayList.new()
        data.collect(data.p(1), sources)
        data.collect(data.p(((place || remove) ? 2 : 3)), targets)
        if ((sources.isEmpty() || targets.isEmpty())) {
            return false
        }
        var first = GDAbsorbus.selected(sources, picked, sourceSlot, place)
        if (first.isDestroyed()) {
            return false
        }
        if (remove) {
            var attached = false
            for (image in JR.iterable(targets)) {
                if ((!image.isDestroyed() && data.state.attached(image, first))) {
                    image.setDestroyed(true)
                    attached = true
                }
            }
            if (attached) {
                first.setDestroyed(true)
            }
            return attached
        }
        var second = GDAbsorbus.selected(targets, picked, targetSlot, place)
        if (((second == first) || second.isDestroyed())) {
            return false
        }
        if (place) {
            var scale = (first.gdObject.width / GDAbsorbus.REFERENCE_DIAMETER)
            second.gdObject.scaleX = scale
            second.gdObject.scaleY = scale
            second.setScalable()
            GDAbsorbus.center(second, first.gdObject.CenterX(), first.gdObject.CenterY())
            return true
        }
        var physics = data.state.physics()
        if (!physics.ready()) {
            return false
        }
        var dx = JR.i32(second.gdObject.CenterX() - first.gdObject.CenterX())
        var dy = JR.i32(second.gdObject.CenterY() - first.gdObject.CenterY())
        var vx = physics.velocity(first, true)
        var vy = physics.velocity(first, false)
        var otherX = physics.velocity(second, true)
        var otherY = physics.velocity(second, false)
        if (JR.objectEquals(action, "Absorbus::AreGoingNearer")) {
            return (((dx * ((vx - otherX))) + (dy * ((vy - otherY)))) > 0)
        }
        var diameter = first.gdObject.width
        var other = second.gdObject.width
        var reduced = JR.dmax(0, ((2 * JR.hypot(dx, dy)) - diameter))
        if (((reduced >= other) || (diameter <= 0))) {
            return false
        }
        var original = (diameter * diameter)
        var transferred = ((other * other) - (reduced * reduced))
        var total = (original + transferred)
        GDAbsorbus.resize(physics, first, JR.i32(JR.round((total).sqrt)))
        GDAbsorbus.resize(physics, second, JR.i32(JR.round(reduced)))
        physics.velocity(first, ((((vx * original) + (otherX * transferred))) / total), ((((vy * original) + (otherY * transferred))) / total))
        return true
    }
    

    static center(layer, x, y) {
        layer.setPosition(JR.i32(JR.i32(layer.getXP() + x) - layer.gdObject.CenterX()), JR.i32(JR.i32(layer.getYP() + y) - layer.gdObject.CenterY()), layer.getZP())
        layer.updateGDObject(0)
    }
    

    static resize(physics, layer, size) {
        var anyType = layer.gdObject
        var x = anyType.CenterX()
        var y = anyType.CenterY()
        anyType.scaleX = (anyType.scaleX * (size / (1).max(anyType.width)))
        anyType.scaleY = (anyType.scaleY * (size / (1).max(anyType.height)))
        anyType.updateSize(size, size)
        layer.updateSize()
        layer.setScalable()
        GDAbsorbus.center(layer, x, y)
        physics.resizeCircle(layer, size)
    }
}

import "../../../../java/util/ArrayList" for ArrayList

