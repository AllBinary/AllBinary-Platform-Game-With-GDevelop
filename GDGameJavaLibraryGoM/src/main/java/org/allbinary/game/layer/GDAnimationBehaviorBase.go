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

type GDAnimationBehaviorBase struct {
javaDesktopSelf any

    LogUtil *LogUtil
}

// The Java class GDAnimationBehaviorBase has subclasses so its variables are this interface
type IGDAnimationBehaviorBase interface {
    GDAnimationBehaviorBase_() *GDAnimationBehaviorBase
    Init(gdObject IGDObject, animationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface) []IIndexedAnimation
    SetAnimationArray(rotationAnimationInterfaceArray []IIndexedAnimation)
    HasFocus() bool
    SetFocus(focused bool)
    Add(gameLayer IGDGameLayer)
    Set(gameLayer IGDGameLayer, gdObject IGDObject)
    SetRotation(gameLayer IGDGameLayer, angleAdjustment int16)
    Animate(gdObject IGDObject, initIndexedAnimationInterfaceArray []IIndexedAnimation, timeDelta int64)
    ToString(gdObject IGDObject, stringBuffer *StringMaker)
}

func (this *GDAnimationBehaviorBase) GDAnimationBehaviorBase_() *GDAnimationBehaviorBase {
    return this
}

var GDAnimationBehaviorBase_Instance IGDAnimationBehaviorBase 

func (this *GDAnimationBehaviorBase) initFields() {
    this.LogUtil = LogUtil_GetInstance()
}

func NewGDAnimationBehaviorBase() *GDAnimationBehaviorBase {
javaObject := new(GDAnimationBehaviorBase)
 return JavaInit_NewGDAnimationBehaviorBase(javaObject, javaObject) }
func JavaInit_NewGDAnimationBehaviorBase(this *GDAnimationBehaviorBase, javaSelf any) *GDAnimationBehaviorBase {
this.javaDesktopSelf = javaSelf

GDAnimationBehaviorBase_EnsureInitialized()

    
    this.initFields()
    return this
}


func GDAnimationBehaviorBase_GetInstance() IGDAnimationBehaviorBase {
GDAnimationBehaviorBase_EnsureInitialized()

        return (*GDAnimationBehaviorBase_Instance_Access())
}


func (this *GDAnimationBehaviorBase) Init(gdObject IGDObject, animationInterfaceFactoryInterfaceArray []AnimationInterfaceFactoryInterface) []IIndexedAnimation {
gdObject = JavaDesktopDynamic(gdObject)

        var size int = len(animationInterfaceFactoryInterfaceArray); _ = size
        var initIndexedAnimationInterfaceArray []IIndexedAnimation = make([]IIndexedAnimation, size); _ = initIndexedAnimationInterfaceArray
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
                initIndexedAnimationInterfaceArray[index] = func() IIndexedAnimation { value := any(animationInterfaceFactoryInterfaceArray[index].GetInstance(Java_HashCode(gdObject))); if value == nil { var zero IIndexedAnimation; return zero }; return value.(IIndexedAnimation) }()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
        }
        return initIndexedAnimationInterfaceArray
}


func (this *GDAnimationBehaviorBase) SetAnimationArray(rotationAnimationInterfaceArray []IIndexedAnimation) {
}


func (this *GDAnimationBehaviorBase) HasFocus() bool {
        return false
}


func (this *GDAnimationBehaviorBase) SetFocus(focused bool) {
}


func (this *GDAnimationBehaviorBase) Add(gameLayer IGDGameLayer) {
gameLayer = JavaDesktopDynamic(gameLayer)

}


// throws Exception
func (this *GDAnimationBehaviorBase) Set(gameLayer IGDGameLayer, gdObject IGDObject) {
gameLayer = JavaDesktopDynamic(gameLayer)

gdObject = JavaDesktopDynamic(gdObject)

}


func (this *GDAnimationBehaviorBase) SetRotation(gameLayer IGDGameLayer, angleAdjustment int16) {
gameLayer = JavaDesktopDynamic(gameLayer)

}


func (this *GDAnimationBehaviorBase) Animate(gdObject IGDObject, initIndexedAnimationInterfaceArray []IIndexedAnimation, timeDelta int64) {
gdObject = JavaDesktopDynamic(gdObject)

}


func (this *GDAnimationBehaviorBase) ToString(gdObject IGDObject, stringBuffer *StringMaker) {
gdObject = JavaDesktopDynamic(gdObject)

}


var GDAnimationBehaviorBase_classInit JavaClassInit
func GDAnimationBehaviorBase_EnsureInitialized() {
GDAnimationBehaviorBase_classInit.Ensure(func() {
GDAnimationBehaviorBase_Instance = NewGDAnimationBehaviorBase()
})
}
func GDAnimationBehaviorBase_Instance_Access() *IGDAnimationBehaviorBase { GDAnimationBehaviorBase_EnsureInitialized(); return &GDAnimationBehaviorBase_Instance }

func (this *GDAnimationBehaviorBase) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *GDAnimationBehaviorBase) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
