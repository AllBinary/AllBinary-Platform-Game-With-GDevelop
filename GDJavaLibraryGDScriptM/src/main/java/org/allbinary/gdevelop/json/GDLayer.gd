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
    if jexc_pending[0] and JThrowable.pending != null: return self
    var name = null
    if jsonObject.has_1(gdProjectStrings.NAME):
        name = jsonObject.getString_1(gdProjectStrings.NAME)
        if jexc_pending[0] and JThrowable.pending != null: return self
    else:
        var jcN85918 = hashCode_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        name = Integer.toHexString_1(jcN85918)
        if jexc_pending[0] and JThrowable.pending != null: return self
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.name = name
    var isVisible = false
    if jsonObject.has_1(gdProjectStrings.VISIBILITY):
        isVisible = jsonObject.getBoolean_1(gdProjectStrings.VISIBILITY)
        if jexc_pending[0] and JThrowable.pending != null: return self
    else:
        isVisible = false
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.isVisible = isVisible
    var isLightingLayer = false
    if jsonObject.has_1(gdProjectStrings.IS_LIGHTING_LAYER):
        isLightingLayer = jsonObject.getBoolean_1(gdProjectStrings.IS_LIGHTING_LAYER)
        if jexc_pending[0] and JThrowable.pending != null: return self
    else:
        isLightingLayer = false
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.isLightingLayer = isLightingLayer
    var followBaseLayerCamera = false
    if jsonObject.has_1(gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA):
        followBaseLayerCamera = jsonObject.getBoolean_1(gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA)
        if jexc_pending[0] and JThrowable.pending != null: return self
    else:
        followBaseLayerCamera = false
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.followBaseLayerCamera = followBaseLayerCamera
    var ambientLightBasicColor = null
    if jsonObject.has_1(gdProjectStrings.AMBIENT_LIGHT_COLOR_R):
        var jcN86701 = BasicColorFactory.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN86726 = BasicColorUtil.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jrN86760 = gdProjectStrings.AMBIENT_LIGHT_COLOR_R
        var jcN86743 = jsonObject.getInt_1(jrN86760)
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jrN86795 = gdProjectStrings.AMBIENT_LIGHT_COLOR_G
        var jcN86778 = jsonObject.getInt_1(jrN86795)
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN86813 = jsonObject.getInt_1(gdProjectStrings.AMBIENT_LIGHT_COLOR_B)
        if jexc_pending[0] and JThrowable.pending != null: return self
        ambientLightBasicColor = jcN86701.createInstanceARGB_5(jcN86726.ALPHA, jcN86743, jcN86778, jcN86813, self.name)
        if jexc_pending[0] and JThrowable.pending != null: return self
    else:
        ambientLightBasicColor = BasicColorFactory.getInstance_0().BLACK
        if jexc_pending[0] and JThrowable.pending != null: return self
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.ambientLightBasicColor = ambientLightBasicColor
    if jsonObject.has_1(gdProjectStrings.CAMERAS):
        var camerasJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.CAMERAS)
        if jexc_pending[0] and JThrowable.pending != null: return self
        var size = camerasJSONArray.length_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        var nextJSONObject = null
        if true:
            var index = 0
            while ((index < size)):
                nextJSONObject = camerasJSONArray.getJSONObject_1(index)
                if jexc_pending[0] and JThrowable.pending != null: return self
                var jcN87147 = GDLayer.new().jinit_GDLayer_1(nextJSONObject)
                if jexc_pending[0] and JThrowable.pending != null: return self
                self.cameraList.add_1(jcN87147)
                if jexc_pending[0] and JThrowable.pending != null: return self
                index = J.jint(index + 1)
        if jexc_pending[0] and JThrowable.pending != null: return self
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

