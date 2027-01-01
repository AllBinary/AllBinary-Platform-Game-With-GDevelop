# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDTextInputFocus
extends JObject

const jinterfaces_GDTextInputFocus = " "
const jclassname_GDTextInputFocus = "org.allbinary.game.canvas.GDTextInputFocus"
static var KEY_NONE = 0
static func jget_KEY_NONE():
    jclinit_GDTextInputFocus()
    return KEY_NONE
static func jset_KEY_NONE(value):
    jclinit_GDTextInputFocus()
    KEY_NONE = value
    return value
static var KEY_BACKSPACE = 1
static func jget_KEY_BACKSPACE():
    jclinit_GDTextInputFocus()
    return KEY_BACKSPACE
static func jset_KEY_BACKSPACE(value):
    jclinit_GDTextInputFocus()
    KEY_BACKSPACE = value
    return value
static var KEY_DELETE = 2
static func jget_KEY_DELETE():
    jclinit_GDTextInputFocus()
    return KEY_DELETE
static func jset_KEY_DELETE(value):
    jclinit_GDTextInputFocus()
    KEY_DELETE = value
    return value
static var KEY_LEFT = 3
static func jget_KEY_LEFT():
    jclinit_GDTextInputFocus()
    return KEY_LEFT
static func jset_KEY_LEFT(value):
    jclinit_GDTextInputFocus()
    KEY_LEFT = value
    return value
static var KEY_RIGHT = 4
static func jget_KEY_RIGHT():
    jclinit_GDTextInputFocus()
    return KEY_RIGHT
static func jset_KEY_RIGHT(value):
    jclinit_GDTextInputFocus()
    KEY_RIGHT = value
    return value
static var KEY_HOME = 5
static func jget_KEY_HOME():
    jclinit_GDTextInputFocus()
    return KEY_HOME
static func jset_KEY_HOME(value):
    jclinit_GDTextInputFocus()
    KEY_HOME = value
    return value
static var KEY_END = 6
static func jget_KEY_END():
    jclinit_GDTextInputFocus()
    return KEY_END
static func jset_KEY_END(value):
    jclinit_GDTextInputFocus()
    KEY_END = value
    return value
static var KEY_ENTER = 7
static func jget_KEY_ENTER():
    jclinit_GDTextInputFocus()
    return KEY_ENTER
static func jset_KEY_ENTER(value):
    jclinit_GDTextInputFocus()
    KEY_ENTER = value
    return value
static var KEY_ESCAPE = 8
static func jget_KEY_ESCAPE():
    jclinit_GDTextInputFocus()
    return KEY_ESCAPE
static func jset_KEY_ESCAPE(value):
    jclinit_GDTextInputFocus()
    KEY_ESCAPE = value
    return value
static var service = null
static func jget_service():
    jclinit_GDTextInputFocus()
    return service
static func jset_service(value):
    jclinit_GDTextInputFocus()
    service = value
    return value

static var jclinitstate_GDTextInputFocus = false
static func jclinit_GDTextInputFocus():
    if jclinitstate_GDTextInputFocus:
        return
    jclinitstate_GDTextInputFocus = true
    service = GDTextInputFocus.new().jinit_GDTextInputFocus_0()

func jfields_GDTextInputFocus():
    return self

func jinit_GDTextInputFocus_0():
    jclinit_GDTextInputFocus()
    super.jinit_JObject_0()
    self.jfields_GDTextInputFocus()
    return self

static func install_1(service):
    jclinit_GDTextInputFocus()
    GDTextInputFocus.service = service

static func getInstance_0():
    jclinit_GDTextInputFocus()
    return GDTextInputFocus.service

func focus_1(layer):
    var jcN108405 = layer.getDimensionalBehavior_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN108398 = jcN108405.getAnimationBehavior_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN108398.setFocus_1(true)
    if jexc_pending[0] and JThrowable.pending != null: return

func click_2(layer, inside):
    var jcN108500 = layer.getDimensionalBehavior_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN108493 = jcN108500.getAnimationBehavior_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN108493.setFocus_1(inside)
    if jexc_pending[0] and JThrowable.pending != null: return

func submissions_1(layer):
    return 0

func press_2(layer, x):
    pass

func key_4(key, character, isShift, isControl):
    return false

func copy_1(isCut):
    return ""

func paste_1(text):
    return false

