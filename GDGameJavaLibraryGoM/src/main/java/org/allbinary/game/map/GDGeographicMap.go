/*
 * 
 *Copyright (c) 2006 All Binary 
 *All Rights Reserved. 
 *Don't Duplicate or Distributed. 
 *Trade Secret Information 
 *For Internal Use Only 
 *Confidential 
 *Unpublished 
 * 
 *Created By: Travis Berthelot 
 *Date: August 6, 2006 
 * 
 * 
 *Modified By         When       ? 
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

type GDGeographicMap struct {
    RaceTrackGeographicMap
    Map *TiledMap
    AnimationTileIndexArray []int
    StartTimeFrameArray []int64
    CurrentFrameArray []int
    AnimationArray []*MapAnimation
}


func (this *GDGeographicMap) initFields() {
    
    
    
    
    
}


func NewGDGeographicMap(tiledLayerFactoryInterface AllBinaryTiledLayerFactoryInterface, tileLayer *TileLayer, cellTypeIdToGeographicMapCellType []int, map_ *TiledMap, tileSetImage IImage, geographicMapCellTypeFactory IGeographicMapCellTypeFactory, foregroundColor *BasicColor, backgroundColor *BasicColor, debugColor *BasicColor, customMapGeneratorBaseFactory ICustomMapGeneratorBaseFactory) *GDGeographicMap {
tiledLayerFactoryInterface = JavaDesktopDynamic(tiledLayerFactoryInterface)

tileSetImage = JavaDesktopDynamic(tileSetImage)

geographicMapCellTypeFactory = JavaDesktopDynamic(geographicMapCellTypeFactory)

customMapGeneratorBaseFactory = JavaDesktopDynamic(customMapGeneratorBaseFactory)

javaObject := new(GDGeographicMap)
 return JavaInit_NewGDGeographicMap(javaObject, javaObject, tiledLayerFactoryInterface, tileLayer, cellTypeIdToGeographicMapCellType, map_, tileSetImage, geographicMapCellTypeFactory, foregroundColor, backgroundColor, debugColor, customMapGeneratorBaseFactory) }
func JavaInit_NewGDGeographicMap(this *GDGeographicMap, javaSelf any, tiledLayerFactoryInterface AllBinaryTiledLayerFactoryInterface, tileLayer *TileLayer, cellTypeIdToGeographicMapCellType []int, map_ *TiledMap, tileSetImage IImage, geographicMapCellTypeFactory IGeographicMapCellTypeFactory, foregroundColor *BasicColor, backgroundColor *BasicColor, debugColor *BasicColor, customMapGeneratorBaseFactory ICustomMapGeneratorBaseFactory) *GDGeographicMap {
tiledLayerFactoryInterface = JavaDesktopDynamic(tiledLayerFactoryInterface)

tileSetImage = JavaDesktopDynamic(tileSetImage)

geographicMapCellTypeFactory = JavaDesktopDynamic(geographicMapCellTypeFactory)

customMapGeneratorBaseFactory = JavaDesktopDynamic(customMapGeneratorBaseFactory)

    
        JavaInit_NewRaceTrackGeographicMap(&this.RaceTrackGeographicMap, javaSelf, NewRaceTrackInfo(SmallIntegerSingletonFactory_GetInstance().GetAt(tileLayer.GetId()), JavaDesktopString(SmallIntegerSingletonFactory_GetInstance().GetAt(tileLayer.GetId())), NewRaceTrackFrictionProperties(0, 0), foregroundColor, backgroundColor, 0, 0, 0), NewRaceTrackData(SmallIntegerSingletonFactory_GetInstance().GetAt(0), map_.GetTileWidth(), map_.GetTileHeight(), map_.GetTileWidth() / 4, map_.GetTileHeight() / 4, cellTypeIdToGeographicMapCellType, tileLayer.GetMapArray()), tiledLayerFactoryInterface, NewSimpleGeographicMapCellPositionFactory(), NewGeographicMapCellPositionBaseFactory(), geographicMapCellTypeFactory, customMapGeneratorBaseFactory)
        this.initFields()
        this.Map = map_
        var tileList IBasicArrayList = NewBasicArrayListD(); _ = tileList
        this.CreateAnimationTiles(tileList)
        var size int = tileList.Size(); _ = size
        this.AnimationTileIndexArray = make([]int, size)
        this.StartTimeFrameArray = make([]int64, size)
        this.CurrentFrameArray = make([]int, size)
        this.AnimationArray = make([]*MapAnimation, size)
        this.SetAnimations(tileList)
    return this
}


func (this *GDGeographicMap) GetMap() *TiledMap {
        return this.Map
}


func (this *GDGeographicMap) CreateAnimationTiles(tileList IBasicArrayList) {
tileList = JavaDesktopDynamic(tileList)

        var tileSetList IBasicArrayList = this.Map.GetTileSets(); _ = tileSetList
        var size int = tileSetList.Size(); _ = size
        if size > 0 {
            var tileSet *TileSet; _ = tileSet
            var tile ITile; _ = tile
            var animation *MapAnimation; _ = animation
            var tileCount int; _ = tileCount
            for index := int(0); index < size; index++ {
                tileSet = func() *TileSet { value := any(tileSetList.Get(index)); if value == nil { var zero *TileSet; return zero }; return value.(*TileSet) }()
                tileCount = tileSet.GetTilecount()
                for index2 := int(0); index2 < tileCount; index2++ {
                    tile = tileSet.GetTile(index2)
                    animation = tile.GetAnimation()
                    if animation != (*MapAnimation_NULL_ANIMATION_Access()) {
                        tileList.Add(tile)
                    }
                }
            }
        }
}


func (this *GDGeographicMap) SetAnimations(tileList IBasicArrayList) {
tileList = JavaDesktopDynamic(tileList)

        var features *Features = Features_GetInstance(); _ = features
        var openGLFeatureFactory *OpenGLFeatureFactory = OpenGLFeatureFactory_GetInstance(); _ = openGLFeatureFactory
        if features.IsFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.IsFeature(openGLFeatureFactory.OPENGL_3D) {
            return
        }
        var size int = tileList.Size(); _ = size
        var animationTileIndex int; _ = animationTileIndex
        var CREATING_ANIMATION_TILE string = "Creating AnimationTile: "; _ = CREATING_ANIMATION_TILE
        var tile ITile; _ = tile
        var animation *MapAnimation; _ = animation
        var allBinaryJ2METiledLayer *AllBinaryJ2METiledLayer = func() *AllBinaryJ2METiledLayer { value := any(this.GetAllBinaryTiledLayer()); if value == nil { var zero *AllBinaryJ2METiledLayer; return zero }; return value.(*AllBinaryJ2METiledLayer) }(); _ = allBinaryJ2METiledLayer
        var tiledLayer *TiledLayer = allBinaryJ2METiledLayer.GetTiledLayer(); _ = tiledLayer
        for index := int(0); index < size; index++ {
            tile = func() ITile { value := any(tileList.Get(index)); if value == nil { var zero ITile; return zero }; return value.(ITile) }()
            animationTileIndex = tiledLayer.CreateAnimatedTile(tile.GetId())
            this.LogUtil.PutF(CREATING_ANIMATION_TILE + JavaDesktopString(animationTileIndex), this, this.CommonStrings.PROCESS)
            animation = tile.GetAnimation()
            this.AnimationArray[index] = animation
            this.AnimationTileIndexArray[index] = animationTileIndex
            allBinaryJ2METiledLayer.UpdateCells((func() *TileLayer { value := any(this.Map.GetLayer(0)); if value == nil { var zero *TileLayer; return zero }; return value.(*TileLayer) }()).GetMapArray(), (func() *Frame { value := any(animation.GetFrame().Get(0)); if value == nil { var zero *Frame; return zero }; return value.(*Frame) }()).GetTileid(), animationTileIndex)
        }
}


func (this *GDGeographicMap) Update() {
        var features *Features = Features_GetInstance(); _ = features
        var openGLFeatureFactory *OpenGLFeatureFactory = OpenGLFeatureFactory_GetInstance(); _ = openGLFeatureFactory
        if features.IsFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.IsFeature(openGLFeatureFactory.OPENGL_3D) {
            return
        }
        var startTime int64 = GameTickTimeDelayHelperFactory_GetInstance().StartTime; _ = startTime
        var size int = len(this.AnimationArray); _ = size
        var animation *MapAnimation; _ = animation
        var frame *Frame; _ = frame
        var tiledLayer *TiledLayer = (func() *AllBinaryJ2METiledLayer { value := any(this.GetAllBinaryTiledLayer()); if value == nil { var zero *AllBinaryJ2METiledLayer; return zero }; return value.(*AllBinaryJ2METiledLayer) }()).GetTiledLayer(); _ = tiledLayer
        for index := int(0); index < size; index++ {
            animation = func() *MapAnimation { value := any(this.AnimationArray[index]); if value == nil { var zero *MapAnimation; return zero }; return value.(*MapAnimation) }()
            frame = func() *Frame { value := any(animation.GetFrame().Get(this.CurrentFrameArray[index])); if value == nil { var zero *Frame; return zero }; return value.(*Frame) }()
            if startTime - this.StartTimeFrameArray[index] > int64(frame.GetDuration()) {
                this.StartTimeFrameArray[index] = startTime
                tiledLayer.SetAnimatedTile(this.AnimationTileIndexArray[index], frame.GetTileid())
                if this.CurrentFrameArray[index] + 1 < animation.GetFrame().Size() {
                    this.CurrentFrameArray[index]++
                } else {
                    this.CurrentFrameArray[index] = 0
                }
            }
        }
}


func (this *GDGeographicMap) Reset() {
        var allBinaryTiledLayer IAllBinaryTiledLayer = this.GetAllBinaryTiledLayer(); _ = allBinaryTiledLayer
        var lastHeight int = GameTickDisplayInfoSingleton_GetInstance().GetLastHeight(); _ = lastHeight
        var y int = -lastHeight + allBinaryTiledLayer.GetHeight(); _ = y
        allBinaryTiledLayer.SetPosition(0, -y, allBinaryTiledLayer.GetZP())
}


// throws Exception
func (this *GDGeographicMap) GetCellPositionAtXY(x int, y int) IGeographicMapCellPosition {
        var allBinaryTiledLayer IAllBinaryTiledLayer = this.GetAllBinaryTiledLayer(); _ = allBinaryTiledLayer
        return this.RaceTrackGeographicMap.GetCellPositionAtXY(x + allBinaryTiledLayer.GetXP(), y + allBinaryTiledLayer.GetYP())
}


func (this *GDGeographicMap) GetCellPositionAtXYNoThrow(x int, y int) IGeographicMapCellPosition {
        var allBinaryTiledLayer IAllBinaryTiledLayer = this.GetAllBinaryTiledLayer(); _ = allBinaryTiledLayer
        return this.RaceTrackGeographicMap.GetCellPositionAtXYNoThrow(x + allBinaryTiledLayer.GetXP(), y + allBinaryTiledLayer.GetYP())
}

