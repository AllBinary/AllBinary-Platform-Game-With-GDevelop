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
# java-import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
# java-import org.allbinary.util.BasicArrayList

# extends GDBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct DestroyOutsideBehavior <: JObject
    gameTickDisplayInfoSingleton_pDestroyOutsideBehavior::Any
    DestroyOutsideBehavior() = new(nothing)
end


function initFieldsDestroyOutsideBehavior(this::DestroyOutsideBehavior)
    this.gameTickDisplayInfoSingleton_pDestroyOutsideBehavior = AllBinary.getInstance(GameTickDisplayInfoSingleton)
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
        local gameLayer = (AllBinary.get(gameLayerList, index))
        local gdObject = gameLayer.gdObject
        if gdObject === nothing
            return false
        end
        if gdObject.xP > jAdd(AllBinary.SceneWindowWidth(this), AllBinary.Width(gdObject, graphics))
            return true
        end
        if gdObject.yP > jAdd(AllBinary.SceneWindowHeight(this), AllBinary.Width(gdObject, graphics))
            return true
        end
        if gdObject.yP < -AllBinary.Width(gdObject, graphics)
            return true
        end
        if gdObject.xP < -AllBinary.Height(gdObject, graphics)
            return true
        end
        return false
end


function SceneWindowWidth(this::DestroyOutsideBehavior)
        return AllBinary.getLastWidth(this.gameTickDisplayInfoSingleton_pDestroyOutsideBehavior)
end


function SceneWindowHeight(this::DestroyOutsideBehavior)
        return AllBinary.getLastHeight(this.gameTickDisplayInfoSingleton_pDestroyOutsideBehavior)
end

