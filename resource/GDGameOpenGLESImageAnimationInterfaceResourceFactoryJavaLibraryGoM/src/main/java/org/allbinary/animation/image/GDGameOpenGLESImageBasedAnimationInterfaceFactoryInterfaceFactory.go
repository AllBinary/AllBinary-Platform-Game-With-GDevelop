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

type GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory struct {
    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory
}



func NewGDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory() *GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory {
javaObject := new(GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory)
 return JavaInit_NewGDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory(javaObject, javaObject) }
func JavaInit_NewGDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory(this *GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory, javaSelf any) *GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory {
    
        JavaInit_NewGDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(&this.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory, javaSelf, "OpenGL Image Animations")
    return this
}


// throws Exception
func (this *GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory) Init(level int) {
        this.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.InitImageCache(OpenGLImageCacheFactory_GetInstance(), level)
}


func (this *GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory) IsFeature() bool {
        var features *Features = Features_GetInstance(); _ = features
        if features.IsFeature(GraphicsFeatureFactory_GetInstance().IMAGE_GRAPHICS) && features.IsFeature(GraphicsFeatureFactory_GetInstance().IMAGE_TO_ARRAY_GRAPHICS) && features.IsDefault(OpenGLFeatureFactory_GetInstance().OPENGL) {
            return true
        } else {
            return false
        }
    panic("unreachable")
}

