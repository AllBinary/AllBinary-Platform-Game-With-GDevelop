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

type ResetRotationAnimationBehavior struct {
    ResetAnimationBehavior
    FrameUtil *FrameUtil
}

var ResetRotationAnimationBehavior_Instance *ResetRotationAnimationBehavior = NewResetRotationAnimationBehavior()

func (this *ResetRotationAnimationBehavior) initFields() {
    this.FrameUtil = FrameUtil_GetInstance()
}

func NewResetRotationAnimationBehavior() *ResetRotationAnimationBehavior {
    this := &ResetRotationAnimationBehavior{}
    this.ResetAnimationBehavior = *NewResetAnimationBehavior()
    this.initFields()
    return this
}


func ResetRotationAnimationBehavior_GetInstance() *ResetRotationAnimationBehavior {
        return ResetRotationAnimationBehavior_Instance
}


func (this *ResetRotationAnimationBehavior) ResetAnimation(indexedAnimationInterfaceArray []IIndexedAnimation, animationIndex int) {
        indexedAnimationInterfaceArray[animationIndex].SetFrame(this.FrameUtil.GetFrameForAngle(int16(Java_Int(0)), 1))
}

