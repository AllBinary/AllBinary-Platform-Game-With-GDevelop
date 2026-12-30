/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

type GDSceneGlobals struct {
    Instructions *GDInstructionState
    AnyKeyProcessorArray []IGameInputProcessor
    InputProcessorArray []IGameInputProcessor
    UnmappedInputProcessorArray []IGameInputProcessor
}

// The Java class GDSceneGlobals has subclasses so its variables are this interface
type IGDSceneGlobals interface {
    GDSceneGlobals_() *GDSceneGlobals
    Deactivate()
    Activate()
}

func (this *GDSceneGlobals) GDSceneGlobals_() *GDSceneGlobals {
    return this
}

var GDSceneGlobals_ACTIVE *ThreadLocal = NewThreadLocal()

func (this *GDSceneGlobals) initFields() {
    this.Instructions = NewGDInstructionState()
    this.AnyKeyProcessorArray = make([]IGameInputProcessor, 1)
    this.InputProcessorArray = make([]IGameInputProcessor, InputFactory_GetInstance().MAX)
    this.UnmappedInputProcessorArray = make([]IGameInputProcessor, InputFactory_GetInstance().MAX)
}

func NewGDSceneGlobals() *GDSceneGlobals {
    this := &GDSceneGlobals{}
    this.initFields()
    return this
}


func GDSceneGlobals_HasCurrent() bool {
        return GDSceneGlobals_ACTIVE.Get() != nil
}


func (this *GDSceneGlobals) Deactivate() {
        if Java_SameObject(GDSceneGlobals_ACTIVE.Get(), this) {
            GDSceneGlobals_ACTIVE.Remove()
        }
}


func GDSceneGlobals_Current() IGDSceneGlobals {
        var globals IGDSceneGlobals = Java_CollectionValue[IGDSceneGlobals](GDSceneGlobals_ACTIVE.Get()); _ = globals
        if globals == nil {
            panic(errors.New(fmt.Sprint("No active GDevelop scene")))
        }
        return globals
}


func (this *GDSceneGlobals) Activate() {
        GDSceneGlobals_ACTIVE.Set(this)
}

// Public field names match the named children in a GDevelop coordinate array. 
type VariablePoint struct {
    X float64
    Y float64
}


func (this *VariablePoint) initFields() {
        
        
}
    

    func NewVariablePoint(x float64, y float64) *VariablePoint {
        this := &VariablePoint{}
        this.initFields()
            this.X = x
            this.Y = y
        return this
    }

