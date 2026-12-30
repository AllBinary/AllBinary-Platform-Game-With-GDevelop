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

type TempNoMapMovementBehavior struct {
    TempMovementBehavior
}

var TempNoMapMovementBehavior_Instance *TempNoMapMovementBehavior 

func NewTempNoMapMovementBehavior() *TempNoMapMovementBehavior {
javaObject := new(TempNoMapMovementBehavior)
 return JavaInit_NewTempNoMapMovementBehavior(javaObject, javaObject) }
func JavaInit_NewTempNoMapMovementBehavior(this *TempNoMapMovementBehavior, javaSelf any) *TempNoMapMovementBehavior {
TempNoMapMovementBehavior_EnsureInitialized()

    
    JavaInit_NewTempMovementBehavior(&this.TempMovementBehavior, javaSelf)
    return this
}


func TempNoMapMovementBehavior_GetInstance() *TempNoMapMovementBehavior {
TempNoMapMovementBehavior_EnsureInitialized()

        return (*TempNoMapMovementBehavior_Instance_Access())
}


var TempNoMapMovementBehavior_classInit JavaClassInit
func TempNoMapMovementBehavior_EnsureInitialized() {
TempNoMapMovementBehavior_classInit.Ensure(func() {
TempNoMapMovementBehavior_Instance = NewTempNoMapMovementBehavior()
})
}
func TempNoMapMovementBehavior_Instance_Access() **TempNoMapMovementBehavior { TempNoMapMovementBehavior_EnsureInitialized(); return &TempNoMapMovementBehavior_Instance }
