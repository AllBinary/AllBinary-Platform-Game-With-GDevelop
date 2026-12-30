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

type GDSoftJoystickAnimationBehaviorBaseFactory struct {
    GDAnimationBehaviorBaseFactory
}

var GDSoftJoystickAnimationBehaviorBaseFactory_Instance *GDSoftJoystickAnimationBehaviorBaseFactory 

func NewGDSoftJoystickAnimationBehaviorBaseFactory() *GDSoftJoystickAnimationBehaviorBaseFactory {
javaObject := new(GDSoftJoystickAnimationBehaviorBaseFactory)
 return JavaInit_NewGDSoftJoystickAnimationBehaviorBaseFactory(javaObject, javaObject) }
func JavaInit_NewGDSoftJoystickAnimationBehaviorBaseFactory(this *GDSoftJoystickAnimationBehaviorBaseFactory, javaSelf any) *GDSoftJoystickAnimationBehaviorBaseFactory {
GDSoftJoystickAnimationBehaviorBaseFactory_EnsureInitialized()

    
    JavaInit_NewGDAnimationBehaviorBaseFactory(&this.GDAnimationBehaviorBaseFactory, javaSelf)
    return this
}


func GDSoftJoystickAnimationBehaviorBaseFactory_GetInstance() IGDAnimationBehaviorBaseFactory {
GDSoftJoystickAnimationBehaviorBaseFactory_EnsureInitialized()

        return (*GDSoftJoystickAnimationBehaviorBaseFactory_Instance_Access())
}


func (this *GDSoftJoystickAnimationBehaviorBaseFactory) Create() IGDAnimationBehaviorBase {
        return NewGDSoftJoystickAnimationBehavior()
}


var GDSoftJoystickAnimationBehaviorBaseFactory_classInit JavaClassInit
func GDSoftJoystickAnimationBehaviorBaseFactory_EnsureInitialized() {
GDSoftJoystickAnimationBehaviorBaseFactory_classInit.Ensure(func() {
GDSoftJoystickAnimationBehaviorBaseFactory_Instance = NewGDSoftJoystickAnimationBehaviorBaseFactory()
})
}
func GDSoftJoystickAnimationBehaviorBaseFactory_Instance_Access() **GDSoftJoystickAnimationBehaviorBaseFactory { GDSoftJoystickAnimationBehaviorBaseFactory_EnsureInitialized(); return &GDSoftJoystickAnimationBehaviorBaseFactory_Instance }
