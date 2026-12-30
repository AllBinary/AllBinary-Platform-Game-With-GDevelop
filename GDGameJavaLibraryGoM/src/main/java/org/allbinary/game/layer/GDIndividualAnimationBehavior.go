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

type GDIndividualAnimationBehavior struct {
    GDAnimationBehaviorBase
}

var GDIndividualAnimationBehavior_Instance *GDIndividualAnimationBehavior 

func NewGDIndividualAnimationBehavior() *GDIndividualAnimationBehavior {
javaObject := new(GDIndividualAnimationBehavior)
 return JavaInit_NewGDIndividualAnimationBehavior(javaObject, javaObject) }
func JavaInit_NewGDIndividualAnimationBehavior(this *GDIndividualAnimationBehavior, javaSelf any) *GDIndividualAnimationBehavior {
GDIndividualAnimationBehavior_EnsureInitialized()

    
    JavaInit_NewGDAnimationBehaviorBase(&this.GDAnimationBehaviorBase, javaSelf)
    return this
}


func GDIndividualAnimationBehavior_GetInstance() *GDIndividualAnimationBehavior {
GDIndividualAnimationBehavior_EnsureInitialized()

        return (*GDIndividualAnimationBehavior_Instance_Access())
}


func GDIndividualAnimationBehavior_HasAnimationEnded(current IIndexedAnimation) bool {
current = JavaDesktopDynamic(current)

GDIndividualAnimationBehavior_EnsureInitialized()

        if !current.IsLastFrame() || !(func() bool { _, ok := any(current.GetAnimationBehavior()).(*IndexedAnimationBehavior); return ok }()) {
            return false
        }
        var behavior *IndexedAnimationBehavior = func() *IndexedAnimationBehavior { value := any(current.GetAnimationBehavior()); if value == nil { var zero *IndexedAnimationBehavior; return zero }; return value.(*IndexedAnimationBehavior) }(); _ = behavior
        return behavior.LoopTotal >= 0 && behavior.ElapsedTime >= behavior.FrameDelayTime
}


func (this *GDIndividualAnimationBehavior) Animate(gdObject IGDObject, initIndexedAnimationInterfaceArray []IIndexedAnimation, timeDelta int64) {
gdObject = JavaDesktopDynamic(gdObject)

        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            var commonStrings *CommonStrings = CommonStrings_GetInstance(); _ = commonStrings
            this.LogUtil.Put(commonStrings.EXCEPTION, this, "animate", e)
                }
            }()
            if timeDelta <= 0 || gdObject.GDObject_().TimeScale == 0.0 {
                tryControl1 = 1; return
            }
            var indexedAnimation IIndexedAnimation = initIndexedAnimationInterfaceArray[gdObject.GDObject_().Animation]; _ = indexedAnimation
            var expected int = gdObject.AnimationFrameCount(); _ = expected
            if expected > 0 && expected != indexedAnimation.GetSize() {
                tryControl1 = 1; return
            }
            var timing *IndexedAnimationBehavior = func() *IndexedAnimationBehavior { value := any(indexedAnimation.GetAnimationBehavior()); if value == nil { var zero *IndexedAnimationBehavior; return zero }; return value.(*IndexedAnimationBehavior) }(); _ = timing
            var forward bool = gdObject.GDObject_().TimeScale > 0.0; _ = forward
            var looping bool = timing.LoopTotal < 0; _ = looping
            var delay int64 = timing.FrameDelayTime; _ = delay
            var scaledDelta int64 = int64(math.Floor(float64(float64(timeDelta) * max(float64(gdObject.GDObject_().TimeScale), -(float64(gdObject.GDObject_().TimeScale)))) + 0.5)); _ = scaledDelta
            var elapsed int64 = min(timing.ElapsedTime, Long_MAX_VALUE - scaledDelta) + scaledDelta; _ = elapsed
            var steps int64 = func() int64 { if delay > 0 { return elapsed / delay }; return 1 }(); _ = steps
            timing.ElapsedTime = func() int64 { if delay > 0 { return elapsed % delay }; return 0 }()
            var size int = indexedAnimation.GetSize(); _ = size
            if looping && size > 0 {
                steps %= int64(size)
            } else {
                steps = min(steps, int64(max(1, size)))
            }
            for steps > 0 {
                if !looping && forward && indexedAnimation.IsLastFrame() {
                    timing.ElapsedTime = delay
                    break
                }
                if forward {
                    indexedAnimation.NextFrame()
                } else {
                    indexedAnimation.PreviousFrame()
                }
                steps--
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}


var GDIndividualAnimationBehavior_classInit JavaClassInit
func GDIndividualAnimationBehavior_EnsureInitialized() {
GDIndividualAnimationBehavior_classInit.Ensure(func() {
GDIndividualAnimationBehavior_Instance = NewGDIndividualAnimationBehavior()
})
}
func GDIndividualAnimationBehavior_Instance_Access() **GDIndividualAnimationBehavior { GDIndividualAnimationBehavior_EnsureInitialized(); return &GDIndividualAnimationBehavior_Instance }
