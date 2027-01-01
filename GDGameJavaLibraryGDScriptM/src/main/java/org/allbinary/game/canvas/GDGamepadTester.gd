# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDGamepadTester
extends JObject

const jinterfaces_GDGamepadTester = " "
const jclassname_GDGamepadTester = "org.allbinary.game.canvas.GDGamepadTester"
var state_pGDGamepadTester = null
var controls_pGDGamepadTester = null
var sceneWidth_pGDGamepadTester = 0
var sceneHeight_pGDGamepadTester = 0
var width_pGDGamepadTester = 0
var height_pGDGamepadTester = 0
var player = 0
static var NONE = null
static func jget_NONE():
    jclinit_GDGamepadTester()
    return NONE
static func jset_NONE(value):
    jclinit_GDGamepadTester()
    NONE = value
    return value
static var CELL = 100
static func jget_CELL():
    jclinit_GDGamepadTester()
    return CELL
static func jset_CELL(value):
    jclinit_GDGamepadTester()
    CELL = value
    return value
static var MARKER = 16
static func jget_MARKER():
    jclinit_GDGamepadTester()
    return MARKER
static func jset_MARKER(value):
    jclinit_GDGamepadTester()
    MARKER = value
    return value
static var TRAVEL = 34
static func jget_TRAVEL():
    jclinit_GDGamepadTester()
    return TRAVEL
static func jset_TRAVEL(value):
    jclinit_GDGamepadTester()
    TRAVEL = value
    return value
static var WHITE = 0xffffff
static func jget_WHITE():
    jclinit_GDGamepadTester()
    return WHITE
static func jset_WHITE(value):
    jclinit_GDGamepadTester()
    WHITE = value
    return value

static var jclinitstate_GDGamepadTester = false
static func jclinit_GDGamepadTester():
    if jclinitstate_GDGamepadTester:
        return
    jclinitstate_GDGamepadTester = true
    NONE = J.jnewarray(0, null)

func jfields_GDGamepadTester():
    self.controls_pGDGamepadTester = ArrayList.new().jinit_ArrayList_0()
    return self

func jinit_GDGamepadTester_7(state, player, specs, width, height, sceneWidth, sceneHeight):
    jclinit_GDGamepadTester()
    super.jinit_JObject_0()
    self.jfields_GDGamepadTester()
    self.state_pGDGamepadTester = state
    self.player = player
    self.width_pGDGamepadTester = width
    self.height_pGDGamepadTester = height
    self.sceneWidth_pGDGamepadTester = sceneWidth
    self.sceneHeight_pGDGamepadTester = sceneHeight
    for spec in J.jiterable(specs):
        if (((J.jlen(spec) == 5) and (not J.s_isEmpty_0(spec[2])))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN120198 = Control_.new().jinit_Control__2(state, spec)
            if jexc_pending[0] and JThrowable.pending != null: return self
            self.controls_pGDGamepadTester.add_1(jcN120198)
            if jexc_pending[0] and JThrowable.pending != null: return self
        elif jexc_pending[0] and JThrowable.pending != null: return self
        if jexc_pending[0] and JThrowable.pending != null: return self
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

func connected_0():
    var jcN120482 = self.state_pGDGamepadTester.gamepadType_1(self.player)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (not J.s_isEmpty_0(jcN120482))

func direction_0():
    if self.state_pGDGamepadTester.buttonHeld_2(self.player, "Right"):
        return "Right"
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if self.state_pGDGamepadTester.buttonHeld_2(self.player, "Left"):
        return "Left"
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if self.state_pGDGamepadTester.buttonHeld_2(self.player, "Down"):
        return "Down"
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if self.state_pGDGamepadTester.buttonHeld_2(self.player, "Up"):
        return "Up"
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return "Default"

func offset_2(right, vertical):
    var jcN120832 = self.state_pGDGamepadTester.axisValue_3(self.player, ("Right" if right else "Left"), ("Vertical" if vertical else "Horizontal"))
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return Math.round_f(J.jtofloat(J.jtofloat(GDGamepadTester.TRAVEL) * jcN120832))

func draw_7(graphics, control, left, top, scale, alpha, direction):
    var jcN120978 = J.s_equals_1("Dpad", control.name)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((jcN120978 and (not J.s_equals_1(direction, control.frame)))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var down = self.state_pGDGamepadTester.buttonHeld_2(self.player, control.button)
    if jexc_pending[0] and JThrowable.pending != null: return
    var x = control.x
    var y = control.y
    var w = GDGamepadTester.CELL
    var h = GDGamepadTester.CELL
    if J.s_equals_1("Cursor", control.frame):
        var right = J.s_equals_1("RightStick", control.name)
        if jexc_pending[0] and JThrowable.pending != null: return
        w = GDGamepadTester.MARKER
        h = GDGamepadTester.MARKER
        x = (((int(x + (((int(J.jdiv(((((int(GDGamepadTester.CELL - w) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2) + offset_2(right, false)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
        y = (((int(y + (((int(J.jdiv(((((int(GDGamepadTester.CELL - h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2) + offset_2(right, true)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif J.s_equals_1("Bar", control.frame):
        if (not down):
            return
        x = (((int(x + 14) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        y = (((int(y + 90) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        w = 72
        h = 6
    if jexc_pending[0] and JThrowable.pending != null: return
    var screenX = (((int(left + J.jd2i(Math.round_1((float(x) * scale)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var screenY = (((int(top + J.jd2i(Math.round_1((float(y) * scale)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var screenW = J.jd2i(Math.round_1((float(w) * scale)))
    if jexc_pending[0] and JThrowable.pending != null: return
    var screenH = J.jd2i(Math.round_1((float(h) * scale)))
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((down and (not J.s_equals_1("Bar", control.frame)))) and not (jexc_pending[0] and JThrowable.pending != null):
        graphics.setColor_1(J.jint(0xfff7bd53))
        if jexc_pending[0] and JThrowable.pending != null: return
        graphics.fillRect_4(screenX, screenY, screenW, screenH)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((((alpha == 255) and (screenW == control.image.getSource_0().getWidth_0())) and (screenH == control.image.getSource_0().getHeight_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN122547 = control.image.getSource_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        graphics.drawImage_4(jcN122547, screenX, screenY, (Graphics.jget_LEFT() | Graphics.jget_TOP()))
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    else:
        control.image.draw_7(graphics, screenX, screenY, 0, screenW, screenH, (J.jint(alpha << (24 & 31)) | GDGamepadTester.WHITE))
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func paint_4(graphics, layer, x, y):
    var alpha = J.jd2i(layer.gdObject.opacity)
    if (alpha <= 0):
        return
    var availableWidth = graphics.getClipWidth_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var availableHeight = graphics.getClipHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var scale = (Math.min_2(1.0, Math.min_2((float(float(availableWidth)) / float(self.sceneWidth_pGDGamepadTester)), (float(float(availableHeight)) / float(self.sceneHeight_pGDGamepadTester)))) if ((((self.sceneWidth_pGDGamepadTester > 0) and (self.sceneHeight_pGDGamepadTester > 0)) and (availableWidth > 0)) and (availableHeight > 0)) else float(1))
    if jexc_pending[0] and JThrowable.pending != null: return
    var left = J.jd2i(Math.round_1((float(x) * scale)))
    if jexc_pending[0] and JThrowable.pending != null: return
    var top = J.jd2i(Math.round_1((float(y) * scale)))
    if jexc_pending[0] and JThrowable.pending != null: return
    var oldColor = graphics.getColor_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var oldFont = graphics.getFont_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    while true:
        var online = connected_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        graphics.setColor_1((J.jint(0xff404040) if online else J.jint(0xff292929)))
        if jexc_pending[0] and JThrowable.pending != null: break
        graphics.fillRect_4(left, top, J.jd2i(Math.round_1((float(self.width_pGDGamepadTester) * scale))), J.jd2i(Math.round_1((float(self.height_pGDGamepadTester) * scale))))
        if jexc_pending[0] and JThrowable.pending != null: break
        var direction = direction_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        for control in J.jiterable(self.controls_pGDGamepadTester):
            draw_7(graphics, control, left, top, scale, alpha, direction)
            if jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        var center = (((int(left + J.jd2i(Math.round_1((65.0 * scale)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: break
        graphics.setColor_1((J.jint(0xffe4e4e4) if online else J.jint(0xff989898)))
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN124107 = JFont.getFont_3(JFont.jget_FACE_SYSTEM(), JFont.jget_STYLE_BOLD(), Math.max_2(12, J.jd2i(((46.0 * scale)))))
        if jexc_pending[0] and JThrowable.pending != null: break
        graphics.setFont_1(jcN124107)
        if jexc_pending[0] and JThrowable.pending != null: break
        graphics.drawString_4((J.jstrs("P") + J.jstr(self.player)), center, (((int(top + J.jd2i(((53.0 * scale)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (Graphics.jget_HCENTER() | Graphics.jget_TOP()))
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN124363 = JFont.getFont_3(JFont.jget_FACE_SYSTEM(), JFont.jget_STYLE_PLAIN(), Math.max_2(9, J.jd2i(((16.0 * scale)))))
        if jexc_pending[0] and JThrowable.pending != null: break
        graphics.setFont_1(jcN124363)
        if jexc_pending[0] and JThrowable.pending != null: break
        graphics.drawString_4(("Connected" if online else "Disconnected"), center, (((int(top + J.jd2i(((123.0 * scale)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (Graphics.jget_HCENTER() | Graphics.jget_TOP()))
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if true:
        var jfxN123483 = JThrowable.take() if jexc_pending[0] else null
        graphics.setFont_1(oldFont)
        if jexc_pending[0] and JThrowable.pending != null: return
        graphics.setColor_1(oldColor)
        if jexc_pending[0] and JThrowable.pending != null: return
        if jfxN123483 != null: JThrowable.jraise(jfxN123483)
    if jexc_pending[0] and JThrowable.pending != null: return
class Control_ extends JObject:
    const jinterfaces_Control_ = " "
    const jclassname_Control_ = "org.allbinary.game.canvas.Control"
    var name = null
    var frame = null
    var button = null
    var x = 0
    var y = 0
    var image = null
    
    func jfields_Control_():
        return self
    
    func jinit_Control__2(state, spec):
        super.jinit_JObject_0()
        self.jfields_Control_()
        self.name = spec[0]
        self.frame = spec[1]
        var jcN119398 = state.worldImage_1(spec[2])
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.image = jcN119398[0]
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN119457 = Double.parseDouble_1(spec[3])
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.x = J.jd2i(jcN119457)
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN119520 = Double.parseDouble_1(spec[4])
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.y = J.jd2i(jcN119520)
        if jexc_pending[0] and JThrowable.pending != null: return self
        if J.s_endsWith_1(self.name, "_Button"):
            var jcN119802 = J.s_length_0(self.name)
            if jexc_pending[0] and JThrowable.pending != null: return self
            var jcN119774 = J.s_substring_2(self.name, 0, (((int(jcN119802 - 7) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: return self
            self.button = jcN119774
            if jexc_pending[0] and JThrowable.pending != null: return self
        elif J.s_equals_1("LeftTrigger", self.name):
            self.button = "LT"
        elif J.s_equals_1("RightTrigger", self.name):
            self.button = "RT"
        else:
            self.button = self.name
        if jexc_pending[0] and JThrowable.pending != null: return self
        return self

