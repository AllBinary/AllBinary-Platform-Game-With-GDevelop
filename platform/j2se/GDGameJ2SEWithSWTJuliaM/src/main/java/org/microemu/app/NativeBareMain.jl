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
# package org.microemu.app

mutable struct NativeBareMain <: JObject
    NativeBareMain() = new()
end


function initFieldsNativeBareMain(this::NativeBareMain)
    nothing
end

function initNativeBareMain(this::NativeBareMain)
    initFieldsNativeBareMain(this)
end

function newNativeBareMain()
    this = NativeBareMain()
    initNativeBareMain(this)
    this
end


function main(::Type{NativeBareMain}, args)
        AllBinary.main2(BareMain, args, "GDGameDesktopMIDlet", "/gd_icon.ico", (1280 % Int32), (720 % Int32), false, false)
        nothing
end

