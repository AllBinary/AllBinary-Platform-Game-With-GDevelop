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

type GDGameResourceInitialization struct {
javaDesktopSelf any

    ResourceInitialization
}

// The Java class GDGameResourceInitialization has subclasses so its variables are this interface
type IGDGameResourceInitialization interface {
    IResourceInitialization
    GDGameResourceInitialization_() *GDGameResourceInitialization
    Init()
}

func (this *GDGameResourceInitialization) GDGameResourceInitialization_() *GDGameResourceInitialization {
    return this
}



func NewGDGameResourceInitialization() *GDGameResourceInitialization {
javaObject := new(GDGameResourceInitialization)
 return JavaInit_NewGDGameResourceInitialization(javaObject, javaObject) }
func JavaInit_NewGDGameResourceInitialization(this *GDGameResourceInitialization, javaSelf any) *GDGameResourceInitialization {
this.javaDesktopSelf = javaSelf

    
    JavaInit_NewResourceInitialization(&this.ResourceInitialization, javaSelf)
    return this
}


// throws Exception
func (this *GDGameResourceInitialization) Init() {
        this.ResourceInitialization.Init()
}


func (this *GDGameResourceInitialization) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *GDGameResourceInitialization) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
