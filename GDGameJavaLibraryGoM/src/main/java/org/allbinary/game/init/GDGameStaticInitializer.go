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

type GDGameStaticInitializer struct {
javaDesktopSelf any

    CommonGameInitialization
}

// The Java class GDGameStaticInitializer has subclasses so its variables are this interface
type IGDGameStaticInitializer interface {
    ICommonGameInitialization
    GDGameStaticInitializer_() *GDGameStaticInitializer
    InitGame()
}

func (this *GDGameStaticInitializer) GDGameStaticInitializer_() *GDGameStaticInitializer {
    return this
}



func NewGDGameStaticInitializer(resourceInitializationArray []IResourceInitialization, portion int) *GDGameStaticInitializer {
javaObject := new(GDGameStaticInitializer)
 return JavaInit_NewGDGameStaticInitializer(javaObject, javaObject, resourceInitializationArray, portion) }
func JavaInit_NewGDGameStaticInitializer(this *GDGameStaticInitializer, javaSelf any, resourceInitializationArray []IResourceInitialization, portion int) *GDGameStaticInitializer {
this.javaDesktopSelf = javaSelf

    
        JavaInit_NewCommonGameInitialization(&this.CommonGameInitialization, javaSelf, resourceInitializationArray, portion)
    return this
}


// throws Exception
func (this *GDGameStaticInitializer) InitGame() {
}


func (this *GDGameStaticInitializer) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *GDGameStaticInitializer) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
