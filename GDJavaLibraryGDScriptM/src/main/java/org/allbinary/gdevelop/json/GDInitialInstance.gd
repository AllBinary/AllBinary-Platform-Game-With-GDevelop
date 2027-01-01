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
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN85903 = jsonObject.getString_1(gdProjectStrings.NAME)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.name = jcN85903
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN85958 = jsonObject.getDouble_1(gdProjectStrings.X)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.x = jcN85958
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN86013 = jsonObject.getDouble_1(gdProjectStrings.Y)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.y = jcN86013
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN86068 = jsonObject.getDouble_1(gdProjectStrings.ANGLE)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.angle = jcN86068
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN86123 = jsonObject.getInt_1(gdProjectStrings.Z_ORDER)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.zOrder = jcN86123
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN86178 = jsonObject.getBoolean_1(gdProjectStrings.CUSTOM_SIZE)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.personalizedSize = jcN86178
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN86233 = jsonObject.getString_1(gdProjectStrings.LAYER)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.layer = jcN86233
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.width = (jsonObject.getDouble_1(gdProjectStrings.WIDTH) if (self.personalizedSize or jsonObject.has_1(gdProjectStrings.WIDTH)) else float(0))
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.height = (jsonObject.getDouble_1(gdProjectStrings.HEIGHT) if (self.personalizedSize or jsonObject.has_1(gdProjectStrings.HEIGHT)) else float(0))
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN86523 = jsonObject.has_1(gdProjectStrings.PERSISTED_UUID)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.persistentUuid = (jsonObject.getString_1(gdProjectStrings.PERSISTED_UUID) if jcN86523 else "")
    if jexc_pending[0] and JThrowable.pending != null: return self
    var numberPropertiesJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.NUMBER_PROPERTIES)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var size = numberPropertiesJSONArray.length_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    var nextJSONObject = null
    var name = null
    var valueAsDouble = null
    if true:
        var index = 0
        while ((index < size)):
            nextJSONObject = numberPropertiesJSONArray.getJSONObject_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return self
            name = nextJSONObject.getString_1(gdProjectStrings.NAME)
            if jexc_pending[0] and JThrowable.pending != null: return self
            valueAsDouble = nextJSONObject.getDouble_1(gdProjectStrings.VALUE)
            if jexc_pending[0] and JThrowable.pending != null: return self
            self.numberPropertiesMap.put_2(name, valueAsDouble)
            if jexc_pending[0] and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var stringPropertiesJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.STRING_PROPERTIES)
    if jexc_pending[0] and JThrowable.pending != null: return self
    size = stringPropertiesJSONArray.length_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    var value = null
    if true:
        var index = 0
        while ((index < size)):
            nextJSONObject = stringPropertiesJSONArray.getJSONObject_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return self
            name = nextJSONObject.getString_1(gdProjectStrings.NAME)
            if jexc_pending[0] and JThrowable.pending != null: return self
            value = nextJSONObject.getString_1(gdProjectStrings.VALUE)
            if jexc_pending[0] and JThrowable.pending != null: return self
            self.stringPropertiesMap.put_2(name, value)
            if jexc_pending[0] and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var variableJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.INITIAL_VARIABLE)
    if jexc_pending[0] and JThrowable.pending != null: return self
    size = variableJSONArray.length_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    if true:
        var index = 0
        while ((index < size)):
            var jcN87596 = variableJSONArray.getJSONObject_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return self
            var jcN87583 = GDVariable.new().jinit_GDVariable_1(jcN87596)
            if jexc_pending[0] and JThrowable.pending != null: return self
            self.initialVariableList.add_1(jcN87583)
            if jexc_pending[0] and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

