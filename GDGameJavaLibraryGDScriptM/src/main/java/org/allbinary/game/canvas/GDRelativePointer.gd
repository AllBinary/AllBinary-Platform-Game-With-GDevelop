# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDRelativePointer
extends JObject

const jinterfaces_GDRelativePointer = " "
const jclassname_GDRelativePointer = "org.allbinary.game.canvas.GDRelativePointer"
var active_pGDRelativePointer = false
var contact_pGDRelativePointer = false
var releaseWithContact_pGDRelativePointer = false
var contactId_pGDRelativePointer = 0
var x_pGDRelativePointer = 0
var y_pGDRelativePointer = 0
var sampled_pGDRelativePointer = false
var dx = 0.0
var dy = 0.0
var touchSpeed = 0.0
static var DEFAULT_TOUCH_SPEED = 2.0
static func jget_DEFAULT_TOUCH_SPEED():
    return DEFAULT_TOUCH_SPEED
static func jset_DEFAULT_TOUCH_SPEED(value):
    DEFAULT_TOUCH_SPEED = value
    return value

func jfields_GDRelativePointer():
    self.touchSpeed = GDRelativePointer.DEFAULT_TOUCH_SPEED
    return self

func jinit_GDRelativePointer_0():
    super.jinit_JObject_0()
    self.jfields_GDRelativePointer()
    return self

func active_0():
    return self.active_pGDRelativePointer

func request_2(mouseX, mouseY):
    if self.active_pGDRelativePointer:
        return
    self.active_pGDRelativePointer = true
    self.releaseWithContact_pGDRelativePointer = self.contact_pGDRelativePointer
    if (not self.contact_pGDRelativePointer):
        self.x_pGDRelativePointer = mouseX
        self.y_pGDRelativePointer = mouseY
    self.sampled_pGDRelativePointer = true
    self.dx = 0.0
    self.dy = 0.0

func exit_0():
    self.active_pGDRelativePointer = false
    self.releaseWithContact_pGDRelativePointer = false
    self.dx = 0.0
    self.dy = 0.0

func reset_0():
    exit_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.contact_pGDRelativePointer = false
    self.sampled_pGDRelativePointer = false
    self.touchSpeed = GDRelativePointer.DEFAULT_TOUCH_SPEED

func pressed_2(id, point):
    if (self.contact_pGDRelativePointer and (self.contactId_pGDRelativePointer != id)):
        return
    self.contact_pGDRelativePointer = true
    self.contactId_pGDRelativePointer = id
    var jcN67100 = point.getX_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.x_pGDRelativePointer = jcN67100
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN67136 = point.getY_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.y_pGDRelativePointer = jcN67136
    if jexc_pending[0] and JThrowable.pending != null: return
    self.sampled_pGDRelativePointer = true

func moved_3(id, point, ended):
    if ((not self.contact_pGDRelativePointer) or (id != self.contactId_pGDRelativePointer)):
        return
    if self.active_pGDRelativePointer:
        var jcN67350 = point.getX_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.dx = (self.dx + (float(((((int(jcN67350 - self.x_pGDRelativePointer) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * self.touchSpeed))
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN67422 = point.getY_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.dy = (self.dy + (float(((((int(jcN67422 - self.y_pGDRelativePointer) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * self.touchSpeed))
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN67486 = point.getX_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.x_pGDRelativePointer = jcN67486
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN67522 = point.getY_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.y_pGDRelativePointer = jcN67522
    if jexc_pending[0] and JThrowable.pending != null: return
    self.sampled_pGDRelativePointer = true
    if ended:
        self.contact_pGDRelativePointer = false
        if self.releaseWithContact_pGDRelativePointer:
            exit_0()
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func hover_2(mouseX, mouseY):
    if (((not self.active_pGDRelativePointer) or self.contact_pGDRelativePointer) or self.sampled_pGDRelativePointer):
        return
    self.dx = (self.dx + float((((int(mouseX - self.x_pGDRelativePointer) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    self.dy = (self.dy + float((((int(mouseY - self.y_pGDRelativePointer) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    self.x_pGDRelativePointer = mouseX
    self.y_pGDRelativePointer = mouseY
    self.sampled_pGDRelativePointer = true

func finishFrame_0():
    self.sampled_pGDRelativePointer = false
    self.dx = 0.0
    self.dy = 0.0

