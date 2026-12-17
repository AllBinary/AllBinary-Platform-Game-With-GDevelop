# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata
class_name GDInstructionMetadata
extends JObject

const jinterfaces_GDInstructionMetadata = " "
const jclassname_GDInstructionMetadata = "org.allbinary.gdevelop.extensions.builtin.metadata.GDInstructionMetadata"
var parameterFactory_pGDInstructionMetadata = null
var commonSeps_pGDInstructionMetadata = null
var stringUtil_pGDInstructionMetadata = null
var name = null
var fullname = null
var description = null
var sentence = null
var group = null
var icon = null
var smallIcon = null
var extensionNamespace = null
var helpPath = null
var canHaveSubInstructions = false
var isPrivate = false
var objectInstruction = false
var behaviorInstruction = false
var codeExtraInformation = null
var parameterList = null
var hidden = false
var usageComplexity = 5
static var _PARAM = "_PARAM"
static func jget__PARAM():
    return _PARAM
static func jset__PARAM(value):
    _PARAM = value
    return value
static var _OF_PARAM0_ = " of _PARAM0_ "
static func jget__OF_PARAM0_():
    return _OF_PARAM0_
static func jset__OF_PARAM0_(value):
    _OF_PARAM0_ = value
    return value

func jfields_GDInstructionMetadata():
    self.parameterFactory_pGDInstructionMetadata = GDParameterFactory.getInstance_0()
    self.commonSeps_pGDInstructionMetadata = CommonSeps.getInstance_0()
    self.stringUtil_pGDInstructionMetadata = StringUtil.getInstance_0()
    self.codeExtraInformation = GDExtraInformation.new().jinit_GDExtraInformation_0()
    self.parameterList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_GDInstructionMetadata_8(extensionNamespace, name, fullname, description, sentence, group, icon, smallIcon):
    super.jinit_JObject_0()
    self.jfields_GDInstructionMetadata()
    self.extensionNamespace = extensionNamespace
    self.name = name
    self.fullname = fullname
    self.description = description
    self.sentence = sentence
    self.group = group
    self.icon = icon
    self.smallIcon = smallIcon
    self.helpPath = self.stringUtil_pGDInstructionMetadata.EMPTY_STRING
    self.canHaveSubInstructions = false
    self.hidden = false
    self.isPrivate = false
    self.objectInstruction = false
    self.behaviorInstruction = false
    return self

func addParameter_4(type, description, optionalObjectType, parameterIsOptional):
    var supplementaryInformation = (((self.stringUtil_pGDInstructionMetadata.EMPTY_STRING if J.s_isEmpty_0(optionalObjectType) else (J.jstrs(self.extensionNamespace) + J.jstrs(optionalObjectType)))) if ((self.parameterFactory_pGDInstructionMetadata.isObject_1(type) or self.parameterFactory_pGDInstructionMetadata.isBehavior_1(type))) else optionalObjectType)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var parameterMetadata = GDParameterMetadata.new().jinit_GDParameterMetadata_5(type, supplementaryInformation, parameterIsOptional, description, false)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.parameterList.add_1(parameterMetadata)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self

func addCodeOnlyParameter_2(type, supplementaryInformation):
    var parameterMetadata = GDParameterMetadata.new().jinit_GDParameterMetadata_5(type, supplementaryInformation, false, self.stringUtil_pGDInstructionMetadata.EMPTY_STRING, false)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.parameterList.add_1(parameterMetadata)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self

func useStandardRelationalOperatorParameters_1(type):
    self.codeExtraInformation.setManipulatedType_1(type)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    addParameter_4(self.parameterFactory_pGDInstructionMetadata.RELATIONAL_OPERATOR, "Sign of the test", StringUtil.getInstance_0().NULL_STRING, false)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    addParameter_4((self.parameterFactory_pGDInstructionMetadata.EXPRESSION if J.jsame(type, self.parameterFactory_pGDInstructionMetadata.NUMBER) else type), "Value to compare", StringUtil.getInstance_0().NULL_STRING, false)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var operatorParamIndex = (((int(self.parameterList.size_0() - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var valueParamIndex = (((int(self.parameterList.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (self.objectInstruction or self.behaviorInstruction):
        var stringBuilder = StringBuilder.new().jinit_StringBuilder_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(self.sentence)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(GDInstructionMetadata._OF_PARAM0_)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(GDInstructionMetadata._PARAM)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(operatorParamIndex)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(self.commonSeps_pGDInstructionMetadata.UNDERSCORE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(self.commonSeps_pGDInstructionMetadata.SPACE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(GDInstructionMetadata._PARAM)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(valueParamIndex)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(self.commonSeps_pGDInstructionMetadata.UNDERSCORE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.sentence = J.d_toString_0(stringBuilder)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        var stringBuilder = StringBuilder.new().jinit_StringBuilder_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(self.sentence)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(self.commonSeps_pGDInstructionMetadata.SPACE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(GDInstructionMetadata._PARAM)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(operatorParamIndex)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(self.commonSeps_pGDInstructionMetadata.UNDERSCORE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(self.commonSeps_pGDInstructionMetadata.SPACE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(GDInstructionMetadata._PARAM)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(valueParamIndex)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(self.commonSeps_pGDInstructionMetadata.UNDERSCORE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.sentence = J.d_toString_0(stringBuilder)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self

func setParameterLongDescription_1(longDescription):
    if (self.parameterList.size_0() > 0):
        var gdParameterMetadata = self.parameterList.get_1((((int(self.parameterList.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        gdParameterMetadata.setLongDescription_1(longDescription)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self

func setDefaultValue_1(defaultValue):
    if (self.parameterList.size_0() > 0):
        var gdParameterMetadata = self.parameterList.get_1((((int(self.parameterList.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        gdParameterMetadata.setDefaultValue_1(defaultValue)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self

func setHidden_0():
    self.hidden = true
    return self

func useStandardOperatorParameters_1(type):
    self.codeExtraInformation.setManipulatedType_1(type)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    addParameter_4(self.parameterFactory_pGDInstructionMetadata.OPERATOR, "Modification's sign", StringUtil.getInstance_0().NULL_STRING, false)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    addParameter_4((self.parameterFactory_pGDInstructionMetadata.EXPRESSION if J.jsame(type, self.parameterFactory_pGDInstructionMetadata.NUMBER) else type), "Value", StringUtil.getInstance_0().NULL_STRING, false)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var operatorParamIndex = (((int(self.parameterList.size_0() - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var valueParamIndex = (((int(self.parameterList.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (self.objectInstruction or self.behaviorInstruction):
        var stringBuilder = StringBuilder.new().jinit_StringBuilder_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1("Change ")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(self.sentence)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(" of _PARAM0_: ")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(GDInstructionMetadata._PARAM)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(operatorParamIndex)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(self.commonSeps_pGDInstructionMetadata.UNDERSCORE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(self.commonSeps_pGDInstructionMetadata.SPACE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(GDInstructionMetadata._PARAM)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(valueParamIndex)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(self.commonSeps_pGDInstructionMetadata.UNDERSCORE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.sentence = J.d_toString_0(stringBuilder)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        var stringBuilder = StringBuilder.new().jinit_StringBuilder_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1("Change ")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(self.sentence)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(": ")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(GDInstructionMetadata._PARAM)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(operatorParamIndex)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(self.commonSeps_pGDInstructionMetadata.UNDERSCORE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(self.commonSeps_pGDInstructionMetadata.SPACE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(GDInstructionMetadata._PARAM)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(valueParamIndex)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuilder.append_1(self.commonSeps_pGDInstructionMetadata.UNDERSCORE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.sentence = J.d_toString_0(stringBuilder)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self

func markAsSimple_0():
    self.usageComplexity = 2
    return self

func markAsAdvanced_0():
    self.usageComplexity = 7
    return self

func markAsComplex_0():
    self.usageComplexity = 9
    return self

