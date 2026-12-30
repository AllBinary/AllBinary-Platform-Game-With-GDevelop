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
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

class GDGameInputProcessor
    attr_accessor :logUtil, :gameInputStrings, :heldLetters, :currentLetters, :digitEvents, :physicalSpace, :physicalControl, :gameKeyEventList, :removalGameKeyEventList, :keyEventList, :removalKeyEventList, :playerGameInput
    # Deliver physical keys to the active scene, one edge per game tick.
    class PhysicalKey
        attr_accessor :code, :edges, :bound, :held

        def jfields_org_allbinary_game_canvas_GDGameInputProcessor_PhysicalKey
            @code = 0 unless instance_variable_defined?(:@code)
            @edges = ::Java::Util::Concurrent::ConcurrentLinkedQueue.new()
            @bound = false unless instance_variable_defined?(:@bound)
            @held = false unless instance_variable_defined?(:@held)
        end
        

        def initialize(code)
            jfields_org_allbinary_game_canvas_GDGameInputProcessor_PhysicalKey
            @code = code
        end
        

        def enqueue(down)
            if !(@bound)
                return false
            end
            @edges.offer(down)
            return true
        end
        

        # throws Exception
        def process(globals, manager, key)
            hasHandler = globals.inputProcessorArray[@code].is_a?(::Org::Allbinary::Game::Input::GDRGameInputProcessor)
            if !(hasHandler) && !(globals.instructions.pollsPhysicalKey(@code))
                if @bound
                    @bound = false
                    @edges.clear()
                end
                @held = false
                return
            end
            @bound = true
            edge = @edges.poll()
            if edge != nil
                @held = (edge).java_unbox
                globals.instructions.key(@code, @held)
                if !(@held) && hasHandler
                    globals.inputProcessorArray[@code].processReleasedEvent(manager, key)
                end
            end
            if @held && hasHandler
                globals.inputProcessorArray[@code].processEvent(manager, key)
            end
        end
    end

    def jfields_org_allbinary_game_canvas_GDGameInputProcessor
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @gameInputStrings = ::Org::Allbinary::Game::Input::GameInputStrings.getInstance()
        @heldLetters = (Array.new(26, false)).tap { |java_array| java_array.instance_variable_set(:@java_component, :Z) }
        @currentLetters = NO_LETTERS
        @digitEvents = self.createDigitEvents()
        @physicalSpace = ::Org::Allbinary::Game::Input::Event::GameKeyEvent.createEvent(self, 0, SPACE.code)
        @physicalControl = ::Org::Allbinary::Game::Input::Event::GameKeyEvent.createEvent(self, 0, CONTROL.code)
        @gameKeyEventList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @removalGameKeyEventList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @keyEventList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @removalKeyEventList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @playerGameInput = ::Org::Allbinary::Game::Input::PlayerInput.new(@keyEventList, @removalKeyEventList, @gameKeyEventList, @removalGameKeyEventList, 0)
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDGameInputProcessor
    end
    

    def self.enqueueBoundLetter(letter, down)
        if letter < ("A").ord || letter > ("Z").ord || (@@boundLetters & (((((1) << (((((((letter - ("A").ord) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) & 31)) + 0x80000000) % 0x100000000 - 0x80000000))) == 0
            return false
        end
        return GDGameInputProcessor.enqueueLetter(letter, down)
    end
    

    def self.registerLetterInput(scene)
        (LETTER_SCENES).java_monitor.synchronize do
            if !(LETTER_SCENES.containsKey(scene))
                LETTER_SCENES.put(scene, ::Java::Util::Concurrent::ConcurrentLinkedQueue.new())
            end
        end
    end
    

    def self.enqueueLetter(letter, down)
        events = @@activeLetters
        if events == NO_LETTERS || letter < ("A").ord || letter > ("Z").ord
            return false
        end
        events.offer((down ? letter : ((((-letter) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        return true
    end
    

    # throws Exception
    def processLetters(globals, manager)
        events = nil
        polled = globals.instructions.polledLetterMask()
        (LETTER_SCENES).java_monitor.synchronize do
            if polled != 0 && !(LETTER_SCENES.containsKey(globals))
                GDGameInputProcessor.registerLetterInput(globals)
            end
            if !(LETTER_SCENES.containsKey(globals))
                key = ("a").ord
                while key <= ("z").ord && key < globals.inputProcessorArray.length
                    if globals.inputProcessorArray[key].is_a?(::Org::Allbinary::Game::Input::GDRGameInputProcessor)
                        GDGameInputProcessor.registerLetterInput(globals)
                        break
                    end
                    key = ((((key + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
            end
            events = LETTER_SCENES.getOrDefault(globals, NO_LETTERS)
        end
        if @currentLetters != events
            i = 0
            while i < @heldLetters.length
                @heldLetters[i] = false
                i += 1
            end
            @currentLetters = events
        end
        @@activeLetters = events
        if events == NO_LETTERS
            @@boundLetters = 0
            return
        end
        edge = events.poll()
        if edge != nil
            letter = (edge).abs
            globals.instructions.key(letter, (edge).java_unbox > 0)
            @heldLetters[letter - ("A").ord] = (edge).java_unbox > 0
        end
        bindings = polled
        i = 0
        while i < @heldLetters.length
            code = ((((("a").ord + i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if code >= globals.inputProcessorArray.length || !(globals.inputProcessorArray[code].is_a?(::Org::Allbinary::Game::Input::GDRGameInputProcessor))
                i += 1; next
            end
            bindings |= ((((1) << ((i) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)
            released = edge != nil && edge == ((((-((((("A").ord + i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if !(@heldLetters[i]) && !(released)
                i += 1; next
            end
            key = ::Org::Allbinary::Game::Input::Event::GameKeyEvent.createEvent(self, 0, code)
            if released
                globals.inputProcessorArray[code].processReleasedEvent(manager, key)
            else
                globals.inputProcessorArray[code].processEvent(manager, key)
            end
            i += 1
        end
        @@boundLetters = bindings
    end
    

    def self.createDigitKeys()
        keys = Array.new(10, nil)
        keys[0] = RETURN
        digit = 1
        while digit < keys.length
            keys[digit] = PhysicalKey.new(::Javax::Microedition::Lcdui::Canvas::KEY_NUM0 + digit)
            digit += 1
        end
        return keys
    end
    

    def createDigitEvents()
        events = Array.new(DIGITS.length, nil)
        digit = 0
        while digit < events.length
            events[digit] = ::Org::Allbinary::Game::Input::Event::GameKeyEvent.createEvent(self, 0, DIGITS[digit].code)
            digit += 1
        end
        return events
    end
    

    def self.enqueueDigit(digit, down)
        return DIGITS[digit].enqueue(down)
    end
    

    def self.enqueueControl(down)
        return CONTROL.enqueue(down)
    end
    

    def self.enqueueSpace(down)
        return SPACE.enqueue(down)
    end
    

    def self.enqueueReturn(down)
        return RETURN.enqueue(down)
    end
    

    # throws Exception
    def process(allbinaryLayerManager, specialAnimation)
        if specialAnimation == ::Org::Allbinary::Animation::Special::SpecialAnimation.getInstance()
            return
        end
        globals = (specialAnimation).getGlobals()
        self.processLetters(globals, allbinaryLayerManager)
        SPACE.process(globals, allbinaryLayerManager, @physicalSpace)
        CONTROL.process(globals, allbinaryLayerManager, @physicalControl)
        digit = 0
        while digit < DIGITS.length
            DIGITS[digit].process(globals, allbinaryLayerManager, @digitEvents[digit])
            digit += 1
        end
        gameKeyEvent = nil
        size = @gameKeyEventList.size()
        index = 0
        while index < size
            gameKeyEvent = @gameKeyEventList.get(index)
            globals.instructions.key(gameKeyEvent.getKey(), true)
            globals.inputProcessorArray[gameKeyEvent.getKey()].processEvent(allbinaryLayerManager, gameKeyEvent)
            index += 1
        end
        size2 = @removalGameKeyEventList.size()
        index = 0
        while index < size2
            gameKeyEvent = @removalGameKeyEventList.get(index)
            globals.instructions.key(gameKeyEvent.getKey(), false)
            globals.inputProcessorArray[gameKeyEvent.getKey()].processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
            index += 1
        end
        keyAsInteger = nil
        size3 = @keyEventList.size()
        if size3 > 0
            keyAsInteger = @keyEventList.get(0)
            globals.anyKeyProcessorArray[0].process(allbinaryLayerManager, keyAsInteger)
        end
        index = 0
        while index < size3
            keyAsInteger = @keyEventList.get(index)
            globals.unmappedInputProcessorArray[keyAsInteger.to_i].process(allbinaryLayerManager, keyAsInteger)
            index += 1
        end
        size4 = @removalKeyEventList.size()
        index = 0
        while index < size4
            keyAsInteger = @removalKeyEventList.get(index)
            globals.unmappedInputProcessorArray[keyAsInteger.to_i].processReleased(allbinaryLayerManager, keyAsInteger)
            index += 1
        end
        self.processInput(allbinaryLayerManager)
    end
    

    # throws Exception
    def processInput(allbinaryLayerManager)
        begin
            @playerGameInput.update()
        rescue StandardError => e
            commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
            @logUtil.putF(commonStrings.EXCEPTION, self, @gameInputStrings.PROCESS_INPUT)
        end
    end
    

    def getPlayerGameInput()
        return @playerGameInput
    end
    

    def getGameKeyEventList()
        return @gameKeyEventList
    end

    def self.activeLetters()
        GDGameInputProcessor.java_static_fields unless @java_static_fields_started
        return defined?(@@activeLetters) ? @@activeLetters : nil
    end

    def self.activeLetters=(value)
        GDGameInputProcessor.java_static_fields unless @java_static_fields_started
        @@activeLetters = value
    end

    def self.boundLetters()
        GDGameInputProcessor.java_static_fields unless @java_static_fields_started
        return defined?(@@boundLetters) ? @@boundLetters : nil
    end

    def self.boundLetters=(value)
        GDGameInputProcessor.java_static_fields unless @java_static_fields_started
        @@boundLetters = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:LETTER_SCENES, ::Java::Util::WeakHashMap.new())
            const_set(:NO_LETTERS, ::Java::Util::Concurrent::ConcurrentLinkedQueue.new())
            @@activeLetters = NO_LETTERS
            @@boundLetters = 0
            const_set(:SPACE, PhysicalKey.new(32))
            const_set(:CONTROL, PhysicalKey.new(17))
            const_set(:RETURN, PhysicalKey.new(::Javax::Microedition::Lcdui::Canvas::KEY_NUM0))
            const_set(:DIGITS, GDGameInputProcessor.createDigitKeys())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:LETTER_SCENES, :NO_LETTERS, :SPACE, :CONTROL, :RETURN, :DIGITS].include?(name)
            GDGameInputProcessor.java_static_fields
            return GDGameInputProcessor.const_get(name, false) if GDGameInputProcessor.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Java; module Util; autoload :WeakHashMap, "java/util/WeakHashMap" unless const_defined?(:WeakHashMap, false); end; end
module ::Java; module Util; module Concurrent; autoload :ConcurrentLinkedQueue, "java/util/concurrent/ConcurrentLinkedQueue" unless const_defined?(:ConcurrentLinkedQueue, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Canvas, "javax/microedition/lcdui/Canvas" unless const_defined?(:Canvas, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :Animation, "org/allbinary/animation/Animation" unless const_defined?(:Animation, false); end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :GDRGameInputProcessor, "org/allbinary/game/input/GDRGameInputProcessor" unless const_defined?(:GDRGameInputProcessor, false); end; end; end; end
module ::Org; module Allbinary; module Animation; module Special; autoload :SpecialAnimation, "org/allbinary/animation/special/SpecialAnimation" unless const_defined?(:SpecialAnimation, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :GameInputStrings, "org/allbinary/game/input/GameInputStrings" unless const_defined?(:GameInputStrings, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :PlayerGameInput, "org/allbinary/game/input/PlayerGameInput" unless const_defined?(:PlayerGameInput, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :PlayerInput, "org/allbinary/game/input/PlayerInput" unless const_defined?(:PlayerInput, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; module Event; autoload :GameKeyEvent, "org/allbinary/game/input/event/GameKeyEvent" unless const_defined?(:GameKeyEvent, false); end; end; end; end; end
module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayerManager, "org/allbinary/layer/AllBinaryLayerManager" unless const_defined?(:AllBinaryLayerManager, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
autoload :GDSceneGlobals, "org/allbinary/game/canvas/GDSceneGlobals" unless const_defined?(:GDSceneGlobals, false)
autoload :GDSpecialAnimation, "org/allbinary/game/canvas/GDSpecialAnimation" unless const_defined?(:GDSpecialAnimation, false)

begin
    GDGameInputProcessor.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

