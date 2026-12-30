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

type GDVariableNameUtil struct {
    NOT_FOUND any
}

var GDVariableNameUtil_Instance *GDVariableNameUtil 

func (this *GDVariableNameUtil) initFields() {
    this.NOT_FOUND = NullUtil_GetInstance().NULL_OBJECT
}


func GDVariableNameUtil_GetInstance() *GDVariableNameUtil {
GDVariableNameUtil_EnsureInitialized()

        return (*GDVariableNameUtil_Instance_Access())
}


func NewGDVariableNameUtil() *GDVariableNameUtil {
javaObject := new(GDVariableNameUtil)
 return JavaInit_NewGDVariableNameUtil(javaObject, javaObject) }
func JavaInit_NewGDVariableNameUtil(this *GDVariableNameUtil, javaSelf any) *GDVariableNameUtil {
GDVariableNameUtil_EnsureInitialized()

    
    this.initFields()
    return this
}


func (this *GDVariableNameUtil) Convert_1(old int, value any) int {
        return func() int { if Java_IsNumber(value) { return Java_NumberIntValue((func() any { value := any(value); if value == nil { var zero any; return zero }; return value.(any) }())) }; return old }()
}

// Java overloads of GDVariableNameUtil.convert
func (this *GDVariableNameUtil) Convert(args ...any) any {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 2 && pass > 0 && Java_IsArg[int](args[0], pass) && Java_IsArg[any](args[1], pass) {
            return this.Convert_1(Java_Arg[int](args[0]), Java_Arg[any](args[1]))
        }
        if len(args) == 2 && pass > 0 && Java_IsArg[int64](args[0], pass) && Java_IsArg[any](args[1], pass) {
            return this.Convert_2(Java_Arg[int64](args[0]), Java_Arg[any](args[1]))
        }
        if len(args) == 2 && pass > 0 && Java_IsArg[float32](args[0], pass) && Java_IsArg[any](args[1], pass) {
            return this.Convert_3(Java_Arg[float32](args[0]), Java_Arg[any](args[1]))
        }
        if len(args) == 2 && pass > 0 && Java_IsArg[float64](args[0], pass) && Java_IsArg[any](args[1], pass) {
            return this.Convert_4(Java_Arg[float64](args[0]), Java_Arg[any](args[1]))
        }
        if len(args) == 2 && pass > 0 && Java_IsArg[bool](args[0], pass) && Java_IsArg[any](args[1], pass) {
            return this.Convert_5(Java_Arg[bool](args[0]), Java_Arg[any](args[1]))
        }
        if len(args) == 2 && pass > 0 && Java_IsArg[string](args[0], pass) && Java_IsArg[any](args[1], pass) {
            return this.Convert_6(Java_Arg[string](args[0]), Java_Arg[any](args[1]))
        }
    }
    panic("No Java overload of GDVariableNameUtil.convert for the arguments")
}


func (this *GDVariableNameUtil) Convert_2(old int64, value any) int64 {
        return func() int64 { if Java_IsNumber(value) { return Java_NumberLongValue((func() any { value := any(value); if value == nil { var zero any; return zero }; return value.(any) }())) }; return old }()
}


func (this *GDVariableNameUtil) Convert_3(old float32, value any) float32 {
        return func() float32 { if Java_IsNumber(value) { return Java_NumberFloatValue((func() any { value := any(value); if value == nil { var zero any; return zero }; return value.(any) }())) }; return old }()
}


func (this *GDVariableNameUtil) Convert_4(old float64, value any) float64 {
        return func() float64 { if Java_IsNumber(value) { return Java_NumberDoubleValue((func() any { value := any(value); if value == nil { var zero any; return zero }; return value.(any) }())) }; return old }()
}


func (this *GDVariableNameUtil) Convert_5(old bool, value any) bool {
        return func() bool { if func() bool { _, ok := any(value).(bool); return ok }() { return (func() bool { value := any(value); if value == nil { var zero bool; return zero }; return value.(bool) }()) }; return old }()
}


func (this *GDVariableNameUtil) ArrayValue(current any, value any) any {
        if value != nil && reflect.TypeOf(current) == reflect.TypeOf(value) {
            return func() any { value := any(value); if value == nil { var zero any; return zero }; return value.(any) }()
        }
        return current
}


func (this *GDVariableNameUtil) Convert_6(old string, value any) string {
        return JavaDesktopString(value)
}


var GDVariableNameUtil_classInit JavaClassInit
func GDVariableNameUtil_EnsureInitialized() {
GDVariableNameUtil_classInit.Ensure(func() {
GDVariableNameUtil_Instance = NewGDVariableNameUtil()
})
}
func GDVariableNameUtil_Instance_Access() **GDVariableNameUtil { GDVariableNameUtil_EnsureInitialized(); return &GDVariableNameUtil_Instance }
