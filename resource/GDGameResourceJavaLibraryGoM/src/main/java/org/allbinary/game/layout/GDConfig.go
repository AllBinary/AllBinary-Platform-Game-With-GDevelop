/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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

type GDConfig struct {
    FingerControls bool
    ExactText bool
}

var GDConfig_Instance *GDConfig 

func (this *GDConfig) initFields() {
    
    
}

func NewGDConfig() *GDConfig {
javaObject := new(GDConfig)
 return JavaInit_NewGDConfig(javaObject, javaObject) }
func JavaInit_NewGDConfig(this *GDConfig, javaSelf any) *GDConfig {
GDConfig_EnsureInitialized()

    
    this.initFields()
    return this
}


func GDConfig_GetInstance() *GDConfig {
GDConfig_EnsureInitialized()

        return (*GDConfig_Instance_Access())
}


func (this *GDConfig) GetScale() float32 {
        if AndroidUtil_IsAndroid() {
            return 0.75
        } else {
            return 1.0
        }
    panic("unreachable")
}


func (this *GDConfig) GetScale2() float32 {
        if AndroidUtil_IsAndroid() {
            return 0.75
        } else {
            return 2.0
        }
    panic("unreachable")
}


func (this *GDConfig) GetInverseScale() float32 {
        if AndroidUtil_IsAndroid() {
            return 1.0
        } else {
            return 0.75
        }
    panic("unreachable")
}


func (this *GDConfig) GetScaleHack() int {
        if SWTUtil_IsSWT || AndroidUtil_IsAndroid() {
            return 2
        } else {
            return 3
        }
    panic("unreachable")
}


func (this *GDConfig) GetFontScale(fontSize float32) float32 {
        if AndroidUtil_IsAndroid() {
            return fontSize
        } else {
            return fontSize / 2.0
        }
    panic("unreachable")
}


func (this *GDConfig) GetGameScale(androidScale float32, htmlScale float32, j2seScale float32) float32 {
        if AndroidUtil_IsAndroid() {
            return androidScale
        } else {
            if J2MEUtil_IsHTML() {
                return htmlScale
            } else {
                return j2seScale
            }
        }
    panic("unreachable")
}


func (this *GDConfig) SetFingerControls(fingerControls bool) {
        this.FingerControls = fingerControls
}


func (this *GDConfig) IsFingerControls() bool {
        return this.FingerControls
}


func (this *GDConfig) SetExactText(exactText bool) {
        this.ExactText = exactText
}


func (this *GDConfig) GetTextScale(layoutScale float32) float32 {
        return func() float32 { if this.ExactText { return 1.0 }; return this.GetScaleThreed(layoutScale) }()
}


func (this *GDConfig) GetScaleThreed(layoutScale float32) float32 {
        var features *Features = Features_GetInstance(); _ = features
        var openGLFeatureFactory *OpenGLFeatureFactory = OpenGLFeatureFactory_GetInstance(); _ = openGLFeatureFactory
        var isThreed bool = false; _ = isThreed
        if features.IsFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.IsFeature(openGLFeatureFactory.OPENGL_3D) {
            isThreed = true
        }
        if AndroidUtil_IsAndroid() && isThreed {
            return layoutScale
        } else {
            return 1.0
        }
    panic("unreachable")
}


var GDConfig_classInit JavaClassInit
func GDConfig_EnsureInitialized() {
GDConfig_classInit.Ensure(func() {
GDConfig_Instance = NewGDConfig()
})
}
func GDConfig_Instance_Access() **GDConfig { GDConfig_EnsureInitialized(); return &GDConfig_Instance }
