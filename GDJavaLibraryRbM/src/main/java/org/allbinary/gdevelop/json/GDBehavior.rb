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

class GDBehavior
    attr_accessor :name, :type, :jsonObject

    def jfields_org_allbinary_gdevelop_json_GDBehavior
        @name = nil unless instance_variable_defined?(:@name)
        @type = nil unless instance_variable_defined?(:@type)
        @jsonObject = nil unless instance_variable_defined?(:@jsonObject)
    end
    

    def initialize(jsonObject)
        jfields_org_allbinary_gdevelop_json_GDBehavior
        gdProjectStrings = GDProjectStrings.getInstance()
        @type = jsonObject.getString(gdProjectStrings.TYPE)
        @name = jsonObject.getString(gdProjectStrings.NAME)
        @jsonObject = jsonObject
    end
end

module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end
autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false)

end; end; end; end

