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

type GDTextInputAnimationBehaviorFactory struct {
    GDAnimationBehaviorBaseFactory
}

var GDTextInputAnimationBehaviorFactory_Instance *GDTextInputAnimationBehaviorFactory 

func NewGDTextInputAnimationBehaviorFactory() *GDTextInputAnimationBehaviorFactory {
javaObject := new(GDTextInputAnimationBehaviorFactory)
 return JavaInit_NewGDTextInputAnimationBehaviorFactory(javaObject, javaObject) }
func JavaInit_NewGDTextInputAnimationBehaviorFactory(this *GDTextInputAnimationBehaviorFactory, javaSelf any) *GDTextInputAnimationBehaviorFactory {
GDTextInputAnimationBehaviorFactory_EnsureInitialized()

    
    JavaInit_NewGDAnimationBehaviorBaseFactory(&this.GDAnimationBehaviorBaseFactory, javaSelf)
    return this
}


func GDTextInputAnimationBehaviorFactory_GetInstance() *GDTextInputAnimationBehaviorFactory {
GDTextInputAnimationBehaviorFactory_EnsureInitialized()

        return (*GDTextInputAnimationBehaviorFactory_Instance_Access())
}


func (this *GDTextInputAnimationBehaviorFactory) Create() IGDAnimationBehaviorBase {
        return NewGDTextInputAnimationBehavior()
}


var GDTextInputAnimationBehaviorFactory_classInit JavaClassInit
func GDTextInputAnimationBehaviorFactory_EnsureInitialized() {
GDTextInputAnimationBehaviorFactory_classInit.Ensure(func() {
GDTextInputAnimationBehaviorFactory_Instance = NewGDTextInputAnimationBehaviorFactory()
})
}
func GDTextInputAnimationBehaviorFactory_Instance_Access() **GDTextInputAnimationBehaviorFactory { GDTextInputAnimationBehaviorFactory_EnsureInitialized(); return &GDTextInputAnimationBehaviorFactory_Instance }
