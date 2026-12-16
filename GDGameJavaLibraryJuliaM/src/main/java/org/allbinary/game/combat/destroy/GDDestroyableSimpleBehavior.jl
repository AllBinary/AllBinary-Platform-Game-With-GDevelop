#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.combat.destroy
# java-import org.allbinary.game.layer.CollidableCompositeLayer
# java-import org.allbinary.logic.communication.log.LogUtil

# extends DestroyableSimpleBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDDestroyableSimpleBehavior <: JObject
    logUtil::Any
    GDDestroyableSimpleBehavior() = new(nothing)
end


function initFieldsGDDestroyableSimpleBehavior(this::GDDestroyableSimpleBehavior)
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end


function initGDDestroyableSimpleBehavior(this::GDDestroyableSimpleBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer))
        jInitBase(:DestroyableSimpleBehavior, this, ownerLayer)
        initFieldsGDDestroyableSimpleBehavior(this)
        nothing
end

function newGDDestroyableSimpleBehavior(ownerLayer::jOverloadType(:CollidableCompositeLayer))
    initializeJavaClass(GDDestroyableSimpleBehavior)
    this = GDDestroyableSimpleBehavior()
    initGDDestroyableSimpleBehavior(this, ownerLayer)
    this
end


function setDestroyed(this::GDDestroyableSimpleBehavior, destroyed)
        jSuperInvoke(AllBinary.setDestroyed, DestroyableSimpleBehavior, this, destroyed)
        nothing
end

