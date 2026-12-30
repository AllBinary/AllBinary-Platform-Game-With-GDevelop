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

type GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory struct {
javaDesktopSelf any

    BaseResourceAnimationInterfaceFactoryInterfaceFactory
}

// The Java class GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory has subclasses so its variables are this interface
type IGDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory interface {
    IBaseResourceAnimationInterfaceFactoryInterfaceFactory
    GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_() *GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
    Init(level int)
    InitImageCache(imageCache IImageCache, level int)
    IsFeature() bool
    IsLoadingLevel(level int) bool
    AddRectangles()
}

func (this *GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_() *GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
    return this
}

var GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_EARLY_IMAGE_ANIMATIONS string = "Early Image Animations"


func NewGDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(name string) *GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
javaObject := new(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
 return JavaInit_NewGDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(javaObject, javaObject, name) }
func JavaInit_NewGDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this *GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory, javaSelf any, name string) *GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory {
this.javaDesktopSelf = javaSelf

    
        JavaInit_NewBaseResourceAnimationInterfaceFactoryInterfaceFactory(&this.BaseResourceAnimationInterfaceFactoryInterfaceFactory, javaSelf, name, StdUtil_GetInstance().CreateHashtable(), StdUtil_GetInstance().CreateHashtable(), StdUtil_GetInstance().CreateHashtable())
    return this
}


// throws Exception
func (this *GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) Init(level int) {
        this.InitImageCache(ImageCacheFactory_GetInstance(), level)
}


// throws Exception
func (this *GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) InitImageCache(imageCache IImageCache, level int) {
imageCache = JavaDesktopDynamic(imageCache)

        if this.IsInitialized() {
            return
        }
        this.BaseResourceAnimationInterfaceFactoryInterfaceFactory.Init(level)
}


func (this *GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) IsFeature() bool {
        var features *Features = Features_GetInstance(); _ = features
        if features.IsFeature(GraphicsFeatureFactory_GetInstance().IMAGE_GRAPHICS) && features.IsFeature(GraphicsFeatureFactory_GetInstance().IMAGE_TO_ARRAY_GRAPHICS) && !features.IsDefault(OpenGLFeatureFactory_GetInstance().OPENGL) {
            return true
        } else {
            return false
        }
    panic("unreachable")
}


func (this *GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) IsLoadingLevel(level int) bool {
        if level == ResourceLoadingLevelFactory_GetInstance().LOAD_EARLY.GetLevel() {
            return true
        } else {
            return this.BaseResourceAnimationInterfaceFactoryInterfaceFactory.IsLoadingLevel(level)
        }
    panic("unreachable")
}


// throws Exception
func (this *GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) AddRectangles() {
}


func (this *GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
