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

type GDPrimitiveDrawingAnimationFactory struct {
    ClearBetweenFrames bool
    Absolute bool
    Filled bool
    OutlineSize int
    OutlineColor int
    FillColor int
}

// Implements AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface


func (this *GDPrimitiveDrawingAnimationFactory) initFields() {
    
    
    
    
    
    
}




// Java overloads of new GDPrimitiveDrawingAnimationFactory
func NewGDPrimitiveDrawingAnimationFactory(args ...any) *GDPrimitiveDrawingAnimationFactory {
javaObject := new(GDPrimitiveDrawingAnimationFactory)
 return JavaInit_NewGDPrimitiveDrawingAnimationFactory(javaObject, javaObject, args...) }
func JavaInit_NewGDPrimitiveDrawingAnimationFactory(this *GDPrimitiveDrawingAnimationFactory, javaSelf any, args ...any) *GDPrimitiveDrawingAnimationFactory {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return JavaInit_NewGDPrimitiveDrawingAnimationFactory_1(this, javaSelf)
        }
        if len(args) == 5 && Java_IsArg[bool](args[0], pass) && Java_IsArg[bool](args[1], pass) && Java_IsArg[int](args[2], pass) && Java_IsArg[int](args[3], pass) && Java_IsArg[int](args[4], pass) {
            return JavaInit_NewGDPrimitiveDrawingAnimationFactory_2(this, javaSelf, Java_Arg[bool](args[0]), Java_Arg[bool](args[1]), Java_Arg[int](args[2]), Java_Arg[int](args[3]), Java_Arg[int](args[4]))
        }
        if len(args) == 6 && Java_IsArg[bool](args[0], pass) && Java_IsArg[bool](args[1], pass) && Java_IsArg[int](args[2], pass) && Java_IsArg[int](args[3], pass) && Java_IsArg[int](args[4], pass) && Java_IsArg[bool](args[5], pass) {
            return JavaInit_NewGDPrimitiveDrawingAnimationFactory_3(this, javaSelf, Java_Arg[bool](args[0]), Java_Arg[bool](args[1]), Java_Arg[int](args[2]), Java_Arg[int](args[3]), Java_Arg[int](args[4]), Java_Arg[bool](args[5]))
        }
    }
    panic("No Java overload of new GDPrimitiveDrawingAnimationFactory for the arguments")
}
func NewGDPrimitiveDrawingAnimationFactory_1() *GDPrimitiveDrawingAnimationFactory {
javaObject := new(GDPrimitiveDrawingAnimationFactory)
 return JavaInit_NewGDPrimitiveDrawingAnimationFactory_1(javaObject, javaObject) }
func JavaInit_NewGDPrimitiveDrawingAnimationFactory_1(this *GDPrimitiveDrawingAnimationFactory, javaSelf any) *GDPrimitiveDrawingAnimationFactory {
    
        JavaInit_NewGDPrimitiveDrawingAnimationFactory(this, javaSelf, false, true, 1, 0, 0xffffff)
    return this
}


func NewGDPrimitiveDrawingAnimationFactory_2(absolute bool, filled bool, outlineSize int, outlineColor int, fillColor int) *GDPrimitiveDrawingAnimationFactory {
javaObject := new(GDPrimitiveDrawingAnimationFactory)
 return JavaInit_NewGDPrimitiveDrawingAnimationFactory_2(javaObject, javaObject, absolute, filled, outlineSize, outlineColor, fillColor) }
func JavaInit_NewGDPrimitiveDrawingAnimationFactory_2(this *GDPrimitiveDrawingAnimationFactory, javaSelf any, absolute bool, filled bool, outlineSize int, outlineColor int, fillColor int) *GDPrimitiveDrawingAnimationFactory {
    
        JavaInit_NewGDPrimitiveDrawingAnimationFactory(this, javaSelf, absolute, filled, outlineSize, outlineColor, fillColor, true)
    return this
}


func NewGDPrimitiveDrawingAnimationFactory_3(absolute bool, filled bool, outlineSize int, outlineColor int, fillColor int, clearBetweenFrames bool) *GDPrimitiveDrawingAnimationFactory {
javaObject := new(GDPrimitiveDrawingAnimationFactory)
 return JavaInit_NewGDPrimitiveDrawingAnimationFactory_3(javaObject, javaObject, absolute, filled, outlineSize, outlineColor, fillColor, clearBetweenFrames) }
func JavaInit_NewGDPrimitiveDrawingAnimationFactory_3(this *GDPrimitiveDrawingAnimationFactory, javaSelf any, absolute bool, filled bool, outlineSize int, outlineColor int, fillColor int, clearBetweenFrames bool) *GDPrimitiveDrawingAnimationFactory {
    
    this.initFields()
        this.ClearBetweenFrames = clearBetweenFrames
        this.Absolute = absolute
        this.Filled = filled
        this.OutlineSize = max(0, outlineSize)
        this.OutlineColor = outlineColor
        this.FillColor = fillColor
    return this
}


func (this *GDPrimitiveDrawingAnimationFactory) Drawing() *GDPrimitiveDrawing {
        var drawing *GDPrimitiveDrawing = NewGDPrimitiveDrawing(); _ = drawing
        drawing.ClearBetweenFrames = this.ClearBetweenFrames
        drawing.Absolute = this.Absolute
        drawing.Filled = this.Filled
        drawing.OutlineSize = this.OutlineSize
        drawing.Color(false, this.OutlineColor)
        drawing.Color(true, this.FillColor)
        return drawing
}


// throws Exception
func (this *GDPrimitiveDrawingAnimationFactory) GetInstance(instanceId int) IAnimation {
        return this.Drawing()
}


// throws Exception
func (this *GDPrimitiveDrawingAnimationFactory) GetInstanceAnimation(animationInterface IAnimation) IAnimation {
animationInterface = JavaDesktopDynamic(animationInterface)

        return this.Drawing()
}


func (this *GDPrimitiveDrawingAnimationFactory) SetInitialScale(scaleProperties *ScaleProperties) {
}

