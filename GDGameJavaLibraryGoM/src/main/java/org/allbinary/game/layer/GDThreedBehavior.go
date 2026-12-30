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

type GDThreedBehavior struct {
    GDTwodBehavior
    RotationAnimationInterfaceArray []IRotationAnimation
    RotationRemainderZ float32
}


func (this *GDThreedBehavior) initFields() {
    
    
}


func NewGDThreedBehavior(animationBehavior *GDAnimationBehaviorBase, rotationAnimationInterfaceArray []IRotationAnimation) *GDThreedBehavior {
    this := &GDThreedBehavior{}
        this.GDTwodBehavior = *NewGDTwodBehavior(animationBehavior)
        this.initFields()
        this.RotationAnimationInterfaceArray = rotationAnimationInterfaceArray
    return this
}


// throws Exception
func (this *GDThreedBehavior) Reset(gameLayer *GDGameLayer, gdObject *GDObject) {
        this.GDTwodBehavior.Reset(gameLayer, gdObject)
        this.RotationRemainderZ = 0.0
}


func (this *GDThreedBehavior) UpdateRotation(gameLayer *GDGameLayer, timeDelta int64) {
        this.GDTwodBehavior.UpdateRotation(gameLayer, timeDelta)
        var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
        var newPortion float32 = (gdObject.RotationZP * timeDelta / 1000); _ = newPortion
        this.RotationRemainderZ = this.RotationRemainderZ + newPortion
        var angleAdjustment int16 = int16(this.RotationRemainderZ); _ = angleAdjustment
        if int(angleAdjustment) != 0 {
            gdObject.AngleP = int16((int(gdObject.AngleP) + int(angleAdjustment)))
            this.SetRotationZ(gdObject, angleAdjustment)
            this.RotationRemainderZ -= float32(angleAdjustment)
        } else {
        }
}


func (this *GDThreedBehavior) SetRotationZ(gdObject *GDObject, angleAdjustment int16) {
        var rotationAnimation IRotationAnimation = this.RotationAnimationInterfaceArray[gdObject.Animation]; _ = rotationAnimation
        if int(angleAdjustment) > 0 {
            var value int16 = angleAdjustment; _ = value
            for int(value) > 0 {
                rotationAnimation.NextRotationZ()
                value--
            }
        } else {
            var value int16 = angleAdjustment; _ = value
            for int(value) < 0 {
                rotationAnimation.PreviousRotationZ()
                value++
            }
        }
}

