# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview
class_name GeographicMapTopViewMaskGameLayerBehavior
extends GeographicMapTopViewLayerBehavior

const jinterfaces_GeographicMapTopViewMaskGameLayerBehavior = " "
const jclassname_GeographicMapTopViewMaskGameLayerBehavior = "org.allbinary.game.behavior.topview.GeographicMapTopViewMaskGameLayerBehavior"
var logUtil = null
var gravityUtil_pGeographicMapTopViewMaskGameLayerBehavior = null
var geographicMapBehavior_pGeographicMapTopViewMaskGameLayerBehavior = null
var unsafeGeographicMapCellPositionList = null
var unsafePossibleGeographicMapCellPositionList = null
var autoStepBlocks_pGeographicMapTopViewMaskGameLayerBehavior = false

func jfields_GeographicMapTopViewMaskGameLayerBehavior():
    self.logUtil = LogUtil.getInstance_0()
    self.gravityUtil_pGeographicMapTopViewMaskGameLayerBehavior = GravityUtil.getInstance_0()
    self.geographicMapBehavior_pGeographicMapTopViewMaskGameLayerBehavior = MultiGeographicMapBehavior.new().jinit_MultiGeographicMapBehavior_0()
    self.unsafeGeographicMapCellPositionList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.unsafePossibleGeographicMapCellPositionList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_GeographicMapTopViewMaskGameLayerBehavior_3(maxGravityActionIndex, autoStepBlocks, offsetY):
    super.jinit_GeographicMapTopViewLayerBehavior_1(maxGravityActionIndex)
    self.jfields_GeographicMapTopViewMaskGameLayerBehavior()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.autoStepBlocks_pGeographicMapTopViewMaskGameLayerBehavior = autoStepBlocks
    return self

func gravity_4(velocityProperties, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition):
    if not J.jsame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()):
        self.geographicMapBehavior_pGeographicMapTopViewMaskGameLayerBehavior.getCellTypeAt_3(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var hasSolidBlock = hasSolidBlock_2(geographicMapInterfaceArray, geographicMapCellTypeArray)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not hasSolidBlock):
            self.gravityUtil_pGeographicMapTopViewMaskGameLayerBehavior.process_2(velocityProperties, self.gravityUtil_pGeographicMapTopViewMaskGameLayerBehavior.GAME_GRAVITY_VELOCITY)
            if JThrowable.any_pending and JThrowable.pending != null: return
            velocityProperties.limitXYToForwardAndReverseMaxVelocity_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            gravity_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func get_5(geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y):
    var customGameLayer = layer
    var frame = customGameLayer.getIndexedAnimationInterface_0().getFrame_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame]
    var maskPoint = maskRectangle.getPoint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var viewPosition = customGameLayer.getViewPosition_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var viewX = viewPosition.getX_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var viewY = viewPosition.getY_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var xCellPosition = (((int((((int(viewX + maskPoint.getX_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jint(-x)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var yCellPosition = (((int((((int(viewY + maskPoint.getY_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jint(-y)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var x2CellPosition = (((int((((int((((int(viewX + maskPoint.getX_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jint(-x)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + maskRectangle.getWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var y2CellPosition = (((int((((int((((int(viewY + maskPoint.getY_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jint(-y)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + maskRectangle.getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return geographicMapInterfaceArray[0].getCellPositionAtNoThrow_5(xCellPosition, yCellPosition, x2CellPosition, y2CellPosition, geographicMapCellPositionList)

func getLeftPosition_2(geographicMapInterfaceArray, layer):
    var customGameLayer = layer
    var frame = customGameLayer.getIndexedAnimationInterface_0().getFrame_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame]
    var maskPoint = maskRectangle.getPoint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var viewPosition = customGameLayer.getViewPosition_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var viewX = viewPosition.getX_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var viewY = viewPosition.getY_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var xCellPosition = (((int(viewX + maskPoint.getX_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var yCellPosition = (((int((((int(viewY + maskPoint.getY_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + maskRectangle.getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow_2(xCellPosition, yCellPosition)

func getRightPosition_2(geographicMapInterfaceArray, layer):
    var customGameLayer = layer
    var frame = customGameLayer.getIndexedAnimationInterface_0().getFrame_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame]
    var maskPoint = maskRectangle.getPoint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var viewPosition = customGameLayer.getViewPosition_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var viewX = viewPosition.getX_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var viewY = viewPosition.getY_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var xCellPosition = (((int((((int(viewX + maskPoint.getX_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + maskRectangle.getWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var yCellPosition = (((int((((int(viewY + maskPoint.getY_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + maskRectangle.getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow_2(xCellPosition, yCellPosition)

func getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y):
    var geographicMapCellPositionList = self.unsafeGeographicMapCellPositionList
    get_5(geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var geographicMapCellPosition = getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if J.jsame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()):
        return SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    else:
        pass
    return geographicMapCellPosition

func getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer):
    self.unsafePossibleGeographicMapCellPositionList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (geographicMapCellPositionList.size_0() > 0):
        var size = geographicMapCellPositionList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if true:
            var index = 0
            while (index < size):
                var possibleStepGeographicMapCellPosition = geographicMapCellPositionList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                var tiledLayer = geographicMapInterfaceArray[0].getAllBinaryTiledLayer_0()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if ((((possibleStepGeographicMapCellPosition.getColumn_0() > 0) and (possibleStepGeographicMapCellPosition.getRow_0() > 0)) and (possibleStepGeographicMapCellPosition.getColumn_0() < tiledLayer.getColumns_0())) and (possibleStepGeographicMapCellPosition.getRow_0() < tiledLayer.getRows_0())):
                    self.geographicMapBehavior_pGeographicMapTopViewMaskGameLayerBehavior.getCellTypeAt_3(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    var hasSolidBlock = hasSolidBlock_2(geographicMapInterfaceArray, geographicMapCellTypeArray)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    var hasOffMap = isOffMap_2(geographicMapInterfaceArray, geographicMapCellTypeArray)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    if (hasSolidBlock or hasOffMap):
                        return SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
                    else:
                        self.unsafePossibleGeographicMapCellPositionList.add_1(possibleStepGeographicMapCellPosition)
                        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (self.unsafePossibleGeographicMapCellPositionList.size_0() > 0):
            return self.unsafePossibleGeographicMapCellPositionList.get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()

func moveAndLand_7(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y):
    if not J.jsame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()):
        var topViewCharacterInterface = (layer)
        topViewCharacterInterface.terrainMove_4(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return

func move_6(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y):
    var geographicMapCellPosition = getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    moveAndLand_7(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if J.jsame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()):
        return false
    else:
        return true

func left_4(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer):
    var geographicMapCellPosition = getLeftPosition_2(geographicMapInterfaceArray, layer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if not J.jsame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()):
        var possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory_0().getAt_2(geographicMapCellPosition.getColumn_0(), (((int(geographicMapCellPosition.getRow_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.geographicMapBehavior_pGeographicMapTopViewMaskGameLayerBehavior.getCellTypeAt_3(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var hasSolidBlock = hasSolidBlock_2(geographicMapInterfaceArray, geographicMapCellTypeArray)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var topViewCharacterInterface = (layer)
        if hasSolidBlock:
            if self.autoStepBlocks_pGeographicMapTopViewMaskGameLayerBehavior:
                topViewCharacterInterface.leftp_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
            else:
                velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            topViewCharacterInterface.leftp_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func right_4(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer):
    var geographicMapCellPosition = getRightPosition_2(geographicMapInterfaceArray, layer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if not J.jsame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()):
        var possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory_0().getAt_2(geographicMapCellPosition.getColumn_0(), (((int(geographicMapCellPosition.getRow_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.geographicMapBehavior_pGeographicMapTopViewMaskGameLayerBehavior.getCellTypeAt_3(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var hasSolidBlock = hasSolidBlock_2(geographicMapInterfaceArray, geographicMapCellTypeArray)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var topViewCharacterInterface = (layer)
        if hasSolidBlock:
            if self.autoStepBlocks_pGeographicMapTopViewMaskGameLayerBehavior:
                topViewCharacterInterface.rightp_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
            else:
                velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            topViewCharacterInterface.rightp_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

