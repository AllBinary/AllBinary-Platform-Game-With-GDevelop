# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
class_name GDObject
extends JObject

const jinterfaces_GDObject = " "
const jclassname_GDObject = "org.allbinary.gdevelop.json.GDObject"
var jsonObject = null
var type = null
var name = null
var tags = null
var variableList = null
var effectsList = null
var behaviorContentList = null

func jfields_GDObject():
    self.variableList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.effectsList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.behaviorContentList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_GDObject_2(type, jsonObject):
    super.jinit_JObject_0()
    self.jfields_GDObject()
    self.jsonObject = jsonObject
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.type = type
    var jcN88888 = jsonObject.getString_1(gdProjectStrings.NAME)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.name = jcN88888
    if jexc_pending[0] and JThrowable.pending != null: return self
    if jsonObject.has_1(gdProjectStrings.TAGS):
        var jcN89037 = jsonObject.getString_1(gdProjectStrings.TAGS)
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.tags = jcN89037
        if jexc_pending[0] and JThrowable.pending != null: return self
    else:
        var jcN88993 = StringUtil.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.tags = jcN88993.EMPTY_STRING
        if jexc_pending[0] and JThrowable.pending != null: return self
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN89098 = jsonObject.has_1(gdProjectStrings.VARIABLES)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var variableJSONArray = (jsonObject.getJSONArray_1(gdProjectStrings.VARIABLES) if jcN89098 else JSONArray.new().jinit_JSONArray_0())
    if jexc_pending[0] and JThrowable.pending != null: return self
    var size = variableJSONArray.length_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    if true:
        var index = 0
        while ((index < size)):
            var jcN89280 = variableJSONArray.getJSONObject_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return self
            var jcN89267 = GDVariable.new().jinit_GDVariable_1(jcN89280)
            if jexc_pending[0] and JThrowable.pending != null: return self
            self.variableList.add_1(jcN89267)
            if jexc_pending[0] and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return self
    if jsonObject.has_1(gdProjectStrings.EFFECTS):
        var effectsJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.EFFECTS)
        if jexc_pending[0] and JThrowable.pending != null: return self
        size = effectsJSONArray.length_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        if true:
            var index = 0
            while ((index < size)):
                var jcN89567 = effectsJSONArray.getJSONObject_1(index)
                if jexc_pending[0] and JThrowable.pending != null: return self
                var jcN89554 = GDEffect.new().jinit_GDEffect_1(jcN89567)
                if jexc_pending[0] and JThrowable.pending != null: return self
                self.effectsList.add_1(jcN89554)
                if jexc_pending[0] and JThrowable.pending != null: return self
                index = J.jint(index + 1)
        if jexc_pending[0] and JThrowable.pending != null: return self
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN89689 = jsonObject.has_1(gdProjectStrings.BEHAVIORS)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var behaviorsJSONArray = (jsonObject.getJSONArray_1(gdProjectStrings.BEHAVIORS) if jcN89689 else JSONArray.new().jinit_JSONArray_0())
    if jexc_pending[0] and JThrowable.pending != null: return self
    size = behaviorsJSONArray.length_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    if true:
        var index = 0
        while ((index < size)):
            var jcN89865 = behaviorsJSONArray.getJSONObject_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return self
            var jcN89852 = GDBehavior.new().jinit_GDBehavior_1(jcN89865)
            if jexc_pending[0] and JThrowable.pending != null: return self
            self.behaviorContentList.add_1(jcN89852)
            if jexc_pending[0] and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

