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

type GDGameMenuPaintable struct {
    GameScrollMenuPaintable
}



func NewGDGameMenuPaintable(paintable IPaintable) *GDGameMenuPaintable {
paintable = JavaDesktopDynamic(paintable)

javaObject := new(GDGameMenuPaintable)
 return JavaInit_NewGDGameMenuPaintable(javaObject, javaObject, paintable) }
func JavaInit_NewGDGameMenuPaintable(this *GDGameMenuPaintable, javaSelf any, paintable IPaintable) *GDGameMenuPaintable {
paintable = JavaDesktopDynamic(paintable)

    
        JavaInit_NewGameScrollMenuPaintable(&this.GameScrollMenuPaintable, javaSelf, NewMainGameDemoStatePaintable(OwnershipPaintable_GetInstance(), paintable), OwnershipPaintable_GetInstance(), GDGameHelpPaintable_GetInstance(), BasicColorFactory_GetInstance().YELLOW)
    return this
}

