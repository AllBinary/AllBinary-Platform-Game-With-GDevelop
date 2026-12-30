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

type TempMovementBehavior struct {
javaDesktopSelf any

}

// The Java class TempMovementBehavior has subclasses so its variables are this interface
type ITempMovementBehavior interface {
    TempMovementBehavior_() *TempMovementBehavior
}

func (this *TempMovementBehavior) TempMovementBehavior_() *TempMovementBehavior {
    return this
}

var TempMovementBehavior_NULL_TEMP_MOVEMENT_BEHAVIOR ITempMovementBehavior 

func NewTempMovementBehavior() *TempMovementBehavior {
javaObject := new(TempMovementBehavior)
 return JavaInit_NewTempMovementBehavior(javaObject, javaObject) }
func JavaInit_NewTempMovementBehavior(this *TempMovementBehavior, javaSelf any) *TempMovementBehavior {
this.javaDesktopSelf = javaSelf

TempMovementBehavior_EnsureInitialized()

    
    return this
}


var TempMovementBehavior_classInit JavaClassInit
func TempMovementBehavior_EnsureInitialized() {
TempMovementBehavior_classInit.Ensure(func() {
TempMovementBehavior_NULL_TEMP_MOVEMENT_BEHAVIOR = NewTempMovementBehavior()
})
}
func TempMovementBehavior_NULL_TEMP_MOVEMENT_BEHAVIOR_Access() *ITempMovementBehavior { TempMovementBehavior_EnsureInitialized(); return &TempMovementBehavior_NULL_TEMP_MOVEMENT_BEHAVIOR }

func (this *TempMovementBehavior) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *TempMovementBehavior) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
