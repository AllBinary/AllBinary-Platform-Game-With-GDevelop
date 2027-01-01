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

type GDFormInputProcessor struct {
}

var GDFormInputProcessor_Instance *GDFormInputProcessor 
var GDFormInputProcessor_GdForm *GDForm 

func NewGDFormInputProcessor() *GDFormInputProcessor {
javaObject := new(GDFormInputProcessor)
 return JavaInit_NewGDFormInputProcessor(javaObject, javaObject) }
func JavaInit_NewGDFormInputProcessor(this *GDFormInputProcessor, javaSelf any) *GDFormInputProcessor {
GDFormInputProcessor_EnsureInitialized()

    
    return this
}


func GDFormInputProcessor_GetInstance() *GDFormInputProcessor {
GDFormInputProcessor_EnsureInitialized()

        return (*GDFormInputProcessor_Instance_Access())
}


func (this *GDFormInputProcessor) Append(gdFormInput IGDFormInput) {
gdFormInput = JavaDesktopDynamic(gdFormInput)

}


func (this *GDFormInputProcessor) Open() {
}


func (this *GDFormInputProcessor) Close() {
}


func (this *GDFormInputProcessor) Reset() {
}


var GDFormInputProcessor_classInit JavaClassInit
func GDFormInputProcessor_EnsureInitialized() {
GDFormInputProcessor_classInit.Ensure(func() {
GDFormInputProcessor_Instance = NewGDFormInputProcessor()
GDFormInputProcessor_GdForm = NewGDForm()
})
}
func GDFormInputProcessor_Instance_Access() **GDFormInputProcessor { GDFormInputProcessor_EnsureInitialized(); return &GDFormInputProcessor_Instance }
func GDFormInputProcessor_GdForm_Access() **GDForm { GDFormInputProcessor_EnsureInitialized(); return &GDFormInputProcessor_GdForm }
