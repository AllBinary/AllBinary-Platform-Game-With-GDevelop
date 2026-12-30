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
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer

class GDGameLayerFactory
    attr_accessor :logUtil, :behaviorList, :groupInterface, :animationInterfaceFactoryInterfaceArray, :proceduralAnimationInterfaceFactoryInterfaceArray, :layerInfo, :rectangleArrayOfArrays, :animationBehaviorFactory, :gameLayerList, :gameLayerDestroyedList, :resetAnimationBehavior

    def jfields_org_allbinary_game_layer_GDGameLayerFactory
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @behaviorList = nil unless instance_variable_defined?(:@behaviorList)
        @groupInterface = nil unless instance_variable_defined?(:@groupInterface)
        @animationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@animationInterfaceFactoryInterfaceArray)
        @proceduralAnimationInterfaceFactoryInterfaceArray = nil unless instance_variable_defined?(:@proceduralAnimationInterfaceFactoryInterfaceArray)
        @layerInfo = nil unless instance_variable_defined?(:@layerInfo)
        @rectangleArrayOfArrays = nil unless instance_variable_defined?(:@rectangleArrayOfArrays)
        @animationBehaviorFactory = nil unless instance_variable_defined?(:@animationBehaviorFactory)
        @gameLayerList = nil unless instance_variable_defined?(:@gameLayerList)
        @gameLayerDestroyedList = nil unless instance_variable_defined?(:@gameLayerDestroyedList)
        @resetAnimationBehavior = false unless instance_variable_defined?(:@resetAnimationBehavior)
    end
    

    def initialize(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, resetAnimationBehavior)
        jfields_org_allbinary_game_layer_GDGameLayerFactory
        @groupInterface = groupInterface
        @behaviorList = behaviorList
        @animationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceArray
        @proceduralAnimationInterfaceFactoryInterfaceArray = proceduralAnimationInterfaceFactoryInterfaceArray
        @layerInfo = layerInfo
        @rectangleArrayOfArrays = rectangleArrayOfArrays
        @animationBehaviorFactory = animationBehaviorFactory
        @gameLayerList = gameLayerList
        @gameLayerDestroyedList = gameLayerDestroyedList
        @resetAnimationBehavior = resetAnimationBehavior
    end
    

    # throws Exception
    def create(layoutIndex, name, gdObject, scaleX, scaleY, collidableBehavior)
        scaleX = scaleX.to_f
        scaleY = scaleY.to_f
        if !(name.start_with?(gdObject.name))
            animationName = (@animationInterfaceFactoryInterfaceArray.length > 0 ? @animationInterfaceFactoryInterfaceArray[0].to_s : "empty")
            @logUtil.put(::Org::Allbinary::Logic::StringPackage::StringMaker.new().append(name).append(" GDObject name: ").append(gdObject.name).append(" animationInterfaceFactoryInterfaceArray size: ").appendint(@animationInterfaceFactoryInterfaceArray.length).append(" animationInterfaceFactoryInterfaceArray[0]: ").append(animationName).to_s, self, "create", StandardError.new())
        end
        rectangle = ::Org::Allbinary::Graphics::Rectangle.new(::Org::Allbinary::Graphics::PointFactory.getInstance().ZERO_ZERO, (((@layerInfo.getWidth() * scaleX)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), (((@layerInfo.getHeight() * scaleY)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        gdObject.updateScale(scaleX, scaleY)
        gameLayer = GDGameLayer.new(::Org::Allbinary::Animation::NullAnimationFactory.getFactoryInstance().getInstance(0), @gameLayerList, @gameLayerDestroyedList, @behaviorList, ::Org::Allbinary::Game::Physics::Velocity::VelocityProperties.new(9600, 9600), ::Org::Allbinary::Game::Multiplayer::Layer::RemoteInfo::REMOTE_INFO, @groupInterface, name, @animationInterfaceFactoryInterfaceArray, @proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, @rectangleArrayOfArrays, ::Org::Allbinary::View::ViewPosition.getInstanceD(), gdObject, @animationBehaviorFactory.create(), @resetAnimationBehavior)
        return gameLayer
    end
end

module ::Org; module Allbinary; module Animation; autoload :AnimationInterfaceFactoryInterface, "org/allbinary/animation/AnimationInterfaceFactoryInterface" unless const_defined?(:AnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :BasicAnimationInterfaceFactoryInterface, "org/allbinary/animation/BasicAnimationInterfaceFactoryInterface" unless const_defined?(:BasicAnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :NullAnimationFactory, "org/allbinary/animation/NullAnimationFactory" unless const_defined?(:NullAnimationFactory, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :ProceduralAnimationInterfaceFactoryInterface, "org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface" unless const_defined?(:ProceduralAnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Identification; autoload :Group, "org/allbinary/game/identification/Group" unless const_defined?(:Group, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :GDConditionWithGroupActions, "org/allbinary/game/layer/special/GDConditionWithGroupActions" unless const_defined?(:GDConditionWithGroupActions, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Multiplayer; module Layer; autoload :RemoteInfo, "org/allbinary/game/multiplayer/layer/RemoteInfo" unless const_defined?(:RemoteInfo, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Physics; module Velocity; autoload :VelocityProperties, "org/allbinary/game/physics/velocity/VelocityProperties" unless const_defined?(:VelocityProperties, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module View; autoload :ViewPosition, "org/allbinary/view/ViewPosition" unless const_defined?(:ViewPosition, false); end; end; end
autoload :GDAnimationBehaviorBaseFactory, "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory" unless const_defined?(:GDAnimationBehaviorBaseFactory, false)
autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false)

end; end; end; end

