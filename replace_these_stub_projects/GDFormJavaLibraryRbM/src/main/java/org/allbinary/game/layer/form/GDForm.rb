# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer.form

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/input/event/DownKeyEventListenerInterface"
require "org/allbinary/game/input/event/RawKeyEventListener"

module ::Org; module Allbinary; module Game; module Layer; module Form

class GDForm
    include ::Org::Allbinary::Game::Input::Event::RawKeyEventListener
    include ::Org::Allbinary::Game::Input::Event::DownKeyEventListenerInterface
    

    def initialize()
    end
    

    def onEventRaw(keyCode, deviceId, repeated)
    end
    java_overload :onEventRaw, 3
    

    def submit()
    end
    java_overload :submit, 0
    

    def open()
    end
    java_overload :open, 0
    

    # throws Exception
    def close()
    end
    java_overload :close, 0
    

    def onMotionGestureEvent(motionGestureEvent)
    end
    java_overload :onMotionGestureEvent, 1
    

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
    

    def onEvent(eventObject)
    end
    java_overload :onEvent, 1
    

    def append(gameLayerAsItem)
        return -1
    end
    java_overload :append, 1
    

    def delete(itemNum)
    end
    java_overload :delete, 1
    

    def deleteAll()
    end
    java_overload :deleteAll, 0
    

    def get(itemNum)
        raise RuntimeError.new()
    end
    java_overload :get, 1
    

    def getHeight()
        return -1
    end
    java_overload :getHeight, 0
    

    def getWidth()
        return -1
    end
    java_overload :getWidth, 0
    

    def insert(itemNum, gameLayerAsItem)
    end
    java_overload :insert, 2
    

    def set(itemNum, gameLayerAsItem)
    end
    java_overload :set, 2
    

    def setItemStateListener(iListener)
    end
    java_overload :setItemStateListener, 1
    

    def size()
        return 0
    end
    java_overload :size, 0
    

    def fireItemStateListener_j1(gameLayerAsItem)
    end
    java_overload_classes(:fireItemStateListener_j1) { [::Org::Allbinary::Game::Layer::GDGameLayer] }
    

    def fireItemStateListener_j0()
    end

    def fireItemStateListener(*java_overload_args)
        return fireItemStateListener_j1(*java_overload_args) if java_overload_args.length == 1
        return fireItemStateListener_j0(*java_overload_args) if java_overload_args.length == 0
        raise ArgumentError, "No method fireItemStateListener takes #{java_overload_args.length} arguments"
    end
    

    def hideNotify()
    end
    java_overload :hideNotify, 0
    

    def keyPressed(keyCode)
    end
    java_overload :keyPressed, 1
    

    def keyReleased(keyCode)
    end
    java_overload :keyReleased, 1
    

    def keyRepeated(keyCode)
    end
    java_overload :keyRepeated, 1
    

    def keyPressedByDevice(keyCode, deviceId)
    end
    java_overload :keyPressedByDevice, 2
    

    def keyReleasedByDevice(keyCode, deviceId)
    end
    java_overload :keyReleasedByDevice, 2
    

    def showNotify()
    end
    java_overload :showNotify, 0
    

    def traverse(keyCode, top, bottom)
        return -1
    end
    java_overload :traverse, 3
    

    def getTopVisibleIndex(top)
        return -1
    end
    java_overload :getTopVisibleIndex, 1
    

    def getBottomVisibleIndex(bottom)
        return -1
    end
    java_overload :getBottomVisibleIndex, 1
    

    def getHeightToItem(itemIndex)
        return -1
    end
    java_overload :getHeightToItem, 1
    

    def reset()
    end
    java_overload :reset, 0
end

module ::Org; module Allbinary; module Game; module Input; module Event; autoload :GameKeyEvent, "org/allbinary/game/input/event/GameKeyEvent" unless const_defined?(:GameKeyEvent, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MotionGestureEvent, "org/allbinary/input/motion/gesture/observer/MotionGestureEvent" unless const_defined?(:MotionGestureEvent, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Util; module Event; autoload :AllBinaryEventObject, "org/allbinary/logic/util/event/AllBinaryEventObject" unless const_defined?(:AllBinaryEventObject, false); end; end; end; end; end
autoload :GDGameLayerItemStateListener, "org/allbinary/game/layer/form/GDGameLayerItemStateListener" unless const_defined?(:GDGameLayerItemStateListener, false)

end; end; end; end; end

