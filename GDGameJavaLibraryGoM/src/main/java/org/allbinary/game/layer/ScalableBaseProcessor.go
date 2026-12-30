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

type ScalableBaseProcessor struct {
}

// The Java class ScalableBaseProcessor has subclasses so its variables are this interface
type IScalableBaseProcessor interface {
    ScalableBaseProcessor_() *ScalableBaseProcessor
    Process(gameLayer IGDGameLayer, initIndexedAnimationInterface IIndexedAnimation)
}

func (this *ScalableBaseProcessor) ScalableBaseProcessor_() *ScalableBaseProcessor {
    return this
}

var ScalableBaseProcessor_Instance IScalableBaseProcessor = NewScalableBaseProcessor()

func NewScalableBaseProcessor() *ScalableBaseProcessor {
    this := &ScalableBaseProcessor{}
    return this
}


func ScalableBaseProcessor_GetInstance() IScalableBaseProcessor {
        return ScalableBaseProcessor_Instance
}


func (this *ScalableBaseProcessor) Process(gameLayer IGDGameLayer, initIndexedAnimationInterface IIndexedAnimation) {
}

