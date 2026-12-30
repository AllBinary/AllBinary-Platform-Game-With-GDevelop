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

type GDGameGameInputMappingFactory struct {
    GameInputMappingArray []*GameInputMapping
}

var GDGameGameInputMappingFactory_SINGLETON *GDGameGameInputMappingFactory = NewGDGameGameInputMappingFactory()

func (this *GDGameGameInputMappingFactory) initFields() {
    this.GameInputMappingArray = make([]*GameInputMapping, 7)
}


func GDGameGameInputMappingFactory_GetInstance() *GDGameGameInputMappingFactory {
        return GDGameGameInputMappingFactory_SINGLETON
}


func NewGDGameGameInputMappingFactory() *GDGameGameInputMappingFactory {
    this := &GDGameGameInputMappingFactory{}
    this.initFields()
        var gameKeyFactory *GameKeyFactory = GameKeyFactory_GetInstance(); _ = gameKeyFactory
        this.GameInputMappingArray[0] = NewGameInputMapping("Fire", gameKeyFactory.KEY_NUM1)
        this.GameInputMappingArray[1] = NewGameInputMapping("Up", gameKeyFactory.UP)
        this.GameInputMappingArray[2] = NewGameInputMapping("Left", gameKeyFactory.LEFT)
        this.GameInputMappingArray[3] = NewGameInputMapping("Right", gameKeyFactory.RIGHT)
        this.GameInputMappingArray[4] = NewGameInputMapping("Down", gameKeyFactory.DOWN)
        this.GameInputMappingArray[5] = NewGameInputMapping("Zoom Out", gameKeyFactory.KEY_NUM3)
        this.GameInputMappingArray[6] = NewGameInputMapping("Zoom In", gameKeyFactory.KEY_NUM0)
    return this
}


func (this *GDGameGameInputMappingFactory) Get() []*GameInputMapping {
        return this.GameInputMappingArray
}

