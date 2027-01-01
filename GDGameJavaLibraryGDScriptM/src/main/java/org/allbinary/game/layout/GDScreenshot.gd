# Generated Code Do Not Modify
# package org.allbinary.game.layout
class_name GDScreenshot
extends JObject

const jinterfaces_GDScreenshot = " "
const jclassname_GDScreenshot = "org.allbinary.game.layout.GDScreenshot"
static var backend = null
static func jget_backend():
    jclinit_GDScreenshot()
    return backend
static func jset_backend(value):
    jclinit_GDScreenshot()
    backend = value
    return value

static var jclinitstate_GDScreenshot = false
static func jclinit_GDScreenshot():
    if jclinitstate_GDScreenshot:
        return
    jclinitstate_GDScreenshot = true
    backend = GDScreenshot.new().jinit_GDScreenshot_0()

func jfields_GDScreenshot():
    return self

func jinit_GDScreenshot_0():
    jclinit_GDScreenshot()
    super.jinit_JObject_0()
    self.jfields_GDScreenshot()
    return self

static func install_1(service):
    jclinit_GDScreenshot()
    GDScreenshot.backend = service

static func getInstance_0():
    jclinit_GDScreenshot()
    return GDScreenshot.backend

func desktopPath_0():
    var jcN69224 = System.getProperty_1("user.home")
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN69211 = File.new().jinit_File_2(jcN69224, "Desktop")
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return jcN69211.getPath_0()

func save_1(filename):
    JThrowable.jraise(UnsupportedOperationException.new().jinit_UnsupportedOperationException_1("No screenshot backend installed"))
    return

