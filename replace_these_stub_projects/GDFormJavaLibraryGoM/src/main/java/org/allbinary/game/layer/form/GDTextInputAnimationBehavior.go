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

type GDTextInputAnimationBehavior struct {
    GDItemAnimationBehavior
}

// Implements GDGameLayerItemStateListener



func NewGDTextInputAnimationBehavior() *GDTextInputAnimationBehavior {
javaObject := new(GDTextInputAnimationBehavior)
 return JavaInit_NewGDTextInputAnimationBehavior(javaObject, javaObject) }
func JavaInit_NewGDTextInputAnimationBehavior(this *GDTextInputAnimationBehavior, javaSelf any) *GDTextInputAnimationBehavior {
    
    JavaInit_NewGDItemAnimationBehavior(&this.GDItemAnimationBehavior, javaSelf)
    return this
}


func (this *GDTextInputAnimationBehavior) Init(gdObject IGDObject, animationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface) []IIndexedAnimation {
gdObject = JavaDesktopDynamic(gdObject)

        panic(errors.New(fmt.Sprint()))
}


func (this *GDTextInputAnimationBehavior) SetAnimationArray(animationArray []IIndexedAnimation) {
}


func (this *GDTextInputAnimationBehavior) Add(gameLayer IGDGameLayer) {
gameLayer = JavaDesktopDynamic(gameLayer)

}


func (this *GDTextInputAnimationBehavior) ItemStateChanged(gameLayerAsItem IGDGameLayer) {
gameLayerAsItem = JavaDesktopDynamic(gameLayerAsItem)

}


func (this *GDTextInputAnimationBehavior) OnMotionGestureEvent(motionGestureEvent *MotionGestureEvent) {
}


func (this *GDTextInputAnimationBehavior) KeyPressed(keyCode int) {
}


func (this *GDTextInputAnimationBehavior) SetFocus(hasFocus bool) {
}

