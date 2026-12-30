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

type GDRotationBehaviorFactory struct {
    GDAnimationBehaviorBaseFactory
}

var GDRotationBehaviorFactory_Instance *GDRotationBehaviorFactory 

func NewGDRotationBehaviorFactory() *GDRotationBehaviorFactory {
javaObject := new(GDRotationBehaviorFactory)
 return JavaInit_NewGDRotationBehaviorFactory(javaObject, javaObject) }
func JavaInit_NewGDRotationBehaviorFactory(this *GDRotationBehaviorFactory, javaSelf any) *GDRotationBehaviorFactory {
GDRotationBehaviorFactory_EnsureInitialized()

    
    JavaInit_NewGDAnimationBehaviorBaseFactory(&this.GDAnimationBehaviorBaseFactory, javaSelf)
    return this
}


func GDRotationBehaviorFactory_GetInstance() IGDAnimationBehaviorBaseFactory {
GDRotationBehaviorFactory_EnsureInitialized()

        return (*GDRotationBehaviorFactory_Instance_Access())
}


func (this *GDRotationBehaviorFactory) Create() IGDAnimationBehaviorBase {
        return NewGDRotationBehavior()
}


var GDRotationBehaviorFactory_classInit JavaClassInit
func GDRotationBehaviorFactory_EnsureInitialized() {
GDRotationBehaviorFactory_classInit.Ensure(func() {
GDRotationBehaviorFactory_Instance = NewGDRotationBehaviorFactory()
})
}
func GDRotationBehaviorFactory_Instance_Access() **GDRotationBehaviorFactory { GDRotationBehaviorFactory_EnsureInitialized(); return &GDRotationBehaviorFactory_Instance }
