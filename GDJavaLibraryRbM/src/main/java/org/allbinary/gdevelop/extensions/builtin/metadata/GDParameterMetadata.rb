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

class GDParameterMetadata
    attr_accessor :type, :supplementaryInformation, :optional, :description, :codeOnly, :longDescription, :defaultValue, :name

    def jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDParameterMetadata
        @type = nil unless instance_variable_defined?(:@type)
        @supplementaryInformation = nil unless instance_variable_defined?(:@supplementaryInformation)
        @optional = false unless instance_variable_defined?(:@optional)
        @description = nil unless instance_variable_defined?(:@description)
        @codeOnly = false unless instance_variable_defined?(:@codeOnly)
        @longDescription = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
        @defaultValue = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
        @name = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
    end
    

    def initialize(type, supplementaryInformation, optional, description, codeOnly)
        jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDParameterMetadata
        @type = type
        @supplementaryInformation = supplementaryInformation
        @optional = optional
        @description = description
        @codeOnly = codeOnly
    end
    

    def setLongDescription(longDescription)
        @longDescription = longDescription
        return self
    end
    

    def setDefaultValue(defaultValue)
        @defaultValue = defaultValue
        return self
    end
end

module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end

end; end; end; end; end; end

