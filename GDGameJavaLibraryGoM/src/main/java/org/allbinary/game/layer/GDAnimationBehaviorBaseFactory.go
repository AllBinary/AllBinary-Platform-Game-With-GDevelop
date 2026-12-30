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

type GDAnimationBehaviorBaseFactory struct {
}

// The Java class GDAnimationBehaviorBaseFactory has subclasses so its variables are this interface
type IGDAnimationBehaviorBaseFactory interface {
    GDAnimationBehaviorBaseFactory_() *GDAnimationBehaviorBaseFactory
    Create() IGDAnimationBehaviorBase
}

func (this *GDAnimationBehaviorBaseFactory) GDAnimationBehaviorBaseFactory_() *GDAnimationBehaviorBaseFactory {
    return this
}

var GDAnimationBehaviorBaseFactory_Instance IGDAnimationBehaviorBaseFactory = NewGDAnimationBehaviorBaseFactory()

func NewGDAnimationBehaviorBaseFactory() *GDAnimationBehaviorBaseFactory {
    this := &GDAnimationBehaviorBaseFactory{}
    return this
}


func GDAnimationBehaviorBaseFactory_GetInstance() IGDAnimationBehaviorBaseFactory {
        return GDAnimationBehaviorBaseFactory_Instance
}


func (this *GDAnimationBehaviorBaseFactory) Create() IGDAnimationBehaviorBase {
        return GDAnimationBehaviorBase_GetInstance()
}

