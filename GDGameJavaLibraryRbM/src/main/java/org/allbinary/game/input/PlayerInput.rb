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
# package org.allbinary.game.input

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/input/event/DownKeyEventListenerInterface"
require "org/allbinary/game/input/event/UpKeyEventListenerInterface"
require "org/allbinary/game/input/PlayerGameInput"

module ::Org; module Allbinary; module Game; module Input

class PlayerInput < PlayerGameInput
    include ::Org::Allbinary::Game::Input::Event::DownKeyEventListenerInterface
    include ::Org::Allbinary::Game::Input::Event::UpKeyEventListenerInterface
    attr_accessor :keyEventList, :removalKeyEventList

    def jfields_org_allbinary_game_input_PlayerInput
        @keyEventList = nil unless instance_variable_defined?(:@keyEventList)
        @removalKeyEventList = nil unless instance_variable_defined?(:@removalKeyEventList)
    end
    

    def initialize(keyEventList, removalKeyEventList, gameKeyEventList, removalGameKeyEventList, playerInputId)
        super(gameKeyEventList, removalGameKeyEventList, playerInputId)
        jfields_org_allbinary_game_input_PlayerInput
        @keyEventList = keyEventList
        @removalKeyEventList = removalKeyEventList
    end
    

    def onDownKey(keyInteger)
        java_monitor.synchronize do
        if keyInteger.to_i > 0
            self.addKey(keyInteger)
        else
        end
        end
    end
    java_overload :onDownKey, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Integer)) end
    

    def onUpKeyEvent(keyInteger)
        java_monitor.synchronize do
        if keyInteger.to_i > 0
            self.addKeyForRemoval(keyInteger)
        else
        end
        end
    end
    java_overload :onUpKeyEvent, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Integer)) end
    

    def addKey(keyInteger)
        java_monitor.synchronize do
        if @isRemoveDuplicateKeyPresses && @keyEventList.contains(keyInteger)
            return
        end
        if keyInteger != nil
            @keyEventList.add(keyInteger)
        else
            @logUtil.putF("Danger Passed Null KeyEvent", self, @commonStrings.ADD)
        end
        end
    end
    java_overload :addKey, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Integer)) end
    

    def addKeyForRemoval(keyInteger)
        java_monitor.synchronize do
        @removalKeyEventList.add(keyInteger)
        end
    end
    java_overload :addKeyForRemoval, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Integer)) end
    

    def isKeyForRemoval(keyInteger)
        java_monitor.synchronize do
        return @removalKeyEventList.contains(keyInteger)
        end
    end
    java_overload :isKeyForRemoval, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Integer)) end
    

    def clear()
        java_monitor.synchronize do
        PlayerInput.superclass.java_super_method(:clear, 0).bind(self).call()
        @keyEventList.clear()
        end
    end
    java_overload :clear, 0
    

    def removeNonAIInputGameKeyEvents()
        java_monitor.synchronize do
        PlayerInput.superclass.java_super_method(:removeNonAIInputGameKeyEvents, 0).bind(self).call()
        list = @keyEventList
        index = list.size()
        while (index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) >= 0
            list.removeAt(index)
        end
        end
    end
    java_overload :removeNonAIInputGameKeyEvents, 0
    

    def update()
        java_monitor.synchronize do
        PlayerInput.superclass.java_super_method(:update, 0).bind(self).call()
        removeList = @removalKeyEventList
        list = @keyEventList
        size = removeList.size()
        index = 0
        while index < size
            anyType = removeList.objectArray[index]
            index2 = list.size()
            while (index2 = ((((index2 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) >= 0
                if list.objectArray[index2] == anyType
                    list.removeAt(index2)
                end
            end
            index += 1
        end
        removeList.clear()
        end
    end
    java_overload :update, 0
end

module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end

end; end; end; end

