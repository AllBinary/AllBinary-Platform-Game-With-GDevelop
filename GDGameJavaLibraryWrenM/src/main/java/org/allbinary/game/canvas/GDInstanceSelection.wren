// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// Picks are scoped by the generated condition/action IDs, including parent event picks. 
class GDInstanceSelection is JObject {
  javaClassName { "org.allbinary.game.canvas.GDInstanceSelection" }

  members { _members }
  members=(value) { _members = value }

  initZeroes_GDInstanceSelection() {
    _members = null
  }
  initFields_GDInstanceSelection() {
        _members = IdentityHashMap.new()
  }

  construct new() {
    initZeroes_GDInstanceSelection()
    super()
    initFields_GDInstanceSelection()
  }
    

    reset() {
        _members.clear()
    }
    

    include(layer) {
        _members.put(layer, true)
    }
    

    includes(layer) {
        return JR.objectEquals(true, _members.get(layer))
    }
    

    consider(layer) {
        if (!_members.containsKey(layer)) {
            _members.put(layer, false)
        }
    }
    

    restrict(layers) {
        if (true) {
            var i = JR.i32(layers.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i - 1)
                }
                jfirst = false
                if (!((i >= 0))) break
            var layer = layers.get(i)
            if (JR.objectEquals(false, _members.get(layer))) {
                layers.remove(i)
            }
            }
        }
    }
    

    choose(layers, random) {
        var live = 0
        for (layer in JR.iterable(layers)) {
            this.consider(layer)
            if (!layer.isDestroyed()) {
                live = JR.i32(live + 1)
            }
        }
        if ((live == 0)) {
            return false
        }
        var index = random.nextInt(live)
        for (layer in JR.iterable(layers)) {
            if ((!layer.isDestroyed() && (Fn.new {
var jold = index
index = JR.i32(jold - 1)
return jold
}.call() == 0))) {
                this.include(layer)
                return true
            }
        }
        return false
    }
    

    facing(subjects, targets, tolerance, inverted) {
        var matched = false
        if (!inverted) {
            for (layer in JR.iterable(targets)) {
                this.consider(layer)
            }
        }
        for (first in JR.iterable(subjects)) {
            this.consider(first)
            if (first.isDestroyed()) {
                continue
            }
            var subject = first.gdObject
            var x = (subject.X() + (subject.width * 0.5))
            var y = (subject.Y() + (subject.height * 0.5))
            var any = false
            for (second in JR.iterable(targets)) {
                if (((first == second) || second.isDestroyed())) {
                    continue
                }
                var target = second.gdObject
                var dx = ((target.X() + (target.width * 0.5)) - x)
                var dy = ((target.Y() + (target.height * 0.5)) - y)
                var angle = (((dy).atan(dx)) * 180 / Num.pi)
                var delta = JR.IEEEremainder((subject.Angle() - angle), 360.0)
                if (((delta).abs <= (tolerance * 0.5))) {
                    any = true
                    if (!inverted) {
                        this.include(second)
                    }
                }
            }
            if ((any != inverted)) {
                this.include(first)
                matched = true
            }
        }
        return matched
    }
}

import "../../../../java/util/IdentityHashMap" for IdentityHashMap

