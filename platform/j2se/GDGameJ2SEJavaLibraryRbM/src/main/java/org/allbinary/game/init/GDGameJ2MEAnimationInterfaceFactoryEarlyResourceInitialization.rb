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
require "org/allbinary/game/resource/ResourceInitialization"

module ::Org; module Allbinary; module Game; module Init

class GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization < ::Org::Allbinary::Game::Resource::ResourceInitialization
    

    def initialize()
        super()
    end
    

    # throws Exception
    def init()
        featuredAnimationInterfaceFactoryInterfaceFactory = ::Org::Allbinary::Animation::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance()
        featuredAnimationInterfaceFactoryInterfaceFactory.add(::Org::Allbinary::Animation::Image::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.new(::Org::Allbinary::Animation::Image::GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory::DEFAULT_EARLY_IMAGE_ANIMATIONS))
        featuredAnimationInterfaceFactoryInterfaceFactory.add(::Org::Allbinary::Animation::Image::GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.new())
    end
    java_overload :init, 0
end

module ::Org; module Allbinary; module Animation; module Image; autoload :GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, "org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" unless const_defined?(:GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, false); end; end; end; end
module ::Org; module Allbinary; module Animation; module Image; autoload :GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory, "org/allbinary/animation/image/GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory" unless const_defined?(:GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory, false); end; end; end; end
module ::Org; module Allbinary; module Animation; autoload :FeaturedAnimationInterfaceFactoryInterfaceFactory, "org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory" unless const_defined?(:FeaturedAnimationInterfaceFactoryInterfaceFactory, false); end; end; end

end; end; end; end

