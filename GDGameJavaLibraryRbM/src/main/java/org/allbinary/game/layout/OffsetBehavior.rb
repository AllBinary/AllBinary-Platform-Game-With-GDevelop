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
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/layout/BaseOffsetBehavior"

module ::Org; module Allbinary; module Game; module Layout

class OffsetBehavior < BaseOffsetBehavior
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layout_OffsetBehavior_instance
    end
    

    def PointX(value)
        return value
    end
    java_overload :PointX, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def PointY(value)
        return value
    end
    java_overload :PointY, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end

    def self.instance()
        OffsetBehavior.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layout_OffsetBehavior_instance) ? @@jfields_org_allbinary_game_layout_OffsetBehavior_instance : nil
    end

    def self.instance=(value)
        OffsetBehavior.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layout_OffsetBehavior_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layout_OffsetBehavior_instance = OffsetBehavior.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            OffsetBehavior.java_static_fields
            return OffsetBehavior.const_get(name, false) if OffsetBehavior.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    OffsetBehavior.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

