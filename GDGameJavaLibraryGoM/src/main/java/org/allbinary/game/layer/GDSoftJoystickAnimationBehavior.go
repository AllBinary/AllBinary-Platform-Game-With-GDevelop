/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

type GDSoftJoystickAnimationBehavior struct {
    GDAnimationBehaviorBase
    TouchMotionGestureFactory *TouchMotionGestureFactory
    InitialX int
    InitialY int
}


func (this *GDSoftJoystickAnimationBehavior) initFields() {
    this.TouchMotionGestureFactory = TouchMotionGestureFactory_GetInstance()
    
    
}

func NewGDSoftJoystickAnimationBehavior() *GDSoftJoystickAnimationBehavior {
javaObject := new(GDSoftJoystickAnimationBehavior)
 return JavaInit_NewGDSoftJoystickAnimationBehavior(javaObject, javaObject) }
func JavaInit_NewGDSoftJoystickAnimationBehavior(this *GDSoftJoystickAnimationBehavior, javaSelf any) *GDSoftJoystickAnimationBehavior {
    
    JavaInit_NewGDAnimationBehaviorBase(&this.GDAnimationBehaviorBase, javaSelf)
    this.initFields()
    return this
}


func (this *GDSoftJoystickAnimationBehavior) Init(gdObject IGDObject, animationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface) []IIndexedAnimation {
gdObject = JavaDesktopDynamic(gdObject)

        var indexedAnimationArray []IIndexedAnimation = this.GDAnimationBehaviorBase.Init(gdObject, animationInterfaceFactoryInterfaceArray); _ = indexedAnimationArray
        var simultaneousCompoundIndexedAnimation *SimultaneousCompoundIndexedAnimation = func() *SimultaneousCompoundIndexedAnimation { value := any(indexedAnimationArray[0]); if value == nil { var zero *SimultaneousCompoundIndexedAnimation; return zero }; return value.(*SimultaneousCompoundIndexedAnimation) }(); _ = simultaneousCompoundIndexedAnimation
        var animation IAnimation = simultaneousCompoundIndexedAnimation.GetAnimationInterfaceArray()[1]; _ = animation
        if GDConfig_GetInstance().IsFingerControls() {
            animation.SetDx(gdObject.GDObject_().Width >> 2)
            animation.SetDy(gdObject.GDObject_().Height >> 2)
        }
        this.InitialX = animation.GetDx()
        this.InitialY = animation.GetDy()
        return indexedAnimationArray
}


// throws Exception
func (this *GDSoftJoystickAnimationBehavior) Set(gameLayer IGDGameLayer, gdObject IGDObject) {
gameLayer = JavaDesktopDynamic(gameLayer)

gdObject = JavaDesktopDynamic(gdObject)

        var simultaneousCompoundIndexedAnimation *SimultaneousCompoundIndexedAnimation = func() *SimultaneousCompoundIndexedAnimation { value := any(gameLayer.GetIndexedAnimationInterfaceArray()[0]); if value == nil { var zero *SimultaneousCompoundIndexedAnimation; return zero }; return value.(*SimultaneousCompoundIndexedAnimation) }(); _ = simultaneousCompoundIndexedAnimation
        var animation IAnimation = simultaneousCompoundIndexedAnimation.GetAnimationInterfaceArray()[1]; _ = animation
        var softJoystickInterface SoftJoystickInterface = func() SoftJoystickInterface { value := any(gdObject); if value == nil { var zero SoftJoystickInterface; return zero }; return value.(SoftJoystickInterface) }(); _ = softJoystickInterface
        var point IGPoint = softJoystickInterface.GetPoint(); _ = point
        if point == PointFactory_GetInstance().ZERO_ZERO {
            animation.SetDx(this.InitialX)
            animation.SetDy(this.InitialY)
        } else {
            animation.SetDx(point.GetX() - gameLayer.GetXP() - (gameLayer.GetWidth() >> 2))
            animation.SetDy(point.GetY() - gameLayer.GetYP() - (gameLayer.GetHeight() >> 2))
        }
}

