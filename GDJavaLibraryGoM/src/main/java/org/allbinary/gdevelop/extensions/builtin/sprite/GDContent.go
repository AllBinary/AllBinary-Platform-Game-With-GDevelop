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

type GDContent struct {
    TilemapJsonFile string
    TilesetJsonFile string
    TilemapAtlasImage string
    DisplayMode string
    LayerIndex int
    LevelIndex int
    AnimationSpeedScale any
    AnimationFps any
    DirectionList IBasicArrayList
}


func (this *GDContent) initFields() {
    
    
    
    
    
    
    
    
    this.DirectionList = NewBasicArrayListD()
}


func NewGDContent(jsonObject *JSONObject) *GDContent {
    this := &GDContent{}
    this.initFields()
        var projectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = projectStrings
        this.TilemapJsonFile = jsonObject.GetString(projectStrings.TILEMAP_JSON_FILE)
        this.TilesetJsonFile = jsonObject.GetString(projectStrings.TILESET_JSON_FILE)
        this.TilemapAtlasImage = jsonObject.GetString(projectStrings.TILEMAP_ATLAS_IMAGE)
        this.DisplayMode = jsonObject.GetString(projectStrings.DISPLAY_MODE)
        this.LayerIndex = jsonObject.GetInt(projectStrings.LAYER_INDEX)
        var levelIndex int = 0; _ = levelIndex
        if jsonObject.Has(projectStrings.LEVEL_INDEX) {
            levelIndex = jsonObject.GetInt(projectStrings.LEVEL_INDEX)
        }
        this.LevelIndex = levelIndex
        this.AnimationSpeedScale = fmt.Sprint(jsonObject.GetDouble(projectStrings.ANIMATION_SPEED_SCALE))
        this.AnimationFps = fmt.Sprint(jsonObject.GetDouble(projectStrings.ANIMATION_FPS))
    return this
}

