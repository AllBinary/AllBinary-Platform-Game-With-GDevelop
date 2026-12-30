# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer.form

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/layer/GDAnimationBehaviorBase"

module ::Org; module Allbinary; module Game; module Layer; module Form

class GDItemAnimationBehavior < ::Org::Allbinary::Game::Layer::GDAnimationBehaviorBase
    attr_accessor :gameKeyFactory, :hasFocus

    def jfields_org_allbinary_game_layer_form_GDItemAnimationBehavior
        @gameKeyFactory = ::Org::Allbinary::Game::Input::GameKeyFactory.getInstance()
        @hasFocus = false unless instance_variable_defined?(:@hasFocus)
    end

    def initialize
        super()
        jfields_org_allbinary_game_layer_form_GDItemAnimationBehavior
    end
    

    def select(gameKey, keyCode)
        return 0
    end
    java_overload :select, 2, -> { [::Org::Allbinary::Game::Input::GameKey, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Input::GameKey)) && java_overload_args[1].is_a?(::Integer) end
    

    def onMotionGestureEvent(motionGestureEvent)
    end
    java_overload :onMotionGestureEvent, 1, -> { [::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Input::Motion::Gesture::Observer::MotionGestureEvent)) end
    

    def keyPressed(keyCode)
    end
    java_overload :keyPressed, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def isFocusable()
        return true
    end
    java_overload :isFocusable, 0
    

    def setFocus(hasFocus)
        @hasFocus = hasFocus
    end
    java_overload :setFocus, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0] == true || java_overload_args[0] == false) end
    

    def hasFocus()
        return @hasFocus
    end
    java_overload :hasFocus, 0
    

    def traverse(gameKeyCode, top, bottom, action)
        return 0
    end
    java_overload :traverse, 4, -> { [nil, nil, nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && (java_overload_args[3] == true || java_overload_args[3] == false) end
end

module ::Org; module Allbinary; module Game; module Input; autoload :GameKey, "org/allbinary/game/input/GameKey" unless const_defined?(:GameKey, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :GameKeyFactory, "org/allbinary/game/input/GameKeyFactory" unless const_defined?(:GameKeyFactory, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; module Observer; autoload :MotionGestureEvent, "org/allbinary/input/motion/gesture/observer/MotionGestureEvent" unless const_defined?(:MotionGestureEvent, false); end; end; end; end; end; end

end; end; end; end; end

