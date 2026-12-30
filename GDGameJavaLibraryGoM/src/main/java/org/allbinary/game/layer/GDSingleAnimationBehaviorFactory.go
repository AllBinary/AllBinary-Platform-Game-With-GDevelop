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

type GDSingleAnimationBehaviorFactory struct {
    GDAnimationBehaviorBaseFactory
}

var GDSingleAnimationBehaviorFactory_Instance *GDSingleAnimationBehaviorFactory 

func NewGDSingleAnimationBehaviorFactory() *GDSingleAnimationBehaviorFactory {
javaObject := new(GDSingleAnimationBehaviorFactory)
 return JavaInit_NewGDSingleAnimationBehaviorFactory(javaObject, javaObject) }
func JavaInit_NewGDSingleAnimationBehaviorFactory(this *GDSingleAnimationBehaviorFactory, javaSelf any) *GDSingleAnimationBehaviorFactory {
GDSingleAnimationBehaviorFactory_EnsureInitialized()

    
    JavaInit_NewGDAnimationBehaviorBaseFactory(&this.GDAnimationBehaviorBaseFactory, javaSelf)
    return this
}


func GDSingleAnimationBehaviorFactory_GetInstance() IGDAnimationBehaviorBaseFactory {
GDSingleAnimationBehaviorFactory_EnsureInitialized()

        return (*GDSingleAnimationBehaviorFactory_Instance_Access())
}


func (this *GDSingleAnimationBehaviorFactory) Create() IGDAnimationBehaviorBase {
        return NewGDSingleAnimationBehavior()
}


var GDSingleAnimationBehaviorFactory_classInit JavaClassInit
func GDSingleAnimationBehaviorFactory_EnsureInitialized() {
GDSingleAnimationBehaviorFactory_classInit.Ensure(func() {
GDSingleAnimationBehaviorFactory_Instance = NewGDSingleAnimationBehaviorFactory()
})
}
func GDSingleAnimationBehaviorFactory_Instance_Access() **GDSingleAnimationBehaviorFactory { GDSingleAnimationBehaviorFactory_EnsureInitialized(); return &GDSingleAnimationBehaviorFactory_Instance }
