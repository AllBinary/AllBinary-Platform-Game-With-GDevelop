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
# package org.allbinary.game.layer.behavior
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.game.layout.GDUtil
# java-import org.allbinary.util.BasicArrayList

# extends GDBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct DestroyOutsideBehavior <: JObject
    gdUtil_pDestroyOutsideBehavior::Any
    DestroyOutsideBehavior() = new(nothing)
end


function initFieldsDestroyOutsideBehavior(this::DestroyOutsideBehavior)
    this.gdUtil_pDestroyOutsideBehavior = AllBinary.getInstance(GDUtil)
    nothing
end

function initDestroyOutsideBehavior(this::DestroyOutsideBehavior)
    jInitBase(:GDBehavior, this)
    initFieldsDestroyOutsideBehavior(this)
end

function newDestroyOutsideBehavior()
    this = DestroyOutsideBehavior()
    initDestroyOutsideBehavior(this)
    this
end


function process(this::DestroyOutsideBehavior, gameLayerList::jOverloadType(:BasicArrayList), index, graphics::jOverloadType(:Graphics))
        index = jAs(Int32, index)
        return AllBinary.process(this, gameLayerList, index, graphics, (0 % Int32))
end


function process(this::DestroyOutsideBehavior, gameLayerList::jOverloadType(:BasicArrayList), index, graphics::jOverloadType(:Graphics), border)
        index = jAs(Int32, index)
        border = jAs(Float64, border)
        return AllBinary.process(this, gameLayerList, index, graphics, border, AllBinary.SceneWindowWidth(this), AllBinary.SceneWindowHeight(this))
end


function process(this::DestroyOutsideBehavior, gameLayerList::jOverloadType(:BasicArrayList), index, graphics::jOverloadType(:Graphics), border, sceneWidth, sceneHeight)
        index = jAs(Int32, index)
        border = jAs(Float64, border)
        sceneWidth = jAs(Int32, sceneWidth)
        sceneHeight = jAs(Int32, sceneHeight)
        local gameLayer = (AllBinary.get(gameLayerList, index))
        local gdObject = gameLayer.gdObject
        if gdObject === nothing
            return false
        end
        if gdObject.xP > jAdd(jAdd(sceneWidth, AllBinary.Width(gdObject, graphics)), border)
            return true
        end
        if gdObject.yP > jAdd(jAdd(sceneHeight, AllBinary.Height(gdObject, graphics)), border)
            return true
        end
        if jAdd(gdObject.yP, AllBinary.Height(gdObject, graphics)) < -border
            return true
        end
        if jAdd(gdObject.xP, AllBinary.Width(gdObject, graphics)) < -border
            return true
        end
        return false
end


function SceneWindowWidth(this::DestroyOutsideBehavior)
        return jAs(Int32, AllBinary.SceneWindowWidth(this.gdUtil_pDestroyOutsideBehavior))
end


function SceneWindowHeight(this::DestroyOutsideBehavior)
        return jAs(Int32, AllBinary.SceneWindowHeight(this.gdUtil_pDestroyOutsideBehavior))
end

