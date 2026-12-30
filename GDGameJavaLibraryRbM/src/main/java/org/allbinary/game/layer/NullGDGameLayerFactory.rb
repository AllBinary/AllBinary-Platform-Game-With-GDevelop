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
require "org/allbinary/game/layer/GDGameLayerFactory"

module ::Org; module Allbinary; module Game; module Layer

class NullGDGameLayerFactory < GDGameLayerFactory
    

    def initialize()
        super(::Org::Allbinary::Util::BasicArrayListUtil.getInstance().getImmutableInstance(), ::Org::Allbinary::Util::BasicArrayListUtil.getInstance().getImmutableInstance(), ::Org::Allbinary::Game::Identification::GroupFactory.getInstance().NULL_GROUP_ARRAY, ::Org::Allbinary::Util::BasicArrayListUtil.getInstance().getImmutableInstance(), [::Org::Allbinary::Animation::NullRotationAnimationFactory.getFactoryInstance()], [::Org::Allbinary::Animation::NullRotationAnimationFactory.getFactoryInstance()], ::Org::Allbinary::Graphics::RectangleFactory::SINGLETON, ::Org::Allbinary::Graphics::RectangleFactory::ARRAY_OF_ARRAYS, GDRotationBehaviorFactory.getInstance(), false)
    end
    

    def create(gdObject)
        raise RuntimeError.new()
    end
    java_overload :create, 1, -> { [::Org::Allbinary::Game::Layout::GDObject] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layout::GDObject)) end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NULL_GD_GAME_LAYER_FACTORY, NullGDGameLayerFactory.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NULL_GD_GAME_LAYER_FACTORY].include?(name)
            NullGDGameLayerFactory.java_static_fields
            return NullGDGameLayerFactory.const_get(name, false) if NullGDGameLayerFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Animation; autoload :AnimationInterfaceFactoryInterface, "org/allbinary/animation/AnimationInterfaceFactoryInterface" unless const_defined?(:AnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :BasicAnimationInterfaceFactoryInterface, "org/allbinary/animation/BasicAnimationInterfaceFactoryInterface" unless const_defined?(:BasicAnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :NullRotationAnimationFactory, "org/allbinary/animation/NullRotationAnimationFactory" unless const_defined?(:NullRotationAnimationFactory, false); end; end; end
module ::Org; module Allbinary; module Game; module Identification; autoload :GroupFactory, "org/allbinary/game/identification/GroupFactory" unless const_defined?(:GroupFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :RectangleFactory, "org/allbinary/graphics/RectangleFactory" unless const_defined?(:RectangleFactory, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListUtil, "org/allbinary/util/BasicArrayListUtil" unless const_defined?(:BasicArrayListUtil, false); end; end; end
autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false)
autoload :GDRotationBehaviorFactory, "org/allbinary/game/layer/GDRotationBehaviorFactory" unless const_defined?(:GDRotationBehaviorFactory, false)

begin
    NullGDGameLayerFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

