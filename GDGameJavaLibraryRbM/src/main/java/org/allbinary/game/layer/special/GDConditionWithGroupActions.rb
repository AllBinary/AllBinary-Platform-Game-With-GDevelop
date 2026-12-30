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
# package org.allbinary.game.layer.special

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer; module Special

class GDConditionWithGroupActions
    attr_accessor :groupWithActionsList, :actionForGroupsList

    def jfields_org_allbinary_game_layer_special_GDConditionWithGroupActions
        @groupWithActionsList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @actionForGroupsList = ::Org::Allbinary::Util::BasicArrayListD.new()
    end
    

    def initialize()
        jfields_org_allbinary_game_layer_special_GDConditionWithGroupActions
    end
    

    def append(stringBuilder)
        stringBuilder.append("GDConditionWithGroupActions: ")
        size = @groupWithActionsList.size()
        stringBuilder.appendint(size)
        stringBuilder.append(::Org::Allbinary::StringPackage::CommonSeps.getInstance().SPACE)
        index = 0
        while index < size
            stringBuilder.append(@groupWithActionsList.get(index).to_s)
            index += 1
        end
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NULL_GD_CONDITION_WITH_GROUP_ACTIONS, GDConditionWithGroupActions.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NULL_GD_CONDITION_WITH_GROUP_ACTIONS].include?(name)
            GDConditionWithGroupActions.java_static_fields
            return GDConditionWithGroupActions.const_get(name, false) if GDConditionWithGroupActions.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end

begin
    GDConditionWithGroupActions.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

