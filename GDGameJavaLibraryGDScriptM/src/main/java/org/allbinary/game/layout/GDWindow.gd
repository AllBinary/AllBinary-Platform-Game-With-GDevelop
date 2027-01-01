# Generated Code Do Not Modify
# package org.allbinary.game.layout
class_name GDWindow
extends JObject

const jinterfaces_GDWindow = " "
const jclassname_GDWindow = "org.allbinary.game.layout.GDWindow"
static var instance = null
static func jget_instance():
    jclinit_GDWindow()
    return instance
static func jset_instance(value):
    jclinit_GDWindow()
    instance = value
    return value

static var jclinitstate_GDWindow = false
static func jclinit_GDWindow():
    if jclinitstate_GDWindow:
        return
    jclinitstate_GDWindow = true
    instance = GDWindow.new().jinit_GDWindow_0()

func jfields_GDWindow():
    return self

func jinit_GDWindow_0():
    jclinit_GDWindow()
    super.jinit_JObject_0()
    self.jfields_GDWindow()
    return self

static func getInstance_0():
    jclinit_GDWindow()
    return GDWindow.instance

static func install_1(window):
    jclinit_GDWindow()
    GDWindow.instance = window

func watchClose_0():
    pass

func close_0():
    pass

