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
require "org/allbinary/game/layer/GDTwodBehavior"

module ::Org; module Allbinary; module Game; module Layer

class GDTwodBehavior2 < GDTwodBehavior
    attr_accessor :rotationRemainder_pGDTwodBehavior2

    def jfields_org_allbinary_game_layer_GDTwodBehavior2
        @rotationRemainder_pGDTwodBehavior2 = 0.0 unless instance_variable_defined?(:@rotationRemainder_pGDTwodBehavior2)
    end
    

    def initialize(animationBehavior)
        super(animationBehavior)
        jfields_org_allbinary_game_layer_GDTwodBehavior2
    end
end

autoload :GDAnimationBehaviorBase, "org/allbinary/game/layer/GDAnimationBehaviorBase" unless const_defined?(:GDAnimationBehaviorBase, false)

end; end; end; end

