# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDUpgradePicker
extends JObject

const jinterfaces_GDUpgradePicker = " "
const jclassname_GDUpgradePicker = "org.allbinary.game.canvas.GDUpgradePicker"
var cards_pGDUpgradePicker = null
var originalTitle_pGDUpgradePicker = null
var originalSubtitle_pGDUpgradePicker = null
var originalRerollText_pGDUpgradePicker = null
var originalCount_pGDUpgradePicker = 0
var spacing_pGDUpgradePicker = 0
var pause_pGDUpgradePicker = false
var darken_pGDUpgradePicker = false
var escape_pGDUpgradePicker = false
var lastFrame_pGDUpgradePicker = J.jint(-1)
var pickedFrame_pGDUpgradePicker = J.jint(-1)
var rerollFrame_pGDUpgradePicker = J.jint(-1)
var picked_pGDUpgradePicker = ""
var focused_pGDUpgradePicker = 0
var bounds_pGDUpgradePicker = null
var opened_pGDUpgradePicker = false
var previousScale_pGDUpgradePicker = 1.0
var title = null
var subtitle = null
var rerollText = null
var rerolls = 0
static var EMPTY = null
static func jget_EMPTY():
    jclinit_GDUpgradePicker()
    return EMPTY
static func jset_EMPTY(value):
    jclinit_GDUpgradePicker()
    EMPTY = value
    return value

static var jclinitstate_GDUpgradePicker = false
static func jclinit_GDUpgradePicker():
    if jclinitstate_GDUpgradePicker:
        return
    jclinitstate_GDUpgradePicker = true
    EMPTY = GDUpgradePicker.new().jinit_GDUpgradePicker_8("", "", "", 0, 0, false, false, false)

func jfields_GDUpgradePicker():
    self.cards_pGDUpgradePicker = ArrayList.new().jinit_ArrayList_0()
    self.bounds_pGDUpgradePicker = J.jnewarray(0, 0)
    return self

func jinit_GDUpgradePicker_8(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape):
    jclinit_GDUpgradePicker()
    super.jinit_JObject_0()
    self.jfields_GDUpgradePicker()
    self.originalTitle_pGDUpgradePicker = title
    self.originalSubtitle_pGDUpgradePicker = subtitle
    self.originalRerollText_pGDUpgradePicker = rerollText
    self.originalCount_pGDUpgradePicker = Math.max_2(0, rerolls)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.spacing_pGDUpgradePicker = Math.max_2(0, spacing)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.pause_pGDUpgradePicker = pause
    self.darken_pGDUpgradePicker = darken
    self.escape_pGDUpgradePicker = escape
    reset_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

func reset_0():
    clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.title = self.originalTitle_pGDUpgradePicker
    self.subtitle = self.originalSubtitle_pGDUpgradePicker
    self.rerollText = self.originalRerollText_pGDUpgradePicker
    self.rerolls = self.originalCount_pGDUpgradePicker
    self.opened_pGDUpgradePicker = false
    self.lastFrame_pGDUpgradePicker = J.jint(-1)
    self.pickedFrame_pGDUpgradePicker = J.jint(-1)
    self.rerollFrame_pGDUpgradePicker = J.jint(-1)
    self.picked_pGDUpgradePicker = ""

func clear_0():
    self.cards_pGDUpgradePicker.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.focused_pGDUpgradePicker = 0
    self.bounds_pGDUpgradePicker = J.jnewarray(0, 0)

func add_7(id, title, description, icon, rarity, badge, stat):
    var jcN117473 = Card.new().jinit_Card_7(id, title, description, icon, rarity, badge, stat)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.cards_pGDUpgradePicker.add_1(jcN117473)
    if jexc_pending[0] and JThrowable.pending != null: return

func count_0():
    return self.cards_pGDUpgradePicker.size_0()

func isOpen_0():
    return self.opened_pGDUpgradePicker

func rerolled_1(frame):
    return (self.rerollFrame_pGDUpgradePicker == frame)

func wasPicked_1(frame):
    return (self.pickedFrame_pGDUpgradePicker == frame)

func picked_2(frame, id):
    var jcN117959 = wasPicked_1(frame)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (jcN117959 and J.s_equals_1(self.picked_pGDUpgradePicker, id))

func open_1(state):
    if ((not self.opened_pGDUpgradePicker) and self.pause_pGDUpgradePicker):
        self.previousScale_pGDUpgradePicker = state.timeScale
        state.timeScale = 0.0
    self.opened_pGDUpgradePicker = true
    var jcN118229 = state.frameIndex_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.lastFrame_pGDUpgradePicker = jcN118229
    if jexc_pending[0] and JThrowable.pending != null: return
    self.focused_pGDUpgradePicker = 0

func close_1(state):
    if (self.opened_pGDUpgradePicker and self.pause_pGDUpgradePicker):
        state.timeScale = self.previousScale_pGDUpgradePicker
    self.opened_pGDUpgradePicker = false

func layout_2(width, height):
    var count = self.cards_pGDUpgradePicker.size_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var length = (((int(2 + (((int(4 * ((((int(count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if (((J.jlen(self.bounds_pGDUpgradePicker) == length) and (self.bounds_pGDUpgradePicker[0] == width)) and (self.bounds_pGDUpgradePicker[1] == height)):
        return
    self.bounds_pGDUpgradePicker = J.jnewarray(length, 0)
    self.bounds_pGDUpgradePicker[0] = width
    self.bounds_pGDUpgradePicker[1] = height
    var jcN118858 = J.jdiv(width, ((((int(3 * ((((int(count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    if jexc_pending[0] and JThrowable.pending != null: return
    var gap = Math.min_2(self.spacing_pGDUpgradePicker, jcN118858)
    if jexc_pending[0] and JThrowable.pending != null: return
    var cardWidth = J.jdiv(((((int(width - (((int(((((int(count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * gap) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), Math.max_2(1, count))
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = 0
        while ((i < count)):
            var start = (((int(2 + (((int(4 * i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            self.bounds_pGDUpgradePicker[start] = (((int(gap + (((int(i * ((((int(cardWidth + gap) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            self.bounds_pGDUpgradePicker[(((int(start + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = J.jdiv(height, 5)
            self.bounds_pGDUpgradePicker[(((int(start + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = cardWidth
            self.bounds_pGDUpgradePicker[(((int(start + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = J.jdiv((((int(height * 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 5)
            i = J.jint(i + 1)
    self.bounds_pGDUpgradePicker[(((int(length - 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = J.jdiv(width, 3)
    self.bounds_pGDUpgradePicker[(((int(length - 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = J.jdiv((((int(height * 5) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 6)
    self.bounds_pGDUpgradePicker[(((int(length - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = J.jdiv(width, 3)
    self.bounds_pGDUpgradePicker[(((int(length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = J.jdiv(height, 8)

func input_2(state, layer):
    var frame = state.frameIndex_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((((not self.opened_pGDUpgradePicker) or (self.lastFrame_pGDUpgradePicker == frame)) or self.cards_pGDUpgradePicker.isEmpty_0()) or (not layer.isVisible_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.lastFrame_pGDUpgradePicker = frame
    layout_2(layer.gdObject.width, layer.gdObject.height)
    if jexc_pending[0] and JThrowable.pending != null: return
    var hit = state.titleHit_2(layer, self.bounds_pGDUpgradePicker)
    if jexc_pending[0] and JThrowable.pending != null: return
    var count = self.cards_pGDUpgradePicker.size_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((self.escape_pGDUpgradePicker and state.justPressed_1("Escape"))) and not (jexc_pending[0] and JThrowable.pending != null):
        close_1(state)
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var selection = hit
    if (selection < 0):
        if true:
            var i = 0
            while ((i < Math.min_2(4, count))) and not (jexc_pending[0] and JThrowable.pending != null):
                if state.justPressed_1((J.jstrs("Num") + J.jstr(((((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))):
                    selection = i
                    break
                if jexc_pending[0] and JThrowable.pending != null: return
                i = J.jint(i + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((self.rerolls > 0) and (((hit == count) or (((selection < 0) and state.justPressed_1("r"))))))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.rerolls = J.jint(self.rerolls - 1)
        self.rerollFrame_pGDUpgradePicker = frame
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if (selection < 0):
        var jcN120619 = state.justPressed_1("Right")
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((jcN120619 or state.justPressed_1("d"))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN120821 = J.jrem(((((int(self.focused_pGDUpgradePicker + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), count)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.focused_pGDUpgradePicker = jcN120821
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        elif ((state.justPressed_1("Left") or state.justPressed_1("a"))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN120743 = J.jrem(((((int((((int(self.focused_pGDUpgradePicker + count) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), count)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.focused_pGDUpgradePicker = jcN120743
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN120870 = state.justPressed_1("Space")
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((jcN120870 or state.justPressed_1("Return"))) and not (jexc_pending[0] and JThrowable.pending != null):
            selection = self.focused_pGDUpgradePicker
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((selection >= 0) and (selection < count)):
        var jcN121032 = self.cards_pGDUpgradePicker.get_1(selection)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.picked_pGDUpgradePicker = jcN121032.id
        if jexc_pending[0] and JThrowable.pending != null: return
        self.pickedFrame_pGDUpgradePicker = frame
        close_1(state)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

static func description_5(graphics, text, center, y, width):
    jclinit_GDUpgradePicker()
    var font = graphics.getFont_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var start = 0
    if true:
        var row = 0
        while (((row < 3) and (start < J.s_length_0(text)))) and not (jexc_pending[0] and JThrowable.pending != null):
            var end = J.s_length_0(text)
            if jexc_pending[0] and JThrowable.pending != null: return
            while (((end > (((int(start + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) and (font.stringWidth_1(J.s_substring_2(text, start, end)) > width))) and not (jexc_pending[0] and JThrowable.pending != null):
                end = J.jint(end - 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((end < J.s_length_0(text))) and not (jexc_pending[0] and JThrowable.pending != null):
                var space = J.s_lastIndexOf_2(text, 32, end)
                if jexc_pending[0] and JThrowable.pending != null: return
                if (space > start):
                    end = space
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN121631 = J.s_substring_2(text, start, end)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN121698 = font.getHeight_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            GDSettingsDialog.center_4(graphics, jcN121631, center, (((int(y + (((int(row * jcN121698) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            start = end
            while (((start < J.s_length_0(text)) and (J.s_charAt_1(text, start) == 32))) and not (jexc_pending[0] and JThrowable.pending != null):
                start = J.jint(start + 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            row = J.jint(row + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func paint_5(graphics, x, y, width, height):
    if (((not self.opened_pGDUpgradePicker) or (width <= 0)) or (height <= 0)):
        return
    layout_2(width, height)
    if jexc_pending[0] and JThrowable.pending != null: return
    var font = graphics.getFont_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var color = graphics.getColor_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    while true:
        if self.darken_pGDUpgradePicker:
            GDSettingsDialog.box_6(graphics, x, y, width, height, 0x141a30)
            if jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN122468 = JFont.getFont_3(JFont.jget_FACE_SYSTEM(), JFont.jget_STYLE_BOLD(), Math.max_2(12, J.jdiv(height, 16)))
        if jexc_pending[0] and JThrowable.pending != null: break
        graphics.setFont_1(jcN122468)
        if jexc_pending[0] and JThrowable.pending != null: break
        GDSettingsDialog.center_4(graphics, self.title, (((int(x + J.jdiv(width, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + J.jdiv(height, 15)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: break
        var regular = JFont.getFont_3(JFont.jget_FACE_SYSTEM(), JFont.jget_STYLE_PLAIN(), Math.max_2(10, J.jdiv(height, 30)))
        if jexc_pending[0] and JThrowable.pending != null: break
        graphics.setFont_1(regular)
        if jexc_pending[0] and JThrowable.pending != null: break
        GDSettingsDialog.center_4(graphics, self.subtitle, (((int(x + J.jdiv(width, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + J.jdiv(height, 7)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: break
        if true:
            var i = 0
            while ((i < self.cards_pGDUpgradePicker.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                var card = self.cards_pGDUpgradePicker.get_1(i)
                if jexc_pending[0] and JThrowable.pending != null: break
                var offset = (((int(2 + (((int(4 * i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                var left = (((int(x + self.bounds_pGDUpgradePicker[offset]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                var top = (((int(y + self.bounds_pGDUpgradePicker[(((int(offset + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                var w = self.bounds_pGDUpgradePicker[(((int(offset + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
                var h = self.bounds_pGDUpgradePicker[(((int(offset + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
                var center = (((int(left + J.jdiv(w, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                GDSettingsDialog.box_6(graphics, left, top, w, h, (0xffffff if (i == self.focused_pGDUpgradePicker) else card.color_0()))
                if jexc_pending[0] and JThrowable.pending != null: break
                GDSettingsDialog.box_6(graphics, (((int(left + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(w - 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(h - 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (0x394575 if (i == self.focused_pGDUpgradePicker) else 0x283253))
                if jexc_pending[0] and JThrowable.pending != null: break
                var jrN123683 = card.rarity
                var jcN123747 = card.color_0()
                if jexc_pending[0] and JThrowable.pending != null: break
                GDSettingsDialog.text_5(graphics, (J.jstrs((J.jstr(((((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + J.jstrs("  "))) + J.jstrs(jrN123683)), (((int(left + 14) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top + J.jdiv(h, 10)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), jcN123747)
                if jexc_pending[0] and JThrowable.pending != null: break
                GDSettingsDialog.center_4(graphics, card.badge, center, (((int(top + J.jdiv(h, 4)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: break
                var jcN123871 = JFont.getFont_3(JFont.jget_FACE_SYSTEM(), JFont.jget_STYLE_BOLD(), Math.max_2(11, Math.min_2(J.jdiv(w, 10), J.jdiv(h, 13))))
                if jexc_pending[0] and JThrowable.pending != null: break
                graphics.setFont_1(jcN123871)
                if jexc_pending[0] and JThrowable.pending != null: break
                GDSettingsDialog.center_4(graphics, card.title, center, (((int(top + J.jdiv((((int(h * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 5)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: break
                graphics.setFont_1(regular)
                if jexc_pending[0] and JThrowable.pending != null: break
                GDUpgradePicker.description_5(graphics, card.description, center, (((int(top + J.jdiv((((int(h * 11) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 20)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(w - 26) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: break
                GDSettingsDialog.center_4(graphics, card.stat, center, (((int(top + J.jdiv((((int(h * 7) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 8)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: break
                i = J.jint(i + 1)
        if jexc_pending[0] and JThrowable.pending != null: break
        var button = (((int(J.jlen(self.bounds_pGDUpgradePicker) - 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        GDSettingsDialog.box_6(graphics, (((int(x + self.bounds_pGDUpgradePicker[button]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + self.bounds_pGDUpgradePicker[(((int(button + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.bounds_pGDUpgradePicker[(((int(button + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)], self.bounds_pGDUpgradePicker[(((int(button + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)], (0x395d90 if (self.rerolls > 0) else 0x3e4353))
        if jexc_pending[0] and JThrowable.pending != null: break
        GDSettingsDialog.center_4(graphics, (J.jstrs((J.jstrs((J.jstrs(self.rerollText) + J.jstrs(" ("))) + J.jstr(self.rerolls))) + J.jstrs(")")), (((int(x + J.jdiv(width, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(y + self.bounds_pGDUpgradePicker[(((int(button + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv(self.bounds_pGDUpgradePicker[(((int(button + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)], 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if true:
        var jfxN122285 = JThrowable.take() if jexc_pending[0] else null
        graphics.setFont_1(font)
        if jexc_pending[0] and JThrowable.pending != null: return
        graphics.setColor_1(color)
        if jexc_pending[0] and JThrowable.pending != null: return
        if jfxN122285 != null: JThrowable.jraise(jfxN122285)
    if jexc_pending[0] and JThrowable.pending != null: return
class Card extends JObject:
    const jinterfaces_Card = " "
    const jclassname_Card = "org.allbinary.game.canvas.Card"
    var id = null
    var title = null
    var description = null
    var icon = null
    var rarity = null
    var badge = null
    var stat = null
    
    func jfields_Card():
        return self
    
    func jinit_Card_7(id, title, description, icon, rarity, badge, stat):
        super.jinit_JObject_0()
        self.jfields_Card()
        self.id = id
        self.title = title
        self.description = description
        self.icon = icon
        self.rarity = rarity
        self.badge = badge
        self.stat = stat
        return self
    
    func color_0():
        if J.s_equalsIgnoreCase_1("Legendary", self.rarity):
            return 0xffbd42
        if jexc_pending[0] and JThrowable.pending != null: return 0
        if J.s_equalsIgnoreCase_1("Epic", self.rarity):
            return 0xc48aff
        if jexc_pending[0] and JThrowable.pending != null: return 0
        if J.s_equalsIgnoreCase_1("Rare", self.rarity):
            return 0x61c9ff
        if jexc_pending[0] and JThrowable.pending != null: return 0
        return 0x7be3b2

