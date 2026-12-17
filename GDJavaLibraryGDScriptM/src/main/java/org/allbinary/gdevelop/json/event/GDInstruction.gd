# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event
class_name GDInstruction
extends JObject

const jinterfaces_GDInstruction = " "
const jclassname_GDInstruction = "org.allbinary.gdevelop.json.event.GDInstruction"
var typeValue = null
var parametersExpressionList = null

func jfields_GDInstruction():
    self.parametersExpressionList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_GDInstruction_1(jsonObject):
    super.jinit_JObject_0()
    self.jfields_GDInstruction()
    var gdProjectStrings = GDProjectStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var typeJSONObject = jsonObject.getJSONObject_1(gdProjectStrings.TYPE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.typeValue = typeJSONObject.getString_1(gdProjectStrings.VALUE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var expressionJSONArray = jsonObject.getJSONArray_1(gdProjectStrings.PARAMETERS)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = expressionJSONArray.length_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < size):
            self.parametersExpressionList.add_1(GDExpression.new().jinit_GDExpression_1(expressionJSONArray.getString_1(index)))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

