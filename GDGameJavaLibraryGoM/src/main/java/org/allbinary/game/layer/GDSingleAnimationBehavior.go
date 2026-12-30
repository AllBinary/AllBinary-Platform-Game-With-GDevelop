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

type GDSingleAnimationBehavior struct {
    GDAnimationBehaviorBase
    ElapsedTime int64
}

var GDSingleAnimationBehavior_Instance *GDSingleAnimationBehavior = NewGDSingleAnimationBehavior()

func (this *GDSingleAnimationBehavior) initFields() {
    this.ElapsedTime = 0
}

func NewGDSingleAnimationBehavior() *GDSingleAnimationBehavior {
    this := &GDSingleAnimationBehavior{}
    this.GDAnimationBehaviorBase = *NewGDAnimationBehaviorBase()
    this.initFields()
    return this
}


func GDSingleAnimationBehavior_GetInstance() *GDSingleAnimationBehavior {
        return GDSingleAnimationBehavior_Instance
}


func (this *GDSingleAnimationBehavior) Animate(gdObject IGDObject, initIndexedAnimationInterfaceArray []IIndexedAnimation, timeDelta int64) {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            var commonStrings *CommonStrings = CommonStrings_GetInstance(); _ = commonStrings
            this.LogUtil.Put(commonStrings.EXCEPTION, this, "animate", e)
                }
            }()
            this.ElapsedTime += timeDelta
            if this.ElapsedTime > 200 {
                this.ElapsedTime = this.ElapsedTime - 200
                initIndexedAnimationInterfaceArray[gdObject.GDObject_().Animation].NextFrame()
            }
            return
        }(); tryControl1 == 1 {
            return
        }
}

