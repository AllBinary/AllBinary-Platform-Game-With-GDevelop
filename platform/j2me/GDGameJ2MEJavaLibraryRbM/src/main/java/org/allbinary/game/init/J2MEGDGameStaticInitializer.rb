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
# package org.allbinary.game.init

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/init/GDGameStaticInitializer"

module ::Org; module Allbinary; module Game; module Init

class J2MEGDGameStaticInitializer < GDGameStaticInitializer
    attr_accessor :platformGameInitialized

    def jfields_org_allbinary_game_init_J2MEGDGameStaticInitializer
        @platformGameInitialized = false unless instance_variable_defined?(:@platformGameInitialized)
    end
    

    def initialize(resourceInitializationArray, portion)
        super(resourceInitializationArray, portion)
        jfields_org_allbinary_game_init_J2MEGDGameStaticInitializer
    end
    

    # throws Exception
    def initKey(portion)
        J2MEGDGameStaticInitializer.superclass.java_super_method(:initKey, 1).bind(self).call(portion)
    end
    java_overload :initKey, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    # throws Exception
    def init(abeClientInformation, commandListener, level)
        J2MEGDGameStaticInitializer.superclass.java_super_method(:init, 3).bind(self).call(abeClientInformation, commandListener, level)
        if self.isPlatformGameInitialized()
            return
        end
        self.setPlatformGameInitialized(true)
        ::Org::Allbinary::Graphics::Canvas::Transition::Progress::ProgressCanvasFactory.getInstance().addNormalPortion(50, "Game Options")
        ::Org::Allbinary::Game::Configuration::GDGameGameFeatures.new().init()
    end
    java_overload :init, 3, -> { [::Org::Allbinary::Logic::System::Security::Licensing::AbeClientInformationInterface, ::Javax::Microedition::Lcdui::CommandListener, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::System::Security::Licensing::AbeClientInformationInterface)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Javax::Microedition::Lcdui::CommandListener)) && java_overload_args[2].is_a?(::Integer) end
    

    def setPlatformGameInitialized(platformGameInitialized)
        @platformGameInitialized = platformGameInitialized
    end
    java_overload :setPlatformGameInitialized, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0] == true || java_overload_args[0] == false) end
    

    def isPlatformGameInitialized()
        return @platformGameInitialized
    end
    java_overload :isPlatformGameInitialized, 0
end

module ::Org; module Allbinary; module Game; module Resource; autoload :ResourceInitialization, "org/allbinary/game/resource/ResourceInitialization" unless const_defined?(:ResourceInitialization, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Canvas; module Transition; module Progress; autoload :ProgressCanvasFactory, "org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" unless const_defined?(:ProgressCanvasFactory, false); end; end; end; end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :CommandListener, "javax/microedition/lcdui/CommandListener" unless const_defined?(:CommandListener, false); end; end; end
module ::Org; module Allbinary; module Game; module Configuration; autoload :GDGameGameFeatures, "org/allbinary/game/configuration/GDGameGameFeatures" unless const_defined?(:GDGameGameFeatures, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing; autoload :AbeClientInformationInterface, "org/allbinary/logic/system/security/licensing/AbeClientInformationInterface" unless const_defined?(:AbeClientInformationInterface, false); end; end; end; end; end; end

end; end; end; end

