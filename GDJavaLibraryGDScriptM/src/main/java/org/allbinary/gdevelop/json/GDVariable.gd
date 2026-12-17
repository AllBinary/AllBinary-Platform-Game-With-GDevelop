# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
class_name GDVariable
extends JObject

const jinterfaces_GDVariable = " "
const jclassname_GDVariable = "org.allbinary.gdevelop.json.GDVariable"
var type = null
var string = null
var value = 0.0
var boolValue = false
var childVariableMap = null
var childVariableList = null

func jfields_GDVariable():
    self.childVariableMap = ABHashMap.new().jinit_ABHashMap_0()
    self.childVariableList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_GDVariable_1(jsonObject):
    super.jinit_JObject_0()
    self.jfields_GDVariable()
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var typeFactory = GDTypeFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.type = typeFactory.get_1(jsonObject.getString_1(gdProjectStrings.TYPE))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var string = null
    var value = 0.0
    var boolValue = false
    if typeFactory.isPrimitive_1(self.type):
        if J.jsame(self.type, typeFactory.STRING):
            string = jsonObject.getString_1(gdProjectStrings.VALUE)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            value = 0.0
            boolValue = false
        elif J.jsame(self.type, typeFactory.NUMBER):
            string = StringUtil.getInstance_0().EMPTY_STRING
            if JThrowable.any_pending and JThrowable.pending != null: return self
            value = jsonObject.getDouble_1(gdProjectStrings.VALUE)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            boolValue = false
        elif J.jsame(self.type, typeFactory.BOOLEAN):
            string = StringUtil.getInstance_0().EMPTY_STRING
            if JThrowable.any_pending and JThrowable.pending != null: return self
            value = 0.0
            boolValue = jsonObject.getBoolean_1(gdProjectStrings.VALUE)
            if JThrowable.any_pending and JThrowable.pending != null: return self
        else:
            string = StringUtil.getInstance_0().EMPTY_STRING
            if JThrowable.any_pending and JThrowable.pending != null: return self
            value = 0.0
            boolValue = false
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        string = StringUtil.getInstance_0().EMPTY_STRING
        if JThrowable.any_pending and JThrowable.pending != null: return self
        value = 0.0
        boolValue = false
        if jsonObject.has_1(gdProjectStrings.CHILDREN):
            var variableJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.CHILDREN)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            var size = variableJSONArray.length_0()
            if JThrowable.any_pending and JThrowable.pending != null: return self
            var childJSONObject = null
            if true:
                var index = 0
                while (index < size):
                    childJSONObject = variableJSONArray.getJSONObject_1(index)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    if J.jsame(self.type, typeFactory.STRUCTURE):
                        self.childVariableMap.put_2(childJSONObject.getString_1(gdProjectStrings.NAME), GDVariable.new().jinit_GDVariable_1(childJSONObject))
                        if JThrowable.any_pending and JThrowable.pending != null: return self
                    elif J.jsame(self.type, typeFactory.ARRAY):
                        self.childVariableList.add_1(GDVariable.new().jinit_GDVariable_1(childJSONObject))
                        if JThrowable.any_pending and JThrowable.pending != null: return self
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.string = string
    self.value = value
    self.boolValue = boolValue
    return self

