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

type ScrollBarAnimationInterfaceFactory struct {
    CompoundAnimationInterfaceFactory
    Width int
    Height int
    ScaleProperties *ScaleProperties
}


func (this *ScrollBarAnimationInterfaceFactory) initFields() {
    
    
    this.ScaleProperties = ScaleProperties_Instance
}


func NewScrollBarAnimationInterfaceFactory(basicAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface, width int, height int, animationBehaviorFactory IAnimationBehaviorFactory) *ScrollBarAnimationInterfaceFactory {
animationBehaviorFactory = JavaDesktopDynamic(animationBehaviorFactory)

javaObject := new(ScrollBarAnimationInterfaceFactory)
 return JavaInit_NewScrollBarAnimationInterfaceFactory(javaObject, javaObject, basicAnimationInterfaceFactoryInterfaceArray, width, height, animationBehaviorFactory) }
func JavaInit_NewScrollBarAnimationInterfaceFactory(this *ScrollBarAnimationInterfaceFactory, javaSelf any, basicAnimationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface, width int, height int, animationBehaviorFactory IAnimationBehaviorFactory) *ScrollBarAnimationInterfaceFactory {
animationBehaviorFactory = JavaDesktopDynamic(animationBehaviorFactory)

    
        JavaInit_NewCompoundAnimationInterfaceFactory(&this.CompoundAnimationInterfaceFactory, javaSelf, basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory)
        this.initFields()
        this.Width = width
        this.Height = height
    return this
}


func (this *ScrollBarAnimationInterfaceFactory) CreateArray(size int) []IAnimation {
        return make([]IAnimation, size)
}


func (this *ScrollBarAnimationInterfaceFactory) CreateAnimation(animationInterfaceArray []IAnimation) IAnimation {
        return NewScrollBarAnimation(func() []IIndexedAnimation { value := any(animationInterfaceArray); if value == nil { var zero []IIndexedAnimation; return zero }; return value.([]IIndexedAnimation) }(), this.ScaleProperties.ScaleWidth, this.ScaleProperties.ScaleHeight, this.AnimationBehaviorFactory.GetOrCreateInstance())
}


func (this *ScrollBarAnimationInterfaceFactory) SetInitialScale(scaleProperties *ScaleProperties) {
        this.ScaleProperties = scaleProperties
}

