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

type TempMapMovementBehavior struct {
    TempMovementBehavior
}

var TempMapMovementBehavior_Instance *TempMapMovementBehavior 

func NewTempMapMovementBehavior() *TempMapMovementBehavior {
javaObject := new(TempMapMovementBehavior)
 return JavaInit_NewTempMapMovementBehavior(javaObject, javaObject) }
func JavaInit_NewTempMapMovementBehavior(this *TempMapMovementBehavior, javaSelf any) *TempMapMovementBehavior {
TempMapMovementBehavior_EnsureInitialized()

    
    JavaInit_NewTempMovementBehavior(&this.TempMovementBehavior, javaSelf)
    return this
}


func TempMapMovementBehavior_GetInstance() *TempMapMovementBehavior {
TempMapMovementBehavior_EnsureInitialized()

        return (*TempMapMovementBehavior_Instance_Access())
}


var TempMapMovementBehavior_classInit JavaClassInit
func TempMapMovementBehavior_EnsureInitialized() {
TempMapMovementBehavior_classInit.Ensure(func() {
TempMapMovementBehavior_Instance = NewTempMapMovementBehavior()
})
}
func TempMapMovementBehavior_Instance_Access() **TempMapMovementBehavior { TempMapMovementBehavior_EnsureInitialized(); return &TempMapMovementBehavior_Instance }
