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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameMIDlet</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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
# package org.allbinary.game

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/midlet/SpecialDemoGameMidlet"

module ::Org; module Allbinary; module Game

class GDGameMIDlet &lt; ::Org::Allbinary::Game::Midlet::SpecialDemoGameMidlet
    attr_accessor :gameTickTimeDelayHelper, :gameGlobalsFactory

    def jfields_org_allbinary_game_GDGameMIDlet
        @gameTickTimeDelayHelper = ::Org::Allbinary::TimePackage::GameTickTimeDelayHelperFactory.getInstance()
        @gameGlobalsFactory = ::Org::Allbinary::Canvas::GameGlobalsFactory.getInstance()
    end
    

    def initialize(clientInformationFactory)
        super(clientInformationFactory, ::Org::Allbinary::Game::Midlet::LicenseLoadingTypeFactory.getIntance().OTHER, ::Org::Allbinary::Game::Midlet::LicensedDemoSetupFactory.new(), ::Org::Allbinary::Game::Midlet::LicenseCheckRunnableFactory.new())
        jfields_org_allbinary_game_GDGameMIDlet
        _SIZE = 26
        groupNames = Array.new(_SIZE, nil)
        _GROUP_ = "Group "
        stringBuilder = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        index = 0
        while index &lt; _SIZE
            stringBuilder.delete(0, stringBuilder.length())
            groupNames[index] = stringBuilder.append(_GROUP_).appendint(index).to_s
            index += 1
        end
        ::Org::Allbinary::Game::Identification::GroupFactory.getInstance().init((((_SIZE).to_i + 32768) % 65536 - 32768), groupNames)
        ::Org::Allbinary::Game::Layer::Identification::GroupLayerManagerListener.getInstance().init(_SIZE)
        openGLESImageExclusionUtil = ::Org::Allbinary::Image::Opengles::OpenGLESImageExclusionUtil.getInstance()
    end
    

    # throws Exception
    def getHelpPaintable()
        return ::Org::Allbinary::Game::Canvas::GDGameInputMappingHelpPaintable.getInstance()
    end
    java_overload :getHelpPaintable, 0
    

    # throws Exception
    def createDemoGameCanvasRunnableInterface()
        return self.createGDGamePhase1CanvasRunnableInterface()
    end
    java_overload :createDemoGameCanvasRunnableInterface, 0
    

    # throws Exception
    def createGDGamePhase1CanvasRunnableInterface_j0()
        return ::Org::Allbinary::Game::Canvas::GDGamePhase1Canvas.new(@abeClientInformation, self, self.createGameLayerManager())
    end
    

    # throws Exception
    def createGDGamePhase1CanvasRunnableInterface_j1(allBinaryGameLayerManager)
        return ::Org::Allbinary::Game::Canvas::GDGamePhase1Canvas.new(@abeClientInformation, self, allBinaryGameLayerManager)
    end
    java_overload_classes(:createGDGamePhase1CanvasRunnableInterface_j1) { [::Org::Allbinary::Game::Layer::AllBinaryGameLayerManager] }

    def createGDGamePhase1CanvasRunnableInterface(*java_overload_args)
        return createGDGamePhase1CanvasRunnableInterface_j0(*java_overload_args) if java_overload_args.length == 0
        return createGDGamePhase1CanvasRunnableInterface_j1(*java_overload_args) if java_overload_args.length == 1
        return super(*java_overload_args) if defined?(super)
    
        raise ArgumentError, "No method createGDGamePhase1CanvasRunnableInterface takes #{java_overload_args.length} arguments"
    end
    

    # throws Exception
    def setGDGamePhase1CanvasRunnableInterface()
        java_monitor.synchronize do
        @logUtil.putF(@commonStrings.START, self, "setGDGamePhase1Canvas")
        ::Org::Allbinary::Graphics::Canvas::Transition::Progress::ProgressCanvasFactory.getInstance().start()
        hashtable = self.getStartStateHashtable()
        self.setStartStateHashtable(::Org::Allbinary::Logic::StdUtil.getInstance().NULL_TABLE)
        ::Org::Allbinary::ThreadPackage::PrimaryThreadPool.getInstance().runTask(::Org::Allbinary::Game::Midlet::GDGamePhase1CanvasRunnable.new(self, hashtable))
        end
    end
    java_overload :setGDGamePhase1CanvasRunnableInterface, 0
    

    # throws Exception
    def createGameCanvasRunnable(allBinaryGameLayerManager)
        return self.createGDGameTitleCanvasRunnableInterface(allBinaryGameLayerManager)
    end
    java_overload :createGameCanvasRunnable, 1, -&gt; { [::Org::Allbinary::Game::Layer::AllBinaryGameLayerManager] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::AllBinaryGameLayerManager)) end
    

    # throws Exception
    def createGDGameTitleCanvasRunnableInterface_j0()
        return ::Org::Allbinary::Game::Canvas::GDGameTitleCanvas.new(@abeClientInformation, self, self.createGameLayerManager())
    end
    

    # throws Exception
    def createGDGameTitleCanvasRunnableInterface_j1(allBinaryGameLayerManager)
        return ::Org::Allbinary::Game::Canvas::GDGameTitleCanvas.new(@abeClientInformation, self, allBinaryGameLayerManager)
    end
    java_overload_classes(:createGDGameTitleCanvasRunnableInterface_j1) { [::Org::Allbinary::Game::Layer::AllBinaryGameLayerManager] }

    def createGDGameTitleCanvasRunnableInterface(*java_overload_args)
        return createGDGameTitleCanvasRunnableInterface_j0(*java_overload_args) if java_overload_args.length == 0
        return createGDGameTitleCanvasRunnableInterface_j1(*java_overload_args) if java_overload_args.length == 1
        return super(*java_overload_args) if defined?(super)
    
        raise ArgumentError, "No method createGDGameTitleCanvasRunnableInterface takes #{java_overload_args.length} arguments"
    end
    

    # throws Exception
    def setGDGameTitleCanvasRunnableInterface()
        java_monitor.synchronize do
        @logUtil.putF(@commonStrings.START, self, "setGDGameTitleCanvas")
        ::Org::Allbinary::Graphics::Canvas::Transition::Progress::ProgressCanvasFactory.getInstance().start()
        hashtable = self.getStartStateHashtable()
        self.setStartStateHashtable(::Org::Allbinary::Logic::StdUtil.getInstance().NULL_TABLE)
        ::Org::Allbinary::ThreadPackage::PrimaryThreadPool.getInstance().runTask(::Org::Allbinary::Game::Midlet::GDGameTitleCanvasRunnable.new(self, hashtable))
        end
    end
    java_overload :setGDGameTitleCanvasRunnableInterface, 0
    

    # throws Exception
    def createHighScoresCanvas()
        layerManager = self.createGameLayerManager()
        return ::Org::Allbinary::Game::Score::Displayable::HighScoresCanvas.new(self, layerManager, layerManager.getGameInfo(), ::Org::Allbinary::Game::Score::HighScoresPaintable.new(), ::Org::Allbinary::Game::Score::NoHighScoresFactory.getInstance(), ::Org::Allbinary::Game::Score::HighScoresCanvasNoInputProcessorFactory.new())
    end
    java_overload :createHighScoresCanvas, 0
    

    def getHighestLevel()
        ::Org::Allbinary::Logic::Communication::Log::PreLogUtil.put("******************Demo Level Limited To: 6", self, "getMaxLevel")
        return ::Org::Allbinary::Game::Midlet::LicenseLevelUtil.getInstance().getMaxLevel(::Org::Allbinary::Game::Layer::GDGameLayerManager::MAX_LEVEL, 6)
    end
    java_overload :getHighestLevel, 0
    

    def createGameLayerManager()
        gameInfo = ::Org::Allbinary::Game::GameInfo.new(::Org::Allbinary::Game::GameTypeFactory.getInstance().SINGLE_PLAYER, ::Org::Allbinary::Game::GameMode::SERVER, ::Org::Allbinary::Game::PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, self.getHighestLevel(), 1)
        basicColorFactory = ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance()
        backgroundBasicColor = basicColorFactory.BLACK
        foregroundBasicColor = basicColorFactory.WHITE
        return ::Org::Allbinary::Game::Layer::GDGameLayerManager.new(backgroundBasicColor, foregroundBasicColor, gameInfo)
    end
    java_overload :createGameLayerManager, 0
    

    # throws Exception
    def mediaShutdown()
        @logUtil.putF(@commonStrings.START, self, "mediaShutdown - postStopGameCanvasRunnableInterface")
        ::Org::Allbinary::Media::Audio::AllBinaryMediaManagerShutdown.shutdown(::Org::Allbinary::Media::Audio::EarlySoundsFactory.getInstance())
        ::Org::Allbinary::Media::Audio::AllBinaryMediaManagerShutdown.shutdown(::Org::Allbinary::Media::Audio::GDGameSoundsFactory.getInstance())
        @logUtil.putF(@commonStrings.END_, self, "mediaShutdown - postStopGameCanvasRunnableInterface")
    end
    java_overload :mediaShutdown, 0
    

    def setDisplay(newDisplay)
        @gameGlobalsFactory.newDisplaybleTime = (::Time.now.to_f * 1000).to_i
        GDGameMIDlet.superclass.java_super_method(:setDisplay, 1).bind(self).call(newDisplay)
    end
    java_overload :setDisplay, 1, -&gt; { [::Javax::Microedition::Lcdui::Displayable] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Displayable)) end
    

    # throws Exception
    def startGameCanvasRunnableInterface()
        @gameGlobalsFactory.newCanvas = true
        GDGameMIDlet.superclass.java_super_method(:startGameCanvasRunnableInterface, 0).bind(self).call()
    end
    java_overload :startGameCanvasRunnableInterface, 0
    

    def commandAction(command, displayable2)
        java_monitor.synchronize do
        begin
            gdGameCommandFactory = GDGameCommandFactory.getInstance()
            displayable = self.getCurrentDisplayable()
            if displayable.is_a?(::Org::Allbinary::Canvas::RunnableCanvas)
                runnableCanvas = displayable
                runnableCanvas.end2()
            end
            if command.equals(gdGameCommandFactory.PHASE1_GD_LAYOUT)
                if @gameStartTimeHelper.isTimeTNT()
                    self.setGDGamePhase1CanvasRunnableInterface()
                else
                    @logUtil.putF("Starting Game Too Often", self, ::Org::Allbinary::Midlet::MidletStrings.getInstance().COMMAND_ACTION)
                end
            elsif command.equals(gdGameCommandFactory.TITLE_GD_LAYOUT)
                if @gameStartTimeHelper.isTimeTNT()
                    self.setGDGameTitleCanvasRunnableInterface()
                else
                    @logUtil.putF("Starting Game Too Often", self, ::Org::Allbinary::Midlet::MidletStrings.getInstance().COMMAND_ACTION)
                end
            else
                GDGameMIDlet.superclass.java_super_method(:commandAction, 2).bind(self).call(command, displayable2)
            end
        rescue StandardError =&gt; e
            @logUtil.put(@commonStrings.EXCEPTION, self, ::Org::Allbinary::Midlet::MidletStrings.getInstance().COMMAND_ACTION, e)
            if command != ::Org::Allbinary::Game::Commands::GameCommandsFactory.getInstance().EXIT_COMMAND
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                self.exitProgress(false)
            end
        end
        end
    end
    java_overload :commandAction, 2, -&gt; { [::Javax::Microedition::Lcdui::Command, ::Javax::Microedition::Lcdui::Displayable] } do |java_overload_args| true &amp;&amp; (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Command)) &amp;&amp; (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Javax::Microedition::Lcdui::Displayable)) end
end

module ::Javax; module Microedition; module Lcdui; autoload :Command, "javax/microedition/lcdui/Command" unless const_defined?(:Command, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Displayable, "javax/microedition/lcdui/Displayable" unless const_defined?(:Displayable, false); end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGamePhase1Canvas, "org/allbinary/game/canvas/GDGamePhase1Canvas" unless const_defined?(:GDGamePhase1Canvas, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Midlet; autoload :GDGamePhase1CanvasRunnable, "org/allbinary/game/midlet/GDGamePhase1CanvasRunnable" unless const_defined?(:GDGamePhase1CanvasRunnable, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGameTitleCanvas, "org/allbinary/game/canvas/GDGameTitleCanvas" unless const_defined?(:GDGameTitleCanvas, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Midlet; autoload :GDGameTitleCanvasRunnable, "org/allbinary/game/midlet/GDGameTitleCanvasRunnable" unless const_defined?(:GDGameTitleCanvasRunnable, false); end; end; end; end
module ::Org; module Allbinary; module Canvas; autoload :RunnableCanvas, "org/allbinary/canvas/RunnableCanvas" unless const_defined?(:RunnableCanvas, false); end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGameInputMappingHelpPaintable, "org/allbinary/game/canvas/GDGameInputMappingHelpPaintable" unless const_defined?(:GDGameInputMappingHelpPaintable, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGameSoftwareInfo, "org/allbinary/game/canvas/GDGameSoftwareInfo" unless const_defined?(:GDGameSoftwareInfo, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Commands; autoload :GameCommandsFactory, "org/allbinary/game/commands/GameCommandsFactory" unless const_defined?(:GameCommandsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayerManager, "org/allbinary/game/layer/GDGameLayerManager" unless const_defined?(:GDGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :GDGameSoundsFactory, "org/allbinary/media/audio/GDGameSoundsFactory" unless const_defined?(:GDGameSoundsFactory, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :PreLogUtil, "org/allbinary/logic/communication/log/PreLogUtil" unless const_defined?(:PreLogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Canvas; autoload :GameGlobalsFactory, "org/allbinary/canvas/GameGlobalsFactory" unless const_defined?(:GameGlobalsFactory, false); end; end; end
module ::Org; module Allbinary; module Game; autoload :GameInfo, "org/allbinary/game/GameInfo" unless const_defined?(:GameInfo, false); end; end; end
module ::Org; module Allbinary; module Game; autoload :GameMode, "org/allbinary/game/GameMode" unless const_defined?(:GameMode, false); end; end; end
module ::Org; module Allbinary; module Game; autoload :GameTypeFactory, "org/allbinary/game/GameTypeFactory" unless const_defined?(:GameTypeFactory, false); end; end; end
module ::Org; module Allbinary; module Game; module Midlet; autoload :LicenseCheckRunnableFactory, "org/allbinary/game/midlet/LicenseCheckRunnableFactory" unless const_defined?(:LicenseCheckRunnableFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Midlet; autoload :LicensedDemoSetupFactory, "org/allbinary/game/midlet/LicensedDemoSetupFactory" unless const_defined?(:LicensedDemoSetupFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; autoload :PlayerTypesFactory, "org/allbinary/game/PlayerTypesFactory" unless const_defined?(:PlayerTypesFactory, false); end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :HighScoresCanvasNoInputProcessorFactory, "org/allbinary/game/score/HighScoresCanvasNoInputProcessorFactory" unless const_defined?(:HighScoresCanvasNoInputProcessorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Displayable; module Canvas; autoload :GameCanvasRunnableInterface, "org/allbinary/game/displayable/canvas/GameCanvasRunnableInterface" unless const_defined?(:GameCanvasRunnableInterface, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Identification; autoload :GroupFactory, "org/allbinary/game/identification/GroupFactory" unless const_defined?(:GroupFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Identification; autoload :GroupLayerManagerListener, "org/allbinary/game/layer/identification/GroupLayerManagerListener" unless const_defined?(:GroupLayerManagerListener, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Midlet; autoload :LicenseLevelUtil, "org/allbinary/game/midlet/LicenseLevelUtil" unless const_defined?(:LicenseLevelUtil, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Midlet; autoload :LicenseLoadingTypeFactory, "org/allbinary/game/midlet/LicenseLoadingTypeFactory" unless const_defined?(:LicenseLoadingTypeFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Paint; module Help; autoload :HelpPaintable, "org/allbinary/game/paint/help/HelpPaintable" unless const_defined?(:HelpPaintable, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :BasicHighScoresFactory, "org/allbinary/game/score/BasicHighScoresFactory" unless const_defined?(:BasicHighScoresFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :NoHighScoresFactory, "org/allbinary/game/score/NoHighScoresFactory" unless const_defined?(:NoHighScoresFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :HighScoresPaintable, "org/allbinary/game/score/HighScoresPaintable" unless const_defined?(:HighScoresPaintable, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Score; module Displayable; autoload :HighScoresCanvas, "org/allbinary/game/score/displayable/HighScoresCanvas" unless const_defined?(:HighScoresCanvas, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Canvas; module Transition; module Progress; autoload :ProgressCanvasFactory, "org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" unless const_defined?(:ProgressCanvasFactory, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorFactory, "org/allbinary/graphics/color/BasicColorFactory" unless const_defined?(:BasicColorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Image; module Opengles; autoload :OpenGLESImageExclusionUtil, "org/allbinary/image/opengles/OpenGLESImageExclusionUtil" unless const_defined?(:OpenGLESImageExclusionUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; autoload :StdUtil, "org/allbinary/logic/StdUtil" unless const_defined?(:StdUtil, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing; autoload :ClientInformationFactory, "org/allbinary/logic/system/security/licensing/ClientInformationFactory" unless const_defined?(:ClientInformationFactory, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :AllBinaryMediaManagerShutdown, "org/allbinary/media/audio/AllBinaryMediaManagerShutdown" unless const_defined?(:AllBinaryMediaManagerShutdown, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :EarlySoundsFactory, "org/allbinary/media/audio/EarlySoundsFactory" unless const_defined?(:EarlySoundsFactory, false); end; end; end; end
module ::Org; module Allbinary; module Midlet; autoload :MidletStrings, "org/allbinary/midlet/MidletStrings" unless const_defined?(:MidletStrings, false); end; end; end
module ::Org; module Allbinary; module ThreadPackage; autoload :PrimaryThreadPool, "org/allbinary/thread/PrimaryThreadPool" unless const_defined?(:PrimaryThreadPool, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :GameTickTimeDelayHelper, "org/allbinary/time/GameTickTimeDelayHelper" unless const_defined?(:GameTickTimeDelayHelper, false); end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :GameTickTimeDelayHelperFactory, "org/allbinary/time/GameTickTimeDelayHelperFactory" unless const_defined?(:GameTickTimeDelayHelperFactory, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ABHashtable, "org/allbinary/util/ABHashtable" unless const_defined?(:ABHashtable, false); end; end; end
autoload :GDGameCommandFactory, "org/allbinary/game/GDGameCommandFactory" unless const_defined?(:GDGameCommandFactory, false)
require "java/lang/System"

end; end; end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
