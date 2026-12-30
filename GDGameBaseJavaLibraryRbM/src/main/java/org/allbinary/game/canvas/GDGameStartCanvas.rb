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
require "org/allbinary/game/displayable/canvas/DemoCanvas"

module ::Org; module Allbinary; module Game; module Canvas

class GDGameStartCanvas < ::Org::Allbinary::Game::Displayable::Canvas::DemoCanvas
    attr_accessor :WAIT

    def jfields_org_allbinary_game_canvas_GDGameStartCanvas
        @WAIT = ((::Org::Allbinary::Game::Configuration::GameSpeed.getInstance().getDelay() * 3) >> 1)
    end
    

    def initialize(abeClientInformation, commandListener)
        super(abeClientInformation, commandListener, ::Org::Allbinary::Game::Score::BasicHighScoresFactory.new(abeClientInformation, ::Org::Allbinary::Game::Canvas::GDGameSoftwareInfo.getInstance()), ::Org::Allbinary::Graphics::Paint::NullPaintable.getInstance(), ::Org::Allbinary::Graphics::Paint::NullInitUpdatePaintable.getInstance(), ::Org::Allbinary::Game::Init::GDGameStaticInitializerFactory.new(), false)
        jfields_org_allbinary_game_canvas_GDGameStartCanvas
        self.setWait(@WAIT)
        GD0SpecialAnimation.getInstance(self, ::Org::Allbinary::Game::Layer::AllBinaryGameLayerManager.getNullInstance())
    end
    

    # throws Exception
    def initPostPaint()
        self.setBasicGameDemoPaintable(::Org::Allbinary::Game::Canvas::GDGameMenuPaintable.new(::Org::Allbinary::Graphics::Form::FormPaintable.new(self.getMenuForm())))
        self.setSpecialAnimationInterface(GD0SpecialAnimation.getInstance())
        self.setDefaultPaintableInterface(::Org::Allbinary::Game::Paint::ColorFillPaintableFactory.getInstance().getInstance(::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().RED, false))
    end
    java_overload :initPostPaint, 0
    

    def getNextRandom()
        ::Org::Allbinary::Logic::Communication::Log::PreLogUtil.put("******************Demo Next Random Is Always 1", self, "getNextRandom")
        return 1
    end
    java_overload :getNextRandom, 0
    

    # throws Exception
    def createGameLayerManager(randomValue)
        gameInfo = ::Org::Allbinary::Game::GameInfo.new(::Org::Allbinary::Game::GameTypeFactory.getInstance().BOT, ::Org::Allbinary::Game::GameMode::SERVER, ::Org::Allbinary::Game::PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, ::Org::Allbinary::Game::Layer::GDGameLayerManager::MAX_LEVEL, randomValue)
        basicColorFactory = ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance()
        return ::Org::Allbinary::Game::Layer::GDGameLayerManager.new(basicColorFactory.NULL_COLOR, basicColorFactory.NULL_COLOR, gameInfo)
    end
    java_overload :createGameLayerManager, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    # throws Exception
    def createRunnable(randomValue)
        return GDGameGameCanvas.new(@abeClientInformation, ::Javax::Microedition::Lcdui::NullCommandListener::NULL_COMMAND_LISTENER, self.createGameLayerManager(self.getNextRandom()))
    end
    java_overload :createRunnable, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
end

module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGameSoftwareInfo, "org/allbinary/game/canvas/GDGameSoftwareInfo" unless const_defined?(:GDGameSoftwareInfo, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Canvas; autoload :GDGameMenuPaintable, "org/allbinary/game/canvas/GDGameMenuPaintable" unless const_defined?(:GDGameMenuPaintable, false); end; end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :CommandListener, "javax/microedition/lcdui/CommandListener" unless const_defined?(:CommandListener, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :NullCommandListener, "javax/microedition/lcdui/NullCommandListener" unless const_defined?(:NullCommandListener, false); end; end; end
module ::Org; module Allbinary; module Game; module Init; autoload :GDGameStaticInitializerFactory, "org/allbinary/game/init/GDGameStaticInitializerFactory" unless const_defined?(:GDGameStaticInitializerFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayerManager, "org/allbinary/game/layer/GDGameLayerManager" unless const_defined?(:GDGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :PreLogUtil, "org/allbinary/logic/communication/log/PreLogUtil" unless const_defined?(:PreLogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; autoload :GameInfo, "org/allbinary/game/GameInfo" unless const_defined?(:GameInfo, false); end; end; end
module ::Org; module Allbinary; module Game; autoload :GameMode, "org/allbinary/game/GameMode" unless const_defined?(:GameMode, false); end; end; end
module ::Org; module Allbinary; module Game; autoload :GameTypeFactory, "org/allbinary/game/GameTypeFactory" unless const_defined?(:GameTypeFactory, false); end; end; end
module ::Org; module Allbinary; module Game; autoload :PlayerTypesFactory, "org/allbinary/game/PlayerTypesFactory" unless const_defined?(:PlayerTypesFactory, false); end; end; end
module ::Org; module Allbinary; module Game; module Configuration; autoload :GameSpeed, "org/allbinary/game/configuration/GameSpeed" unless const_defined?(:GameSpeed, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Displayable; module Canvas; autoload :GameCanvasRunnableInterface, "org/allbinary/game/displayable/canvas/GameCanvasRunnableInterface" unless const_defined?(:GameCanvasRunnableInterface, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Paint; autoload :ColorFillPaintableFactory, "org/allbinary/game/paint/ColorFillPaintableFactory" unless const_defined?(:ColorFillPaintableFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Score; autoload :BasicHighScoresFactory, "org/allbinary/game/score/BasicHighScoresFactory" unless const_defined?(:BasicHighScoresFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorFactory, "org/allbinary/graphics/color/BasicColorFactory" unless const_defined?(:BasicColorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Form; autoload :FormPaintable, "org/allbinary/graphics/form/FormPaintable" unless const_defined?(:FormPaintable, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Paint; autoload :NullInitUpdatePaintable, "org/allbinary/graphics/paint/NullInitUpdatePaintable" unless const_defined?(:NullInitUpdatePaintable, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Paint; autoload :NullPaintable, "org/allbinary/graphics/paint/NullPaintable" unless const_defined?(:NullPaintable, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing; autoload :AbeClientInformationInterface, "org/allbinary/logic/system/security/licensing/AbeClientInformationInterface" unless const_defined?(:AbeClientInformationInterface, false); end; end; end; end; end; end
autoload :GD0SpecialAnimation, "org/allbinary/game/canvas/GD0SpecialAnimation" unless const_defined?(:GD0SpecialAnimation, false)
autoload :GDGameGameCanvas, "org/allbinary/game/canvas/GDGameGameCanvas" unless const_defined?(:GDGameGameCanvas, false)

end; end; end; end

