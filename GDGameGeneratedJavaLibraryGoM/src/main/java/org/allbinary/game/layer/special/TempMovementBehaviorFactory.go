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

type TempMovementBehaviorFactory struct {
    MovementBehavior ITempMovementBehavior
}

var TempMovementBehaviorFactory_Instance *TempMovementBehaviorFactory 

func (this *TempMovementBehaviorFactory) initFields() {
    this.MovementBehavior = (*TempMovementBehavior_NULL_TEMP_MOVEMENT_BEHAVIOR_Access())
}

func NewTempMovementBehaviorFactory() *TempMovementBehaviorFactory {
javaObject := new(TempMovementBehaviorFactory)
 return JavaInit_NewTempMovementBehaviorFactory(javaObject, javaObject) }
func JavaInit_NewTempMovementBehaviorFactory(this *TempMovementBehaviorFactory, javaSelf any) *TempMovementBehaviorFactory {
TempMovementBehaviorFactory_EnsureInitialized()

    
    this.initFields()
    return this
}


func TempMovementBehaviorFactory_GetInstance() *TempMovementBehaviorFactory {
TempMovementBehaviorFactory_EnsureInitialized()

        return (*TempMovementBehaviorFactory_Instance_Access())
}


var TempMovementBehaviorFactory_classInit JavaClassInit
func TempMovementBehaviorFactory_EnsureInitialized() {
TempMovementBehaviorFactory_classInit.Ensure(func() {
TempMovementBehaviorFactory_Instance = NewTempMovementBehaviorFactory()
})
}
func TempMovementBehaviorFactory_Instance_Access() **TempMovementBehaviorFactory { TempMovementBehaviorFactory_EnsureInitialized(); return &TempMovementBehaviorFactory_Instance }
