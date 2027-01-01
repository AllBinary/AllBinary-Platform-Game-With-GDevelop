# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDWeaponHud
extends JObject

const jinterfaces_GDWeaponHud = " "
const jclassname_GDWeaponHud = "org.allbinary.game.canvas.GDWeaponHud"
var slots_pGDWeaponHud = null
var hotkeys_pGDWeaponHud = false
var width_pGDWeaponHud = 0
var height_pGDWeaponHud = 0
var bounds_pGDWeaponHud = null
var selected_pGDWeaponHud = 0
var changedFrame_pGDWeaponHud = J.jint(-1)
var lastInput_pGDWeaponHud = J.jint(-1)
var flashUntil_pGDWeaponHud = 0
var flashColor_pGDWeaponHud = 0
var remaining_pGDWeaponHud = 0.0
var duration_pGDWeaponHud = 0.0
static var EMPTY = null
static func jget_EMPTY():
    jclinit_GDWeaponHud()
    return EMPTY
static func jset_EMPTY(value):
    jclinit_GDWeaponHud()
    EMPTY = value
    return value
static var PANEL = 0x142231
static func jget_PANEL():
    jclinit_GDWeaponHud()
    return PANEL
static func jset_PANEL(value):
    jclinit_GDWeaponHud()
    PANEL = value
    return value
static var TEXT = 0xf3f6ff
static func jget_TEXT():
    jclinit_GDWeaponHud()
    return TEXT
static func jset_TEXT(value):
    jclinit_GDWeaponHud()
    TEXT = value
    return value
static var ACTIVE = 0x52dcff
static func jget_ACTIVE():
    jclinit_GDWeaponHud()
    return ACTIVE
static func jset_ACTIVE(value):
    jclinit_GDWeaponHud()
    ACTIVE = value
    return value
static var LOW = 0xff9455
static func jget_LOW():
    jclinit_GDWeaponHud()
    return LOW
static func jset_LOW(value):
    jclinit_GDWeaponHud()
    LOW = value
    return value
static var DISABLED = 0x405063
static func jget_DISABLED():
    jclinit_GDWeaponHud()
    return DISABLED
static func jset_DISABLED(value):
    jclinit_GDWeaponHud()
    DISABLED = value
    return value
static var FLASH_MILLIS = 120
static func jget_FLASH_MILLIS():
    jclinit_GDWeaponHud()
    return FLASH_MILLIS
static func jset_FLASH_MILLIS(value):
    jclinit_GDWeaponHud()
    FLASH_MILLIS = value
    return value

static var jclinitstate_GDWeaponHud = false
static func jclinit_GDWeaponHud():
    if jclinitstate_GDWeaponHud:
        return
    jclinitstate_GDWeaponHud = true
    EMPTY = GDWeaponHud.new().jinit_GDWeaponHud_3(0, 0, false)

func jfields_GDWeaponHud():
    self.slots_pGDWeaponHud = ArrayList.new().jinit_ArrayList_0()
    self.bounds_pGDWeaponHud = J.jnewarray(2, 0)
    return self

func jinit_GDWeaponHud_3(width, height, hotkeys):
    jclinit_GDWeaponHud()
    super.jinit_JObject_0()
    self.jfields_GDWeaponHud()
    self.width_pGDWeaponHud = width
    self.height_pGDWeaponHud = height
    self.hotkeys_pGDWeaponHud = hotkeys
    return self

func setSlot_6(index, name, magazine, capacity, reserve, locked):
    if ((index < 1) or (index > 64)):
        return
    while ((self.slots_pGDWeaponHud.size_0() < index)) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN115985 = Slot.new().jinit_Slot_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.slots_pGDWeaponHud.add_1(jcN115985)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var slot = self.slots_pGDWeaponHud.get_1((((int(index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    slot.name = name
    slot.locked = locked
    GDWeaponHud.ammo_4(slot, magazine, capacity, reserve)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((self.selected_pGDWeaponHud == 0) and (not locked)):
        self.selected_pGDWeaponHud = index
    var jcN116348 = self.slots_pGDWeaponHud.size_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.bounds_pGDWeaponHud = J.jnewarray((((int(2 + (((int(jcN116348 * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN116411 = self.slots_pGDWeaponHud.size_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var step = J.jdiv(self.width_pGDWeaponHud, jcN116411)
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = 0
        while ((i < self.slots_pGDWeaponHud.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var at = (((int(2 + (((int(4 * i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            self.bounds_pGDWeaponHud[at] = (((int(step * i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            self.bounds_pGDWeaponHud[(((int(at + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = J.jdiv((((int(self.height_pGDWeaponHud * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 3)
            self.bounds_pGDWeaponHud[(((int(at + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = (((int(step - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            self.bounds_pGDWeaponHud[(((int(at + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = J.jdiv(self.height_pGDWeaponHud, 3)
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

static func ammo_4(slot, magazine, capacity, reserve):
    jclinit_GDWeaponHud()
    slot.capacity = Math.max_2(1, capacity)
    if jexc_pending[0] and JThrowable.pending != null: return
    slot.magazine = Math.min_2(slot.capacity, magazine)
    if jexc_pending[0] and JThrowable.pending != null: return
    slot.reserve = reserve

func select_2(index, frame):
    if (((((index < 1) or (index > self.slots_pGDWeaponHud.size_0())) or (self.selected_pGDWeaponHud == index)) or self.slots_pGDWeaponHud.get_1((((int(index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).locked)) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.selected_pGDWeaponHud = index
    self.changedFrame_pGDWeaponHud = frame

func selected_0():
    return self.selected_pGDWeaponHud

func changed_2(state, layer):
    var frame = state.frameIndex_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (((self.lastInput_pGDWeaponHud != frame) and state.layerVisible_1(layer.gdObject.gdLayerName))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.lastInput_pGDWeaponHud = frame
        var hit = state.titleHit_2(layer, self.bounds_pGDWeaponHud)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (hit >= 0):
            select_2((((int(hit + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), frame)
            if jexc_pending[0] and JThrowable.pending != null: return false
        elif self.hotkeys_pGDWeaponHud:
            var jcN117812 = state.justPressed_1("q")
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((jcN117812 and (not self.slots_pGDWeaponHud.isEmpty_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN117899 = self.slots_pGDWeaponHud.size_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN117884 = J.jrem(self.selected_pGDWeaponHud, jcN117899)
                if jexc_pending[0] and JThrowable.pending != null: return false
                select_2((((int(jcN117884 + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), frame)
                if jexc_pending[0] and JThrowable.pending != null: return false
            elif jexc_pending[0] and JThrowable.pending != null: return false
            if jexc_pending[0] and JThrowable.pending != null: return false
            if true:
                var i = 1
                while ((i <= self.slots_pGDWeaponHud.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                    if state.justPressed_1((J.jstrs("Num") + J.jstr(i))):
                        select_2(i, frame)
                        if jexc_pending[0] and JThrowable.pending != null: return false
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    i = J.jint(i + 1)
            if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (self.changedFrame_pGDWeaponHud == frame)

func ammo_3(magazine, capacity, reserve):
    if (self.selected_pGDWeaponHud > 0):
        var jcN118307 = self.slots_pGDWeaponHud.get_1((((int(self.selected_pGDWeaponHud - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        GDWeaponHud.ammo_4(jcN118307, magazine, capacity, reserve)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func reload_2(remaining, duration):
    self.remaining_pGDWeaponHud = Math.max_2(0, remaining)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.duration_pGDWeaponHud = Math.max_2(0, duration)
    if jexc_pending[0] and JThrowable.pending != null: return

func flash_2(now, empty):
    self.flashUntil_pGDWeaponHud = (now + GDWeaponHud.FLASH_MILLIS)
    self.flashColor_pGDWeaponHud = (GDWeaponHud.LOW if empty else GDWeaponHud.TEXT)

func paint_4(graphics, x, y, now):
    if (self.selected_pGDWeaponHud == 0):
        return
    var slot = self.slots_pGDWeaponHud.get_1((((int(self.selected_pGDWeaponHud - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    var color = graphics.getColor_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var accent = (self.flashColor_pGDWeaponHud if (now < self.flashUntil_pGDWeaponHud) else (GDWeaponHud.LOW if ((slot.magazine >= 0) and ((((int(slot.magazine * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) <= slot.capacity)) else GDWeaponHud.ACTIVE))
    GDSettingsDialog.box_6(graphics, x, y, self.width_pGDWeaponHud, self.height_pGDWeaponHud, GDWeaponHud.PANEL)
    if jexc_pending[0] and JThrowable.pending != null: return
    var label = ("Unlimited" if (slot.magazine < 0) else (J.jstrs((J.jstr(slot.magazine) + J.jstrs(" / "))) + J.jstr((("Unlimited" if (slot.reserve < 0) else slot.reserve)))))
    GDSettingsDialog.text_5(graphics, slot.name, (((int(x + 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + J.jdiv(self.height_pGDWeaponHud, 6)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), GDWeaponHud.TEXT)
    if jexc_pending[0] and JThrowable.pending != null: return
    GDSettingsDialog.text_5(graphics, label, (((int(x + 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + J.jdiv((((int(self.height_pGDWeaponHud * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 5)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), accent)
    if jexc_pending[0] and JThrowable.pending != null: return
    var fill = (Math.max_2(0, (1.0 - (float(self.remaining_pGDWeaponHud) / self.duration_pGDWeaponHud))) if ((self.remaining_pGDWeaponHud > 0.0) and (self.duration_pGDWeaponHud > 0.0)) else (float(1) if (slot.magazine < 0) else (float(float(slot.magazine)) / float(slot.capacity))))
    if jexc_pending[0] and JThrowable.pending != null: return
    graphics.setColor_1((J.jint(0xff000000) | accent))
    if jexc_pending[0] and JThrowable.pending != null: return
    graphics.fillRect_4((((int(x + 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + J.jdiv((((int(self.height_pGDWeaponHud * 11) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 20)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), J.jd2i(((float(((((int(self.width_pGDWeaponHud - 16) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * fill))), 4)
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = 0
        while ((i < self.slots_pGDWeaponHud.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var at = (((int(2 + (((int(4 * i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            var left = (((int(x + self.bounds_pGDWeaponHud[at]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            var top = (((int(y + self.bounds_pGDWeaponHud[(((int(at + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            var w = self.bounds_pGDWeaponHud[(((int(at + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
            var h = self.bounds_pGDWeaponHud[(((int(at + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
            GDSettingsDialog.box_6(graphics, left, top, w, h, (accent if (self.selected_pGDWeaponHud == (((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) else GDWeaponHud.DISABLED))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN120470 = self.slots_pGDWeaponHud.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            GDSettingsDialog.text_5(graphics, ("-" if jcN120470.locked else Integer.toString_1((((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))), (((int((((int(left + J.jdiv(w, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top + J.jdiv(h, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (GDWeaponHud.PANEL if (self.selected_pGDWeaponHud == (((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) else GDWeaponHud.TEXT))
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    graphics.setColor_1(color)
    if jexc_pending[0] and JThrowable.pending != null: return
class Slot extends JObject:
    const jinterfaces_Slot = " "
    const jclassname_Slot = "org.allbinary.game.canvas.Slot"
    var name = ""
    var magazine = 0
    var capacity = 0
    var reserve = 0
    var locked = false
    
    func jfields_Slot():
        return self
    
    func jinit_Slot_0():
        super.jinit_JObject_0()
        self.jfields_Slot()
        return self

