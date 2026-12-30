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

type NativeBareMain struct {
}


func NewNativeBareMain() *NativeBareMain {
javaObject := new(NativeBareMain)
 return JavaInit_NewNativeBareMain(javaObject, javaObject) }
func JavaInit_NewNativeBareMain(this *NativeBareMain, javaSelf any) *NativeBareMain {
    
    return this
}


func NativeBareMain_Main(args []string) {
        BareMain_Main2(args, "GDGameDesktopMIDlet", "/gd_icon.ico", 1280, 720, false, false)
}

