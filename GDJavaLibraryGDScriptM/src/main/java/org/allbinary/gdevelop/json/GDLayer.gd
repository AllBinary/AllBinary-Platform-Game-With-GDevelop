# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
class_name GDLayer
extends JObject

const jinterfaces_GDLayer = " "
const jclassname_GDLayer = "org.allbinary.gdevelop.json.GDLayer"
var name = null
var isVisible = false
var isLightingLayer = false
var followBaseLayerCamera = false
var ambientLightBasicColor = null
var cameraList = null
var effectsList = null

func jfields_GDLayer():
    self.cameraList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.effectsList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_GDLayer_1(jsonObject):
    super.jinit_JObject_0()
    self.jfields_GDLayer()
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var name = null
    if jsonObject.has_1(gdProjectStrings.NAME):
        name = jsonObject.getString_1(gdProjectStrings.NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        name = Integer.toHexString_1(hashCode_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.name = name
    var isVisible = false
    if jsonObject.has_1(gdProjectStrings.VISIBILITY):
        isVisible = jsonObject.getBoolean_1(gdProjectStrings.VISIBILITY)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        isVisible = false
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.isVisible = isVisible
    var isLightingLayer = false
    if jsonObject.has_1(gdProjectStrings.VISIBILITY):
        isLightingLayer = jsonObject.getBoolean_1(gdProjectStrings.IS_LIGHTING_LAYER)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        isLightingLayer = false
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.isLightingLayer = isLightingLayer
    var followBaseLayerCamera = false
    if jsonObject.has_1(gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA):
        followBaseLayerCamera = jsonObject.getBoolean_1(gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        followBaseLayerCamera = false
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.followBaseLayerCamera = followBaseLayerCamera
    var ambientLightBasicColor = null
    if jsonObject.has_1(gdProjectStrings.AMBIENT_LIGHT_COLOR_R):
        ambientLightBasicColor = BasicColorFactory.getInstance_0().createInstanceARGB_5(BasicColorUtil.getInstance_0().ALPHA, jsonObject.getInt_1(gdProjectStrings.AMBIENT_LIGHT_COLOR_R), jsonObject.getInt_1(gdProjectStrings.AMBIENT_LIGHT_COLOR_G), jsonObject.getInt_1(gdProjectStrings.AMBIENT_LIGHT_COLOR_B), self.name)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        ambientLightBasicColor = BasicColorFactory.getInstance_0().BLACK
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.ambientLightBasicColor = ambientLightBasicColor
    if jsonObject.has_1(gdProjectStrings.CAMERAS):
        var camerasJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.CAMERAS)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var size = camerasJSONArray.length_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var nextJSONObject = null
        if true:
            var index = 0
            while (index < size):
                nextJSONObject = camerasJSONArray.getJSONObject_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return self
                self.cameraList.add_1(GDLayer.new().jinit_GDLayer_1(nextJSONObject))
                if JThrowable.any_pending and JThrowable.pending != null: return self
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

