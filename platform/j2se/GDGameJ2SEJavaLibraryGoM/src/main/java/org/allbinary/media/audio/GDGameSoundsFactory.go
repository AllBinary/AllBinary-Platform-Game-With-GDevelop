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

type GDGameSoundsFactory struct {
}

var GDGameSoundsFactory_STATIC SoundsFactoryInterface 

func NewGDGameSoundsFactory() *GDGameSoundsFactory {
javaObject := new(GDGameSoundsFactory)
 return JavaInit_NewGDGameSoundsFactory(javaObject, javaObject) }
func JavaInit_NewGDGameSoundsFactory(this *GDGameSoundsFactory, javaSelf any) *GDGameSoundsFactory {
GDGameSoundsFactory_EnsureInitialized()

    
    return this
}


func GDGameSoundsFactory_GetInstance() SoundsFactoryInterface {
GDGameSoundsFactory_EnsureInitialized()

        return (*GDGameSoundsFactory_STATIC_Access())
}


var GDGameSoundsFactory_classInit JavaClassInit
func GDGameSoundsFactory_EnsureInitialized() {
GDGameSoundsFactory_classInit.Ensure(func() {
GDGameSoundsFactory_STATIC = NewGDGameSounds()
})
}
func GDGameSoundsFactory_STATIC_Access() *SoundsFactoryInterface { GDGameSoundsFactory_EnsureInitialized(); return &GDGameSoundsFactory_STATIC }
