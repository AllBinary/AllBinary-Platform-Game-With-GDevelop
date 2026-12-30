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

class GDAudioResource < GDResource
    attr_accessor :preloadAsSound, :preloadAsMusic

    def jfields_org_allbinary_gdevelop_json_resource_GDAudioResource
        @preloadAsSound = false unless instance_variable_defined?(:@preloadAsSound)
        @preloadAsMusic = false unless instance_variable_defined?(:@preloadAsMusic)
    end
    

    def initialize(kind, jsonObject)
        super(kind, jsonObject)
        jfields_org_allbinary_gdevelop_json_resource_GDAudioResource
        gdProjectStrings = ::Org::Allbinary::Gdevelop::Json::GDProjectStrings.getInstance()
        @preloadAsSound = jsonObject.has(gdProjectStrings.PRELOAD_AS_SOUND) && jsonObject.getBoolean(gdProjectStrings.PRELOAD_AS_SOUND)
        @preloadAsMusic = jsonObject.has(gdProjectStrings.PRELOAD_AS_MUSIC) && jsonObject.getBoolean(gdProjectStrings.PRELOAD_AS_MUSIC)
    end
end

module ::Org; module Allbinary; module Gdevelop; module Json; autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false); end; end; end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end

end; end; end; end; end

