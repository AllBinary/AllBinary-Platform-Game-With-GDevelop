# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.gdevelop.json.resource

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/gdevelop/json/resource/GDResource"

module ::Org; module Allbinary; module Gdevelop; module Json; module Resource

class GDJsonResource < GDResource
    attr_accessor :disablePreload

    def jfields_org_allbinary_gdevelop_json_resource_GDJsonResource
        @disablePreload = false unless instance_variable_defined?(:@disablePreload)
    end
    

    def initialize(kind, jsonObject)
        super(kind, jsonObject)
        jfields_org_allbinary_gdevelop_json_resource_GDJsonResource
        gdProjectStrings = ::Org::Allbinary::Gdevelop::Json::GDProjectStrings.getInstance()
        @disablePreload = jsonObject.getBoolean(gdProjectStrings.DISABLE_PRELOAD)
    end
end

module ::Org; module Allbinary; module Gdevelop; module Json; autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false); end; end; end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end

end; end; end; end; end

