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
require "org/allbinary/game/collision/CollidableBaseBehavior"

module ::Org; module Allbinary; module Game; module Layer; module Special

class GDWithAllBinaryCollidableBehavior < ::Org::Allbinary::Game::Collision::CollidableBaseBehavior
    attr_accessor :conditionWIthGroupActions, :IS_COLLISION

    def jfields_org_allbinary_game_layer_special_GDWithAllBinaryCollidableBehavior
        @conditionWIthGroupActions = nil unless instance_variable_defined?(:@conditionWIthGroupActions)
        @IS_COLLISION = "isCollision"
    end
    

    def initialize(collidableBehavior, collidable)
        super(collidable)
        jfields_org_allbinary_game_layer_special_GDWithAllBinaryCollidableBehavior
        @conditionWIthGroupActions = collidableBehavior
    end
    

    def isCollision(ownerLayer, collisionLayer)
        gdWithAllBinaryCollidableBehavior = (collisionLayer.getCollidableInferface())
        if gdWithAllBinaryCollidableBehavior.conditionWIthGroupActions.groupWithActionsList.size() > 0
            if ownerLayer.getGroupInterface()[0] != collisionLayer.getGroupInterface()[0]
                if ownerLayer != collisionLayer
                    return GDWithAllBinaryCollidableBehavior.superclass.java_super_method(:isCollision, 2).bind(self).call(ownerLayer, collisionLayer)
                end
            end
        else
        end
        return false
    end
    java_overload :isCollision, 2, -> { [::Org::Allbinary::Game::Layer::CollidableCompositeLayer, ::Org::Allbinary::Game::Layer::CollidableCompositeLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::CollidableCompositeLayer)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Layer::CollidableCompositeLayer)) end
    

    # throws Exception
    def collide(ownerLayer, collisionLayer)
        if (collisionLayer).isDestroyed()
            return
        end
        if (ownerLayer).isDestroyed()
            return
        end
        if @conditionWIthGroupActions.groupWithActionsList.size() > 0
            groupInterfaceArray = collisionLayer.getGroupInterface()
            size = groupInterfaceArray.length
            indexOfGroup = 0
            node = nil
            index = 0
            while index < size
                indexOfGroup = @conditionWIthGroupActions.groupWithActionsList.indexOf(groupInterfaceArray[index])
                if indexOfGroup >= 0
                    node = (@conditionWIthGroupActions.actionForGroupsList.get(indexOfGroup))
                    tempGameLayerUtil = TempGameLayerUtil.getInstance()
                    tempGameLayerUtil.clear()
                    tempGameLayerUtil.gameLayerArray[0] = ownerLayer
                    tempGameLayerUtil.gameLayerArray[1] = collisionLayer
                    tempGameLayerUtil.clear2()
                end
                index += 1
            end
        else
        end
    end
    java_overload :collide, 2, -> { [::Org::Allbinary::Game::Layer::CollidableCompositeLayer, ::Org::Allbinary::Game::Layer::CollidableCompositeLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::CollidableCompositeLayer)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Layer::CollidableCompositeLayer)) end
    

    def isCollisionInterface(ownerLayer, collidableInterfaceCompositeInterface)
        ::Org::Allbinary::Logic::Communication::Log::ForcedLogUtil.log("No Longer Used", self)
        return false
    end
    java_overload :isCollisionInterface, 2, -> { [::Org::Allbinary::Game::Layer::CollidableCompositeLayer, ::Org::Allbinary::Game::Collision::CollidableInterfaceCompositeInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::CollidableCompositeLayer)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Collision::CollidableInterfaceCompositeInterface)) end
    

    # throws Exception
    def collideInterface(ownerLayer, collidableInterfaceCompositeInterface)
        ::Org::Allbinary::Logic::Communication::Log::ForcedLogUtil.log("No Longer Used", self)
    end
    java_overload :collideInterface, 2, -> { [::Org::Allbinary::Game::Layer::CollidableCompositeLayer, ::Org::Allbinary::Game::Collision::CollidableInterfaceCompositeInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::CollidableCompositeLayer)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Collision::CollidableInterfaceCompositeInterface)) end
    

    def toString(ownerLayer, collisionLayer, stringBuilder)
        stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        size = ownerLayer.getGroupInterface().length
        index = 0
        while index < size
            stringBuilder.append(stringUtil.toString(ownerLayer.getGroupInterface()[index]))
            index += 1
        end
        stringBuilder.append(" != ")
        size = collisionLayer.getGroupInterface().length
        index = 0
        while index < size
            stringBuilder.append(stringUtil.toString(collisionLayer.getGroupInterface()[index]))
            index += 1
        end
        return stringBuilder.to_s
    end
    java_overload :toString, 3, -> { [::Org::Allbinary::Game::Layer::CollidableCompositeLayer, ::Org::Allbinary::Game::Layer::CollidableCompositeLayer, ::Org::Allbinary::Logic::StringPackage::StringMaker] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::CollidableCompositeLayer)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Layer::CollidableCompositeLayer)) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::Org::Allbinary::Logic::StringPackage::StringMaker)) end
end

module ::Org; module Allbinary; module Game; module Collision; autoload :CollidableInterfaceCompositeInterface, "org/allbinary/game/collision/CollidableInterfaceCompositeInterface" unless const_defined?(:CollidableInterfaceCompositeInterface, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Identification; autoload :Group, "org/allbinary/game/identification/Group" unless const_defined?(:Group, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Identification; autoload :GroupInterface, "org/allbinary/game/identification/GroupInterface" unless const_defined?(:GroupInterface, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :CollidableCompositeLayer, "org/allbinary/game/layer/CollidableCompositeLayer" unless const_defined?(:CollidableCompositeLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNode, "org/allbinary/game/layout/GDNode" unless const_defined?(:GDNode, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :ForcedLogUtil, "org/allbinary/logic/communication/log/ForcedLogUtil" unless const_defined?(:ForcedLogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
autoload :CollidableDestroyableDamageableLayer, "org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" unless const_defined?(:CollidableDestroyableDamageableLayer, false)
autoload :GDConditionWithGroupActions, "org/allbinary/game/layer/special/GDConditionWithGroupActions" unless const_defined?(:GDConditionWithGroupActions, false)
autoload :TempGameLayerUtil, "org/allbinary/game/layer/special/TempGameLayerUtil" unless const_defined?(:TempGameLayerUtil, false)

end; end; end; end; end

