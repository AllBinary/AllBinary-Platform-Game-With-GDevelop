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
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer

class GDAnimationBehaviorBase
    attr_accessor :logUtil

    def jfields_org_allbinary_game_layer_GDAnimationBehaviorBase
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
    end

    def initialize
        jfields_org_allbinary_game_layer_GDAnimationBehaviorBase
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layer_GDAnimationBehaviorBase_instance
    end
    

    def init(gdObject, animationInterfaceFactoryInterfaceArray)
        size = animationInterfaceFactoryInterfaceArray.length
        initIndexedAnimationInterfaceArray = Array.new(size, nil)
        index = 0
        while index < size
            begin
                initIndexedAnimationInterfaceArray[index] = animationInterfaceFactoryInterfaceArray[index].getInstance(gdObject.hashCode())
            rescue StandardError => e
                commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
                @logUtil.put(::Org::Allbinary::Logic::StringPackage::StringMaker.new().append(animationInterfaceFactoryInterfaceArray[index].to_s).append(" index: ").appendint(index).to_s, self, commonStrings.CONSTRUCTOR, e)
                @logUtil.put(gdObject.to_s, self, commonStrings.CONSTRUCTOR, e)
            end
            index += 1
        end
        return initIndexedAnimationInterfaceArray
    end
    

    def setAnimationArray(rotationAnimationInterfaceArray)
    end
    

    def hasFocus()
        return false
    end
    

    def setFocus(focused)
    end
    

    def add(gameLayer)
    end
    

    # throws Exception
    def set(gameLayer, gdObject)
    end
    

    def setRotation(gameLayer, angleAdjustment)
    end
    

    def animate(gdObject, initIndexedAnimationInterfaceArray, timeDelta)
    end
    

    def toString(gdObject, stringBuffer)
    end

    def self.instance()
        GDAnimationBehaviorBase.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layer_GDAnimationBehaviorBase_instance) ? @@jfields_org_allbinary_game_layer_GDAnimationBehaviorBase_instance : nil
    end

    def self.instance=(value)
        GDAnimationBehaviorBase.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layer_GDAnimationBehaviorBase_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layer_GDAnimationBehaviorBase_instance = GDAnimationBehaviorBase.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDAnimationBehaviorBase.java_static_fields
            return GDAnimationBehaviorBase.const_get(name, false) if GDAnimationBehaviorBase.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Animation; autoload :AnimationInterfaceFactoryInterface, "org/allbinary/animation/AnimationInterfaceFactoryInterface" unless const_defined?(:AnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :IndexedAnimation, "org/allbinary/animation/IndexedAnimation" unless const_defined?(:IndexedAnimation, false); end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false)

begin
    GDAnimationBehaviorBase.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

