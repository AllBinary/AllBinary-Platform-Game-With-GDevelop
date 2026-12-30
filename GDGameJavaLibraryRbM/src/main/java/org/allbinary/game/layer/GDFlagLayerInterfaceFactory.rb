# 
# To change this template, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/layer/LayerInterfaceFactoryInterface"

module ::Org; module Allbinary; module Game; module Layer

class GDFlagLayerInterfaceFactory
    include ::Org::Allbinary::Layer::LayerInterfaceFactoryInterface
    attr_accessor :logUtil, :index

    def jfields_org_allbinary_game_layer_GDFlagLayerInterfaceFactory
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @index = 0
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layer_GDFlagLayerInterfaceFactory_instance
    end
    

    def initialize()
        jfields_org_allbinary_game_layer_GDFlagLayerInterfaceFactory
    end
    

    # throws Exception
    def getNextInstance(hashtable, x, y, z)
        gameLayerList = ::Org::Allbinary::Util::BasicArrayListD.new()
        gameLayerDestroyedList = ::Org::Allbinary::Util::BasicArrayListD.new()
        behaviorList = ::Org::Allbinary::Util::BasicArrayListD.new()
        groupInterface = []
        animationInterfaceFactoryInterfaceArray = [::Org::Allbinary::Animation::NullRotationAnimationFactory.getFactoryInstance()]
        proceduralAnimationInterfaceFactoryInterfaceArray = [::Org::Allbinary::Animation::NullRotationAnimationFactory.getFactoryInstance()]
        layerInfo = ::Org::Allbinary::Graphics::RectangleFactory::SINGLETON
        rectangleArrayOfArrays = ::Org::Allbinary::Graphics::RectangleFactory::ARRAY_OF_ARRAYS
        gameLayerFactory = GDGameLayerFactory.new(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance(), false)
        gdObject = ::Org::Allbinary::Game::Layout::GDObject.new(0, 0, NAME, ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING)
        gdObject.set(::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING, x, y, z)
        layer = gameLayerFactory.create(-1, NAME, gdObject, 0.0, 0.0, ::Org::Allbinary::Game::Layer::Special::GDConditionWithGroupActions.new())
        layer.setAllBinaryGameLayerManager(hashtable.get(AllBinaryGameLayerManager::ID))
        return layer
    end
    java_overload :getNextInstance, 4

    def self.instance()
        GDFlagLayerInterfaceFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layer_GDFlagLayerInterfaceFactory_instance) ? @@jfields_org_allbinary_game_layer_GDFlagLayerInterfaceFactory_instance : nil
    end

    def self.instance=(value)
        GDFlagLayerInterfaceFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layer_GDFlagLayerInterfaceFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:NAME, "GDFlagLayerInterfaceFactory")
        begin
            @@jfields_org_allbinary_game_layer_GDFlagLayerInterfaceFactory_instance = GDFlagLayerInterfaceFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NAME].include?(name)
            GDFlagLayerInterfaceFactory.java_static_fields
            return GDFlagLayerInterfaceFactory.const_get(name, false) if GDFlagLayerInterfaceFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Animation; autoload :AnimationInterfaceFactoryInterface, "org/allbinary/animation/AnimationInterfaceFactoryInterface" unless const_defined?(:AnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :BasicAnimationInterfaceFactoryInterface, "org/allbinary/animation/BasicAnimationInterfaceFactoryInterface" unless const_defined?(:BasicAnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Animation; autoload :NullRotationAnimationFactory, "org/allbinary/animation/NullRotationAnimationFactory" unless const_defined?(:NullRotationAnimationFactory, false); end; end; end
module ::Org; module Allbinary; module Game; module Identification; autoload :Group, "org/allbinary/game/identification/Group" unless const_defined?(:Group, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :GDConditionWithGroupActions, "org/allbinary/game/layer/special/GDConditionWithGroupActions" unless const_defined?(:GDConditionWithGroupActions, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :RectangleFactory, "org/allbinary/graphics/RectangleFactory" unless const_defined?(:RectangleFactory, false); end; end; end
module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayer, "org/allbinary/layer/AllBinaryLayer" unless const_defined?(:AllBinaryLayer, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :ABHashtable, "org/allbinary/util/ABHashtable" unless const_defined?(:ABHashtable, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false)
autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false)
autoload :GDGameLayerFactory, "org/allbinary/game/layer/GDGameLayerFactory" unless const_defined?(:GDGameLayerFactory, false)
autoload :GDRotationBehaviorFactory, "org/allbinary/game/layer/GDRotationBehaviorFactory" unless const_defined?(:GDRotationBehaviorFactory, false)

begin
    GDFlagLayerInterfaceFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

