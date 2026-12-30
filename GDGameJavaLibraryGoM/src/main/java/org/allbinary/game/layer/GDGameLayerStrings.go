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

type GDGameLayerStrings struct {
    ADD_FORCE_AL string
    LENGTH string
    MULTIPLE_TIMES string
}

var GDGameLayerStrings_Instance *GDGameLayerStrings 

func (this *GDGameLayerStrings) initFields() {
    this.ADD_FORCE_AL = "AddForceUsingPolarCoordinates"
    this.LENGTH = "length: "
    this.MULTIPLE_TIMES = "Attempting to add to cache more than 1 time: "
}

func NewGDGameLayerStrings() *GDGameLayerStrings {
javaObject := new(GDGameLayerStrings)
 return JavaInit_NewGDGameLayerStrings(javaObject, javaObject) }
func JavaInit_NewGDGameLayerStrings(this *GDGameLayerStrings, javaSelf any) *GDGameLayerStrings {
GDGameLayerStrings_EnsureInitialized()

    
    this.initFields()
    return this
}


func GDGameLayerStrings_GetInstance() *GDGameLayerStrings {
GDGameLayerStrings_EnsureInitialized()

        return (*GDGameLayerStrings_Instance_Access())
}


var GDGameLayerStrings_classInit JavaClassInit
func GDGameLayerStrings_EnsureInitialized() {
GDGameLayerStrings_classInit.Ensure(func() {
GDGameLayerStrings_Instance = NewGDGameLayerStrings()
})
}
func GDGameLayerStrings_Instance_Access() **GDGameLayerStrings { GDGameLayerStrings_EnsureInitialized(); return &GDGameLayerStrings_Instance }
