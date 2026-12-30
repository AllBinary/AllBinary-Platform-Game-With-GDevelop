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

class GDExtraInformation
    attr_accessor :type

    def jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDExtraInformation
        @type = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().NULL_STRING
    end

    def initialize
        jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDExtraInformation
    end
    

    def setManipulatedType(type)
        @type = type
    end
end

module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end

end; end; end; end; end; end

