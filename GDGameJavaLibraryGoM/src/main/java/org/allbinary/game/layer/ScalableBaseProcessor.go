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
javaDesktopSelf any

}

// The Java class ScalableBaseProcessor has subclasses so its variables are this interface
type IScalableBaseProcessor interface {
    ScalableBaseProcessor_() *ScalableBaseProcessor
    Process(gameLayer IGDGameLayer, initIndexedAnimationInterface IIndexedAnimation)
}

func (this *ScalableBaseProcessor) ScalableBaseProcessor_() *ScalableBaseProcessor {
    return this
}

var ScalableBaseProcessor_Instance IScalableBaseProcessor 

func NewScalableBaseProcessor() *ScalableBaseProcessor {
javaObject := new(ScalableBaseProcessor)
 return JavaInit_NewScalableBaseProcessor(javaObject, javaObject) }
func JavaInit_NewScalableBaseProcessor(this *ScalableBaseProcessor, javaSelf any) *ScalableBaseProcessor {
this.javaDesktopSelf = javaSelf

ScalableBaseProcessor_EnsureInitialized()

    
    return this
}


func ScalableBaseProcessor_GetInstance() IScalableBaseProcessor {
ScalableBaseProcessor_EnsureInitialized()

        return (*ScalableBaseProcessor_Instance_Access())
}


func (this *ScalableBaseProcessor) Process(gameLayer IGDGameLayer, initIndexedAnimationInterface IIndexedAnimation) {
initIndexedAnimationInterface = JavaDesktopDynamic(initIndexedAnimationInterface)

gameLayer = JavaDesktopDynamic(gameLayer)

}


var ScalableBaseProcessor_classInit JavaClassInit
func ScalableBaseProcessor_EnsureInitialized() {
ScalableBaseProcessor_classInit.Ensure(func() {
ScalableBaseProcessor_Instance = NewScalableBaseProcessor()
})
}
func ScalableBaseProcessor_Instance_Access() *IScalableBaseProcessor { ScalableBaseProcessor_EnsureInitialized(); return &ScalableBaseProcessor_Instance }

func (this *ScalableBaseProcessor) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *ScalableBaseProcessor) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
