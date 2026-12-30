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

type OffsetBehavior struct {
    BaseOffsetBehavior
}

var OffsetBehavior_Instance *OffsetBehavior 

func NewOffsetBehavior() *OffsetBehavior {
javaObject := new(OffsetBehavior)
 return JavaInit_NewOffsetBehavior(javaObject, javaObject) }
func JavaInit_NewOffsetBehavior(this *OffsetBehavior, javaSelf any) *OffsetBehavior {
OffsetBehavior_EnsureInitialized()

    
    JavaInit_NewBaseOffsetBehavior(&this.BaseOffsetBehavior, javaSelf)
    return this
}


func OffsetBehavior_GetInstance() *OffsetBehavior {
OffsetBehavior_EnsureInitialized()

        return (*OffsetBehavior_Instance_Access())
}


func (this *OffsetBehavior) PointX(value int) int {
        return value
}


func (this *OffsetBehavior) PointY(value int) int {
        return value
}


var OffsetBehavior_classInit JavaClassInit
func OffsetBehavior_EnsureInitialized() {
OffsetBehavior_classInit.Ensure(func() {
OffsetBehavior_Instance = NewOffsetBehavior()
})
}
func OffsetBehavior_Instance_Access() **OffsetBehavior { OffsetBehavior_EnsureInitialized(); return &OffsetBehavior_Instance }
