# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDMultipleInstructionMetadata:

    def _init_fields(self) -> None:
        if "expression" not in vars(self): self.expression: GDExpressionMetadata = None
        if "conditionInstructionMetadata" not in vars(self): self.conditionInstructionMetadata: GDInstructionMetadata = None
        if "actionInstructionMetadata" not in vars(self): self.actionInstructionMetadata: GDInstructionMetadata = None
    

    def __init__(self, expression: GDExpressionMetadata, conditionInstructionMetadata: GDInstructionMetadata, actionInstructionMetadata: GDInstructionMetadata) -> None:
        __class__._init_fields(self)
        self.expression = expression
        self.conditionInstructionMetadata = conditionInstructionMetadata
        self.actionInstructionMetadata = actionInstructionMetadata
    

    def addParameter(self, type_: str, label: str, optionalObjectType: str, parameterIsOptional: bool) -> GDMultipleInstructionMetadata:
        self.expression.addParameter(type_, label, optionalObjectType, parameterIsOptional)
        self.conditionInstructionMetadata.addParameter(type_, label, optionalObjectType, parameterIsOptional)
        self.actionInstructionMetadata.addParameter(type_, label, optionalObjectType, parameterIsOptional)
        return self
    

    def useStandardParameters(self, type_: str) -> GDMultipleInstructionMetadata:
        self.conditionInstructionMetadata.useStandardRelationalOperatorParameters(type_)
        self.actionInstructionMetadata.useStandardOperatorParameters(type_)
        return self


