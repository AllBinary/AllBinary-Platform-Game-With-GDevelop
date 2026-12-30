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

type GDNodeStatsFactory struct {
    BaseGDNodeStats
    CallCountGDNodeStats *CallCountGDNodeStats
    CallStackGDNodeStats *CallStackGDNodeStats
}

var GDNodeStatsFactory_Instance IBaseGDNodeStats 

func (this *GDNodeStatsFactory) initFields() {
    this.CallCountGDNodeStats = NewCallCountGDNodeStats()
    this.CallStackGDNodeStats = NewCallStackGDNodeStats()
}

func NewGDNodeStatsFactory() *GDNodeStatsFactory {
javaObject := new(GDNodeStatsFactory)
 return JavaInit_NewGDNodeStatsFactory(javaObject, javaObject) }
func JavaInit_NewGDNodeStatsFactory(this *GDNodeStatsFactory, javaSelf any) *GDNodeStatsFactory {
GDNodeStatsFactory_EnsureInitialized()

    
    JavaInit_NewBaseGDNodeStats(&this.BaseGDNodeStats, javaSelf)
    this.initFields()
    return this
}


func GDNodeStatsFactory_GetInstance() IBaseGDNodeStats {
GDNodeStatsFactory_EnsureInitialized()

        return (*GDNodeStatsFactory_Instance_Access())
}


func (this *GDNodeStatsFactory) Reset() {
        this.CallCountGDNodeStats.Reset()
        this.CallStackGDNodeStats.Reset()
}


func (this *GDNodeStatsFactory) Push(index int, name int) {
        this.CallCountGDNodeStats.Push(index, name)
        this.CallStackGDNodeStats.Push(index, name)
}


func (this *GDNodeStatsFactory) Log(stringBuilder *StringMaker, anyType any) {
        this.CallCountGDNodeStats.Log(stringBuilder)
        this.CallStackGDNodeStats.Log(stringBuilder, anyType)
}


var GDNodeStatsFactory_classInit JavaClassInit
func GDNodeStatsFactory_EnsureInitialized() {
GDNodeStatsFactory_classInit.Ensure(func() {
GDNodeStatsFactory_Instance = NewBaseGDNodeStats()
})
}
func GDNodeStatsFactory_Instance_Access() *IBaseGDNodeStats { GDNodeStatsFactory_EnsureInitialized(); return &GDNodeStatsFactory_Instance }
