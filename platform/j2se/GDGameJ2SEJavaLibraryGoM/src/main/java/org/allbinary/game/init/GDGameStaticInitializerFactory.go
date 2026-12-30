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

type GDGameStaticInitializerFactory struct {
    BasicBuildGameInitializerFactory
}

var GDGameStaticInitializerFactory_STATIC GameInitializationInterface 

func NewGDGameStaticInitializerFactory() *GDGameStaticInitializerFactory {
javaObject := new(GDGameStaticInitializerFactory)
 return JavaInit_NewGDGameStaticInitializerFactory(javaObject, javaObject) }
func JavaInit_NewGDGameStaticInitializerFactory(this *GDGameStaticInitializerFactory, javaSelf any) *GDGameStaticInitializerFactory {
GDGameStaticInitializerFactory_EnsureInitialized()

    
    JavaInit_NewBasicBuildGameInitializerFactory(&this.BasicBuildGameInitializerFactory, javaSelf)
    return this
}


func (this *GDGameStaticInitializerFactory) GetInstance() GameInitializationInterface {
        return (*GDGameStaticInitializerFactory_STATIC_Access())
}


var GDGameStaticInitializerFactory_classInit JavaClassInit
func GDGameStaticInitializerFactory_EnsureInitialized() {
GDGameStaticInitializerFactory_classInit.Ensure(func() {
GDGameStaticInitializerFactory_STATIC = NewJ2MEGDGameStaticInitializer([]IResourceInitialization{NewGDGameJ2MEEarlyResourceInitialization(), NewGDGameResourceInitialization(), NewGDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization(), NewGDGameJ2MEAnimationInterfaceFactoryResourceInitialization()}, 15)
})
}
func GDGameStaticInitializerFactory_STATIC_Access() *GameInitializationInterface { GDGameStaticInitializerFactory_EnsureInitialized(); return &GDGameStaticInitializerFactory_STATIC }
