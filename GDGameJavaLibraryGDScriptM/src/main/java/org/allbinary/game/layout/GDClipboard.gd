# Generated Code Do Not Modify
# package org.allbinary.game.layout
class_name GDClipboard
extends JObject

const jinterfaces_GDClipboard = " "
const jclassname_GDClipboard = "org.allbinary.game.layout.GDClipboard"
static var instance = null
static func jget_instance():
    jclinit_GDClipboard()
    return instance
static func jset_instance(value):
    jclinit_GDClipboard()
    instance = value
    return value

static var jclinitstate_GDClipboard = false
static func jclinit_GDClipboard():
    if jclinitstate_GDClipboard:
        return
    jclinitstate_GDClipboard = true
    instance = GDClipboard.new().jinit_GDClipboard_0()

func jfields_GDClipboard():
    return self

func jinit_GDClipboard_0():
    jclinit_GDClipboard()
    super.jinit_JObject_0()
    self.jfields_GDClipboard()
    return self

static func getInstance_0():
    jclinit_GDClipboard()
    return GDClipboard.instance

static func install_1(clipboard):
    jclinit_GDClipboard()
    GDClipboard.instance = clipboard

func watchPaste_0():
    pass

