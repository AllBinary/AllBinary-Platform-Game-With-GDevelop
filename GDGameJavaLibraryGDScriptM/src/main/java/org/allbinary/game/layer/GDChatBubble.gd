# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDChatBubble
extends JObject

const jinterfaces_GDChatBubble = " "
const jclassname_GDChatBubble = "org.allbinary.game.layer.GDChatBubble"
var background_pGDChatBubble = 0
var tag_pGDChatBubble = 0
var message_pGDChatBubble = ""
var title_pGDChatBubble = ""
var lines_pGDChatBubble = null
var x_pGDChatBubble = 0
var y_pGDChatBubble = 0
var width_pGDChatBubble = 0
var height_pGDChatBubble = 0
var style_pGDChatBubble = null
var nameStyle_pGDChatBubble = null
var nameLayers_pGDChatBubble = null
var pixels_pGDChatBubble = null
var heading_pGDChatBubble = null
static var NONE = null
static func jget_NONE():
    jclinit_GDChatBubble()
    return NONE
static func jset_NONE(value):
    jclinit_GDChatBubble()
    NONE = value
    return value

static var jclinitstate_GDChatBubble = false
static func jclinit_GDChatBubble():
    if jclinitstate_GDChatBubble:
        return
    jclinitstate_GDChatBubble = true
    NONE = GDChatBubble.new().jinit_GDChatBubble_2("255;255;255", "")

func jfields_GDChatBubble():
    self.lines_pGDChatBubble = J.jnewarray(0, null)
    self.style_pGDChatBubble = GDRichText.new().jinit_GDRichText_0()
    self.nameStyle_pGDChatBubble = GDRichText.new().jinit_GDRichText_0()
    self.nameLayers_pGDChatBubble = J.jnewarray(0, null)
    self.pixels_pGDChatBubble = J.jnewarray(0, 0)
    self.heading_pGDChatBubble = J.jnewarray(0, 0)
    return self

func jinit_GDChatBubble_2(background, tag):
    jclinit_GDChatBubble()
    super.jinit_JObject_0()
    self.jfields_GDChatBubble()
    var jcN110578 = GDRichText.rgb_1(background)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.background_pGDChatBubble = jcN110578
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN110628 = J.s_isEmpty_0(tag)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.tag_pGDChatBubble = (self.background_pGDChatBubble if jcN110628 else GDRichText.rgb_1(tag))
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

func update_4(x, y, message, title):
    self.x_pGDChatBubble = x
    self.y_pGDChatBubble = y
    self.title_pGDChatBubble = title
    if ((not J.s_equals_1(self.message_pGDChatBubble, message))) and not (jexc_pending[0] and JThrowable.pending != null):
        self.message_pGDChatBubble = message
        var jcN110931 = message.split_2("\n", J.jint(-1))
        if jexc_pending[0] and JThrowable.pending != null: return
        self.lines_pGDChatBubble = jcN110931
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func nameLayer_1(layer):
    if ((J.jlen(self.nameLayers_pGDChatBubble) == 0) or not J.jsame(self.nameLayers_pGDChatBubble[0], layer)):
        self.nameLayers_pGDChatBubble = [layer]

func paint_2(graphics, layer):
    self.style_pGDChatBubble.size = (16 if (J.jlen(self.lines_pGDChatBubble) > 4) else 20)
    self.style_pGDChatBubble.color = 0
    var w = Math.max_2(100, (layer.gdObject.width + 48))
    if jexc_pending[0] and JThrowable.pending != null: return
    var h = Math.max_2(60, (layer.gdObject.height + 36))
    if jexc_pending[0] and JThrowable.pending != null: return
    var px = (((int(self.x_pGDChatBubble - 32) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var py = (((int((((int(self.y_pGDChatBubble - 24) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if ((w != self.width_pGDChatBubble) or (h != self.height_pGDChatBubble)):
        self.width_pGDChatBubble = w
        self.height_pGDChatBubble = h
        self.pixels_pGDChatBubble = J.jnewarray((((int(w * ((((int(h + 24) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        if true:
            var row = 0
            while ((row < (((int(h + 24) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
                var radius = Math.max_2(0, (((int(10 - Math.min_2(row, (((int((((int(h - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - row) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return
                var inset = ((((int(10 - J.jd2i(Math.sqrt_1((((int(100 - (((int(radius * radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if (row < h) else 0)
                if jexc_pending[0] and JThrowable.pending != null: return
                var start = (inset if (row < h) else 32)
                var end = ((((int(w - inset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if (row < h) else (((int((((int((((int(32 + h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 24) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - row) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if true:
                    var col = start
                    while ((col < end)):
                        self.pixels_pGDChatBubble[(((int((((int(row * w) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + col) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = (J.jint(0xff000000) | self.background_pGDChatBubble)
                        col = J.jint(col + 1)
                row = J.jint(row + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    graphics.drawRGB_8(self.pixels_pGDChatBubble, 0, w, px, py, w, (((int(h + 24) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), true)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not J.s_isEmpty_0(self.title_pGDChatBubble))) and not (jexc_pending[0] and JThrowable.pending != null):
        var labelWidth = (((int(15 + (((int(J.s_length_0(self.title_pGDChatBubble) * 10) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
        if (J.jlen(self.heading_pGDChatBubble) != (((int(labelWidth * 24) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
            self.heading_pGDChatBubble = J.jnewarray((((int(labelWidth * 24) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
            if true:
                var i = 0
                while ((i < J.jlen(self.heading_pGDChatBubble))):
                    self.heading_pGDChatBubble[i] = (J.jint(0xff000000) | self.tag_pGDChatBubble)
                    i = J.jint(i + 1)
        graphics.drawRGB_8(self.heading_pGDChatBubble, 0, labelWidth, (((int(px - 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(py - 15) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), labelWidth, 24, true)
        if jexc_pending[0] and JThrowable.pending != null: return
        if (J.jlen(self.nameLayers_pGDChatBubble) != 0):
            self.nameStyle_pGDChatBubble.size = 15
            self.nameStyle_pGDChatBubble.color = 0xffffff
            self.nameStyle_pGDChatBubble.paint_4(graphics, self.nameLayers_pGDChatBubble[0], (((int(px + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(py - 12) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not self.style_pGDChatBubble.paint_4(graphics, layer, (((int(px + 24) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(py + 18) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and not (jexc_pending[0] and JThrowable.pending != null):
        fallback_1(graphics)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func fallback_1(graphics):
    var font = graphics.getFont_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var row = font.getHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var longest = font.stringWidth_1(self.title_pGDChatBubble)
    if jexc_pending[0] and JThrowable.pending != null: return
    for line in J.jiterable(self.lines_pGDChatBubble):
        var jcN113854 = font.stringWidth_1(line)
        if jexc_pending[0] and JThrowable.pending != null: return
        longest = Math.max_2(longest, jcN113854)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var left = (((int(self.x_pGDChatBubble - 32) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var top = (((int((((int(self.y_pGDChatBubble - 24) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - self.height_pGDChatBubble) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var previous = graphics.getColor_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    graphics.setColor_1(self.background_pGDChatBubble)
    if jexc_pending[0] and JThrowable.pending != null: return
    graphics.fillRoundRect_6(left, top, (((int(longest + 48) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(row * J.jlen(self.lines_pGDChatBubble)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 36) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 20, 20)
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var index = 0
        while ((index < 25)):
            graphics.drawLine_4(self.x_pGDChatBubble, (((int(self.y_pGDChatBubble - index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(self.x_pGDChatBubble + index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(self.y_pGDChatBubble - index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    graphics.setColor_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var index = 0
        while ((index < J.jlen(self.lines_pGDChatBubble))):
            graphics.drawString_4(self.lines_pGDChatBubble[index], (((int(left + 24) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(top + 18) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + (((int(index * row) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (Graphics.jget_LEFT() | Graphics.jget_TOP()))
            if jexc_pending[0] and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not J.s_isEmpty_0(self.title_pGDChatBubble))) and not (jexc_pending[0] and JThrowable.pending != null):
        graphics.setColor_1(self.tag_pGDChatBubble)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN114798 = font.stringWidth_1(self.title_pGDChatBubble)
        if jexc_pending[0] and JThrowable.pending != null: return
        graphics.fillRoundRect_6((((int(left - 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top - J.jdiv(row, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN114798 + 16) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(row + 6) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 10, 10)
        if jexc_pending[0] and JThrowable.pending != null: return
        graphics.setColor_1(0xffffff)
        if jexc_pending[0] and JThrowable.pending != null: return
        graphics.drawString_4(self.title_pGDChatBubble, (((int(left + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(top - J.jdiv(row, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (Graphics.jget_LEFT() | Graphics.jget_TOP()))
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    graphics.setColor_1(previous)
    if jexc_pending[0] and JThrowable.pending != null: return

