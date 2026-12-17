# Generated Code Do Not Modify
# package org.allbinary.game.map
class_name GDTiledLayerFactory
extends JObject

const jinterfaces_GDTiledLayerFactory = " AllBinaryTiledLayerFactoryInterface "
const jclassname_GDTiledLayerFactory = "org.allbinary.game.map.GDTiledLayerFactory"
var tileLayer_pGDTiledLayerFactory = null
var map_pGDTiledLayerFactory = null
var tileSetImage_pGDTiledLayerFactory = null
var debugColor_pGDTiledLayerFactory = null
var useAsMiniAllBinaryTiledLayerLateInit_pGDTiledLayerFactory = null

func jfields_GDTiledLayerFactory():
    return self

func jinit_GDTiledLayerFactory_5(tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, debugColor):
    super.jinit_JObject_0()
    self.jfields_GDTiledLayerFactory()
    self.tileLayer_pGDTiledLayerFactory = tileLayer
    self.map_pGDTiledLayerFactory = map
    self.tileSetImage_pGDTiledLayerFactory = tileSetImage
    self.debugColor_pGDTiledLayerFactory = debugColor
    return self

func getInstance_2(raceTrackInfo, raceTrackData):
    self.useAsMiniAllBinaryTiledLayerLateInit_pGDTiledLayerFactory = PlacementAllBinaryJ2METiledLayer.new().jinit_PlacementAllBinaryJ2METiledLayer_4(SmallIntegerSingletonFactory.getInstance_0().getAt_1(J.jint(-1)), TiledLayer.new().jinit_TiledLayer_5(self.map_pGDTiledLayerFactory.getWidth_0(), self.map_pGDTiledLayerFactory.getHeight_0(), self.tileSetImage_pGDTiledLayerFactory, (self.map_pGDTiledLayerFactory.getTileWidth_0()), (self.map_pGDTiledLayerFactory.getTileHeight_0())), self.tileLayer_pGDTiledLayerFactory.getMapArray_0(), self.debugColor_pGDTiledLayerFactory.intValue_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.useAsMiniAllBinaryTiledLayerLateInit_pGDTiledLayerFactory

func getMiniInstance_1(raceTrackData):
    return self.useAsMiniAllBinaryTiledLayerLateInit_pGDTiledLayerFactory

