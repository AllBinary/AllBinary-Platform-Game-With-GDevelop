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

type GDGameClientInformationInterfaceFactory struct {
    ClientInformationFactory
}

var GDGameClientInformationInterfaceFactory_Instance IClientInformationFactory 

func NewGDGameClientInformationInterfaceFactory() *GDGameClientInformationInterfaceFactory {
javaObject := new(GDGameClientInformationInterfaceFactory)
 return JavaInit_NewGDGameClientInformationInterfaceFactory(javaObject, javaObject) }
func JavaInit_NewGDGameClientInformationInterfaceFactory(this *GDGameClientInformationInterfaceFactory, javaSelf any) *GDGameClientInformationInterfaceFactory {
GDGameClientInformationInterfaceFactory_EnsureInitialized()

    
    JavaInit_NewClientInformationFactory(&this.ClientInformationFactory, javaSelf)
    return this
}


func GDGameClientInformationInterfaceFactory_GetFactoryInstance() IClientInformationFactory {
GDGameClientInformationInterfaceFactory_EnsureInitialized()

        return (*GDGameClientInformationInterfaceFactory_Instance_Access())
}


func (this *GDGameClientInformationInterfaceFactory) GetInstance() IClientInformation {
        return (*GDGamePCClientInformation_Instance_Access())
}


var GDGameClientInformationInterfaceFactory_classInit JavaClassInit
func GDGameClientInformationInterfaceFactory_EnsureInitialized() {
GDGameClientInformationInterfaceFactory_classInit.Ensure(func() {
GDGameClientInformationInterfaceFactory_Instance = NewGDGameClientInformationInterfaceFactory()
})
}
func GDGameClientInformationInterfaceFactory_Instance_Access() *IClientInformationFactory { GDGameClientInformationInterfaceFactory_EnsureInitialized(); return &GDGameClientInformationInterfaceFactory_Instance }
