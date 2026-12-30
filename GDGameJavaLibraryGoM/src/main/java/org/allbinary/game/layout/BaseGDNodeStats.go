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

type BaseGDNodeStats struct {
javaDesktopSelf any

}

// The Java class BaseGDNodeStats has subclasses so its variables are this interface
type IBaseGDNodeStats interface {
    BaseGDNodeStats_() *BaseGDNodeStats
    Reset()
    Push(index int, name int)
    Log(stringBuilder *StringMaker, anyType any)
}

func (this *BaseGDNodeStats) BaseGDNodeStats_() *BaseGDNodeStats {
    return this
}


func NewBaseGDNodeStats() *BaseGDNodeStats {
javaObject := new(BaseGDNodeStats)
 return JavaInit_NewBaseGDNodeStats(javaObject, javaObject) }
func JavaInit_NewBaseGDNodeStats(this *BaseGDNodeStats, javaSelf any) *BaseGDNodeStats {
this.javaDesktopSelf = javaSelf

    
    return this
}


func (this *BaseGDNodeStats) Reset() {
}


func (this *BaseGDNodeStats) Push(index int, name int) {
}


func (this *BaseGDNodeStats) Log(stringBuilder *StringMaker, anyType any) {
}


func (this *BaseGDNodeStats) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *BaseGDNodeStats) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
