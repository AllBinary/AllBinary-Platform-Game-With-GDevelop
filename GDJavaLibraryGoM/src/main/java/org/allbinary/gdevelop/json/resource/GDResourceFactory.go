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

type GDResourceFactory struct {
    LogUtil *LogUtil
    KIND string
    IMAGE string
    AUDIO string
    ATLAS string
    SPINE string
    MODEL_3D string
    FONT string
    VIDEO string
    JSON string
    BITMAP_FONT string
    TILE_MAP string
    TILE_SET string
}

var GDResourceFactory_Instance *GDResourceFactory = NewGDResourceFactory()

func (this *GDResourceFactory) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.KIND = "kind"
    this.IMAGE = "image"
    this.AUDIO = "audio"
    this.ATLAS = "atlas"
    this.SPINE = "spine"
    this.MODEL_3D = "model3D"
    this.FONT = "font"
    this.VIDEO = "video"
    this.JSON = "json"
    this.BITMAP_FONT = "bitmapFont"
    this.TILE_MAP = "tilemap"
    this.TILE_SET = "tileset"
}

func NewGDResourceFactory() *GDResourceFactory {
    this := &GDResourceFactory{}
    this.initFields()
    return this
}


func GDResourceFactory_GetInstance() *GDResourceFactory {
        return GDResourceFactory_Instance
}


func (this *GDResourceFactory) Get(kind string) string {
        if (this.ATLAS == kind) {
            return this.ATLAS
        }
        if (this.SPINE == kind) {
            return this.SPINE
        }
        if (this.MODEL_3D == kind) {
            return this.MODEL_3D
        }
        if strings.Compare(kind, this.IMAGE) == 0 {
            return this.IMAGE
        } else if strings.Compare(kind, this.AUDIO) == 0 {
            return this.AUDIO
        } else if strings.Compare(kind, this.FONT) == 0 {
            return this.FONT
        } else if strings.Compare(kind, this.VIDEO) == 0 {
            return this.VIDEO
        } else if strings.Compare(kind, this.JSON) == 0 {
            return this.JSON
        } else if strings.Compare(kind, this.TILE_MAP) == 0 {
            return this.TILE_MAP
        } else if strings.Compare(kind, this.TILE_SET) == 0 {
            return this.TILE_SET
        } else if strings.Compare(kind, this.BITMAP_FONT) == 0 {
            return this.BITMAP_FONT
        } else {
            var commonStrings *CommonStrings = CommonStrings_GetInstance(); _ = commonStrings
            this.LogUtil.PutF(kind, this, commonStrings.CONSTRUCTOR)
            panic(errors.New(fmt.Sprint(kind)))
        }
    panic("unreachable")
}


func (this *GDResourceFactory) Create(jsonObject *JSONObject) *GDResource {
        var kind string = this.Get(jsonObject.GetString(this.KIND)); _ = kind
        if kind == this.ATLAS || kind == this.SPINE || kind == this.MODEL_3D {
            return NewGDResource(kind, jsonObject)
        }
        if kind == this.IMAGE {
            return NewGDImageResource(kind, jsonObject)
        } else if kind == this.AUDIO {
            return NewGDAudioResource(kind, jsonObject)
        } else if kind == this.FONT {
            return NewGDFontResource(kind, jsonObject)
        } else if kind == this.VIDEO {
            return NewGDVideoResource(kind, jsonObject)
        } else if kind == this.JSON {
            return NewGDJsonResource(kind, jsonObject)
        } else if kind == this.TILE_MAP {
            return NewGDJsonResource(kind, jsonObject)
        } else if kind == this.TILE_SET {
            return NewGDJsonResource(kind, jsonObject)
        } else if kind == this.BITMAP_FONT {
            return NewGDBitmapFontResource(kind, jsonObject)
        } else {
            panic(errors.New(fmt.Sprint(kind)))
        }
    panic("unreachable")
}

