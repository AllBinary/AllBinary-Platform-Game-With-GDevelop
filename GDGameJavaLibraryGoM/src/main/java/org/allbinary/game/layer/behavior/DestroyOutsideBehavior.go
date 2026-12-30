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

type DestroyOutsideBehavior struct {
    GDBehavior
    GdUtil *GDUtil
}


func (this *DestroyOutsideBehavior) initFields() {
    this.GdUtil = GDUtil_GetInstance()
}

func NewDestroyOutsideBehavior() *DestroyOutsideBehavior {
javaObject := new(DestroyOutsideBehavior)
 return JavaInit_NewDestroyOutsideBehavior(javaObject, javaObject) }
func JavaInit_NewDestroyOutsideBehavior(this *DestroyOutsideBehavior, javaSelf any) *DestroyOutsideBehavior {
    
    JavaInit_NewGDBehavior(&this.GDBehavior, javaSelf)
    this.initFields()
    return this
}


func (this *DestroyOutsideBehavior) Process(gameLayerList IBasicArrayList, index int, graphics IGraphics) bool {
gameLayerList = JavaDesktopDynamic(gameLayerList)

graphics = JavaDesktopDynamic(graphics)

        return this.ProcessWith4Arguments(gameLayerList, index, graphics, 0.0)
}


func (this *DestroyOutsideBehavior) ProcessWith4Arguments(gameLayerList IBasicArrayList, index int, graphics IGraphics, border float64) bool {
gameLayerList = JavaDesktopDynamic(gameLayerList)

graphics = JavaDesktopDynamic(graphics)

        return this.ProcessWith6Arguments(gameLayerList, index, graphics, border, this.SceneWindowWidth(), this.SceneWindowHeight())
}


func (this *DestroyOutsideBehavior) ProcessWith6Arguments(gameLayerList IBasicArrayList, index int, graphics IGraphics, border float64, sceneWidth int, sceneHeight int) bool {
gameLayerList = JavaDesktopDynamic(gameLayerList)

graphics = JavaDesktopDynamic(graphics)

        var gameLayer IGDGameLayer = func() IGDGameLayer { value := any(gameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer
        var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
        if gdObject == nil {
            return false
        }
        if float64(gdObject.GDObject_().XP) > float64(sceneWidth + gdObject.WidthValue(graphics)) + border {
            return true
        }
        if float64(gdObject.GDObject_().YP) > float64(sceneHeight + gdObject.HeightValue(graphics)) + border {
            return true
        }
        if float64(gdObject.GDObject_().YP + gdObject.HeightValue(graphics)) < -border {
            return true
        }
        if float64(gdObject.GDObject_().XP + gdObject.WidthValue(graphics)) < -border {
            return true
        }
        return false
}


func (this *DestroyOutsideBehavior) SceneWindowWidth() int {
        return this.GdUtil.SceneWindowWidth()
}


func (this *DestroyOutsideBehavior) SceneWindowHeight() int {
        return this.GdUtil.SceneWindowHeight()
}

