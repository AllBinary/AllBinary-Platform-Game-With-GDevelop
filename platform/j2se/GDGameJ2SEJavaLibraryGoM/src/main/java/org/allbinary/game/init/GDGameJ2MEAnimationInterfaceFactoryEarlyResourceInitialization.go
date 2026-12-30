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

type GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization struct {
    ResourceInitialization
}



func NewGDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization() *GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization {
javaObject := new(GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization)
 return JavaInit_NewGDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization(javaObject, javaObject) }
func JavaInit_NewGDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization(this *GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization, javaSelf any) *GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization {
    
    JavaInit_NewResourceInitialization(&this.ResourceInitialization, javaSelf)
    return this
}


// throws Exception
func (this *GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization) Init() {
        var featuredAnimationInterfaceFactoryInterfaceFactory *FeaturedAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory_GetInstance(); _ = featuredAnimationInterfaceFactoryInterfaceFactory
        featuredAnimationInterfaceFactoryInterfaceFactory.Add(NewGDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_EARLY_IMAGE_ANIMATIONS))
        featuredAnimationInterfaceFactoryInterfaceFactory.Add(NewGDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory())
}

