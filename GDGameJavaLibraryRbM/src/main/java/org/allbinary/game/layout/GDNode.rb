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
# package org.allbinary.game.layout

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layout

class GDNode
    attr_accessor :logUtil, :commonStrings, :nodeStatsFactory, :currentRunnable, :matchedForElse, :name

    def jfields_org_allbinary_game_layout_GDNode
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        @nodeStatsFactory = GDNodeStatsFactory.getInstance()
        @currentRunnable = ::Org::Allbinary::ThreadPackage::NullRunnable.getInstance()
        @matchedForElse = false unless instance_variable_defined?(:@matchedForElse)
        @name = 0 unless instance_variable_defined?(:@name)
    end
    

    def initialize(name)
        jfields_org_allbinary_game_layout_GDNode
        @name = name
        self.init()
    end
    

    def init()
    end
    

    def reset()
        @currentRunnable = ::Org::Allbinary::ThreadPackage::NullRunnable.getInstance()
    end
    

    # throws Exception
    def process()
        return true
    end
    

    def processExtensionParams(objecArray, intArray, longArray, floatArray)
        return true
    end
    

    def processStats()
        @nodeStatsFactory.push(2, @name)
    end
    

    def processStatsE()
        @nodeStatsFactory.push(3, @name)
    end
    

    # throws Exception
    def processReleased_j0()
        self.processReleasedStats()
        return true
    end
    

    def processReleasedStats_j0()
        @nodeStatsFactory.push(4, @name)
    end
    

    # throws Exception
    def processGameKey(gameKeyEvent)
        return false
    end
    

    # throws Exception
    def processReleased_j1_1(gameKeyEvent)
        return false
    end
    java_overload_classes(:processReleased_j1_1) { [::Org::Allbinary::Game::Input::Event::GameKeyEvent] }
    

    # throws Exception
    def processKeyAsInteger(keyAsInteger)
        return false
    end
    

    # throws Exception
    def processReleased_j1_2(keyAsInteger)
        return false
    end

    def processReleased(*java_overload_args)
        return processReleased_j0(*java_overload_args) if java_overload_args.length == 0
        return processReleased_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method processReleased takes #{java_overload_args.length} arguments"
    end

    def processReleased_j1(*java_overload_args)
        return processReleased_j1_1(*java_overload_args) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Input::Event::GameKeyEvent))
        return processReleased_j1_2(*java_overload_args)
    end
    

    # throws Exception
    def processMotion(motionGestureEvent, lastMotionGestureInput)
        return false
    end
    

    # throws Exception
    def processScrolling(motionGestureEvent, lastMotionGestureInput)
        return false
    end
    

    def processMotionStats(motionGestureEvent)
        @nodeStatsFactory.push(5, @name)
    end
    

    # throws Exception
    def processIndex(index)
        return false
    end
    

    # throws Exception
    def processIndexStats(index)
        @nodeStatsFactory.push(6, @name)
    end
    

    # throws Exception
    def processEnd()
    end
    

    # throws Exception
    def processIndexEnd(index, createIndex)
    end
    

    # throws Exception
    def processEndStats()
        @nodeStatsFactory.push(7, @name)
    end
    

    # throws Exception
    def processCreate()
        if true
            raise RuntimeError.new()
        end
        return true
    end
    

    # throws Exception
    def processCreateWithGDObject(gdObject)
        if true
            raise RuntimeError.new()
        end
        return true
    end
    

    # throws Exception
    def processCreateByName(gdObject, createString, createIndex)
        if true
            raise RuntimeError.new()
        end
        return true
    end
    

    # throws Exception
    def processCreateGD(gameLayerArray)
        if true
            raise RuntimeError.new()
        end
        return true
    end
    

    def processCreateStats(gdObject)
        @nodeStatsFactory.push(10, @name)
    end
    

    def processReleasedStats_j1(gdObject)
        @nodeStatsFactory.push(11, @name)
    end
    java_overload_classes(:processReleasedStats_j1) { [GDObject] }

    def processReleasedStats(*java_overload_args)
        return processReleasedStats_j0(*java_overload_args) if java_overload_args.length == 0
        return processReleasedStats_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method processReleasedStats takes #{java_overload_args.length} arguments"
    end
    

    # throws Exception
    def processGD(gameLayerArray)
        self.processGDStats(gameLayerArray)
        return false
    end
    

    def processGDStats(gameLayerArray)
        @nodeStatsFactory.push(14, @name)
    end
    

    def processGDGameLayer(gameLayer, x, y)
        raise RuntimeError.new()
    end
    

    def processGDObject(gdObject, x, y)
        raise RuntimeError.new()
    end
    

    # throws Exception
    def processSub()
        raise RuntimeError.new()
    end
    

    # throws Exception
    def processMotionSub(motionGestureEvent, lastMotionGestureInput)
        raise RuntimeError.new()
    end
    

    # throws Exception
    def processArraySub(gameLayerArray)
        raise RuntimeError.new()
    end
    

    # throws Exception
    def processC()
        raise RuntimeError.new()
    end
    

    def getReturnValue()
        return ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
    end
    

    def getName()
        return @name
    end
end

module ::Org; module Allbinary; module Game; module Input; module Event; autoload :GameKeyEvent, "org/allbinary/game/input/event/GameKeyEvent" unless const_defined?(:GameKeyEvent, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :MotionGestureInput, "org/allbinary/input/motion/gesture/MotionGestureInput" unless const_defined?(:MotionGestureInput, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MotionGestureEvent, "org/allbinary/input/motion/gesture/observer/MotionGestureEvent" unless const_defined?(:MotionGestureEvent, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module ThreadPackage; autoload :NullRunnable, "org/allbinary/thread/NullRunnable" unless const_defined?(:NullRunnable, false); end; end; end
autoload :BaseGDNodeStats, "org/allbinary/game/layout/BaseGDNodeStats" unless const_defined?(:BaseGDNodeStats, false)
autoload :GDNodeStatsFactory, "org/allbinary/game/layout/GDNodeStatsFactory" unless const_defined?(:GDNodeStatsFactory, false)
autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false)
require "java/lang/Runnable"

end; end; end; end

