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
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

class GDVariableNameUtil
    attr_accessor :NOT_FOUND

    def jfields_org_allbinary_game_canvas_GDVariableNameUtil
        @NOT_FOUND = ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_canvas_GDVariableNameUtil_instance
    end
    

    def initialize()
        jfields_org_allbinary_game_canvas_GDVariableNameUtil
    end
    

    def convert_j2_1(old, value)
        return (value.is_a?(Number) ? (value).to_i : old)
    end
    

    def convert_j2_2(old, value)
        return (value.is_a?(Number) ? (value).to_i : old)
    end
    

    def convert_j2_3(old, value)
        old = old.to_f
        return (value.is_a?(Number) ? (value).to_f : old)
    end
    

    def convert_j2_4(old, value)
        old = old.to_f
        return (value.is_a?(Number) ? (value).to_f : old)
    end
    

    def convert_j2_5(old, value)
        return (value.is_a?(Object) ? (value) : old)
    end
    

    def arrayValue(current, value)
        if value != nil && current.class == value.class
            return value
        end
        return current
    end
    

    def convert_j2_6(old, value)
        return value.to_s
    end

    def convert(*java_overload_args)
        return convert_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method convert takes #{java_overload_args.length} arguments"
    end

    def convert_j2(*java_overload_args)
        return convert_j2_1(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer)
        return convert_j2_2(*java_overload_args) if true && java_overload_args[0].is_a?(::Integer)
        return convert_j2_3(*java_overload_args) if true && java_overload_args[0].is_a?(::Numeric)
        return convert_j2_4(*java_overload_args) if true && java_overload_args[0].is_a?(::Numeric)
        return convert_j2_5(*java_overload_args) if true && (java_overload_args[0] == true || java_overload_args[0] == false)
        return convert_j2_6(*java_overload_args)
    end

    def self.instance()
        GDVariableNameUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_canvas_GDVariableNameUtil_instance) ? @@jfields_org_allbinary_game_canvas_GDVariableNameUtil_instance : nil
    end

    def self.instance=(value)
        GDVariableNameUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_canvas_GDVariableNameUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_canvas_GDVariableNameUtil_instance = GDVariableNameUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDVariableNameUtil.java_static_fields
            return GDVariableNameUtil.const_get(name, false) if GDVariableNameUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end

begin
    GDVariableNameUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

