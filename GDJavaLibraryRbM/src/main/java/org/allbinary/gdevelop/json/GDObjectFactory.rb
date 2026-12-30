# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.gdevelop.json

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Gdevelop; module Json

class GDObjectFactory
    attr_accessor :SPRITE, :TILE_MAP, :PARTICLE_SYSTEM_PARTICLE_EMITTER

    def jfields_org_allbinary_gdevelop_json_GDObjectFactory
        @SPRITE = "Sprite"
        @TILE_MAP = "TileMap::TileMap"
        @PARTICLE_SYSTEM_PARTICLE_EMITTER = "ParticleSystem::ParticleEmitter"
    end

    def initialize
        jfields_org_allbinary_gdevelop_json_GDObjectFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_gdevelop_json_GDObjectFactory_instance
    end
    

    def create(jsonObject)
        gdProjectStrings = GDProjectStrings.getInstance()
        type = jsonObject.getString(gdProjectStrings.TYPE)
        if (type <=> @SPRITE) == 0
            return ::Org::Allbinary::Gdevelop::Extensions::Builtin::Sprite::GDSpriteObject.new(@SPRITE, jsonObject)
        elsif (type <=> @PARTICLE_SYSTEM_PARTICLE_EMITTER) == 0
            return ::Org::Allbinary::Gdevelop::Extensions::Builtin::Sprite::GDParticleSystemParticleEmitterObject.new(@PARTICLE_SYSTEM_PARTICLE_EMITTER, jsonObject)
        elsif (type <=> @TILE_MAP) == 0
            return ::Org::Allbinary::Gdevelop::Extensions::Builtin::Sprite::GDTileMapObject.new(@TILE_MAP, jsonObject)
        else
            return GDObject.new(type, jsonObject)
        end
    end

    def self.instance()
        GDObjectFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_gdevelop_json_GDObjectFactory_instance) ? @@jfields_org_allbinary_gdevelop_json_GDObjectFactory_instance : nil
    end

    def self.instance=(value)
        GDObjectFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_gdevelop_json_GDObjectFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_gdevelop_json_GDObjectFactory_instance = GDObjectFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDObjectFactory.java_static_fields
            return GDObjectFactory.const_get(name, false) if GDObjectFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Gdevelop; module Extensions; module Builtin; module Sprite; autoload :GDParticleSystemParticleEmitterObject, "org/allbinary/gdevelop/extensions/builtin/sprite/GDParticleSystemParticleEmitterObject" unless const_defined?(:GDParticleSystemParticleEmitterObject, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Gdevelop; module Extensions; module Builtin; module Sprite; autoload :GDSpriteObject, "org/allbinary/gdevelop/extensions/builtin/sprite/GDSpriteObject" unless const_defined?(:GDSpriteObject, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Gdevelop; module Extensions; module Builtin; module Sprite; autoload :GDTileMapObject, "org/allbinary/gdevelop/extensions/builtin/sprite/GDTileMapObject" unless const_defined?(:GDTileMapObject, false); end; end; end; end; end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end
autoload :GDObject, "org/allbinary/gdevelop/json/GDObject" unless const_defined?(:GDObject, false)
autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false)

begin
    GDObjectFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

