# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
class_name GDCamera
extends JObject

const jinterfaces_GDCamera = " "
const jclassname_GDCamera = "org.allbinary.gdevelop.json.GDCamera"
var defaultSize = false
var defaultViewport = false
var x1 = 0.0
var y1 = 0.0
var x2 = 0.0
var y2 = 0.0
var width = 0.0
var height = 0.0

func jfields_GDCamera():
    return self

func jinit_GDCamera_1(jsonObject):
    super.jinit_JObject_0()
    self.jfields_GDCamera()
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.defaultSize = jsonObject.getBoolean_1(gdProjectStrings.DEFAULT_SIZE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.defaultViewport = jsonObject.getBoolean_1(gdProjectStrings.DEFAULT_VIEWPORT)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.width = jsonObject.getDouble_1(gdProjectStrings.WIDTH)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.height = jsonObject.getDouble_1(gdProjectStrings.HEIGHT)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.x1 = jsonObject.getDouble_1(gdProjectStrings.VIEWPORT_LEFT)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.y1 = jsonObject.getDouble_1(gdProjectStrings.VIEWPORT_TOP)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.x2 = jsonObject.getDouble_1(gdProjectStrings.VIEWPORT_RIGHT)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.y2 = jsonObject.getDouble_1(gdProjectStrings.VIEWPORT_BOTTOM)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

