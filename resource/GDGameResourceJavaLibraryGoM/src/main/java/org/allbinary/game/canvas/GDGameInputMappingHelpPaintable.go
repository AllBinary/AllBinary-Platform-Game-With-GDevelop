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

type GDGameInputMappingHelpPaintable struct {
    InputMappingHelpPaintable
}

// Implements AnimationInterface

var GDGameInputMappingHelpPaintable_SINGLETON IHelpPaintable = NewGDGameInputMappingHelpPaintable()


func GDGameInputMappingHelpPaintable_GetInstance() IHelpPaintable {
        return GDGameInputMappingHelpPaintable_SINGLETON
}


func NewGDGameInputMappingHelpPaintable() *GDGameInputMappingHelpPaintable {
    this := &GDGameInputMappingHelpPaintable{}
        this.InputMappingHelpPaintable = *NewInputMappingHelpPaintable(GDGameGameInputMappingFactory_GetInstance().Get(), BasicColorFactory_GetInstance().BLACK, BasicColorFactory_GetInstance().YELLOW)
    return this
}


func (this *GDGameInputMappingHelpPaintable) PaintXY(graphics IGraphics, x int, y int) {
}


func (this *GDGameInputMappingHelpPaintable) PaintThreedXYZ(graphics IGraphics, x int, y int, z int) {
}


// throws Exception
func (this *GDGameInputMappingHelpPaintable) NextFrame() {
}

