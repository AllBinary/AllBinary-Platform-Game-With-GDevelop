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

type GDGameGameFeatures struct {
    GRAPHICS_OPTIONS string
}

// Implements InitInterface


func (this *GDGameGameFeatures) initFields() {
    this.GRAPHICS_OPTIONS = "Graphics Options"
}


func NewGDGameGameFeatures() *GDGameGameFeatures {
javaObject := new(GDGameGameFeatures)
 return JavaInit_NewGDGameGameFeatures(javaObject, javaObject) }
func JavaInit_NewGDGameGameFeatures(this *GDGameGameFeatures, javaSelf any) *GDGameGameFeatures {
    
    this.initFields()
    return this
}


func (this *GDGameGameFeatures) Init() {
        var sensorFeatureFactory *SensorFeatureFactory = SensorFeatureFactory_GetInstance(); _ = sensorFeatureFactory
        var gameFeatureFactory *GameFeatureFactory = GameFeatureFactory_GetInstance(); _ = gameFeatureFactory
        var gameConfigurationSingleton *GameConfigurationSingleton = GameConfigurationSingleton_GetInstance(); _ = gameConfigurationSingleton
        var gameConfigurationCentral *GameConfigurationCentral = GameConfigurationCentral_GetInstance(); _ = gameConfigurationCentral
        gameConfigurationSingleton.Add(gameConfigurationCentral.VIBRATION)
        gameConfigurationSingleton.Add(gameConfigurationCentral.ORIENTATION)
        gameConfigurationSingleton.Add(gameConfigurationCentral.SPEED)
        var multipleList IBasicArrayList = NewBasicArrayListD(); _ = multipleList
        multipleList.Add(gameFeatureFactory.SOUND)
        multipleList.Add(gameFeatureFactory.SCREEN_SHAKE)
        GameFeatureChoiceGroups_GetMultipleInstance().Add(this.GRAPHICS_OPTIONS, multipleList)
}

