# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.layer.special

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer; module Special

class TempGameLayerUtil
    attr_accessor :gameLayerArray

    def jfields_org_allbinary_game_layer_special_TempGameLayerUtil
        @gameLayerArray = Array.new(5, nil)
    end

    def initialize
        jfields_org_allbinary_game_layer_special_TempGameLayerUtil
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layer_special_TempGameLayerUtil_instance
    end
    

    def clear()
        index = 0
        while index < 5
            @gameLayerArray[index] = nil
            index += 1
        end
    end
    

    def clear2()
        self.clear()
    end

    def self.instance()
        TempGameLayerUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layer_special_TempGameLayerUtil_instance) ? @@jfields_org_allbinary_game_layer_special_TempGameLayerUtil_instance : nil
    end

    def self.instance=(value)
        TempGameLayerUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layer_special_TempGameLayerUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layer_special_TempGameLayerUtil_instance = TempGameLayerUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            TempGameLayerUtil.java_static_fields
            return TempGameLayerUtil.const_get(name, false) if TempGameLayerUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Game; module Layer; autoload :CollidableCompositeLayer, "org/allbinary/game/layer/CollidableCompositeLayer" unless const_defined?(:CollidableCompositeLayer, false); end; end; end; end

begin
    TempGameLayerUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

