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

type GDNode struct {
    LogUtil *LogUtil
    CommonStrings *CommonStrings
    NodeStatsFactory *BaseGDNodeStats
    CurrentRunnable Runnable
    MatchedForElse bool
    Name int
}


func (this *GDNode) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    this.NodeStatsFactory = GDNodeStatsFactory_GetInstance()
    this.CurrentRunnable = NullRunnable_GetInstance()
    
    
}


func NewGDNode(name int) *GDNode {
    this := &GDNode{}
    this.initFields()
        this.Name = name
        this.Init()
    return this
}


func (this *GDNode) Init() {
}


func (this *GDNode) Reset() {
        this.CurrentRunnable = NullRunnable_GetInstance()
}


// throws Exception
func (this *GDNode) Process() bool {
        return true
}


func (this *GDNode) ProcessExtensionParams(objecArray []any, intArray []int, longArray []int64, floatArray []float32) bool {
        return true
}


func (this *GDNode) ProcessStats() {
        this.NodeStatsFactory.Push(2, this.Name)
}


func (this *GDNode) ProcessStatsE() {
        this.NodeStatsFactory.Push(3, this.Name)
}


// throws Exception
func (this *GDNode) ProcessReleased_1() bool {
        this.ProcessReleasedStats()
        return true
}

// Java overloads of GDNode.processReleased
func (this *GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
        if len(args) == 1 && Java_IsArg[*GameKeyEvent](args[0], pass) {
            return this.ProcessReleased_2(Java_Arg[*GameKeyEvent](args[0]))
        }
        if len(args) == 1 && Java_IsArg[int](args[0], pass) {
            return this.ProcessReleased_3(Java_Arg[int](args[0]))
        }
    }
    panic("No Java overload of GDNode.processReleased for the arguments")
}


func (this *GDNode) ProcessReleasedStats_1() {
        this.NodeStatsFactory.Push(4, this.Name)
}

// Java overloads of GDNode.processReleasedStats
func (this *GDNode) ProcessReleasedStats(args ...any) {
    for pass := 0; pass < 2; pass++ {
        if len(args) == 0 {
            this.ProcessReleasedStats_1()
            return
        }
        if len(args) == 1 && Java_IsArg[*GDObject](args[0], pass) {
            this.ProcessReleasedStats_2(Java_Arg[*GDObject](args[0]))
            return
        }
    }
    panic("No Java overload of GDNode.processReleasedStats for the arguments")
}


// throws Exception
func (this *GDNode) ProcessGameKey(gameKeyEvent *GameKeyEvent) bool {
        return false
}


// throws Exception
func (this *GDNode) ProcessReleased_2(gameKeyEvent *GameKeyEvent) bool {
        return false
}


// throws Exception
func (this *GDNode) ProcessKeyAsInteger(keyAsInteger int) bool {
        return false
}


// throws Exception
func (this *GDNode) ProcessReleased_3(keyAsInteger int) bool {
        return false
}


// throws Exception
func (this *GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
        return false
}


// throws Exception
func (this *GDNode) ProcessScrolling(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
        return false
}


func (this *GDNode) ProcessMotionStats(motionGestureEvent *MotionGestureEvent) {
        this.NodeStatsFactory.Push(5, this.Name)
}


// throws Exception
func (this *GDNode) ProcessIndex(index int) bool {
        return false
}


// throws Exception
func (this *GDNode) ProcessIndexStats(index int) {
        this.NodeStatsFactory.Push(6, this.Name)
}


// throws Exception
func (this *GDNode) ProcessEnd() {
}


// throws Exception
func (this *GDNode) ProcessIndexEnd(index int, createIndex int) {
}


// throws Exception
func (this *GDNode) ProcessEndStats() {
        this.NodeStatsFactory.Push(7, this.Name)
}


// throws Exception
func (this *GDNode) ProcessCreate() bool {
        if true {
            panic(errors.New(fmt.Sprint()))
        }
        return true
}


// throws Exception
func (this *GDNode) ProcessCreateWithGDObject(gdObject *GDObject) bool {
        if true {
            panic(errors.New(fmt.Sprint()))
        }
        return true
}


// throws Exception
func (this *GDNode) ProcessCreateByName(gdObject *GDObject, createString string, createIndex int) bool {
        if true {
            panic(errors.New(fmt.Sprint()))
        }
        return true
}


// throws Exception
func (this *GDNode) ProcessCreateGD(gameLayerArray []*GDGameLayer) bool {
        if true {
            panic(errors.New(fmt.Sprint()))
        }
        return true
}


func (this *GDNode) ProcessCreateStats(gdObject *GDObject) {
        this.NodeStatsFactory.Push(10, this.Name)
}


func (this *GDNode) ProcessReleasedStats_2(gdObject *GDObject) {
        this.NodeStatsFactory.Push(11, this.Name)
}


// throws Exception
func (this *GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
        this.ProcessGDStats(gameLayerArray)
        return false
}


func (this *GDNode) ProcessGDStats(gameLayerArray []*GDGameLayer) {
        this.NodeStatsFactory.Push(14, this.Name)
}


func (this *GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
        panic(errors.New(fmt.Sprint()))
}


func (this *GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
        panic(errors.New(fmt.Sprint()))
}


// throws Exception
func (this *GDNode) ProcessSub() {
        panic(errors.New(fmt.Sprint()))
}


// throws Exception
func (this *GDNode) ProcessMotionSub(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) {
        panic(errors.New(fmt.Sprint()))
}


// throws Exception
func (this *GDNode) ProcessArraySub(gameLayerArray []*GDGameLayer) {
        panic(errors.New(fmt.Sprint()))
}


// throws Exception
func (this *GDNode) ProcessC() bool {
        panic(errors.New(fmt.Sprint()))
}


func (this *GDNode) GetReturnValue() any {
        return NullUtil_GetInstance().NULL_OBJECT
}


func (this *GDNode) GetName() int64 {
        return int64(this.Name)
}

