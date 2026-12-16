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
# package org.allbinary.game.layer

# extends GDTwodBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDTwodBehavior2 <: JObject
    rotationRemainder_pGDTwodBehavior2::Float32
    GDTwodBehavior2() = new(0.0f0)
end


function initFieldsGDTwodBehavior2(this::GDTwodBehavior2)
    
    nothing
end


function initGDTwodBehavior2(this::GDTwodBehavior2, animationBehavior::jOverloadType(:GDAnimationBehaviorBase))
        jInitBase(:GDTwodBehavior, this, animationBehavior)
        initFieldsGDTwodBehavior2(this)
        nothing
end

function newGDTwodBehavior2(animationBehavior::jOverloadType(:GDAnimationBehaviorBase))
    initializeJavaClass(GDTwodBehavior2)
    this = GDTwodBehavior2()
    initGDTwodBehavior2(this, animationBehavior)
    this
end

