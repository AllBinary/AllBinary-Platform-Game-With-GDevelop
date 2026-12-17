# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
class_name GDInitialInstance
extends JObject

const jinterfaces_GDInitialInstance = " "
const jclassname_GDInitialInstance = "org.allbinary.gdevelop.json.GDInitialInstance"
var numberPropertiesMap = null
var stringPropertiesMap = null
var name = null
var x = 0.0
var y = 0.0
var angle = 0.0
var zOrder = 0
var layer = null
var personalizedSize = false
var width = 0.0
var height = 0.0
var initialVariableList = null
var persistentUuid = null

func jfields_GDInitialInstance():
    self.numberPropertiesMap = ABHashMap.new().jinit_ABHashMap_0()
    self.stringPropertiesMap = ABHashMap.new().jinit_ABHashMap_0()
    self.initialVariableList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_GDInitialInstance_1(jsonObject):
    super.jinit_JObject_0()
    self.jfields_GDInitialInstance()
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.name = jsonObject.getString_1(gdProjectStrings.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.x = jsonObject.getDouble_1(gdProjectStrings.X)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.y = jsonObject.getDouble_1(gdProjectStrings.Y)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.angle = jsonObject.getDouble_1(gdProjectStrings.ANGLE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.zOrder = jsonObject.getInt_1(gdProjectStrings.Z_ORDER)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.personalizedSize = jsonObject.getBoolean_1(gdProjectStrings.CUSTOM_SIZE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.layer = jsonObject.getString_1(gdProjectStrings.LAYER)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.width = jsonObject.getDouble_1(gdProjectStrings.WIDTH)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.height = jsonObject.getDouble_1(gdProjectStrings.HEIGHT)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.persistentUuid = jsonObject.getString_1(gdProjectStrings.PERSISTED_UUID)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var numberPropertiesJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.NUMBER_PROPERTIES)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = numberPropertiesJSONArray.length_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var nextJSONObject = null
    var name = null
    var valueAsDouble = null
    if true:
        var index = 0
        while (index < size):
            nextJSONObject = numberPropertiesJSONArray.getJSONObject_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            name = nextJSONObject.getString_1(gdProjectStrings.NAME)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            valueAsDouble = nextJSONObject.getDouble_1(gdProjectStrings.VALUE)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.numberPropertiesMap.put_2(name, valueAsDouble)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var stringPropertiesJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.STRING_PROPERTIES)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    size = stringPropertiesJSONArray.length_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var value = null
    if true:
        var index = 0
        while (index < size):
            nextJSONObject = stringPropertiesJSONArray.getJSONObject_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            name = nextJSONObject.getString_1(gdProjectStrings.NAME)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            value = nextJSONObject.getString_1(gdProjectStrings.VALUE)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.stringPropertiesMap.put_2(name, value)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var variableJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.INITIAL_VARIABLE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    size = variableJSONArray.length_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < size):
            self.initialVariableList.add_1(GDVariable.new().jinit_GDVariable_1(variableJSONArray.getJSONObject_1(index)))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

