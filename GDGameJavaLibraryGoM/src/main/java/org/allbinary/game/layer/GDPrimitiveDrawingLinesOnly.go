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

type GDPrimitiveDrawingLinesOnly struct {
    Animation
    LogUtil *LogUtil
    PointFactory *PointFactory
    NULL_ALLBINARY_LAYER IAllBinaryLayer
    ColorAnimation IAnimation
    LinePathAnimation ILinePathAnimation
    PointList IBasicArrayList
}


func (this *GDPrimitiveDrawingLinesOnly) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.PointFactory = PointFactory_GetInstance()
    this.NULL_ALLBINARY_LAYER = AllBinaryLayer_NULL_ALLBINARY_LAYER
    this.ColorAnimation = NewAnimation()
    this.LinePathAnimation = NewLinePathAnimation()
    this.PointList = NewBasicArrayListD()
}

func NewGDPrimitiveDrawingLinesOnly() *GDPrimitiveDrawingLinesOnly {
javaObject := new(GDPrimitiveDrawingLinesOnly)
 return JavaInit_NewGDPrimitiveDrawingLinesOnly(javaObject, javaObject) }
func JavaInit_NewGDPrimitiveDrawingLinesOnly(this *GDPrimitiveDrawingLinesOnly, javaSelf any) *GDPrimitiveDrawingLinesOnly {
    
    JavaInit_NewAnimation(&this.Animation, javaSelf)
    this.initFields()
    return this
}


func (this *GDPrimitiveDrawingLinesOnly) NextFrame() {
}


func (this *GDPrimitiveDrawingLinesOnly) Clear() {
        this.PointList.Clear()
}


func (this *GDPrimitiveDrawingLinesOnly) AddFillColor(basicColor *BasicColor) {
        this.ColorAnimation.SetBasicColorP(basicColor)
}


func (this *GDPrimitiveDrawingLinesOnly) AddLineV2(x int, y int, x2 int, y2 int, thickness int) {
        this.PointList.Add(this.PointFactory.CreateXY(x, y))
        this.PointList.Add(this.PointFactory.CreateXY(x2, y2))
}


func (this *GDPrimitiveDrawingLinesOnly) PaintXY(graphics IGraphics, x int, y int) {
graphics = JavaDesktopDynamic(graphics)

        this.ColorAnimation.PaintXY(graphics, x, y)
        var size int = this.PointList.Size(); _ = size
        var point IGPoint; _ = point
        var nextPoint IGPoint; _ = nextPoint
        for index := int(1); index < size; index += 2 {
            point = func() IGPoint { value := any(this.PointList.Get(index - 1)); if value == nil { var zero IGPoint; return zero }; return value.(IGPoint) }()
            nextPoint = func() IGPoint { value := any(this.PointList.Get(index)); if value == nil { var zero IGPoint; return zero }; return value.(IGPoint) }()
            this.LinePathAnimation.Paint(graphics, point, nextPoint, this.NULL_ALLBINARY_LAYER)
        }
}


func (this *GDPrimitiveDrawingLinesOnly) PaintThreedXYZ(graphics IGraphics, x int, y int, z int) {
graphics = JavaDesktopDynamic(graphics)

}

