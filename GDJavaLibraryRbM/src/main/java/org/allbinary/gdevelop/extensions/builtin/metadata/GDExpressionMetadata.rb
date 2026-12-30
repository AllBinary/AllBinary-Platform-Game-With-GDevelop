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

class GDExpressionMetadata
    attr_accessor :stringUtil, :parameterFactory, :returnType, :fullname, :description, :group, :smallIconFilename, :extensionNamespace, :isPrivate, :parameterMetadataList, :shown, :helpPath

    def jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDExpressionMetadata
        @stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        @parameterFactory = GDParameterFactory.getInstance()
        @returnType = nil unless instance_variable_defined?(:@returnType)
        @fullname = nil unless instance_variable_defined?(:@fullname)
        @description = nil unless instance_variable_defined?(:@description)
        @group = nil unless instance_variable_defined?(:@group)
        @smallIconFilename = nil unless instance_variable_defined?(:@smallIconFilename)
        @extensionNamespace = nil unless instance_variable_defined?(:@extensionNamespace)
        @isPrivate = false unless instance_variable_defined?(:@isPrivate)
        @parameterMetadataList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @shown = false unless instance_variable_defined?(:@shown)
        @helpPath = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
    end
    

    def initialize(returnType, extensionNamespace, name, fullname, description, group, smallicon)
        jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDExpressionMetadata
        @returnType = returnType
        @extensionNamespace = extensionNamespace
        @fullname = fullname
        @description = description
        @group = group
        @shown = true
        @smallIconFilename = smallicon
        @isPrivate = false
    end
    

    def addParameter(type, description, optionalObjectType, parameterIsOptional)
        supplementaryInformation = ((@parameterFactory.isObject(type) || @parameterFactory.isBehavior(type)) ? ((optionalObjectType.empty? ? @stringUtil.EMPTY_STRING : (@extensionNamespace).java_text + (optionalObjectType).java_text)) : optionalObjectType)
        parameterMetadata = GDParameterMetadata.new(type, supplementaryInformation, parameterIsOptional, description, false)
        @parameterMetadataList.add(parameterMetadata)
        return self
    end
    

    def addCodeOnlyParameter(type, supplementaryInformation)
        parameterMetadata = GDParameterMetadata.new(type, supplementaryInformation, false, @stringUtil.EMPTY_STRING, true)
        @parameterMetadataList.add(parameterMetadata)
        return self
    end
    

    def setHidden()
        @shown = false
        return self
    end
end

module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
autoload :GDParameterFactory, "org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory" unless const_defined?(:GDParameterFactory, false)
autoload :GDParameterMetadata, "org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterMetadata" unless const_defined?(:GDParameterMetadata, false)

end; end; end; end; end; end

