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

type PlacementAllBinaryJ2METiledLayer struct {
    AllBinaryJ2METiledLayer
    ColorArray []int
}


func (this *PlacementAllBinaryJ2METiledLayer) initFields() {
    this.ColorArray = []int{BasicColorFactory_GetInstance().RED.IntValue(), BasicColorFactory_GetInstance().GREEN.IntValue(), BasicColorFactory_GetInstance().YELLOW.IntValue(), BasicColorFactory_GetInstance().BLUE.IntValue()}
}


func NewPlacementAllBinaryJ2METiledLayer(dataId int, tiledLayer *TiledLayer, i_Map2DArray [][]int, debugColor int) *PlacementAllBinaryJ2METiledLayer {
javaObject := new(PlacementAllBinaryJ2METiledLayer)
 return JavaInit_NewPlacementAllBinaryJ2METiledLayer(javaObject, javaObject, dataId, tiledLayer, i_Map2DArray, debugColor) }
func JavaInit_NewPlacementAllBinaryJ2METiledLayer(this *PlacementAllBinaryJ2METiledLayer, javaSelf any, dataId int, tiledLayer *TiledLayer, i_Map2DArray [][]int, debugColor int) *PlacementAllBinaryJ2METiledLayer {
    
        JavaInit_NewAllBinaryJ2METiledLayer(&this.AllBinaryJ2METiledLayer, javaSelf, dataId, tiledLayer, i_Map2DArray, debugColor)
        this.initFields()
    return this
}


func (this *PlacementAllBinaryJ2METiledLayer) SetPosition(x int, y int, z int) {
        this.AllBinaryJ2METiledLayer.SetPosition(x, y, z)
}


func (this *PlacementAllBinaryJ2METiledLayer) Paint(graphics IGraphics) {
graphics = JavaDesktopDynamic(graphics)

        this.AllBinaryJ2METiledLayer.Paint(graphics)
}


func (this *PlacementAllBinaryJ2METiledLayer) PaintPlacementDebug(graphics IGraphics) {
graphics = JavaDesktopDynamic(graphics)

}

