# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDRichText
extends JObject

const jinterfaces_GDRichText = " "
const jclassname_GDRichText = "org.allbinary.game.layer.GDRichText"
var markup = false
var family = "Arial"
var align = "left"
var size = 24
var fontScale = 1.0
var fontPixels = 24.0
var naturalWrap = 0.0
var wrap = 0
var color = 0xffffff
var outline = 0
var outlineWidth = 0
var shadow = false
var shadowColor = 0
var distance = 0
var direction = 0.0
var drawnLines = 0
var drawnStyles = 0
static var NONE = null
static func jget_NONE():
    jclinit_GDRichText()
    return NONE
static func jset_NONE(value):
    jclinit_GDRichText()
    NONE = value
    return value
static var renderer = null
static func jget_renderer():
    jclinit_GDRichText()
    return renderer
static func jset_renderer(value):
    jclinit_GDRichText()
    renderer = value
    return value

static var jclinitstate_GDRichText = false
static func jclinit_GDRichText():
    if jclinitstate_GDRichText:
        return
    jclinitstate_GDRichText = true
    NONE = GDRichText.new().jinit_GDRichText_0()
    renderer = Renderer_.new().jinit_Renderer__0()

func jfields_GDRichText():
    return self

func jinit_GDRichText_0():
    jclinit_GDRichText()
    super.jinit_JObject_0()
    self.jfields_GDRichText()
    return self

static func install_1(renderer):
    jclinit_GDRichText()
    GDRichText.renderer = renderer

func refreshDimensions_0():
    self.size = Math.max_2(1, J.jd2i(Math.round_1((self.fontPixels * self.fontScale))))
    if jexc_pending[0] and JThrowable.pending != null: return
    self.wrap = Math.max_2(0, J.jd2i(Math.round_1((self.naturalWrap * self.fontScale))))
    if jexc_pending[0] and JThrowable.pending != null: return

func configure_5(font, alignment, fontSize, color, width):
    self.markup = true
    self.family = font
    self.align = alignment
    self.size = fontSize
    self.fontPixels = float(fontSize)
    self.naturalWrap = float(width)
    self.color = color
    self.wrap = width

func configureOutlined_6(alignment, fontSize, color, width, strokeColor, strokeWidth):
    configure_5(self.family, alignment, fontSize, color, width)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.markup = false
    var jcN110686 = GDRichText.rgb_1(strokeColor)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.outline = jcN110686
    if jexc_pending[0] and JThrowable.pending != null: return
    self.outlineWidth = strokeWidth

static func rgb_1(value):
    jclinit_GDRichText()
    if J.s_startsWith_1(value, "#"):
        var jcN110950 = J.s_substring_1(value, 1)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        return Integer.parseInt_2(jcN110950, 16)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var first = J.s_indexOf_1(value, 59)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var last = J.s_lastIndexOf_1(value, 59)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    if ((first <= 0) or (first == last)):
        JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1(value))
        return 0
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN111205 = J.s_substring_2(value, 0, first)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN111188 = Integer.parseInt_1(jcN111205)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN111268 = J.s_substring_2(value, (((int(first + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), last)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN111251 = Integer.parseInt_1(jcN111268)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    var jcN111338 = J.s_substring_1(value, (((int(last + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return (((J.jint(jcN111188 << (16 & 31))) | (J.jint(jcN111251 << (8 & 31)))) | Integer.parseInt_1(jcN111338))

func paint_4(graphics, layer, x, y):
    return GDRichText.renderer.paint_5(self, graphics, layer, x, y)
class Renderer_ extends JObject:
    const jinterfaces_Renderer_ = " "
    const jclassname_Renderer_ = "org.allbinary.game.layer.Renderer"
    
    func jfields_Renderer_():
        return self
    
    func jinit_Renderer__0():
        super.jinit_JObject_0()
        self.jfields_Renderer_()
        return self
    
    func paint_5(style, graphics, layer, x, y):
        return false

