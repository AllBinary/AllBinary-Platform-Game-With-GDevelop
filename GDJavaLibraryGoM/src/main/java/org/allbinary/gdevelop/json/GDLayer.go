/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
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

type GDLayer struct {
    Name string
    IsVisible bool
    IsLightingLayer bool
    FollowBaseLayerCamera bool
    AmbientLightBasicColor *BasicColor
    CameraList IBasicArrayList
    EffectsList IBasicArrayList
}


func (this *GDLayer) initFields() {
    
    
    
    
    
    this.CameraList = NewBasicArrayListD()
    this.EffectsList = NewBasicArrayListD()
}


func NewGDLayer(jsonObject *JSONObject) *GDLayer {
    this := &GDLayer{}
    this.initFields()
        var gdProjectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = gdProjectStrings
        var name string; _ = name
        if jsonObject.Has(gdProjectStrings.NAME) {
            name = jsonObject.GetString(gdProjectStrings.NAME)
        } else {
            name = strconv.FormatInt(int64(this.HashCode()), 16)
        }
        this.Name = name
        var isVisible bool; _ = isVisible
        if jsonObject.Has(gdProjectStrings.VISIBILITY) {
            isVisible = jsonObject.GetBoolean(gdProjectStrings.VISIBILITY)
        } else {
            isVisible = false
        }
        this.IsVisible = isVisible
        var isLightingLayer bool; _ = isLightingLayer
        if jsonObject.Has(gdProjectStrings.IS_LIGHTING_LAYER) {
            isLightingLayer = jsonObject.GetBoolean(gdProjectStrings.IS_LIGHTING_LAYER)
        } else {
            isLightingLayer = false
        }
        this.IsLightingLayer = isLightingLayer
        var followBaseLayerCamera bool; _ = followBaseLayerCamera
        if jsonObject.Has(gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA) {
            followBaseLayerCamera = jsonObject.GetBoolean(gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA)
        } else {
            followBaseLayerCamera = false
        }
        this.FollowBaseLayerCamera = followBaseLayerCamera
        var ambientLightBasicColor *BasicColor; _ = ambientLightBasicColor
        if jsonObject.Has(gdProjectStrings.AMBIENT_LIGHT_COLOR_R) {
            ambientLightBasicColor = BasicColorFactory_GetInstance().CreateInstanceARGB(BasicColorUtil_GetInstance().ALPHA, jsonObject.GetInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_R), jsonObject.GetInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_G), jsonObject.GetInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_B), this.Name)
        } else {
            ambientLightBasicColor = BasicColorFactory_GetInstance().BLACK
        }
        this.AmbientLightBasicColor = ambientLightBasicColor
        if jsonObject.Has(gdProjectStrings.CAMERAS) {
            var camerasJSONArray *JSONArray = jsonObject.GetJSONArray(gdProjectStrings.CAMERAS); _ = camerasJSONArray
            var size int = camerasJSONArray.Length(); _ = size
            var nextJSONObject *JSONObject; _ = nextJSONObject
            for index := int(0); index < size; index++ {
                nextJSONObject = camerasJSONArray.GetJSONObject(index)
                this.CameraList.Add(NewGDLayer(nextJSONObject))
            }
        }
    return this
}

