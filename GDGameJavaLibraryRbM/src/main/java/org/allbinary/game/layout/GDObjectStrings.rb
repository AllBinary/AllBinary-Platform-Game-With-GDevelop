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
# package org.allbinary.game.layout

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layout

class GDObjectStrings
    attr_accessor :GDOBJECT, :NAME, :GD_GAME_LAYER_WAS_NULL, :CALLING_GDNODE

    def jfields_org_allbinary_game_layout_GDObjectStrings
        @GDOBJECT = "GDObject"
        @NAME = "name"
        @GD_GAME_LAYER_WAS_NULL = "GDGameLayer was null"
        @CALLING_GDNODE = " calling GDNode: "
    end

    def initialize
        jfields_org_allbinary_game_layout_GDObjectStrings
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layout_GDObjectStrings_instance
    end

    def self.instance()
        GDObjectStrings.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layout_GDObjectStrings_instance) ? @@jfields_org_allbinary_game_layout_GDObjectStrings_instance : nil
    end

    def self.instance=(value)
        GDObjectStrings.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layout_GDObjectStrings_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layout_GDObjectStrings_instance = GDObjectStrings.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDObjectStrings.java_static_fields
            return GDObjectStrings.const_get(name, false) if GDObjectStrings.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    GDObjectStrings.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

