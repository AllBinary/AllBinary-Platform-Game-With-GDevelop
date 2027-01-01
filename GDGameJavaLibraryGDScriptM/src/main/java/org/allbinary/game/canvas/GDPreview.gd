# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDPreview
extends JObject

const jinterfaces_GDPreview = " "
const jclassname_GDPreview = "org.allbinary.game.canvas.GDPreview"
static var service = null
static func jget_service():
    jclinit_GDPreview()
    return service
static func jset_service(value):
    jclinit_GDPreview()
    service = value
    return value

static var jclinitstate_GDPreview = false
static func jclinit_GDPreview():
    if jclinitstate_GDPreview:
        return
    jclinitstate_GDPreview = true
    service = GDPreview.new().jinit_GDPreview_0()

func jfields_GDPreview():
    return self

func jinit_GDPreview_0():
    jclinit_GDPreview()
    super.jinit_JObject_0()
    self.jfields_GDPreview()
    return self

static func install_1(service):
    jclinit_GDPreview()
    GDPreview.service = service

static func getInstance_0():
    jclinit_GDPreview()
    return GDPreview.service

func load_1(path):
    pass

func show_0():
    pass

func show_2(path, text):
    pass

