# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDAbilityBar
extends JObject

const jinterfaces_GDAbilityBar = " "
const jclassname_GDAbilityBar = "org.allbinary.game.layer.GDAbilityBar"
var slots_pGDAbilityBar = null
var icons_pGDAbilityBar = null
var startX_pGDAbilityBar = 0
var startY_pGDAbilityBar = 0
var stepX_pGDAbilityBar = 0
var stepY_pGDAbilityBar = 0
var size_pGDAbilityBar = 0
var width_pGDAbilityBar = 0
var height_pGDAbilityBar = 0
var stride_pGDAbilityBar = 0
var pixels_pGDAbilityBar = null
var useKeys_pGDAbilityBar = false
var time_pGDAbilityBar = 0
static var EMPTY = null
static func jget_EMPTY():
    jclinit_GDAbilityBar()
    return EMPTY
static func jset_EMPTY(value):
    jclinit_GDAbilityBar()
    EMPTY = value
    return value

static var jclinitstate_GDAbilityBar = false
static func jclinit_GDAbilityBar():
    if jclinitstate_GDAbilityBar:
        return
    jclinitstate_GDAbilityBar = true
    EMPTY = GDAbilityBar.new().jinit_GDAbilityBar_0()

func jfields_GDAbilityBar():
    self.slots_pGDAbilityBar = ArrayList.new().jinit_ArrayList_0()
    self.icons_pGDAbilityBar = ArrayList.new().jinit_ArrayList_0()
    self.pixels_pGDAbilityBar = J.jnewarray(0, 0)
    return self

func jinit_GDAbilityBar_0():
    jclinit_GDAbilityBar()
    super.jinit_JObject_0()
    self.jfields_GDAbilityBar()
    pass
    return self

func jinit_GDAbilityBar_10(atlas, names, width, height, x, y, size, spacing, vertical, keys):
    jclinit_GDAbilityBar()
    super.jinit_JObject_0()
    self.jfields_GDAbilityBar()
    self.width_pGDAbilityBar = width
    self.height_pGDAbilityBar = height
    self.startX_pGDAbilityBar = x
    self.startY_pGDAbilityBar = y
    self.size_pGDAbilityBar = size
    self.stepX_pGDAbilityBar = (0 if vertical else (((int(size + spacing) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    self.stepY_pGDAbilityBar = ((((int(size + spacing) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if vertical else 0)
    self.useKeys_pGDAbilityBar = keys
    for icon in J.jiterable(J.s_split_1(names, ",")):
        self.icons_pGDAbilityBar.add_1(icon)
        if jexc_pending[0] and JThrowable.pending != null: return self
    if jexc_pending[0] and JThrowable.pending != null: return self
    var image = GDWorldImage.load_1(atlas)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN85695 = image.getWidth_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.stride_pGDAbilityBar = jcN85695
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN85758 = image.getHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.pixels_pGDAbilityBar = J.jnewarray((((int(self.stride_pGDAbilityBar * jcN85758) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN85845 = image.getHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    image.getRGB_7(self.pixels_pGDAbilityBar, 0, self.stride_pGDAbilityBar, 0, 0, self.stride_pGDAbilityBar, jcN85845)
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

func slot_1(id):
    for slot in J.jiterable(self.slots_pGDAbilityBar):
        if J.s_equals_1(slot.id, id):
            return slot
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs("Unknown ability ") + J.jstrs(id))))
    return J.jnil()

func add_6(id, name, icon, key, seconds, maximum):
    if J.jsame(self, GDAbilityBar.EMPTY):
        JThrowable.jraise(IllegalStateException.new().jinit_IllegalStateException_1("Uninitialized ability bar"))
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var found = false
    for existing in J.jiterable(self.slots_pGDAbilityBar):
        if J.s_equals_1(existing.id, id):
            found = true
            break
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var slot = (slot_1(id) if found else Slot.new().jinit_Slot_0())
    if jexc_pending[0] and JThrowable.pending != null: return
    slot.id = id
    slot.name = name
    slot.key = key
    var jcN86720 = self.icons_pGDAbilityBar.indexOf_1(icon)
    if jexc_pending[0] and JThrowable.pending != null: return
    slot.icon = jcN86720
    if jexc_pending[0] and JThrowable.pending != null: return
    if (slot.icon < 0):
        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1((J.jstrs("Missing ability icon ") + J.jstrs(icon))))
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    slot.interval = Math.max_2(0, Math.round_1((seconds * 1000.0)))
    if jexc_pending[0] and JThrowable.pending != null: return
    slot.maximum = Math.max_2(0, maximum)
    if jexc_pending[0] and JThrowable.pending != null: return
    slot.reset_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (not found):
        self.slots_pGDAbilityBar.add_1(slot)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func reset_0():
    for item in J.jiterable(self.slots_pGDAbilityBar):
        item.reset_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func lock_2(id, locked):
    var jcN87317 = slot_1(id)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN87317.locked = locked
    if jexc_pending[0] and JThrowable.pending != null: return

func highlight_2(id, active):
    var jcN87436 = slot_1(id)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN87436.highlighted = active
    if jexc_pending[0] and JThrowable.pending != null: return

func triggered_1(id):
    return slot_1(id).triggered

func locked_1(id):
    return slot_1(id).locked

func charges_1(id):
    return slot_1(id).charges

func count_0():
    return self.slots_pGDAbilityBar.size_0()

func key_1(index):
    return self.slots_pGDAbilityBar.get_1(index).key

func keys_0():
    return self.useKeys_pGDAbilityBar

func remaining_1(id):
    var jcN88022 = slot_1(id)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return Math.max_2(0, (jcN88022.deadline - self.time_pGDAbilityBar))

func begin_1(now):
    self.time_pGDAbilityBar = now
    for item in J.jiterable(self.slots_pGDAbilityBar):
        item.advance_1(now)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func input_3(index, held, pressed):
    var slot = self.slots_pGDAbilityBar.get_1(index)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (pressed or ((held and (not slot.held)))):
        slot.trigger_1(self.time_pGDAbilityBar)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    slot.held = held

func at_2(x, y):
    if true:
        var index = 0
        while ((index < self.slots_pGDAbilityBar.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var dx = (((int((((int(x - self.startX_pGDAbilityBar) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - (((int(index * self.stepX_pGDAbilityBar) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            var dy = (((int((((int(y - self.startY_pGDAbilityBar) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - (((int(index * self.stepY_pGDAbilityBar) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if ((((dx >= 0) and (dx < self.size_pGDAbilityBar)) and (dy >= 0)) and (dy < self.size_pGDAbilityBar)):
                return index
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return J.jint(-1)

func click_4(x1, y1, x2, y2):
    var index = at_2(x1, y1)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((index >= 0) and (index == at_2(x2, y2)))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN89149 = self.slots_pGDAbilityBar.get_1(index)
        if jexc_pending[0] and JThrowable.pending != null: return
        jcN89149.trigger_1(self.time_pGDAbilityBar)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func draw_5(graphics, index, x, y, rows):
    var start = (((int(self.size_pGDAbilityBar - rows) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if (rows > 0):
        var offset = (((int((((int(((((int((((int(self.height_pGDAbilityBar + (((int(J.jdiv(index, 4) * self.size_pGDAbilityBar) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * self.stride_pGDAbilityBar) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + (((int(J.jrem(index, 4) * self.size_pGDAbilityBar) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        graphics.drawRGB_8(self.pixels_pGDAbilityBar, offset, self.stride_pGDAbilityBar, x, (((int(y + start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.size_pGDAbilityBar, rows, true)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func label_5(graphics, value, kind, x, y):
    var first = (((int(self.height_pGDAbilityBar + (((int(self.size_pGDAbilityBar * (J.jdiv(((((int(self.icons_pGDAbilityBar.size_0() + 6) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 4))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = 0
        var jfor1 = true
        while true:
            if jfor1:
                jfor1 = false
            else:
                i = J.jint(i + 1)
            if not (((i < J.s_length_0(value))) and not (jexc_pending[0] and JThrowable.pending != null)): break
            var jcN89938 = J.s_charAt_1(value, i)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN89921 = Character.toUpperCase_1(jcN89938)
            if jexc_pending[0] and JThrowable.pending != null: return
            var glyph = J.s_indexOf_1("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ", jcN89921)
            if jexc_pending[0] and JThrowable.pending != null: return
            if (glyph < 0):
                continue
            var offset = (((int((((int(((((int(first + (((int(((((int(kind + J.jdiv(glyph, 10)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * 30) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * self.stride_pGDAbilityBar) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + (((int(J.jrem(glyph, 10) * 28) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            graphics.drawRGB_8(self.pixels_pGDAbilityBar, offset, self.stride_pGDAbilityBar, (((int(x + (((int(i * 16) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y, 28, 30, true)
            if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func paint_3(graphics, x, y):
    graphics.drawRGB_8(self.pixels_pGDAbilityBar, 0, self.stride_pGDAbilityBar, x, y, self.width_pGDAbilityBar, self.height_pGDAbilityBar, true)
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var index = 0
        while ((index < self.slots_pGDAbilityBar.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var slot = self.slots_pGDAbilityBar.get_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return
            var left = (((int((((int(x + self.startX_pGDAbilityBar) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + (((int(index * self.stepX_pGDAbilityBar) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            var top = (((int((((int(y + self.startY_pGDAbilityBar) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + (((int(index * self.stepY_pGDAbilityBar) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            draw_5(graphics, slot.icon, left, top, self.size_pGDAbilityBar)
            if jexc_pending[0] and JThrowable.pending != null: return
            if slot.highlighted:
                var jcN90911 = self.icons_pGDAbilityBar.size_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                draw_5(graphics, (((int(jcN90911 + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), left, top, self.size_pGDAbilityBar)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            if slot.locked:
                var jcN91015 = self.icons_pGDAbilityBar.size_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                draw_5(graphics, jcN91015, left, top, self.size_pGDAbilityBar)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            var remaining = Math.max_2(0, (slot.deadline - self.time_pGDAbilityBar))
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((remaining > 0) and (slot.interval > 0)):
                var jcN91234 = self.icons_pGDAbilityBar.size_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN91305 = J.jldiv((remaining * self.size_pGDAbilityBar), slot.interval)
                if jexc_pending[0] and JThrowable.pending != null: return
                draw_5(graphics, (((int(jcN91234 + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), left, top, J.jd2i(Math.min_2(self.size_pGDAbilityBar, jcN91305)))
                if jexc_pending[0] and JThrowable.pending != null: return
                var jcN91383 = Long.toString_1(J.jldiv(((remaining + 999)), 1000))
                if jexc_pending[0] and JThrowable.pending != null: return
                label_5(graphics, jcN91383, 5, (((int((((int(left + J.jdiv(self.size_pGDAbilityBar, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 14) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(top + J.jdiv(self.size_pGDAbilityBar, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 12) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            if self.useKeys_pGDAbilityBar:
                label_5(graphics, slot.key, 0, left, (((int(top - 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            if (slot.maximum > 0):
                var jcN91675 = Integer.toString_1(slot.charges)
                if jexc_pending[0] and JThrowable.pending != null: return
                label_5(graphics, jcN91675, 4, (((int((((int(left + self.size_pGDAbilityBar) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 29) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(top + self.size_pGDAbilityBar) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 31) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
class Slot extends JObject:
    const jinterfaces_Slot = " "
    const jclassname_Slot = "org.allbinary.game.layer.Slot"
    var id = ""
    var name = ""
    var key = ""
    var icon = 0
    var interval = 0
    var deadline = 0
    var maximum = 0
    var charges = 0
    var locked = false
    var highlighted = false
    var triggered = false
    var held = false
    
    func jfields_Slot():
        return self
    
    func jinit_Slot_0():
        super.jinit_JObject_0()
        self.jfields_Slot()
        return self
    
    func reset_0():
        self.deadline = 0
        self.charges = self.maximum
    
    func advance_1(now):
        self.triggered = false
        if ((self.deadline == 0) or (self.deadline > now)):
            return
        if ((self.maximum > 0) and (self.charges < self.maximum)):
            self.charges = J.jint(self.charges + 1)
        self.deadline = ((now + self.interval) if (self.charges < self.maximum) else 0)
    
    func trigger_1(now):
        if ((self.locked or self.triggered) or (((self.deadline > now) if (self.maximum == 0) else (self.charges == 0)))):
            return
        if (self.maximum > 0):
            self.charges = J.jint(self.charges - 1)
        if ((self.interval > 0) and (self.deadline == 0)):
            self.deadline = (now + self.interval)
        self.triggered = true

