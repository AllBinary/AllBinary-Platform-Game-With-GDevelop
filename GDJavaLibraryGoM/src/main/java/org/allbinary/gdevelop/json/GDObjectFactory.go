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

type GDObjectFactory struct {
    SPRITE string
    TILE_MAP string
    PARTICLE_SYSTEM_PARTICLE_EMITTER string
}

var GDObjectFactory_Instance *GDObjectFactory = NewGDObjectFactory()

func (this *GDObjectFactory) initFields() {
    this.SPRITE = "Sprite"
    this.TILE_MAP = "TileMap::TileMap"
    this.PARTICLE_SYSTEM_PARTICLE_EMITTER = "ParticleSystem::ParticleEmitter"
}

func NewGDObjectFactory() *GDObjectFactory {
    this := &GDObjectFactory{}
    this.initFields()
    return this
}


func GDObjectFactory_GetInstance() *GDObjectFactory {
        return GDObjectFactory_Instance
}


func (this *GDObjectFactory) Create(jsonObject *JSONObject) *GDObject {
        var gdProjectStrings *GDProjectStrings = GDProjectStrings_GetInstance(); _ = gdProjectStrings
        var type_ string = jsonObject.GetString(gdProjectStrings.TYPE); _ = type_
        if strings.Compare(type_, this.SPRITE) == 0 {
            return NewGDSpriteObject(this.SPRITE, jsonObject)
        } else if strings.Compare(type_, this.PARTICLE_SYSTEM_PARTICLE_EMITTER) == 0 {
            return NewGDParticleSystemParticleEmitterObject(this.PARTICLE_SYSTEM_PARTICLE_EMITTER, jsonObject)
        } else if strings.Compare(type_, this.TILE_MAP) == 0 {
            return NewGDTileMapObject(this.TILE_MAP, jsonObject)
        } else {
            return NewGDObject(type_, jsonObject)
        }
    panic("unreachable")
}

