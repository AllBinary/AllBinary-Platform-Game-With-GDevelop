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

type PathFindingBehavior struct {
    GDBehavior
}

var PathFindingBehavior_Instance *PathFindingBehavior = NewPathFindingBehavior()


func PathFindingBehavior_GetInstance() *PathFindingBehavior {
        return PathFindingBehavior_Instance
}


func NewPathFindingBehavior() *PathFindingBehavior {
    this := &PathFindingBehavior{}
    this.GDBehavior = *NewGDBehavior()
    return this
}


func (this *PathFindingBehavior) Process(gameLayerList IBasicArrayList, index int, graphics IGraphics) bool {
        var gameLayer IGDGameLayer = func() IGDGameLayer { value := any(gameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer
        var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
        if gdObject == nil {
            return false
        }
        return false
}


// throws Exception
func (this *PathFindingBehavior) SetTarget(sourceGameLayer IGDGameLayer, targetGameLayer IGDGameLayer, x int, y int) {
        targetGameLayer.SetAllBinaryGameLayerManager(sourceGameLayer.GDGameLayer_().AllBinaryGameLayerManagerP)
        var pathFindingLayerInterface PathFindingLayerInterface = (func() PathFindingLayerInterface { value := any(sourceGameLayer); if value == nil { var zero PathFindingLayerInterface; return zero }; return value.(PathFindingLayerInterface) }()); _ = pathFindingLayerInterface
        pathFindingLayerInterface.SetTarget(func() PathFindingLayerInterface { value := any(targetGameLayer); if value == nil { var zero PathFindingLayerInterface; return zero }; return value.(PathFindingLayerInterface) }())
}

