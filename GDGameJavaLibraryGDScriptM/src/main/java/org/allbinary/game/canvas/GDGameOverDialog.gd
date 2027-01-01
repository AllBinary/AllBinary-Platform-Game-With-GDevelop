# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDGameOverDialog
extends JObject

const jinterfaces_GDGameOverDialog = " "
const jclassname_GDGameOverDialog = "org.allbinary.game.canvas.GDGameOverDialog"
var header_pGDGameOverDialog = null
var highScore_pGDGameOverDialog = null
var retry_pGDGameOverDialog = null
var maximum_pGDGameOverDialog = 0
var bounds_pGDGameOverDialog = null
var ready_pGDGameOverDialog = false
var scoreLabel_pGDGameOverDialog = ""
var challenge_pGDGameOverDialog = ""
static var EMPTY = null
static func jget_EMPTY():
    jclinit_GDGameOverDialog()
    return EMPTY
static func jset_EMPTY(value):
    jclinit_GDGameOverDialog()
    EMPTY = value
    return value

static var jclinitstate_GDGameOverDialog = false
static func jclinit_GDGameOverDialog():
    if jclinitstate_GDGameOverDialog:
        return
    jclinitstate_GDGameOverDialog = true
    EMPTY = GDGameOverDialog.new().jinit_GDGameOverDialog_5("", "", "", 0, J.jnewarray(0, 0))

func jfields_GDGameOverDialog():
    return self

func jinit_GDGameOverDialog_5(header, highScore, retry, maximum, bounds):
    jclinit_GDGameOverDialog()
    super.jinit_JObject_0()
    self.jfields_GDGameOverDialog()
    self.header_pGDGameOverDialog = header
    self.highScore_pGDGameOverDialog = highScore
    self.retry_pGDGameOverDialog = retry
    self.maximum_pGDGameOverDialog = maximum
    self.bounds_pGDGameOverDialog = bounds
    return self

func reset_0():
    self.ready_pGDGameOverDialog = false

func setScore_1(score):
    self.scoreLabel_pGDGameOverDialog = (J.jstrs((J.jstrs("You got ") + J.jstr(score))) + J.jstrs(" points!"))
    self.challenge_pGDGameOverDialog = ((J.jstrs((J.jstrs("Can you get ") + J.jstr(self.maximum_pGDGameOverDialog))) + J.jstrs(" points?")) if (score < self.maximum_pGDGameOverDialog) else self.highScore_pGDGameOverDialog)
    self.ready_pGDGameOverDialog = true

func retryClicked_2(state, layer):
    return ((self.ready_pGDGameOverDialog and layer.isVisible_0()) and (state.titleHit_2(layer, self.bounds_pGDGameOverDialog) == 0))

func paint_5(graphics, x, y, width, height):
    if (((((not self.ready_pGDGameOverDialog) or (width <= 0)) or (height <= 0)) or (self.bounds_pGDGameOverDialog[0] <= 0)) or (self.bounds_pGDGameOverDialog[1] <= 0)):
        return
    var font = graphics.getFont_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var color = graphics.getColor_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    while true:
        var center = (((int(x + J.jdiv(width, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        GDSettingsDialog.box_6(graphics, x, y, width, height, 0x20213b)
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN116350 = JFont.getFont_3(JFont.jget_FACE_SYSTEM(), JFont.jget_STYLE_BOLD(), Math.max_2(12, J.jdiv(height, 11)))
        if jexc_pending[0] and JThrowable.pending != null: break
        graphics.setFont_1(jcN116350)
        if jexc_pending[0] and JThrowable.pending != null: break
        GDSettingsDialog.center_4(graphics, self.header_pGDGameOverDialog, center, (((int(y + J.jdiv(height, 4)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN116544 = JFont.getFont_3(JFont.jget_FACE_SYSTEM(), JFont.jget_STYLE_PLAIN(), Math.max_2(10, J.jdiv(height, 16)))
        if jexc_pending[0] and JThrowable.pending != null: break
        graphics.setFont_1(jcN116544)
        if jexc_pending[0] and JThrowable.pending != null: break
        GDSettingsDialog.center_4(graphics, self.scoreLabel_pGDGameOverDialog, center, (((int(y + J.jdiv((((int(height * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 5)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: break
        GDSettingsDialog.center_4(graphics, self.challenge_pGDGameOverDialog, center, (((int(y + J.jdiv((((int(height * 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 5)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: break
        var left = (((int(x + J.jdiv((((int(self.bounds_pGDGameOverDialog[2] * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.bounds_pGDGameOverDialog[0])) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: break
        var top = (((int(y + J.jdiv((((int(self.bounds_pGDGameOverDialog[3] * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.bounds_pGDGameOverDialog[1])) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: break
        var w = J.jdiv((((int(self.bounds_pGDGameOverDialog[4] * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.bounds_pGDGameOverDialog[0])
        if jexc_pending[0] and JThrowable.pending != null: break
        var h = J.jdiv((((int(self.bounds_pGDGameOverDialog[5] * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.bounds_pGDGameOverDialog[1])
        if jexc_pending[0] and JThrowable.pending != null: break
        GDSettingsDialog.box_6(graphics, left, top, w, h, 0x783ac2)
        if jexc_pending[0] and JThrowable.pending != null: break
        GDSettingsDialog.center_4(graphics, self.retry_pGDGameOverDialog, (((int(left + J.jdiv(w, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top + J.jdiv(h, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if true:
        var jfxN116129 = JThrowable.take() if jexc_pending[0] else null
        graphics.setFont_1(font)
        if jexc_pending[0] and JThrowable.pending != null: return
        graphics.setColor_1(color)
        if jexc_pending[0] and JThrowable.pending != null: return
        if jfxN116129 != null: JThrowable.jraise(jfxN116129)
    if jexc_pending[0] and JThrowable.pending != null: return

