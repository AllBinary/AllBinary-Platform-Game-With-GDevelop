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

type GDObjectFactory struct {
javaDesktopSelf any

}

// The Java class GDObjectFactory has subclasses so its variables are this interface
type IGDObjectFactory interface {
    GDObjectFactory_() *GDObjectFactory
    Get(width int, height int, name string) IGDObject
}

func (this *GDObjectFactory) GDObjectFactory_() *GDObjectFactory {
    return this
}


func NewGDObjectFactory() *GDObjectFactory {
javaObject := new(GDObjectFactory)
 return JavaInit_NewGDObjectFactory(javaObject, javaObject) }
func JavaInit_NewGDObjectFactory(this *GDObjectFactory, javaSelf any) *GDObjectFactory {
this.javaDesktopSelf = javaSelf

    
    return this
}


func (this *GDObjectFactory) Get(width int, height int, name string) IGDObject {
        panic(errors.New(fmt.Sprint()))
}


func (this *GDObjectFactory) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *GDObjectFactory) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
