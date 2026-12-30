/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

type GDTiledLayerFactory struct {
    TileLayer *TileLayer
    Map *TiledMap
    TileSetImage IImage
    DebugColor *BasicColor
    UseAsMiniAllBinaryTiledLayerLateInit IAllBinaryTiledLayer
}

// Implements AllBinaryTiledLayerFactoryInterface


func (this *GDTiledLayerFactory) initFields() {
    
    
    
    
    
}


func NewGDTiledLayerFactory(tileLayer *TileLayer, cellTypeIdToGeographicMapCellType []int, map_ *TiledMap, tileSetImage IImage, debugColor *BasicColor) *GDTiledLayerFactory {
tileSetImage = JavaDesktopDynamic(tileSetImage)

javaObject := new(GDTiledLayerFactory)
 return JavaInit_NewGDTiledLayerFactory(javaObject, javaObject, tileLayer, cellTypeIdToGeographicMapCellType, map_, tileSetImage, debugColor) }
func JavaInit_NewGDTiledLayerFactory(this *GDTiledLayerFactory, javaSelf any, tileLayer *TileLayer, cellTypeIdToGeographicMapCellType []int, map_ *TiledMap, tileSetImage IImage, debugColor *BasicColor) *GDTiledLayerFactory {
tileSetImage = JavaDesktopDynamic(tileSetImage)

    
    this.initFields()
        this.TileLayer = tileLayer
        this.Map = map_
        this.TileSetImage = tileSetImage
        this.DebugColor = debugColor
    return this
}


// throws Exception
func (this *GDTiledLayerFactory) GetInstance(raceTrackInfo *RaceTrackInfo, raceTrackData IRaceTrackData) IAllBinaryTiledLayer {
raceTrackData = JavaDesktopDynamic(raceTrackData)

        this.UseAsMiniAllBinaryTiledLayerLateInit = NewPlacementAllBinaryJ2METiledLayer(SmallIntegerSingletonFactory_GetInstance().GetAt(-1), NewTiledLayer(this.Map.GetWidth(), this.Map.GetHeight(), this.TileSetImage, int((this.Map.GetTileWidth())), int((this.Map.GetTileHeight()))), this.TileLayer.GetMapArray(), this.DebugColor.IntValue())
        return this.UseAsMiniAllBinaryTiledLayerLateInit
}


// throws Exception
func (this *GDTiledLayerFactory) GetMiniInstance(raceTrackData IRaceTrackData) IAllBinaryTiledLayer {
raceTrackData = JavaDesktopDynamic(raceTrackData)

        return this.UseAsMiniAllBinaryTiledLayerLateInit
}

