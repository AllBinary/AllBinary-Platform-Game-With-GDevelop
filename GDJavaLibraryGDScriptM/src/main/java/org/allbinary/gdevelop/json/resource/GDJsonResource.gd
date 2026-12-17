# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.resource
class_name GDJsonResource
extends GDResource

const jinterfaces_GDJsonResource = " "
const jclassname_GDJsonResource = "org.allbinary.gdevelop.json.resource.GDJsonResource"
var disablePreload = false

func jfields_GDJsonResource():
    return self

func jinit_GDJsonResource_2(kind, jsonObject):
    super.jinit_GDResource_2(kind, jsonObject)
    self.jfields_GDJsonResource()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.disablePreload = jsonObject.getBoolean_1(gdProjectStrings.DISABLE_PRELOAD)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

