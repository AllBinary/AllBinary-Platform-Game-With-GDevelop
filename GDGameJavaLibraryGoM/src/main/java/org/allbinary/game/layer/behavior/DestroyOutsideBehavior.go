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
    this := &DestroyOutsideBehavior{}
    this.GDBehavior = *NewGDBehavior()
    this.initFields()
    return this
}


func (this *DestroyOutsideBehavior) Process_1(gameLayerList IBasicArrayList, index int, graphics IGraphics) bool {
        return this.Process(gameLayerList, index, graphics, 0.0)
}

// Java overloads of DestroyOutsideBehavior.process
func (this *DestroyOutsideBehavior) Process(args ...any) bool {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 3 && Java_IsArg[IBasicArrayList](args[0], pass) && Java_IsArg[int](args[1], pass) && Java_IsArg[IGraphics](args[2], pass) {
            return this.Process_1(Java_Arg[IBasicArrayList](args[0]), Java_Arg[int](args[1]), Java_Arg[IGraphics](args[2]))
        }
        if len(args) == 4 && Java_IsArg[IBasicArrayList](args[0], pass) && Java_IsArg[int](args[1], pass) && Java_IsArg[IGraphics](args[2], pass) && Java_IsArg[float64](args[3], pass) {
            return this.Process_2(Java_Arg[IBasicArrayList](args[0]), Java_Arg[int](args[1]), Java_Arg[IGraphics](args[2]), Java_Arg[float64](args[3]))
        }
        if len(args) == 6 && Java_IsArg[IBasicArrayList](args[0], pass) && Java_IsArg[int](args[1], pass) && Java_IsArg[IGraphics](args[2], pass) && Java_IsArg[float64](args[3], pass) && Java_IsArg[int](args[4], pass) && Java_IsArg[int](args[5], pass) {
            return this.Process_3(Java_Arg[IBasicArrayList](args[0]), Java_Arg[int](args[1]), Java_Arg[IGraphics](args[2]), Java_Arg[float64](args[3]), Java_Arg[int](args[4]), Java_Arg[int](args[5]))
        }
    }
    panic("No Java overload of DestroyOutsideBehavior.process for the arguments")
}


func (this *DestroyOutsideBehavior) Process_2(gameLayerList IBasicArrayList, index int, graphics IGraphics, border float64) bool {
        return this.Process(gameLayerList, index, graphics, border, this.SceneWindowWidth(), this.SceneWindowHeight())
}


func (this *DestroyOutsideBehavior) Process_3(gameLayerList IBasicArrayList, index int, graphics IGraphics, border float64, sceneWidth int, sceneHeight int) bool {
        var gameLayer IGDGameLayer = func() IGDGameLayer { value := any(gameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer
        var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
        if gdObject == nil {
            return false
        }
        if float64(gdObject.GDObject_().XP) > float64(sceneWidth + gdObject.Width(graphics)) + border {
            return true
        }
        if float64(gdObject.GDObject_().YP) > float64(sceneHeight + gdObject.Height(graphics)) + border {
            return true
        }
        if float64(gdObject.GDObject_().YP + gdObject.Height(graphics)) < -border {
            return true
        }
        if float64(gdObject.GDObject_().XP + gdObject.Width(graphics)) < -border {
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

