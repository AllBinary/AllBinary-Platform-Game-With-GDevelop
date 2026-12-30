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

type GDPrimitiveDrawingLinesOnlyAnimationFactory struct {
}

// Implements AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface


func NewGDPrimitiveDrawingLinesOnlyAnimationFactory() *GDPrimitiveDrawingLinesOnlyAnimationFactory {
javaObject := new(GDPrimitiveDrawingLinesOnlyAnimationFactory)
 return JavaInit_NewGDPrimitiveDrawingLinesOnlyAnimationFactory(javaObject, javaObject) }
func JavaInit_NewGDPrimitiveDrawingLinesOnlyAnimationFactory(this *GDPrimitiveDrawingLinesOnlyAnimationFactory, javaSelf any) *GDPrimitiveDrawingLinesOnlyAnimationFactory {
    
    return this
}


// throws Exception
func (this *GDPrimitiveDrawingLinesOnlyAnimationFactory) GetInstance(instanceId int) IAnimation {
        return NewGDPrimitiveDrawingLinesOnly()
}


// throws Exception
func (this *GDPrimitiveDrawingLinesOnlyAnimationFactory) GetInstanceAnimation(animationInterface IAnimation) IAnimation {
animationInterface = JavaDesktopDynamic(animationInterface)

        return NewGDPrimitiveDrawingLinesOnly()
}


func (this *GDPrimitiveDrawingLinesOnlyAnimationFactory) SetInitialScale(scaleProperties *ScaleProperties) {
}

