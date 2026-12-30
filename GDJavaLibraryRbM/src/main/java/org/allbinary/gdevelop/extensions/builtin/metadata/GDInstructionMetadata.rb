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
require "java/lang/JavaString"

module ::Org; module Allbinary; module Gdevelop; module Extensions; module Builtin; module Metadata

class GDInstructionMetadata
    attr_accessor :parameterFactory, :commonSeps, :stringUtil, :name, :fullname, :description, :sentence, :group, :icon, :smallIcon, :extensionNamespace, :helpPath, :canHaveSubInstructions, :isPrivate, :objectInstruction, :behaviorInstruction, :codeExtraInformation, :parameterList, :hidden, :usageComplexity

    def jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDInstructionMetadata
        @parameterFactory = GDParameterFactory.getInstance()
        @commonSeps = ::Org::Allbinary::StringPackage::CommonSeps.getInstance()
        @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        @name = nil unless instance_variable_defined?(:@name)
        @fullname = nil unless instance_variable_defined?(:@fullname)
        @description = nil unless instance_variable_defined?(:@description)
        @sentence = nil unless instance_variable_defined?(:@sentence)
        @group = nil unless instance_variable_defined?(:@group)
        @icon = nil unless instance_variable_defined?(:@icon)
        @smallIcon = nil unless instance_variable_defined?(:@smallIcon)
        @extensionNamespace = nil unless instance_variable_defined?(:@extensionNamespace)
        @helpPath = nil unless instance_variable_defined?(:@helpPath)
        @canHaveSubInstructions = false unless instance_variable_defined?(:@canHaveSubInstructions)
        @isPrivate = false unless instance_variable_defined?(:@isPrivate)
        @objectInstruction = false unless instance_variable_defined?(:@objectInstruction)
        @behaviorInstruction = false unless instance_variable_defined?(:@behaviorInstruction)
        @codeExtraInformation = GDExtraInformation.new()
        @parameterList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @hidden = false unless instance_variable_defined?(:@hidden)
        @usageComplexity = 5
    end
    

    def initialize(extensionNamespace, name, fullname, description, sentence, group, icon, smallIcon)
        jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDInstructionMetadata
        @extensionNamespace = extensionNamespace
        @name = name
        @fullname = fullname
        @description = description
        @sentence = sentence
        @group = group
        @icon = icon
        @smallIcon = smallIcon
        @helpPath = @stringUtil.EMPTY_STRING
        @canHaveSubInstructions = false
        @hidden = false
        @isPrivate = false
        @objectInstruction = false
        @behaviorInstruction = false
    end
    

    def addParameter(type, description, optionalObjectType, parameterIsOptional)
        supplementaryInformation = ((@parameterFactory.isObject(type) || @parameterFactory.isBehavior(type)) ? ((optionalObjectType.empty? ? @stringUtil.EMPTY_STRING : (@extensionNamespace).java_text + (optionalObjectType).java_text)) : optionalObjectType)
        parameterMetadata = GDParameterMetadata.new(type, supplementaryInformation, parameterIsOptional, description, false)
        @parameterList.add(parameterMetadata)
        return self
    end
    

    def addCodeOnlyParameter(type, supplementaryInformation)
        parameterMetadata = GDParameterMetadata.new(type, supplementaryInformation, false, @stringUtil.EMPTY_STRING, false)
        @parameterList.add(parameterMetadata)
        return self
    end
    

    def useStandardRelationalOperatorParameters(type)
        @codeExtraInformation.setManipulatedType(type)
        self.addParameter(@parameterFactory.RELATIONAL_OPERATOR, "Sign of the test", ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().NULL_STRING, false)
        self.addParameter((type == @parameterFactory.NUMBER ? @parameterFactory.EXPRESSION : type), "Value to compare", ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().NULL_STRING, false)
        operatorParamIndex = ((((@parameterList.size() - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        valueParamIndex = ((((@parameterList.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if @objectInstruction || @behaviorInstruction
            stringBuilder = ::Java::Lang::StringBuilder.new()
            stringBuilder.append(@sentence)
            stringBuilder.append(@@jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDInstructionMetadata__OF_PARAM0_)
            stringBuilder.append(@@jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDInstructionMetadata__PARAM)
            stringBuilder.append(operatorParamIndex)
            stringBuilder.append(@commonSeps.UNDERSCORE)
            stringBuilder.append(@commonSeps.SPACE)
            stringBuilder.append(@@jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDInstructionMetadata__PARAM)
            stringBuilder.append(valueParamIndex)
            stringBuilder.append(@commonSeps.UNDERSCORE)
            @sentence = stringBuilder.to_s
        else
            stringBuilder = ::Java::Lang::StringBuilder.new()
            stringBuilder.append(@sentence)
            stringBuilder.append(@commonSeps.SPACE)
            stringBuilder.append(@@jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDInstructionMetadata__PARAM)
            stringBuilder.append(operatorParamIndex)
            stringBuilder.append(@commonSeps.UNDERSCORE)
            stringBuilder.append(@commonSeps.SPACE)
            stringBuilder.append(@@jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDInstructionMetadata__PARAM)
            stringBuilder.append(valueParamIndex)
            stringBuilder.append(@commonSeps.UNDERSCORE)
            @sentence = stringBuilder.to_s
        end
        return self
    end
    

    def setParameterLongDescription(longDescription)
        if @parameterList.size() > 0
            gdParameterMetadata = @parameterList.get(((((@parameterList.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            gdParameterMetadata.setLongDescription(longDescription)
        end
        return self
    end
    

    def setDefaultValue(defaultValue)
        if @parameterList.size() > 0
            gdParameterMetadata = @parameterList.get(((((@parameterList.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            gdParameterMetadata.setDefaultValue(defaultValue)
        end
        return self
    end
    

    def setHidden()
        @hidden = true
        return self
    end
    

    def useStandardOperatorParameters(type)
        @codeExtraInformation.setManipulatedType(type)
        self.addParameter(@parameterFactory.OPERATOR, "Modification's sign", ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().NULL_STRING, false)
        self.addParameter((type == @parameterFactory.NUMBER ? @parameterFactory.EXPRESSION : type), "Value", ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().NULL_STRING, false)
        operatorParamIndex = ((((@parameterList.size() - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        valueParamIndex = ((((@parameterList.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if @objectInstruction || @behaviorInstruction
            stringBuilder = ::Java::Lang::StringBuilder.new()
            stringBuilder.append("Change ")
            stringBuilder.append(@sentence)
            stringBuilder.append(" of _PARAM0_: ")
            stringBuilder.append(@@jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDInstructionMetadata__PARAM)
            stringBuilder.append(operatorParamIndex)
            stringBuilder.append(@commonSeps.UNDERSCORE)
            stringBuilder.append(@commonSeps.SPACE)
            stringBuilder.append(@@jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDInstructionMetadata__PARAM)
            stringBuilder.append(valueParamIndex)
            stringBuilder.append(@commonSeps.UNDERSCORE)
            @sentence = stringBuilder.to_s
        else
            stringBuilder = ::Java::Lang::StringBuilder.new()
            stringBuilder.append("Change ")
            stringBuilder.append(@sentence)
            stringBuilder.append(": ")
            stringBuilder.append(@@jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDInstructionMetadata__PARAM)
            stringBuilder.append(operatorParamIndex)
            stringBuilder.append(@commonSeps.UNDERSCORE)
            stringBuilder.append(@commonSeps.SPACE)
            stringBuilder.append(@@jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDInstructionMetadata__PARAM)
            stringBuilder.append(valueParamIndex)
            stringBuilder.append(@commonSeps.UNDERSCORE)
            @sentence = stringBuilder.to_s
        end
        return self
    end
    

    def markAsSimple()
        @usageComplexity = 2
        return self
    end
    

    def markAsAdvanced()
        @usageComplexity = 7
        return self
    end
    

    def markAsComplex()
        @usageComplexity = 9
        return self
    end

    def self._PARAM()
        GDInstructionMetadata.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDInstructionMetadata__PARAM) ? @@jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDInstructionMetadata__PARAM : nil
    end

    def self._PARAM=(value)
        GDInstructionMetadata.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDInstructionMetadata__PARAM = value
    end

    def self._OF_PARAM0_()
        GDInstructionMetadata.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDInstructionMetadata__OF_PARAM0_) ? @@jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDInstructionMetadata__OF_PARAM0_ : nil
    end

    def self._OF_PARAM0_=(value)
        GDInstructionMetadata.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDInstructionMetadata__OF_PARAM0_ = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        @@jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDInstructionMetadata__PARAM = "_PARAM"
        @@jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDInstructionMetadata__OF_PARAM0_ = " of _PARAM0_ "
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDInstructionMetadata.java_static_fields
            return GDInstructionMetadata.const_get(name, false) if GDInstructionMetadata.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
autoload :GDExtraInformation, "org/allbinary/gdevelop/extensions/builtin/metadata/GDExtraInformation" unless const_defined?(:GDExtraInformation, false)
autoload :GDParameterFactory, "org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory" unless const_defined?(:GDParameterFactory, false)
autoload :GDParameterMetadata, "org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterMetadata" unless const_defined?(:GDParameterMetadata, false)

begin
    GDInstructionMetadata.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

