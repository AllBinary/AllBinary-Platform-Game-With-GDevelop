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

type GDRotationBehavior struct {
    GDAnimationBehaviorBase
    FrameUtil *FrameUtil
    RotationAnimationInterfaceArrayP []IRotationAnimation
}


func (this *GDRotationBehavior) initFields() {
    this.FrameUtil = FrameUtil_GetInstance()
    this.RotationAnimationInterfaceArrayP = NullRotationAnimationFactory_GetFactoryInstance().NULL_ROTATION_ANIMATION_ARRAY
}

func NewGDRotationBehavior() *GDRotationBehavior {
javaObject := new(GDRotationBehavior)
 return JavaInit_NewGDRotationBehavior(javaObject, javaObject) }
func JavaInit_NewGDRotationBehavior(this *GDRotationBehavior, javaSelf any) *GDRotationBehavior {
    
    JavaInit_NewGDAnimationBehaviorBase(&this.GDAnimationBehaviorBase, javaSelf)
    this.initFields()
    return this
}


func (this *GDRotationBehavior) Init(gdObject IGDObject, animationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface) []IIndexedAnimation {
gdObject = JavaDesktopDynamic(gdObject)

        var size int = len(animationInterfaceFactoryInterfaceArray); _ = size
        var initIndexedAnimationInterfaceArray []IRotationAnimation = make([]IRotationAnimation, size); _ = initIndexedAnimationInterfaceArray
        for index := int(0); index < size; index++ {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 []IIndexedAnimation) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                var commonStrings *CommonStrings = CommonStrings_GetInstance(); _ = commonStrings
                this.LogUtil.Put(JavaDesktopString(NewStringMaker().Append(JavaDesktopString(animationInterfaceFactoryInterfaceArray[index])).Append(" index: ").Appendint(index)), this, commonStrings.CONSTRUCTOR, e)
                this.LogUtil.Put(JavaDesktopString(gdObject), this, commonStrings.CONSTRUCTOR, e)
                    }
                }()
                initIndexedAnimationInterfaceArray[index] = func() IRotationAnimation { value := any(animationInterfaceFactoryInterfaceArray[index].GetInstance(0)); if value == nil { var zero IRotationAnimation; return zero }; return value.(IRotationAnimation) }()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
        }
        this.RotationAnimationInterfaceArrayP = initIndexedAnimationInterfaceArray
        return func() []IIndexedAnimation { src := initIndexedAnimationInterfaceArray; if src == nil { return nil }; dst := make([]IIndexedAnimation, len(src)); for i := range src { dst[i] = src[i] }; return dst }()
}


func (this *GDRotationBehavior) SetAnimationArray(rotationAnimationInterfaceArray []IIndexedAnimation) {
        this.RotationAnimationInterfaceArrayP = func() []IRotationAnimation { value := any(rotationAnimationInterfaceArray); if value == nil { var zero []IRotationAnimation; return zero }; return value.([]IRotationAnimation) }()
}


func (this *GDRotationBehavior) GetRotationAnimationInterfaceArray() []IRotationAnimation {
        return this.RotationAnimationInterfaceArrayP
}


// throws Exception
func (this *GDRotationBehavior) Set(gameLayer IGDGameLayer, gdObject IGDObject) {
gameLayer = JavaDesktopDynamic(gameLayer)

gdObject = JavaDesktopDynamic(gdObject)

        var size int = len(this.RotationAnimationInterfaceArrayP); _ = size
        for index := int(0); index < size; index++ {
            this.RotationAnimationInterfaceArrayP[index].SetFrame(this.FrameUtil.GetFrameForAngle(int16(Java_Int(0)), 1))
        }
}


func (this *GDRotationBehavior) SetRotation(gameLayer IGDGameLayer, angleAdjustment int16) {
gameLayer = JavaDesktopDynamic(gameLayer)

        var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
        var rotationAnimation IRotationAnimation; _ = rotationAnimation
        rotationAnimation = this.RotationAnimationInterfaceArrayP[gdObject.GDObject_().Animation]
        if int(angleAdjustment) > 0 {
            var value int16 = angleAdjustment; _ = value
            for int(value) > 0 {
                rotationAnimation.NextRotation()
                value--
            }
        } else {
            var value int16 = angleAdjustment; _ = value
            for int(value) < 0 {
                rotationAnimation.PreviousRotation()
                value++
            }
        }
}


func (this *GDRotationBehavior) ToString(gdObject IGDObject, stringBuffer *StringMaker) {
gdObject = JavaDesktopDynamic(gdObject)

        var rotationAnimation IRotationAnimation = this.RotationAnimationInterfaceArrayP[gdObject.GDObject_().Animation]; _ = rotationAnimation
        stringBuffer.Append(GraphicsStrings_GetInstance().ANGLE).Appendint(int(rotationAnimation.GetAngleInfoP().GetAngle()))
}

