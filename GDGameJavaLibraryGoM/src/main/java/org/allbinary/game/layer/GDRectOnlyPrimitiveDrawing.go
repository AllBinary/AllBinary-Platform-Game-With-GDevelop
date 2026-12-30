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

type GDRectOnlyPrimitiveDrawing struct {
    Animation
    LogUtil *LogUtil
    RectangleFilledAnimation *ARectangleFilledAnimation
    X int
    Y int
}


func (this *GDRectOnlyPrimitiveDrawing) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.RectangleFilledAnimation = NewARectangleFilledAnimation()
    
    
}

func NewGDRectOnlyPrimitiveDrawing() *GDRectOnlyPrimitiveDrawing {
javaObject := new(GDRectOnlyPrimitiveDrawing)
 return JavaInit_NewGDRectOnlyPrimitiveDrawing(javaObject, javaObject) }
func JavaInit_NewGDRectOnlyPrimitiveDrawing(this *GDRectOnlyPrimitiveDrawing, javaSelf any) *GDRectOnlyPrimitiveDrawing {
    
    JavaInit_NewAnimation(&this.Animation, javaSelf)
    this.initFields()
    return this
}


func (this *GDRectOnlyPrimitiveDrawing) NextFrame() {
}


func (this *GDRectOnlyPrimitiveDrawing) AddFillColor(basicColor *BasicColor) {
        this.RectangleFilledAnimation.SetBasicColorP(basicColor)
}


func (this *GDRectOnlyPrimitiveDrawing) AddFillRectangle(x int, y int, x2 int, y2 int) {
        this.RectangleFilledAnimation.X = x
        this.RectangleFilledAnimation.Y = y
        this.RectangleFilledAnimation.SetWidth(x2 - x)
        this.RectangleFilledAnimation.SetHeight(y2 - y)
}


func (this *GDRectOnlyPrimitiveDrawing) PaintXY(graphics IGraphics, x int, y int) {
graphics = JavaDesktopDynamic(graphics)

        this.RectangleFilledAnimation.PaintXY(graphics, this.X, this.Y)
}


func (this *GDRectOnlyPrimitiveDrawing) PaintThreedXYZ(graphics IGraphics, x int, y int, z int) {
graphics = JavaDesktopDynamic(graphics)

}

