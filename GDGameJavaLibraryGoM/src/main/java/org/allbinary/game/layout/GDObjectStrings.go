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

type GDObjectStrings struct {
    GDOBJECT string
    NAME string
    GD_GAME_LAYER_WAS_NULL string
    CALLING_GDNODE string
}

var GDObjectStrings_Instance *GDObjectStrings 

func (this *GDObjectStrings) initFields() {
    this.GDOBJECT = "GDObject"
    this.NAME = "name"
    this.GD_GAME_LAYER_WAS_NULL = "GDGameLayer was null"
    this.CALLING_GDNODE = " calling GDNode: "
}

func NewGDObjectStrings() *GDObjectStrings {
javaObject := new(GDObjectStrings)
 return JavaInit_NewGDObjectStrings(javaObject, javaObject) }
func JavaInit_NewGDObjectStrings(this *GDObjectStrings, javaSelf any) *GDObjectStrings {
GDObjectStrings_EnsureInitialized()

    
    this.initFields()
    return this
}


func GDObjectStrings_GetInstance() *GDObjectStrings {
GDObjectStrings_EnsureInitialized()

        return (*GDObjectStrings_Instance_Access())
}


var GDObjectStrings_classInit JavaClassInit
func GDObjectStrings_EnsureInitialized() {
GDObjectStrings_classInit.Ensure(func() {
GDObjectStrings_Instance = NewGDObjectStrings()
})
}
func GDObjectStrings_Instance_Access() **GDObjectStrings { GDObjectStrings_EnsureInitialized(); return &GDObjectStrings_Instance }
