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

class BaseOffsetBehavior
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layout_BaseOffsetBehavior_instance
    end
    

    def PointX(value)
        return 0
    end
    

    def PointY(value)
        return 0
    end

    def self.instance()
        BaseOffsetBehavior.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layout_BaseOffsetBehavior_instance) ? @@jfields_org_allbinary_game_layout_BaseOffsetBehavior_instance : nil
    end

    def self.instance=(value)
        BaseOffsetBehavior.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layout_BaseOffsetBehavior_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layout_BaseOffsetBehavior_instance = BaseOffsetBehavior.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            BaseOffsetBehavior.java_static_fields
            return BaseOffsetBehavior.const_get(name, false) if BaseOffsetBehavior.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    BaseOffsetBehavior.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

