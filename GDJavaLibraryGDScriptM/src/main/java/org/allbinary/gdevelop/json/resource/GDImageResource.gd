# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.resource
class_name GDImageResource
extends GDResource

const jinterfaces_GDImageResource = " "
const jclassname_GDImageResource = "org.allbinary.gdevelop.json.resource.GDImageResource"
var smooth = false

func jfields_GDImageResource():
    return self

func jinit_GDImageResource_2(kind, jsonObject):
    super.jinit_GDResource_2(kind, jsonObject)
    self.jfields_GDImageResource()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.smooth = jsonObject.getBoolean_1(gdProjectStrings.SMOOTHED)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

