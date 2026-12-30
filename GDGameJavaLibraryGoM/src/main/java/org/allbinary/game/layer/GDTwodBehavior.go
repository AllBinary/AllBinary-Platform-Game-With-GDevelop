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

type GDTwodBehavior struct {
    AnimationBehavior IGDAnimationBehaviorBase
    RotationRemainder float32
}

// The Java class GDTwodBehavior has subclasses so its variables are this interface
type IGDTwodBehavior interface {
    GDTwodBehavior_() *GDTwodBehavior
    Process(gdObject IGDObject, rotationAnimation IRotationAnimation)
    Reset(gameLayer IGDGameLayer, gdObject IGDObject)
    UpdateRotation(gameLayer IGDGameLayer, timeDelta int64)
    GetAnimationBehavior() IGDAnimationBehaviorBase
}

func (this *GDTwodBehavior) GDTwodBehavior_() *GDTwodBehavior {
    return this
}


func (this *GDTwodBehavior) initFields() {
    
    
}


func NewGDTwodBehavior(animationBehavior IGDAnimationBehaviorBase) *GDTwodBehavior {
    this := &GDTwodBehavior{}
    this.initFields()
        this.AnimationBehavior = animationBehavior
    return this
}


func (this *GDTwodBehavior) Process(gdObject IGDObject, rotationAnimation IRotationAnimation) {
}


// throws Exception
func (this *GDTwodBehavior) Reset(gameLayer IGDGameLayer, gdObject IGDObject) {
        this.RotationRemainder = 0.0
        this.AnimationBehavior.Set(gameLayer, gdObject)
}


func (this *GDTwodBehavior) UpdateRotation(gameLayer IGDGameLayer, timeDelta int64) {
        var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
        var newPortion float32 = (gdObject.GDObject_().RotationP * float32(timeDelta) / 1000); _ = newPortion
        this.RotationRemainder = this.RotationRemainder + newPortion
        var angleAdjustment int16 = int16(this.RotationRemainder); _ = angleAdjustment
        if int(angleAdjustment) != 0 {
            var adjustedAngle2 int = int(gdObject.GDObject_().AngleP) + int(angleAdjustment); _ = adjustedAngle2
            for adjustedAngle2 > 359 {
                adjustedAngle2 -= 360
            }
            for adjustedAngle2 < 0 {
                adjustedAngle2 += 360
            }
            gdObject.SetAngle(int16(adjustedAngle2))
            gdObject.GDObject_().AngleP = int16(adjustedAngle2)
            this.GetAnimationBehavior().SetRotation(gameLayer, angleAdjustment)
            this.RotationRemainder -= float32(angleAdjustment)
        } else {
        }
}


func (this *GDTwodBehavior) GetAnimationBehavior() IGDAnimationBehaviorBase {
        return this.AnimationBehavior
}

