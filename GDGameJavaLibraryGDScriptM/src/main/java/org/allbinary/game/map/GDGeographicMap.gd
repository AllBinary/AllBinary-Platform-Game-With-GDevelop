# Generated Code Do Not Modify
# package org.allbinary.game.map
class_name GDGeographicMap
extends RaceTrackGeographicMap

const jinterfaces_GDGeographicMap = " "
const jclassname_GDGeographicMap = "org.allbinary.game.map.GDGeographicMap"
var map_pGDGeographicMap = null
var animationTileIndexArray_pGDGeographicMap = null
var startTimeFrameArray_pGDGeographicMap = null
var currentFrameArray_pGDGeographicMap = null
var animationArray_pGDGeographicMap = null

func jfields_GDGeographicMap():
    return self

func jinit_GDGeographicMap_10(tiledLayerFactoryInterface, tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, geographicMapCellTypeFactory, foregroundColor, backgroundColor, debugColor, customMapGeneratorBaseFactory):
    super.jinit_RaceTrackGeographicMap_7(RaceTrackInfo.new().jinit_RaceTrackInfo_8(SmallIntegerSingletonFactory.getInstance_0().getAt_1(tileLayer.getId_0()), J.d_toString_0(SmallIntegerSingletonFactory.getInstance_0().getAt_1(tileLayer.getId_0())), RaceTrackFrictionProperties.new().jinit_RaceTrackFrictionProperties_2(0, 0), foregroundColor, backgroundColor, 0, 0, 0), RaceTrackData.new().jinit_RaceTrackData_7(SmallIntegerSingletonFactory.getInstance_0().getAt_1(0), map.getTileWidth_0(), map.getTileHeight_0(), J.jdiv(map.getTileWidth_0(), 4), J.jdiv(map.getTileHeight_0(), 4), cellTypeIdToGeographicMapCellType, tileLayer.getMapArray_0()), tiledLayerFactoryInterface, SimpleGeographicMapCellPositionFactory.new().jinit_SimpleGeographicMapCellPositionFactory_0(), GeographicMapCellPositionBaseFactory.new().jinit_GeographicMapCellPositionBaseFactory_0(), geographicMapCellTypeFactory, customMapGeneratorBaseFactory)
    self.jfields_GDGeographicMap()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.map_pGDGeographicMap = map
    var tileList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    createAnimationTiles_1(tileList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = tileList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.animationTileIndexArray_pGDGeographicMap = J.jnewarray(size, 0)
    self.startTimeFrameArray_pGDGeographicMap = J.jnewarray(size, 0)
    self.currentFrameArray_pGDGeographicMap = J.jnewarray(size, 0)
    self.animationArray_pGDGeographicMap = J.jnewarray(size, null)
    setAnimations_1(tileList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getMap_0():
    return self.map_pGDGeographicMap

func createAnimationTiles_1(tileList):
    var tileSetList = self.map_pGDGeographicMap.getTileSets_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = tileSetList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (size > 0):
        var tileSet = null
        var tile = null
        var animation = null
        var tileCount = 0
        if true:
            var index = 0
            while (index < size):
                tileSet = tileSetList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return
                tileCount = tileSet.getTilecount_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
                if true:
                    var index2 = 0
                    while (index2 < tileCount):
                        tile = tileSet.getTile_1(index2)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        animation = tile.getAnimation_0()
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        if not J.jsame(animation, JAnimation.jget_NULL_ANIMATION()):
                            tileList.add_1(tile)
                            if JThrowable.any_pending and JThrowable.pending != null: return
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        index2 = J.jint(index2 + 1)
                if JThrowable.any_pending and JThrowable.pending != null: return
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setAnimations_1(tileList):
    var features = Features.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var openGLFeatureFactory = OpenGLFeatureFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (features.isFeature_1(openGLFeatureFactory.OPENGL_2D_AND_3D) or features.isFeature_1(openGLFeatureFactory.OPENGL_3D)):
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = tileList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var animationTileIndex = 0
    var CREATING_ANIMATION_TILE = "Creating AnimationTile: "
    var tile = null
    var animation = [null]
    var allBinaryJ2METiledLayer = getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var tiledLayer = allBinaryJ2METiledLayer.getTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            tile = tileList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            animationTileIndex = tiledLayer.createAnimatedTile_1(tile.getId_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.logUtil.putF_3((J.jstrs(CREATING_ANIMATION_TILE) + J.jstr(animationTileIndex)), self, self.commonStrings.PROCESS)
            if JThrowable.any_pending and JThrowable.pending != null: return
            animation[0] = tile.getAnimation_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.animationArray_pGDGeographicMap[index] = animation[0]
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.animationTileIndexArray_pGDGeographicMap[index] = animationTileIndex
            allBinaryJ2METiledLayer.updateCells_3((self.map_pGDGeographicMap.getLayer_1(0)).getMapArray_0(), (animation[0].getFrame_0().get_1(0)).getTileid_0(), animationTileIndex)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_0():
    var features = Features.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var openGLFeatureFactory = OpenGLFeatureFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (features.isFeature_1(openGLFeatureFactory.OPENGL_2D_AND_3D) or features.isFeature_1(openGLFeatureFactory.OPENGL_3D)):
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var startTime = GameTickTimeDelayHelperFactory.getInstance_0().startTime
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(self.animationArray_pGDGeographicMap)
    var animation = null
    var frame = null
    var tiledLayer = (getAllBinaryTiledLayer_0()).getTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            animation = self.animationArray_pGDGeographicMap[index]
            frame = animation.getFrame_0().get_1(self.currentFrameArray_pGDGeographicMap[index])
            if JThrowable.any_pending and JThrowable.pending != null: return
            if ((startTime - self.startTimeFrameArray_pGDGeographicMap[index]) > frame.getDuration_0()):
                self.startTimeFrameArray_pGDGeographicMap[index] = startTime
                tiledLayer.setAnimatedTile_2(self.animationTileIndexArray_pGDGeographicMap[index], frame.getTileid_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
                if ((((int(self.currentFrameArray_pGDGeographicMap[index] + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < animation.getFrame_0().size_0()):
                    self.currentFrameArray_pGDGeographicMap[index] = J.jint(self.currentFrameArray_pGDGeographicMap[index] + 1)
                else:
                    self.currentFrameArray_pGDGeographicMap[index] = 0
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func reset_0():
    var allBinaryTiledLayer = getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var lastHeight = GameTickDisplayInfoSingleton.getInstance_0().getLastHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var y = (J.jint(-lastHeight) + allBinaryTiledLayer.getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    allBinaryTiledLayer.setPosition_3(0, J.jint(-y), allBinaryTiledLayer.getZP_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func getCellPositionAtXY_2(x, y):
    var allBinaryTiledLayer = getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return super.getCellPositionAtXY_2((((int(x + allBinaryTiledLayer.getXP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + allBinaryTiledLayer.getYP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))

func getCellPositionAtXYNoThrow_2(x, y):
    var allBinaryTiledLayer = getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return super.getCellPositionAtXYNoThrow_2((((int(x + allBinaryTiledLayer.getXP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + allBinaryTiledLayer.getYP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))

