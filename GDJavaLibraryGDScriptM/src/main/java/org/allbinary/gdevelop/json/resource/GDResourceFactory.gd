# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.resource
class_name GDResourceFactory
extends JObject

const jinterfaces_GDResourceFactory = " "
const jclassname_GDResourceFactory = "org.allbinary.gdevelop.json.resource.GDResourceFactory"
var logUtil = null
var KIND = "kind"
var IMAGE = "image"
var AUDIO = "audio"
var FONT = "font"
var VIDEO = "video"
var JSON_ = "json"
var BITMAP_FONT = "bitmapFont"
var TILE_MAP = "tilemap"
var TILE_SET = "tileset"
static var instance = null
static func jget_instance():
    jclinit_GDResourceFactory()
    return instance
static func jset_instance(value):
    jclinit_GDResourceFactory()
    instance = value
    return value

static var jclinitstate_GDResourceFactory = false
static func jclinit_GDResourceFactory():
    if jclinitstate_GDResourceFactory:
        return
    jclinitstate_GDResourceFactory = true
    instance = GDResourceFactory.new().jinit_GDResourceFactory_0()

func jfields_GDResourceFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_GDResourceFactory_0():
    jclinit_GDResourceFactory()
    super.jinit_JObject_0()
    self.jfields_GDResourceFactory()
    return self

static func getInstance_0():
    jclinit_GDResourceFactory()
    return GDResourceFactory.instance

func get_1(kind):
    if (J.s_compareTo_1(kind, self.IMAGE) == 0):
        return self.IMAGE
    elif (J.s_compareTo_1(kind, self.AUDIO) == 0):
        return self.AUDIO
    elif (J.s_compareTo_1(kind, self.FONT) == 0):
        return self.FONT
    elif (J.s_compareTo_1(kind, self.VIDEO) == 0):
        return self.VIDEO
    elif (J.s_compareTo_1(kind, self.JSON_) == 0):
        return self.JSON_
    elif (J.s_compareTo_1(kind, self.TILE_MAP) == 0):
        return self.TILE_MAP
    elif (J.s_compareTo_1(kind, self.TILE_SET) == 0):
        return self.TILE_SET
    elif (J.s_compareTo_1(kind, self.BITMAP_FONT) == 0):
        return self.BITMAP_FONT
    else:
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.logUtil.putF_3(kind, self, commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1(kind))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func create_1(jsonObject):
    var kind = get_1(jsonObject.getString_1(self.KIND))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if J.jsame(kind, self.IMAGE):
        return GDImageResource.new().jinit_GDImageResource_2(kind, jsonObject)
    elif J.jsame(kind, self.AUDIO):
        return GDAudioResource.new().jinit_GDAudioResource_2(kind, jsonObject)
    elif J.jsame(kind, self.FONT):
        return GDFontResource.new().jinit_GDFontResource_2(kind, jsonObject)
    elif J.jsame(kind, self.VIDEO):
        return GDVideoResource.new().jinit_GDVideoResource_2(kind, jsonObject)
    elif J.jsame(kind, self.JSON_):
        return GDJsonResource.new().jinit_GDJsonResource_2(kind, jsonObject)
    elif J.jsame(kind, self.TILE_MAP):
        return GDJsonResource.new().jinit_GDJsonResource_2(kind, jsonObject)
    elif J.jsame(kind, self.TILE_SET):
        return GDJsonResource.new().jinit_GDJsonResource_2(kind, jsonObject)
    elif J.jsame(kind, self.BITMAP_FONT):
        return GDBitmapFontResource.new().jinit_GDBitmapFontResource_2(kind, jsonObject)
    else:
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1(kind))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

