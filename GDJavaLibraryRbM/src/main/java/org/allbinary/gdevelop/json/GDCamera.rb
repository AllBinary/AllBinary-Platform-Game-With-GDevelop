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

class GDCamera
    attr_accessor :defaultSize, :defaultViewport, :x1, :y1, :x2, :y2, :width, :height

    def jfields_org_allbinary_gdevelop_json_GDCamera
        @defaultSize = false unless instance_variable_defined?(:@defaultSize)
        @defaultViewport = false unless instance_variable_defined?(:@defaultViewport)
        @x1 = 0.0 unless instance_variable_defined?(:@x1)
        @y1 = 0.0 unless instance_variable_defined?(:@y1)
        @x2 = 0.0 unless instance_variable_defined?(:@x2)
        @y2 = 0.0 unless instance_variable_defined?(:@y2)
        @width = 0.0 unless instance_variable_defined?(:@width)
        @height = 0.0 unless instance_variable_defined?(:@height)
    end
    

    def initialize(jsonObject)
        jfields_org_allbinary_gdevelop_json_GDCamera
        gdProjectStrings = GDProjectStrings.getInstance()
        @defaultSize = jsonObject.getBoolean(gdProjectStrings.DEFAULT_SIZE)
        @defaultViewport = jsonObject.getBoolean(gdProjectStrings.DEFAULT_VIEWPORT)
        @width = jsonObject.getDouble(gdProjectStrings.WIDTH)
        @height = jsonObject.getDouble(gdProjectStrings.HEIGHT)
        @x1 = jsonObject.getDouble(gdProjectStrings.VIEWPORT_LEFT)
        @y1 = jsonObject.getDouble(gdProjectStrings.VIEWPORT_TOP)
        @x2 = jsonObject.getDouble(gdProjectStrings.VIEWPORT_RIGHT)
        @y2 = jsonObject.getDouble(gdProjectStrings.VIEWPORT_BOTTOM)
    end
end

module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end
autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false)

end; end; end; end

