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
# package org.allbinary.game.layer.form

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/input/KeyInterface"
require "org/allbinary/game/input/event/DownGameKeyEventListenerInterface"
require "org/allbinary/game/input/event/DownKeyEventListenerInterface"
require "org/allbinary/game/input/event/RawKeyEventListener"
require "org/allbinary/input/motion/gesture/observer/BaseMotionGestureEventListener"

module ::Org; module Allbinary; module Game; module Layer; module Form

class GDFormInput
    include ::Org::Allbinary::Game::Input::KeyInterface
    include ::Org::Allbinary::Game::Input::Event::DownGameKeyEventListenerInterface
    include ::Org::Allbinary::Input::Motion::Gesture::Observer::BaseMotionGestureEventListener
    include ::Org::Allbinary::Game::Input::Event::RawKeyEventListener
    include ::Org::Allbinary::Game::Input::Event::DownKeyEventListenerInterface
    

    def onEventRaw(keyCode, deviceId, repeated)
    end
    java_overload :onEventRaw, 3
    

    def onEvent(eventObject)
    end
    java_overload :onEvent, 1
    

    def onPressGameKeyEvent(gameKeyEvent)
    end
    java_overload :onPressGameKeyEvent, 1
    

    def onDownGameKeyEvent(gameKeyEvent)
    end
    java_overload :onDownGameKeyEvent, 1
    

    # throws Exception
    def onDownKeyEvent(keyInteger)
    end
    java_overload :onDownKeyEvent, 1
    

    # throws Exception
    def onDownKey(keyInteger)
    end
    java_overload :onDownKey, 1
    

    def onUpGameKeyEvent(gameKeyEvent)
    end
    java_overload :onUpGameKeyEvent, 1
    

    def onMotionGestureEvent(motionGestureEvent)
    end
    java_overload :onMotionGestureEvent, 1
    

    def onScrolledMotionGestureEvent(motionGestureEvent)
    end
    java_overload :onScrolledMotionGestureEvent, 1
    

    def keyPressed(keyCode)
    end
    java_overload :keyPressed, 1
    

    def keyReleased(keyCode)
    end
    java_overload :keyReleased, 1
    

    def keyPressedByDevice(keyCode, deviceId)
    end
    java_overload :keyPressedByDevice, 2
    

    def keyReleasedByDevice(keyCode, deviceId)
    end
    java_overload :keyReleasedByDevice, 2
    

    def reset()
    end
    java_overload :reset, 0
end

module ::Org; module Allbinary; module Game; module Input; module Event; autoload :GameKeyEvent, "org/allbinary/game/input/event/GameKeyEvent" unless const_defined?(:GameKeyEvent, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Input; module Event; autoload :GameKeyEventListenerInterface, "org/allbinary/game/input/event/GameKeyEventListenerInterface" unless const_defined?(:GameKeyEventListenerInterface, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Input; module Event; autoload :UpGameKeyEventListenerInterface, "org/allbinary/game/input/event/UpGameKeyEventListenerInterface" unless const_defined?(:UpGameKeyEventListenerInterface, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MotionGestureEvent, "org/allbinary/input/motion/gesture/observer/MotionGestureEvent" unless const_defined?(:MotionGestureEvent, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Util; module Event; autoload :AllBinaryEventObject, "org/allbinary/logic/util/event/AllBinaryEventObject" unless const_defined?(:AllBinaryEventObject, false); end; end; end; end; end

end; end; end; end; end

