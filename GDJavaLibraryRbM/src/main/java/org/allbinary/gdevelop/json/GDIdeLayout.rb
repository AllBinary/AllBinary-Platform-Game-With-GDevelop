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

class GDIdeLayout
    attr_accessor :editorSettings, :objectsGroups

    def jfields_org_allbinary_gdevelop_json_GDIdeLayout
        @editorSettings = nil unless instance_variable_defined?(:@editorSettings)
        @objectsGroups = nil unless instance_variable_defined?(:@objectsGroups)
    end
    

    def initialize(jsonObject)
        jfields_org_allbinary_gdevelop_json_GDIdeLayout
        gdProjectStrings = GDProjectStrings.getInstance()
        @editorSettings = GDEditorSettings.new(jsonObject.getJSONObject(gdProjectStrings.EDITOR_SETTINGS))
        @objectsGroups = jsonObject.getJSONArray(gdProjectStrings.OBJECT_GROUPS)
    end
end

module ::Org; module Json; autoload :JSONArray, "org/json/JSONArray" unless const_defined?(:JSONArray, false); end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end
autoload :GDEditorSettings, "org/allbinary/gdevelop/json/GDEditorSettings" unless const_defined?(:GDEditorSettings, false)
autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false)

end; end; end; end

