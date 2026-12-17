# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name PlacementAllBinaryJ2METiledLayer
extends AllBinaryJ2METiledLayer

const jinterfaces_PlacementAllBinaryJ2METiledLayer = " "
const jclassname_PlacementAllBinaryJ2METiledLayer = "org.allbinary.game.layer.PlacementAllBinaryJ2METiledLayer"
var colorArray_pPlacementAllBinaryJ2METiledLayer = null

func jfields_PlacementAllBinaryJ2METiledLayer():
    self.colorArray_pPlacementAllBinaryJ2METiledLayer = [J.d_intValue_0(BasicColorFactory.getInstance_0().RED), J.d_intValue_0(BasicColorFactory.getInstance_0().GREEN), J.d_intValue_0(BasicColorFactory.getInstance_0().YELLOW), J.d_intValue_0(BasicColorFactory.getInstance_0().BLUE)]
    return self

func jinit_PlacementAllBinaryJ2METiledLayer_4(dataId, tiledLayer, i_Map2DArray, debugColor):
    super.jinit_AllBinaryJ2METiledLayer_4(dataId, tiledLayer, i_Map2DArray, debugColor)
    self.jfields_PlacementAllBinaryJ2METiledLayer()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setPosition_3(x, y, z):
    super.setPosition_3(x, y, z)
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    super.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return

func paintPlacementDebug_1(graphics):
    pass

