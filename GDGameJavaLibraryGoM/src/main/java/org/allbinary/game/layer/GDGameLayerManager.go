/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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

type GDGameLayerManager struct {
    AllBinaryGameLayerManager
    GeographicMapInterfaceArray []IBasicGeographicMap
    GeographicMapCellTypeArrayField []IGeographicMapCellType
    Layout int
}

// Implements GeographicMapCompositeInterface

var GDGameLayerManager_MAX_LEVEL int = 7

func (this *GDGameLayerManager) initFields() {
    this.GeographicMapInterfaceArray = BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY
    this.GeographicMapCellTypeArrayField = GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY
    this.Layout = 0
}


func NewGDGameLayerManager(backgroundBasicColor *BasicColor, foregroundBasicColor *BasicColor, gameInfo *GameInfo) *GDGameLayerManager {
javaObject := new(GDGameLayerManager)
 return JavaInit_NewGDGameLayerManager(javaObject, javaObject, backgroundBasicColor, foregroundBasicColor, gameInfo) }
func JavaInit_NewGDGameLayerManager(this *GDGameLayerManager, javaSelf any, backgroundBasicColor *BasicColor, foregroundBasicColor *BasicColor, gameInfo *GameInfo) *GDGameLayerManager {
    
        JavaInit_NewAllBinaryGameLayerManager(&this.AllBinaryGameLayerManager, javaSelf, backgroundBasicColor, foregroundBasicColor, gameInfo)
        this.initFields()
    return this
}


// throws Exception
func (this *GDGameLayerManager) Remove(layerInterface IAllBinaryLayer) {
layerInterface = JavaDesktopDynamic(layerInterface)

        if layerInterface == nil {
            this.LogUtil.PutF("Remove: null", this, "remove")
            return
        }
        this.AllBinaryGameLayerManager.Remove(layerInterface)
}


func (this *GDGameLayerManager) GetGeographicMapInterface() []IBasicGeographicMap {
        return this.GeographicMapInterfaceArray
}


func (this *GDGameLayerManager) SetGeographicMapInterface(geographicMapInterfaceArray []IBasicGeographicMap) {
        var commonStrings *CommonStrings = CommonStrings_GetInstance(); _ = commonStrings
        this.LogUtil.PutF(commonStrings.START + JavaDesktopString(this), this, commonStrings.PROCESS)
        this.GeographicMapInterfaceArray = geographicMapInterfaceArray
        this.GeographicMapCellTypeArrayField = make([]IGeographicMapCellType, len(this.GeographicMapInterfaceArray))
        var geographicMapEventHandler *GeographicMapEventHandler = GeographicMapEventHandler_GetInstance(); _ = geographicMapEventHandler
        geographicMapEventHandler.FireEvent()
        geographicMapEventHandler.RemoveAllListeners()
}


func (this *GDGameLayerManager) GeographicMapCellTypeArray() []IGeographicMapCellType {
        return this.GeographicMapCellTypeArrayField
}

