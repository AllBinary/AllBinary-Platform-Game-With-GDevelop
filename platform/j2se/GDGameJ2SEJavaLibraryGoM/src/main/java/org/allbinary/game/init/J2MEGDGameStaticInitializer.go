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

type J2MEGDGameStaticInitializer struct {
    GDGameStaticInitializer
}



func NewJ2MEGDGameStaticInitializer(resourceInitializationArray []IResourceInitialization, portion int) *J2MEGDGameStaticInitializer {
javaObject := new(J2MEGDGameStaticInitializer)
 return JavaInit_NewJ2MEGDGameStaticInitializer(javaObject, javaObject, resourceInitializationArray, portion) }
func JavaInit_NewJ2MEGDGameStaticInitializer(this *J2MEGDGameStaticInitializer, javaSelf any, resourceInitializationArray []IResourceInitialization, portion int) *J2MEGDGameStaticInitializer {
    
        JavaInit_NewGDGameStaticInitializer(&this.GDGameStaticInitializer, javaSelf, resourceInitializationArray, portion)
    return this
}


// throws Exception
func (this *J2MEGDGameStaticInitializer) InitFeatureResources() {
        FeaturedAnimationInterfaceFactoryInterfaceFactory_GetInstance().Add(NewGDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_IMAGE_ANIMATIONS))
}

