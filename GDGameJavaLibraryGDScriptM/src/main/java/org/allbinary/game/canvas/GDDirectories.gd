# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDDirectories
extends JObject

const jinterfaces_GDDirectories = " "
const jclassname_GDDirectories = "org.allbinary.game.canvas.GDDirectories"
static var OK = "ok"
static func jget_OK():
    jclinit_GDDirectories()
    return OK
static func jset_OK(value):
    jclinit_GDDirectories()
    OK = value
    return value
static var ERROR = "error"
static func jget_ERROR():
    jclinit_GDDirectories()
    return ERROR
static func jset_ERROR(value):
    jclinit_GDDirectories()
    ERROR = value
    return value
static var service = null
static func jget_service():
    jclinit_GDDirectories()
    return service
static func jset_service(value):
    jclinit_GDDirectories()
    service = value
    return value

static var jclinitstate_GDDirectories = false
static func jclinit_GDDirectories():
    if jclinitstate_GDDirectories:
        return
    jclinitstate_GDDirectories = true
    service = GDDirectories.new().jinit_GDDirectories_0()

func jfields_GDDirectories():
    return self

func jinit_GDDirectories_0():
    jclinit_GDDirectories()
    super.jinit_JObject_0()
    self.jfields_GDDirectories()
    return self

static func install_1(service):
    jclinit_GDDirectories()
    GDDirectories.service = service

static func getInstance_0():
    jclinit_GDDirectories()
    return GDDirectories.service

func desktopPath_0():
    return FileSystem.DesktopPath_0()

func documentsPath_0():
    return ""

func makeDirectory_1(path):
    return false

