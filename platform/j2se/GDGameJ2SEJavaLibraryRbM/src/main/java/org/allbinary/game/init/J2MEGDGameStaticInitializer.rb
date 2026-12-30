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

class J2MEGDGameStaticInitializer < ::Org::Allbinary::Game::Init::GDGameStaticInitializer
    

    def initialize(resourceInitializationArray, portion)
        super(resourceInitializationArray, portion)
    end
    

    # throws Exception
    def initFeatureResources()
        ::Org::Allbinary::Animation::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().add(::Org::Allbinary::Animation::Image::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.new(::Org::Allbinary::Animation::Image::GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory::DEFAULT_IMAGE_ANIMATIONS))
    end
    java_overload :initFeatureResources, 0
end

module ::Org; module Allbinary; module Animation; module Image; autoload :GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory, "org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory" unless const_defined?(:GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory, false); end; end; end; end
module ::Org; module Allbinary; module Animation; autoload :FeaturedAnimationInterfaceFactoryInterfaceFactory, "org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory" unless const_defined?(:FeaturedAnimationInterfaceFactoryInterfaceFactory, false); end; end; end
module ::Org; module Allbinary; module Game; module Resource; autoload :ResourceInitialization, "org/allbinary/game/resource/ResourceInitialization" unless const_defined?(:ResourceInitialization, false); end; end; end; end

end; end; end; end

