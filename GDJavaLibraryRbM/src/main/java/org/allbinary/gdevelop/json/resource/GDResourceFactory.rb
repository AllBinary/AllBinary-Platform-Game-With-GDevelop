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

module ::Org; module Allbinary; module Gdevelop; module Json; module Resource

class GDResourceFactory
    attr_accessor :logUtil, :KIND, :IMAGE, :AUDIO, :ATLAS, :SPINE, :MODEL_3D, :FONT, :VIDEO, :JSON, :BITMAP_FONT, :TILE_MAP, :TILE_SET

    def jfields_org_allbinary_gdevelop_json_resource_GDResourceFactory
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @KIND = "kind"
        @IMAGE = "image"
        @AUDIO = "audio"
        @ATLAS = "atlas"
        @SPINE = "spine"
        @MODEL_3D = "model3D"
        @FONT = "font"
        @VIDEO = "video"
        @JSON = "json"
        @BITMAP_FONT = "bitmapFont"
        @TILE_MAP = "tilemap"
        @TILE_SET = "tileset"
    end

    def initialize
        jfields_org_allbinary_gdevelop_json_resource_GDResourceFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_gdevelop_json_resource_GDResourceFactory_instance
    end
    

    def get(kind)
        if (@ATLAS == kind)
            return @ATLAS
        end
        if (@SPINE == kind)
            return @SPINE
        end
        if (@MODEL_3D == kind)
            return @MODEL_3D
        end
        if (kind <=> @IMAGE) == 0
            return @IMAGE
        elsif (kind <=> @AUDIO) == 0
            return @AUDIO
        elsif (kind <=> @FONT) == 0
            return @FONT
        elsif (kind <=> @VIDEO) == 0
            return @VIDEO
        elsif (kind <=> @JSON) == 0
            return @JSON
        elsif (kind <=> @TILE_MAP) == 0
            return @TILE_MAP
        elsif (kind <=> @TILE_SET) == 0
            return @TILE_SET
        elsif (kind <=> @BITMAP_FONT) == 0
            return @BITMAP_FONT
        else
            commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
            @logUtil.putF(kind, self, commonStrings.CONSTRUCTOR)
            raise RuntimeError.new(kind)
        end
    end
    

    def create(jsonObject)
        kind = self.get(jsonObject.getString(@KIND))
        if kind == @ATLAS || kind == @SPINE || kind == @MODEL_3D
            return GDResource.new(kind, jsonObject)
        end
        if kind == @IMAGE
            return GDImageResource.new(kind, jsonObject)
        elsif kind == @AUDIO
            return GDAudioResource.new(kind, jsonObject)
        elsif kind == @FONT
            return GDFontResource.new(kind, jsonObject)
        elsif kind == @VIDEO
            return GDVideoResource.new(kind, jsonObject)
        elsif kind == @JSON
            return GDJsonResource.new(kind, jsonObject)
        elsif kind == @TILE_MAP
            return GDJsonResource.new(kind, jsonObject)
        elsif kind == @TILE_SET
            return GDJsonResource.new(kind, jsonObject)
        elsif kind == @BITMAP_FONT
            return GDBitmapFontResource.new(kind, jsonObject)
        else
            raise RuntimeError.new(kind)
        end
    end

    def self.instance()
        GDResourceFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_gdevelop_json_resource_GDResourceFactory_instance) ? @@jfields_org_allbinary_gdevelop_json_resource_GDResourceFactory_instance : nil
    end

    def self.instance=(value)
        GDResourceFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_gdevelop_json_resource_GDResourceFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_gdevelop_json_resource_GDResourceFactory_instance = GDResourceFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDResourceFactory.java_static_fields
            return GDResourceFactory.const_get(name, false) if GDResourceFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Gdevelop; module Json; autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end
autoload :GDAudioResource, "org/allbinary/gdevelop/json/resource/GDAudioResource" unless const_defined?(:GDAudioResource, false)
autoload :GDBitmapFontResource, "org/allbinary/gdevelop/json/resource/GDBitmapFontResource" unless const_defined?(:GDBitmapFontResource, false)
autoload :GDFontResource, "org/allbinary/gdevelop/json/resource/GDFontResource" unless const_defined?(:GDFontResource, false)
autoload :GDImageResource, "org/allbinary/gdevelop/json/resource/GDImageResource" unless const_defined?(:GDImageResource, false)
autoload :GDJsonResource, "org/allbinary/gdevelop/json/resource/GDJsonResource" unless const_defined?(:GDJsonResource, false)
autoload :GDResource, "org/allbinary/gdevelop/json/resource/GDResource" unless const_defined?(:GDResource, false)
autoload :GDVideoResource, "org/allbinary/gdevelop/json/resource/GDVideoResource" unless const_defined?(:GDVideoResource, false)

begin
    GDResourceFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

