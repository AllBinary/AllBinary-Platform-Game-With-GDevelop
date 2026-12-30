/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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

//Similar to Slider
type ScrollBarAnimation struct {
    IndexedAnimation
    AnimationInterfaceArray []IIndexedAnimation
    Width int
    Height int
    Dy int
    Value int
    HasFocus bool
}


func (this *ScrollBarAnimation) initFields() {
    
    
    
    
    
    
}


func NewScrollBarAnimation(animationInterfaceArray []IIndexedAnimation, width int, height int, animationBehavior IAnimationBehavior) *ScrollBarAnimation {
animationBehavior = JavaDesktopDynamic(animationBehavior)

javaObject := new(ScrollBarAnimation)
 return JavaInit_NewScrollBarAnimation(javaObject, javaObject, animationInterfaceArray, width, height, animationBehavior) }
func JavaInit_NewScrollBarAnimation(this *ScrollBarAnimation, javaSelf any, animationInterfaceArray []IIndexedAnimation, width int, height int, animationBehavior IAnimationBehavior) *ScrollBarAnimation {
animationBehavior = JavaDesktopDynamic(animationBehavior)

    
        JavaInit_NewIndexedAnimation(&this.IndexedAnimation, javaSelf, animationBehavior)
        this.initFields()
        this.AnimationInterfaceArray = animationInterfaceArray
        this.Dy = this.AnimationInterfaceArray[3].GetDy()
        this.Width = width
        this.Height = height
    return this
}


func (this *ScrollBarAnimation) Dxhack() int {
        if J2MEUtil_IsHTML() {
            return this.Height * 2 / 3
        } else {
            return this.Height
        }
    panic("unreachable")
}


func (this *ScrollBarAnimation) SetFrame(frameIndex int) {
        for index := int(len(this.AnimationInterfaceArray)); Java_PreDecrement(&index) >= 0;  {
            this.AnimationInterfaceArray[index].SetFrame(frameIndex)
        }
}


func (this *ScrollBarAnimation) GetFrame() int {
        return this.AnimationInterfaceArray[0].GetFrame()
}


func (this *ScrollBarAnimation) GetSize() int {
        return this.AnimationInterfaceArray[0].GetSize()
}


func (this *ScrollBarAnimation) PreviousFrame() {
        for index := int(len(this.AnimationInterfaceArray)); Java_PreDecrement(&index) >= 0;  {
            this.AnimationInterfaceArray[index].PreviousFrame()
        }
}


func (this *ScrollBarAnimation) SetSequence(sequence []int) {
}


func (this *ScrollBarAnimation) GetSequence() []int {
        return PrimitiveIntUtil_GetArrayInstance()
}


// throws Exception
func (this *ScrollBarAnimation) NextFrame() {
        for index := int(len(this.AnimationInterfaceArray)); Java_PreDecrement(&index) >= 0;  {
            this.AnimationInterfaceArray[index].NextFrame()
        }
}


func (this *ScrollBarAnimation) PaintXY(graphics IGraphics, x int, y int) {
graphics = JavaDesktopDynamic(graphics)

        var size int = len(this.AnimationInterfaceArray); _ = size
        for index := int(0); index < size; index++ {
            this.AnimationInterfaceArray[index].PaintXY(graphics, x, y)
        }
}


func (this *ScrollBarAnimation) PaintThreedXYZ(graphics IGraphics, x int, y int, z int) {
graphics = JavaDesktopDynamic(graphics)

        var size int = len(this.AnimationInterfaceArray); _ = size
        for index := int(0); index < size; index++ {
            this.AnimationInterfaceArray[index].PaintThreedXYZ(graphics, x, y, z)
        }
}


func (this *ScrollBarAnimation) GetAnimationInterfaceArray() []IIndexedAnimation {
        return this.AnimationInterfaceArray
}


func (this *ScrollBarAnimation) SetAnimationInterfaceArray(animationInterfaceArray []IIndexedAnimation) {
        this.AnimationInterfaceArray = animationInterfaceArray
}


func (this *ScrollBarAnimation) SetValue(value int) {
        if value >= 0 && value < 101 {
            this.Value = value
            var newDy int = this.Dy + (value * this.Height / 100); _ = newDy
            this.AnimationInterfaceArray[3].SetDy(newDy)
        }
}


func (this *ScrollBarAnimation) SetValue2(thumbY int) {
        var usedThumbX int = thumbY; _ = usedThumbX
        var maxY int = this.Height; _ = maxY
        if thumbY >= this.Dy && thumbY < this.Dy + this.Height {
        } else if thumbY < 0 {
            usedThumbX = 0
        } else if thumbY > maxY {
            usedThumbX = maxY
        }
        var value int = (100 * usedThumbX / this.Height); _ = value
        if value > 100 {
            value = 100
        }
        this.SetValue(value)
}


func (this *ScrollBarAnimation) GetThumbDy() int {
        return this.AnimationInterfaceArray[3].GetDy()
}


func (this *ScrollBarAnimation) GetThumbHeight() int {
        return this.AnimationInterfaceArray[3].GetHeight()
}


func (this *ScrollBarAnimation) GetValue() int {
        return this.Value
}


func (this *ScrollBarAnimation) SetFocus(hasFocus bool) {
        this.HasFocus = hasFocus
}

