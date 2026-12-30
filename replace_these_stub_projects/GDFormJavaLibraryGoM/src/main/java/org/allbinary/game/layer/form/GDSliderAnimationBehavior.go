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

type GDSliderAnimationBehavior struct {
    GDItemAnimationBehavior
}

// Implements GDGameLayerItemStateListener



func NewGDSliderAnimationBehavior() *GDSliderAnimationBehavior {
javaObject := new(GDSliderAnimationBehavior)
 return JavaInit_NewGDSliderAnimationBehavior(javaObject, javaObject) }
func JavaInit_NewGDSliderAnimationBehavior(this *GDSliderAnimationBehavior, javaSelf any) *GDSliderAnimationBehavior {
    
    JavaInit_NewGDItemAnimationBehavior(&this.GDItemAnimationBehavior, javaSelf)
    return this
}


func (this *GDSliderAnimationBehavior) Init(gdObject IGDObject, animationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface) []IIndexedAnimation {
gdObject = JavaDesktopDynamic(gdObject)

        panic(errors.New(fmt.Sprint()))
}


func (this *GDSliderAnimationBehavior) SetAnimationArray(animationArray []IIndexedAnimation) {
}


func (this *GDSliderAnimationBehavior) SetValue(value int) {
}


func (this *GDSliderAnimationBehavior) Add(gameLayer IGDGameLayer) {
gameLayer = JavaDesktopDynamic(gameLayer)

}


func (this *GDSliderAnimationBehavior) ItemStateChanged(gameLayerAsItem IGDGameLayer) {
gameLayerAsItem = JavaDesktopDynamic(gameLayerAsItem)

}


func (this *GDSliderAnimationBehavior) Value() int {
        panic(errors.New(fmt.Sprint()))
}

