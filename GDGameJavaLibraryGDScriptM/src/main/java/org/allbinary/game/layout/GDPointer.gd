# Generated Code Do Not Modify
# package org.allbinary.game.layout
class_name GDPointer
extends JObject

const jinterfaces_GDPointer = " "
const jclassname_GDPointer = "org.allbinary.game.layout.GDPointer"
var visible_pGDPointer = true
var latestButton_pGDPointer = 1
var rightPresses_pGDPointer = 0
static var instance = null
static func jget_instance():
    jclinit_GDPointer()
    return instance
static func jset_instance(value):
    jclinit_GDPointer()
    instance = value
    return value

static var jclinitstate_GDPointer = false
static func jclinit_GDPointer():
    if jclinitstate_GDPointer:
        return
    jclinitstate_GDPointer = true
    instance = GDPointer.new().jinit_GDPointer_0()

func jfields_GDPointer():
    return self

func jinit_GDPointer_0():
    jclinit_GDPointer()
    super.jinit_JObject_0()
    self.jfields_GDPointer()
    return self

func watchButtons_0():
    pass

func recordButton_1(button):
    if (button == 3):
        self.rightPresses_pGDPointer = (((int(self.rightPresses_pGDPointer + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    self.latestButton_pGDPointer = button

func rightPresses_0():
    return self.rightPresses_pGDPointer

func latestButton_0():
    return self.latestButton_pGDPointer

static func getInstance_0():
    jclinit_GDPointer()
    return GDPointer.instance

static func install_1(pointer):
    jclinit_GDPointer()
    GDPointer.instance = pointer

func setVisible_1(show):
    if (self.visible_pGDPointer != show):
        self.visible_pGDPointer = show
        updateCursor_1(show)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func updateCursor_1(show):
    pass

