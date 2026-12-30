/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify

package allbinary

import (
    "errors"
    "fmt"
    "math"
    "math/rand"
    "os"
    "reflect"
    "runtime"
    "strconv"
    "strings"
    "time"
    "unicode"
)

var _ = errors.New
var _ = fmt.Sprint
var _ = math.Abs
var _ = rand.Float64
var _ = os.Exit
var _ = reflect.TypeOf
var _ = runtime.GC
var _ = strconv.Itoa
var _ = strings.Contains
var _ = time.Now
var _ = unicode.IsDigit

type GeographicMapTopViewMaskGameLayerBehavior struct {
    GeographicMapTopViewLayerBehavior
    LogUtil *LogUtil
    GravityUtil *GravityUtil
    GeographicMapBehavior *MultiGeographicMapBehavior
    UnsafeGeographicMapCellPositionList IBasicArrayList
    UnsafePossibleGeographicMapCellPositionList IBasicArrayList
    AutoStepBlocks bool
}


func (this *GeographicMapTopViewMaskGameLayerBehavior) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.GravityUtil = GravityUtil_GetInstance()
    this.GeographicMapBehavior = NewMultiGeographicMapBehavior()
    this.UnsafeGeographicMapCellPositionList = NewBasicArrayListD()
    this.UnsafePossibleGeographicMapCellPositionList = NewBasicArrayListD()
    
}


func NewGeographicMapTopViewMaskGameLayerBehavior(maxGravityActionIndex int, autoStepBlocks bool, offsetY int) *GeographicMapTopViewMaskGameLayerBehavior {
javaObject := new(GeographicMapTopViewMaskGameLayerBehavior)
 return JavaInit_NewGeographicMapTopViewMaskGameLayerBehavior(javaObject, javaObject, maxGravityActionIndex, autoStepBlocks, offsetY) }
func JavaInit_NewGeographicMapTopViewMaskGameLayerBehavior(this *GeographicMapTopViewMaskGameLayerBehavior, javaSelf any, maxGravityActionIndex int, autoStepBlocks bool, offsetY int) *GeographicMapTopViewMaskGameLayerBehavior {
    
        JavaInit_NewGeographicMapTopViewLayerBehavior(&this.GeographicMapTopViewLayerBehavior, javaSelf, maxGravityActionIndex)
        this.initFields()
        this.AutoStepBlocks = autoStepBlocks
    return this
}


// throws Exception
func (this *GeographicMapTopViewMaskGameLayerBehavior) Gravity_Java(velocityProperties *VelocityProperties, geographicMapInterfaceArray []IBasicGeographicMap, geographicMapCellTypeArray []IGeographicMapCellType, geographicMapCellPosition IGeographicMapCellPosition) {
geographicMapCellPosition = JavaDesktopDynamic(geographicMapCellPosition)

        if geographicMapCellPosition != SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION {
            this.GeographicMapBehavior.GetCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition)
            var hasSolidBlock bool = this.HasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray); _ = hasSolidBlock
            if !hasSolidBlock {
                this.GravityUtil.Process(velocityProperties, this.GravityUtil.GAME_GRAVITY_VELOCITY)
                velocityProperties.LimitXYToForwardAndReverseMaxVelocity()
                this.Gravity()
            } else {
            }
        }
}


// throws Exception
func (this *GeographicMapTopViewMaskGameLayerBehavior) Get(geographicMapInterfaceArray []IBasicGeographicMap, geographicMapCellPositionList IBasicArrayList, layer IAllBinaryLayer, x int, y int) IBasicArrayList {
geographicMapCellPositionList = JavaDesktopDynamic(geographicMapCellPositionList)

layer = JavaDesktopDynamic(layer)

        var customGameLayer *GDCustomGameLayer = func() *GDCustomGameLayer { value := any(layer); if value == nil { var zero *GDCustomGameLayer; return zero }; return value.(*GDCustomGameLayer) }(); _ = customGameLayer
        var frame int = customGameLayer.GetIndexedAnimationInterface().GetFrame(); _ = frame
        var maskRectangle *Rectangle = customGameLayer.RectangleArrayOfArrays[customGameLayer.GdObject.GDObject_().Animation][frame]; _ = maskRectangle
        var maskPoint IGPoint = maskRectangle.GetPoint(); _ = maskPoint
        var viewPosition IViewPositionBase = customGameLayer.GetViewPosition(); _ = viewPosition
        var viewX int = viewPosition.GetX(); _ = viewX
        var viewY int = viewPosition.GetY(); _ = viewY
        var xCellPosition int = viewX + maskPoint.GetX() + -x; _ = xCellPosition
        var yCellPosition int = viewY + maskPoint.GetY() + -y; _ = yCellPosition
        var x2CellPosition int = viewX + maskPoint.GetX() + -x + maskRectangle.GetWidth(); _ = x2CellPosition
        var y2CellPosition int = viewY + maskPoint.GetY() + -y + maskRectangle.GetHeight(); _ = y2CellPosition
        return geographicMapInterfaceArray[0].GetCellPositionAtNoThrow(xCellPosition, yCellPosition, x2CellPosition, y2CellPosition, geographicMapCellPositionList)
}


// throws Exception
func (this *GeographicMapTopViewMaskGameLayerBehavior) GetLeftPosition(geographicMapInterfaceArray []IBasicGeographicMap, layer IAllBinaryLayer) IGeographicMapCellPosition {
layer = JavaDesktopDynamic(layer)

        var customGameLayer *GDCustomGameLayer = func() *GDCustomGameLayer { value := any(layer); if value == nil { var zero *GDCustomGameLayer; return zero }; return value.(*GDCustomGameLayer) }(); _ = customGameLayer
        var frame int = customGameLayer.GetIndexedAnimationInterface().GetFrame(); _ = frame
        var maskRectangle *Rectangle = customGameLayer.RectangleArrayOfArrays[customGameLayer.GdObject.GDObject_().Animation][frame]; _ = maskRectangle
        var maskPoint IGPoint = maskRectangle.GetPoint(); _ = maskPoint
        var viewPosition IViewPositionBase = customGameLayer.GetViewPosition(); _ = viewPosition
        var viewX int = viewPosition.GetX(); _ = viewX
        var viewY int = viewPosition.GetY(); _ = viewY
        var xCellPosition int = viewX + maskPoint.GetX(); _ = xCellPosition
        var yCellPosition int = viewY + maskPoint.GetY() + maskRectangle.GetHeight(); _ = yCellPosition
        return geographicMapInterfaceArray[0].GetCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
}


// throws Exception
func (this *GeographicMapTopViewMaskGameLayerBehavior) GetRightPosition(geographicMapInterfaceArray []IBasicGeographicMap, layer IAllBinaryLayer) IGeographicMapCellPosition {
layer = JavaDesktopDynamic(layer)

        var customGameLayer *GDCustomGameLayer = func() *GDCustomGameLayer { value := any(layer); if value == nil { var zero *GDCustomGameLayer; return zero }; return value.(*GDCustomGameLayer) }(); _ = customGameLayer
        var frame int = customGameLayer.GetIndexedAnimationInterface().GetFrame(); _ = frame
        var maskRectangle *Rectangle = customGameLayer.RectangleArrayOfArrays[customGameLayer.GdObject.GDObject_().Animation][frame]; _ = maskRectangle
        var maskPoint IGPoint = maskRectangle.GetPoint(); _ = maskPoint
        var viewPosition IViewPositionBase = customGameLayer.GetViewPosition(); _ = viewPosition
        var viewX int = viewPosition.GetX(); _ = viewX
        var viewY int = viewPosition.GetY(); _ = viewY
        var xCellPosition int = viewX + maskPoint.GetX() + maskRectangle.GetWidth(); _ = xCellPosition
        var yCellPosition int = viewY + maskPoint.GetY() + maskRectangle.GetHeight(); _ = yCellPosition
        return geographicMapInterfaceArray[0].GetCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
}


// throws Exception
func (this *GeographicMapTopViewMaskGameLayerBehavior) GetGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray []IBasicGeographicMap, geographicMapCellTypeArray []IGeographicMapCellType, velocityProperties *VelocityProperties, layer IAllBinaryLayer, x int, y int) IGeographicMapCellPosition {
layer = JavaDesktopDynamic(layer)

        var geographicMapCellPositionList IBasicArrayList = this.UnsafeGeographicMapCellPositionList; _ = geographicMapCellPositionList
        this.Get(geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y)
        var geographicMapCellPosition IGeographicMapCellPosition = this.GetGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer); _ = geographicMapCellPosition
        if geographicMapCellPosition == SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION {
            return SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        } else {
        }
        return geographicMapCellPosition
}


// throws Exception
func (this *GeographicMapTopViewMaskGameLayerBehavior) GetGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray []IBasicGeographicMap, geographicMapCellTypeArray []IGeographicMapCellType, geographicMapCellPositionList IBasicArrayList, velocityProperties *VelocityProperties, layer IAllBinaryLayer) IGeographicMapCellPosition {
geographicMapCellPositionList = JavaDesktopDynamic(geographicMapCellPositionList)

layer = JavaDesktopDynamic(layer)

        this.UnsafePossibleGeographicMapCellPositionList.Clear()
        if geographicMapCellPositionList.Size() > 0 {
            var size int = geographicMapCellPositionList.Size(); _ = size
            for index := int(0); index < size; index++ {
                var possibleStepGeographicMapCellPosition IGeographicMapCellPosition = func() IGeographicMapCellPosition { value := any(geographicMapCellPositionList.Get(index)); if value == nil { var zero IGeographicMapCellPosition; return zero }; return value.(IGeographicMapCellPosition) }(); _ = possibleStepGeographicMapCellPosition
                var tiledLayer IAllBinaryTiledLayer = geographicMapInterfaceArray[0].GetAllBinaryTiledLayer(); _ = tiledLayer
                if possibleStepGeographicMapCellPosition.GetColumn() > 0 && possibleStepGeographicMapCellPosition.GetRow() > 0 && possibleStepGeographicMapCellPosition.GetColumn() < tiledLayer.GetColumns() && possibleStepGeographicMapCellPosition.GetRow() < tiledLayer.GetRows() {
                    this.GeographicMapBehavior.GetCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
                    var hasSolidBlock bool = this.HasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray); _ = hasSolidBlock
                    var hasOffMap bool = this.IsOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray); _ = hasOffMap
                    if hasSolidBlock || hasOffMap {
                        return SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION
                    } else {
                        this.UnsafePossibleGeographicMapCellPositionList.Add(possibleStepGeographicMapCellPosition)
                    }
                }
            }
            if this.UnsafePossibleGeographicMapCellPositionList.Size() > 0 {
                return func() IGeographicMapCellPosition { value := any(this.UnsafePossibleGeographicMapCellPositionList.Get(0)); if value == nil { var zero IGeographicMapCellPosition; return zero }; return value.(IGeographicMapCellPosition) }()
            }
        } else {
        }
        return SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION
}


// throws Exception
func (this *GeographicMapTopViewMaskGameLayerBehavior) MoveAndLand(geographicMapInterfaceArray []IBasicGeographicMap, geographicMapCellTypeArray []IGeographicMapCellType, geographicMapCellPosition IGeographicMapCellPosition, velocityProperties *VelocityProperties, layer IAllBinaryLayer, x int, y int) {
geographicMapCellPosition = JavaDesktopDynamic(geographicMapCellPosition)

layer = JavaDesktopDynamic(layer)

        if geographicMapCellPosition != SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION {
            var topViewCharacterInterface TopViewCharacterInterface = (func() TopViewCharacterInterface { value := any(layer); if value == nil { var zero TopViewCharacterInterface; return zero }; return value.(TopViewCharacterInterface) }()); _ = topViewCharacterInterface
            topViewCharacterInterface.TerrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y)
        } else {
        }
}


// throws Exception
func (this *GeographicMapTopViewMaskGameLayerBehavior) Move(geographicMapInterfaceArray []IBasicGeographicMap, geographicMapCellTypeArray []IGeographicMapCellType, velocityProperties *VelocityProperties, layer IAllBinaryLayer, x int, y int) bool {
layer = JavaDesktopDynamic(layer)

        var geographicMapCellPosition IGeographicMapCellPosition = this.GetGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y); _ = geographicMapCellPosition
        this.MoveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y)
        if geographicMapCellPosition == SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION {
            return false
        } else {
            return true
        }
    panic("unreachable")
}


// throws Exception
func (this *GeographicMapTopViewMaskGameLayerBehavior) Left(geographicMapInterfaceArray []IBasicGeographicMap, geographicMapCellTypeArray []IGeographicMapCellType, velocityProperties *VelocityProperties, layer IAllBinaryLayer) {
layer = JavaDesktopDynamic(layer)

        var geographicMapCellPosition IGeographicMapCellPosition = this.GetLeftPosition(geographicMapInterfaceArray, layer); _ = geographicMapCellPosition
        if geographicMapCellPosition != SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION {
            var possibleStepGeographicMapCellPosition IGeographicMapCellPosition = geographicMapInterfaceArray[0].GetGeographicMapCellPositionFactory().GetAt(geographicMapCellPosition.GetColumn(), geographicMapCellPosition.GetRow() - 1); _ = possibleStepGeographicMapCellPosition
            this.GeographicMapBehavior.GetCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
            var hasSolidBlock bool = this.HasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray); _ = hasSolidBlock
            var topViewCharacterInterface TopViewCharacterInterface = (func() TopViewCharacterInterface { value := any(layer); if value == nil { var zero TopViewCharacterInterface; return zero }; return value.(TopViewCharacterInterface) }()); _ = topViewCharacterInterface
            if hasSolidBlock {
                if this.AutoStepBlocks {
                    topViewCharacterInterface.Leftp()
                } else {
                    velocityProperties.GetVelocityXBasicDecimalP().Setint(0)
                }
            } else {
                topViewCharacterInterface.Leftp()
            }
        }
}


// throws Exception
func (this *GeographicMapTopViewMaskGameLayerBehavior) Right(geographicMapInterfaceArray []IBasicGeographicMap, geographicMapCellTypeArray []IGeographicMapCellType, velocityProperties *VelocityProperties, layer IAllBinaryLayer) {
layer = JavaDesktopDynamic(layer)

        var geographicMapCellPosition IGeographicMapCellPosition = this.GetRightPosition(geographicMapInterfaceArray, layer); _ = geographicMapCellPosition
        if geographicMapCellPosition != SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION {
            var possibleStepGeographicMapCellPosition IGeographicMapCellPosition = geographicMapInterfaceArray[0].GetGeographicMapCellPositionFactory().GetAt(geographicMapCellPosition.GetColumn(), geographicMapCellPosition.GetRow() - 1); _ = possibleStepGeographicMapCellPosition
            this.GeographicMapBehavior.GetCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
            var hasSolidBlock bool = this.HasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray); _ = hasSolidBlock
            var topViewCharacterInterface TopViewCharacterInterface = (func() TopViewCharacterInterface { value := any(layer); if value == nil { var zero TopViewCharacterInterface; return zero }; return value.(TopViewCharacterInterface) }()); _ = topViewCharacterInterface
            if hasSolidBlock {
                if this.AutoStepBlocks {
                    topViewCharacterInterface.Rightp()
                } else {
                    velocityProperties.GetVelocityXBasicDecimalP().Setint(0)
                }
            } else {
                topViewCharacterInterface.Rightp()
            }
        }
}

