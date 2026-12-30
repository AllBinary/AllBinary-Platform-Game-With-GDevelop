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
javaDesktopSelf any

    LogUtil *LogUtil
    CommonStrings *CommonStrings
    NodeStatsFactory IBaseGDNodeStats
    CurrentRunnable Runnable
    MatchedForElse bool
    Name int
}

// The Java class GDNode has subclasses so its variables are this interface
type IGDNode interface {
    GDNode_() *GDNode
    Init()
    Reset()
    Process() bool
    ProcessExtensionParams(objecArray []any, intArray []int, longArray []int64, floatArray []float32) bool
    ProcessStats()
    ProcessStatsE()
    ProcessReleased(args ...any) bool
    ProcessReleasedStats(args ...any)
    ProcessGameKey(gameKeyEvent *GameKeyEvent) bool
    ProcessKeyAsInteger(keyAsInteger int) bool
    ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool
    ProcessScrolling(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool
    ProcessMotionStats(motionGestureEvent *MotionGestureEvent)
    ProcessIndex(index int) bool
    ProcessIndexStats(index int)
    ProcessEnd()
    ProcessIndexEnd(index int, createIndex int)
    ProcessEndStats()
    ProcessCreate() bool
    ProcessCreateWithGDObject(gdObject IGDObject) bool
    ProcessCreateByName(gdObject IGDObject, createString string, createIndex int) bool
    ProcessCreateGD(gameLayerArray []IGDGameLayer) bool
    ProcessCreateStats(gdObject IGDObject)
    ProcessGD(gameLayerArray []IGDGameLayer) bool
    ProcessGDStats(gameLayerArray []IGDGameLayer)
    ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int)
    ProcessGDObject(gdObject IGDObject, x int, y int)
    ProcessSub()
    ProcessMotionSub(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput)
    ProcessArraySub(gameLayerArray []IGDGameLayer)
    ProcessC() bool
    GetReturnValue() any
    GetName() int64
}

func (this *GDNode) GDNode_() *GDNode {
    return this
}


func (this *GDNode) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    this.NodeStatsFactory = GDNodeStatsFactory_GetInstance()
    this.CurrentRunnable = NullRunnable_GetInstance()
    
    
}


func NewGDNode(name int) *GDNode {
javaObject := new(GDNode)
 return JavaInit_NewGDNode(javaObject, javaObject, name) }
func JavaInit_NewGDNode(this *GDNode, javaSelf any, name int) *GDNode {
this.javaDesktopSelf = javaSelf

    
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
        if len(args) == 1 && Java_IsArg[IGDObject](args[0], pass) {
            this.ProcessReleasedStats_2(Java_Arg[IGDObject](args[0]))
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
func (this *GDNode) ProcessCreateWithGDObject(gdObject IGDObject) bool {
gdObject = JavaDesktopDynamic(gdObject)

        if true {
            panic(errors.New(fmt.Sprint()))
        }
        return true
}


// throws Exception
func (this *GDNode) ProcessCreateByName(gdObject IGDObject, createString string, createIndex int) bool {
gdObject = JavaDesktopDynamic(gdObject)

        if true {
            panic(errors.New(fmt.Sprint()))
        }
        return true
}


// throws Exception
func (this *GDNode) ProcessCreateGD(gameLayerArray []IGDGameLayer) bool {
        if true {
            panic(errors.New(fmt.Sprint()))
        }
        return true
}


func (this *GDNode) ProcessCreateStats(gdObject IGDObject) {
gdObject = JavaDesktopDynamic(gdObject)

        this.NodeStatsFactory.Push(10, this.Name)
}


func (this *GDNode) ProcessReleasedStats_2(gdObject IGDObject) {
gdObject = JavaDesktopDynamic(gdObject)

        this.NodeStatsFactory.Push(11, this.Name)
}


// throws Exception
func (this *GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
        this.ProcessGDStats(gameLayerArray)
        return false
}


func (this *GDNode) ProcessGDStats(gameLayerArray []IGDGameLayer) {
        this.NodeStatsFactory.Push(14, this.Name)
}


func (this *GDNode) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

        panic(errors.New(fmt.Sprint()))
}


func (this *GDNode) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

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
func (this *GDNode) ProcessArraySub(gameLayerArray []IGDGameLayer) {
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


func (this *GDNode) JavaDesktopReceiver() any { if this==nil {return nil}; return this.javaDesktopSelf }
func (this *GDNode) JavaDesktopSetSelf(self any) { this.javaDesktopSelf = self }
