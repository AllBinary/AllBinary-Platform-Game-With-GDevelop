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

type GDRectOnlyPrimitiveDrawingAnimationFactory struct {
}

// Implements AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface


func NewGDRectOnlyPrimitiveDrawingAnimationFactory() *GDRectOnlyPrimitiveDrawingAnimationFactory {
javaObject := new(GDRectOnlyPrimitiveDrawingAnimationFactory)
 return JavaInit_NewGDRectOnlyPrimitiveDrawingAnimationFactory(javaObject, javaObject) }
func JavaInit_NewGDRectOnlyPrimitiveDrawingAnimationFactory(this *GDRectOnlyPrimitiveDrawingAnimationFactory, javaSelf any) *GDRectOnlyPrimitiveDrawingAnimationFactory {
    
    return this
}


// throws Exception
func (this *GDRectOnlyPrimitiveDrawingAnimationFactory) GetInstance(instanceId int) IAnimation {
        return NewGDRectOnlyPrimitiveDrawing()
}


// throws Exception
func (this *GDRectOnlyPrimitiveDrawingAnimationFactory) GetInstanceAnimation(animationInterface IAnimation) IAnimation {
animationInterface = JavaDesktopDynamic(animationInterface)

        return NewGDRectOnlyPrimitiveDrawing()
}


func (this *GDRectOnlyPrimitiveDrawingAnimationFactory) SetInitialScale(scaleProperties *ScaleProperties) {
}

