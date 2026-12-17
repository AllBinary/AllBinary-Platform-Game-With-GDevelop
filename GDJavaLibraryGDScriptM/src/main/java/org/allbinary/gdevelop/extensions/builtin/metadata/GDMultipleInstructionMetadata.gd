# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata
class_name GDMultipleInstructionMetadata
extends JObject

const jinterfaces_GDMultipleInstructionMetadata = " "
const jclassname_GDMultipleInstructionMetadata = "org.allbinary.gdevelop.extensions.builtin.metadata.GDMultipleInstructionMetadata"
var expression = null
var conditionInstructionMetadata = null
var actionInstructionMetadata = null

func jfields_GDMultipleInstructionMetadata():
    return self

func jinit_GDMultipleInstructionMetadata_3(expression, conditionInstructionMetadata, actionInstructionMetadata):
    super.jinit_JObject_0()
    self.jfields_GDMultipleInstructionMetadata()
    self.expression = expression
    self.conditionInstructionMetadata = conditionInstructionMetadata
    self.actionInstructionMetadata = actionInstructionMetadata
    return self

func addParameter_4(type, label, optionalObjectType, parameterIsOptional):
    self.expression.addParameter_4(type, label, optionalObjectType, parameterIsOptional)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.conditionInstructionMetadata.addParameter_4(type, label, optionalObjectType, parameterIsOptional)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.actionInstructionMetadata.addParameter_4(type, label, optionalObjectType, parameterIsOptional)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self

func useStandardParameters_1(type):
    self.conditionInstructionMetadata.useStandardRelationalOperatorParameters_1(type)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.actionInstructionMetadata.useStandardOperatorParameters_1(type)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self

