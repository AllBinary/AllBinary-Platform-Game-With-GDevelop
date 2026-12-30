#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#   
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer

class GDGameLayerStrings
    attr_accessor :ADD_FORCE_AL, :LENGTH, :MULTIPLE_TIMES

    def jfields_org_allbinary_game_layer_GDGameLayerStrings
        @ADD_FORCE_AL = "AddForceUsingPolarCoordinates"
        @LENGTH = "length: "
        @MULTIPLE_TIMES = "Attempting to add to cache more than 1 time: "
    end

    def initialize
        jfields_org_allbinary_game_layer_GDGameLayerStrings
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layer_GDGameLayerStrings_instance
    end

    def self.instance()
        GDGameLayerStrings.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layer_GDGameLayerStrings_instance) ? @@jfields_org_allbinary_game_layer_GDGameLayerStrings_instance : nil
    end

    def self.instance=(value)
        GDGameLayerStrings.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layer_GDGameLayerStrings_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layer_GDGameLayerStrings_instance = GDGameLayerStrings.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDGameLayerStrings.java_static_fields
            return GDGameLayerStrings.const_get(name, false) if GDGameLayerStrings.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    GDGameLayerStrings.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

