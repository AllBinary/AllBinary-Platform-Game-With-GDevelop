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

type GDGameHelpPaintable struct {
    HelpPaintable
}

var GDGameHelpPaintable_SINGLETON IHelpPaintable 


func GDGameHelpPaintable_GetInstance() IHelpPaintable {
GDGameHelpPaintable_EnsureInitialized()

        return (*GDGameHelpPaintable_SINGLETON_Access())
}


func NewGDGameHelpPaintable() *GDGameHelpPaintable {
javaObject := new(GDGameHelpPaintable)
 return JavaInit_NewGDGameHelpPaintable(javaObject, javaObject) }
func JavaInit_NewGDGameHelpPaintable(this *GDGameHelpPaintable, javaSelf any) *GDGameHelpPaintable {
GDGameHelpPaintable_EnsureInitialized()

    
        JavaInit_NewHelpPaintable(&this.HelpPaintable, javaSelf, "Help Screen", BasicColorFactory_GetInstance().BLACK, BasicColorFactory_GetInstance().RED)
        this.SetInputInfoP([]string{"Line 1", "Line 2"})
    return this
}


var GDGameHelpPaintable_classInit JavaClassInit
func GDGameHelpPaintable_EnsureInitialized() {
GDGameHelpPaintable_classInit.Ensure(func() {
GDGameHelpPaintable_SINGLETON = NewGDGameHelpPaintable()
})
}
func GDGameHelpPaintable_SINGLETON_Access() *IHelpPaintable { GDGameHelpPaintable_EnsureInitialized(); return &GDGameHelpPaintable_SINGLETON }
