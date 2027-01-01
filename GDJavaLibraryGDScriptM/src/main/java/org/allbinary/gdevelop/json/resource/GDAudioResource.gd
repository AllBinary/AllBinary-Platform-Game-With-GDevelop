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
    if jexc_pending[0] and JThrowable.pending != null: return self
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN84947 = jsonObject.has_1(gdProjectStrings.PRELOAD_AS_SOUND)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.preloadAsSound = (jcN84947 and jsonObject.getBoolean_1(gdProjectStrings.PRELOAD_AS_SOUND))
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN85042 = jsonObject.has_1(gdProjectStrings.PRELOAD_AS_MUSIC)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.preloadAsMusic = (jcN85042 and jsonObject.getBoolean_1(gdProjectStrings.PRELOAD_AS_MUSIC))
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

