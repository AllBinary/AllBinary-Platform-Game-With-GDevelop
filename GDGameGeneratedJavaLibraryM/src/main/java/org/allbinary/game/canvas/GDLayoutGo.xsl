<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:variable name="node17091" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayout</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *layoutName=Phase1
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

//Layout name=Phase1
type GD0SpecialAnimation struct {
    GDSpecialAnimation
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    PointFactory *PointFactory
    RectangleCollisionUtil *RectangleCollisionUtil
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GdNodeStatsFactory IBaseGDNodeStats
    StringBuilder *StringMaker
    GdNodes *GDNodes
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GdGlobalsSpecialAnimation *GDGlobalsSpecialAnimation
    Globals *GD0SpecialAnimationGlobals
    Builder *GD0SpecialAnimationBuilder
    TouchMotionGestureFactory *TouchMotionGestureFactory
    Clear bool
}

var GD0SpecialAnimation_Instance any 

func (this *GD0SpecialAnimation) initFields() {
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.PointFactory = PointFactory_GetInstance()
    this.RectangleCollisionUtil = RectangleCollisionUtil_GetInstance()
    this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
    this.GdNodeStatsFactory = GDNodeStatsFactory_GetInstance()
    this.StringBuilder = NewStringMaker()
    this.GdNodes = GDNodeUtil_GetInstance().GetOrCreateInstance(0)
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.GdGlobalsSpecialAnimation = GDGlobalsSpecialAnimation_GetInstance()
    
    
    this.TouchMotionGestureFactory = TouchMotionGestureFactory_GetInstance()
    this.Clear = false
}


// throws Exception
func GD0SpecialAnimation_GetInstance_1(abCanvas IMyCanvas, allBinaryGameLayerManager IAllBinaryGameLayerManager) *GD0SpecialAnimation {
abCanvas = JavaDesktopDynamic(abCanvas)

allBinaryGameLayerManager = JavaDesktopDynamic(allBinaryGameLayerManager)

GD0SpecialAnimation_EnsureInitialized()

        var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
        abToGBUtil.AbCanvas = abCanvas
        abToGBUtil.AllBinaryGameLayerManager = allBinaryGameLayerManager
        if (*GD0SpecialAnimation_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0SpecialAnimation_Instance_Access()) = NewGD0SpecialAnimation()
        } else {
            var myInstance *GD0SpecialAnimation = func() *GD0SpecialAnimation { value := any((*GD0SpecialAnimation_Instance_Access())); if value == nil { var zero *GD0SpecialAnimation; return zero }; return value.(*GD0SpecialAnimation) }(); _ = myInstance
            myInstance.ReinitInstances()
        }
        return func() *GD0SpecialAnimation { value := any((*GD0SpecialAnimation_Instance_Access())); if value == nil { var zero *GD0SpecialAnimation; return zero }; return value.(*GD0SpecialAnimation) }()
}

// Java overloads of GD0SpecialAnimation.getInstance
func GD0SpecialAnimation_GetInstance(args ...any) *GD0SpecialAnimation {
GD0SpecialAnimation_EnsureInitialized()

    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 2 &amp;&amp; Java_IsArg[IMyCanvas](args[0], pass) &amp;&amp; Java_IsArg[IAllBinaryGameLayerManager](args[1], pass) {
            return GD0SpecialAnimation_GetInstance_1(Java_Arg[IMyCanvas](args[0]), Java_Arg[IAllBinaryGameLayerManager](args[1]))
        }
        if len(args) == 0 {
            return GD0SpecialAnimation_GetInstance_2()
        }
    }
    panic("No Java overload of GD0SpecialAnimation.getInstance for the arguments")
}


func GD0SpecialAnimation_GetInstance_2() *GD0SpecialAnimation {
GD0SpecialAnimation_EnsureInitialized()

        return func() *GD0SpecialAnimation { value := any((*GD0SpecialAnimation_Instance_Access())); if value == nil { var zero *GD0SpecialAnimation; return zero }; return value.(*GD0SpecialAnimation) }()
}


func NewGD0SpecialAnimation() *GD0SpecialAnimation {
javaObject := new(GD0SpecialAnimation)
 return JavaInit_NewGD0SpecialAnimation(javaObject, javaObject) }
func JavaInit_NewGD0SpecialAnimation(this *GD0SpecialAnimation, javaSelf any) *GD0SpecialAnimation {
GD0SpecialAnimation_EnsureInitialized()

    
    JavaInit_NewGDSpecialAnimation(&amp;this.GDSpecialAnimation, javaSelf)
    this.initFields()
        this.LogUtil.PutF(this.CommonStrings.START, this, this.CommonStrings.CONSTRUCTOR)
        var scale float32 = GD0LayoutUtil_GetInstance().Scale; _ = scale
        var scaleLayout int = 1; _ = scaleLayout
        var scaleTouchButtons float32 = 1.0; _ = scaleTouchButtons
        this.GdNodeStatsFactory.Reset()
        this.Globals = GD0SpecialAnimationGlobals_GetInstanceOrCreate()
        GD0GDObjectsFactory_GetInstanceOrCreate()
        this.Builder = NewGD0SpecialAnimationBuilder()
        this.GdNodeStatsFactory.Log(this.StringBuilder, this)
        this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.CONSTRUCTOR)
    return this
}


// throws Exception
func (this *GD0SpecialAnimation) ProcessMotionEvents() {
        var motionEventList IBasicArrayList = func() IBasicArrayList { value := any(this.Globals.MotionEventListOfList[this.Globals.ProcessingMotionEventListIndex]); if value == nil { var zero IBasicArrayList; return zero }; return value.(IBasicArrayList) }(); _ = motionEventList
        var motionEventSize int = motionEventList.Size(); _ = motionEventSize
        var motionGestureEvent *MotionGestureEvent; _ = motionGestureEvent
        var motionGestureInput *MotionGestureInput; _ = motionGestureInput
        var pressedAlready bool = false; _ = pressedAlready
        for index := int(0); index &lt; motionEventSize; index++ {
            motionGestureEvent = func() *MotionGestureEvent { value := any(motionEventList.Get(index)); if value == nil { var zero *MotionGestureEvent; return zero }; return value.(*MotionGestureEvent) }()
            motionGestureInput = motionGestureEvent.GetMotionGesture()
            if motionGestureInput == this.TouchMotionGestureFactory.PRESSED {
                this.Globals.LastMotionGestureInput = motionGestureInput
                pressedAlready = true
            } else if motionGestureInput == this.TouchMotionGestureFactory.RELEASED {
                if pressedAlready {
                    motionEventSize = index
                    break
                }
                this.Globals.LastMotionGestureInput = motionGestureInput
            }
            this.Globals.LastPointGDNode.ProcessMotion(motionGestureEvent, this.Globals.LastMotionGestureInput)
            this.Globals.MouseButtonGDNode_19564.ProcessMotion(motionGestureEvent, this.Globals.LastMotionGestureInput)
            if motionGestureInput == this.TouchMotionGestureFactory.RELEASED {
                this.Globals.MouseButtonGDNode_19564.ProcessReleased()
            }
        }
        for index := int(0); index &lt; motionEventSize; index++ {
            motionEventList.RemoveAt(0)
        }
        var scrollingMotionEventList IBasicArrayList = func() IBasicArrayList { value := any(this.Globals.ScrollingMotionEventListOfList[this.Globals.ProcessingMotionEventListIndex]); if value == nil { var zero IBasicArrayList; return zero }; return value.(IBasicArrayList) }(); _ = scrollingMotionEventList
        motionEventSize = scrollingMotionEventList.Size()
        pressedAlready = false
        for index := int(0); index &lt; motionEventSize; index++ {
            motionGestureEvent = func() *MotionGestureEvent { value := any(scrollingMotionEventList.Get(index)); if value == nil { var zero *MotionGestureEvent; return zero }; return value.(*MotionGestureEvent) }()
            motionGestureInput = motionGestureEvent.GetMotionGesture()
            if motionGestureInput == this.TouchMotionGestureFactory.PRESSED {
                this.Globals.LastMotionGestureInput = motionGestureInput
                pressedAlready = true
            } else if motionGestureInput == this.TouchMotionGestureFactory.RELEASED {
                if pressedAlready {
                    motionEventSize = index
                    break
                }
                this.Globals.LastScrollingMotionGestureInput = motionGestureInput
            }
        }
        for index := int(0); index &lt; motionEventSize; index++ {
            scrollingMotionEventList.RemoveAt(0)
        }
}


func (this *GD0SpecialAnimation) Process() {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.PROCESS, e)
                }
            }()
            this.GdUtil.GlobalsGameTickTimeDelayHelper.Loop()
            if this.Globals.ProcessingMotionEventListIndex == 0 {
                this.Globals.ProcessingMotionEventListIndex = 1
                this.Globals.InUseMotionEventListIndex = 0
            } else {
                this.Globals.ProcessingMotionEventListIndex = 0
                this.Globals.InUseMotionEventListIndex = 1
            }
            if this.Globals.ProcessingScrollingMotionEventListIndex == 0 {
                this.Globals.ProcessingScrollingMotionEventListIndex = 1
                this.Globals.InUseScrollingMotionEventListIndex = 0
            } else {
                this.Globals.ProcessingScrollingMotionEventListIndex = 0
                this.Globals.InUseScrollingMotionEventListIndex = 1
            }
            this.ProcessMotionEvents()
            this.GdNodes.Process()
            this.GdGlobalsSpecialAnimation.Process_Java(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18188].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18241].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18301].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18375].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19236].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19296].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19356].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19416].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19476].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>].Process()
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19559].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19883].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19906].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19968].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20030].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20121].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20144].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20258].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20354].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20432].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20497].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20520].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20603].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20699].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20722].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20805].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20877].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20991].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21014].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21072].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21095].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21172].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21241].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21267].Process()
            var size int; _ = size
            if !Java_SameArray(this.Globals.Invader1GDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                size = this.Globals.Invader1GDGameLayerList.Size()
                var gameLayer IGDGameLayer; _ = gameLayer
                for index := int(0); index &lt; size; index++ {
                    gameLayer = (func() IGDGameLayer { value := any(this.Globals.Invader1GDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
                    gameLayer.Process(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                    gameLayer.Animate(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                }
            }
            if !Java_SameArray(this.Globals.Invader2GDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                size = this.Globals.Invader2GDGameLayerList.Size()
                var gameLayer IGDGameLayer; _ = gameLayer
                for index := int(0); index &lt; size; index++ {
                    gameLayer = (func() IGDGameLayer { value := any(this.Globals.Invader2GDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
                    gameLayer.Process(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                    gameLayer.Animate(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                }
            }
            if !Java_SameArray(this.Globals.Invader3GDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                size = this.Globals.Invader3GDGameLayerList.Size()
                var gameLayer IGDGameLayer; _ = gameLayer
                for index := int(0); index &lt; size; index++ {
                    gameLayer = (func() IGDGameLayer { value := any(this.Globals.Invader3GDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
                    gameLayer.Process(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                    gameLayer.Animate(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                }
            }
            if !Java_SameArray(this.Globals.ShipGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                size = this.Globals.ShipGDGameLayerList.Size()
                var gameLayer IGDGameLayer; _ = gameLayer
                for index := int(0); index &lt; size; index++ {
                    gameLayer = (func() IGDGameLayer { value := any(this.Globals.ShipGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
                    gameLayer.Process(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                    gameLayer.Animate(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                }
            }
            if !Java_SameArray(this.Globals.BackgroundGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                size = this.Globals.BackgroundGDGameLayerList.Size()
                var gameLayer IGDGameLayer; _ = gameLayer
                for index := int(0); index &lt; size; index++ {
                    gameLayer = (func() IGDGameLayer { value := any(this.Globals.BackgroundGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
                    gameLayer.Process(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                    gameLayer.Animate(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                }
            }
            if !Java_SameArray(this.Globals.BulletGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                var removeList IBasicArrayList = NewBasicArrayListD(); _ = removeList
                size = this.Globals.BulletGDGameLayerList.Size()
                for index := int(0); index &lt; size; index++ {
                    if this.Globals.DestroyOutsideBehavior.Process(this.Globals.BulletGDGameLayerList, index, this.Globals.Graphics) {
                        removeList.Add(this.Globals.BulletGDGameLayerList.Get(index))
                    }
                }
                var gdGameLayer IGDGameLayer; _ = gdGameLayer
                for index := int(0); index &lt; removeList.Size(); index++ {
                    gdGameLayer = func() IGDGameLayer { value := any(removeList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
                    gdGameLayer.SetDestroyed(true)
                }
                size = this.Globals.BulletGDGameLayerList.Size()
                var gameLayer IGDGameLayer; _ = gameLayer
                for index := int(0); index &lt; size; index++ {
                    gameLayer = (func() IGDGameLayer { value := any(this.Globals.BulletGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
                    gameLayer.Process(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                    gameLayer.Animate(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                }
            }
            if !Java_SameArray(this.Globals.LeftGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                size = this.Globals.LeftGDGameLayerList.Size()
                var gameLayer IGDGameLayer; _ = gameLayer
                for index := int(0); index &lt; size; index++ {
                    gameLayer = (func() IGDGameLayer { value := any(this.Globals.LeftGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
                    gameLayer.Process(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                    gameLayer.Animate(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                }
            }
            if !Java_SameArray(this.Globals.RightGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                size = this.Globals.RightGDGameLayerList.Size()
                var gameLayer IGDGameLayer; _ = gameLayer
                for index := int(0); index &lt; size; index++ {
                    gameLayer = (func() IGDGameLayer { value := any(this.Globals.RightGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
                    gameLayer.Process(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                    gameLayer.Animate(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                }
            }
            if !Java_SameArray(this.Globals.FireGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                size = this.Globals.FireGDGameLayerList.Size()
                var gameLayer IGDGameLayer; _ = gameLayer
                for index := int(0); index &lt; size; index++ {
                    gameLayer = (func() IGDGameLayer { value := any(this.Globals.FireGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
                    gameLayer.Process(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                    gameLayer.Animate(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                }
            }
            if !Java_SameArray(this.Globals.ScoreTEXTGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                size = this.Globals.ScoreTEXTGDGameLayerList.Size()
                var gameLayer IGDGameLayer; _ = gameLayer
                for index := int(0); index &lt; size; index++ {
                    gameLayer = (func() IGDGameLayer { value := any(this.Globals.ScoreTEXTGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
                    gameLayer.Process(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                    gameLayer.Animate(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                }
            }
            if !Java_SameArray(this.Globals.ScoreNUMGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                size = this.Globals.ScoreNUMGDGameLayerList.Size()
                var gameLayer IGDGameLayer; _ = gameLayer
                for index := int(0); index &lt; size; index++ {
                    gameLayer = (func() IGDGameLayer { value := any(this.Globals.ScoreNUMGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
                    gameLayer.Process(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                    gameLayer.Animate(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                }
            }
            if !Java_SameArray(this.Globals.UFOGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                var removeList IBasicArrayList = NewBasicArrayListD(); _ = removeList
                size = this.Globals.UFOGDGameLayerList.Size()
                for index := int(0); index &lt; size; index++ {
                    if this.Globals.DestroyOutsideBehavior.Process(this.Globals.UFOGDGameLayerList, index, this.Globals.Graphics) {
                        removeList.Add(this.Globals.UFOGDGameLayerList.Get(index))
                    }
                }
                var gdGameLayer IGDGameLayer; _ = gdGameLayer
                for index := int(0); index &lt; removeList.Size(); index++ {
                    gdGameLayer = func() IGDGameLayer { value := any(removeList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
                    gdGameLayer.SetDestroyed(true)
                }
                size = this.Globals.UFOGDGameLayerList.Size()
                var gameLayer IGDGameLayer; _ = gameLayer
                for index := int(0); index &lt; size; index++ {
                    gameLayer = (func() IGDGameLayer { value := any(this.Globals.UFOGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
                    gameLayer.Process(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                    gameLayer.Animate(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                }
            }
            if !Java_SameArray(this.Globals.BombGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                size = this.Globals.BombGDGameLayerList.Size()
                var gameLayer IGDGameLayer; _ = gameLayer
                for index := int(0); index &lt; size; index++ {
                    gameLayer = (func() IGDGameLayer { value := any(this.Globals.BombGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
                    gameLayer.Process(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                    gameLayer.Animate(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                }
            }
            if !Java_SameArray(this.Globals.CountGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                size = this.Globals.CountGDGameLayerList.Size()
                var gameLayer IGDGameLayer; _ = gameLayer
                for index := int(0); index &lt; size; index++ {
                    gameLayer = (func() IGDGameLayer { value := any(this.Globals.CountGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
                    gameLayer.Process(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                    gameLayer.Animate(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                }
            }
            if !Java_SameArray(this.Globals.BombTextNUMGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                size = this.Globals.BombTextNUMGDGameLayerList.Size()
                var gameLayer IGDGameLayer; _ = gameLayer
                for index := int(0); index &lt; size; index++ {
                    gameLayer = (func() IGDGameLayer { value := any(this.Globals.BombTextNUMGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
                    gameLayer.Process(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                    gameLayer.Animate(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                }
            }
            if !Java_SameArray(this.Globals.BaseGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                size = this.Globals.BaseGDGameLayerList.Size()
                var gameLayer IGDGameLayer; _ = gameLayer
                for index := int(0); index &lt; size; index++ {
                    gameLayer = (func() IGDGameLayer { value := any(this.Globals.BaseGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
                    gameLayer.Process(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                    gameLayer.Animate(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                }
            }
            this.GdUtil.GlobalsGameTickTimeDelayHelper.LastStartTime = this.GameTickTimeDelayHelper.StartTime
            return
        }(); tryControl1 == 1 {
            return
        }
}


func (this *GD0SpecialAnimation) Paint(graphics IGraphics, x int, y int) {
graphics = JavaDesktopDynamic(graphics)

        var basicColorUtil IBasicColorSetUtil = BasicColorSetUtil_GetInstance(); _ = basicColorUtil
        basicColorUtil.SetBasicColorP3(graphics, BasicColorFactory_GetInstance().RED, BasicColorFactory_GetInstance().RED.IntValue())
        this.TextObjectText5(x, y)
        this.TextObjectText6(x, y)
        this.TextObjectText7(x, y)
        this.TextObjectText8(x, y)
}


func (this *GD0SpecialAnimation) TextObjectText5(x int, y int) {
        var CountSize int = this.Globals.CountRectangleList.Size(); _ = CountSize
        if CountSize != 0 {
            var CountGDGameLayer IGDGameLayer = func() IGDGameLayer { value := any(this.Globals.CountGDGameLayerList.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = CountGDGameLayer
            var CountGDobject *Count = func() *Count { value := any(CountGDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero *Count; return zero }; return value.(*Count) }(); _ = CountGDobject
            var CountX int = x + CountGDobject.XP; _ = CountX
            var CountY int = y + CountGDobject.YP; _ = CountY
            var CountRectangle *Rectangle = NewRectangle(this.PointFactory.CreateXY(CountX, CountY), CountGDobject.WidthValue(this.Globals.Graphics), CountGDobject.HeightValue(this.Globals.Graphics)); _ = CountRectangle
            this.Globals.CountRectangleList.Add(CountRectangle)
        }
}


func (this *GD0SpecialAnimation) TextObjectText6(x int, y int) {
        var ScoreNUMSize int = this.Globals.ScoreNUMRectangleList.Size(); _ = ScoreNUMSize
        if ScoreNUMSize != 0 {
            var ScoreNUMGDGameLayer IGDGameLayer = func() IGDGameLayer { value := any(this.Globals.ScoreNUMGDGameLayerList.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = ScoreNUMGDGameLayer
            var ScoreNUMGDobject *ScoreNUM = func() *ScoreNUM { value := any(ScoreNUMGDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero *ScoreNUM; return zero }; return value.(*ScoreNUM) }(); _ = ScoreNUMGDobject
            var ScoreNUMX int = x + ScoreNUMGDobject.XP; _ = ScoreNUMX
            var ScoreNUMY int = y + ScoreNUMGDobject.YP; _ = ScoreNUMY
            var ScoreNUMRectangle *Rectangle = NewRectangle(this.PointFactory.CreateXY(ScoreNUMX, ScoreNUMY), ScoreNUMGDobject.WidthValue(this.Globals.Graphics), ScoreNUMGDobject.HeightValue(this.Globals.Graphics)); _ = ScoreNUMRectangle
            this.Globals.ScoreNUMRectangleList.Add(ScoreNUMRectangle)
        }
}


func (this *GD0SpecialAnimation) TextObjectText7(x int, y int) {
        var ScoreTEXTSize int = this.Globals.ScoreTEXTRectangleList.Size(); _ = ScoreTEXTSize
        if ScoreTEXTSize != 0 {
            var ScoreTEXTGDGameLayer IGDGameLayer = func() IGDGameLayer { value := any(this.Globals.ScoreTEXTGDGameLayerList.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = ScoreTEXTGDGameLayer
            var ScoreTEXTGDobject *ScoreTEXT = func() *ScoreTEXT { value := any(ScoreTEXTGDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero *ScoreTEXT; return zero }; return value.(*ScoreTEXT) }(); _ = ScoreTEXTGDobject
            var ScoreTEXTX int = x + ScoreTEXTGDobject.XP; _ = ScoreTEXTX
            var ScoreTEXTY int = y + ScoreTEXTGDobject.YP; _ = ScoreTEXTY
            var ScoreTEXTRectangle *Rectangle = NewRectangle(this.PointFactory.CreateXY(ScoreTEXTX, ScoreTEXTY), ScoreTEXTGDobject.WidthValue(this.Globals.Graphics), ScoreTEXTGDobject.HeightValue(this.Globals.Graphics)); _ = ScoreTEXTRectangle
            this.Globals.ScoreTEXTRectangleList.Add(ScoreTEXTRectangle)
        }
}


func (this *GD0SpecialAnimation) TextObjectText8(x int, y int) {
        var BombTextNUMSize int = this.Globals.BombTextNUMRectangleList.Size(); _ = BombTextNUMSize
        if BombTextNUMSize != 0 {
            var BombTextNUMGDGameLayer IGDGameLayer = func() IGDGameLayer { value := any(this.Globals.BombTextNUMGDGameLayerList.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = BombTextNUMGDGameLayer
            var BombTextNUMGDobject *BombTextNUM = func() *BombTextNUM { value := any(BombTextNUMGDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero *BombTextNUM; return zero }; return value.(*BombTextNUM) }(); _ = BombTextNUMGDobject
            var BombTextNUMX int = x + BombTextNUMGDobject.XP; _ = BombTextNUMX
            var BombTextNUMY int = y + BombTextNUMGDobject.YP; _ = BombTextNUMY
            var BombTextNUMRectangle *Rectangle = NewRectangle(this.PointFactory.CreateXY(BombTextNUMX, BombTextNUMY), BombTextNUMGDobject.WidthValue(this.Globals.Graphics), BombTextNUMGDobject.HeightValue(this.Globals.Graphics)); _ = BombTextNUMRectangle
            this.Globals.BombTextNUMRectangleList.Add(BombTextNUMRectangle)
        }
}


func (this *GD0SpecialAnimation) Open() {
        BasicMotionGesturesHandler_GetInstance().AddListenerInterface(this.Globals.EventListenerInterfaceLastPoint)
        MovedMotionGesturesHandler_GetInstance().AddListenerInterface(this.Globals.EventListenerInterfaceLastPoint)
        ScrolledMotionGesturesHandler_GetInstance().AddListenerInterface(this.Globals.EventListenerInterfaceLastPoint)
        GDFormInputProcessor_GetInstance().Open()
}


func (this *GD0SpecialAnimation) Close() {
        GDFormInputProcessor_GetInstance().Close()
        MovedMotionGesturesHandler_GetInstance().RemoveListener(this.Globals.EventListenerInterfaceLastPoint)
        BasicMotionGesturesHandler_GetInstance().RemoveListener(this.Globals.EventListenerInterfaceLastPoint)
        ScrolledMotionGesturesHandler_GetInstance().RemoveListener(this.Globals.EventListenerInterfaceLastPoint)
        var motionEventListOfList []IBasicArrayList = this.Globals.MotionEventListOfList; _ = motionEventListOfList
        var size int = len(motionEventListOfList); _ = size
        for index := int(0); index &lt; size; index++ {
            var motionEventList IBasicArrayList = motionEventListOfList[index]; _ = motionEventList
            motionEventList.Clear()
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        }
        this.Globals.LastMotionGestureInput = this.TouchMotionGestureFactory.NO_MOTION
}


// throws Exception
func (this *GD0SpecialAnimation) ReinitInstances() {
        if !this.Clear {
            return
        }
        this.Globals.Reset()
        var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
        var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
        var size int; _ = size
        var gameLayer IGDGameLayer; _ = gameLayer
        size = this.Globals.ShipGDInstanceGDGameLayerList.Size()
        for index := int(0); index &lt; size; index++ {
            gameLayer = func() IGDGameLayer { value := any(this.Globals.ShipGDInstanceGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
            gameLayer.GetDimensionalBehavior().GetAnimationBehavior().Add(gameLayer)
            gameLayer.GDGameLayer_().GdObject.Reset()
            gameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.Insert(gameLayer)
        }
        this.Globals.ShipGDGameLayerList.AddAllList(this.Globals.ShipGDInstanceGDGameLayerList)
        size = this.Globals.BackgroundGDInstanceGDGameLayerList.Size()
        for index := int(0); index &lt; size; index++ {
            gameLayer = func() IGDGameLayer { value := any(this.Globals.BackgroundGDInstanceGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
            gameLayer.GetDimensionalBehavior().GetAnimationBehavior().Add(gameLayer)
            gameLayer.GDGameLayer_().GdObject.Reset()
            gameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.Insert(gameLayer)
        }
        this.Globals.BackgroundGDGameLayerList.AddAllList(this.Globals.BackgroundGDInstanceGDGameLayerList)
        size = this.Globals.LeftGDInstanceGDGameLayerList.Size()
        for index := int(0); index &lt; size; index++ {
            gameLayer = func() IGDGameLayer { value := any(this.Globals.LeftGDInstanceGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
            gameLayer.GetDimensionalBehavior().GetAnimationBehavior().Add(gameLayer)
            gameLayer.GDGameLayer_().GdObject.Reset()
            gameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.Insert(gameLayer)
        }
        this.Globals.LeftGDGameLayerList.AddAllList(this.Globals.LeftGDInstanceGDGameLayerList)
        size = this.Globals.RightGDInstanceGDGameLayerList.Size()
        for index := int(0); index &lt; size; index++ {
            gameLayer = func() IGDGameLayer { value := any(this.Globals.RightGDInstanceGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
            gameLayer.GetDimensionalBehavior().GetAnimationBehavior().Add(gameLayer)
            gameLayer.GDGameLayer_().GdObject.Reset()
            gameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.Insert(gameLayer)
        }
        this.Globals.RightGDGameLayerList.AddAllList(this.Globals.RightGDInstanceGDGameLayerList)
        size = this.Globals.FireGDInstanceGDGameLayerList.Size()
        for index := int(0); index &lt; size; index++ {
            gameLayer = func() IGDGameLayer { value := any(this.Globals.FireGDInstanceGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
            gameLayer.GetDimensionalBehavior().GetAnimationBehavior().Add(gameLayer)
            gameLayer.GDGameLayer_().GdObject.Reset()
            gameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.Insert(gameLayer)
        }
        this.Globals.FireGDGameLayerList.AddAllList(this.Globals.FireGDInstanceGDGameLayerList)
        size = this.Globals.ScoreTEXTGDInstanceGDGameLayerList.Size()
        for index := int(0); index &lt; size; index++ {
            gameLayer = func() IGDGameLayer { value := any(this.Globals.ScoreTEXTGDInstanceGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
            gameLayer.GetDimensionalBehavior().GetAnimationBehavior().Add(gameLayer)
            gameLayer.GDGameLayer_().GdObject.Reset()
            gameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.Insert(gameLayer)
        }
        this.Globals.ScoreTEXTGDGameLayerList.AddAllList(this.Globals.ScoreTEXTGDInstanceGDGameLayerList)
        size = this.Globals.ScoreNUMGDInstanceGDGameLayerList.Size()
        for index := int(0); index &lt; size; index++ {
            gameLayer = func() IGDGameLayer { value := any(this.Globals.ScoreNUMGDInstanceGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
            gameLayer.GetDimensionalBehavior().GetAnimationBehavior().Add(gameLayer)
            gameLayer.GDGameLayer_().GdObject.Reset()
            gameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.Insert(gameLayer)
        }
        this.Globals.ScoreNUMGDGameLayerList.AddAllList(this.Globals.ScoreNUMGDInstanceGDGameLayerList)
        size = this.Globals.CountGDInstanceGDGameLayerList.Size()
        for index := int(0); index &lt; size; index++ {
            gameLayer = func() IGDGameLayer { value := any(this.Globals.CountGDInstanceGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
            gameLayer.GetDimensionalBehavior().GetAnimationBehavior().Add(gameLayer)
            gameLayer.GDGameLayer_().GdObject.Reset()
            gameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.Insert(gameLayer)
        }
        this.Globals.CountGDGameLayerList.AddAllList(this.Globals.CountGDInstanceGDGameLayerList)
        size = this.Globals.BombTextNUMGDInstanceGDGameLayerList.Size()
        for index := int(0); index &lt; size; index++ {
            gameLayer = func() IGDGameLayer { value := any(this.Globals.BombTextNUMGDInstanceGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
            gameLayer.GetDimensionalBehavior().GetAnimationBehavior().Add(gameLayer)
            gameLayer.GDGameLayer_().GdObject.Reset()
            gameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.Insert(gameLayer)
        }
        this.Globals.BombTextNUMGDGameLayerList.AddAllList(this.Globals.BombTextNUMGDInstanceGDGameLayerList)
        this.Builder.Build()
        this.LogUtil.PutF("This layout should not be the highscore layout", this, this.CommonStrings.PROCESS)
        this.Globals.HighscoreSubmissionComplete = false
        this.Clear = false
}


func (this *GD0SpecialAnimation) Reset() {
        this.Clear = true
        GDFormInputProcessor_GetInstance().Reset()
        this.Globals.Invader1GDGameLayerList.Clear()
        this.Globals.Invader1CacheGDGameLayerList.Clear()
        this.Globals.Invader2GDGameLayerList.Clear()
        this.Globals.Invader2CacheGDGameLayerList.Clear()
        this.Globals.Invader3GDGameLayerList.Clear()
        this.Globals.Invader3CacheGDGameLayerList.Clear()
        this.Globals.ShipGDGameLayerList.Clear()
        this.Globals.ShipCacheGDGameLayerList.Clear()
        this.Globals.BackgroundGDGameLayerList.Clear()
        this.Globals.BackgroundCacheGDGameLayerList.Clear()
        this.Globals.BulletGDGameLayerList.Clear()
        this.Globals.BulletCacheGDGameLayerList.Clear()
        this.Globals.LeftGDGameLayerList.Clear()
        this.Globals.LeftCacheGDGameLayerList.Clear()
        this.Globals.RightGDGameLayerList.Clear()
        this.Globals.RightCacheGDGameLayerList.Clear()
        this.Globals.FireGDGameLayerList.Clear()
        this.Globals.FireCacheGDGameLayerList.Clear()
        this.Globals.ScoreTEXTGDGameLayerList.Clear()
        this.Globals.ScoreTEXTRectangleList.Clear()
        this.Globals.ScoreTEXTCacheGDGameLayerList.Clear()
        this.Globals.ScoreNUMGDGameLayerList.Clear()
        this.Globals.ScoreNUMRectangleList.Clear()
        this.Globals.ScoreNUMCacheGDGameLayerList.Clear()
        this.Globals.UFOGDGameLayerList.Clear()
        this.Globals.UFOCacheGDGameLayerList.Clear()
        this.Globals.BombGDGameLayerList.Clear()
        this.Globals.BombCacheGDGameLayerList.Clear()
        this.Globals.CountGDGameLayerList.Clear()
        this.Globals.CountRectangleList.Clear()
        this.Globals.CountCacheGDGameLayerList.Clear()
        this.Globals.BombTextNUMGDGameLayerList.Clear()
        this.Globals.BombTextNUMRectangleList.Clear()
        this.Globals.BombTextNUMCacheGDGameLayerList.Clear()
        this.Globals.BaseGDGameLayerList.Clear()
        this.Globals.BaseCacheGDGameLayerList.Clear()
        this.GdNodes.Clear()
}


func (this *GD0SpecialAnimation) GetGlobals() IGDSceneGlobals {
        return this.Globals
}


var GD0SpecialAnimation_classInit JavaClassInit
func GD0SpecialAnimation_EnsureInitialized() {
GD0SpecialAnimation_classInit.Ensure(func() {
GD0SpecialAnimation_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0SpecialAnimation_Instance_Access() *any { GD0SpecialAnimation_EnsureInitialized(); return &amp;GD0SpecialAnimation_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>/*
 *layoutName=Title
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

//Layout name=Title
type GD1SpecialAnimation struct {
    GDSpecialAnimation
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    PointFactory *PointFactory
    RectangleCollisionUtil *RectangleCollisionUtil
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GdNodeStatsFactory IBaseGDNodeStats
    StringBuilder *StringMaker
    GdNodes *GDNodes
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GdGlobalsSpecialAnimation *GDGlobalsSpecialAnimation
    Globals *GD1SpecialAnimationGlobals
    Builder *GD1SpecialAnimationBuilder
    TouchMotionGestureFactory *TouchMotionGestureFactory
    Clear bool
}

var GD1SpecialAnimation_Instance any 

func (this *GD1SpecialAnimation) initFields() {
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.PointFactory = PointFactory_GetInstance()
    this.RectangleCollisionUtil = RectangleCollisionUtil_GetInstance()
    this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
    this.GdNodeStatsFactory = GDNodeStatsFactory_GetInstance()
    this.StringBuilder = NewStringMaker()
    this.GdNodes = GDNodeUtil_GetInstance().GetOrCreateInstance(1)
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.GdGlobalsSpecialAnimation = GDGlobalsSpecialAnimation_GetInstance()
    
    
    this.TouchMotionGestureFactory = TouchMotionGestureFactory_GetInstance()
    this.Clear = false
}


// throws Exception
func GD1SpecialAnimation_GetInstance_1(abCanvas IMyCanvas, allBinaryGameLayerManager IAllBinaryGameLayerManager) *GD1SpecialAnimation {
abCanvas = JavaDesktopDynamic(abCanvas)

allBinaryGameLayerManager = JavaDesktopDynamic(allBinaryGameLayerManager)

GD1SpecialAnimation_EnsureInitialized()

        var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
        abToGBUtil.AbCanvas = abCanvas
        abToGBUtil.AllBinaryGameLayerManager = allBinaryGameLayerManager
        if (*GD1SpecialAnimation_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD1SpecialAnimation_Instance_Access()) = NewGD1SpecialAnimation()
        } else {
            var myInstance *GD1SpecialAnimation = func() *GD1SpecialAnimation { value := any((*GD1SpecialAnimation_Instance_Access())); if value == nil { var zero *GD1SpecialAnimation; return zero }; return value.(*GD1SpecialAnimation) }(); _ = myInstance
            myInstance.ReinitInstances()
        }
        return func() *GD1SpecialAnimation { value := any((*GD1SpecialAnimation_Instance_Access())); if value == nil { var zero *GD1SpecialAnimation; return zero }; return value.(*GD1SpecialAnimation) }()
}

// Java overloads of GD1SpecialAnimation.getInstance
func GD1SpecialAnimation_GetInstance(args ...any) *GD1SpecialAnimation {
GD1SpecialAnimation_EnsureInitialized()

    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 2 &amp;&amp; Java_IsArg[IMyCanvas](args[0], pass) &amp;&amp; Java_IsArg[IAllBinaryGameLayerManager](args[1], pass) {
            return GD1SpecialAnimation_GetInstance_1(Java_Arg[IMyCanvas](args[0]), Java_Arg[IAllBinaryGameLayerManager](args[1]))
        }
        if len(args) == 0 {
            return GD1SpecialAnimation_GetInstance_2()
        }
    }
    panic("No Java overload of GD1SpecialAnimation.getInstance for the arguments")
}


func GD1SpecialAnimation_GetInstance_2() *GD1SpecialAnimation {
GD1SpecialAnimation_EnsureInitialized()

        return func() *GD1SpecialAnimation { value := any((*GD1SpecialAnimation_Instance_Access())); if value == nil { var zero *GD1SpecialAnimation; return zero }; return value.(*GD1SpecialAnimation) }()
}


func NewGD1SpecialAnimation() *GD1SpecialAnimation {
javaObject := new(GD1SpecialAnimation)
 return JavaInit_NewGD1SpecialAnimation(javaObject, javaObject) }
func JavaInit_NewGD1SpecialAnimation(this *GD1SpecialAnimation, javaSelf any) *GD1SpecialAnimation {
GD1SpecialAnimation_EnsureInitialized()

    
    JavaInit_NewGDSpecialAnimation(&amp;this.GDSpecialAnimation, javaSelf)
    this.initFields()
        this.LogUtil.PutF(this.CommonStrings.START, this, this.CommonStrings.CONSTRUCTOR)
        var scale float32 = GD1LayoutUtil_GetInstance().Scale; _ = scale
        var scaleLayout int = 1; _ = scaleLayout
        var scaleTouchButtons float32 = GDConfig_GetInstance().GetGameScale(1.0, 1.0, 1.0); _ = scaleTouchButtons
        this.GdNodeStatsFactory.Reset()
        this.Globals = GD1SpecialAnimationGlobals_GetInstanceOrCreate()
        GD1GDObjectsFactory_GetInstanceOrCreate()
        this.Builder = NewGD1SpecialAnimationBuilder()
        this.GdNodeStatsFactory.Log(this.StringBuilder, this)
        this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.CONSTRUCTOR)
    return this
}


// throws Exception
func (this *GD1SpecialAnimation) ProcessMotionEvents() {
        var motionEventList IBasicArrayList = func() IBasicArrayList { value := any(this.Globals.MotionEventListOfList[this.Globals.ProcessingMotionEventListIndex]); if value == nil { var zero IBasicArrayList; return zero }; return value.(IBasicArrayList) }(); _ = motionEventList
        var motionEventSize int = motionEventList.Size(); _ = motionEventSize
        var motionGestureEvent *MotionGestureEvent; _ = motionGestureEvent
        var motionGestureInput *MotionGestureInput; _ = motionGestureInput
        var pressedAlready bool = false; _ = pressedAlready
        for index := int(0); index &lt; motionEventSize; index++ {
            motionGestureEvent = func() *MotionGestureEvent { value := any(motionEventList.Get(index)); if value == nil { var zero *MotionGestureEvent; return zero }; return value.(*MotionGestureEvent) }()
            motionGestureInput = motionGestureEvent.GetMotionGesture()
            if motionGestureInput == this.TouchMotionGestureFactory.PRESSED {
                this.Globals.LastMotionGestureInput = motionGestureInput
                pressedAlready = true
            } else if motionGestureInput == this.TouchMotionGestureFactory.RELEASED {
                if pressedAlready {
                    motionEventSize = index
                    break
                }
                this.Globals.LastMotionGestureInput = motionGestureInput
            }
            this.Globals.LastPointGDNode.ProcessMotion(motionGestureEvent, this.Globals.LastMotionGestureInput)
            this.Globals.MouseButtonGDNode_22392.ProcessMotion(motionGestureEvent, this.Globals.LastMotionGestureInput)
            if motionGestureInput == this.TouchMotionGestureFactory.RELEASED {
                this.Globals.MouseButtonGDNode_22392.ProcessReleased()
            }
        }
        for index := int(0); index &lt; motionEventSize; index++ {
            motionEventList.RemoveAt(0)
        }
        var scrollingMotionEventList IBasicArrayList = func() IBasicArrayList { value := any(this.Globals.ScrollingMotionEventListOfList[this.Globals.ProcessingMotionEventListIndex]); if value == nil { var zero IBasicArrayList; return zero }; return value.(IBasicArrayList) }(); _ = scrollingMotionEventList
        motionEventSize = scrollingMotionEventList.Size()
        pressedAlready = false
        for index := int(0); index &lt; motionEventSize; index++ {
            motionGestureEvent = func() *MotionGestureEvent { value := any(scrollingMotionEventList.Get(index)); if value == nil { var zero *MotionGestureEvent; return zero }; return value.(*MotionGestureEvent) }()
            motionGestureInput = motionGestureEvent.GetMotionGesture()
            if motionGestureInput == this.TouchMotionGestureFactory.PRESSED {
                this.Globals.LastMotionGestureInput = motionGestureInput
                pressedAlready = true
            } else if motionGestureInput == this.TouchMotionGestureFactory.RELEASED {
                if pressedAlready {
                    motionEventSize = index
                    break
                }
                this.Globals.LastScrollingMotionGestureInput = motionGestureInput
            }
        }
        for index := int(0); index &lt; motionEventSize; index++ {
            scrollingMotionEventList.RemoveAt(0)
        }
}


func (this *GD1SpecialAnimation) Process() {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.PROCESS, e)
                }
            }()
            this.GdUtil.GlobalsGameTickTimeDelayHelper.Loop()
            if this.Globals.ProcessingMotionEventListIndex == 0 {
                this.Globals.ProcessingMotionEventListIndex = 1
                this.Globals.InUseMotionEventListIndex = 0
            } else {
                this.Globals.ProcessingMotionEventListIndex = 0
                this.Globals.InUseMotionEventListIndex = 1
            }
            if this.Globals.ProcessingScrollingMotionEventListIndex == 0 {
                this.Globals.ProcessingScrollingMotionEventListIndex = 1
                this.Globals.InUseScrollingMotionEventListIndex = 0
            } else {
                this.Globals.ProcessingScrollingMotionEventListIndex = 0
                this.Globals.InUseScrollingMotionEventListIndex = 1
            }
            this.ProcessMotionEvents()
            this.GdNodes.Process()
            this.GdGlobalsSpecialAnimation.Process_Java(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_22250].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_22387].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_22424].Process()
            var size int; _ = size
            if !Java_SameArray(this.Globals.BackgroundGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                size = this.Globals.BackgroundGDGameLayerList.Size()
                var gameLayer IGDGameLayer; _ = gameLayer
                for index := int(0); index &lt; size; index++ {
                    gameLayer = (func() IGDGameLayer { value := any(this.Globals.BackgroundGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
                    gameLayer.Process(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                    gameLayer.Animate(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                }
            }
            if !Java_SameArray(this.Globals.TitleGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                size = this.Globals.TitleGDGameLayerList.Size()
                var gameLayer IGDGameLayer; _ = gameLayer
                for index := int(0); index &lt; size; index++ {
                    gameLayer = (func() IGDGameLayer { value := any(this.Globals.TitleGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
                    gameLayer.Process(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                    gameLayer.Animate(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                }
            }
            if !Java_SameArray(this.Globals.Instruction1GDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                size = this.Globals.Instruction1GDGameLayerList.Size()
                var gameLayer IGDGameLayer; _ = gameLayer
                for index := int(0); index &lt; size; index++ {
                    gameLayer = (func() IGDGameLayer { value := any(this.Globals.Instruction1GDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
                    gameLayer.Process(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                    gameLayer.Animate(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                }
            }
            if !Java_SameArray(this.Globals.Instruction2GDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                size = this.Globals.Instruction2GDGameLayerList.Size()
                var gameLayer IGDGameLayer; _ = gameLayer
                for index := int(0); index &lt; size; index++ {
                    gameLayer = (func() IGDGameLayer { value := any(this.Globals.Instruction2GDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
                    gameLayer.Process(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                    gameLayer.Animate(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                }
            }
            if !Java_SameArray(this.Globals.Instruction1bGDGameLayerList.BasicArrayList_().ObjectArray, this.NullUtil.NULL_OBJECT_ARRAY) {
                size = this.Globals.Instruction1bGDGameLayerList.Size()
                var gameLayer IGDGameLayer; _ = gameLayer
                for index := int(0); index &lt; size; index++ {
                    gameLayer = (func() IGDGameLayer { value := any(this.Globals.Instruction1bGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }())
                    gameLayer.Process(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                    gameLayer.Animate(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                }
            }
            this.GdUtil.GlobalsGameTickTimeDelayHelper.LastStartTime = this.GameTickTimeDelayHelper.StartTime
            return
        }(); tryControl1 == 1 {
            return
        }
}


func (this *GD1SpecialAnimation) Paint(graphics IGraphics, x int, y int) {
graphics = JavaDesktopDynamic(graphics)

        var basicColorUtil IBasicColorSetUtil = BasicColorSetUtil_GetInstance(); _ = basicColorUtil
        basicColorUtil.SetBasicColorP3(graphics, BasicColorFactory_GetInstance().RED, BasicColorFactory_GetInstance().RED.IntValue())
        this.TextObjectText1(x, y)
        this.TextObjectText2(x, y)
        this.TextObjectText4(x, y)
        this.TextObjectText5(x, y)
}


func (this *GD1SpecialAnimation) TextObjectText1(x int, y int) {
        var TitleSize int = this.Globals.TitleRectangleList.Size(); _ = TitleSize
        if TitleSize != 0 {
            var TitleGDGameLayer IGDGameLayer = func() IGDGameLayer { value := any(this.Globals.TitleGDGameLayerList.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = TitleGDGameLayer
            var TitleGDobject *Title = func() *Title { value := any(TitleGDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero *Title; return zero }; return value.(*Title) }(); _ = TitleGDobject
            var TitleX int = x + TitleGDobject.XP; _ = TitleX
            var TitleY int = y + TitleGDobject.YP; _ = TitleY
            var TitleRectangle *Rectangle = NewRectangle(this.PointFactory.CreateXY(TitleX, TitleY), TitleGDobject.WidthValue(this.Globals.Graphics), TitleGDobject.HeightValue(this.Globals.Graphics)); _ = TitleRectangle
            this.Globals.TitleRectangleList.Add(TitleRectangle)
        }
}


func (this *GD1SpecialAnimation) TextObjectText2(x int, y int) {
        var Instruction2Size int = this.Globals.Instruction2RectangleList.Size(); _ = Instruction2Size
        if Instruction2Size != 0 {
            var Instruction2GDGameLayer IGDGameLayer = func() IGDGameLayer { value := any(this.Globals.Instruction2GDGameLayerList.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = Instruction2GDGameLayer
            var Instruction2GDobject *Instruction2 = func() *Instruction2 { value := any(Instruction2GDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero *Instruction2; return zero }; return value.(*Instruction2) }(); _ = Instruction2GDobject
            var Instruction2X int = x + Instruction2GDobject.XP; _ = Instruction2X
            var Instruction2Y int = y + Instruction2GDobject.YP; _ = Instruction2Y
            var Instruction2Rectangle *Rectangle = NewRectangle(this.PointFactory.CreateXY(Instruction2X, Instruction2Y), Instruction2GDobject.WidthValue(this.Globals.Graphics), Instruction2GDobject.HeightValue(this.Globals.Graphics)); _ = Instruction2Rectangle
            this.Globals.Instruction2RectangleList.Add(Instruction2Rectangle)
        }
}


func (this *GD1SpecialAnimation) TextObjectText4(x int, y int) {
        var Instruction1Size int = this.Globals.Instruction1RectangleList.Size(); _ = Instruction1Size
        if Instruction1Size != 0 {
            var Instruction1GDGameLayer IGDGameLayer = func() IGDGameLayer { value := any(this.Globals.Instruction1GDGameLayerList.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = Instruction1GDGameLayer
            var Instruction1GDobject *Instruction1 = func() *Instruction1 { value := any(Instruction1GDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero *Instruction1; return zero }; return value.(*Instruction1) }(); _ = Instruction1GDobject
            var Instruction1X int = x + Instruction1GDobject.XP; _ = Instruction1X
            var Instruction1Y int = y + Instruction1GDobject.YP; _ = Instruction1Y
            var Instruction1Rectangle *Rectangle = NewRectangle(this.PointFactory.CreateXY(Instruction1X, Instruction1Y), Instruction1GDobject.WidthValue(this.Globals.Graphics), Instruction1GDobject.HeightValue(this.Globals.Graphics)); _ = Instruction1Rectangle
            this.Globals.Instruction1RectangleList.Add(Instruction1Rectangle)
        }
}


func (this *GD1SpecialAnimation) TextObjectText5(x int, y int) {
        var Instruction1bSize int = this.Globals.Instruction1bRectangleList.Size(); _ = Instruction1bSize
        if Instruction1bSize != 0 {
            var Instruction1bGDGameLayer IGDGameLayer = func() IGDGameLayer { value := any(this.Globals.Instruction1bGDGameLayerList.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = Instruction1bGDGameLayer
            var Instruction1bGDobject *Instruction1b = func() *Instruction1b { value := any(Instruction1bGDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero *Instruction1b; return zero }; return value.(*Instruction1b) }(); _ = Instruction1bGDobject
            var Instruction1bX int = x + Instruction1bGDobject.XP; _ = Instruction1bX
            var Instruction1bY int = y + Instruction1bGDobject.YP; _ = Instruction1bY
            var Instruction1bRectangle *Rectangle = NewRectangle(this.PointFactory.CreateXY(Instruction1bX, Instruction1bY), Instruction1bGDobject.WidthValue(this.Globals.Graphics), Instruction1bGDobject.HeightValue(this.Globals.Graphics)); _ = Instruction1bRectangle
            this.Globals.Instruction1bRectangleList.Add(Instruction1bRectangle)
        }
}


func (this *GD1SpecialAnimation) Open() {
        BasicMotionGesturesHandler_GetInstance().AddListenerInterface(this.Globals.EventListenerInterfaceLastPoint)
        MovedMotionGesturesHandler_GetInstance().AddListenerInterface(this.Globals.EventListenerInterfaceLastPoint)
        ScrolledMotionGesturesHandler_GetInstance().AddListenerInterface(this.Globals.EventListenerInterfaceLastPoint)
        GDFormInputProcessor_GetInstance().Open()
}


func (this *GD1SpecialAnimation) Close() {
        GDFormInputProcessor_GetInstance().Close()
        MovedMotionGesturesHandler_GetInstance().RemoveListener(this.Globals.EventListenerInterfaceLastPoint)
        BasicMotionGesturesHandler_GetInstance().RemoveListener(this.Globals.EventListenerInterfaceLastPoint)
        ScrolledMotionGesturesHandler_GetInstance().RemoveListener(this.Globals.EventListenerInterfaceLastPoint)
        var motionEventListOfList []IBasicArrayList = this.Globals.MotionEventListOfList; _ = motionEventListOfList
        var size int = len(motionEventListOfList); _ = size
        for index := int(0); index &lt; size; index++ {
            var motionEventList IBasicArrayList = motionEventListOfList[index]; _ = motionEventList
            motionEventList.Clear()
        }
        this.Globals.LastMotionGestureInput = this.TouchMotionGestureFactory.NO_MOTION
}


// throws Exception
func (this *GD1SpecialAnimation) ReinitInstances() {
        if !this.Clear {
            return
        }
        this.Globals.Reset()
        var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
        var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
        var size int; _ = size
        var gameLayer IGDGameLayer; _ = gameLayer
        size = this.Globals.BackgroundGDInstanceGDGameLayerList.Size()
        for index := int(0); index &lt; size; index++ {
            gameLayer = func() IGDGameLayer { value := any(this.Globals.BackgroundGDInstanceGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
            gameLayer.GetDimensionalBehavior().GetAnimationBehavior().Add(gameLayer)
            gameLayer.GDGameLayer_().GdObject.Reset()
            gameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.Insert(gameLayer)
        }
        this.Globals.BackgroundGDGameLayerList.AddAllList(this.Globals.BackgroundGDInstanceGDGameLayerList)
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        size = this.Globals.TitleGDInstanceGDGameLayerList.Size()
        for index := int(0); index &lt; size; index++ {
            gameLayer = func() IGDGameLayer { value := any(this.Globals.TitleGDInstanceGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
            gameLayer.GetDimensionalBehavior().GetAnimationBehavior().Add(gameLayer)
            gameLayer.GDGameLayer_().GdObject.Reset()
            gameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.Insert(gameLayer)
        }
        this.Globals.TitleGDGameLayerList.AddAllList(this.Globals.TitleGDInstanceGDGameLayerList)
        size = this.Globals.Instruction1GDInstanceGDGameLayerList.Size()
        for index := int(0); index &lt; size; index++ {
            gameLayer = func() IGDGameLayer { value := any(this.Globals.Instruction1GDInstanceGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
            gameLayer.GetDimensionalBehavior().GetAnimationBehavior().Add(gameLayer)
            gameLayer.GDGameLayer_().GdObject.Reset()
            gameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.Insert(gameLayer)
        }
        this.Globals.Instruction1GDGameLayerList.AddAllList(this.Globals.Instruction1GDInstanceGDGameLayerList)
        size = this.Globals.Instruction2GDInstanceGDGameLayerList.Size()
        for index := int(0); index &lt; size; index++ {
            gameLayer = func() IGDGameLayer { value := any(this.Globals.Instruction2GDInstanceGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
            gameLayer.GetDimensionalBehavior().GetAnimationBehavior().Add(gameLayer)
            gameLayer.GDGameLayer_().GdObject.Reset()
            gameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.Insert(gameLayer)
        }
        this.Globals.Instruction2GDGameLayerList.AddAllList(this.Globals.Instruction2GDInstanceGDGameLayerList)
        size = this.Globals.Instruction1bGDInstanceGDGameLayerList.Size()
        for index := int(0); index &lt; size; index++ {
            gameLayer = func() IGDGameLayer { value := any(this.Globals.Instruction1bGDInstanceGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
            gameLayer.GetDimensionalBehavior().GetAnimationBehavior().Add(gameLayer)
            gameLayer.GDGameLayer_().GdObject.Reset()
            gameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
            allBinaryGameLayerManager.Insert(gameLayer)
        }
        this.Globals.Instruction1bGDGameLayerList.AddAllList(this.Globals.Instruction1bGDInstanceGDGameLayerList)
        this.Builder.Build()
        this.LogUtil.PutF("This layout should not be the highscore layout", this, this.CommonStrings.PROCESS)
        this.Globals.HighscoreSubmissionComplete = false
        this.Clear = false
}


func (this *GD1SpecialAnimation) Reset() {
        this.Clear = true
        GDFormInputProcessor_GetInstance().Reset()
        this.Globals.BackgroundGDGameLayerList.Clear()
        this.Globals.BackgroundCacheGDGameLayerList.Clear()
        this.Globals.TitleGDGameLayerList.Clear()
        this.Globals.TitleRectangleList.Clear()
        this.Globals.TitleCacheGDGameLayerList.Clear()
        this.Globals.Instruction1GDGameLayerList.Clear()
        this.Globals.Instruction1RectangleList.Clear()
        this.Globals.Instruction1CacheGDGameLayerList.Clear()
        this.Globals.Instruction2GDGameLayerList.Clear()
        this.Globals.Instruction2RectangleList.Clear()
        this.Globals.Instruction2CacheGDGameLayerList.Clear()
        this.Globals.Instruction1bGDGameLayerList.Clear()
        this.Globals.Instruction1bRectangleList.Clear()
        this.Globals.Instruction1bCacheGDGameLayerList.Clear()
        this.GdNodes.Clear()
}


func (this *GD1SpecialAnimation) GetGlobals() IGDSceneGlobals {
        return this.Globals
}


var GD1SpecialAnimation_classInit JavaClassInit
func GD1SpecialAnimation_EnsureInitialized() {
GD1SpecialAnimation_classInit.Ensure(func() {
GD1SpecialAnimation_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD1SpecialAnimation_Instance_Access() *any { GD1SpecialAnimation_EnsureInitialized(); return &amp;GD1SpecialAnimation_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>
