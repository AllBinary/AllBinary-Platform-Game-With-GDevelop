#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
=#
# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

mutable struct TouchButtonAllStopResource <: JObject
    TouchButtonAllStopResource() = new()
end

const TouchButtonAllStopResource_RESOURCEValue = Ref{Any}(nothing)
const TouchButtonAllStopResource_RESOURCESet = Ref(false)
function staticGet_RESOURCE(::Type{TouchButtonAllStopResource})
    if !TouchButtonAllStopResource_RESOURCESet[]
        TouchButtonAllStopResource_RESOURCESet[] = true
        TouchButtonAllStopResource_RESOURCEValue[] = "/touch_button_all_stop_64_by_64.png"
    end
    TouchButtonAllStopResource_RESOURCEValue[]
end
function staticSet_RESOURCE(::Type{TouchButtonAllStopResource}, value)
    TouchButtonAllStopResource_RESOURCESet[] = true
    TouchButtonAllStopResource_RESOURCEValue[] = value
end

function initFieldsTouchButtonAllStopResource(this::TouchButtonAllStopResource)
    nothing
end

function initTouchButtonAllStopResource(this::TouchButtonAllStopResource)
    initFieldsTouchButtonAllStopResource(this)
end

function newTouchButtonAllStopResource()
    this = TouchButtonAllStopResource()
    initTouchButtonAllStopResource(this)
    this
end

