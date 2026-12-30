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

type GDInitialVariables struct {
}

var GDInitialVariables_Instance *GDInitialVariables 

func NewGDInitialVariables() *GDInitialVariables {
javaObject := new(GDInitialVariables)
 return JavaInit_NewGDInitialVariables(javaObject, javaObject) }
func JavaInit_NewGDInitialVariables(this *GDInitialVariables, javaSelf any) *GDInitialVariables {
GDInitialVariables_EnsureInitialized()

    
    return this
}


func GDInitialVariables_GetInstance() *GDInitialVariables {
GDInitialVariables_EnsureInitialized()

        return (*GDInitialVariables_Instance_Access())
}


func (this *GDInitialVariables) Reset() {
}


var GDInitialVariables_classInit JavaClassInit
func GDInitialVariables_EnsureInitialized() {
GDInitialVariables_classInit.Ensure(func() {
GDInitialVariables_Instance = NewGDInitialVariables()
})
}
func GDInitialVariables_Instance_Access() **GDInitialVariables { GDInitialVariables_EnsureInitialized(); return &GDInitialVariables_Instance }
