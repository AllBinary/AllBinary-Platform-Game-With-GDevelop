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
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/AnimationInterfaceFactoryInterface"
require "org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface"

module ::Org; module Allbinary; module Game; module Layer

class GDPrimitiveDrawingLinesOnlyAnimationFactory
    include ::Org::Allbinary::Animation::AnimationInterfaceFactoryInterface
    include ::Org::Allbinary::Animation::ProceduralAnimationInterfaceFactoryInterface
    

    # throws Exception
    def getInstance(instanceId)
        return GDPrimitiveDrawingLinesOnly.new()
    end
    java_overload :getInstance, 1
    

    # throws Exception
    def getInstanceAnimation(animationInterface)
        return GDPrimitiveDrawingLinesOnly.new()
    end
    java_overload :getInstanceAnimation, 1
    

    def setInitialScale(scaleProperties)
    end
    java_overload :setInitialScale, 1
end

module ::Org; module Allbinary; module Animation; autoload :Animation, "org/allbinary/animation/Animation" unless const_defined?(:Animation, false); end; end; end
module ::Org; module Allbinary; module Media; autoload :ScaleProperties, "org/allbinary/media/ScaleProperties" unless const_defined?(:ScaleProperties, false); end; end; end
autoload :GDPrimitiveDrawingLinesOnly, "org/allbinary/game/layer/GDPrimitiveDrawingLinesOnly" unless const_defined?(:GDPrimitiveDrawingLinesOnly, false)

end; end; end; end

