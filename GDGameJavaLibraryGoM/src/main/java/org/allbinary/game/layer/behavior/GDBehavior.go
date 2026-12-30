/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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

type GDBehavior struct {
javaDesktopSelf any

}

// The Java class GDBehavior has subclasses so its variables are this interface
type IGDBehavior interface {
    GDBehavior_() *GDBehavior
    Process(gameLayerList IBasicArrayList, index int, graphics IGraphics) bool
}

func (this *GDBehavior) GDBehavior_() *GDBehavior {
    return this
}


func NewGDBehavior() *GDBehavior {
javaObject := new(GDBehavior)
 return JavaInit_NewGDBehavior(javaObject, javaObject) }
func JavaInit_NewGDBehavior(this *GDBehavior, javaSelf any) *GDBehavior {
this.javaDesktopSelf = javaSelf

    
    return this
}


func (this *GDBehavior) Process(gameLayerList IBasicArrayList, index int, graphics IGraphics) bool {
gameLayerList = JavaDesktopDynamic(gameLayerList)

graphics = JavaDesktopDynamic(graphics)

        return false
}


func (this *GDBehavior) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *GDBehavior) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
