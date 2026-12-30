# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.StringBuffer import StringBuilder


class GDInstructionMetadata:
    _PARAM: str = "_PARAM"
    _OF_PARAM0_: str = " of _PARAM0_ "

    def _init_fields(self) -> None:
        from org.allbinary.string.CommonSeps import CommonSeps
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        self.parameterFactory: GDParameterFactory = GDParameterFactory.getInstance()
        self.commonSeps: CommonSeps = CommonSeps.getInstance()
        self.stringUtil: StringUtil = StringUtil.getInstance()
        if "name" not in vars(self): self.name: str = None
        if "fullname" not in vars(self): self.fullname: str = None
        if "description" not in vars(self): self.description: str = None
        if "sentence" not in vars(self): self.sentence: str = None
        if "group" not in vars(self): self.group: str = None
        if "icon" not in vars(self): self.icon: str = None
        if "smallIcon" not in vars(self): self.smallIcon: str = None
        if "extensionNamespace" not in vars(self): self.extensionNamespace: str = None
        if "helpPath" not in vars(self): self.helpPath: str = None
        if "canHaveSubInstructions" not in vars(self): self.canHaveSubInstructions: bool = False
        if "isPrivate" not in vars(self): self.isPrivate: bool = False
        if "objectInstruction" not in vars(self): self.objectInstruction: bool = False
        if "behaviorInstruction" not in vars(self): self.behaviorInstruction: bool = False
        self.codeExtraInformation: GDExtraInformation = GDExtraInformation()
        self.parameterList: BasicArrayList = BasicArrayListD()
        if "hidden" not in vars(self): self.hidden: bool = False
        self.usageComplexity: int = 5
    

    def __init__(self, extensionNamespace: str, name: str, fullname: str, description: str, sentence: str, group: str, icon: str, smallIcon: str) -> None:
        __class__._init_fields(self)
        self.extensionNamespace = extensionNamespace
        self.name = name
        self.fullname = fullname
        self.description = description
        self.sentence = sentence
        self.group = group
        self.icon = icon
        self.smallIcon = smallIcon
        self.helpPath = self.stringUtil.EMPTY_STRING
        self.canHaveSubInstructions = False
        self.hidden = False
        self.isPrivate = False
        self.objectInstruction = False
        self.behaviorInstruction = False
    

    def addParameter(self, type_: str, description: str, optionalObjectType: str, parameterIsOptional: bool) -> GDInstructionMetadata:
        from org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterMetadata import GDParameterMetadata
        supplementaryInformation: str = (((self.stringUtil.EMPTY_STRING if java_predicate(optionalObjectType, "isEmpty") else (self.extensionNamespace if self.extensionNamespace is not None else "null") + (optionalObjectType if optionalObjectType is not None else "null"))) if (self.parameterFactory.isObject(type_) or self.parameterFactory.isBehavior(type_)) else optionalObjectType)
        parameterMetadata: GDParameterMetadata = GDParameterMetadata(type_, supplementaryInformation, parameterIsOptional, description, False)
        self.parameterList.add(parameterMetadata)
        return self
    

    def addCodeOnlyParameter(self, type_: str, supplementaryInformation: str) -> GDInstructionMetadata:
        from org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterMetadata import GDParameterMetadata
        parameterMetadata: GDParameterMetadata = GDParameterMetadata(type_, supplementaryInformation, False, self.stringUtil.EMPTY_STRING, False)
        self.parameterList.add(parameterMetadata)
        return self
    

    def useStandardRelationalOperatorParameters(self, type_: str) -> GDInstructionMetadata:
        from org.allbinary.logic.string.StringUtil import StringUtil
        self.codeExtraInformation.setManipulatedType(type_)
        self.addParameter(self.parameterFactory.RELATIONAL_OPERATOR, "Sign of the test", StringUtil.getInstance().NULL_STRING, False)
        self.addParameter((self.parameterFactory.EXPRESSION if type_ == self.parameterFactory.NUMBER else type_), "Value to compare", StringUtil.getInstance().NULL_STRING, False)
        operatorParamIndex: int = (_jw if (_jw := self.parameterList.size() - 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        valueParamIndex: int = (_jw if (_jw := self.parameterList.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if self.objectInstruction or self.behaviorInstruction:
            stringBuilder: StringBuilder = StringBuilder()
            stringBuilder.append(self.sentence)
            stringBuilder.append(GDInstructionMetadata._OF_PARAM0_)
            stringBuilder.append(GDInstructionMetadata._PARAM)
            stringBuilder.append(operatorParamIndex)
            stringBuilder.append(self.commonSeps.UNDERSCORE)
            stringBuilder.append(self.commonSeps.SPACE)
            stringBuilder.append(GDInstructionMetadata._PARAM)
            stringBuilder.append(valueParamIndex)
            stringBuilder.append(self.commonSeps.UNDERSCORE)
            self.sentence = str(stringBuilder)
        else:
            stringBuilder: StringBuilder = StringBuilder()
            stringBuilder.append(self.sentence)
            stringBuilder.append(self.commonSeps.SPACE)
            stringBuilder.append(GDInstructionMetadata._PARAM)
            stringBuilder.append(operatorParamIndex)
            stringBuilder.append(self.commonSeps.UNDERSCORE)
            stringBuilder.append(self.commonSeps.SPACE)
            stringBuilder.append(GDInstructionMetadata._PARAM)
            stringBuilder.append(valueParamIndex)
            stringBuilder.append(self.commonSeps.UNDERSCORE)
            self.sentence = str(stringBuilder)
        return self
    

    def setParameterLongDescription(self, longDescription: str) -> GDInstructionMetadata:
        if self.parameterList.size() > 0:
            gdParameterMetadata: GDParameterMetadata = self.parameterList.get((_jw if (_jw := self.parameterList.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            gdParameterMetadata.setLongDescription(longDescription)
        return self
    

    def setDefaultValue(self, defaultValue: str) -> GDInstructionMetadata:
        if self.parameterList.size() > 0:
            gdParameterMetadata: GDParameterMetadata = self.parameterList.get((_jw if (_jw := self.parameterList.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            gdParameterMetadata.setDefaultValue(defaultValue)
        return self
    

    def setHidden(self) -> GDInstructionMetadata:
        self.hidden = True
        return self
    

    def useStandardOperatorParameters(self, type_: str) -> GDInstructionMetadata:
        from org.allbinary.logic.string.StringUtil import StringUtil
        self.codeExtraInformation.setManipulatedType(type_)
        self.addParameter(self.parameterFactory.OPERATOR, "Modification's sign", StringUtil.getInstance().NULL_STRING, False)
        self.addParameter((self.parameterFactory.EXPRESSION if type_ == self.parameterFactory.NUMBER else type_), "Value", StringUtil.getInstance().NULL_STRING, False)
        operatorParamIndex: int = (_jw if (_jw := self.parameterList.size() - 2) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        valueParamIndex: int = (_jw if (_jw := self.parameterList.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if self.objectInstruction or self.behaviorInstruction:
            stringBuilder: StringBuilder = StringBuilder()
            stringBuilder.append("Change ")
            stringBuilder.append(self.sentence)
            stringBuilder.append(" of _PARAM0_: ")
            stringBuilder.append(GDInstructionMetadata._PARAM)
            stringBuilder.append(operatorParamIndex)
            stringBuilder.append(self.commonSeps.UNDERSCORE)
            stringBuilder.append(self.commonSeps.SPACE)
            stringBuilder.append(GDInstructionMetadata._PARAM)
            stringBuilder.append(valueParamIndex)
            stringBuilder.append(self.commonSeps.UNDERSCORE)
            self.sentence = str(stringBuilder)
        else:
            stringBuilder: StringBuilder = StringBuilder()
            stringBuilder.append("Change ")
            stringBuilder.append(self.sentence)
            stringBuilder.append(": ")
            stringBuilder.append(GDInstructionMetadata._PARAM)
            stringBuilder.append(operatorParamIndex)
            stringBuilder.append(self.commonSeps.UNDERSCORE)
            stringBuilder.append(self.commonSeps.SPACE)
            stringBuilder.append(GDInstructionMetadata._PARAM)
            stringBuilder.append(valueParamIndex)
            stringBuilder.append(self.commonSeps.UNDERSCORE)
            self.sentence = str(stringBuilder)
        return self
    

    def markAsSimple(self) -> GDInstructionMetadata:
        self.usageComplexity = 2
        return self
    

    def markAsAdvanced(self) -> GDInstructionMetadata:
        self.usageComplexity = 7
        return self
    

    def markAsComplex(self) -> GDInstructionMetadata:
        self.usageComplexity = 9
        return self
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
from org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterFactory import GDParameterFactory
from org.allbinary.gdevelop.extensions.builtin.metadata.GDExtraInformation import GDExtraInformation


