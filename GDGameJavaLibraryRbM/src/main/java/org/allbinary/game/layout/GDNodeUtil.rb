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
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layout

class GDNodeUtil
    attr_accessor :NULL_GDNODE, :gdNodesList

    def jfields_org_allbinary_game_layout_GDNodeUtil
        @NULL_GDNODE = GDNode.new((-2147483648))
        @gdNodesList = ::Org::Allbinary::Util::BasicArrayListD.new()
    end

    def initialize
        jfields_org_allbinary_game_layout_GDNodeUtil
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layout_GDNodeUtil_instance
    end
    

    def getOrCreateInstance(index)
        while index > ((((@gdNodesList.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            @gdNodesList.add(GDNodes.new())
        end
        return @gdNodesList.get(index)
    end

    def self.instance()
        GDNodeUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layout_GDNodeUtil_instance) ? @@jfields_org_allbinary_game_layout_GDNodeUtil_instance : nil
    end

    def self.instance=(value)
        GDNodeUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layout_GDNodeUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layout_GDNodeUtil_instance = GDNodeUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDNodeUtil.java_static_fields
            return GDNodeUtil.const_get(name, false) if GDNodeUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false)
autoload :GDNodes, "org/allbinary/game/layout/GDNodes" unless const_defined?(:GDNodes, false)

begin
    GDNodeUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

