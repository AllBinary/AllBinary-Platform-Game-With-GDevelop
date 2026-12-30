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
# package org.allbinary.game.configuration

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/init/InitInterface"

module ::Org; module Allbinary; module Game; module Configuration

class GDGameGameFeatures
    include ::Org::Allbinary::Init::InitInterface
    attr_accessor :GRAPHICS_OPTIONS

    def jfields_org_allbinary_game_configuration_GDGameGameFeatures
        @GRAPHICS_OPTIONS = "Graphics Options"
    end
    

    def initialize()
        jfields_org_allbinary_game_configuration_GDGameGameFeatures
    end
    

    def init()
        sensorFeatureFactory = ::Org::Allbinary::Game::Configuration::Feature::SensorFeatureFactory.getInstance()
        gameFeatureFactory = ::Org::Allbinary::Game::Configuration::Feature::GameFeatureFactory.getInstance()
        gameConfigurationSingleton = ::Org::Allbinary::Game::Configuration::GameConfigurationSingleton.getInstance()
        gameConfigurationCentral = ::Org::Allbinary::Game::Configuration::GameConfigurationCentral.getInstance()
        gameConfigurationSingleton.add(gameConfigurationCentral.VIBRATION)
        gameConfigurationSingleton.add(gameConfigurationCentral.ORIENTATION)
        gameConfigurationSingleton.add(gameConfigurationCentral.SPEED)
        multipleList = ::Org::Allbinary::Util::BasicArrayListD.new()
        multipleList.add(gameFeatureFactory.SOUND)
        multipleList.add(gameFeatureFactory.SCREEN_SHAKE)
        ::Org::Allbinary::Game::Configuration::Feature::GameFeatureChoiceGroups.getMultipleInstance().add(@GRAPHICS_OPTIONS, multipleList)
    end
    java_overload :init, 0
end

module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Game; module Configuration; autoload :GameConfigurationCentral, "org/allbinary/game/configuration/GameConfigurationCentral" unless const_defined?(:GameConfigurationCentral, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; autoload :GameConfigurationSingleton, "org/allbinary/game/configuration/GameConfigurationSingleton" unless const_defined?(:GameConfigurationSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :GameFeatureChoiceGroups, "org/allbinary/game/configuration/feature/GameFeatureChoiceGroups" unless const_defined?(:GameFeatureChoiceGroups, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :GameFeatureFactory, "org/allbinary/game/configuration/feature/GameFeatureFactory" unless const_defined?(:GameFeatureFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :SensorFeatureFactory, "org/allbinary/game/configuration/feature/SensorFeatureFactory" unless const_defined?(:SensorFeatureFactory, false); end; end; end; end; end

end; end; end; end

