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

type GDSpecialAnimation struct {
javaDesktopSelf any

    SpecialAnimation
}

// The Java class GDSpecialAnimation has subclasses so its variables are this interface
type IGDSpecialAnimation interface {
    ISpecialAnimation
    GDSpecialAnimation_() *GDSpecialAnimation
    GetGlobals() IGDSceneGlobals
}

func (this *GDSpecialAnimation) GDSpecialAnimation_() *GDSpecialAnimation {
    return this
}



func NewGDSpecialAnimation() *GDSpecialAnimation {
javaObject := new(GDSpecialAnimation)
 return JavaInit_NewGDSpecialAnimation(javaObject, javaObject) }
func JavaInit_NewGDSpecialAnimation(this *GDSpecialAnimation, javaSelf any) *GDSpecialAnimation {
this.javaDesktopSelf = javaSelf

    
        JavaInit_NewSpecialAnimation(&this.SpecialAnimation, javaSelf, AnimationBehavior_GetInstance())
    return this
}


func (this *GDSpecialAnimation) GetGlobals() IGDSceneGlobals {
        panic(errors.New(fmt.Sprint()))
}


func (this *GDSpecialAnimation) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *GDSpecialAnimation) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
