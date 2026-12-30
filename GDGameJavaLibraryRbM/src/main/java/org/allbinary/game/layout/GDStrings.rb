# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.layout

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layout

class GDStrings
    attr_accessor :CANVAS_NEW, :SCENE_NEW, :LONG_RUNNING_WHILE_LOOP

    def jfields_org_allbinary_game_layout_GDStrings
        @CANVAS_NEW = "Canvas is to new to process this action: "
        @SCENE_NEW = "Scene is to new to process this action: "
        @LONG_RUNNING_WHILE_LOOP = " Long Running While Loop: "
    end

    def initialize
        jfields_org_allbinary_game_layout_GDStrings
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layout_GDStrings_instance
    end

    def self.instance()
        GDStrings.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layout_GDStrings_instance) ? @@jfields_org_allbinary_game_layout_GDStrings_instance : nil
    end

    def self.instance=(value)
        GDStrings.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layout_GDStrings_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layout_GDStrings_instance = GDStrings.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDStrings.java_static_fields
            return GDStrings.const_get(name, false) if GDStrings.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    GDStrings.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

