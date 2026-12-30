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
# package org.allbinary.input.motion.gesture.observer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/input/motion/gesture/observer/MotionGestureEventListener"

module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer

class GDGameMotionGestureListener
    include MotionGestureEventListener
    attr_accessor :logUtil, :commonStrings, :rectangleCollisionUtil, :gameLayerDraggedList

    def jfields_org_allbinary_input_motion_gesture_observer_GDGameMotionGestureListener
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        @rectangleCollisionUtil = ::Org::Allbinary::MathPackage::RectangleCollisionUtil.getInstance()
        @gameLayerDraggedList = ::Org::Allbinary::Util::BasicArrayListD.new()
    end
    

    def initialize()
        jfields_org_allbinary_input_motion_gesture_observer_GDGameMotionGestureListener
        @logUtil.putF(@commonStrings.START, self, @commonStrings.CONSTRUCTOR)
    end
    

    def onEvent(eventObject)
        ::Org::Allbinary::Logic::Communication::Log::ForcedLogUtil.log(@commonStrings.NOT_IMPLEMENTED, self)
    end
    java_overload :onEvent, 1
    

    def onUpMotionGestureEvent(ev)
        self.onMotionGestureEvent(ev)
    end
    java_overload :onUpMotionGestureEvent, 1
    

    def onDownMotionGestureEvent(ev)
        self.onMotionGestureEvent(ev)
    end
    java_overload :onDownMotionGestureEvent, 1
    

    def onLeftMotionGestureEvent(ev)
        self.onMotionGestureEvent(ev)
    end
    java_overload :onLeftMotionGestureEvent, 1
    

    def onRightMotionGestureEvent(ev)
        self.onMotionGestureEvent(ev)
    end
    java_overload :onRightMotionGestureEvent, 1
    

    def onDiagonalDownRightMotionGestureEvent(ev)
        self.onMotionGestureEvent(ev)
    end
    java_overload :onDiagonalDownRightMotionGestureEvent, 1
    

    def onDiagonalDownLeftMotionGestureEvent(ev)
        self.onMotionGestureEvent(ev)
    end
    java_overload :onDiagonalDownLeftMotionGestureEvent, 1
    

    def onDiagonalUpRightMotionGestureEvent(ev)
        self.onMotionGestureEvent(ev)
    end
    java_overload :onDiagonalUpRightMotionGestureEvent, 1
    

    def onDiagonalUpLeftMotionGestureEvent(ev)
        self.onMotionGestureEvent(ev)
    end
    java_overload :onDiagonalUpLeftMotionGestureEvent, 1
    

    def onScrolledMotionGestureEvent(motionGestureEvent)
    end
    java_overload :onScrolledMotionGestureEvent, 1
    

    def onPressedMotionGestureEvent(ev)
        abToGBUtil = ::Org::Allbinary::Game::Canvas::ABToGBUtil.getInstance()
        allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
        point = ev.getCurrentPoint()
        size = allBinaryGameLayerManager.getSize()
        draggableGameLayer = nil
        index = 0
        while index < size
            if !(allBinaryGameLayerManager.getLayerAt(index).is_a?(::Org::Allbinary::Game::Layer::Special::CollidableDestroyableDamageableLayer))
                index += 1; next
            end
            draggableGameLayer = allBinaryGameLayerManager.getLayerAt(index)
            if @gameLayerDraggedList.size() == 0
                if draggableGameLayer.isDraggable
                    if @rectangleCollisionUtil.isInside(draggableGameLayer.getXP(), draggableGameLayer.getYP(), draggableGameLayer.getX2(), draggableGameLayer.getY2(), point.getX(), point.getY())
                        draggableGameLayer.isDropped = false
                        draggableGameLayer.isDragged = true
                        @gameLayerDraggedList.add(draggableGameLayer)
                    end
                end
            end
            index += 1
        end
    end
    java_overload :onPressedMotionGestureEvent, 1
    

    def released(ev)
        begin
            size = @gameLayerDraggedList.size()
            draggableGameLayer = nil
            index = 0
            while index < size
                draggableGameLayer = @gameLayerDraggedList.get(index)
                draggableGameLayer.isDragged = false
                draggableGameLayer.isDropped = true
                index += 1
            end
            @gameLayerDraggedList.clear()
        rescue StandardError => e
            stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
            stringBuffer.append(@commonStrings.EXCEPTION_LABEL)
            stringBuffer.append(::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().toString(ev.getMotionGesture()))
            @logUtil.put(stringBuffer.to_s, self, "release", e)
        end
    end
    java_overload :released, 1
    

    def onMotionGestureEvent(ev)
        begin
            motionGestureInput = ev.getMotionGesture()
            if motionGestureInput == ::Org::Allbinary::Input::Motion::Gesture::TouchMotionGestureFactory.getInstance().PRESSED
                self.onPressedMotionGestureEvent(ev)
            elsif motionGestureInput == ::Org::Allbinary::Input::Motion::Gesture::TouchMotionGestureFactory.getInstance().RELEASED
                self.released(ev)
            end
        rescue StandardError => e
            stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
            stringBuffer.append(@commonStrings.EXCEPTION_LABEL)
            stringBuffer.append(::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().toString(ev.getMotionGesture()))
            @logUtil.put(stringBuffer.to_s, self, "onMotionGestureEvent", e)
        end
    end
    java_overload :onMotionGestureEvent, 1
end

module ::Org; module Allbinary; module Game; module Canvas; autoload :ABToGBUtil, "org/allbinary/game/canvas/ABToGBUtil" unless const_defined?(:ABToGBUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :CollidableDestroyableDamageableLayer, "org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" unless const_defined?(:CollidableDestroyableDamageableLayer, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :MotionGestureInput, "org/allbinary/input/motion/gesture/MotionGestureInput" unless const_defined?(:MotionGestureInput, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :TouchMotionGestureFactory, "org/allbinary/input/motion/gesture/TouchMotionGestureFactory" unless const_defined?(:TouchMotionGestureFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :ForcedLogUtil, "org/allbinary/logic/communication/log/ForcedLogUtil" unless const_defined?(:ForcedLogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Util; module Event; autoload :AllBinaryEventObject, "org/allbinary/logic/util/event/AllBinaryEventObject" unless const_defined?(:AllBinaryEventObject, false); end; end; end; end; end
module ::Org; module Allbinary; module MathPackage; autoload :RectangleCollisionUtil, "org/allbinary/math/RectangleCollisionUtil" unless const_defined?(:RectangleCollisionUtil, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
autoload :MotionGestureEvent, "org/allbinary/input/motion/gesture/observer/MotionGestureEvent" unless const_defined?(:MotionGestureEvent, false)

end; end; end; end; end; end

