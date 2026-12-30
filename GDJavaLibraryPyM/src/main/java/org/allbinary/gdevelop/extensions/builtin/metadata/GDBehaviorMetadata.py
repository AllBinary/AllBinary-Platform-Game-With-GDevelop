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


class GDBehaviorMetadata:
    RETURN_: str = "Return "
    COMPARE_: str = "Compare "

    def _init_fields(self) -> None:
        from org.allbinary.string.CommonSeps import CommonSeps
        from org.allbinary.util.ABHashMap import ABHashMap
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        self.commonSeps: CommonSeps = CommonSeps.getInstance()
        self.parameterFactory: GDParameterFactory = GDParameterFactory.getInstance()
        if "extensionNamespace" not in vars(self): self.extensionNamespace: str = None
        if "aname" not in vars(self): self.aname: str = None
        if "fullname" not in vars(self): self.fullname: str = None
        if "defaultName" not in vars(self): self.defaultName: str = None
        if "description" not in vars(self): self.description: str = None
        if "group" not in vars(self): self.group: str = None
        if "icon24x24" not in vars(self): self.icon24x24: str = None
        if "className" not in vars(self): self.className: str = None
        if "behavior" not in vars(self): self.behavior: GDProjectBehavior = None
        if "behaviorsSharedData" not in vars(self): self.behaviorsSharedData: GDProjectBehaviorsSharedData = None
        self.conditionInstructionMetadataList: BasicArrayList = BasicArrayListD()
        self.actionInstructionMetadataList: BasicArrayList = BasicArrayListD()
        self.nameToConditionInstructionMetadataMap: ABHashMap[str, GDInstructionMetadata] = ABHashMap()
        self.nameToActionInstructionMetadataMap: ABHashMap[str, GDInstructionMetadata] = ABHashMap()
        self.nameToExpressionMetadataMap: ABHashMap[str, GDExpressionMetadata] = ABHashMap()
        self.nameToStrExpressionMetadataMap: ABHashMap[str, GDExpressionMetadata] = ABHashMap()
    

    def __init__(self, extensionNamespace: str, name: str, fullname: str, defaultName: str, description: str, group: str, icon24x24: str, className: str, behavior: GDProjectBehavior, behaviorsSharedData: GDProjectBehaviorsSharedData) -> None:
        from org.allbinary.gdevelop.project.GDProjectBehavior import GDProjectBehavior
        from org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData import GDProjectBehaviorsSharedData
        __class__._init_fields(self)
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
    

    def addCondition(self, name: str, fullname: str, description: str, sentence: str, group: str, icon: str, smallicon: str) -> GDInstructionMetadata:
        from org.allbinary.gdevelop.extensions.builtin.metadata.GDInstructionMetadata import GDInstructionMetadata
        nameWithNamespace: str = (name if java_predicate(self.extensionNamespace, "isEmpty") else (self.extensionNamespace if self.extensionNamespace is not None else "null") + (name if name is not None else "null"))
        instructionMetadata: GDInstructionMetadata = GDInstructionMetadata(self.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
        self.conditionInstructionMetadataList.add(instructionMetadata)
        return instructionMetadata
    

    def addAction(self, name: str, fullname: str, description: str, sentence: str, group: str, icon: str, smallicon: str) -> GDInstructionMetadata:
        from org.allbinary.gdevelop.extensions.builtin.metadata.GDInstructionMetadata import GDInstructionMetadata
        nameWithNamespace: str = (name if java_predicate(self.extensionNamespace, "isEmpty") else (self.extensionNamespace if self.extensionNamespace is not None else "null") + (name if name is not None else "null"))
        instructionMetadata: GDInstructionMetadata = GDInstructionMetadata(self.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
        self.actionInstructionMetadataList.add(instructionMetadata)
        return instructionMetadata
    

    def addScopedCondition(self, name: str, fullname: str, description: str, sentence: str, group: str, icon: str, smallicon: str) -> GDInstructionMetadata:
        from org.allbinary.gdevelop.extensions.builtin.metadata.GDInstructionMetadata import GDInstructionMetadata
        from org.allbinary.gdevelop.extensions.GDPlatformExtension import GDPlatformExtension
        nameWithNamespace: str = str(StringBuilder().append(self.getName()).append(GDPlatformExtension.getInstance().NAMESPACE_SEP).append(name))
        instructionMetadata: GDInstructionMetadata = GDInstructionMetadata(self.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
        self.nameToConditionInstructionMetadataMap.put(nameWithNamespace, instructionMetadata)
        return instructionMetadata
    

    def addScopedAction(self, name: str, fullname: str, description: str, sentence: str, group: str, icon: str, smallicon: str) -> GDInstructionMetadata:
        from org.allbinary.gdevelop.extensions.builtin.metadata.GDInstructionMetadata import GDInstructionMetadata
        from org.allbinary.gdevelop.extensions.GDPlatformExtension import GDPlatformExtension
        nameWithNamespace: str = str(StringBuilder().append(self.getName()).append(GDPlatformExtension.getInstance().NAMESPACE_SEP).append(name))
        instructionMetadata: GDInstructionMetadata = GDInstructionMetadata(self.extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
        self.nameToActionInstructionMetadataMap.put(nameWithNamespace, instructionMetadata)
        return instructionMetadata
    

    def addExpression(self, name: str, fullname: str, description: str, group: str, smallicon: str) -> GDExpressionMetadata:
        from org.allbinary.gdevelop.extensions.builtin.metadata.GDExpressionMetadata import GDExpressionMetadata
        expressionMetadata: GDExpressionMetadata = GDExpressionMetadata(self.parameterFactory.NUMBER, self.extensionNamespace, name, fullname, description, group, smallicon)
        self.nameToExpressionMetadataMap.put(name, expressionMetadata)
        return expressionMetadata
    

    def addStrExpression(self, name: str, fullname: str, description: str, group: str, smallicon: str) -> GDExpressionMetadata:
        from org.allbinary.gdevelop.extensions.builtin.metadata.GDExpressionMetadata import GDExpressionMetadata
        expressionMetadata: GDExpressionMetadata = GDExpressionMetadata(self.parameterFactory.STRING, self.extensionNamespace, name, fullname, description, group, smallicon)
        self.nameToStrExpressionMetadataMap.put(name, expressionMetadata)
        return expressionMetadata
    

    def addExpressionAndConditionAndAction(self, type_: str, name: str, fullname: str, descriptionSubject: str, sentenceName: str, group: str, icon: str) -> GDMultipleInstructionMetadata:
        from org.allbinary.gdevelop.extensions.builtin.metadata.GDMultipleInstructionMetadata import GDMultipleInstructionMetadata
        expression: GDExpressionMetadata = (self.addExpression(name, fullname, str(StringBuilder().append(GDBehaviorMetadata.RETURN_).append(descriptionSubject).append(self.commonSeps.PERIOD)), group, icon) if (type_ == self.parameterFactory.NUMBER) else self.addStrExpression(name, fullname, str(StringBuilder().append(GDBehaviorMetadata.RETURN_).append(descriptionSubject).append(self.commonSeps.PERIOD)), group, icon))
        conditionInstructionMetadata: GDInstructionMetadata = self.addScopedCondition(name, fullname, str(StringBuilder().append(GDBehaviorMetadata.COMPARE_).append(descriptionSubject).append(self.commonSeps.PERIOD)), sentenceName, group, icon, icon)
        actionInstructionMetadata: GDInstructionMetadata = self.addScopedAction("Set" + (name if name is not None else "null"), fullname, str(StringBuilder().append(GDBehaviorMetadata.COMPARE_).append(descriptionSubject).append(self.commonSeps.PERIOD)), sentenceName, group, icon, icon)
        return GDMultipleInstructionMetadata(expression, conditionInstructionMetadata, actionInstructionMetadata)
    

    def getName(self) -> str:
        return self.behavior.type_
# from org.allbinary.gdevelop.extensions.GDPlatformExtension import GDPlatformExtension
# from org.allbinary.gdevelop.project.GDProjectBehavior import GDProjectBehavior
# from org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData import GDProjectBehaviorsSharedData
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.util.ABHashMap import ABHashMap
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
from org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterFactory import GDParameterFactory


