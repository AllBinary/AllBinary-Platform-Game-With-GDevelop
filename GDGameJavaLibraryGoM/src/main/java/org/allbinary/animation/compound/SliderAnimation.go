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

//Similar to ScollBar
type SliderAnimation struct {
    IndexedAnimation
    AnimationInterfaceArray []IIndexedAnimation
    Width int
    Height int
    Dx int
    Value int
    HasFocus bool
}


func (this *SliderAnimation) initFields() {
    
    
    
    
    
    
}


func NewSliderAnimation(animationInterfaceArray []IIndexedAnimation, width int, height int, animationBehavior IAnimationBehavior) *SliderAnimation {
animationBehavior = JavaDesktopDynamic(animationBehavior)

javaObject := new(SliderAnimation)
 return JavaInit_NewSliderAnimation(javaObject, javaObject, animationInterfaceArray, width, height, animationBehavior) }
func JavaInit_NewSliderAnimation(this *SliderAnimation, javaSelf any, animationInterfaceArray []IIndexedAnimation, width int, height int, animationBehavior IAnimationBehavior) *SliderAnimation {
animationBehavior = JavaDesktopDynamic(animationBehavior)

    
        JavaInit_NewIndexedAnimation(&this.IndexedAnimation, javaSelf, animationBehavior)
        this.initFields()
        this.AnimationInterfaceArray = animationInterfaceArray
        this.Dx = this.AnimationInterfaceArray[3].GetDx()
        this.Width = width
        this.Height = height
        var animation IAnimation = this.AnimationInterfaceArray[4]; _ = animation
        if SWTUtil_IsSWT {
            var h int = this.Dxhack(); _ = h
            animation.SetDy(-h / 3 * 2)
        } else {
            var h int = this.Dxhack(); _ = h
            animation.SetDy(-h + (h / 10))
        }
    return this
}


func (this *SliderAnimation) Dxhack() int {
        if J2MEUtil_IsHTML() {
            return this.Height * 2 / 3
        } else {
            return this.Height
        }
    panic("unreachable")
}


func (this *SliderAnimation) SetFrame(frameIndex int) {
        for index := int(len(this.AnimationInterfaceArray)); Java_PreDecrement(&index) >= 0;  {
            this.AnimationInterfaceArray[index].SetFrame(frameIndex)
        }
}


func (this *SliderAnimation) GetFrame() int {
        return this.AnimationInterfaceArray[0].GetFrame()
}


func (this *SliderAnimation) GetSize() int {
        return this.AnimationInterfaceArray[0].GetSize()
}


func (this *SliderAnimation) PreviousFrame() {
        for index := int(len(this.AnimationInterfaceArray)); Java_PreDecrement(&index) >= 0;  {
            this.AnimationInterfaceArray[index].PreviousFrame()
        }
}


func (this *SliderAnimation) SetSequence(sequence []int) {
}


func (this *SliderAnimation) GetSequence() []int {
        return PrimitiveIntUtil_GetArrayInstance()
}


// throws Exception
func (this *SliderAnimation) NextFrame() {
        for index := int(len(this.AnimationInterfaceArray)); Java_PreDecrement(&index) >= 0;  {
            this.AnimationInterfaceArray[index].NextFrame()
        }
}


func (this *SliderAnimation) PaintXY(graphics IGraphics, x int, y int) {
graphics = JavaDesktopDynamic(graphics)

        var size int = len(this.AnimationInterfaceArray); _ = size
        for index := int(0); index < size; index++ {
            this.AnimationInterfaceArray[index].PaintXY(graphics, x, y)
        }
}


func (this *SliderAnimation) PaintThreedXYZ(graphics IGraphics, x int, y int, z int) {
graphics = JavaDesktopDynamic(graphics)

        var size int = len(this.AnimationInterfaceArray); _ = size
        for index := int(0); index < size; index++ {
            this.AnimationInterfaceArray[index].PaintThreedXYZ(graphics, x, y, z)
        }
}


func (this *SliderAnimation) GetAnimationInterfaceArray() []IIndexedAnimation {
        return this.AnimationInterfaceArray
}


func (this *SliderAnimation) SetAnimationInterfaceArray(animationInterfaceArray []IIndexedAnimation) {
        this.AnimationInterfaceArray = animationInterfaceArray
}


func (this *SliderAnimation) SetValue(value int) {
        if value >= 0 && value < 101 {
            this.Value = value
            var newDx int = this.Dx + (value * this.Width / 100); _ = newDx
            this.AnimationInterfaceArray[3].SetDx(newDx)
            var customTextAnimation ICustomTextAnimation = (func() ICustomTextAnimation { value := any(this.AnimationInterfaceArray[4]); if value == nil { var zero ICustomTextAnimation; return zero }; return value.(ICustomTextAnimation) }()); _ = customTextAnimation
            customTextAnimation.SetText(JavaDesktopString(this.Value))
            customTextAnimation.SetDx(newDx + (this.GetThumbWidth() / 2) - (customTextAnimation.GetWidth() / 2))
        }
}


func (this *SliderAnimation) SetValue2(thumbX int) {
        var usedThumbX int = thumbX; _ = usedThumbX
        var maxX int = this.Width; _ = maxX
        if thumbX >= this.Dx && thumbX < this.Dx + this.Width {
        } else if thumbX < 0 {
            usedThumbX = 0
        } else if thumbX > maxX {
            usedThumbX = maxX
        }
        var value int = (100 * usedThumbX / this.Width); _ = value
        if value > 100 {
            value = 100
        }
        this.SetValue(value)
}


func (this *SliderAnimation) GetThumbDx() int {
        return this.AnimationInterfaceArray[3].GetDx()
}


func (this *SliderAnimation) GetThumbWidth() int {
        return this.AnimationInterfaceArray[3].GetWidth()
}


func (this *SliderAnimation) GetValue() int {
        return this.Value
}


func (this *SliderAnimation) SetFocus(hasFocus bool) {
        this.HasFocus = hasFocus
}

