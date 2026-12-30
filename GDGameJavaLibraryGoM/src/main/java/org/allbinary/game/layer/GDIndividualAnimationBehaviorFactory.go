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

type GDIndividualAnimationBehaviorFactory struct {
    GDAnimationBehaviorBaseFactory
}

var GDIndividualAnimationBehaviorFactory_Instance *GDIndividualAnimationBehaviorFactory 

func NewGDIndividualAnimationBehaviorFactory() *GDIndividualAnimationBehaviorFactory {
javaObject := new(GDIndividualAnimationBehaviorFactory)
 return JavaInit_NewGDIndividualAnimationBehaviorFactory(javaObject, javaObject) }
func JavaInit_NewGDIndividualAnimationBehaviorFactory(this *GDIndividualAnimationBehaviorFactory, javaSelf any) *GDIndividualAnimationBehaviorFactory {
GDIndividualAnimationBehaviorFactory_EnsureInitialized()

    
    JavaInit_NewGDAnimationBehaviorBaseFactory(&this.GDAnimationBehaviorBaseFactory, javaSelf)
    return this
}


func GDIndividualAnimationBehaviorFactory_GetInstance() IGDAnimationBehaviorBaseFactory {
GDIndividualAnimationBehaviorFactory_EnsureInitialized()

        return (*GDIndividualAnimationBehaviorFactory_Instance_Access())
}


func (this *GDIndividualAnimationBehaviorFactory) Create() IGDAnimationBehaviorBase {
        return NewGDIndividualAnimationBehavior()
}


var GDIndividualAnimationBehaviorFactory_classInit JavaClassInit
func GDIndividualAnimationBehaviorFactory_EnsureInitialized() {
GDIndividualAnimationBehaviorFactory_classInit.Ensure(func() {
GDIndividualAnimationBehaviorFactory_Instance = NewGDIndividualAnimationBehaviorFactory()
})
}
func GDIndividualAnimationBehaviorFactory_Instance_Access() **GDIndividualAnimationBehaviorFactory { GDIndividualAnimationBehaviorFactory_EnsureInitialized(); return &GDIndividualAnimationBehaviorFactory_Instance }
