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

type GDSliderAnimationBehaviorFactory struct {
    GDAnimationBehaviorBaseFactory
}

var GDSliderAnimationBehaviorFactory_Instance *GDSliderAnimationBehaviorFactory 

func NewGDSliderAnimationBehaviorFactory() *GDSliderAnimationBehaviorFactory {
javaObject := new(GDSliderAnimationBehaviorFactory)
 return JavaInit_NewGDSliderAnimationBehaviorFactory(javaObject, javaObject) }
func JavaInit_NewGDSliderAnimationBehaviorFactory(this *GDSliderAnimationBehaviorFactory, javaSelf any) *GDSliderAnimationBehaviorFactory {
GDSliderAnimationBehaviorFactory_EnsureInitialized()

    
    JavaInit_NewGDAnimationBehaviorBaseFactory(&this.GDAnimationBehaviorBaseFactory, javaSelf)
    return this
}


func GDSliderAnimationBehaviorFactory_GetInstance() *GDSliderAnimationBehaviorFactory {
GDSliderAnimationBehaviorFactory_EnsureInitialized()

        return (*GDSliderAnimationBehaviorFactory_Instance_Access())
}


func (this *GDSliderAnimationBehaviorFactory) Create() IGDAnimationBehaviorBase {
        return NewGDSliderAnimationBehavior()
}


var GDSliderAnimationBehaviorFactory_classInit JavaClassInit
func GDSliderAnimationBehaviorFactory_EnsureInitialized() {
GDSliderAnimationBehaviorFactory_classInit.Ensure(func() {
GDSliderAnimationBehaviorFactory_Instance = NewGDSliderAnimationBehaviorFactory()
})
}
func GDSliderAnimationBehaviorFactory_Instance_Access() **GDSliderAnimationBehaviorFactory { GDSliderAnimationBehaviorFactory_EnsureInitialized(); return &GDSliderAnimationBehaviorFactory_Instance }
