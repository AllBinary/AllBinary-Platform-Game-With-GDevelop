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

type GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory struct {
javaDesktopSelf any

    BaseResourceAnimationInterfaceFactoryInterfaceFactory
}

// The Java class GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory has subclasses so its variables are this interface
type IGDGameImageBasedAnimationInterfaceFactoryInterfaceFactory interface {
    IBaseResourceAnimationInterfaceFactoryInterfaceFactory
    GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_() *GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory
    Init(level int)
    InitImageCache(imageCache IImageCache, level int)
    IsLoadingLevel(level int) bool
    IsFeature() bool
    AddRectangles()
}

func (this *GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory) GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_() *GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory {
    return this
}

var GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_DEFAULT_IMAGE_ANIMATIONS string = "Image Animations"


func NewGDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(name string) *GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory {
javaObject := new(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory)
 return JavaInit_NewGDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(javaObject, javaObject, name) }
func JavaInit_NewGDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(this *GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory, javaSelf any, name string) *GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory {
this.javaDesktopSelf = javaSelf

    
        JavaInit_NewBaseResourceAnimationInterfaceFactoryInterfaceFactory(&this.BaseResourceAnimationInterfaceFactoryInterfaceFactory, javaSelf, name, StdUtil_GetInstance().CreateHashtable(), StdUtil_GetInstance().CreateHashtable(), StdUtil_GetInstance().CreateHashtable())
    return this
}


// throws Exception
func (this *GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory) Init(level int) {
        this.InitImageCache(ImageCacheFactory_GetInstance(), level)
}


// throws Exception
func (this *GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory) InitImageCache(imageCache IImageCache, level int) {
imageCache = JavaDesktopDynamic(imageCache)

        if this.IsInitialized() {
            return
        }
        var portion int = 120; _ = portion
        var loadingString string = Java_ObjectToString(this) + " Loading: "; _ = loadingString
        var index int = 0; _ = index
        var progressCanvas IProgressCanvas = ProgressCanvasFactory_GetInstance(); _ = progressCanvas
        progressCanvas.AddNormalPortion(portion, loadingString + JavaDesktopString(Java_PostIncrement(&index)))
        this.AddRectangles()
        progressCanvas.AddNormalPortion(portion, loadingString + JavaDesktopString(Java_PostIncrement(&index)))
        this.BaseResourceAnimationInterfaceFactoryInterfaceFactory.Init(level)
}


func (this *GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory) IsLoadingLevel(level int) bool {
        if level > 0 && level < Integer_MAX_VALUE - 100 {
            return true
        } else {
            return this.BaseResourceAnimationInterfaceFactoryInterfaceFactory.IsLoadingLevel(level)
        }
    panic("unreachable")
}


func (this *GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory) IsFeature() bool {
        var features *Features = Features_GetInstance(); _ = features
        if features.IsFeature(GraphicsFeatureFactory_GetInstance().IMAGE_GRAPHICS) && features.IsFeature(GraphicsFeatureFactory_GetInstance().IMAGE_TO_ARRAY_GRAPHICS) && !features.IsDefault(OpenGLFeatureFactory_GetInstance().OPENGL) {
            return true
        } else {
            return false
        }
    panic("unreachable")
}


// throws Exception
func (this *GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory) AddRectangles() {
}


func (this *GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
