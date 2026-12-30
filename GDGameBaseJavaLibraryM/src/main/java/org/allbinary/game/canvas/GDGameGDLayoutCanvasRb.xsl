<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGDLayoutCanvas</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#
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
require "org/allbinary/game/combat/canvas/CombatGameCanvas"

module ::Org; module Allbinary; module Game; module Canvas

class GDGamePhase1Canvas &lt; ::Org::Allbinary::Game::Combat::Canvas::CombatGameCanvas
    attr_accessor :basicColorUtil, :smallBasicColorCacheFactory, :imageCache, :GD_LAYOUT_COLOR, :WAIT, :portion, :gdResources, :gdNodeStatsFactory, :stringBuilder, :specialAnimation, :tileLayerPaintable, :gdGameInputProcessor, :downKeyEventHandler, :upKeyEventHandler, :smallIntegerSingletonFactory, :musicManager, :abeClientInformation, :initGameProcessor, :gamePerformanceInitUpdatePaintable, :gyroOrientationSensor, :accelerometerOrientationSensor, :playerTimeDelayHelper, :primaryPlayerQueue_pGDGamePhase1Canvas, :secondaryPlayerQueue_pGDGamePhase1Canvas, :features, :soundGameFeature

    def jfields_org_allbinary_game_canvas_GDGamePhase1Canvas
        @basicColorUtil = ::Org::Allbinary::Graphics::Color::BasicColorUtil.getInstance()
        @smallBasicColorCacheFactory = ::Org::Allbinary::Graphics::Color::SmallBasicColorCacheFactory.getInstance()
        @imageCache = ::Org::Allbinary::Image::ImageCacheFactory.getInstance()
        @GD_LAYOUT_COLOR = "GDLayout1Color"
        @WAIT = ::Org::Allbinary::Game::Configuration::GameSpeed.getInstance().getDelay()
        @portion = 4
        @gdResources = ::Org::Allbinary::Game::Gd::Resource::GDResources.getInstance()
        @gdNodeStatsFactory = ::Org::Allbinary::Game::Layout::GDNodeStatsFactory.getInstance()
        @stringBuilder = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        @specialAnimation = ::Org::Allbinary::Animation::Special::SpecialAnimation.getInstance()
        @tileLayerPaintable = ::Org::Allbinary::Graphics::Paint::NullPaintable.getInstance()
        @gdGameInputProcessor = GDGameInputProcessor.new()
        @downKeyEventHandler = ::Org::Allbinary::Game::Input::Event::DownKeyEventHandler.getInstance()
        @upKeyEventHandler = ::Org::Allbinary::Game::Input::Event::UpKeyEventHandler.getInstance()
        @smallIntegerSingletonFactory = ::Org::Allbinary::Logic::MathPackage::SmallIntegerSingletonFactory.getInstance()
        @musicManager = nil unless instance_variable_defined?(:@musicManager)
        @abeClientInformation = nil unless instance_variable_defined?(:@abeClientInformation)
        @initGameProcessor = ::Org::Allbinary::Game::Displayable::Canvas::InitGameProcessor.new(self)
        @gamePerformanceInitUpdatePaintable = ::Org::Allbinary::Game::Displayable::Canvas::GamePerformanceInitUpdatePaintable.new()
        @gyroOrientationSensor = ::Org::Allbinary::Input::Gyro::GyroSensorFactory.getInstance()
        @accelerometerOrientationSensor = ::Org::Allbinary::Input::Accelerometer::AccelerometerSensorFactory.getInstance()
        @playerTimeDelayHelper = ::Org::Allbinary::TimePackage::TimeDelayHelper.new(2000)
        @primaryPlayerQueue_pGDGamePhase1Canvas = ::Org::Allbinary::Media::Audio::PrimaryPlayerQueueFactory.getInstance()
        @secondaryPlayerQueue_pGDGamePhase1Canvas = ::Org::Allbinary::Media::Audio::SecondaryPlayerQueueFactory.getInstance()
        @features = ::Org::Allbinary::Game::Configuration::Feature::Features.getInstance()
        @soundGameFeature = ::Org::Allbinary::Game::Configuration::Feature::GameFeatureFactory.getInstance().SOUND
    end
    

    def initialize(abeClientInformation, commandListener, allBinaryGameLayerManager)
        super(commandListener, allBinaryGameLayerManager, ::Org::Allbinary::Game::Score::NoHighScoresFactory.getInstance(), ::Org::Allbinary::Game::Init::GDGameStaticInitializerFactory.new(), false)
        jfields_org_allbinary_game_canvas_GDGamePhase1Canvas
        @gdResources.currentLayoutRequiredTotal = 0
        @abeClientInformation = abeClientInformation
        @musicManager = ::Org::Allbinary::Media::Audio::Music::MusicManagerFactory.createMusicManager(::Org::Allbinary::Media::Audio::GD0GameMusicFactory.getInstance().soundList)
        self.cleanupGame()
        ::Org::Allbinary::Layer::Event::LayerManagerEventHandler.getInstance().addListener(::Org::Allbinary::Game::Layer::Identification::GroupLayerManagerListener.getInstance())
        backgroundBasicColor = @smallBasicColorCacheFactory.getAndOrCreate(@basicColorUtil.getARGB(255, 99, 99, 99))
        foregroundBasicColor = @smallBasicColorCacheFactory.getAndOrCreate(@basicColorUtil.getARGB(255, 255 - backgroundBasicColor.red, 255 - backgroundBasicColor.green, 255 - backgroundBasicColor.blue))
        @gameLayerManager.setBackgroundBasicColor(backgroundBasicColor)
        @gameLayerManager.setForegroundBasicColor(foregroundBasicColor)
    end
    

    def getInGameMenuBehavior()
        return ::Org::Allbinary::Game::Displayable::Canvas::BaseMenuBehavior.getInstance()
    end
    java_overload :getInGameMenuBehavior, 0
    

    def setProcessGameProcessorInit()
        if ::Org::Allbinary::Graphics::Canvas::Transition::Progress::ProgressCanvasFactory.getInstance().isInGame()
            self.setProcessGameProcessor(::Org::Allbinary::Game::Displayable::Canvas::GameProcessor.new(self))
            if self.getMainStateProcessor() == @initGameProcessor
                if self.getGameState() == @gameStateFactory.PLAYING_GAME_STATE
                    self.setMainStateProcessor(self.getProcessGameProcessor())
                end
            end
        else
            self.setProcessGameProcessor(@initGameProcessor)
        end
    end
    java_overload :setProcessGameProcessorInit, 0
    

    def setPlayingGameState()
        self.setWait(@WAIT)
        self.setGameSpecificPaintableP(Class.new(::Org::Allbinary::Graphics::Paint::Paintable.is_a?(Class) ? ::Org::Allbinary::Graphics::Paint::Paintable : Object) do
            include(::Org::Allbinary::Graphics::Paint::Paintable) unless ::Org::Allbinary::Graphics::Paint::Paintable.is_a?(Class)
            define_method(:initialize) do |*java_arguments|
                super(*java_arguments)
                @specialAnimation = GD0SpecialAnimation.getInstance()
            end
            

            define_method(:paint) do |graphics|
                @specialAnimation.paintXY(graphics, 0, 0)
            end
            java_overload :paint, 1
            

            define_method(:paintThreed) do |graphics|
                @specialAnimation.paintThreedXYZ(graphics, 0, 0, 0)
            end
            java_overload :paintThreed, 1
        end.new())
    end
    java_overload :setPlayingGameState, 0
    

    def open()
        GDGamePhase1Canvas.superclass.java_super_method(:open, 0).bind(self).call()
        @specialAnimation.open()
    end
    java_overload :open, 0
    

    def close()
        GDGamePhase1Canvas.superclass.java_super_method(:close, 0).bind(self).call()
        @specialAnimation.close()
    end
    java_overload :close, 0
    

    def initSpecialPaint()
        GDGamePhase1Canvas.superclass.java_super_method(:initSpecialPaint, 0).bind(self).call()
        ::Org::Allbinary::Game::Layer::Hud::Event::GameNotificationEventHandler.getInstance().enabled = false
        self.setStartIntermissionPaintable(::Org::Allbinary::Graphics::Paint::NullInitUpdatePaintable.getInstance())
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
    end
    java_overload :updateTouch, 0
    

    # throws Exception
    def initConfigurable(abeClientInformation)
        java_monitor.synchronize do
        begin
            progressCanvas = ::Org::Allbinary::Graphics::Canvas::Transition::Progress::ProgressCanvasFactory.getInstance()
            if ::Org::Allbinary::Game::Configuration::Event::ChangedGameFeatureListener.getInstance().isChanged()
                GDGamePhase1Canvas.superclass.java_super_method(:initConfigurable, 1).bind(self).call(abeClientInformation)
                ::Org::Allbinary::Media::AllBinaryVibration.init()
                GDGamePhase1Canvas.superclass.java_super_method(:initConfigurablePortion, 1).bind(self).call(@portion)
                ::Org::Allbinary::Game::Configuration::Event::ChangedGameFeatureListener.getInstance().setChanged(false)
                if !(self.isRunning())
                    return
                end
            else
                progressCanvas.addNormalPortion(4, "Skipping Configurable")
            end
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, "initConfigurable", e)
        end
        end
    end
    java_overload :initConfigurable, 1, -&gt; { [::Org::Allbinary::Logic::System::Security::Licensing::AbeClientInformationInterface] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::System::Security::Licensing::AbeClientInformationInterface)) end
    

    # throws Exception
    def threadInit()
        begin
            portion = 60
            GDGamePhase1Canvas.superclass.java_super_method(:initApp, 1).bind(self).call(@abeClientInformation)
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                end
                if features.isFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)
                    list.add(::Org::Allbinary::Game::Tick::OptimizedTickableLayerProcessor.new())
                end
                @gameLayerManager.setLayerProcessorList(list)
                progressCanvas.addNormalPortion(@portion, "Initializing Game")
            end
            self.addPlayerGameInput(@gdGameInputProcessor.getPlayerGameInput())
            self.buildGame(false)
            ::Org::Allbinary::Canvas::FullScreenUtil.getInstance().initOnRun(self, self.getCustomCommandListener())
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, "_init", e)
        end
    end
    java_overload :threadInit, 0
    

    # throws Exception
    def buildGame(isProgress)
        @specialAnimation = GD0SpecialAnimation.getInstance(self, @gameLayerManager)
        self.setPlayingGameState()
        self.loadResources(@gameLayerManager.getGameInfo().getCurrentLevel())
        progressCanvas = ::Org::Allbinary::Graphics::Canvas::Transition::Progress::ProgressCanvasFactory.getInstance()
        portion = 30
        if isProgress &amp;&amp; self.isMainCanvas()
            progressCanvas.start()
            self.getCustomCommandListener().commandAction(::Org::Allbinary::Graphics::Displayable::Command::MyCommandsFactory.getInstance().SET_DISPLAYABLE, progressCanvas)
            portion = 4
        end
        ::Org::Allbinary::Media::Audio::PrimaryPlayerQueueFactory.getInstance().clear()
        ::Org::Allbinary::Media::Audio::SecondaryPlayerQueueFactory.getInstance().clear()
        if !(self.isRunning())
            return
        end
        progressCanvas.addNormalPortion(@portion, "Building Game Level")
        layerManager = self.getLayerManager()
        ::Org::Allbinary::Game::Level::GDGamePhase1LevelBuilder.new(layerManager).build()
        progressCanvas.addNormalPortion(@portion, "Set Background")
        if !(self.isRunning())
            return
        end
        progressCanvas.addNormalPortion(@portion, "Ending Custom Build")
        if @gameLayerManager.getGameInfo().getGameType() != ::Org::Allbinary::Game::GameTypeFactory.getInstance().BOT
        end
        GDGamePhase1Canvas.superclass.java_super_method(:buildGame, 1).bind(self).call(@portion)
        self.getStartIntermissionInterface().setEnabled(true)
        self.getEndLevelIntermissionInterface().setEnabled(false)
        self.setGameState(@gameStateFactory.PLAYING_GAME_STATE)
    end
    java_overload :buildGame, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0] == true || java_overload_args[0] == false) end
    

    # throws Exception
    def setGameState(gameState)
        GDGamePhase1Canvas.superclass.java_super_method(:setGameState, 1).bind(self).call(gameState)
        intermissionFactory = ::Org::Allbinary::Game::IntermissionFactory.getInstance()
        if self.getGameState() == @gameStateFactory.PLAYING_GAME_STATE
            self.setMainStateProcessor(self.getProcessGameProcessor())
        elsif self.getGameState() == intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE || self.getGameState() == intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || self.getGameState() == intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE
        else
            self.setMainStateProcessor(self.getProcessGameProcessor())
        end
    end
    java_overload :setGameState, 1, -&gt; { [::Org::Allbinary::Game::State::GameState] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::State::GameState)) end
    

    def draw(graphics)
        self.clear(graphics)
        @basicSetColorUtil.setBasicColorP(graphics, @gameLayerManager.getForegroundBasicColor())
        @tileLayerPaintable.paint(graphics)
        @gameLayerManager.paint(graphics, 0, 0)
        @nonBotPaintable.paint(graphics)
        @gameSpecificPaintable.paint(graphics)
        @touchPaintable.paint(graphics)
        @screenCapture.saveFrame()
        self.getTouchPaintableP().paint(graphics)
    end
    java_overload :draw, 1, -&gt; { [::Javax::Microedition::Lcdui::Graphics] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) end
    

    # throws Exception
    def processGame()
        if @playerTimeDelayHelper.isTimeTNT()
            if @features.isFeature(@soundGameFeature)
            end
        end
        GDGamePhase1Canvas.superclass.java_super_method(:processGame, 0).bind(self).call()
        @gamePerformanceInitUpdatePaintable.update()
    end
    java_overload :processGame, 0
    

    # throws Exception
    def processPlayingGame()
        @gdNodeStatsFactory.reset()
        @musicManager.process()
        @gdGameInputProcessor.process(@gameLayerManager, @specialAnimation)
        GDGamePhase1Canvas.superclass.java_super_method(:processPlayingGame, 0).bind(self).call()
        @specialAnimation.process()
        @gdNodeStatsFactory.log(@stringBuilder, self)
    end
    java_overload :processPlayingGame, 0
    

    def nextSong(nextSongSound, leftVolume, rightVolume)
        @musicManager.nextSong(nextSongSound, leftVolume, rightVolume)
    end
    java_overload :nextSong, 3, -&gt; { [::Org::Allbinary::Media::Audio::Sound, nil, nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Media::Audio::Sound)) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; java_overload_args[2].is_a?(::Integer) end
    

    # throws Exception
    def endGameThread()
        GDGamePhase1Canvas.superclass.java_super_method(:endGameThread, 0).bind(self).call()
        @musicManager.stop()
    end
    java_overload :endGameThread, 0
    

    def addCommands()
        gdGameCommandFactory = ::Org::Allbinary::Game::GDGameCommandFactory.getInstance()
        gameCommandsFactory = ::Org::Allbinary::Game::Commands::GameCommandsFactory.getInstance()
        myCommandsFactory = ::Org::Allbinary::Graphics::Displayable::Command::MyCommandsFactory.getInstance()
        if ::Org::Allbinary::Debug::DebugFactory.getInstance() != ::Org::Allbinary::Debug::NoDebug.getInstance()
            self.addCommand(gameCommandsFactory.START_TRACE)
        end
        self.addCommand(gameCommandsFactory.RESTART_COMMAND)
        self.addCommand(myCommandsFactory.PAUSE_COMMAND)
        self.addCommand(gameCommandsFactory.QUIT_COMMAND)
    end
    java_overload :addCommands, 0
    

    # throws Exception
    def handleRawKey(keyCode, deviceId, repeated)
    end
    java_overload :handleRawKey, 3, -&gt; { [nil, nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; (java_overload_args[2] == true || java_overload_args[2] == false) end
    

    def addKeyInputListener(playerGameInput)
        GDGamePhase1Canvas.superclass.java_super_method(:addKeyInputListener, 1).bind(self).call(playerGameInput)
        @downKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput)
        @upKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput)
    end
    java_overload :addKeyInputListener, 1, -&gt; { [::Org::Allbinary::Game::Input::PlayerGameInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Input::PlayerGameInput)) end
    

    def removeAllGameKeyInputListenersOnBuild()
    end
    java_overload :removeAllGameKeyInputListenersOnBuild, 0
    

    def removeKeyInputListener(playerGameInput)
        GDGamePhase1Canvas.superclass.java_super_method(:removeKeyInputListener, 1).bind(self).call(playerGameInput)
        @downKeyEventHandler.removeListener(playerGameInput)
        @upKeyEventHandler.removeListener(playerGameInput)
    end
    java_overload :removeKeyInputListener, 1, -&gt; { [::Org::Allbinary::Game::Input::PlayerGameInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Input::PlayerGameInput)) end
    

    def setRunning(running)
        GDGamePhase1Canvas.superclass.java_super_method(:setRunning, 1).bind(self).call(running)
        begin
            features = ::Org::Allbinary::Game::Configuration::Feature::Features.getInstance()
            if (features.isDefault(::Org::Allbinary::Graphics::Opengles::OpenGLFeatureFactory.getInstance().OPENGL) || ::Org::Allbinary::J2MEUtil.isHTML()) &amp;&amp; !(running)
                currentDisplayableFactory = ::Org::Allbinary::Graphics::Opengles::CurrentDisplayableFactory.getInstance()
                currentDisplayableFactory.clearRunnable()
                self.end_()
            end
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, SET_RUNNING, e)
        end
    end
    java_overload :setRunning, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0] == true || java_overload_args[0] == false) end
    

    def end2()
    end
    java_overload :end2, 0
    

    def end_()
        begin
            GDGamePhase1Canvas.superclass.java_super_method(:end_, 0).bind(self).call()
            @musicManager.stop()
            self.cleanupManager()
            @specialAnimation.reset()
            GDGameGlobals.getInstance().reset()
            @logUtil.putF(@commonStrings.END_, self, @commonStrings.END_)
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.END_, e)
        end
    end
    java_overload :end_, 0
end

module ::Javax; module Microedition; module Lcdui; autoload :CommandListener, "javax/microedition/lcdui/CommandListener" unless const_defined?(:CommandListener, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Font, "javax/microedition/lcdui/Font" unless const_defined?(:Font, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Init; autoload :GDGameStaticInitializerFactory, "org/allbinary/game/init/GDGameStaticInitializerFactory" unless const_defined?(:GDGameStaticInitializerFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Level; autoload :GDGamePhase1LevelBuilder, "org/allbinary/game/level/GDGamePhase1LevelBuilder" unless const_defined?(:GDGamePhase1LevelBuilder, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Accelerometer; autoload :AccelerometerSensorFactory, "org/allbinary/input/accelerometer/AccelerometerSensorFactory" unless const_defined?(:AccelerometerSensorFactory, false); end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>module ::Org; module Allbinary; module Input; module Gyro; autoload :AllBinaryOrientationSensor, "org/allbinary/input/gyro/AllBinaryOrientationSensor" unless const_defined?(:AllBinaryOrientationSensor, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Gyro; autoload :GyroSensorFactory, "org/allbinary/input/gyro/GyroSensorFactory" unless const_defined?(:GyroSensorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :GDGameSoundsFactory, "org/allbinary/media/audio/GDGameSoundsFactory" unless const_defined?(:GDGameSoundsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Ai; autoload :OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer, "org/allbinary/ai/OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer" unless const_defined?(:OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer, false); end; end; end
module ::Org; module Allbinary; module Animation; module Special; autoload :SpecialAnimation, "org/allbinary/animation/special/SpecialAnimation" unless const_defined?(:SpecialAnimation, false); end; end; end; end
module ::Org; module Allbinary; module Game; autoload :GameInfo, "org/allbinary/game/GameInfo" unless const_defined?(:GameInfo, false); end; end; end
module ::Org; module Allbinary; module Game; autoload :GameTypeFactory, "org/allbinary/game/GameTypeFactory" unless const_defined?(:GameTypeFactory, false); end; end; end
module ::Org; module Allbinary; module Game; autoload :IntermissionFactory, "org/allbinary/game/IntermissionFactory" unless const_defined?(:IntermissionFactory, false); end; end; end
module ::Org; module Allbinary; module Canvas; autoload :FullScreenUtil, "org/allbinary/canvas/FullScreenUtil" unless const_defined?(:FullScreenUtil, false); end; end; end
module ::Org; module Allbinary; module Debug; autoload :DebugFactory, "org/allbinary/debug/DebugFactory" unless const_defined?(:DebugFactory, false); end; end; end
module ::Org; module Allbinary; module Debug; autoload :NoDebug, "org/allbinary/debug/NoDebug" unless const_defined?(:NoDebug, false); end; end; end
module ::Org; module Allbinary; module Game; autoload :GDGameCommandFactory, "org/allbinary/game/GDGameCommandFactory" unless const_defined?(:GDGameCommandFactory, false); end; end; end
module ::Org; module Allbinary; module Game; module Collision; autoload :OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer, "org/allbinary/game/collision/OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer" unless const_defined?(:OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; autoload :GameSpeed, "org/allbinary/game/configuration/GameSpeed" unless const_defined?(:GameSpeed, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Event; autoload :ChangedGameFeatureListener, "org/allbinary/game/configuration/event/ChangedGameFeatureListener" unless const_defined?(:ChangedGameFeatureListener, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :Features, "org/allbinary/game/configuration/feature/Features" unless const_defined?(:Features, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :GameFeature, "org/allbinary/game/configuration/feature/GameFeature" unless const_defined?(:GameFeature, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :GameFeatureFactory, "org/allbinary/game/configuration/feature/GameFeatureFactory" unless const_defined?(:GameFeatureFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Displayable; module Canvas; autoload :AllBinaryGameCanvas, "org/allbinary/game/displayable/canvas/AllBinaryGameCanvas" unless const_defined?(:AllBinaryGameCanvas, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Commands; autoload :GameCommandsFactory, "org/allbinary/game/commands/GameCommandsFactory" unless const_defined?(:GameCommandsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Displayable; module Canvas; autoload :BaseMenuBehavior, "org/allbinary/game/displayable/canvas/BaseMenuBehavior" unless const_defined?(:BaseMenuBehavior, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Displayable; module Canvas; autoload :GamePerformanceInitUpdatePaintable, "org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable" unless const_defined?(:GamePerformanceInitUpdatePaintable, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Displayable; module Canvas; autoload :StartIntermissionPaintable, "org/allbinary/game/displayable/canvas/StartIntermissionPaintable" unless const_defined?(:StartIntermissionPaintable, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Identification; autoload :GroupFactory, "org/allbinary/game/identification/GroupFactory" unless const_defined?(:GroupFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :PlayerGameInput, "org/allbinary/game/input/PlayerGameInput" unless const_defined?(:PlayerGameInput, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; module Event; autoload :DownKeyEventHandler, "org/allbinary/game/input/event/DownKeyEventHandler" unless const_defined?(:DownKeyEventHandler, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Input; module Event; autoload :UpKeyEventHandler, "org/allbinary/game/input/event/UpKeyEventHandler" unless const_defined?(:UpKeyEventHandler, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :OptimizedGameInputLayerProcessorForCollidableLayer, "org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer" unless const_defined?(:OptimizedGameInputLayerProcessorForCollidableLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :PaintableLayerComposite, "org/allbinary/game/layer/PaintableLayerComposite" unless const_defined?(:PaintableLayerComposite, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :PlayerGameInputGameLayer, "org/allbinary/game/layer/PlayerGameInputGameLayer" unless const_defined?(:PlayerGameInputGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Identification; autoload :GroupLayerManagerListener, "org/allbinary/game/layer/identification/GroupLayerManagerListener" unless const_defined?(:GroupLayerManagerListener, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :BaseGDNodeStats, "org/allbinary/game/layout/BaseGDNodeStats" unless const_defined?(:BaseGDNodeStats, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNodeStatsFactory, "org/allbinary/game/layout/GDNodeStatsFactory" unless const_defined?(:GDNodeStatsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Map; autoload :GDGeographicMap, "org/allbinary/game/map/GDGeographicMap" unless const_defined?(:GDGeographicMap, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Gd; module Resource; autoload :GDResources, "org/allbinary/game/gd/resource/GDResources" unless const_defined?(:GDResources, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Gd; module Resource; autoload :GDLazyResources, "org/allbinary/game/gd/resource/GDLazyResources" unless const_defined?(:GDLazyResources, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :BasicHighScoresFactory, "org/allbinary/game/score/BasicHighScoresFactory" unless const_defined?(:BasicHighScoresFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :NoHighScoresFactory, "org/allbinary/game/score/NoHighScoresFactory" unless const_defined?(:NoHighScoresFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module State; autoload :GameState, "org/allbinary/game/state/GameState" unless const_defined?(:GameState, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Tick; autoload :OptimizedTickableLayerProcessor, "org/allbinary/game/tick/OptimizedTickableLayerProcessor" unless const_defined?(:OptimizedTickableLayerProcessor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Canvas; module Transition; module Progress; autoload :ProgressCanvas, "org/allbinary/graphics/canvas/transition/progress/ProgressCanvas" unless const_defined?(:ProgressCanvas, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Canvas; module Transition; module Progress; autoload :ProgressCanvasFactory, "org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" unless const_defined?(:ProgressCanvasFactory, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorFactory, "org/allbinary/graphics/color/BasicColorFactory" unless const_defined?(:BasicColorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :SmallBasicColorCacheFactory, "org/allbinary/graphics/color/SmallBasicColorCacheFactory" unless const_defined?(:SmallBasicColorCacheFactory, false); end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorUtil, "org/allbinary/graphics/color/BasicColorUtil" unless const_defined?(:BasicColorUtil, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; module Command; autoload :MyCommandsFactory, "org/allbinary/graphics/displayable/command/MyCommandsFactory" unless const_defined?(:MyCommandsFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; module Music; autoload :MusicManagerFactory, "org/allbinary/media/audio/music/MusicManagerFactory" unless const_defined?(:MusicManagerFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Hud; module Event; autoload :GameNotificationEventHandler, "org/allbinary/game/layer/hud/event/GameNotificationEventHandler" unless const_defined?(:GameNotificationEventHandler, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Opengles; autoload :CurrentDisplayableFactory, "org/allbinary/graphics/opengles/CurrentDisplayableFactory" unless const_defined?(:CurrentDisplayableFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Opengles; autoload :OpenGLFeatureFactory, "org/allbinary/graphics/opengles/OpenGLFeatureFactory" unless const_defined?(:OpenGLFeatureFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Paint; autoload :NullPaintable, "org/allbinary/graphics/paint/NullPaintable" unless const_defined?(:NullPaintable, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Paint; autoload :InitUpdatePaintable, "org/allbinary/graphics/paint/InitUpdatePaintable" unless const_defined?(:InitUpdatePaintable, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Paint; autoload :NullInitUpdatePaintable, "org/allbinary/graphics/paint/NullInitUpdatePaintable" unless const_defined?(:NullInitUpdatePaintable, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Paint; autoload :Paintable, "org/allbinary/graphics/paint/Paintable" unless const_defined?(:Paintable, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Paint; autoload :PaintableInterface, "org/allbinary/graphics/paint/PaintableInterface" unless const_defined?(:PaintableInterface, false); end; end; end; end
module ::Org; module Allbinary; module Image; autoload :ImageCache, "org/allbinary/image/ImageCache" unless const_defined?(:ImageCache, false); end; end; end
module ::Org; module Allbinary; module Image; autoload :ImageCacheFactory, "org/allbinary/image/ImageCacheFactory" unless const_defined?(:ImageCacheFactory, false); end; end; end
module ::Org; module Allbinary; module Layer; module Event; autoload :LayerManagerEventHandler, "org/allbinary/layer/event/LayerManagerEventHandler" unless const_defined?(:LayerManagerEventHandler, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :SmallIntegerSingletonFactory, "org/allbinary/logic/math/SmallIntegerSingletonFactory" unless const_defined?(:SmallIntegerSingletonFactory, false); end; end; end; end
module ::Org; module Allbinary; module Media; autoload :AllBinaryVibration, "org/allbinary/media/AllBinaryVibration" unless const_defined?(:AllBinaryVibration, false); end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :AllBinaryMediaManager, "org/allbinary/media/audio/AllBinaryMediaManager" unless const_defined?(:AllBinaryMediaManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Displayable; module Canvas; autoload :GameProcessor, "org/allbinary/game/displayable/canvas/GameProcessor" unless const_defined?(:GameProcessor, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Displayable; module Canvas; autoload :InitGameProcessor, "org/allbinary/game/displayable/canvas/InitGameProcessor" unless const_defined?(:InitGameProcessor, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD0LayoutUtil, "org/allbinary/game/canvas/GD0LayoutUtil" unless const_defined?(:GD0LayoutUtil, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :GD0GameMusicFactory, "org/allbinary/media/audio/GD0GameMusicFactory" unless const_defined?(:GD0GameMusicFactory, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :PlayerQueue, "org/allbinary/media/audio/PlayerQueue" unless const_defined?(:PlayerQueue, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :PrimaryPlayerQueueFactory, "org/allbinary/media/audio/PrimaryPlayerQueueFactory" unless const_defined?(:PrimaryPlayerQueueFactory, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :SecondaryPlayerQueueFactory, "org/allbinary/media/audio/SecondaryPlayerQueueFactory" unless const_defined?(:SecondaryPlayerQueueFactory, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :Sound, "org/allbinary/media/audio/Sound" unless const_defined?(:Sound, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; module Music; autoload :MusicManager, "org/allbinary/media/audio/music/MusicManager" unless const_defined?(:MusicManager, false); end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :BasicGeographicMap, "org/allbinary/media/graphics/geography/map/BasicGeographicMap" unless const_defined?(:BasicGeographicMap, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :BasicGeographicMapUtil, "org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil" unless const_defined?(:BasicGeographicMapUtil, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :GeographicMapCompositeInterface, "org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface" unless const_defined?(:GeographicMapCompositeInterface, false); end; end; end; end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :TimeDelayHelper, "org/allbinary/time/TimeDelayHelper" unless const_defined?(:TimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing; autoload :AbeClientInformationInterface, "org/allbinary/logic/system/security/licensing/AbeClientInformationInterface" unless const_defined?(:AbeClientInformationInterface, false); end; end; end; end; end; end
autoload :GD0SpecialAnimation, "org/allbinary/game/canvas/GD0SpecialAnimation" unless const_defined?(:GD0SpecialAnimation, false)
autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false)
autoload :GDGameInputProcessor, "org/allbinary/game/canvas/GDGameInputProcessor" unless const_defined?(:GDGameInputProcessor, false)

end; end; end; end

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>#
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
require "org/allbinary/game/combat/canvas/CombatGameCanvas"

module ::Org; module Allbinary; module Game; module Canvas

class GDGameTitleCanvas &lt; ::Org::Allbinary::Game::Combat::Canvas::CombatGameCanvas
    attr_accessor :basicColorUtil, :smallBasicColorCacheFactory, :imageCache, :GD_LAYOUT_COLOR, :WAIT, :portion, :gdResources, :gdNodeStatsFactory, :stringBuilder, :specialAnimation, :tileLayerPaintable, :gdGameInputProcessor, :downKeyEventHandler, :upKeyEventHandler, :smallIntegerSingletonFactory, :musicManager, :abeClientInformation, :initGameProcessor, :gamePerformanceInitUpdatePaintable, :gyroOrientationSensor, :accelerometerOrientationSensor, :playerTimeDelayHelper, :primaryPlayerQueue_pGDGameTitleCanvas, :secondaryPlayerQueue_pGDGameTitleCanvas, :features, :soundGameFeature

    def jfields_org_allbinary_game_canvas_GDGameTitleCanvas
        @basicColorUtil = ::Org::Allbinary::Graphics::Color::BasicColorUtil.getInstance()
        @smallBasicColorCacheFactory = ::Org::Allbinary::Graphics::Color::SmallBasicColorCacheFactory.getInstance()
        @imageCache = ::Org::Allbinary::Image::ImageCacheFactory.getInstance()
        @GD_LAYOUT_COLOR = "GDLayout2Color"
        @WAIT = ::Org::Allbinary::Game::Configuration::GameSpeed.getInstance().getDelay()
        @portion = 4
        @gdResources = ::Org::Allbinary::Game::Gd::Resource::GDResources.getInstance()
        @gdNodeStatsFactory = ::Org::Allbinary::Game::Layout::GDNodeStatsFactory.getInstance()
        @stringBuilder = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        @specialAnimation = ::Org::Allbinary::Animation::Special::SpecialAnimation.getInstance()
        @tileLayerPaintable = ::Org::Allbinary::Graphics::Paint::NullPaintable.getInstance()
        @gdGameInputProcessor = GDGameInputProcessor.new()
        @downKeyEventHandler = ::Org::Allbinary::Game::Input::Event::DownKeyEventHandler.getInstance()
        @upKeyEventHandler = ::Org::Allbinary::Game::Input::Event::UpKeyEventHandler.getInstance()
        @smallIntegerSingletonFactory = ::Org::Allbinary::Logic::MathPackage::SmallIntegerSingletonFactory.getInstance()
        @musicManager = nil unless instance_variable_defined?(:@musicManager)
        @abeClientInformation = nil unless instance_variable_defined?(:@abeClientInformation)
        @initGameProcessor = ::Org::Allbinary::Game::Displayable::Canvas::InitGameProcessor.new(self)
        @gamePerformanceInitUpdatePaintable = ::Org::Allbinary::Game::Displayable::Canvas::GamePerformanceInitUpdatePaintable.new()
        @gyroOrientationSensor = ::Org::Allbinary::Input::Gyro::GyroSensorFactory.getInstance()
        @accelerometerOrientationSensor = ::Org::Allbinary::Input::Accelerometer::AccelerometerSensorFactory.getInstance()
        @playerTimeDelayHelper = ::Org::Allbinary::TimePackage::TimeDelayHelper.new(2000)
        @primaryPlayerQueue_pGDGameTitleCanvas = ::Org::Allbinary::Media::Audio::PrimaryPlayerQueueFactory.getInstance()
        @secondaryPlayerQueue_pGDGameTitleCanvas = ::Org::Allbinary::Media::Audio::SecondaryPlayerQueueFactory.getInstance()
        @features = ::Org::Allbinary::Game::Configuration::Feature::Features.getInstance()
        @soundGameFeature = ::Org::Allbinary::Game::Configuration::Feature::GameFeatureFactory.getInstance().SOUND
    end
    

    def initialize(abeClientInformation, commandListener, allBinaryGameLayerManager)
        super(commandListener, allBinaryGameLayerManager, ::Org::Allbinary::Game::Score::NoHighScoresFactory.getInstance(), ::Org::Allbinary::Game::Init::GDGameStaticInitializerFactory.new(), false)
        jfields_org_allbinary_game_canvas_GDGameTitleCanvas
        @imageCache.initProgress()
        resourceStringArray = @gdResources.resourceStringArray
        @gdResources.currentLayoutRequiredTotal = resourceStringArray.length
        @abeClientInformation = abeClientInformation
        @musicManager = ::Org::Allbinary::Media::Audio::Music::MusicManagerFactory.createMusicManager(::Org::Allbinary::Media::Audio::GD1GameMusicFactory.getInstance().soundList)
        self.cleanupGame()
        ::Org::Allbinary::Layer::Event::LayerManagerEventHandler.getInstance().addListener(::Org::Allbinary::Game::Layer::Identification::GroupLayerManagerListener.getInstance())
        backgroundBasicColor = @smallBasicColorCacheFactory.getAndOrCreate(@basicColorUtil.getARGB(255, 209, 209, 209))
        foregroundBasicColor = @smallBasicColorCacheFactory.getAndOrCreate(@basicColorUtil.getARGB(255, 255 - backgroundBasicColor.red, 255 - backgroundBasicColor.green, 255 - backgroundBasicColor.blue))
        @gameLayerManager.setBackgroundBasicColor(backgroundBasicColor)
        @gameLayerManager.setForegroundBasicColor(foregroundBasicColor)
    end
    

    def getInGameMenuBehavior()
        return ::Org::Allbinary::Game::Displayable::Canvas::BaseMenuBehavior.getInstance()
    end
    java_overload :getInGameMenuBehavior, 0
    

    def setProcessGameProcessorInit()
        if ::Org::Allbinary::Graphics::Canvas::Transition::Progress::ProgressCanvasFactory.getInstance().isInGame()
            self.setProcessGameProcessor(::Org::Allbinary::Game::Displayable::Canvas::GameProcessor.new(self))
            if self.getMainStateProcessor() == @initGameProcessor
                if self.getGameState() == @gameStateFactory.PLAYING_GAME_STATE
                    self.setMainStateProcessor(self.getProcessGameProcessor())
                end
            end
        else
            self.setProcessGameProcessor(@initGameProcessor)
        end
    end
    java_overload :setProcessGameProcessorInit, 0
    

    def setPlayingGameState()
        self.setWait(@WAIT)
        self.setGameSpecificPaintableP(Class.new(::Org::Allbinary::Graphics::Paint::Paintable.is_a?(Class) ? ::Org::Allbinary::Graphics::Paint::Paintable : Object) do
            include(::Org::Allbinary::Graphics::Paint::Paintable) unless ::Org::Allbinary::Graphics::Paint::Paintable.is_a?(Class)
            define_method(:initialize) do |*java_arguments|
                super(*java_arguments)
                @specialAnimation = GD1SpecialAnimation.getInstance()
            end
            

            define_method(:paint) do |graphics|
                @specialAnimation.paintXY(graphics, 0, 0)
            end
            java_overload :paint, 1
            

            define_method(:paintThreed) do |graphics|
                @specialAnimation.paintThreedXYZ(graphics, 0, 0, 0)
            end
            java_overload :paintThreed, 1
        end.new())
    end
    java_overload :setPlayingGameState, 0
    

    def open()
        GDGameTitleCanvas.superclass.java_super_method(:open, 0).bind(self).call()
        @specialAnimation.open()
    end
    java_overload :open, 0
    

    def close()
        GDGameTitleCanvas.superclass.java_super_method(:close, 0).bind(self).call()
        @specialAnimation.close()
    end
    java_overload :close, 0
    

    def initSpecialPaint()
        GDGameTitleCanvas.superclass.java_super_method(:initSpecialPaint, 0).bind(self).call()
        ::Org::Allbinary::Game::Layer::Hud::Event::GameNotificationEventHandler.getInstance().enabled = false
        self.setStartIntermissionPaintable(::Org::Allbinary::Graphics::Paint::NullInitUpdatePaintable.getInstance())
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
    end
    java_overload :updateTouch, 0
    

    # throws Exception
    def initConfigurable(abeClientInformation)
        java_monitor.synchronize do
        begin
            progressCanvas = ::Org::Allbinary::Graphics::Canvas::Transition::Progress::ProgressCanvasFactory.getInstance()
            if ::Org::Allbinary::Game::Configuration::Event::ChangedGameFeatureListener.getInstance().isChanged()
                GDGameTitleCanvas.superclass.java_super_method(:initConfigurable, 1).bind(self).call(abeClientInformation)
                ::Org::Allbinary::Media::AllBinaryVibration.init()
                GDGameTitleCanvas.superclass.java_super_method(:initConfigurablePortion, 1).bind(self).call(@portion)
                ::Org::Allbinary::Game::Configuration::Event::ChangedGameFeatureListener.getInstance().setChanged(false)
                if !(self.isRunning())
                    return
                end
            else
                progressCanvas.addNormalPortion(4, "Skipping Configurable")
            end
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, "initConfigurable", e)
        end
        end
    end
    java_overload :initConfigurable, 1, -&gt; { [::Org::Allbinary::Logic::System::Security::Licensing::AbeClientInformationInterface] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::System::Security::Licensing::AbeClientInformationInterface)) end
    

    # throws Exception
    def threadInit()
        begin
            portion = 60
            GDGameTitleCanvas.superclass.java_super_method(:initApp, 1).bind(self).call(@abeClientInformation)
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                end
                if features.isFeature(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR)
                    list.add(::Org::Allbinary::Game::Input::OptimizedGameInputLayerProcessorForCollidableLayer.new())
                end
                if features.isFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)
                    list.add(::Org::Allbinary::Game::Tick::OptimizedTickableLayerProcessor.new())
                end
                @gameLayerManager.setLayerProcessorList(list)
                progressCanvas.addNormalPortion(@portion, "Initializing Game")
            end
            self.addPlayerGameInput(@gdGameInputProcessor.getPlayerGameInput())
            self.buildGame(false)
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, "_init", e)
        end
    end
    java_overload :threadInit, 0
    

    # throws Exception
    def buildGame(isProgress)
        @specialAnimation = GD1SpecialAnimation.getInstance(self, @gameLayerManager)
        self.setPlayingGameState()
        self.loadResources(@gameLayerManager.getGameInfo().getCurrentLevel())
        progressCanvas = ::Org::Allbinary::Graphics::Canvas::Transition::Progress::ProgressCanvasFactory.getInstance()
        portion = 30
        if isProgress &amp;&amp; self.isMainCanvas()
            progressCanvas.start()
            self.getCustomCommandListener().commandAction(::Org::Allbinary::Graphics::Displayable::Command::MyCommandsFactory.getInstance().SET_DISPLAYABLE, progressCanvas)
            portion = 4
        end
        ::Org::Allbinary::Media::Audio::PrimaryPlayerQueueFactory.getInstance().clear()
        ::Org::Allbinary::Media::Audio::SecondaryPlayerQueueFactory.getInstance().clear()
        if !(self.isRunning())
            return
        end
        progressCanvas.addNormalPortion(@portion, "Building Game Level")
        layerManager = self.getLayerManager()
        ::Org::Allbinary::Game::Level::GDGameTitleLevelBuilder.new(layerManager).build()
        progressCanvas.addNormalPortion(@portion, "Set Background")
        if !(self.isRunning())
            return
        end
        progressCanvas.addNormalPortion(@portion, "Ending Custom Build")
        if @gameLayerManager.getGameInfo().getGameType() != ::Org::Allbinary::Game::GameTypeFactory.getInstance().BOT
        end
        GDGameTitleCanvas.superclass.java_super_method(:buildGame, 1).bind(self).call(@portion)
        self.getStartIntermissionInterface().setEnabled(true)
        self.getEndLevelIntermissionInterface().setEnabled(false)
        self.setGameState(@gameStateFactory.PLAYING_GAME_STATE)
    end
    java_overload :buildGame, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0] == true || java_overload_args[0] == false) end
    

    # throws Exception
    def setGameState(gameState)
        GDGameTitleCanvas.superclass.java_super_method(:setGameState, 1).bind(self).call(gameState)
        intermissionFactory = ::Org::Allbinary::Game::IntermissionFactory.getInstance()
        if self.getGameState() == @gameStateFactory.PLAYING_GAME_STATE
            self.setMainStateProcessor(self.getProcessGameProcessor())
        elsif self.getGameState() == intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE || self.getGameState() == intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || self.getGameState() == intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE
        else
            self.setMainStateProcessor(self.getProcessGameProcessor())
        end
    end
    java_overload :setGameState, 1, -&gt; { [::Org::Allbinary::Game::State::GameState] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::State::GameState)) end
    

    def draw(graphics)
        self.clear(graphics)
        @basicSetColorUtil.setBasicColorP(graphics, @gameLayerManager.getForegroundBasicColor())
        @tileLayerPaintable.paint(graphics)
        @gameLayerManager.paint(graphics, 0, 0)
        @nonBotPaintable.paint(graphics)
        @gameSpecificPaintable.paint(graphics)
        @touchPaintable.paint(graphics)
        @screenCapture.saveFrame()
        self.getTouchPaintableP().paint(graphics)
    end
    java_overload :draw, 1, -&gt; { [::Javax::Microedition::Lcdui::Graphics] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) end
    

    # throws Exception
    def processGame()
        if @playerTimeDelayHelper.isTimeTNT()
            if @features.isFeature(@soundGameFeature)
            end
        end
        GDGameTitleCanvas.superclass.java_super_method(:processGame, 0).bind(self).call()
        @gamePerformanceInitUpdatePaintable.update()
    end
    java_overload :processGame, 0
    

    # throws Exception
    def processPlayingGame()
        @gdNodeStatsFactory.reset()
        @musicManager.process()
        @gdGameInputProcessor.process(@gameLayerManager, @specialAnimation)
        GDGameTitleCanvas.superclass.java_super_method(:processPlayingGame, 0).bind(self).call()
        @specialAnimation.process()
        @gdNodeStatsFactory.log(@stringBuilder, self)
    end
    java_overload :processPlayingGame, 0
    

    def nextSong(nextSongSound, leftVolume, rightVolume)
        @musicManager.nextSong(nextSongSound, leftVolume, rightVolume)
    end
    java_overload :nextSong, 3, -&gt; { [::Org::Allbinary::Media::Audio::Sound, nil, nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Media::Audio::Sound)) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; java_overload_args[2].is_a?(::Integer) end
    

    # throws Exception
    def endGameThread()
        GDGameTitleCanvas.superclass.java_super_method(:endGameThread, 0).bind(self).call()
        @musicManager.stop()
    end
    java_overload :endGameThread, 0
    

    def addCommands()
        gdGameCommandFactory = ::Org::Allbinary::Game::GDGameCommandFactory.getInstance()
        gameCommandsFactory = ::Org::Allbinary::Game::Commands::GameCommandsFactory.getInstance()
        myCommandsFactory = ::Org::Allbinary::Graphics::Displayable::Command::MyCommandsFactory.getInstance()
        if ::Org::Allbinary::Debug::DebugFactory.getInstance() != ::Org::Allbinary::Debug::NoDebug.getInstance()
            self.addCommand(gameCommandsFactory.START_TRACE)
        end
        self.addCommand(gameCommandsFactory.RESTART_COMMAND)
        self.addCommand(myCommandsFactory.PAUSE_COMMAND)
        self.addCommand(gameCommandsFactory.QUIT_COMMAND)
    end
    java_overload :addCommands, 0
    

    # throws Exception
    def handleRawKey(keyCode, deviceId, repeated)
    end
    java_overload :handleRawKey, 3, -&gt; { [nil, nil, nil] } do |java_overload_args| true &amp;&amp; java_overload_args[0].is_a?(::Integer) &amp;&amp; java_overload_args[1].is_a?(::Integer) &amp;&amp; (java_overload_args[2] == true || java_overload_args[2] == false) end
    

    def addKeyInputListener(playerGameInput)
        GDGameTitleCanvas.superclass.java_super_method(:addKeyInputListener, 1).bind(self).call(playerGameInput)
        @downKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput)
        @upKeyEventHandler.getInstanceForPlayer(playerGameInput.getPlayerInputId()).addListenerSingleThreaded(playerGameInput)
    end
    java_overload :addKeyInputListener, 1, -&gt; { [::Org::Allbinary::Game::Input::PlayerGameInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Input::PlayerGameInput)) end
    

    def removeKeyInputListener(playerGameInput)
        GDGameTitleCanvas.superclass.java_super_method(:removeKeyInputListener, 1).bind(self).call(playerGameInput)
        @downKeyEventHandler.removeListener(playerGameInput)
        @upKeyEventHandler.removeListener(playerGameInput)
    end
    java_overload :removeKeyInputListener, 1, -&gt; { [::Org::Allbinary::Game::Input::PlayerGameInput] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Input::PlayerGameInput)) end
    

    def setRunning(running)
        GDGameTitleCanvas.superclass.java_super_method(:setRunning, 1).bind(self).call(running)
        begin
            features = ::Org::Allbinary::Game::Configuration::Feature::Features.getInstance()
            if (features.isDefault(::Org::Allbinary::Graphics::Opengles::OpenGLFeatureFactory.getInstance().OPENGL) || ::Org::Allbinary::J2MEUtil.isHTML()) &amp;&amp; !(running)
                currentDisplayableFactory = ::Org::Allbinary::Graphics::Opengles::CurrentDisplayableFactory.getInstance()
                currentDisplayableFactory.clearRunnable()
                self.end_()
            end
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, SET_RUNNING, e)
        end
    end
    java_overload :setRunning, 1, -&gt; { [nil] } do |java_overload_args| true &amp;&amp; (java_overload_args[0] == true || java_overload_args[0] == false) end
    

    def end2()
    end
    java_overload :end2, 0
    

    def end_()
        begin
            GDGameTitleCanvas.superclass.java_super_method(:end_, 0).bind(self).call()
            @musicManager.stop()
            self.cleanupManager()
            @specialAnimation.reset()
            GDGameGlobals.getInstance().reset()
            @logUtil.putF(@commonStrings.END_, self, @commonStrings.END_)
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.END_, e)
        end
    end
    java_overload :end_, 0
end

module ::Javax; module Microedition; module Lcdui; autoload :CommandListener, "javax/microedition/lcdui/CommandListener" unless const_defined?(:CommandListener, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Font, "javax/microedition/lcdui/Font" unless const_defined?(:Font, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Game; module Init; autoload :GDGameStaticInitializerFactory, "org/allbinary/game/init/GDGameStaticInitializerFactory" unless const_defined?(:GDGameStaticInitializerFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Level; autoload :GDGameTitleLevelBuilder, "org/allbinary/game/level/GDGameTitleLevelBuilder" unless const_defined?(:GDGameTitleLevelBuilder, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Accelerometer; autoload :AccelerometerSensorFactory, "org/allbinary/input/accelerometer/AccelerometerSensorFactory" unless const_defined?(:AccelerometerSensorFactory, false); end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>module ::Org; module Allbinary; module Input; module Gyro; autoload :AllBinaryOrientationSensor, "org/allbinary/input/gyro/AllBinaryOrientationSensor" unless const_defined?(:AllBinaryOrientationSensor, false); end; end; end; end
module ::Org; module Allbinary; module Input; module Gyro; autoload :GyroSensorFactory, "org/allbinary/input/gyro/GyroSensorFactory" unless const_defined?(:GyroSensorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :GDGameSoundsFactory, "org/allbinary/media/audio/GDGameSoundsFactory" unless const_defined?(:GDGameSoundsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Ai; autoload :OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer, "org/allbinary/ai/OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer" unless const_defined?(:OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer, false); end; end; end
module ::Org; module Allbinary; module Animation; module Special; autoload :SpecialAnimation, "org/allbinary/animation/special/SpecialAnimation" unless const_defined?(:SpecialAnimation, false); end; end; end; end
module ::Org; module Allbinary; module Game; autoload :GameInfo, "org/allbinary/game/GameInfo" unless const_defined?(:GameInfo, false); end; end; end
module ::Org; module Allbinary; module Game; autoload :GameTypeFactory, "org/allbinary/game/GameTypeFactory" unless const_defined?(:GameTypeFactory, false); end; end; end
module ::Org; module Allbinary; module Game; autoload :IntermissionFactory, "org/allbinary/game/IntermissionFactory" unless const_defined?(:IntermissionFactory, false); end; end; end
module ::Org; module Allbinary; module Canvas; autoload :FullScreenUtil, "org/allbinary/canvas/FullScreenUtil" unless const_defined?(:FullScreenUtil, false); end; end; end
module ::Org; module Allbinary; module Debug; autoload :DebugFactory, "org/allbinary/debug/DebugFactory" unless const_defined?(:DebugFactory, false); end; end; end
module ::Org; module Allbinary; module Debug; autoload :NoDebug, "org/allbinary/debug/NoDebug" unless const_defined?(:NoDebug, false); end; end; end
module ::Org; module Allbinary; module Game; autoload :GDGameCommandFactory, "org/allbinary/game/GDGameCommandFactory" unless const_defined?(:GDGameCommandFactory, false); end; end; end
module ::Org; module Allbinary; module Game; module Collision; autoload :OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer, "org/allbinary/game/collision/OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer" unless const_defined?(:OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; autoload :GameSpeed, "org/allbinary/game/configuration/GameSpeed" unless const_defined?(:GameSpeed, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Event; autoload :ChangedGameFeatureListener, "org/allbinary/game/configuration/event/ChangedGameFeatureListener" unless const_defined?(:ChangedGameFeatureListener, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :Features, "org/allbinary/game/configuration/feature/Features" unless const_defined?(:Features, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :GameFeature, "org/allbinary/game/configuration/feature/GameFeature" unless const_defined?(:GameFeature, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :GameFeatureFactory, "org/allbinary/game/configuration/feature/GameFeatureFactory" unless const_defined?(:GameFeatureFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Displayable; module Canvas; autoload :AllBinaryGameCanvas, "org/allbinary/game/displayable/canvas/AllBinaryGameCanvas" unless const_defined?(:AllBinaryGameCanvas, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Commands; autoload :GameCommandsFactory, "org/allbinary/game/commands/GameCommandsFactory" unless const_defined?(:GameCommandsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Displayable; module Canvas; autoload :BaseMenuBehavior, "org/allbinary/game/displayable/canvas/BaseMenuBehavior" unless const_defined?(:BaseMenuBehavior, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Displayable; module Canvas; autoload :GamePerformanceInitUpdatePaintable, "org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable" unless const_defined?(:GamePerformanceInitUpdatePaintable, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Displayable; module Canvas; autoload :StartIntermissionPaintable, "org/allbinary/game/displayable/canvas/StartIntermissionPaintable" unless const_defined?(:StartIntermissionPaintable, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Identification; autoload :GroupFactory, "org/allbinary/game/identification/GroupFactory" unless const_defined?(:GroupFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :PlayerGameInput, "org/allbinary/game/input/PlayerGameInput" unless const_defined?(:PlayerGameInput, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; module Event; autoload :DownKeyEventHandler, "org/allbinary/game/input/event/DownKeyEventHandler" unless const_defined?(:DownKeyEventHandler, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Input; module Event; autoload :UpKeyEventHandler, "org/allbinary/game/input/event/UpKeyEventHandler" unless const_defined?(:UpKeyEventHandler, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :OptimizedGameInputLayerProcessorForCollidableLayer, "org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer" unless const_defined?(:OptimizedGameInputLayerProcessorForCollidableLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :PaintableLayerComposite, "org/allbinary/game/layer/PaintableLayerComposite" unless const_defined?(:PaintableLayerComposite, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :PlayerGameInputGameLayer, "org/allbinary/game/layer/PlayerGameInputGameLayer" unless const_defined?(:PlayerGameInputGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Identification; autoload :GroupLayerManagerListener, "org/allbinary/game/layer/identification/GroupLayerManagerListener" unless const_defined?(:GroupLayerManagerListener, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :BaseGDNodeStats, "org/allbinary/game/layout/BaseGDNodeStats" unless const_defined?(:BaseGDNodeStats, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDNodeStatsFactory, "org/allbinary/game/layout/GDNodeStatsFactory" unless const_defined?(:GDNodeStatsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Map; autoload :GDGeographicMap, "org/allbinary/game/map/GDGeographicMap" unless const_defined?(:GDGeographicMap, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Gd; module Resource; autoload :GDResources, "org/allbinary/game/gd/resource/GDResources" unless const_defined?(:GDResources, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Gd; module Resource; autoload :GDLazyResources, "org/allbinary/game/gd/resource/GDLazyResources" unless const_defined?(:GDLazyResources, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :BasicHighScoresFactory, "org/allbinary/game/score/BasicHighScoresFactory" unless const_defined?(:BasicHighScoresFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :NoHighScoresFactory, "org/allbinary/game/score/NoHighScoresFactory" unless const_defined?(:NoHighScoresFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module State; autoload :GameState, "org/allbinary/game/state/GameState" unless const_defined?(:GameState, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Tick; autoload :OptimizedTickableLayerProcessor, "org/allbinary/game/tick/OptimizedTickableLayerProcessor" unless const_defined?(:OptimizedTickableLayerProcessor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Canvas; module Transition; module Progress; autoload :ProgressCanvas, "org/allbinary/graphics/canvas/transition/progress/ProgressCanvas" unless const_defined?(:ProgressCanvas, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Canvas; module Transition; module Progress; autoload :ProgressCanvasFactory, "org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" unless const_defined?(:ProgressCanvasFactory, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorFactory, "org/allbinary/graphics/color/BasicColorFactory" unless const_defined?(:BasicColorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :SmallBasicColorCacheFactory, "org/allbinary/graphics/color/SmallBasicColorCacheFactory" unless const_defined?(:SmallBasicColorCacheFactory, false); end; end; end; end
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorUtil, "org/allbinary/graphics/color/BasicColorUtil" unless const_defined?(:BasicColorUtil, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; module Command; autoload :MyCommandsFactory, "org/allbinary/graphics/displayable/command/MyCommandsFactory" unless const_defined?(:MyCommandsFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; module Music; autoload :MusicManagerFactory, "org/allbinary/media/audio/music/MusicManagerFactory" unless const_defined?(:MusicManagerFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Hud; module Event; autoload :GameNotificationEventHandler, "org/allbinary/game/layer/hud/event/GameNotificationEventHandler" unless const_defined?(:GameNotificationEventHandler, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Opengles; autoload :CurrentDisplayableFactory, "org/allbinary/graphics/opengles/CurrentDisplayableFactory" unless const_defined?(:CurrentDisplayableFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Opengles; autoload :OpenGLFeatureFactory, "org/allbinary/graphics/opengles/OpenGLFeatureFactory" unless const_defined?(:OpenGLFeatureFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Paint; autoload :NullPaintable, "org/allbinary/graphics/paint/NullPaintable" unless const_defined?(:NullPaintable, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Paint; autoload :InitUpdatePaintable, "org/allbinary/graphics/paint/InitUpdatePaintable" unless const_defined?(:InitUpdatePaintable, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Paint; autoload :NullInitUpdatePaintable, "org/allbinary/graphics/paint/NullInitUpdatePaintable" unless const_defined?(:NullInitUpdatePaintable, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Paint; autoload :Paintable, "org/allbinary/graphics/paint/Paintable" unless const_defined?(:Paintable, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Paint; autoload :PaintableInterface, "org/allbinary/graphics/paint/PaintableInterface" unless const_defined?(:PaintableInterface, false); end; end; end; end
module ::Org; module Allbinary; module Image; autoload :ImageCache, "org/allbinary/image/ImageCache" unless const_defined?(:ImageCache, false); end; end; end
module ::Org; module Allbinary; module Image; autoload :ImageCacheFactory, "org/allbinary/image/ImageCacheFactory" unless const_defined?(:ImageCacheFactory, false); end; end; end
module ::Org; module Allbinary; module Layer; module Event; autoload :LayerManagerEventHandler, "org/allbinary/layer/event/LayerManagerEventHandler" unless const_defined?(:LayerManagerEventHandler, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :SmallIntegerSingletonFactory, "org/allbinary/logic/math/SmallIntegerSingletonFactory" unless const_defined?(:SmallIntegerSingletonFactory, false); end; end; end; end
module ::Org; module Allbinary; module Media; autoload :AllBinaryVibration, "org/allbinary/media/AllBinaryVibration" unless const_defined?(:AllBinaryVibration, false); end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :AllBinaryMediaManager, "org/allbinary/media/audio/AllBinaryMediaManager" unless const_defined?(:AllBinaryMediaManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Displayable; module Canvas; autoload :GameProcessor, "org/allbinary/game/displayable/canvas/GameProcessor" unless const_defined?(:GameProcessor, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Displayable; module Canvas; autoload :InitGameProcessor, "org/allbinary/game/displayable/canvas/InitGameProcessor" unless const_defined?(:InitGameProcessor, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GD1LayoutUtil, "org/allbinary/game/canvas/GD1LayoutUtil" unless const_defined?(:GD1LayoutUtil, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :GD1GameMusicFactory, "org/allbinary/media/audio/GD1GameMusicFactory" unless const_defined?(:GD1GameMusicFactory, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :PlayerQueue, "org/allbinary/media/audio/PlayerQueue" unless const_defined?(:PlayerQueue, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :PrimaryPlayerQueueFactory, "org/allbinary/media/audio/PrimaryPlayerQueueFactory" unless const_defined?(:PrimaryPlayerQueueFactory, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :SecondaryPlayerQueueFactory, "org/allbinary/media/audio/SecondaryPlayerQueueFactory" unless const_defined?(:SecondaryPlayerQueueFactory, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :Sound, "org/allbinary/media/audio/Sound" unless const_defined?(:Sound, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; module Music; autoload :MusicManager, "org/allbinary/media/audio/music/MusicManager" unless const_defined?(:MusicManager, false); end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :BasicGeographicMap, "org/allbinary/media/graphics/geography/map/BasicGeographicMap" unless const_defined?(:BasicGeographicMap, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :BasicGeographicMapUtil, "org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil" unless const_defined?(:BasicGeographicMapUtil, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :GeographicMapCompositeInterface, "org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface" unless const_defined?(:GeographicMapCompositeInterface, false); end; end; end; end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :TimeDelayHelper, "org/allbinary/time/TimeDelayHelper" unless const_defined?(:TimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing; autoload :AbeClientInformationInterface, "org/allbinary/logic/system/security/licensing/AbeClientInformationInterface" unless const_defined?(:AbeClientInformationInterface, false); end; end; end; end; end; end
autoload :GD1SpecialAnimation, "org/allbinary/game/canvas/GD1SpecialAnimation" unless const_defined?(:GD1SpecialAnimation, false)
autoload :GDGameGlobals, "org/allbinary/game/canvas/GDGameGlobals" unless const_defined?(:GDGameGlobals, false)
autoload :GDGameInputProcessor, "org/allbinary/game/canvas/GDGameInputProcessor" unless const_defined?(:GDGameInputProcessor, false)

end; end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
