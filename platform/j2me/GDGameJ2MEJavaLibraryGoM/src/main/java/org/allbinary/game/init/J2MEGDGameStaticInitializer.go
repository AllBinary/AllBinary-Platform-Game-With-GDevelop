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

type J2MEGDGameStaticInitializer struct {
    GDGameStaticInitializer
    PlatformGameInitialized bool
}


func (this *J2MEGDGameStaticInitializer) initFields() {
    
}


func NewJ2MEGDGameStaticInitializer(resourceInitializationArray []IResourceInitialization, portion int) *J2MEGDGameStaticInitializer {
    this := &J2MEGDGameStaticInitializer{}
        this.GDGameStaticInitializer = *NewGDGameStaticInitializer(resourceInitializationArray, portion)
        this.initFields()
    return this
}


// throws Exception
func (this *J2MEGDGameStaticInitializer) InitKey(portion int) {
        this.GDGameStaticInitializer.InitKey(portion)
}


// throws Exception
func (this *J2MEGDGameStaticInitializer) Init(abeClientInformation AbeClientInformationInterface, commandListener CommandListener, level int) {
        this.GDGameStaticInitializer.Init(abeClientInformation, commandListener, level)
        if this.IsPlatformGameInitialized() {
            return
        }
        this.SetPlatformGameInitialized(true)
        ProgressCanvasFactory_GetInstance().AddNormalPortion(50, "Game Options")
        NewGDGameGameFeatures().Init()
}


func (this *J2MEGDGameStaticInitializer) SetPlatformGameInitialized(platformGameInitialized bool) {
        this.PlatformGameInitialized = platformGameInitialized
}


func (this *J2MEGDGameStaticInitializer) IsPlatformGameInitialized() bool {
        return this.PlatformGameInitialized
}

