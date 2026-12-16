#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event

mutable struct GDExpression <: JObject
    plainString::Any
    GDExpression() = new(nothing)
end


function initFieldsGDExpression(this::GDExpression)
    
    nothing
end


function initGDExpression(this::GDExpression, plainString)
        initFieldsGDExpression(this)
        this.plainString = plainString
        nothing
end

function newGDExpression(plainString)
    initializeJavaClass(GDExpression)
    this = GDExpression()
    initGDExpression(this, plainString)
    this
end


function toString(this::GDExpression)
        return this.plainString
end

