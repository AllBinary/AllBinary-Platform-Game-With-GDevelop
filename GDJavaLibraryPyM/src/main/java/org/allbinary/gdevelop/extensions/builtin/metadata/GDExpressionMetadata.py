# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDExpressionMetadata:

    def _init_fields(self) -> None:
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.parameterFactory: GDParameterFactory = GDParameterFactory.getInstance()
        if "returnType" not in vars(self): self.returnType: str = None
        if "fullname" not in vars(self): self.fullname: str = None
        if "description" not in vars(self): self.description: str = None
        if "group" not in vars(self): self.group: str = None
        if "smallIconFilename" not in vars(self): self.smallIconFilename: str = None
        if "extensionNamespace" not in vars(self): self.extensionNamespace: str = None
        if "isPrivate" not in vars(self): self.isPrivate: bool = False
        self.parameterMetadataList: BasicArrayList = BasicArrayListD()
        if "shown" not in vars(self): self.shown: bool = False
        self.helpPath: str = StringUtil.getInstance().EMPTY_STRING
    

    def __init__(self, returnType: str, extensionNamespace: str, name: str, fullname: str, description: str, group: str, smallicon: str) -> None:
        __class__._init_fields(self)
        self.returnType = returnType
        self.extensionNamespace = extensionNamespace
        self.fullname = fullname
        self.description = description
        self.group = group
        self.shown = True
        self.smallIconFilename = smallicon
        self.isPrivate = False
    

    def addParameter(self, type_: str, description: str, optionalObjectType: str, parameterIsOptional: bool) -> GDExpressionMetadata:
        from org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterMetadata import GDParameterMetadata
        supplementaryInformation: str = (((self.stringUtil.EMPTY_STRING if java_predicate(optionalObjectType, "isEmpty") else (self.extensionNamespace if self.extensionNamespace is not None else "null") + (optionalObjectType if optionalObjectType is not None else "null"))) if (self.parameterFactory.isObject(type_) or self.parameterFactory.isBehavior(type_)) else optionalObjectType)
        parameterMetadata: GDParameterMetadata = GDParameterMetadata(type_, supplementaryInformation, parameterIsOptional, description, False)
        self.parameterMetadataList.add(parameterMetadata)
        return self
    

    def addCodeOnlyParameter(self, type_: str, supplementaryInformation: str) -> GDExpressionMetadata:
        from org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterMetadata import GDParameterMetadata
        parameterMetadata: GDParameterMetadata = GDParameterMetadata(type_, supplementaryInformation, False, self.stringUtil.EMPTY_STRING, True)
        self.parameterMetadataList.add(parameterMetadata)
        return self
    

    def setHidden(self) -> GDExpressionMetadata:
        self.shown = False
        return self
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
from org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterFactory import GDParameterFactory


