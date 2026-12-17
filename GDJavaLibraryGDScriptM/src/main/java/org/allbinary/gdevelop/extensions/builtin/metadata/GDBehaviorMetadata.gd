# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata
class_name GDBehaviorMetadata
extends JObject

const jinterfaces_GDBehaviorMetadata = " "
const jclassname_GDBehaviorMetadata = "org.allbinary.gdevelop.extensions.builtin.metadata.GDBehaviorMetadata"
var commonSeps_pGDBehaviorMetadata = null
var parameterFactory_pGDBehaviorMetadata = null
var extensionNamespace = null
var aname = null
var fullname = null
var defaultName = null
var description = null
var group = null
var icon24x24 = null
var className = null
var behavior = null
var behaviorsSharedData = null
var conditionInstructionMetadataList = null
var actionInstructionMetadataList = null
var nameToConditionInstructionMetadataMap_pGDBehaviorMetadata = null
var nameToActionInstructionMetadataMap_pGDBehaviorMetadata = null
var nameToExpressionMetadataMap_pGDBehaviorMetadata = null
var nameToStrExpressionMetadataMap_pGDBehaviorMetadata = null
static var RETURN_ = "Return "
static func jget_RETURN_():
    return RETURN_
static func jset_RETURN_(value):
    RETURN_ = value
    return value
static var COMPARE_ = "Compare "
static func jget_COMPARE_():
    return COMPARE_
static func jset_COMPARE_(value):
    COMPARE_ = value
    return value

func jfields_GDBehaviorMetadata():
    self.commonSeps_pGDBehaviorMetadata = CommonSeps.getInstance_0()
    self.parameterFactory_pGDBehaviorMetadata = GDParameterFactory.getInstance_0()
    self.conditionInstructionMetadataList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.actionInstructionMetadataList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.nameToConditionInstructionMetadataMap_pGDBehaviorMetadata = ABHashMap.new().jinit_ABHashMap_0()
    self.nameToActionInstructionMetadataMap_pGDBehaviorMetadata = ABHashMap.new().jinit_ABHashMap_0()
    self.nameToExpressionMetadataMap_pGDBehaviorMetadata = ABHashMap.new().jinit_ABHashMap_0()
    self.nameToStrExpressionMetadataMap_pGDBehaviorMetadata = ABHashMap.new().jinit_ABHashMap_0()
    return self

func jinit_GDBehaviorMetadata_10(extensionNamespace, name, fullname, defaultName, description, group, icon24x24, className, behavior, behaviorsSharedData):
    super.jinit_JObject_0()
    self.jfields_GDBehaviorMetadata()
    self.extensionNamespace = extensionNamespace
    self.aname = name
    self.fullname = fullname
    self.defaultName = defaultName
    self.description = description
    self.group = group
    self.icon24x24 = icon24x24
    self.className = className
    self.behavior = behavior
    self.behaviorsSharedData = behaviorsSharedData
    return self

func addCondition_7(name, fullname, description, sentence, group, icon, smallicon):
    var nameWithNamespace = (name if J.s_isEmpty_0(self.extensionNamespace) else (J.jstrs(self.extensionNamespace) + J.jstrs(name)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var instructionMetadata = GDInstructionMetadata.new().jinit_GDInstructionMetadata_8(self.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.conditionInstructionMetadataList.add_1(instructionMetadata)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return instructionMetadata

func addAction_7(name, fullname, description, sentence, group, icon, smallicon):
    var nameWithNamespace = (name if J.s_isEmpty_0(self.extensionNamespace) else (J.jstrs(self.extensionNamespace) + J.jstrs(name)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var instructionMetadata = GDInstructionMetadata.new().jinit_GDInstructionMetadata_8(self.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.actionInstructionMetadataList.add_1(instructionMetadata)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return instructionMetadata

func addScopedCondition_7(name, fullname, description, sentence, group, icon, smallicon):
    var nameWithNamespace = J.d_toString_0(StringBuilder.new().jinit_StringBuilder_0().append_1(getName_0()).append_1(GDPlatformExtension.getInstance_0().NAMESPACE_SEP).append_1(name))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var instructionMetadata = GDInstructionMetadata.new().jinit_GDInstructionMetadata_8(self.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.nameToConditionInstructionMetadataMap_pGDBehaviorMetadata.put_2(nameWithNamespace, instructionMetadata)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return instructionMetadata

func addScopedAction_7(name, fullname, description, sentence, group, icon, smallicon):
    var nameWithNamespace = J.d_toString_0(StringBuilder.new().jinit_StringBuilder_0().append_1(getName_0()).append_1(GDPlatformExtension.getInstance_0().NAMESPACE_SEP).append_1(name))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var instructionMetadata = GDInstructionMetadata.new().jinit_GDInstructionMetadata_8(self.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.nameToActionInstructionMetadataMap_pGDBehaviorMetadata.put_2(nameWithNamespace, instructionMetadata)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return instructionMetadata

func addExpression_5(name, fullname, description, group, smallicon):
    var expressionMetadata = GDExpressionMetadata.new().jinit_GDExpressionMetadata_7(self.parameterFactory_pGDBehaviorMetadata.NUMBER, self.extensionNamespace, name, fullname, description, group, smallicon)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.nameToExpressionMetadataMap_pGDBehaviorMetadata.put_2(name, expressionMetadata)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return expressionMetadata

func addStrExpression_5(name, fullname, description, group, smallicon):
    var expressionMetadata = GDExpressionMetadata.new().jinit_GDExpressionMetadata_7(self.parameterFactory_pGDBehaviorMetadata.STRING, self.extensionNamespace, name, fullname, description, group, smallicon)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.nameToStrExpressionMetadataMap_pGDBehaviorMetadata.put_2(name, expressionMetadata)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return expressionMetadata

func addExpressionAndConditionAndAction_7(type, name, fullname, descriptionSubject, sentenceName, group, icon):
    var expression = (addExpression_5(name, fullname, J.d_toString_0(StringBuilder.new().jinit_StringBuilder_0().append_1(GDBehaviorMetadata.RETURN_).append_1(descriptionSubject).append_1(self.commonSeps_pGDBehaviorMetadata.PERIOD)), group, icon) if (J.jsame(type, self.parameterFactory_pGDBehaviorMetadata.NUMBER)) else addStrExpression_5(name, fullname, J.d_toString_0(StringBuilder.new().jinit_StringBuilder_0().append_1(GDBehaviorMetadata.RETURN_).append_1(descriptionSubject).append_1(self.commonSeps_pGDBehaviorMetadata.PERIOD)), group, icon))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var conditionInstructionMetadata = addScopedCondition_7(name, fullname, J.d_toString_0(StringBuilder.new().jinit_StringBuilder_0().append_1(GDBehaviorMetadata.COMPARE_).append_1(descriptionSubject).append_1(self.commonSeps_pGDBehaviorMetadata.PERIOD)), sentenceName, group, icon, icon)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var actionInstructionMetadata = addScopedAction_7((J.jstrs("Set") + J.jstrs(name)), fullname, J.d_toString_0(StringBuilder.new().jinit_StringBuilder_0().append_1(GDBehaviorMetadata.COMPARE_).append_1(descriptionSubject).append_1(self.commonSeps_pGDBehaviorMetadata.PERIOD)), sentenceName, group, icon, icon)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GDMultipleInstructionMetadata.new().jinit_GDMultipleInstructionMetadata_3(expression, conditionInstructionMetadata, actionInstructionMetadata)

func getName_0():
    return self.behavior.type

