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
javaDesktopSelf any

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

var GDSceneGlobals_ACTIVE *ThreadLocal 

func (this *GDSceneGlobals) initFields() {
    this.Instructions = NewGDInstructionState()
    this.AnyKeyProcessorArray = make([]IGameInputProcessor, 1)
    this.InputProcessorArray = make([]IGameInputProcessor, InputFactory_GetInstance().MAX)
    this.UnmappedInputProcessorArray = make([]IGameInputProcessor, InputFactory_GetInstance().MAX)
}

func NewGDSceneGlobals() *GDSceneGlobals {
javaObject := new(GDSceneGlobals)
 return JavaInit_NewGDSceneGlobals(javaObject, javaObject) }
func JavaInit_NewGDSceneGlobals(this *GDSceneGlobals, javaSelf any) *GDSceneGlobals {
this.javaDesktopSelf = javaSelf

GDSceneGlobals_EnsureInitialized()

    
    this.initFields()
    return this
}


func GDSceneGlobals_HasCurrent() bool {
GDSceneGlobals_EnsureInitialized()

        return (*GDSceneGlobals_ACTIVE_Access()).Get() != nil
}


func (this *GDSceneGlobals) Deactivate() {
        if Java_SameObject((*GDSceneGlobals_ACTIVE_Access()).Get(), this) {
            (*GDSceneGlobals_ACTIVE_Access()).Remove()
        }
}


func GDSceneGlobals_Current() IGDSceneGlobals {
GDSceneGlobals_EnsureInitialized()

        var globals IGDSceneGlobals = Java_CollectionValue[IGDSceneGlobals]((*GDSceneGlobals_ACTIVE_Access()).Get()); _ = globals
        if globals == nil {
            panic(errors.New(JavaDesktopString("No active GDevelop scene")))
        }
        return globals
}


func (this *GDSceneGlobals) Activate() {
        (*GDSceneGlobals_ACTIVE_Access()).Set(this)
}

// Public field names match the named children in a GDevelop coordinate array. 
type VariablePoint struct {
    X float64
    Y float64
}


func (this *VariablePoint) initFields() {
        
        
}
    

    func NewVariablePoint(x float64, y float64) *VariablePoint {
javaObject := new(VariablePoint)
 return JavaInit_NewVariablePoint(javaObject, javaObject, x, y) }
func JavaInit_NewVariablePoint(this *VariablePoint, javaSelf any, x float64, y float64) *VariablePoint {
        
        this.initFields()
            this.X = x
            this.Y = y
        return this
    }


var GDSceneGlobals_classInit JavaClassInit
func GDSceneGlobals_EnsureInitialized() {
GDSceneGlobals_classInit.Ensure(func() {
GDSceneGlobals_ACTIVE = NewThreadLocal()
})
}
func GDSceneGlobals_ACTIVE_Access() **ThreadLocal { GDSceneGlobals_EnsureInitialized(); return &GDSceneGlobals_ACTIVE }

func (this *GDSceneGlobals) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *GDSceneGlobals) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
