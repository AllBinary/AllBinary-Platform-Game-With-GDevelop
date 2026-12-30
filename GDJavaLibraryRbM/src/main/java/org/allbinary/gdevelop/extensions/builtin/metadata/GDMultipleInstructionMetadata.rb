# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.gdevelop.extensions.builtin.metadata

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Gdevelop; module Extensions; module Builtin; module Metadata

class GDMultipleInstructionMetadata
    attr_accessor :expression, :conditionInstructionMetadata, :actionInstructionMetadata

    def jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDMultipleInstructionMetadata
        @expression = nil unless instance_variable_defined?(:@expression)
        @conditionInstructionMetadata = nil unless instance_variable_defined?(:@conditionInstructionMetadata)
        @actionInstructionMetadata = nil unless instance_variable_defined?(:@actionInstructionMetadata)
    end
    

    def initialize(expression, conditionInstructionMetadata, actionInstructionMetadata)
        jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDMultipleInstructionMetadata
        @expression = expression
        @conditionInstructionMetadata = conditionInstructionMetadata
        @actionInstructionMetadata = actionInstructionMetadata
    end
    

    def addParameter(type, label, optionalObjectType, parameterIsOptional)
        @expression.addParameter(type, label, optionalObjectType, parameterIsOptional)
        @conditionInstructionMetadata.addParameter(type, label, optionalObjectType, parameterIsOptional)
        @actionInstructionMetadata.addParameter(type, label, optionalObjectType, parameterIsOptional)
        return self
    end
    

    def useStandardParameters(type)
        @conditionInstructionMetadata.useStandardRelationalOperatorParameters(type)
        @actionInstructionMetadata.useStandardOperatorParameters(type)
        return self
    end
end

autoload :GDExpressionMetadata, "org/allbinary/gdevelop/extensions/builtin/metadata/GDExpressionMetadata" unless const_defined?(:GDExpressionMetadata, false)
autoload :GDInstructionMetadata, "org/allbinary/gdevelop/extensions/builtin/metadata/GDInstructionMetadata" unless const_defined?(:GDInstructionMetadata, false)

end; end; end; end; end; end

