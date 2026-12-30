# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.game.configuration.persistance

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Configuration; module Persistance

class GDStructure
    attr_accessor :Size

    def jfields_org_allbinary_game_configuration_persistance_GDStructure
        @Size = -1
    end

    def initialize
        jfields_org_allbinary_game_configuration_persistance_GDStructure
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_configuration_persistance_GDStructure_instance
    end
    

    def getJSONType()
        raise RuntimeError.new()
    end
    

    def toJSONAsString()
        raise RuntimeError.new()
    end

    def self.instance()
        GDStructure.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_configuration_persistance_GDStructure_instance) ? @@jfields_org_allbinary_game_configuration_persistance_GDStructure_instance : nil
    end

    def self.instance=(value)
        GDStructure.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_configuration_persistance_GDStructure_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_configuration_persistance_GDStructure_instance = GDStructure.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDStructure.java_static_fields
            return GDStructure.const_get(name, false) if GDStructure.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    GDStructure.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

