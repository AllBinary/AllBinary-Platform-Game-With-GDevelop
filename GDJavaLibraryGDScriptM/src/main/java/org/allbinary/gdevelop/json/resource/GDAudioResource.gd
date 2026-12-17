# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.resource
class_name GDAudioResource
extends GDResource

const jinterfaces_GDAudioResource = " "
const jclassname_GDAudioResource = "org.allbinary.gdevelop.json.resource.GDAudioResource"
var preloadAsSound = false
var preloadAsMusic = false

func jfields_GDAudioResource():
    return self

func jinit_GDAudioResource_2(kind, jsonObject):
    super.jinit_GDResource_2(kind, jsonObject)
    self.jfields_GDAudioResource()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.preloadAsSound = jsonObject.getBoolean_1(gdProjectStrings.PRELOAD_AS_SOUND)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.preloadAsMusic = jsonObject.getBoolean_1(gdProjectStrings.PRELOAD_AS_MUSIC)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

