# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
require "org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener"

module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer

class GDMotionGestureEventListener
    include BaseMotionGestureEventListener
    attr_accessor :initialized

    def jfields_org_allbinary_input_motion_gesture_observer_GDMotionGestureEventListener
        @initialized = false
    end

    def initialize
        jfields_org_allbinary_input_motion_gesture_observer_GDMotionGestureEventListener
    end
    

    def onEvent(eventObject)
    end
    java_overload :onEvent, 1
    

    def onMotionGestureEvent(motionGestureEvent)
    end
    java_overload :onMotionGestureEvent, 1
    

    def onScrolledMotionGestureEvent(motionGestureEvent)
    end
    java_overload :onScrolledMotionGestureEvent, 1

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NULL_GD_MOTION_GESTURE_EVENT_LISTENER, GDMotionGestureEventListener.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NULL_GD_MOTION_GESTURE_EVENT_LISTENER].include?(name)
            GDMotionGestureEventListener.java_static_fields
            return GDMotionGestureEventListener.const_get(name, false) if GDMotionGestureEventListener.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module Util; module Event; autoload :AllBinaryEventObject, "org/allbinary/logic/util/event/AllBinaryEventObject" unless const_defined?(:AllBinaryEventObject, false); end; end; end; end; end
autoload :MotionGestureEvent, "org/allbinary/input/motion/gesture/observer/MotionGestureEvent" unless const_defined?(:MotionGestureEvent, false)

begin
    GDMotionGestureEventListener.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

