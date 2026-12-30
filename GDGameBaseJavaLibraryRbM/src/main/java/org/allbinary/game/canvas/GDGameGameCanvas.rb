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
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/displayable/canvas/AllBinaryGameCanvas"
require "org/allbinary/game/displayable/canvas/StartIntermissionPaintable"

module ::Org; module Allbinary; module Game; module Canvas

class GDGameGameCanvas < ::Org::Allbinary::Game::Displayable::Canvas::AllBinaryGameCanvas
    attr_accessor :WAIT, :portion, :abeClientInformation, :gamePerformanceInitUpdatePaintable, :gyroOrientationSensor, :accelerometerOrientationSensor, :playerTimeDelayHelper, :primaryPlayerQueue_pGDGameGameCanvas, :secondaryPlayerQueue_pGDGameGameCanvas, :features, :soundGameFeature
class GDStartIntermissionPaintable < ::Org::Allbinary::Game::Displayable::Canvas::StartIntermissionPaintable
            

            def initialize(combatGameCanvas)
                super(combatGameCanvas, [::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING], ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().RED, ::Javax::Microedition::Lcdui::Font.getDefaultFont())
                @lineYOffsetArray = [0]
            end
        end

    def jfields_org_allbinary_game_canvas_GDGameGameCanvas
        @WAIT = ::Org::Allbinary::Game::Configuration::GameSpeed.getInstance().getDelay()
        @portion = 4
        @abeClientInformation = nil unless instance_variable_defined?(:@abeClientInformation)
        @gamePerformanceInitUpdatePaintable = ::Org::Allbinary::Game::Displayable::Canvas::GamePerformanceInitUpdatePaintable.new()
        @gyroOrientationSensor = ::Org::Allbinary::Input::Gyro::GyroSensorFactory.getInstance()
        @accelerometerOrientationSensor = ::Org::Allbinary::Input::Accelerometer::AccelerometerSensorFactory.getInstance()
        @playerTimeDelayHelper = ::Org::Allbinary::TimePackage::TimeDelayHelper.new(2000)
        @primaryPlayerQueue_pGDGameGameCanvas = ::Org::Allbinary::Media::Audio::PrimaryPlayerQueueFactory.getInstance()
        @secondaryPlayerQueue_pGDGameGameCanvas = ::Org::Allbinary::Media::Audio::SecondaryPlayerQueueFactory.getInstance()
        @features = ::Org::Allbinary::Game::Configuration::Feature::Features.getInstance()
        @soundGameFeature = ::Org::Allbinary::Game::Configuration::Feature::GameFeatureFactory.getInstance().SOUND
    end
    

    def initialize(abeClientInformation, commandListener, allBinaryGameLayerManager)
        super(commandListener, allBinaryGameLayerManager, ::Org::Allbinary::Game::Score::BasicHighScoresFactory.new(abeClientInformation, GDGameSoftwareInfo.getInstance()), ::Org::Allbinary::Game::Init::GDGameStaticInitializerFactory.new(), false)
        jfields_org_allbinary_game_canvas_GDGameGameCanvas
        @abeClientInformation = abeClientInformation
    end
    

    def initSpecialPaint()
        GDGameGameCanvas.superclass.java_super_method(:initSpecialPaint, 0).bind(self).call()
        # local class GDStartIntermissionPaintable is defined in the class body
        self.setStartIntermissionPaintable(GDStartIntermissionPaintable.allocate.tap { |java_inner| java_inner.instance_variable_set(:@java_enclosing_instance, self); java_inner.__send__(:initialize, self) })
    end
    java_overload :initSpecialPaint, 0
    

    # throws Exception
    def mediaInit()
        @logUtil.putF(@commonStrings.START, self, "mediaInit")
        ::Org::Allbinary::Media::Audio::AllBinaryMediaManager.init(::Org::Allbinary::Media::Audio::GDGameSoundsFactory.getInstance())
    end
    java_overload :mediaInit, 0
    

    # throws Exception
    def updateTouch()
        gameInfo = @gameLayerManager.getGameInfo()
        if gameInfo.getGameType() != ::Org::Allbinary::Game::GameTypeFactory.getInstance().BOT
            nextTouchInputFactory = ::Org::Allbinary::Input::Motion::Button::GDGameTouchButtonsBuilder.getInstance(self.getSensorGameUpdateProcessor())
            if ::Org::Allbinary::Game::Configuration::Feature::Features.getInstance().isFeature(::Org::Allbinary::Game::Configuration::Feature::TouchFeatureFactory.getInstance().AUTO_HIDE_SHOW_SCREEN_BUTTONS)
                if gameInfo.getCurrentLevel() - self.getStartLevel() >= 1
                    nextTouchInputFactory = ::Org::Allbinary::Input::Motion::Button::GDGameNeededTouchButtonsBuilder.getInstance(self.getSensorGameUpdateProcessor())
                end
            end
            self.updateCurrentTouchInputFactory(nextTouchInputFactory)
        end
    end
    java_overload :updateTouch, 0
    

    # throws Exception
    def initConfigurable(abeClientInformation)
        java_monitor.synchronize do
        begin
            progressCanvas = ::Org::Allbinary::Graphics::Canvas::Transition::Progress::ProgressCanvasFactory.getInstance()
            if ::Org::Allbinary::Game::Configuration::Event::ChangedGameFeatureListener.getInstance().isChanged()
                GDGameGameCanvas.superclass.java_super_method(:initConfigurable, 1).bind(self).call(abeClientInformation)
                progressCanvas.addNormalPortion(@portion, "Group Manager")
                ::Org::Allbinary::Game::Layer::Identification::GroupLayerManagerListener.getInstance().init(3)
                ::Org::Allbinary::Media::AllBinaryVibration.init()
                ::Org::Allbinary::Game::Configuration::Event::ChangedGameFeatureListener.getInstance().setChanged(false)
                if !(self.isRunning())
                    return
                end
            else
                progressCanvas.addNormalPortion(4, "Skipping Configurable")
            end
        rescue StandardError => e
            @logUtil.put(@commonStrings.EXCEPTION, self, "initConfigurable", e)
        end
        end
    end
    java_overload :initConfigurable, 1, -> { [::Org::Allbinary::Logic::System::Security::Licensing::AbeClientInformationInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::System::Security::Licensing::AbeClientInformationInterface)) end
    

    # throws Exception
    def threadInit()
        begin
            portion = 60
            GDGameGameCanvas.superclass.java_super_method(:initApp, 1).bind(self).call(@abeClientInformation)
            if !(self.isRunning())
                return
            end
            if !(self.isInitialized())
                if !(self.isRunning())
                    return
                end
                progressCanvas = ::Org::Allbinary::Graphics::Canvas::Transition::Progress::ProgressCanvasFactory.getInstance()
                progressCanvas.addNormalPortion(@portion, "Main Processors")
                self.setWait(@WAIT)
                self.loadState()
                list = ::Org::Allbinary::Util::BasicArrayListD.new()
                features = ::Org::Allbinary::Game::Configuration::Feature::Features.getInstance()
                gameFeatureFactory = ::Org::Allbinary::Game::Configuration::Feature::GameFeatureFactory.getInstance()
                if features.isFeature(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR)
                    list.add(::Org::Allbinary::Ai::OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.new())
                end
                if features.isFeature(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR)
                    list.add(::Org::Allbinary::Game::Input::OptimizedGameInputLayerProcessorForCollidableLayer.new())
                end
                if features.isFeature(gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR)
                    list.add(::Org::Allbinary::Game::Collision::OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.new())
                end
                if features.isFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)
                    list.add(::Org::Allbinary::Game::Tick::OptimizedTickableLayerProcessor.new())
                end
                @gameLayerManager.setLayerProcessorList(list)
                progressCanvas.addNormalPortion(@portion, "Initializing Game")
            end
            self.buildGameInit(false)
        rescue StandardError => e
            @logUtil.put(@commonStrings.EXCEPTION, self, "_init", e)
        end
    end
    java_overload :threadInit, 0
    

    # throws Exception
    def buildGameInit(isProgress)
        self.loadResources(@gameLayerManager.getGameInfo().getCurrentLevel())
        progressCanvas = ::Org::Allbinary::Graphics::Canvas::Transition::Progress::ProgressCanvasFactory.getInstance()
        portion = 30
        if isProgress && self.isMainCanvas()
            progressCanvas.start()
            self.getCustomCommandListener().commandAction(::Org::Allbinary::Graphics::Displayable::Command::MyCommandsFactory.getInstance().SET_DISPLAYABLE, progressCanvas)
            portion = 4
        end
        ::Org::Allbinary::Media::Audio::PrimaryPlayerQueueFactory.getInstance().clear()
        ::Org::Allbinary::Media::Audio::SecondaryPlayerQueueFactory.getInstance().clear()
        @gameLayerManager.cleanup()
        if !(self.isRunning())
            return
        end
        progressCanvas.addNormalPortion(@portion, "Building Game Level")
        progressCanvas.addNormalPortion(@portion, "Set Background")
        if !(self.isRunning())
            return
        end
        @gameLayerManager.append(::Org::Allbinary::Game::Layer::PlayerGameInputGameLayer.new(0))
        progressCanvas.addNormalPortion(@portion, "Ending Custom Build")
        if @gameLayerManager.getGameInfo().getGameType() != ::Org::Allbinary::Game::GameTypeFactory.getInstance().BOT
        end
        GDGameGameCanvas.superclass.java_super_method(:buildGame, 1).bind(self).call(@portion)
        self.getStartIntermissionInterface().setEnabled(true)
        self.getEndLevelIntermissionInterface().setEnabled(false)
        self.setGameState(@gameStateFactory.PLAYING_GAME_STATE)
    end
    java_overload :buildGameInit, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0] == true || java_overload_args[0] == false) end
    

    # throws Exception
    def setGameState(gameState)
        GDGameGameCanvas.superclass.java_super_method(:setGameState, 1).bind(self).call(gameState)
        intermissionFactory = ::Org::Allbinary::Game::IntermissionFactory.getInstance()
        if self.getGameState() == @gameStateFactory.PLAYING_GAME_STATE
            self.setMainStateProcessor(self.getProcessGameProcessor())
        elsif self.getGameState() == intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE || self.getGameState() == intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || self.getGameState() == intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE
        else
            self.setMainStateProcessor(self.getProcessGameProcessor())
        end
    end
    java_overload :setGameState, 1, -> { [::Org::Allbinary::Game::State::GameState] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::State::GameState)) end
    

    def draw(graphics)
        self.clear(graphics)
        @basicSetColorUtil.setBasicColorP(graphics, @gameLayerManager.getForegroundBasicColor())
        @gameLayerManager.paint(graphics, 0, 0)
        @nonBotPaintable.paint(graphics)
        @gameSpecificPaintable.paint(graphics)
        @gamePerformanceInitUpdatePaintable.paint(graphics)
        @touchPaintable.paint(graphics)
        @screenCapture.saveFrame()
        halfHeight = ::Org::Allbinary::Graphics::Displayable::GameTickDisplayInfoSingleton.getInstance().getLastHalfHeight()
        graphics.drawString(@gyroOrientationSensor.to_s, 0, ((((halfHeight + 30 + 60) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        graphics.drawString(@accelerometerOrientationSensor.to_s, 0, ((((halfHeight + 30 + 75) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        self.getTouchPaintableP().paint(graphics)
    end
    java_overload :draw, 1, -> { [::Javax::Microedition::Lcdui::Graphics] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) end
    

    # throws Exception
    def processGame()
        if @playerTimeDelayHelper.isTimeTNT()
            if @features.isFeature(@soundGameFeature)
            end
        end
        GDGameGameCanvas.superclass.java_super_method(:processGame, 0).bind(self).call()
        @gamePerformanceInitUpdatePaintable.update()
    end
    java_overload :processGame, 0
end

module ::Javax; module Microedition; module Lcdui; autoload :CommandListener, "javax/microedition/lcdui/CommandListener" unless const_defined?(:CommandListener, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Font, "javax/microedition/lcdui/Font" unless const_defined?(:Font, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :NullCommandListener, "javax/microedition/lcdui/NullCommandListener" unless const_defined?(:NullCommandListener, false); end; end; end
module ::Org; module Allbinary; module Game; module Init; autoload :GDGameStaticInitializerFactory, "org/allbinary/game/init/GDGameStaticInitializerFactory" unless const_defined?(:GDGameStaticInitializerFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module State; autoload :GameStateFactory, "org/allbinary/game/state/GameStateFactory" unless const_defined?(:GameStateFactory, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Accelerometer; autoload :AccelerometerSensorFactory, "org/allbinary/input/accelerometer/AccelerometerSensorFactory" unless const_defined?(:AccelerometerSensorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Gyro; autoload :AllBinaryOrientationSensor, "org/allbinary/input/gyro/AllBinaryOrientationSensor" unless const_defined?(:AllBinaryOrientationSensor, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Gyro; autoload :GyroSensorFactory, "org/allbinary/input/gyro/GyroSensorFactory" unless const_defined?(:GyroSensorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :GDGameSoundsFactory, "org/allbinary/media/audio/GDGameSoundsFactory" unless const_defined?(:GDGameSoundsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Ai; autoload :OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer, "org/allbinary/ai/OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer" unless const_defined?(:OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer, false); end; end; end
module ::Org; module Allbinary; module Game; autoload :GameInfo, "org/allbinary/game/GameInfo" unless const_defined?(:GameInfo, false); end; end; end
module ::Org; module Allbinary; module Game; autoload :GameTypeFactory, "org/allbinary/game/GameTypeFactory" unless const_defined?(:GameTypeFactory, false); end; end; end
module ::Org; module Allbinary; module Game; autoload :IntermissionFactory, "org/allbinary/game/IntermissionFactory" unless const_defined?(:IntermissionFactory, false); end; end; end
module ::Org; module Allbinary; module Game; module Collision; autoload :OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer, "org/allbinary/game/collision/OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer" unless const_defined?(:OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Combat; module Canvas; autoload :CombatGameCanvas, "org/allbinary/game/combat/canvas/CombatGameCanvas" unless const_defined?(:CombatGameCanvas, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; autoload :GameSpeed, "org/allbinary/game/configuration/GameSpeed" unless const_defined?(:GameSpeed, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Event; autoload :ChangedGameFeatureListener, "org/allbinary/game/configuration/event/ChangedGameFeatureListener" unless const_defined?(:ChangedGameFeatureListener, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :Features, "org/allbinary/game/configuration/feature/Features" unless const_defined?(:Features, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :GameFeature, "org/allbinary/game/configuration/feature/GameFeature" unless const_defined?(:GameFeature, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :GameFeatureFactory, "org/allbinary/game/configuration/feature/GameFeatureFactory" unless const_defined?(:GameFeatureFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :TouchFeatureFactory, "org/allbinary/game/configuration/feature/TouchFeatureFactory" unless const_defined?(:TouchFeatureFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Displayable; module Canvas; autoload :GamePerformanceInitUpdatePaintable, "org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable" unless const_defined?(:GamePerformanceInitUpdatePaintable, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :OptimizedGameInputLayerProcessorForCollidableLayer, "org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer" unless const_defined?(:OptimizedGameInputLayerProcessorForCollidableLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :PlayerGameInputGameLayer, "org/allbinary/game/layer/PlayerGameInputGameLayer" unless const_defined?(:PlayerGameInputGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Identification; autoload :GroupLayerManagerListener, "org/allbinary/game/layer/identification/GroupLayerManagerListener" unless const_defined?(:GroupLayerManagerListener, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :BasicHighScoresFactory, "org/allbinary/game/score/BasicHighScoresFactory" unless const_defined?(:BasicHighScoresFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module State; autoload :GameState, "org/allbinary/game/state/GameState" unless const_defined?(:GameState, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Tick; autoload :OptimizedTickableLayerProcessor, "org/allbinary/game/tick/OptimizedTickableLayerProcessor" unless const_defined?(:OptimizedTickableLayerProcessor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Canvas; module Transition; module Progress; autoload :ProgressCanvas, "org/allbinary/graphics/canvas/transition/progress/ProgressCanvas" unless const_defined?(:ProgressCanvas, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Canvas; module Transition; module Progress; autoload :ProgressCanvasFactory, "org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" unless const_defined?(:ProgressCanvasFactory, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorFactory, "org/allbinary/graphics/color/BasicColorFactory" unless const_defined?(:BasicColorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; module Command; autoload :MyCommandsFactory, "org/allbinary/graphics/displayable/command/MyCommandsFactory" unless const_defined?(:MyCommandsFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Button; autoload :BaseTouchInput, "org/allbinary/input/motion/button/BaseTouchInput" unless const_defined?(:BaseTouchInput, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Button; autoload :GDGameNeededTouchButtonsBuilder, "org/allbinary/input/motion/button/GDGameNeededTouchButtonsBuilder" unless const_defined?(:GDGameNeededTouchButtonsBuilder, false); end; end; end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Button; autoload :GDGameTouchButtonsBuilder, "org/allbinary/input/motion/button/GDGameTouchButtonsBuilder" unless const_defined?(:GDGameTouchButtonsBuilder, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing; autoload :AbeClientInformationInterface, "org/allbinary/logic/system/security/licensing/AbeClientInformationInterface" unless const_defined?(:AbeClientInformationInterface, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; autoload :AllBinaryVibration, "org/allbinary/media/AllBinaryVibration" unless const_defined?(:AllBinaryVibration, false); end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :AllBinaryMediaManager, "org/allbinary/media/audio/AllBinaryMediaManager" unless const_defined?(:AllBinaryMediaManager, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :PlayerQueue, "org/allbinary/media/audio/PlayerQueue" unless const_defined?(:PlayerQueue, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :PrimaryPlayerQueueFactory, "org/allbinary/media/audio/PrimaryPlayerQueueFactory" unless const_defined?(:PrimaryPlayerQueueFactory, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :SecondaryPlayerQueueFactory, "org/allbinary/media/audio/SecondaryPlayerQueueFactory" unless const_defined?(:SecondaryPlayerQueueFactory, false); end; end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :TimeDelayHelper, "org/allbinary/time/TimeDelayHelper" unless const_defined?(:TimeDelayHelper, false); end; end; end
autoload :GDGameSoftwareInfo, "org/allbinary/game/canvas/GDGameSoftwareInfo" unless const_defined?(:GDGameSoftwareInfo, false)

end; end; end; end

