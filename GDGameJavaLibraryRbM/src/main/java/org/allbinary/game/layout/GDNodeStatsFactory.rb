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
# package org.allbinary.game.layout

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/layout/BaseGDNodeStats"

module ::Org; module Allbinary; module Game; module Layout

class GDNodeStatsFactory < BaseGDNodeStats
    attr_accessor :callCountGDNodeStats, :callStackGDNodeStats

    def jfields_org_allbinary_game_layout_GDNodeStatsFactory
        @callCountGDNodeStats = CallCountGDNodeStats.new()
        @callStackGDNodeStats = CallStackGDNodeStats.new()
    end

    def initialize
        super()
        jfields_org_allbinary_game_layout_GDNodeStatsFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layout_GDNodeStatsFactory_instance
    end
    

    def reset()
        @callCountGDNodeStats.reset()
        @callStackGDNodeStats.reset()
    end
    java_overload :reset, 0
    

    def push(index, name)
        @callCountGDNodeStats.push(index, name)
        @callStackGDNodeStats.push(index, name)
    end
    java_overload :push, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) end
    

    def log(stringBuilder, anyType)
        @callCountGDNodeStats.log(stringBuilder)
        @callStackGDNodeStats.log(stringBuilder, anyType)
    end
    java_overload :log, 2, -> { [::Org::Allbinary::Logic::StringPackage::StringMaker, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::StringPackage::StringMaker)) end

    def self.instance()
        GDNodeStatsFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layout_GDNodeStatsFactory_instance) ? @@jfields_org_allbinary_game_layout_GDNodeStatsFactory_instance : nil
    end

    def self.instance=(value)
        GDNodeStatsFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layout_GDNodeStatsFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layout_GDNodeStatsFactory_instance = BaseGDNodeStats.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDNodeStatsFactory.java_static_fields
            return GDNodeStatsFactory.const_get(name, false) if GDNodeStatsFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
autoload :CallCountGDNodeStats, "org/allbinary/game/layout/CallCountGDNodeStats" unless const_defined?(:CallCountGDNodeStats, false)
autoload :CallStackGDNodeStats, "org/allbinary/game/layout/CallStackGDNodeStats" unless const_defined?(:CallStackGDNodeStats, false)

begin
    GDNodeStatsFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

