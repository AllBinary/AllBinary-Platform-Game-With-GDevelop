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
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.game.TiledLayer
# java-import org.allbinary.graphics.color.BasicColorFactory

# extends AllBinaryJ2METiledLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PlacementAllBinaryJ2METiledLayer <: JObject
    colorArray_pPlacementAllBinaryJ2METiledLayer::Any
    PlacementAllBinaryJ2METiledLayer() = new(nothing)
end


function initFieldsPlacementAllBinaryJ2METiledLayer(this::PlacementAllBinaryJ2METiledLayer)
    this.colorArray_pPlacementAllBinaryJ2METiledLayer = Int32[AllBinary.intValue(AllBinary.getInstance(BasicColorFactory).RED), AllBinary.intValue(AllBinary.getInstance(BasicColorFactory).GREEN), AllBinary.intValue(AllBinary.getInstance(BasicColorFactory).YELLOW), AllBinary.intValue(AllBinary.getInstance(BasicColorFactory).BLUE)]
    nothing
end


function initPlacementAllBinaryJ2METiledLayer(this::PlacementAllBinaryJ2METiledLayer, dataId::jOverloadType(:Integer), tiledLayer::jOverloadType(:TiledLayer), i_Map2DArray, debugColor)
        jInitBase(:AllBinaryJ2METiledLayer, this, dataId, tiledLayer, i_Map2DArray, debugColor)
        initFieldsPlacementAllBinaryJ2METiledLayer(this)
        nothing
end

function newPlacementAllBinaryJ2METiledLayer(dataId::jOverloadType(:Integer), tiledLayer::jOverloadType(:TiledLayer), i_Map2DArray, debugColor)
    initializeJavaClass(PlacementAllBinaryJ2METiledLayer)
    this = PlacementAllBinaryJ2METiledLayer()
    initPlacementAllBinaryJ2METiledLayer(this, dataId, tiledLayer, i_Map2DArray, debugColor)
    this
end


function setPosition(this::PlacementAllBinaryJ2METiledLayer, x, y, z)
        jSuperInvoke(AllBinary.setPosition, AllBinaryJ2METiledLayer, this, x, y, z)
        nothing
end


function paint(this::PlacementAllBinaryJ2METiledLayer, graphics::jOverloadType(:Graphics))
        jSuperInvoke(AllBinary.paint, AllBinaryJ2METiledLayer, this, graphics)
        nothing
end


function paintPlacementDebug(this::PlacementAllBinaryJ2METiledLayer, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end

