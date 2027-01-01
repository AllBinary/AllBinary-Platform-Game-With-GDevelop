# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDCharacterSelector
extends JObject

const jinterfaces_GDCharacterSelector = " "
const jclassname_GDCharacterSelector = "org.allbinary.game.canvas.GDCharacterSelector"
var cards_pGDCharacterSelector = null
var labels_pGDCharacterSelector = null
var bounds_pGDCharacterSelector = null
var animations_pGDCharacterSelector = null
var focused_pGDCharacterSelector = 0
var selected_pGDCharacterSelector = ""
var lockedChoice_pGDCharacterSelector = ""
var selectedFrame_pGDCharacterSelector = J.jint(-1)
var lockedFrame_pGDCharacterSelector = J.jint(-1)
var inputFrame_pGDCharacterSelector = J.jint(-1)
static var EMPTY = null
static func jget_EMPTY():
    jclinit_GDCharacterSelector()
    return EMPTY
static func jset_EMPTY(value):
    jclinit_GDCharacterSelector()
    EMPTY = value
    return value

static var jclinitstate_GDCharacterSelector = false
static func jclinit_GDCharacterSelector():
    if jclinitstate_GDCharacterSelector:
        return
    jclinitstate_GDCharacterSelector = true
    EMPTY = GDCharacterSelector.new().jinit_GDCharacterSelector_3(J.jnewarray(0, null), J.jnewarray(0, 0), J.jnewarray(0, null))

func jfields_GDCharacterSelector():
    self.cards_pGDCharacterSelector = ArrayList.new().jinit_ArrayList_0()
    return self

func jinit_GDCharacterSelector_3(labels, bounds, animations):
    jclinit_GDCharacterSelector()
    super.jinit_JObject_0()
    self.jfields_GDCharacterSelector()
    self.labels_pGDCharacterSelector = labels
    self.bounds_pGDCharacterSelector = bounds
    self.animations_pGDCharacterSelector = animations
    return self

func reset_0():
    self.cards_pGDCharacterSelector.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.focused_pGDCharacterSelector = 0
    self.selected_pGDCharacterSelector = ""
    self.lockedChoice_pGDCharacterSelector = ""
    self.selectedFrame_pGDCharacterSelector = J.jint(-1)
    self.lockedFrame_pGDCharacterSelector = J.jint(-1)
    self.inputFrame_pGDCharacterSelector = J.jint(-1)

func find_1(id):
    if true:
        var index = 0
        while ((index < self.cards_pGDCharacterSelector.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN125550 = self.cards_pGDCharacterSelector.get_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return 0
            if (J.s_equals_1(id, jcN125550.id)) and not (jexc_pending[0] and JThrowable.pending != null):
                return index
            elif jexc_pending[0] and JThrowable.pending != null: return 0
            if jexc_pending[0] and JThrowable.pending != null: return 0
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return J.jint(-1)

func add_2(state, card):
    for frames in J.jiterable(self.animations_pGDCharacterSelector):
        if (((J.jlen(frames) > 1) and J.s_equals_1(frames[0], card.animation))) and not (jexc_pending[0] and JThrowable.pending != null):
            card.images = J.jnewarray((((int(J.jlen(frames) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), null)
            if true:
                var i = 1
                while ((i < J.jlen(frames))):
                    var jcN125963 = state.worldImage_1(frames[i])
                    if jexc_pending[0] and JThrowable.pending != null: return
                    card.images[(((int(i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = jcN125963[0]
                    if jexc_pending[0] and JThrowable.pending != null: return
                    i = J.jint(i + 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var index = find_1(card.id)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (index < 0):
        self.cards_pGDCharacterSelector.add_1(card)
        if jexc_pending[0] and JThrowable.pending != null: return
    else:
        self.cards_pGDCharacterSelector.set_2(index, card)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func confirm_2(card, frame):
    if card.locked:
        self.lockedChoice_pGDCharacterSelector = card.id
        self.lockedFrame_pGDCharacterSelector = frame
    else:
        self.selected_pGDCharacterSelector = card.id
        self.selectedFrame_pGDCharacterSelector = frame

func input_2(state, layer):
    var frame = state.frameIndex_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((((self.inputFrame_pGDCharacterSelector == frame) or self.cards_pGDCharacterSelector.isEmpty_0()) or (not layer.isVisible_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.inputFrame_pGDCharacterSelector = frame
    var hit = state.titleHit_2(layer, self.bounds_pGDCharacterSelector)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((((hit == 0) or state.justPressed_1("Left")) or state.justPressed_1("a"))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN127133 = self.cards_pGDCharacterSelector.size_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN127159 = self.cards_pGDCharacterSelector.size_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN127107 = J.jrem(((((int((((int(self.focused_pGDCharacterSelector + jcN127133) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), jcN127159)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.focused_pGDCharacterSelector = jcN127107
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    elif ((((hit == 1) or state.justPressed_1("Right")) or state.justPressed_1("d"))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN127059 = self.cards_pGDCharacterSelector.size_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN127031 = J.jrem(((((int(self.focused_pGDCharacterSelector + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), jcN127059)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.focused_pGDCharacterSelector = jcN127031
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((((hit == 2) or state.justPressed_1("Return")) or state.justPressed_1("Space")) or state.justPressed_1("NumpadReturn"))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN127308 = self.cards_pGDCharacterSelector.get_1(self.focused_pGDCharacterSelector)
        if jexc_pending[0] and JThrowable.pending != null: return
        confirm_2(jcN127308, frame)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func process_3(data, layer, operation):
    var frame = data.state.frameIndex_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN127492 = J.s_equals_1("WasItemSelected", operation)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((jcN127492 or J.s_equals_1("WasLockedItemChosen", operation))) and not (jexc_pending[0] and JThrowable.pending != null):
        input_2(data.state, layer)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return ((self.selectedFrame_pGDCharacterSelector == frame) if J.s_equals_1("WasItemSelected", operation) else (self.lockedFrame_pGDCharacterSelector == frame))
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN127703 = data.p_1(1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var id = data.text_1(jcN127703)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_equals_1("AddItem", operation):
        var jrN127790 = data.state
        var jcN127844 = data.p_1(2)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN127827 = data.text_1(jcN127844)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN127886 = data.p_1(3)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN127869 = data.text_1(jcN127886)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN127928 = data.p_1(4)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN127911 = data.text_1(jcN127928)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN127806 = Card.new().jinit_Card_4(id, jcN127827, jcN127869, jcN127911)
        if jexc_pending[0] and JThrowable.pending != null: return false
        add_2(jrN127790, jcN127806)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return true
    if jexc_pending[0] and JThrowable.pending != null: return false
    var index = find_1(id)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (index < 0):
        return false
    var card = self.cards_pGDCharacterSelector.get_1(index)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jsw0 = operation
    var jfall0 = false
    while true:
        if jfall0 or jsw0 == "SetItemStats":
            jfall0 = true
            if true:
                var i = 0
                while ((i < J.jlen(card.stats))):
                    var jcN128253 = data.n_1((((int(i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    card.stats[i] = Math.max_2(0, Math.min_2(100, J.jd2i(Math.round_1(jcN128253))))
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    i = J.jint(i + 1)
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall0 or jsw0 == "LockItem":
            jfall0 = true
            var jcN128443 = data.p_1(2)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN128430 = J.s_equalsIgnoreCase_1("yes", jcN128443)
            if jexc_pending[0] and JThrowable.pending != null: return false
            card.locked = (jcN128430 or J.s_equalsIgnoreCase_1("true", data.p_1(2)))
            if jexc_pending[0] and JThrowable.pending != null: return false
            var jcN128535 = data.n_1(3)
            if jexc_pending[0] and JThrowable.pending != null: return false
            card.price = J.jd2i(jcN128535)
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall0 or jsw0 == "SelectItem":
            jfall0 = true
            self.selected_pGDCharacterSelector = id
            self.focused_pGDCharacterSelector = index
            break
        if jfall0 or jsw0 == "FocusItem":
            jfall0 = true
            self.focused_pGDCharacterSelector = index
            break
        if jfall0 or jsw0 == "ChooseItem":
            jfall0 = true
            confirm_2(card, frame)
            if jexc_pending[0] and JThrowable.pending != null: return false
            break
        if jfall0 or jsw0 == "IsItemLocked":
            jfall0 = true
            return card.locked
        if jfall0 or not (jsw0 in ["SetItemStats", "LockItem", "SelectItem", "FocusItem", "ChooseItem", "IsItemLocked"]):
            jfall0 = true
            return false
        break
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

func selected_0():
    return self.selected_pGDCharacterSelector

func lockedChoice_0():
    return self.lockedChoice_pGDCharacterSelector

func focused_0():
    var jcN128995 = self.cards_pGDCharacterSelector.isEmpty_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return ("" if jcN128995 else self.cards_pGDCharacterSelector.get_1(self.focused_pGDCharacterSelector).id)

static func button_6(g, bounds, index, x, y, label):
    jclinit_GDCharacterSelector()
    var start = (((int(2 + (((int(index * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var left = (((int(x + bounds[start]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var top = (((int(y + bounds[(((int(start + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var width = bounds[(((int(start + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
    var height = bounds[(((int(start + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
    GDSettingsDialog.box_6(g, left, top, width, height, 0x3967a0)
    if jexc_pending[0] and JThrowable.pending != null: return
    GDSettingsDialog.center_4(g, label, (((int(left + J.jdiv(width, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top + J.jdiv(height, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return

func paint_3(g, x, y):
    if self.cards_pGDCharacterSelector.isEmpty_0():
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var original = g.getFont_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var color = g.getColor_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    while true:
        var center = (((int(x + J.jdiv(self.bounds_pGDCharacterSelector[0], 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        GDSettingsDialog.box_6(g, x, y, self.bounds_pGDCharacterSelector[0], self.bounds_pGDCharacterSelector[1], 0x14263e)
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN130110 = JFont.getFont_3(JFont.jget_FACE_SYSTEM(), JFont.jget_STYLE_BOLD(), 32)
        if jexc_pending[0] and JThrowable.pending != null: break
        g.setFont_1(jcN130110)
        if jexc_pending[0] and JThrowable.pending != null: break
        GDSettingsDialog.center_4(g, self.labels_pGDCharacterSelector[0], center, (((int(y + 66) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: break
        if true:
            var delta = J.jint(-1)
            var jfor3 = true
            while true:
                if jfor3:
                    jfor3 = false
                else:
                    delta = J.jint(delta + 1)
                if not (((delta <= 1))): break
                if ((Math.abs_1(delta) >= self.cards_pGDCharacterSelector.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                    continue
                elif jexc_pending[0] and JThrowable.pending != null: break
                if jexc_pending[0] and JThrowable.pending != null: break
                var jcN130395 = self.cards_pGDCharacterSelector.size_0()
                if jexc_pending[0] and JThrowable.pending != null: break
                var card = self.cards_pGDCharacterSelector.get_1(Math.floorMod_2((((int(self.focused_pGDCharacterSelector + delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), jcN130395))
                if jexc_pending[0] and JThrowable.pending != null: break
                var mid = (((int(center + (((int(delta * 258) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                var top = (((int((((int(y + 128) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + (((int(28 * Math.abs_1(delta)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if jexc_pending[0] and JThrowable.pending != null: break
                var width = (268 if (delta == 0) else 190)
                var height = (362 if (delta == 0) else 304)
                GDSettingsDialog.box_6(g, (((int((((int(mid - J.jdiv(width, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top - 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(width + 6) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(height + 6) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (0xe9c064 if (delta == 0) else 0x344869))
                if jexc_pending[0] and JThrowable.pending != null: break
                GDSettingsDialog.box_6(g, (((int(mid - J.jdiv(width, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), top, width, height, 0x223957)
                if jexc_pending[0] and JThrowable.pending != null: break
                if (J.jlen(card.images) > 0):
                    var jcN131018 = System.currentTimeMillis_0()
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var image = card.images[J.jd2i((J.jlrem((J.jldiv(jcN131018, 120)), J.jlen(card.images))))]
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var size = (128 if (delta == 0) else 92)
                    var jcN131188 = image.getSource_0()
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var imageWidth = jcN131188.getWidth_0()
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var jcN131242 = image.getSource_0()
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var imageHeight = jcN131242.getHeight_0()
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var largest = Math.max_2(1, Math.max_2(imageWidth, imageHeight))
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var w = J.jdiv((((int(imageWidth * size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), largest)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var h = J.jdiv((((int(imageHeight * size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), largest)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    image.draw_6(g, (((int(mid - J.jdiv(w, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(top + 20) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv(((((int(size - h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0, w, h)
                    if jexc_pending[0] and JThrowable.pending != null: break
                if jexc_pending[0] and JThrowable.pending != null: break
                var jcN131647 = JFont.getFont_3(JFont.jget_FACE_SYSTEM(), JFont.jget_STYLE_BOLD(), 21)
                if jexc_pending[0] and JThrowable.pending != null: break
                g.setFont_1(jcN131647)
                if jexc_pending[0] and JThrowable.pending != null: break
                GDSettingsDialog.center_4(g, card.name, mid, (((int((((int(top + height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 176) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: break
                var jcN131810 = JFont.getFont_3(JFont.jget_FACE_SYSTEM(), JFont.jget_STYLE_PLAIN(), 15)
                if jexc_pending[0] and JThrowable.pending != null: break
                g.setFont_1(jcN131810)
                if jexc_pending[0] and JThrowable.pending != null: break
                GDSettingsDialog.center_4(g, card.description, mid, (((int((((int(top + height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 148) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: break
                if true:
                    var i = 0
                    while ((i < J.jlen(card.stats))):
                        var row = (((int((((int((((int(top + height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 112) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + (((int(27 * i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        var start = (((int((((int(mid - J.jdiv(width, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 82) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        GDSettingsDialog.center_4(g, self.labels_pGDCharacterSelector[(((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)], (((int((((int(mid - J.jdiv(width, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 44) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), row)
                        if jexc_pending[0] and JThrowable.pending != null: break
                        GDSettingsDialog.box_6(g, start, (((int(row - 5) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(width - 100) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 10, 0x14263e)
                        if jexc_pending[0] and JThrowable.pending != null: break
                        GDSettingsDialog.box_6(g, start, (((int(row - 5) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), J.jdiv((((int(((((int(width - 100) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * card.stats[i]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 100), 10, 0x50d6bc)
                        if jexc_pending[0] and JThrowable.pending != null: break
                        i = J.jint(i + 1)
                if jexc_pending[0] and JThrowable.pending != null: break
                if ((card.locked or J.s_equals_1(self.selected_pGDCharacterSelector, card.id))) and not (jexc_pending[0] and JThrowable.pending != null):
                    GDSettingsDialog.center_4(g, ((J.jstrs((J.jstrs(self.labels_pGDCharacterSelector[6]) + J.jstrs(" "))) + J.jstr(card.price)) if card.locked else self.labels_pGDCharacterSelector[5]), mid, (((int((((int(top + height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 24) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: break
                elif jexc_pending[0] and JThrowable.pending != null: break
                if jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN132826 = JFont.getFont_3(JFont.jget_FACE_SYSTEM(), JFont.jget_STYLE_BOLD(), 23)
        if jexc_pending[0] and JThrowable.pending != null: break
        g.setFont_1(jcN132826)
        if jexc_pending[0] and JThrowable.pending != null: break
        GDCharacterSelector.button_6(g, self.bounds_pGDCharacterSelector, 0, x, y, "<")
        if jexc_pending[0] and JThrowable.pending != null: break
        GDCharacterSelector.button_6(g, self.bounds_pGDCharacterSelector, 1, x, y, ">")
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN133085 = self.cards_pGDCharacterSelector.get_1(self.focused_pGDCharacterSelector)
        if jexc_pending[0] and JThrowable.pending != null: break
        GDCharacterSelector.button_6(g, self.bounds_pGDCharacterSelector, 2, x, y, (self.labels_pGDCharacterSelector[6] if jcN133085.locked else self.labels_pGDCharacterSelector[4]))
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if true:
        var jfxN129856 = JThrowable.take() if jexc_pending[0] else null
        g.setFont_1(original)
        if jexc_pending[0] and JThrowable.pending != null: return
        g.setColor_1(color)
        if jexc_pending[0] and JThrowable.pending != null: return
        if jfxN129856 != null: JThrowable.jraise(jfxN129856)
    if jexc_pending[0] and JThrowable.pending != null: return
class Card extends JObject:
    const jinterfaces_Card = " "
    const jclassname_Card = "org.allbinary.game.canvas.Card"
    var id = null
    var name = null
    var description = null
    var animation = null
    var stats = null
    var images = null
    var locked = false
    var price = 0
    
    func jfields_Card():
        self.stats = J.jnewarray(3, 0)
        self.images = J.jnewarray(0, null)
        return self
    
    func jinit_Card_4(id, name, description, animation):
        super.jinit_JObject_0()
        self.jfields_Card()
        self.id = id
        self.name = name
        self.description = description
        self.animation = animation
        return self

