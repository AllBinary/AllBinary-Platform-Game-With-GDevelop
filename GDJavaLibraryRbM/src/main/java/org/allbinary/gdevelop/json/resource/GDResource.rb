# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.gdevelop.json.resource

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Gdevelop; module Json; module Resource

class GDResource
    attr_accessor :kind, :name, :metadata, :originName, :originIdentifier, :userAdded, :fileAsString

    def jfields_org_allbinary_gdevelop_json_resource_GDResource
        @kind = nil unless instance_variable_defined?(:@kind)
        @name = nil unless instance_variable_defined?(:@name)
        @metadata = nil unless instance_variable_defined?(:@metadata)
        @originName = nil unless instance_variable_defined?(:@originName)
        @originIdentifier = nil unless instance_variable_defined?(:@originIdentifier)
        @userAdded = false unless instance_variable_defined?(:@userAdded)
        @fileAsString = nil unless instance_variable_defined?(:@fileAsString)
    end
    

    def initialize(kind, jsonObject)
        jfields_org_allbinary_gdevelop_json_resource_GDResource
        gdProjectStrings = ::Org::Allbinary::Gdevelop::Json::GDProjectStrings.getInstance()
        @kind = kind
        @name = jsonObject.getString(gdProjectStrings.NAME)
        @metadata = jsonObject.getString(gdProjectStrings.METADATA)
        @userAdded = jsonObject.getBoolean(gdProjectStrings.USER_ADDED)
        if jsonObject.has(gdProjectStrings.ORIGIN)
            originJSONObject = jsonObject.getJSONObject(gdProjectStrings.ORIGIN)
            @originName = originJSONObject.getString(gdProjectStrings.NAME)
            @originIdentifier = originJSONObject.getString(gdProjectStrings.IDENTIFIER)
        else
            @originName = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().NULL_STRING
            @originIdentifier = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().NULL_STRING
        end
        @fileAsString = jsonObject.getString(gdProjectStrings.FILE)
    end
end

module ::Org; module Allbinary; module Gdevelop; module Json; autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end

end; end; end; end; end

