# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.gdevelop.json

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Gdevelop; module Json

class GDResourceFolder
    attr_accessor :logUtil, :name, :resourceList

    def jfields_org_allbinary_gdevelop_json_GDResourceFolder
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @name = nil unless instance_variable_defined?(:@name)
        @resourceList = ::Org::Allbinary::Util::BasicArrayListD.new()
    end
    

    def initialize(jsonObject)
        jfields_org_allbinary_gdevelop_json_GDResourceFolder
        gdProjectStrings = GDProjectStrings.getInstance()
        @name = jsonObject.getString(gdProjectStrings.NAME)
        jsonArray = jsonObject.getJSONArray(gdProjectStrings.RESOURCES)
        size = jsonArray.length()
        nextJSONObject = nil
        index = 0
        while index < size
            nextJSONObject = jsonArray.getJSONObject(index)
            @resourceList.add(nextJSONObject.getString(gdProjectStrings.NAME))
            index += 1
        end
        commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        @logUtil.putF((RESOURCES).java_text + (@resourceList.size()).to_s, self, commonStrings.CONSTRUCTOR)
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:RESOURCES, "Resources: ")
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:RESOURCES].include?(name)
            GDResourceFolder.java_static_fields
            return GDResourceFolder.const_get(name, false) if GDResourceFolder.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Json; autoload :JSONArray, "org/json/JSONArray" unless const_defined?(:JSONArray, false); end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end
autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false)

begin
    GDResourceFolder.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

