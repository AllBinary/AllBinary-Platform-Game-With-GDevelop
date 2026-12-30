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

type ScalableProcessor struct {
    ScalableBaseProcessor
}

var ScalableProcessor_Instance *ScalableProcessor = NewScalableProcessor()

func NewScalableProcessor() *ScalableProcessor {
    this := &ScalableProcessor{}
    this.ScalableBaseProcessor = *NewScalableBaseProcessor()
    return this
}


func ScalableProcessor_GetInstance() *ScalableProcessor {
        return ScalableProcessor_Instance
}


func (this *ScalableProcessor) Process(gameLayer IGDGameLayer, initIndexedAnimationInterface IIndexedAnimation) {
        var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
        initIndexedAnimationInterface.SetScale(gdObject.GDObject_().ScaleX, gdObject.GDObject_().ScaleY)
}

