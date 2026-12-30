# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.gdevelop.extensions.builtin.metadata

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Gdevelop; module Extensions; module Builtin; module Metadata

class GDParameterFactory
    attr_accessor :OBJECT, :OBJECT_PTR, :OBJECT_LIST, :OBJECT_LIST_WITHOUT_PICKING, :BEHAVIOR, :NUMBER, :EXPRESSION, :CAMERA, :FORCE_MULTIPLIER, :STRING, :LAYER, :COLOR, :FILE, :JOY_AXIS, :STRING_WITH_SELECTOR, :SCENE_NAME, :OBJECT_POINT_NAME, :OBJECT_ANIMATION_NAME, :VARIABLE, :OBJECT_VAR, :GLOBAL_VAR, :SCENE_VAR, :RELATIONAL_OPERATOR, :OPERATOR, :TRUE_OR_FALSE, :YES_OR_NO

    def jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDParameterFactory
        @OBJECT = "anyType"
        @OBJECT_PTR = "objectPtr"
        @OBJECT_LIST = "objectList"
        @OBJECT_LIST_WITHOUT_PICKING = "objectListWithoutPicking"
        @BEHAVIOR = "behavior"
        @NUMBER = "number"
        @EXPRESSION = "expression"
        @CAMERA = "camera"
        @FORCE_MULTIPLIER = "forceMultiplier"
        @STRING = "string"
        @LAYER = "layer"
        @COLOR = "color"
        @FILE = "file"
        @JOY_AXIS = "joyaxis"
        @STRING_WITH_SELECTOR = "stringWithSelector"
        @SCENE_NAME = "sceneName"
        @OBJECT_POINT_NAME = "objectPointName"
        @OBJECT_ANIMATION_NAME = "objectAnimationName"
        @VARIABLE = "variable"
        @OBJECT_VAR = "objectvar"
        @GLOBAL_VAR = "globalvar"
        @SCENE_VAR = "scenevar"
        @RELATIONAL_OPERATOR = "relationalOperator"
        @OPERATOR = "operator"
        @TRUE_OR_FALSE = "trueorfale"
        @YES_OR_NO = "yesorno"
    end

    def initialize
        jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDParameterFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDParameterFactory_instance
    end
    

    def get(parameterType)
        if (parameterType <=> @OBJECT) == 0
            return @OBJECT
        elsif (parameterType <=> @OBJECT_PTR) == 0
            return @OBJECT_PTR
        elsif (parameterType <=> @OBJECT_LIST) == 0
            return @OBJECT_LIST
        elsif (parameterType <=> @OBJECT_LIST_WITHOUT_PICKING) == 0
            return @OBJECT_LIST_WITHOUT_PICKING
        elsif (parameterType <=> @BEHAVIOR) == 0
            return @BEHAVIOR
        elsif (parameterType <=> @NUMBER) == 0
            return @NUMBER
        elsif (parameterType <=> @EXPRESSION) == 0
            return @EXPRESSION
        elsif (parameterType <=> @CAMERA) == 0
            return @CAMERA
        elsif (parameterType <=> @FORCE_MULTIPLIER) == 0
            return @FORCE_MULTIPLIER
        elsif (parameterType <=> @STRING) == 0
            return @STRING
        elsif (parameterType <=> @LAYER) == 0
            return @LAYER
        elsif (parameterType <=> @COLOR) == 0
            return @COLOR
        elsif (parameterType <=> @FILE) == 0
            return @FILE
        elsif (parameterType <=> @JOY_AXIS) == 0
            return @JOY_AXIS
        elsif (parameterType <=> @STRING_WITH_SELECTOR) == 0
            return @STRING_WITH_SELECTOR
        elsif (parameterType <=> @SCENE_NAME) == 0
            return @SCENE_NAME
        elsif (parameterType <=> @OBJECT_POINT_NAME) == 0
            return @OBJECT_POINT_NAME
        elsif (parameterType <=> @OBJECT_ANIMATION_NAME) == 0
            return @OBJECT_ANIMATION_NAME
        elsif (parameterType <=> @VARIABLE) == 0
            return @VARIABLE
        elsif (parameterType <=> @OBJECT_VAR) == 0
            return @OBJECT_VAR
        elsif (parameterType <=> @GLOBAL_VAR) == 0
            return @GLOBAL_VAR
        elsif (parameterType <=> @SCENE_VAR) == 0
            return @SCENE_VAR
        elsif (parameterType <=> @RELATIONAL_OPERATOR) == 0
            return @RELATIONAL_OPERATOR
        else
            raise RuntimeError.new()
        end
    end
    

    def isObject(parameterType)
        return parameterType == @OBJECT || parameterType == @OBJECT_PTR || parameterType == @OBJECT_LIST || parameterType == @OBJECT_LIST_WITHOUT_PICKING
    end
    

    def isBehavior(parameterType)
        return parameterType == @BEHAVIOR
    end
    

    def isExpression(type, parameterType)
        if type == @NUMBER
            return parameterType == @EXPRESSION || parameterType == @CAMERA || parameterType == @FORCE_MULTIPLIER
        elsif type == "string"
            return parameterType == @STRING || parameterType == @LAYER || parameterType == @COLOR || parameterType == @FILE || parameterType == @JOY_AXIS || parameterType == @STRING_WITH_SELECTOR || parameterType == @SCENE_NAME || parameterType == @OBJECT_POINT_NAME || parameterType == @OBJECT_ANIMATION_NAME
        elsif type == @VARIABLE
            return parameterType == @OBJECT_VAR || parameterType == @GLOBAL_VAR || parameterType == @SCENE_VAR
        end
        return false
    end

    def self.instance()
        GDParameterFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDParameterFactory_instance) ? @@jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDParameterFactory_instance : nil
    end

    def self.instance=(value)
        GDParameterFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDParameterFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_gdevelop_extensions_builtin_metadata_GDParameterFactory_instance = GDParameterFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDParameterFactory.java_static_fields
            return GDParameterFactory.const_get(name, false) if GDParameterFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    GDParameterFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

