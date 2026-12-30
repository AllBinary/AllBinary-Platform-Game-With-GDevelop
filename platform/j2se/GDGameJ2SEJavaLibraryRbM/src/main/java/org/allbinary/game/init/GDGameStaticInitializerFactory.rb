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
require "org/allbinary/game/init/BasicBuildGameInitializerFactory"

module ::Org; module Allbinary; module Game; module Init

class GDGameStaticInitializerFactory < BasicBuildGameInitializerFactory
    

    def getInstance()
        return STATIC
    end
    java_overload :getInstance, 0

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:STATIC, J2MEGDGameStaticInitializer.new([::Org::Allbinary::Game::Resource::GDGameJ2MEEarlyResourceInitialization.new(), GDGameResourceInitialization.new(), GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.new(), GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.new()], 15))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:STATIC].include?(name)
            GDGameStaticInitializerFactory.java_static_fields
            return GDGameStaticInitializerFactory.const_get(name, false) if GDGameStaticInitializerFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Game; module Resource; autoload :ResourceInitialization, "org/allbinary/game/resource/ResourceInitialization" unless const_defined?(:ResourceInitialization, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Resource; autoload :GDGameJ2MEEarlyResourceInitialization, "org/allbinary/game/resource/GDGameJ2MEEarlyResourceInitialization" unless const_defined?(:GDGameJ2MEEarlyResourceInitialization, false); end; end; end; end
autoload :GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization, "org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization" unless const_defined?(:GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization, false)
autoload :GDGameJ2MEAnimationInterfaceFactoryResourceInitialization, "org/allbinary/game/init/GDGameJ2MEAnimationInterfaceFactoryResourceInitialization" unless const_defined?(:GDGameJ2MEAnimationInterfaceFactoryResourceInitialization, false)
autoload :GDGameResourceInitialization, "org/allbinary/game/init/GDGameResourceInitialization" unless const_defined?(:GDGameResourceInitialization, false)
autoload :GameInitializationInterface, "org/allbinary/game/init/GameInitializationInterface" unless const_defined?(:GameInitializationInterface, false)
autoload :J2MEGDGameStaticInitializer, "org/allbinary/game/init/J2MEGDGameStaticInitializer" unless const_defined?(:J2MEGDGameStaticInitializer, false)

begin
    GDGameStaticInitializerFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

