# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDObjectSpawner
extends JObject

const jinterfaces_GDObjectSpawner = " "
const jclassname_GDObjectSpawner = "org.allbinary.game.canvas.GDObjectSpawner"
var children_pGDObjectSpawner = null
var maximum_pGDObjectSpawner = 0
var offsetX_pGDObjectSpawner = 0
var offsetY_pGDObjectSpawner = 0
var last_pGDObjectSpawner = 0
var full_pGDObjectSpawner = false
var unlimited_pGDObjectSpawner = false
var capacity = 0
var period = 0.0
var spawned = false

func jfields_GDObjectSpawner():
    self.children_pGDObjectSpawner = ArrayList.new().jinit_ArrayList_0()
    return self

func jinit_GDObjectSpawner_0():
    super.jinit_JObject_0()
    self.jfields_GDObjectSpawner()
    return self

func configure_6(period, capacity, maximum, offsetX, offsetY, unlimited):
    self.period = period
    self.capacity = capacity
    self.maximum_pGDObjectSpawner = maximum
    self.offsetX_pGDObjectSpawner = offsetX
    self.offsetY_pGDObjectSpawner = offsetY
    self.unlimited_pGDObjectSpawner = unlimited

func capacity_0():
    return self.capacity

func period_0():
    return self.period

func active_0():
    return self.children_pGDObjectSpawner.size_0()

func spawn_3(state, owner, target):
    self.spawned = false
    var now = state.sceneTime_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = (((int(self.children_pGDObjectSpawner.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
        while ((i >= 0)):
            var child = self.children_pGDObjectSpawner.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN115657 = child.isDestroyed_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((jcN115657 or (not target.instances.contains_1(child)))) and not (jexc_pending[0] and JThrowable.pending != null):
                self.children_pGDObjectSpawner.remove_1(i)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i - 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((self.maximum_pGDObjectSpawner > 0) and (self.children_pGDObjectSpawner.size_0() >= self.maximum_pGDObjectSpawner))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.full_pGDObjectSpawner = true
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if (self.full_pGDObjectSpawner or (now < self.last_pGDObjectSpawner)):
        self.last_pGDObjectSpawner = now
        self.full_pGDObjectSpawner = false
    if ((((not self.unlimited_pGDObjectSpawner) and (self.capacity <= 0))) or (float((now - self.last_pGDObjectSpawner)) <= (1000.0 * self.period))):
        return
    var jrN116210 = owner.gdObject
    var jcN116203 = jrN116210.BoundingBoxCenterX_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN116243 = owner.gdObject.BoundingBoxCenterY_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var child = target.create_4(state, (((int(jcN116203 + self.offsetX_pGDObjectSpawner) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN116243 + self.offsetY_pGDObjectSpawner) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), owner.gdObject.gdLayerName)
    if jexc_pending[0] and JThrowable.pending != null: return
    child.linkedGDGameLayerList.add_1(owner)
    if jexc_pending[0] and JThrowable.pending != null: return
    owner.linkedGDGameLayerList.add_1(child)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.children_pGDObjectSpawner.add_1(child)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (not self.unlimited_pGDObjectSpawner):
        self.capacity = J.jint(self.capacity - 1)
    self.last_pGDObjectSpawner = now
    self.spawned = true

