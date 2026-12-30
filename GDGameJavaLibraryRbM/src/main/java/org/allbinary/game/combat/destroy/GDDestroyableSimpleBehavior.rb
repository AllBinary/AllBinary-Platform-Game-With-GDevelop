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
# package org.allbinary.game.combat.destroy

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/combat/destroy/DestroyableSimpleBehavior"

module ::Org; module Allbinary; module Game; module Combat; module Destroy

class GDDestroyableSimpleBehavior < DestroyableSimpleBehavior
    attr_accessor :logUtil

    def jfields_org_allbinary_game_combat_destroy_GDDestroyableSimpleBehavior
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
    end
    

    def initialize(ownerLayer)
        super(ownerLayer)
        jfields_org_allbinary_game_combat_destroy_GDDestroyableSimpleBehavior
    end
    

    def setDestroyed(destroyed)
        GDDestroyableSimpleBehavior.superclass.java_super_method(:setDestroyed, 1).bind(self).call(destroyed)
    end
    java_overload :setDestroyed, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0] == true || java_overload_args[0] == false) end
end

module ::Org; module Allbinary; module Game; module Layer; autoload :CollidableCompositeLayer, "org/allbinary/game/layer/CollidableCompositeLayer" unless const_defined?(:CollidableCompositeLayer, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end

end; end; end; end; end

