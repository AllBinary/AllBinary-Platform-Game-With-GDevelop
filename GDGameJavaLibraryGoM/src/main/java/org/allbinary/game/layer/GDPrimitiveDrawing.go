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

type GDPrimitiveDrawing struct {
    Animation
    LogUtil *LogUtil
    AnimationListArray []IBasicArrayList
    CircularIndexUtil *CircularIndexUtil
    ColorAnimationInUseList IBasicArrayList
    ColorAnimationCacheList IBasicArrayList
    ARetangleFilledAnimationInUseList IBasicArrayList
    ARetangleFilledAnimationCacheList IBasicArrayList
    AnimationList IBasicArrayList
    Composite []int
    Fill int
    Outline int
    ClearBetweenFrames bool
    Strokes *ArrayList
    StrokeIndex int
    NextStroke int
    Absolute bool
    Filled bool
    FillOpacity int
    OutlineSize int
    OutlineOpacity int
}


func (this *GDPrimitiveDrawing) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.AnimationListArray = []IBasicArrayList{NewBasicArrayListD(), NewBasicArrayListD(), NewBasicArrayListD(), NewBasicArrayListD(), NewBasicArrayListD(), NewBasicArrayListD(), NewBasicArrayListD(), NewBasicArrayListD(), NewBasicArrayListD()}
    this.CircularIndexUtil = CircularIndexUtil_CreateInstance(len(this.AnimationListArray))
    this.ColorAnimationInUseList = NewBasicArrayListD()
    this.ColorAnimationCacheList = NewBasicArrayListD()
    this.ARetangleFilledAnimationInUseList = NewBasicArrayListD()
    this.ARetangleFilledAnimationCacheList = NewBasicArrayListD()
    this.AnimationList = this.AnimationListArray[len(this.AnimationListArray) - 1]
    this.Composite = make([]int, 0)
    this.Fill = 0xffffff
    
    this.ClearBetweenFrames = true
    this.Strokes = NewArrayList()
    
    
    
    this.Filled = true
    this.FillOpacity = 255
    this.OutlineSize = 1
    this.OutlineOpacity = 255
}

func NewGDPrimitiveDrawing() *GDPrimitiveDrawing {
javaObject := new(GDPrimitiveDrawing)
 return JavaInit_NewGDPrimitiveDrawing(javaObject, javaObject) }
func JavaInit_NewGDPrimitiveDrawing(this *GDPrimitiveDrawing, javaSelf any) *GDPrimitiveDrawing {
    
    JavaInit_NewAnimation(&this.Animation, javaSelf)
    this.initFields()
    return this
}


func GDPrimitiveDrawing_Over(foreground int, background int) int {
        var front int = int(uint32(foreground) >> (24)); _ = front
        var back int = (int(uint32(background) >> (24))) * (255 - front) / 255; _ = back
        if back == 0 {
            return foreground
        }
        var alpha int = front + back; _ = alpha
        var result int = alpha << 24; _ = result
        for shift := int(0); shift <= 16; shift += 8 {
            var channel int = ((foreground >> shift & 255) * front + (background >> shift & 255) * back) / alpha; _ = channel
            result |= channel << shift
        }
        return result
}


func (this *GDPrimitiveDrawing) PaintStrokes(graphics IGraphics, list IBasicArrayList, start int, x int, y int) int {
graphics = JavaDesktopDynamic(graphics)

list = JavaDesktopDynamic(list)

        var end int = start; _ = end
        var left int = Integer_MAX_VALUE; _ = left
        var top int = Integer_MAX_VALUE; _ = top
        var right int = Integer_MIN_VALUE; _ = right
        var bottom int = Integer_MIN_VALUE; _ = bottom
        for end < list.Size() && func() bool { _, ok := any(list.Get(end)).(*Stroke); return ok }() {
            var stroke *Stroke = func() *Stroke { value := any(list.Get(end)); if value == nil { var zero *Stroke; return zero }; return value.(*Stroke) }(); _ = stroke
            if stroke.Rectangle || stroke.OutlineAlpha < 255 || (stroke.Opacity == 255 && this.ClearBetweenFrames) || stroke.Thickness > 0 || stroke.Fill < 0 {
                break
            }
            var radius int = func() int { if stroke.Circle { return stroke.Size }; return (stroke.Size + 1) / 2 }(); _ = radius
            var bx int = func() int { if stroke.Circle { return stroke.X1 }; return stroke.X2 }(); _ = bx
            var by int = func() int { if stroke.Circle { return stroke.Y1 }; return stroke.Y2 }(); _ = by
            left = min(left, x + min(stroke.X1, bx) - radius)
            right = max(right, x + max(stroke.X1, bx) + radius + 1)
            top = min(top, y + min(stroke.Y1, by) - radius)
            bottom = max(bottom, y + max(stroke.Y1, by) + radius + 1)
            end++
        }
        if end <= start + 1 {
            return start
        }
        left = max(left, graphics.GetClipX())
        top = max(top, graphics.GetClipY())
        right = min(right, graphics.GetClipX() + graphics.GetClipWidth())
        bottom = min(bottom, graphics.GetClipY() + graphics.GetClipHeight())
        var width int = right - left; _ = width
        var height int = bottom - top; _ = height
        if width <= 0 || height <= 0 {
            return end
        }
        if len(this.Composite) < width * height {
            this.Composite = make([]int, width * height)
        }
        Arrays_Fill(this.Composite, 0, width * height, 0)
        for i := int(start); i < end; i++ {
            var stroke *Stroke = func() *Stroke { value := any(list.Get(i)); if value == nil { var zero *Stroke; return zero }; return value.(*Stroke) }(); _ = stroke
            stroke.Raster(this.Composite, left, top, width, height, x, y)
        }
        graphics.DrawRGB(this.Composite, 0, width, left, top, width, height, true)
        return end
}


func (this *GDPrimitiveDrawing) DrawBand(x []int, upper []int, lower []int) {
        if len(x) < 2 || len(x) != len(upper) || len(x) != len(lower) {
            return
        }
        this.AnimationListArray[this.CircularIndexUtil.GetIndex()].Add(NewBand(x, upper, lower, this))
}


func (this *GDPrimitiveDrawing) ClearShapes() {
        this.AnimationListArray[this.CircularIndexUtil.GetIndex()].Clear()
        this.StrokeIndex = this.NextStroke
}


func (this *GDPrimitiveDrawing) Rectangle(x int, y int, x2 int, y2 int) {
        this.Draw(false, x, y, x2, y2, 1)
        func() *Stroke { value := any(this.Strokes.Get(this.StrokeIndex - 2)); if value == nil { var zero *Stroke; return zero }; return value.(*Stroke) }().Rectangle = true
}


func (this *GDPrimitiveDrawing) Color(changeFill bool, value int) {
        if changeFill {
            this.Fill = value
        } else {
            this.Outline = value
        }
}


func (this *GDPrimitiveDrawing) Draw(circle bool, x int, y int, endX int, endY int, size int) {
        for this.Strokes.Size() <= this.StrokeIndex {
            this.Strokes.Add(NewStroke())
        }
        var stroke *Stroke = func() *Stroke { value := any(this.Strokes.Get(this.StrokeIndex)); if value == nil { var zero *Stroke; return zero }; return value.(*Stroke) }(); _ = stroke
        this.StrokeIndex += 2
        stroke.Circle = circle
        stroke.Rectangle = false
        stroke.OutlineAlpha = this.OutlineOpacity
        stroke.X1 = x
        stroke.Y1 = y
        stroke.X2 = endX
        stroke.Y2 = endY
        stroke.Size = max(1, size)
        stroke.Fill = func() int { if this.Filled { return this.Fill }; return -1 }()
        stroke.Opacity = this.FillOpacity
        stroke.Outline = this.Outline
        stroke.Thickness = this.OutlineSize
        this.AnimationListArray[this.CircularIndexUtil.GetIndex()].Add(stroke)
}


func (this *GDPrimitiveDrawing) NextFrame() {
        if !this.ClearBetweenFrames {
            this.AnimationList = this.AnimationListArray[this.CircularIndexUtil.GetIndex()]
            return
        }
        this.NextStroke ^= 1
        this.StrokeIndex = this.NextStroke
        this.AnimationList = this.AnimationListArray[this.CircularIndexUtil.GetIndex()]
        this.CircularIndexUtil.Next()
        this.AnimationListArray[this.CircularIndexUtil.GetIndex()].Clear()
        this.ColorAnimationCacheList.AddAllList(this.ColorAnimationInUseList)
        this.ColorAnimationInUseList.Clear()
        this.ARetangleFilledAnimationCacheList.AddAllList(this.ARetangleFilledAnimationInUseList)
        this.ARetangleFilledAnimationInUseList.Clear()
}


func (this *GDPrimitiveDrawing) AddFillColor(basicColor *BasicColor) {
        if this.ColorAnimationCacheList.Size() == 0 {
            var colorAnimation IAnimation = NewAnimation(); _ = colorAnimation
            colorAnimation.SetBasicColorP(basicColor)
            this.AnimationListArray[this.CircularIndexUtil.GetIndex()].Add(colorAnimation)
            this.ColorAnimationInUseList.Add(colorAnimation)
        } else {
            var colorAnimation IAnimation = func() IAnimation { value := any(this.ColorAnimationCacheList.RemoveAt(this.ColorAnimationCacheList.Size() - 1)); if value == nil { var zero IAnimation; return zero }; return value.(IAnimation) }(); _ = colorAnimation
            colorAnimation.SetBasicColorP(basicColor)
            this.AnimationListArray[this.CircularIndexUtil.GetIndex()].Add(colorAnimation)
            this.ColorAnimationInUseList.Add(colorAnimation)
        }
}


func (this *GDPrimitiveDrawing) AddFillRectangle(x int, y int, x2 int, y2 int) {
        if this.ARetangleFilledAnimationCacheList.Size() == 0 {
            var rectangleFilledAnimation *ARectangleFilledAnimation = NewARectangleFilledAnimation(); _ = rectangleFilledAnimation
            rectangleFilledAnimation.X = x
            rectangleFilledAnimation.Y = y
            rectangleFilledAnimation.SetWidth(x2 - x)
            rectangleFilledAnimation.SetHeight(y2 - y)
            this.AnimationListArray[this.CircularIndexUtil.GetIndex()].Add(rectangleFilledAnimation)
            this.ARetangleFilledAnimationInUseList.Add(rectangleFilledAnimation)
        } else {
            var rectangleFilledAnimation *ARectangleFilledAnimation = func() *ARectangleFilledAnimation { value := any(this.ARetangleFilledAnimationCacheList.RemoveAt(this.ARetangleFilledAnimationCacheList.Size() - 1)); if value == nil { var zero *ARectangleFilledAnimation; return zero }; return value.(*ARectangleFilledAnimation) }(); _ = rectangleFilledAnimation
            rectangleFilledAnimation.X = x
            rectangleFilledAnimation.Y = y
            rectangleFilledAnimation.SetWidth(x2 - x)
            rectangleFilledAnimation.SetHeight(y2 - y)
            this.AnimationListArray[this.CircularIndexUtil.GetIndex()].Add(rectangleFilledAnimation)
            this.ARetangleFilledAnimationInUseList.Add(rectangleFilledAnimation)
        }
}


func (this *GDPrimitiveDrawing) PaintXY(graphics IGraphics, x int, y int) {
graphics = JavaDesktopDynamic(graphics)

        var animationList IBasicArrayList = this.AnimationList; _ = animationList
        var size int = animationList.Size(); _ = size
        for index := int(0); index < size; index++ {
            if func() bool { _, ok := any(animationList.Get(index)).(*Stroke); return ok }() {
                var end int = this.PaintStrokes(graphics, animationList, index, x, y); _ = end
                if end > index {
                    index = end - 1
                    continue
                }
            }
            (func() IAnimation { value := any(animationList.Get(index)); if value == nil { var zero IAnimation; return zero }; return value.(IAnimation) }()).PaintXY(graphics, x, y)
        }
}


func (this *GDPrimitiveDrawing) PaintThreedXYZ(graphics IGraphics, x int, y int, z int) {
graphics = JavaDesktopDynamic(graphics)

        var animationList IBasicArrayList = this.AnimationList; _ = animationList
        var size int = animationList.Size(); _ = size
        var animation IAnimation; _ = animation
        for index := int(0); index < size; index++ {
            animation = func() IAnimation { value := any(animationList.Get(index)); if value == nil { var zero IAnimation; return zero }; return value.(IAnimation) }()
            animation.PaintThreedXYZ(graphics, x, y, z)
        }
}

type Stroke struct {
    Animation
    X1 int
    Y1 int
    X2 int
    Y2 int
    Size int
    Fill int
    Outline int
    Thickness int
    Opacity int
    Circle bool
    Rectangle bool
    OutlineAlpha int
    Pixels []int
}


func (this *Stroke) initFields() {
        
        
        
        
        
        
        
        
        
        
        
        
        this.Pixels = make([]int, 0)
}

func NewStroke() *Stroke {
javaObject := new(Stroke)
 return JavaInit_NewStroke(javaObject, javaObject) }
func JavaInit_NewStroke(this *Stroke, javaSelf any) *Stroke {
    
    JavaInit_NewAnimation(&this.Animation, javaSelf)
    this.initFields()
    return this
}
    

    func (this *Stroke) PaintWithOutline(graphics IGraphics, ax int, ay int, bx int, by int) {
graphics = JavaDesktopDynamic(graphics)

            var sizeRadius float64 = func() float64 { if this.Rectangle { return 0.0 }; return (func() float64 { if this.Circle { return float64(this.Size) }; return float64(this.Size) * 0.5 }()) }(); _ = sizeRadius
            var extent int = int(math.Ceil(float64(sizeRadius))) + this.Thickness; _ = extent
            var minX int = min(ax, bx); _ = minX
            var minY int = min(ay, by); _ = minY
            var maxX int = max(ax, bx); _ = maxX
            var maxY int = max(ay, by); _ = maxY
            var left int = max(graphics.GetClipX(), minX - extent); _ = left
            var top int = max(graphics.GetClipY(), minY - extent); _ = top
            var right int = min(graphics.GetClipX() + graphics.GetClipWidth(), maxX + extent + 1); _ = right
            var bottom int = min(graphics.GetClipY() + graphics.GetClipHeight(), maxY + extent + 1); _ = bottom
            var width int = right - left; _ = width
            var height int = bottom - top; _ = height
            if width <= 0 || height <= 0 {
                return
            }
            if len(this.Pixels) < width * height {
                this.Pixels = make([]int, width * height)
            }
            var inside int = func() int { if this.Fill < 0 { return 0 }; return (this.Opacity << 24) | (this.Fill & 0xffffff) }(); _ = inside
            var outside int = func() int { if this.Outline < 0 { return 0 }; return (this.OutlineAlpha << 24) | (this.Outline & 0xffffff) }(); _ = outside
            var dx float64 = float64(bx - ax); _ = dx
            var dy float64 = float64(by - ay); _ = dy
            var length float64 = dx * dx + dy * dy; _ = length
            var edge float64 = sizeRadius + float64(this.Thickness); _ = edge
            var index int = 0; _ = index
            for row := int(top); row < bottom; row++ {
                for col := int(left); col < right; col++ {
                    if this.Rectangle {
                        var distance int = max(max(minX - col, col - maxX + 1), max(minY - row, row - maxY + 1)); _ = distance
                        this.Pixels[Java_PostIncrement(&index)] = func() int { if distance <= 0 { return inside }; return func() int { if distance <= this.Thickness { return outside }; return 0 }() }()
                    } else {
                        var s float64 = func() float64 { if length == 0.0 { return 0.0 }; return min(1.0, max(0.0, (float64((col - ax)) * dx + float64((row - ay)) * dy) / length)) }(); _ = s
                        var x float64 = float64(col - ax) - s * dx; _ = x
                        var y float64 = float64(row - ay) - s * dy; _ = y
                        var square float64 = x * x + y * y; _ = square
                        this.Pixels[Java_PostIncrement(&index)] = func() int { if square <= sizeRadius * sizeRadius { return inside }; return func() int { if square <= edge * edge { return outside }; return 0 }() }()
                    }
                }
            }
            graphics.DrawRGB(this.Pixels, 0, width, left, top, width, height, true)
    }
    

    func (this *Stroke) PaintFill(graphics IGraphics, ax int, ay int, bx int, by int) {
graphics = JavaDesktopDynamic(graphics)

            if this.Opacity == 0 || this.Fill < 0 {
                return
            }
            var radius int = func() int { if this.Circle { return this.Size }; return (this.Size + 1) / 2 }(); _ = radius
            var left int = max(graphics.GetClipX(), min(ax, bx) - radius); _ = left
            var top int = max(graphics.GetClipY(), min(ay, by) - radius); _ = top
            var right int = min(graphics.GetClipX() + graphics.GetClipWidth(), max(ax, bx) + radius + 1); _ = right
            var bottom int = min(graphics.GetClipY() + graphics.GetClipHeight(), max(ay, by) + radius + 1); _ = bottom
            var width int = right - left; _ = width
            var height int = bottom - top; _ = height
            if width <= 0 || height <= 0 {
                return
            }
            if len(this.Pixels) < width * height {
                this.Pixels = make([]int, width * height)
            }
            Arrays_Fill(this.Pixels, 0, width * height, 0)
            this.Raster(this.Pixels, left, top, width, height, ax - this.X1, ay - this.Y1)
            graphics.DrawRGB(this.Pixels, 0, width, left, top, width, height, true)
    }
    

    func (this *Stroke) Raster(buffer []int, minX int, minY int, width int, height int, originX int, originY int) {
            if this.Opacity == 0 || this.Fill < 0 {
                return
            }
            var ax int = originX + this.X1; _ = ax
            var ay int = originY + this.Y1; _ = ay
            var bx int = func() int { if this.Circle { return ax }; return originX + this.X2 }(); _ = bx
            var by int = func() int { if this.Circle { return ay }; return originY + this.Y2 }(); _ = by
            var radius int = func() int { if this.Circle { return this.Size }; return (this.Size + 1) / 2 }(); _ = radius
            var left int = max(minX, min(ax, bx) - radius); _ = left
            var top int = max(minY, min(ay, by) - radius); _ = top
            var right int = min(minX + width, max(ax, bx) + radius + 1); _ = right
            var bottom int = min(minY + height, max(ay, by) + radius + 1); _ = bottom
            var color int = (this.Opacity << 24) | (this.Fill & 0xffffff); _ = color
            var dx float64 = float64(bx - ax); _ = dx
            var dy float64 = float64(by - ay); _ = dy
            var length float64 = dx * dx + dy * dy; _ = length
            var extent float64 = func() float64 { if this.Circle { return float64(this.Size) }; return float64(this.Size) * 0.5 }(); _ = extent
            for row := int(top); row < bottom; row++ {
                var index int = (row - minY) * width + left - minX; _ = index
                for col := int(left); col < right; col++ {
                    var t float64 = func() float64 { if length == 0.0 { return 0.0 }; return max(0.0, min(1.0, (float64((col - ax)) * dx + float64((row - ay)) * dy) / length)) }(); _ = t
                    var x float64 = float64(col - ax) - t * dx; _ = x
                    var y float64 = float64(row - ay) - t * dy; _ = y
                    if x * x + y * y <= extent * extent {
                        buffer[index] = GDPrimitiveDrawing_Over(color, buffer[index])
                    }
                    index++
                }
            }
    }
    

    func (this *Stroke) PaintXY(graphics IGraphics, x int, y int) {
graphics = JavaDesktopDynamic(graphics)

            var ax int = x + this.X1; _ = ax
            var ay int = y + this.Y1; _ = ay
            if this.Rectangle || this.OutlineAlpha < 255 {
                this.PaintWithOutline(graphics, ax, ay, func() int { if this.Circle { return ax }; return x + this.X2 }(), func() int { if this.Circle { return ay }; return y + this.Y2 }())
                return
            }
            if this.Opacity < 255 {
                this.PaintFill(graphics, ax, ay, func() int { if this.Circle { return ax }; return x + this.X2 }(), func() int { if this.Circle { return ay }; return y + this.Y2 }())
            }
            if this.Circle {
                if this.Fill >= 0 && this.Opacity == 255 {
                    graphics.SetColor(0xff000000 | this.Fill)
                    graphics.FillArc(ax - this.Size, ay - this.Size, 2 * this.Size, 2 * this.Size, 0, 360)
                }
                if this.Outline >= 0 {
                    graphics.SetColor(0xff000000 | this.Outline)
                    for i := int(0); i < this.Thickness; i++ {
                        var radius int = this.Size + i; _ = radius
                        graphics.DrawArc(ax - radius, ay - radius, 2 * radius, 2 * radius, 0, 360)
                    }
                }
                return
            }
            var bx int = x + this.X2; _ = bx
            var by int = y + this.Y2; _ = by
            var horizontal bool = max(bx - ax, -(bx - ax)) >= max(by - ay, -(by - ay)); _ = horizontal
            var first int = -(this.Size / 2); _ = first
            for index := int(-this.Thickness); index < this.Size + this.Thickness; index++ {
                if index >= 0 && index < this.Size && this.Opacity < 255 {
                    continue
                }
                var color int = func() int { if index < 0 || index >= this.Size { return this.Outline }; return this.Fill }(); _ = color
                if color < 0 {
                    continue
                }
                graphics.SetColor(0xff000000 | color)
                var dx int = func() int { if horizontal { return 0 }; return first + index }(); _ = dx
                var dy int = func() int { if horizontal { return first + index }; return 0 }(); _ = dy
                graphics.DrawLine(ax + dx, ay + dy, bx + dx, by + dy)
            }
    }

// A filled strip between two sampled curves sharing ascending horizontal coordinates. 
type Band struct {
    Animation
    X []int
    Upper []int
    Lower []int
    Fill int
    Outline int
    Thickness int
}


func (this *Band) initFields() {
        
        
        
        
        
        
}
    

    func NewBand(x []int, upper []int, lower []int, painter *GDPrimitiveDrawing) *Band {
javaObject := new(Band)
 return JavaInit_NewBand(javaObject, javaObject, x, upper, lower, painter) }
func JavaInit_NewBand(this *Band, javaSelf any, x []int, upper []int, lower []int, painter *GDPrimitiveDrawing) *Band {
        
        JavaInit_NewAnimation(&this.Animation, javaSelf)
        this.initFields()
            this.X = x
            this.Upper = upper
            this.Lower = lower
            this.Fill = func() int { if painter.Filled && painter.FillOpacity > 0 { return painter.Fill }; return -1 }()
            this.Outline = func() int { if painter.OutlineOpacity > 0 { return painter.Outline }; return -1 }()
            this.Thickness = painter.OutlineSize
        return this
    }
    

    func (this *Band) PaintXY(graphics IGraphics, left int, top int) {
graphics = JavaDesktopDynamic(graphics)

            if this.Fill >= 0 {
                graphics.SetColor(0xff000000 | this.Fill)
                var min_ int = graphics.GetClipX() - left; _ = min_
                var max_ int = min_ + graphics.GetClipWidth(); _ = max_
                for i := int(1); i < len(this.X); i++ {
                    var start int = this.X[i - 1]; _ = start
                    var width int = this.X[i] - start; _ = width
                    var end int = min(max_, this.X[i]); _ = end
                    for column := int(max(min_, start)); column < end; column++ {
                        var fraction float64 = float64((column - start)) / float64(width); _ = fraction
                        var a int = this.Upper[i - 1] + int(int64(math.Floor(float64(fraction * float64((this.Upper[i] - this.Upper[i - 1]))) + 0.5))); _ = a
                        var b int = this.Lower[i - 1] + int(int64(math.Floor(float64(fraction * float64((this.Lower[i] - this.Lower[i - 1]))) + 0.5))); _ = b
                        graphics.DrawLine(left + column, top + a, left + column, top + b)
                    }
                }
            }
            if this.Outline < 0 {
                return
            }
            graphics.SetColor(0xff000000 | this.Outline)
            for offset := int(0); offset < this.Thickness; offset++ {
                for i := int(1); i < len(this.X); i++ {
                    graphics.DrawLine(left + this.X[i - 1], top + this.Upper[i - 1] - offset, left + this.X[i], top + this.Upper[i] - offset)
                    graphics.DrawLine(left + this.X[i - 1], top + this.Lower[i - 1] + offset, left + this.X[i], top + this.Lower[i] + offset)
                }
                var last int = len(this.X) - 1; _ = last
                graphics.DrawLine(left + this.X[last] + offset, top + this.Upper[last], left + this.X[last] + offset, top + this.Lower[last])
            }
    }

