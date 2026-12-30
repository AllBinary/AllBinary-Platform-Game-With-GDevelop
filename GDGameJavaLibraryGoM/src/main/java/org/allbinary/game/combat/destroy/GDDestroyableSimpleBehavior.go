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

type GDDestroyableSimpleBehavior struct {
    DestroyableSimpleBehavior
    LogUtil *LogUtil
}


func (this *GDDestroyableSimpleBehavior) initFields() {
    this.LogUtil = LogUtil_GetInstance()
}


func NewGDDestroyableSimpleBehavior(ownerLayer ICollidableCompositeLayer) *GDDestroyableSimpleBehavior {
ownerLayer = JavaDesktopDynamic(ownerLayer)

javaObject := new(GDDestroyableSimpleBehavior)
 return JavaInit_NewGDDestroyableSimpleBehavior(javaObject, javaObject, ownerLayer) }
func JavaInit_NewGDDestroyableSimpleBehavior(this *GDDestroyableSimpleBehavior, javaSelf any, ownerLayer ICollidableCompositeLayer) *GDDestroyableSimpleBehavior {
ownerLayer = JavaDesktopDynamic(ownerLayer)

    
        JavaInit_NewDestroyableSimpleBehavior(&this.DestroyableSimpleBehavior, javaSelf, ownerLayer)
        this.initFields()
    return this
}


func (this *GDDestroyableSimpleBehavior) SetDestroyed(destroyed bool) {
        this.DestroyableSimpleBehavior.SetDestroyed(destroyed)
}

