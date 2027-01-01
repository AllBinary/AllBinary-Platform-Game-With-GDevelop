# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDProjectEditor
extends JObject

const jinterfaces_GDProjectEditor = " "
const jclassname_GDProjectEditor = "org.allbinary.game.canvas.GDProjectEditor"
static var service = null
static func jget_service():
    jclinit_GDProjectEditor()
    return service
static func jset_service(value):
    jclinit_GDProjectEditor()
    service = value
    return value

static var jclinitstate_GDProjectEditor = false
static func jclinit_GDProjectEditor():
    if jclinitstate_GDProjectEditor:
        return
    jclinitstate_GDProjectEditor = true
    service = GDProjectEditor.new().jinit_GDProjectEditor_0()

func jfields_GDProjectEditor():
    return self

func jinit_GDProjectEditor_0():
    jclinit_GDProjectEditor()
    super.jinit_JObject_0()
    self.jfields_GDProjectEditor()
    return self

static func install_1(service):
    jclinit_GDProjectEditor()
    GDProjectEditor.service = service

static func getInstance_0():
    jclinit_GDProjectEditor()
    return GDProjectEditor.service

func run_2(command, argument):
    return ""

func text_3(part, row, key):
    return ""

func number_3(part, row, key):
    return 0

func mayClose_0():
    return true

func paintPart_6(graphics, part, x, y, width, height):
    pass

