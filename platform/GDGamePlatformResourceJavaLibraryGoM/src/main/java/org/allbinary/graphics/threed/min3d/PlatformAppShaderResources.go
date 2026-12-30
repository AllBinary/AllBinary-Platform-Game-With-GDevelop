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

type PlatformAppShaderResources struct {
}

var PlatformAppShaderResources_Instance *PlatformAppShaderResources 

func NewPlatformAppShaderResources() *PlatformAppShaderResources {
javaObject := new(PlatformAppShaderResources)
 return JavaInit_NewPlatformAppShaderResources(javaObject, javaObject) }
func JavaInit_NewPlatformAppShaderResources(this *PlatformAppShaderResources, javaSelf any) *PlatformAppShaderResources {
PlatformAppShaderResources_EnsureInitialized()

    
    return this
}


func PlatformAppShaderResources_GetInstance() *PlatformAppShaderResources {
PlatformAppShaderResources_EnsureInitialized()

        return (*PlatformAppShaderResources_Instance_Access())
}


func (this *PlatformAppShaderResources) Add() {
}


var PlatformAppShaderResources_classInit JavaClassInit
func PlatformAppShaderResources_EnsureInitialized() {
PlatformAppShaderResources_classInit.Ensure(func() {
PlatformAppShaderResources_Instance = NewPlatformAppShaderResources()
})
}
func PlatformAppShaderResources_Instance_Access() **PlatformAppShaderResources { PlatformAppShaderResources_EnsureInitialized(); return &PlatformAppShaderResources_Instance }
