# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDDialogueBox
extends JObject

const jinterfaces_GDDialogueBox = " "
const jclassname_GDDialogueBox = "org.allbinary.game.canvas.GDDialogueBox"
var lines_pGDDialogueBox = null
var ids_pGDDialogueBox = null
var labels_pGDDialogueBox = null
var starts_pGDDialogueBox = null
var ends_pGDDialogueBox = null
var initialSpeed_pGDDialogueBox = 0.0
var openOnAdd_pGDDialogueBox = false
var anywhere_pGDDialogueBox = false
var initialPause_pGDDialogueBox = false
var escape_pGDDialogueBox = false
var initialPortrait_pGDDialogueBox = false
var closeAtEnd_pGDDialogueBox = false
var controls_pGDDialogueBox = false
var widthMode_pGDDialogueBox = null
var spacing_pGDDialogueBox = 0
var style_pGDDialogueBox = null
var bounds_pGDDialogueBox = null
var current_pGDDialogueBox = 0
var focused_pGDDialogueBox = 0
var speed_pGDDialogueBox = 0.0
var revealed_pGDDialogueBox = 0.0
var priorScale_pGDDialogueBox = 1.0
var open_pGDDialogueBox = false
var pause_pGDDialogueBox = false
var portrait_pGDDialogueBox = false
var pendingClose_pGDDialogueBox = false
var layoutDirty_pGDDialogueBox = false
var picked_pGDDialogueBox = ""
var inputFrame_pGDDialogueBox = J.jint(-1)
var openedFrame_pGDDialogueBox = J.jint(-1)
var pickedFrame_pGDDialogueBox = J.jint(-1)
var advancedFrame_pGDDialogueBox = J.jint(-1)
var typedFrame_pGDDialogueBox = J.jint(-1)
var finishedFrame_pGDDialogueBox = J.jint(-1)
static var EMPTY = null
static func jget_EMPTY():
    jclinit_GDDialogueBox()
    return EMPTY
static func jset_EMPTY(value):
    jclinit_GDDialogueBox()
    EMPTY = value
    return value
static var WIDTH = 0
static func jget_WIDTH():
    jclinit_GDDialogueBox()
    return WIDTH
static func jset_WIDTH(value):
    jclinit_GDDialogueBox()
    WIDTH = value
    return value
static var HEIGHT = 1
static func jget_HEIGHT():
    jclinit_GDDialogueBox()
    return HEIGHT
static func jset_HEIGHT(value):
    jclinit_GDDialogueBox()
    HEIGHT = value
    return value
static var BODY_LEFT = 2
static func jget_BODY_LEFT():
    jclinit_GDDialogueBox()
    return BODY_LEFT
static func jset_BODY_LEFT(value):
    jclinit_GDDialogueBox()
    BODY_LEFT = value
    return value
static var BODY_TOP = 3
static func jget_BODY_TOP():
    jclinit_GDDialogueBox()
    return BODY_TOP
static func jset_BODY_TOP(value):
    jclinit_GDDialogueBox()
    BODY_TOP = value
    return value
static var BODY_WIDTH = 4
static func jget_BODY_WIDTH():
    jclinit_GDDialogueBox()
    return BODY_WIDTH
static func jset_BODY_WIDTH(value):
    jclinit_GDDialogueBox()
    BODY_WIDTH = value
    return value
static var FULL_LEFT = 5
static func jget_FULL_LEFT():
    jclinit_GDDialogueBox()
    return FULL_LEFT
static func jset_FULL_LEFT(value):
    jclinit_GDDialogueBox()
    FULL_LEFT = value
    return value
static var BUTTON_WIDTH = 6
static func jget_BUTTON_WIDTH():
    jclinit_GDDialogueBox()
    return BUTTON_WIDTH
static func jset_BUTTON_WIDTH(value):
    jclinit_GDDialogueBox()
    BUTTON_WIDTH = value
    return value
static var BUTTON_HEIGHT = 7
static func jget_BUTTON_HEIGHT():
    jclinit_GDDialogueBox()
    return BUTTON_HEIGHT
static func jset_BUTTON_HEIGHT(value):
    jclinit_GDDialogueBox()
    BUTTON_HEIGHT = value
    return value
static var SIDE_MARGIN = 8
static func jget_SIDE_MARGIN():
    jclinit_GDDialogueBox()
    return SIDE_MARGIN
static func jset_SIDE_MARGIN(value):
    jclinit_GDDialogueBox()
    SIDE_MARGIN = value
    return value
static var MINIMUM_WIDTH = 9
static func jget_MINIMUM_WIDTH():
    jclinit_GDDialogueBox()
    return MINIMUM_WIDTH
static func jset_MINIMUM_WIDTH(value):
    jclinit_GDDialogueBox()
    MINIMUM_WIDTH = value
    return value
static var GAP = 10
static func jget_GAP():
    jclinit_GDDialogueBox()
    return GAP
static func jset_GAP(value):
    jclinit_GDDialogueBox()
    GAP = value
    return value

static var jclinitstate_GDDialogueBox = false
static func jclinit_GDDialogueBox():
    if jclinitstate_GDDialogueBox:
        return
    jclinitstate_GDDialogueBox = true
    EMPTY = GDDialogueBox.new().jinit_GDDialogueBox_11(0.0, false, false, false, false, false, false, false, "", 0, J.jnewarray(0, 0))

func jfields_GDDialogueBox():
    self.lines_pGDDialogueBox = ArrayList.new().jinit_ArrayList_0()
    self.ids_pGDDialogueBox = ArrayList.new().jinit_ArrayList_0()
    self.labels_pGDDialogueBox = ArrayList.new().jinit_ArrayList_0()
    self.starts_pGDDialogueBox = ArrayList.new().jinit_ArrayList_0()
    self.ends_pGDDialogueBox = ArrayList.new().jinit_ArrayList_0()
    self.bounds_pGDDialogueBox = J.jnewarray(0, 0)
    return self

func jinit_GDDialogueBox_11(speed, openOnAdd, anywhere, pause, escape, portrait, closeAtEnd, controls, widthMode, spacing, style):
    jclinit_GDDialogueBox()
    super.jinit_JObject_0()
    self.jfields_GDDialogueBox()
    self.initialSpeed_pGDDialogueBox = speed
    self.openOnAdd_pGDDialogueBox = openOnAdd
    self.anywhere_pGDDialogueBox = anywhere
    self.initialPause_pGDDialogueBox = pause
    self.escape_pGDDialogueBox = escape
    self.initialPortrait_pGDDialogueBox = portrait
    self.closeAtEnd_pGDDialogueBox = closeAtEnd
    self.controls_pGDDialogueBox = controls
    self.widthMode_pGDDialogueBox = widthMode
    self.spacing_pGDDialogueBox = spacing
    self.style_pGDDialogueBox = style
    reset_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

func reset_0():
    clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.open_pGDDialogueBox = false
    self.pause_pGDDialogueBox = self.initialPause_pGDDialogueBox
    self.portrait_pGDDialogueBox = self.initialPortrait_pGDDialogueBox
    self.speed_pGDDialogueBox = self.initialSpeed_pGDDialogueBox
    self.inputFrame_pGDDialogueBox = J.jint(-1)
    self.openedFrame_pGDDialogueBox = J.jint(-1)
    self.pickedFrame_pGDDialogueBox = J.jint(-1)
    self.finishedFrame_pGDDialogueBox = J.jint(-1)
    self.advancedFrame_pGDDialogueBox = J.jint(-1)
    self.typedFrame_pGDDialogueBox = J.jint(-1)
    self.picked_pGDDialogueBox = ""

func clear_0():
    self.lines_pGDDialogueBox.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.ids_pGDDialogueBox.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.labels_pGDDialogueBox.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.current_pGDDialogueBox = 0
    self.focused_pGDDialogueBox = 0
    self.revealed_pGDDialogueBox = 0.0
    self.layoutDirty_pGDDialogueBox = true
    self.bounds_pGDDialogueBox = J.jnewarray(0, 0)

func setPause_2(state, pause):
    if (self.open_pGDDialogueBox and (self.pause_pGDDialogueBox != pause)):
        if pause:
            self.priorScale_pGDDialogueBox = state.timeScale
            state.timeScale = 0.0
        else:
            state.timeScale = self.priorScale_pGDDialogueBox
    self.pause_pGDDialogueBox = pause

func setPortrait_1(portrait):
    self.portrait_pGDDialogueBox = portrait
    self.layoutDirty_pGDDialogueBox = true

func setSpeed_1(speed):
    self.speed_pGDDialogueBox = speed
    if (speed <= 0.0):
        skip_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func open_1(state):
    if ((not self.open_pGDDialogueBox) and self.pause_pGDDialogueBox):
        self.priorScale_pGDDialogueBox = state.timeScale
        state.timeScale = 0.0
    self.open_pGDDialogueBox = true
    var jcN125012 = state.frameIndex_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.openedFrame_pGDDialogueBox = jcN125012
    if jexc_pending[0] and JThrowable.pending != null: return
    self.inputFrame_pGDDialogueBox = self.openedFrame_pGDDialogueBox
    self.pendingClose_pGDDialogueBox = false
    self.current_pGDDialogueBox = 0
    loadLine_0()
    if jexc_pending[0] and JThrowable.pending != null: return

func close_1(state):
    if (self.open_pGDDialogueBox and self.pause_pGDDialogueBox):
        state.timeScale = self.priorScale_pGDDialogueBox
    self.open_pGDDialogueBox = false
    self.pendingClose_pGDDialogueBox = false

func addLine_5(state, speaker, body, portrait, replace):
    if replace:
        clear_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN125393 = Line_.new().jinit_Line__3(speaker, body, portrait)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.lines_pGDDialogueBox.add_1(jcN125393)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.pendingClose_pGDDialogueBox = false
    if ((not self.open_pGDDialogueBox) and ((self.openOnAdd_pGDDialogueBox or replace))):
        open_1(state)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif ((self.lines_pGDDialogueBox.size_0() == 1)) and not (jexc_pending[0] and JThrowable.pending != null):
        loadLine_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func addChoice_2(id, label):
    self.ids_pGDDialogueBox.add_1(id)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.labels_pGDDialogueBox.add_1(label)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.layoutDirty_pGDDialogueBox = true

func loadLine_0():
    self.focused_pGDDialogueBox = 0
    self.revealed_pGDDialogueBox = 0.0
    self.layoutDirty_pGDDialogueBox = true
    if (self.speed_pGDDialogueBox <= 0.0):
        skip_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func skip_0():
    if ((self.current_pGDDialogueBox < self.lines_pGDDialogueBox.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN126115 = self.lines_pGDDialogueBox.get_1(self.current_pGDDialogueBox)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN126101 = J.d_length_0(jcN126115.body)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.revealed_pGDDialogueBox = float(jcN126101)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func typing_0():
    return ((self.open_pGDDialogueBox and (self.current_pGDDialogueBox < self.lines_pGDDialogueBox.size_0())) and (self.revealed_pGDDialogueBox < float(J.d_length_0(self.lines_pGDDialogueBox.get_1(self.current_pGDDialogueBox).body))))

func waiting_0():
    return (((self.open_pGDDialogueBox and (not typing_0())) and ((((int(self.current_pGDDialogueBox + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) == self.lines_pGDDialogueBox.size_0())) and (not self.ids_pGDDialogueBox.isEmpty_0()))

func isOpen_0():
    return self.open_pGDDialogueBox

func finished_1(frame):
    return (self.finishedFrame_pGDDialogueBox == frame)

func advanced_1(frame):
    return (self.advancedFrame_pGDDialogueBox == frame)

func typed_1(frame):
    return (self.typedFrame_pGDDialogueBox == frame)

func chose_1(frame):
    return (self.pickedFrame_pGDDialogueBox == frame)

func picked_1(frame):
    return (self.picked_pGDDialogueBox if chose_1(frame) else "")

func focusedChoice_0():
    var jcN126861 = waiting_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return (self.ids_pGDDialogueBox.get_1(self.focused_pGDDialogueBox) if jcN126861 else "")

func speaker_0():
    var jcN126940 = self.lines_pGDDialogueBox.isEmpty_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return ("" if jcN126940 else self.lines_pGDDialogueBox.get_1(self.current_pGDDialogueBox).speaker)

func portrait_0():
    var jcN127035 = self.lines_pGDDialogueBox.isEmpty_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return ("" if jcN127035 else self.lines_pGDDialogueBox.get_1(self.current_pGDDialogueBox).portrait)

func lineIndex_0():
    return self.current_pGDDialogueBox

func lineCount_0():
    return self.lines_pGDDialogueBox.size_0()

func advance_1(state):
    if (((not self.open_pGDDialogueBox) or self.lines_pGDDialogueBox.isEmpty_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if typing_0():
        skip_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    elif waiting_0():
        var jcN127537 = self.ids_pGDDialogueBox.get_1(self.focused_pGDDialogueBox)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.picked_pGDDialogueBox = jcN127537
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN127590 = state.frameIndex_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.pickedFrame_pGDDialogueBox = jcN127590
        if jexc_pending[0] and JThrowable.pending != null: return
        clear_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.pendingClose_pGDDialogueBox = self.closeAtEnd_pGDDialogueBox
    elif (((((int(self.current_pGDDialogueBox + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < self.lines_pGDDialogueBox.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        self.current_pGDDialogueBox = J.jint(self.current_pGDDialogueBox + 1)
        var jcN127478 = state.frameIndex_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.advancedFrame_pGDDialogueBox = jcN127478
        if jexc_pending[0] and JThrowable.pending != null: return
        loadLine_0()
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    else:
        var jcN127352 = state.frameIndex_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.finishedFrame_pGDDialogueBox = jcN127352
        if jexc_pending[0] and JThrowable.pending != null: return
        clear_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        if self.closeAtEnd_pGDDialogueBox:
            close_1(state)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func input_2(state, layer):
    var frame = state.frameIndex_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not self.open_pGDDialogueBox) or (self.inputFrame_pGDDialogueBox == frame)):
        return
    self.inputFrame_pGDDialogueBox = frame
    if self.pendingClose_pGDDialogueBox:
        close_1(state)
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    if typing_0():
        var before = J.jd2i(self.revealed_pGDDialogueBox)
        var jcN128026 = self.lines_pGDDialogueBox.get_1(self.current_pGDDialogueBox)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN128012 = J.d_length_0(jcN128026.body)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.revealed_pGDDialogueBox = Math.min_2(jcN128012, (self.revealed_pGDDialogueBox + (self.speed_pGDDialogueBox * state.dialogueDelta)))
        if jexc_pending[0] and JThrowable.pending != null: return
        if (J.jd2i(self.revealed_pGDDialogueBox) > before):
            self.typedFrame_pGDDialogueBox = frame
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((((not self.controls_pGDDialogueBox) or (not layer.isVisible_0())) or (not state.layerVisible_1(layer.gdObject.gdLayerName))) or ((frame - self.openedFrame_pGDDialogueBox) < 2))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((self.escape_pGDDialogueBox and state.justPressed_1("Escape"))) and not (jexc_pending[0] and JThrowable.pending != null):
        close_1(state)
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if waiting_0():
        if ((J.jlen(self.bounds_pGDDialogueBox) != (((int(2 + (((int(4 * self.ids_pGDDialogueBox.size_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN128614 = layer.getYP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            choiceBounds_2(jcN128614, J.jnewarray(0, 0))
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        var hit = state.titleHit_2(layer, self.bounds_pGDDialogueBox)
        if jexc_pending[0] and JThrowable.pending != null: return
        if (hit >= 0):
            self.focused_pGDDialogueBox = hit
            advance_1(state)
            if jexc_pending[0] and JThrowable.pending != null: return
            return
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN128815 = state.justPressed_1("Up")
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((jcN128815 or state.justPressed_1("w"))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN129041 = self.ids_pGDDialogueBox.size_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN129067 = self.ids_pGDDialogueBox.size_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN129015 = J.jrem(((((int((((int(self.focused_pGDDialogueBox + jcN129041) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), jcN129067)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.focused_pGDDialogueBox = jcN129015
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        elif ((state.justPressed_1("Down") or state.justPressed_1("s"))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN128967 = self.ids_pGDDialogueBox.size_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN128939 = J.jrem(((((int(self.focused_pGDDialogueBox + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), jcN128967)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.focused_pGDDialogueBox = jcN128939
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    elif ((state.hasDialogueClick_0() if self.anywhere_pGDDialogueBox else state.clicked_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        advance_1(state)
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN129102 = state.justPressed_1("Space")
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((jcN129102 or state.justPressed_1("Return"))) and not (jexc_pending[0] and JThrowable.pending != null):
        advance_1(state)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func choiceBounds_2(originY, measured):
    var width = self.style_pGDDialogueBox[GDDialogueBox.WIDTH]
    var height = self.style_pGDDialogueBox[GDDialogueBox.HEIGHT]
    var margin = self.style_pGDDialogueBox[GDDialogueBox.SIDE_MARGIN]
    var h = self.style_pGDDialogueBox[GDDialogueBox.BUTTON_HEIGHT]
    var stack = (((int((((int(self.ids_pGDDialogueBox.size_0() * ((((int(h + self.spacing_pGDDialogueBox) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - self.spacing_pGDDialogueBox) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var gap = self.style_pGDDialogueBox[GDDialogueBox.GAP]
    var top = ((((int(J.jint(-stack) - gap) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if (originY >= (((int((((int(stack + gap) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) else (((int(height + gap) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    var shape = J.jnewarray((((int(2 + (((int(4 * self.ids_pGDDialogueBox.size_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if jexc_pending[0] and JThrowable.pending != null: return
    shape[0] = width
    shape[1] = height
    var widest = 0
    for label in J.jiterable(measured):
        widest = Math.max_2(widest, label)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = 0
        while ((i < self.ids_pGDDialogueBox.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var w = self.style_pGDDialogueBox[GDDialogueBox.BUTTON_WIDTH]
            if (((i < J.jlen(measured)) and J.s_startsWith_1(self.widthMode_pGDDialogueBox, "Fit to"))) and not (jexc_pending[0] and JThrowable.pending != null):
                var text = (measured[i] if J.s_equals_1(self.widthMode_pGDDialogueBox, "Fit to each label") else widest)
                if jexc_pending[0] and JThrowable.pending != null: return
                w = Math.min_2((((int(width - (((int(2 * margin) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), Math.max_2(self.style_pGDDialogueBox[GDDialogueBox.MINIMUM_WIDTH], (((int(text + h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            var start = (((int(2 + (((int(i * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            shape[start] = (((int((((int(width - margin) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - w) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            shape[(((int(start + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = (((int(top + (((int(i * ((((int(h + self.spacing_pGDDialogueBox) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            shape[(((int(start + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = w
            shape[(((int(start + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = h
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.bounds_pGDDialogueBox = shape

func layoutBodyText_3(text, font, width):
    self.starts_pGDDialogueBox.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.ends_pGDDialogueBox.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var first = 0
    while ((first < J.s_length_0(text))) and not (jexc_pending[0] and JThrowable.pending != null):
        var end = first
        var space = J.jint(-1)
        while (((end < J.s_length_0(text)) and (J.s_charAt_1(text, end) != 10))) and not (jexc_pending[0] and JThrowable.pending != null):
            if (((end > first) and (font.stringWidth_1(J.s_substring_2(text, first, (((int(end + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) > width))) and not (jexc_pending[0] and JThrowable.pending != null):
                break
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((J.s_charAt_1(text, end) == 32)) and not (jexc_pending[0] and JThrowable.pending != null):
                space = end
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            end = J.jint(end + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN131766 = J.s_length_0(text)
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((((end < jcN131766) and (J.s_charAt_1(text, end) != 10)) and (space > first))) and not (jexc_pending[0] and JThrowable.pending != null):
            end = space
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        self.starts_pGDDialogueBox.add_1(first)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.ends_pGDDialogueBox.add_1(end)
        if jexc_pending[0] and JThrowable.pending != null: return
        first = end
        while (((first < J.s_length_0(text)) and (J.s_charAt_1(text, first) == 32))) and not (jexc_pending[0] and JThrowable.pending != null):
            first = J.jint(first + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN132085 = J.s_length_0(text)
        if jexc_pending[0] and JThrowable.pending != null: return
        if (((first < jcN132085) and (J.s_charAt_1(text, first) == 10))) and not (jexc_pending[0] and JThrowable.pending != null):
            first = J.jint(first + 1)
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func paint_5(graphics, x, y, width, height):
    if (((((not self.open_pGDDialogueBox) or self.lines_pGDDialogueBox.isEmpty_0()) or (width <= 0)) or (height <= 0))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var line = self.lines_pGDDialogueBox.get_1(self.current_pGDDialogueBox)
    if jexc_pending[0] and JThrowable.pending != null: return
    var previous = graphics.getFont_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var color = graphics.getColor_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var sx = (float(float(width)) / float(self.style_pGDDialogueBox[GDDialogueBox.WIDTH]))
    if jexc_pending[0] and JThrowable.pending != null: return
    var sy = (float(float(height)) / float(self.style_pGDDialogueBox[GDDialogueBox.HEIGHT]))
    if jexc_pending[0] and JThrowable.pending != null: return
    var hasPortrait = ((self.portrait_pGDDialogueBox and (not J.d_isEmpty_0(line.portrait_pLine_))) and (self.style_pGDDialogueBox[GDDialogueBox.FULL_LEFT] < self.style_pGDDialogueBox[GDDialogueBox.BODY_LEFT]))
    if jexc_pending[0] and JThrowable.pending != null: return
    var left = (self.style_pGDDialogueBox[GDDialogueBox.BODY_LEFT] if hasPortrait else self.style_pGDDialogueBox[GDDialogueBox.FULL_LEFT])
    var textWidth = Math.max_2(1, J.jd2i(((float(((((int((((int(self.style_pGDDialogueBox[GDDialogueBox.BODY_WIDTH] + self.style_pGDDialogueBox[GDDialogueBox.BODY_LEFT]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * sx))))
    if jexc_pending[0] and JThrowable.pending != null: return
    var top = (((int(y + J.jd2i(((float(self.style_pGDDialogueBox[GDDialogueBox.BODY_TOP]) * sy)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var accent = (0x296451 if (self.style_pGDDialogueBox[GDDialogueBox.WIDTH] > 800) else 0x246181)
    while true:
        var normal = JFont.getFont_3(JFont.jget_FACE_SYSTEM(), JFont.jget_STYLE_PLAIN(), Math.max_2(10, J.jdiv(height, 11)))
        if jexc_pending[0] and JThrowable.pending != null: break
        var bold = JFont.getFont_3(JFont.jget_FACE_SYSTEM(), JFont.jget_STYLE_BOLD(), Math.max_2(10, J.jdiv(height, 11)))
        if jexc_pending[0] and JThrowable.pending != null: break
        if self.layoutDirty_pGDDialogueBox:
            layoutBodyText_3(line.body_pLine_, normal, textWidth)
            if jexc_pending[0] and JThrowable.pending != null: break
            var widths = J.jnewarray(self.labels_pGDDialogueBox.size_0(), 0)
            if jexc_pending[0] and JThrowable.pending != null: break
            if true:
                var i = 0
                while ((i < J.jlen(widths))):
                    var jcN133856 = self.labels_pGDDialogueBox.get_1(i)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var jcN133839 = bold.stringWidth_1(jcN133856)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var jcN133835 = (float(float(jcN133839)) / sx)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    widths[i] = J.jd2i(Math.ceil_1(jcN133835))
                    if jexc_pending[0] and JThrowable.pending != null: break
                    i = J.jint(i + 1)
            if jexc_pending[0] and JThrowable.pending != null: break
            var jcN134001 = (float(float(y)) / sy)
            if jexc_pending[0] and JThrowable.pending != null: break
            choiceBounds_2(J.jd2i((jcN134001)), widths)
            if jexc_pending[0] and JThrowable.pending != null: break
            self.layoutDirty_pGDDialogueBox = false
        if jexc_pending[0] and JThrowable.pending != null: break
        GDSettingsDialog.box_6(graphics, x, (((int(y + J.jdiv(height, 8)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), width, J.jdiv((((int(height * 7) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 8), accent)
        if jexc_pending[0] and JThrowable.pending != null: break
        GDSettingsDialog.box_6(graphics, (((int(x + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(y + J.jdiv(height, 8)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(width - 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(J.jdiv((((int(height * 7) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 8) - 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0x162338)
        if jexc_pending[0] and JThrowable.pending != null: break
        graphics.setFont_1(bold)
        if jexc_pending[0] and JThrowable.pending != null: break
        if ((not J.s_isEmpty_0(line.speaker_pLine_))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN134487 = bold.stringWidth_1(line.speaker_pLine_)
            if jexc_pending[0] and JThrowable.pending != null: break
            var plate = Math.min_2(J.jdiv((((int(width * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 5), Math.max_2(J.jdiv(width, 4), (((int(jcN134487 + 40) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
            if jexc_pending[0] and JThrowable.pending != null: break
            GDSettingsDialog.box_6(graphics, (((int(x + J.jdiv(width, 16)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y, plate, J.jdiv(height, 4), accent)
            if jexc_pending[0] and JThrowable.pending != null: break
            GDSettingsDialog.center_4(graphics, line.speaker_pLine_, (((int((((int(x + J.jdiv(width, 16)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv(plate, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + J.jdiv(height, 8)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: break
        elif jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        if hasPortrait:
            var inset = (((int(x + J.jd2i(((float(self.style_pGDDialogueBox[GDDialogueBox.FULL_LEFT]) * sx)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            var size = (((int(J.jd2i(((float(((((int(left - self.style_pGDDialogueBox[GDDialogueBox.FULL_LEFT]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * sx))) - 14) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            GDSettingsDialog.box_6(graphics, inset, top, size, size, accent)
            if jexc_pending[0] and JThrowable.pending != null: break
            GDSettingsDialog.center_4(graphics, line.portrait_pLine_, (((int(inset + J.jdiv(size, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top + J.jdiv(size, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        graphics.setFont_1(normal)
        if jexc_pending[0] and JThrowable.pending != null: break
        if true:
            var i = 0
            var jfor2 = true
            while true:
                if jfor2:
                    jfor2 = false
                else:
                    i = J.jint(i + 1)
                if not (((i < self.starts_pGDDialogueBox.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
                var start = self.starts_pGDDialogueBox.get_1(i)
                if jexc_pending[0] and JThrowable.pending != null: break
                var jcN135319 = self.ends_pGDDialogueBox.get_1(i)
                if jexc_pending[0] and JThrowable.pending != null: break
                var end = Math.min_2(jcN135319, J.jd2i(self.revealed_pGDDialogueBox))
                if jexc_pending[0] and JThrowable.pending != null: break
                if (end <= start):
                    continue
                var jrN135452 = line.body_pLine_
                var jcN135445 = J.d_substring_2(jrN135452, start, end)
                if jexc_pending[0] and JThrowable.pending != null: break
                var jcN135562 = normal.getHeight_0()
                if jexc_pending[0] and JThrowable.pending != null: break
                var jcN135584 = normal.getHeight_0()
                if jexc_pending[0] and JThrowable.pending != null: break
                GDSettingsDialog.text_5(graphics, jcN135445, (((int(x + J.jd2i(((float(left) * sx)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(top + (((int(i * jcN135562) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jdiv(jcN135584, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0xffffff)
                if jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        if waiting_0():
            graphics.setFont_1(bold)
            if jexc_pending[0] and JThrowable.pending != null: break
            if true:
                var i = 0
                while ((i < self.ids_pGDDialogueBox.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                    var start = (((int(2 + (((int(4 * i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    var bx = (((int(x + J.jd2i(((float(self.bounds_pGDDialogueBox[start]) * sx)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    var by = (((int(y + J.jd2i(((float(self.bounds_pGDDialogueBox[(((int(start + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) * sy)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    var w = J.jd2i(((float(self.bounds_pGDDialogueBox[(((int(start + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) * sx)))
                    var h = J.jd2i(((float(self.bounds_pGDDialogueBox[(((int(start + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) * sy)))
                    GDSettingsDialog.box_6(graphics, bx, by, w, h, (0x8c5b26 if (i == self.focused_pGDDialogueBox) else accent))
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var jcN136426 = self.labels_pGDDialogueBox.get_1(i)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    GDSettingsDialog.center_4(graphics, jcN136426, (((int(bx + J.jdiv(w, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(by + J.jdiv(h, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: break
                    i = J.jint(i + 1)
            if jexc_pending[0] and JThrowable.pending != null: break
        elif ((not typing_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            GDSettingsDialog.text_5(graphics, ">", (((int((((int(x + width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 46) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(y + height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 34) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0xffdc84)
            if jexc_pending[0] and JThrowable.pending != null: break
        elif jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if true:
        var jfxN133318 = JThrowable.take() if jexc_pending[0] else null
        graphics.setFont_1(previous)
        if jexc_pending[0] and JThrowable.pending != null: return
        graphics.setColor_1(color)
        if jexc_pending[0] and JThrowable.pending != null: return
        if jfxN133318 != null: JThrowable.jraise(jfxN133318)
    if jexc_pending[0] and JThrowable.pending != null: return
class Line_ extends JObject:
    const jinterfaces_Line_ = " "
    const jclassname_Line_ = "org.allbinary.game.canvas.Line"
    var speaker_pLine_ = null
    var body_pLine_ = null
    var portrait_pLine_ = null
    
    func jfields_Line_():
        return self
    
    func jinit_Line__3(speaker, body, portrait):
        super.jinit_JObject_0()
        self.jfields_Line_()
        self.speaker_pLine_ = speaker
        self.body_pLine_ = body
        self.portrait_pLine_ = portrait
        return self

