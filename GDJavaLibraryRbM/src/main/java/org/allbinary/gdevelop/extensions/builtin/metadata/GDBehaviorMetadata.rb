# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.gdevelop.extensions.builtin.metadata

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"
require "java/lang/JavaString"

module ::Org; module Allbinary; module Gdevelop; module Extensions; module Builtin; module Metadata

class GDBehaviorMetadata
    attr_accessor :commonSeps, :parameterFactory, :extensionNamespace, :aname, :fullname, :defaultName, :description, :group, :icon24x24, :className, :behavior, :behaviorsSharedData, :conditionInstructionMetadataList, :actionInstructionMetadataList, :nameToConditionInstructionMetadataMap, :nameToActionInstructionMetadataMap, :nameToExpressionMetadataMap, :nameToStrExpressionMetadataMap

    def jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDBehaviorMetadata
        @commonSeps = ::Org::Allbinary::StringPackage::CommonSeps.getInstance()
        @parameterFactory = GDParameterFactory.getInstance()
        @extensionNamespace = nil unless instance_variable_defined?(:@extensionNamespace)
        @aname = nil unless instance_variable_defined?(:@aname)
        @fullname = nil unless instance_variable_defined?(:@fullname)
        @defaultName = nil unless instance_variable_defined?(:@defaultName)
        @description = nil unless instance_variable_defined?(:@description)
        @group = nil unless instance_variable_defined?(:@group)
        @icon24x24 = nil unless instance_variable_defined?(:@icon24x24)
        @className = nil unless instance_variable_defined?(:@className)
        @behavior = nil unless instance_variable_defined?(:@behavior)
        @behaviorsSharedData = nil unless instance_variable_defined?(:@behaviorsSharedData)
        @conditionInstructionMetadataList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @actionInstructionMetadataList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @nameToConditionInstructionMetadataMap = ::Org::Allbinary::Util::ABHashMap.new()
        @nameToActionInstructionMetadataMap = ::Org::Allbinary::Util::ABHashMap.new()
        @nameToExpressionMetadataMap = ::Org::Allbinary::Util::ABHashMap.new()
        @nameToStrExpressionMetadataMap = ::Org::Allbinary::Util::ABHashMap.new()
    end
    

    def initialize(extensionNamespace, name, fullname, defaultName, description, group, icon24x24, className, behavior, behaviorsSharedData)
        jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDBehaviorMetadata
        @extensionNamespace = extensionNamespace
        @aname = name
        @fullname = fullname
        @defaultName = defaultName
        @description = description
        @group = group
        @icon24x24 = icon24x24
        @className = className
        @behavior = behavior
        @behaviorsSharedData = behaviorsSharedData
    end
    

    def addCondition(name, fullname, description, sentence, group, icon, smallicon)
        nameWithNamespace = (@extensionNamespace.empty? ? name : (@extensionNamespace).java_text + (name).java_text)
        instructionMetadata = GDInstructionMetadata.new(@extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
        @conditionInstructionMetadataList.add(instructionMetadata)
        return instructionMetadata
    end
    

    def addAction(name, fullname, description, sentence, group, icon, smallicon)
        nameWithNamespace = (@extensionNamespace.empty? ? name : (@extensionNamespace).java_text + (name).java_text)
        instructionMetadata = GDInstructionMetadata.new(@extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
        @actionInstructionMetadataList.add(instructionMetadata)
        return instructionMetadata
    end
    

    def addScopedCondition(name, fullname, description, sentence, group, icon, smallicon)
        nameWithNamespace = ::Java::Lang::StringBuilder.new().append(self.getName()).append(::Org::Allbinary::Gdevelop::Extensions::GDPlatformExtension.getInstance().NAMESPACE_SEP).append(name).to_s
        instructionMetadata = GDInstructionMetadata.new(@extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
        @nameToConditionInstructionMetadataMap.put(nameWithNamespace, instructionMetadata)
        return instructionMetadata
    end
    

    def addScopedAction(name, fullname, description, sentence, group, icon, smallicon)
        nameWithNamespace = ::Java::Lang::StringBuilder.new().append(self.getName()).append(::Org::Allbinary::Gdevelop::Extensions::GDPlatformExtension.getInstance().NAMESPACE_SEP).append(name).to_s
        instructionMetadata = GDInstructionMetadata.new(@extensionNamespace, nameWithNamespace, fullname, description, sentence, group, icon, smallicon)
        @nameToActionInstructionMetadataMap.put(nameWithNamespace, instructionMetadata)
        return instructionMetadata
    end
    

    def addExpression(name, fullname, description, group, smallicon)
        expressionMetadata = GDExpressionMetadata.new(@parameterFactory.NUMBER, @extensionNamespace, name, fullname, description, group, smallicon)
        @nameToExpressionMetadataMap.put(name, expressionMetadata)
        return expressionMetadata
    end
    

    def addStrExpression(name, fullname, description, group, smallicon)
        expressionMetadata = GDExpressionMetadata.new(@parameterFactory.STRING, @extensionNamespace, name, fullname, description, group, smallicon)
        @nameToStrExpressionMetadataMap.put(name, expressionMetadata)
        return expressionMetadata
    end
    

    def addExpressionAndConditionAndAction(type, name, fullname, descriptionSubject, sentenceName, group, icon)
        expression = ((type == @parameterFactory.NUMBER) ? self.addExpression(name, fullname, ::Java::Lang::StringBuilder.new().append(RETURN_).append(descriptionSubject).append(@commonSeps.PERIOD).to_s, group, icon) : self.addStrExpression(name, fullname, ::Java::Lang::StringBuilder.new().append(RETURN_).append(descriptionSubject).append(@commonSeps.PERIOD).to_s, group, icon))
        conditionInstructionMetadata = self.addScopedCondition(name, fullname, ::Java::Lang::StringBuilder.new().append(COMPARE_).append(descriptionSubject).append(@commonSeps.PERIOD).to_s, sentenceName, group, icon, icon)
        actionInstructionMetadata = self.addScopedAction("Set" + (name).java_text, fullname, ::Java::Lang::StringBuilder.new().append(COMPARE_).append(descriptionSubject).append(@commonSeps.PERIOD).to_s, sentenceName, group, icon, icon)
        return GDMultipleInstructionMetadata.new(expression, conditionInstructionMetadata, actionInstructionMetadata)
    end
    

    def getName()
        return @behavior.type
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:RETURN_, "Return ")
        const_set(:COMPARE_, "Compare ")
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:RETURN_, :COMPARE_].include?(name)
            GDBehaviorMetadata.java_static_fields
            return GDBehaviorMetadata.const_get(name, false) if GDBehaviorMetadata.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Gdevelop; module Extensions; autoload :GDPlatformExtension, "org/allbinary/gdevelop/extensions/GDPlatformExtension" unless const_defined?(:GDPlatformExtension, false); end; end; end; end
module ::Org; module Allbinary; module Gdevelop; module Project; autoload :GDProjectBehavior, "org/allbinary/gdevelop/project/GDProjectBehavior" unless const_defined?(:GDProjectBehavior, false); end; end; end; end
module ::Org; module Allbinary; module Gdevelop; module Project; autoload :GDProjectBehaviorsSharedData, "org/allbinary/gdevelop/project/GDProjectBehaviorsSharedData" unless const_defined?(:GDProjectBehaviorsSharedData, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ABHashMap, "org/allbinary/util/ABHashMap" unless const_defined?(:ABHashMap, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
autoload :GDExpressionMetadata, "org/allbinary/gdevelop/extensions/builtin/metadata/GDExpressionMetadata" unless const_defined?(:GDExpressionMetadata, false)
autoload :GDInstructionMetadata, "org/allbinary/gdevelop/extensions/builtin/metadata/GDInstructionMetadata" unless const_defined?(:GDInstructionMetadata, false)
autoload :GDMultipleInstructionMetadata, "org/allbinary/gdevelop/extensions/builtin/metadata/GDMultipleInstructionMetadata" unless const_defined?(:GDMultipleInstructionMetadata, false)
autoload :GDParameterFactory, "org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory" unless const_defined?(:GDParameterFactory, false)

begin
    GDBehaviorMetadata.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

