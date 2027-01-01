# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDInstanceSelection
extends JObject

const jinterfaces_GDInstanceSelection = " "
const jclassname_GDInstanceSelection = "org.allbinary.game.canvas.GDInstanceSelection"
var members_pGDInstanceSelection = null

func jfields_GDInstanceSelection():
    self.members_pGDInstanceSelection = IdentityHashMap.new().jinit_IdentityHashMap_0()
    return self

func jinit_GDInstanceSelection_0():
    super.jinit_JObject_0()
    self.jfields_GDInstanceSelection()
    return self

func reset_0():
    self.members_pGDInstanceSelection.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return

func include_1(layer):
    self.members_pGDInstanceSelection.put_2(layer, true)
    if jexc_pending[0] and JThrowable.pending != null: return

func includes_1(layer):
    var jcN108656 = self.members_pGDInstanceSelection.get_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return J.d_equals_1(true, jcN108656)

func consider_1(layer):
    if ((not self.members_pGDInstanceSelection.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.members_pGDInstanceSelection.put_2(layer, false)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func restrict_1(layers):
    if true:
        var i = (((int(layers.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
        while ((i >= 0)):
            var layer = layers.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN108973 = self.members_pGDInstanceSelection.get_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            if (J.d_equals_1(false, jcN108973)) and not (jexc_pending[0] and JThrowable.pending != null):
                layers.remove_1(i)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i - 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func choose_2(layers, random):
    var live = 0
    for layer in J.jiterable(layers):
        consider_1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if ((not layer.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            live = J.jint(live + 1)
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (live == 0):
        return false
    var index = random.nextInt_1(live)
    if jexc_pending[0] and JThrowable.pending != null: return false
    for layer in J.jiterable(layers):
        var jlz1 = (not layer.isDestroyed_0())
        if jexc_pending[0] and JThrowable.pending != null: return false
        if jlz1:
            var jtemp1 = index
            index = J.jint(index - 1)
            jlz1 = (jtemp1 == 0)
        if jlz1:
            include_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return false
            return true
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return false

func facing_4(subjects, targets, tolerance, inverted):
    var matched = false
    if (not inverted):
        for layer in J.jiterable(targets):
            consider_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    for first in J.jiterable(subjects):
        consider_1(first)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if first.isDestroyed_0():
            continue
        if jexc_pending[0] and JThrowable.pending != null: return false
        var subject = first.gdObject
        var x = (float(subject.X_0()) + (float(subject.width) * 0.5))
        if jexc_pending[0] and JThrowable.pending != null: return false
        var y = (float(subject.Y_0()) + (float(subject.height) * 0.5))
        if jexc_pending[0] and JThrowable.pending != null: return false
        var any = false
        for second in J.jiterable(targets):
            if ((J.jsame(first, second) or second.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            var target = second.gdObject
            var dx = ((float(target.X_0()) + (float(target.width) * 0.5)) - x)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var dy = ((float(target.Y_0()) + (float(target.height) * 0.5)) - y)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var angle = Math.toDegrees_1(Math.atan2_2(dy, dx))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN110528 = subject.Angle_0()
            if jexc_pending[0] and JThrowable.pending != null: return false
            var delta = Math.IEEEremainder_2((float(jcN110528) - angle), 360.0)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((Math.abs_1(delta) <= (tolerance * 0.5))) and not (jexc_pending[0] and JThrowable.pending != null):
                any = true
                if (not inverted):
                    include_1(second)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (any != inverted):
            include_1(first)
            if jexc_pending[0] and JThrowable.pending != null: return false
            matched = true
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return matched

