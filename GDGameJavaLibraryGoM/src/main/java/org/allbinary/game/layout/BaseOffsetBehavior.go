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

type BaseOffsetBehavior struct {
javaDesktopSelf any

}

// The Java class BaseOffsetBehavior has subclasses so its variables are this interface
type IBaseOffsetBehavior interface {
    BaseOffsetBehavior_() *BaseOffsetBehavior
    PointX(value int) int
    PointY(value int) int
}

func (this *BaseOffsetBehavior) BaseOffsetBehavior_() *BaseOffsetBehavior {
    return this
}

var BaseOffsetBehavior_Instance IBaseOffsetBehavior 

func NewBaseOffsetBehavior() *BaseOffsetBehavior {
javaObject := new(BaseOffsetBehavior)
 return JavaInit_NewBaseOffsetBehavior(javaObject, javaObject) }
func JavaInit_NewBaseOffsetBehavior(this *BaseOffsetBehavior, javaSelf any) *BaseOffsetBehavior {
this.javaDesktopSelf = javaSelf

BaseOffsetBehavior_EnsureInitialized()

    
    return this
}


func BaseOffsetBehavior_GetInstance() IBaseOffsetBehavior {
BaseOffsetBehavior_EnsureInitialized()

        return (*BaseOffsetBehavior_Instance_Access())
}


func (this *BaseOffsetBehavior) PointX(value int) int {
        return 0
}


func (this *BaseOffsetBehavior) PointY(value int) int {
        return 0
}


var BaseOffsetBehavior_classInit JavaClassInit
func BaseOffsetBehavior_EnsureInitialized() {
BaseOffsetBehavior_classInit.Ensure(func() {
BaseOffsetBehavior_Instance = NewBaseOffsetBehavior()
})
}
func BaseOffsetBehavior_Instance_Access() *IBaseOffsetBehavior { BaseOffsetBehavior_EnsureInitialized(); return &BaseOffsetBehavior_Instance }

func (this *BaseOffsetBehavior) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *BaseOffsetBehavior) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
