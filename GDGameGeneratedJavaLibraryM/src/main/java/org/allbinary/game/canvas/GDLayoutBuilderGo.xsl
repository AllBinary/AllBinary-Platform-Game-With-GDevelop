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
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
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

//LayoutBuilder name=Phase1
type GD0SpecialAnimationBuilder struct {
    SpecialAnimation
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    PointFactory *PointFactory
    BasicColorUtil *BasicColorUtil
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    GameGlobalsFactory *GameGlobalsFactory
    ObjectStrings *GDObjectStrings
    GdNodeStatsFactory IBaseGDNodeStats
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    GdObjectsFactory *GD0GDObjectsFactory
}


func (this *GD0SpecialAnimationBuilder) initFields() {
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.PointFactory = PointFactory_GetInstance()
    this.BasicColorUtil = BasicColorUtil_GetInstance()
    this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
    this.ObjectStrings = GDObjectStrings_GetInstance()
    this.GdNodeStatsFactory = GDNodeStatsFactory_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.Globals = GD0SpecialAnimationGlobals_GetInstance()
    this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
    this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
}


func (this *GD0SpecialAnimationBuilder) CreateSpecialAnimationImageResources() *GD0SpecialAnimationImageResources {
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 *GD0SpecialAnimationImageResources) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION_LABEL + "GD0SpecialAnimationImageResources", this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            tryControl1, tryResult1 = 1, GD0SpecialAnimationImageResources_GetInstanceOrCreate(); return
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        return nil
}


func (this *GD0SpecialAnimationBuilder) CreateSpecialAnimationTouchImageResources() *GD0SpecialAnimationTouchImageResources {
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 *GD0SpecialAnimationTouchImageResources) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION_LABEL + "GD0SpecialAnimationTouchImageResources", this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            tryControl1, tryResult1 = 1, GD0SpecialAnimationTouchImageResources_GetInstanceOrCreate(); return
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        return nil
}


func (this *GD0SpecialAnimationBuilder) CreateSpecialAnimationGDResources() *GD0SpecialAnimationGDResources {
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 *GD0SpecialAnimationGDResources) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            tryControl1, tryResult1 = 1, GD0SpecialAnimationGDResources_GetInstanceOrCreate(); return
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        return nil
}


func (this *GD0SpecialAnimationBuilder) CreateGlobalSpecialAnimationImageResources() *GDGlobalSpecialAnimationImageResources {
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 *GDGlobalSpecialAnimationImageResources) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION_LABEL + "GDGlobalSpecialAnimationImageResources", this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            tryControl1, tryResult1 = 1, GDGlobalSpecialAnimationImageResources_GetInstanceOrCreate(); return
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        return nil
}


func (this *GD0SpecialAnimationBuilder) CreateGlobalsSpecialAnimationGDResources() *GDGlobalsGDResources {
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 *GDGlobalsGDResources) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            tryControl1, tryResult1 = 1, GDGlobalsGDResources_GetInstanceOrCreate(); return
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        return nil
}


func NewGD0SpecialAnimationBuilder() *GD0SpecialAnimationBuilder {
javaObject := new(GD0SpecialAnimationBuilder)
 return JavaInit_NewGD0SpecialAnimationBuilder(javaObject, javaObject) }
func JavaInit_NewGD0SpecialAnimationBuilder(this *GD0SpecialAnimationBuilder, javaSelf any) *GD0SpecialAnimationBuilder {
    
        JavaInit_NewSpecialAnimation(&amp;this.SpecialAnimation, javaSelf, AnimationBehavior_GetInstance())
        this.initFields()
        var scale float32 = GD0LayoutUtil_GetInstance().Scale; _ = scale
        var scaleLayout int = 1; _ = scaleLayout
        var scaleTouchButtons float32 = 1.0; _ = scaleTouchButtons
        this.LogUtil.PutF(JavaDesktopString(NewStringMaker().Append(this.CommonStrings.START).Append(":GD0SpecialAnimationBuilder scale: ").Appendfloat(scale)), this, this.CommonStrings.CONSTRUCTOR)
        this.Globals.EventListenerInterfaceLastPoint = NewGD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener(this)
        this.Globals.LastPointGDNode = NewGD0SpecialAnimationBuilder_Anonymous1(this, NewGDNode(-14489))
        this.Globals.MouseButtonGDNode_19564 = NewGD0SpecialAnimationBuilder_Anonymous2(this, NewGDNode(-19564))
        var externalEventNodes *GD0SpecialAnimationExternalEventGDNodes; _ = externalEventNodes
        var externalLayoutNodes *GD0SpecialAnimationExternalLayoutGDNodes; _ = externalLayoutNodes
        var externalActionNodes *GD0SpecialAnimationExternalActionGDNodes; _ = externalActionNodes
        var externalConditionNodes *GD0SpecialAnimationExternalConditionGDNodes; _ = externalConditionNodes
        var externalOtherEventNodes *GD0SpecialAnimationExternalOtherEventGDNodes; _ = externalOtherEventNodes
        var externalObjectEventNodes *GD0SpecialAnimationExternalObjectEventGDNodes; _ = externalObjectEventNodes
        var actionNodes *GD0SpecialAnimationActionGDNodes; _ = actionNodes
        var conditionNodes *GD0SpecialAnimationConditionGDNodes; _ = conditionNodes
        var otherEventNodes *GD0SpecialAnimationOtherEventGDNodes; _ = otherEventNodes
        var objectEventNodes *GD0SpecialAnimationObjectEventGDNodes; _ = objectEventNodes
        var nodeArray []IGDNode = this.GameGlobals.NodeArray; _ = nodeArray
        var size int = len(nodeArray); _ = size
        var globalImageResources *GDGlobalSpecialAnimationImageResources = this.CreateGlobalSpecialAnimationImageResources(); _ = globalImageResources
        var imageResources *GD0SpecialAnimationImageResources = this.CreateSpecialAnimationImageResources(); _ = imageResources
        var touchImageResources *GD0SpecialAnimationTouchImageResources = this.CreateSpecialAnimationTouchImageResources(); _ = touchImageResources
        var globalResources *GDGlobalsGDResources = this.CreateGlobalsSpecialAnimationGDResources(); _ = globalResources
        var resources *GD0SpecialAnimationGDResources = this.CreateSpecialAnimationGDResources(); _ = resources
        externalEventNodes = GD0SpecialAnimationExternalEventGDNodes_GetInstance()
        externalLayoutNodes = GD0SpecialAnimationExternalLayoutGDNodes_GetInstance()
        externalActionNodes = GD0SpecialAnimationExternalActionGDNodes_GetInstance()
        externalConditionNodes = GD0SpecialAnimationExternalConditionGDNodes_GetInstance()
        externalOtherEventNodes = GD0SpecialAnimationExternalOtherEventGDNodes_GetInstance()
        externalObjectEventNodes = GD0SpecialAnimationExternalObjectEventGDNodes_GetInstance()
        actionNodes = GD0SpecialAnimationActionGDNodes_GetInstance()
        conditionNodes = GD0SpecialAnimationConditionGDNodes_GetInstance()
        otherEventNodes = GD0SpecialAnimationOtherEventGDNodes_GetInstance()
        objectEventNodes = GD0SpecialAnimationObjectEventGDNodes_GetInstance()
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            GD0Game0CreateInstance_GetInstance().Init(imageResources, resources)
            GD0Game1CreateInstance_GetInstance().Init(imageResources, resources)
            GD0Game2CreateInstance_GetInstance().Init(imageResources, resources)
            GD0Game3CreateInstance_GetInstance().Init(imageResources, resources)
            GD0Game4CreateInstance_GetInstance().Init(imageResources, resources)
            GD0Game5CreateInstance_GetInstance().Init(imageResources, resources)
            GD0Game6CreateInstance_GetInstance().Init(imageResources, resources)
            GD0Game7CreateInstance_GetInstance().Init(imageResources, resources)
            GD0Game8CreateInstance_GetInstance().Init(imageResources, resources)
            return
        }(); tryControl1 == 1 {
            return this
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        }
        this.Build()
        this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.CONSTRUCTOR)
    return this
}


func (this *GD0SpecialAnimationBuilder) Build() {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.PROCESS, e)
                }
            }()
            this.LogUtil.PutF(this.CommonStrings.START, this, this.CommonStrings.PROCESS)
            var scale float32 = GD0LayoutUtil_GetInstance().Scale; _ = scale
            var scaleLayout int = 1; _ = scaleLayout
            var scaleTouchButtons float32 = 1.0; _ = scaleTouchButtons
            var tempGameLayerUtil *TempGameLayerUtil = TempGameLayerUtil_GetInstance(); _ = tempGameLayerUtil
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>].Process()
            var nodeList19171 IBasicArrayList = NewBasicArrayListD(); _ = nodeList19171
            var nodeList20149 IBasicArrayList = NewBasicArrayListD(); _ = nodeList20149
            var nodeList20263 IBasicArrayList = NewBasicArrayListD(); _ = nodeList20263
            var nodeList20359 IBasicArrayList = NewBasicArrayListD(); _ = nodeList20359
            var nodeList20608 IBasicArrayList = NewBasicArrayListD(); _ = nodeList20608
            var nodeList20882 IBasicArrayList = NewBasicArrayListD(); _ = nodeList20882
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19911].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19973].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20035].Process()
            if this.Globals.AnyKeyProcessorArray[0] == nil {
                this.Globals.AnyKeyProcessorArray[0] = GameInputProcessor_GetInstance()
            }
            GameInputProcessorUtil_Init(this.Globals.InputProcessorArray)
            GameInputProcessorUtil_Init(this.Globals.UnmappedInputProcessorArray)
            this.LogUtil.PutF("DepartScene - completed newCanvas is now false", this, this.CommonStrings.PROCESS)
            this.GameGlobalsFactory.NewCanvas = false
            this.Globals.EventListenerInterfaceLastPoint.GDMotionGestureEventListener_().Initialized = true
            return
        }(); tryControl1 == 1 {
            return
        }
        this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.PROCESS)
}

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationBuilder_Anonymous1 struct {
    GDNode
    Outer *GD0SpecialAnimationBuilder
    jfield_touchMotionGestureFactory *TouchMotionGestureFactory
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
}

func NewGD0SpecialAnimationBuilder_Anonymous1(outer *GD0SpecialAnimationBuilder, base *GDNode) *GD0SpecialAnimationBuilder_Anonymous1 {
javaObject := new(GD0SpecialAnimationBuilder_Anonymous1)
 return JavaInit_NewGD0SpecialAnimationBuilder_Anonymous1(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationBuilder_Anonymous1(this *GD0SpecialAnimationBuilder_Anonymous1, javaSelf any, outer *GD0SpecialAnimationBuilder, base *GDNode) *GD0SpecialAnimationBuilder_Anonymous1 {
    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_touchMotionGestureFactory = TouchMotionGestureFactory_GetInstance()
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    return this
}

        // throws Exception
        func (jself *GD0SpecialAnimationBuilder_Anonymous1) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this := jself.Outer
            _ = this
            jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
            _ = jfield_touchMotionGestureFactory
            jfield_gdUtil := jself.jfield_gdUtil
            _ = jfield_gdUtil
            jfield_gameGlobals := jself.jfield_gameGlobals
            _ = jfield_gameGlobals
                return true
        }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationBuilder_Anonymous2 struct {
    GDNode
    Outer *GD0SpecialAnimationBuilder
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
}

func NewGD0SpecialAnimationBuilder_Anonymous2(outer *GD0SpecialAnimationBuilder, base *GDNode) *GD0SpecialAnimationBuilder_Anonymous2 {
javaObject := new(GD0SpecialAnimationBuilder_Anonymous2)
 return JavaInit_NewGD0SpecialAnimationBuilder_Anonymous2(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationBuilder_Anonymous2(this *GD0SpecialAnimationBuilder_Anonymous2, javaSelf any, outer *GD0SpecialAnimationBuilder, base *GDNode) *GD0SpecialAnimationBuilder_Anonymous2 {
    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    return this
}

        // throws Exception
        func (jself *GD0SpecialAnimationBuilder_Anonymous2) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this := jself.Outer
            _ = this
            jfield_gdUtil := jself.jfield_gdUtil
            _ = jfield_gdUtil
            jfield_gameGlobals := jself.jfield_gameGlobals
            _ = jfield_gameGlobals
                return jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19564].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
        }

        // throws Exception
        func (jself *GD0SpecialAnimationBuilder_Anonymous2) ProcessReleased_1() bool {
            this := jself.Outer
            _ = this
            jfield_gdUtil := jself.jfield_gdUtil
            _ = jfield_gdUtil
            jfield_gameGlobals := jself.jfield_gameGlobals
            _ = jfield_gameGlobals
                return jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19564].ProcessReleased()
        }

// Java overloads of GD0SpecialAnimationBuilder.processReleased
func (this *GD0SpecialAnimationBuilder_Anonymous2) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

type GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener struct {
    Outer *GD0SpecialAnimationBuilder
    GDMotionGestureEventListener
    GameGlobalsFactory *GameGlobalsFactory
    Globals *GD0SpecialAnimationGlobals
}


func (this *GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener) initFields() {
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
}

func NewGD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener(outer *GD0SpecialAnimationBuilder) *GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener {
javaObject := new(GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener)
 return JavaInit_NewGD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener(javaObject, javaObject, outer) }
func JavaInit_NewGD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener(this *GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener, javaSelf any, outer *GD0SpecialAnimationBuilder) *GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener {
    
    this.Outer = outer
    JavaInit_NewGDMotionGestureEventListener(&amp;this.GDMotionGestureEventListener, javaSelf)
    this.initFields()
    return this
}
    

    func (this *GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener) OnMotionGestureEvent(motionGestureEvent *MotionGestureEvent) {
            if tryControl1 := func() (tryControl1 int) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                var logUtil *LogUtil = LogUtil_GetInstance(); _ = logUtil
                var commonStrings *CommonStrings = CommonStrings_GetInstance(); _ = commonStrings
                logUtil.Put(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e)
                    }
                }()
                if !this.Initialized {
                    tryControl1 = 1; return
                }
                this.GameGlobalsFactory.Point = motionGestureEvent.GetCurrentPoint()
                this.Globals.MotionEventListOfList[this.Globals.InUseMotionEventListIndex].Add(motionGestureEvent)
                return
            }(); tryControl1 == 1 {
                return
            }
    }
    

    func (this *GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener) OnScrolledMotionGestureEvent(motionGestureEvent *MotionGestureEvent) {
            this.Globals.ScrollingMotionEventListOfList[this.Globals.InUseScrollingMotionEventListIndex].Add(motionGestureEvent)
    }

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>/*
 *objectsGroupsAsString=,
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

//LayoutBuilder name=Title
type GD1SpecialAnimationBuilder struct {
    SpecialAnimation
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    PointFactory *PointFactory
    BasicColorUtil *BasicColorUtil
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    GameGlobalsFactory *GameGlobalsFactory
    ObjectStrings *GDObjectStrings
    GdNodeStatsFactory IBaseGDNodeStats
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD1SpecialAnimationGlobals
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    GdObjectsFactory *GD1GDObjectsFactory
}


func (this *GD1SpecialAnimationBuilder) initFields() {
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.PointFactory = PointFactory_GetInstance()
    this.BasicColorUtil = BasicColorUtil_GetInstance()
    this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
    this.ObjectStrings = GDObjectStrings_GetInstance()
    this.GdNodeStatsFactory = GDNodeStatsFactory_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.Globals = GD1SpecialAnimationGlobals_GetInstance()
    this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
    this.GdObjectsFactory = GD1GDObjectsFactory_GetInstance()
}


func (this *GD1SpecialAnimationBuilder) CreateSpecialAnimationImageResources() *GD1SpecialAnimationImageResources {
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 *GD1SpecialAnimationImageResources) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION_LABEL + "GD1SpecialAnimationImageResources", this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            tryControl1, tryResult1 = 1, GD1SpecialAnimationImageResources_GetInstanceOrCreate(); return
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        return nil
}


func (this *GD1SpecialAnimationBuilder) CreateSpecialAnimationTouchImageResources() *GD1SpecialAnimationTouchImageResources {
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 *GD1SpecialAnimationTouchImageResources) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION_LABEL + "GD1SpecialAnimationTouchImageResources", this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            tryControl1, tryResult1 = 1, GD1SpecialAnimationTouchImageResources_GetInstanceOrCreate(); return
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        return nil
}


func (this *GD1SpecialAnimationBuilder) CreateSpecialAnimationGDResources() *GD1SpecialAnimationGDResources {
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 *GD1SpecialAnimationGDResources) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            tryControl1, tryResult1 = 1, GD1SpecialAnimationGDResources_GetInstanceOrCreate(); return
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        return nil
}


func (this *GD1SpecialAnimationBuilder) CreateGlobalSpecialAnimationImageResources() *GDGlobalSpecialAnimationImageResources {
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 *GDGlobalSpecialAnimationImageResources) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION_LABEL + "GDGlobalSpecialAnimationImageResources", this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            tryControl1, tryResult1 = 1, GDGlobalSpecialAnimationImageResources_GetInstanceOrCreate(); return
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        return nil
}


func (this *GD1SpecialAnimationBuilder) CreateGlobalsSpecialAnimationGDResources() *GDGlobalsGDResources {
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 *GDGlobalsGDResources) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            tryControl1, tryResult1 = 1, GDGlobalsGDResources_GetInstanceOrCreate(); return
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        return nil
}


func NewGD1SpecialAnimationBuilder() *GD1SpecialAnimationBuilder {
javaObject := new(GD1SpecialAnimationBuilder)
 return JavaInit_NewGD1SpecialAnimationBuilder(javaObject, javaObject) }
func JavaInit_NewGD1SpecialAnimationBuilder(this *GD1SpecialAnimationBuilder, javaSelf any) *GD1SpecialAnimationBuilder {
    
        JavaInit_NewSpecialAnimation(&amp;this.SpecialAnimation, javaSelf, AnimationBehavior_GetInstance())
        this.initFields()
        var scale float32 = GD1LayoutUtil_GetInstance().Scale; _ = scale
        var scaleLayout int = 1; _ = scaleLayout
        var scaleTouchButtons float32 = GDConfig_GetInstance().GetGameScale(1.0, 1.0, 1.0); _ = scaleTouchButtons
        this.LogUtil.PutF(JavaDesktopString(NewStringMaker().Append(this.CommonStrings.START).Append(":GD1SpecialAnimationBuilder scale: ").Appendfloat(scale)), this, this.CommonStrings.CONSTRUCTOR)
        this.Globals.EventListenerInterfaceLastPoint = NewGD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener(this)
        this.Globals.LastPointGDNode = NewGD1SpecialAnimationBuilder_Anonymous1(this, NewGDNode(-21310))
        this.Globals.MouseButtonGDNode_22392 = NewGD1SpecialAnimationBuilder_Anonymous2(this, NewGDNode(-22392))
        var externalEventNodes *GD1SpecialAnimationExternalEventGDNodes; _ = externalEventNodes
        var externalLayoutNodes *GD1SpecialAnimationExternalLayoutGDNodes; _ = externalLayoutNodes
        var externalActionNodes *GD1SpecialAnimationExternalActionGDNodes; _ = externalActionNodes
        var externalConditionNodes *GD1SpecialAnimationExternalConditionGDNodes; _ = externalConditionNodes
        var externalOtherEventNodes *GD1SpecialAnimationExternalOtherEventGDNodes; _ = externalOtherEventNodes
        var externalObjectEventNodes *GD1SpecialAnimationExternalObjectEventGDNodes; _ = externalObjectEventNodes
        var actionNodes *GD1SpecialAnimationActionGDNodes; _ = actionNodes
        var conditionNodes *GD1SpecialAnimationConditionGDNodes; _ = conditionNodes
        var otherEventNodes *GD1SpecialAnimationOtherEventGDNodes; _ = otherEventNodes
        var objectEventNodes *GD1SpecialAnimationObjectEventGDNodes; _ = objectEventNodes
        var nodeArray []IGDNode = this.GameGlobals.NodeArray; _ = nodeArray
        var size int = len(nodeArray); _ = size
        var globalImageResources *GDGlobalSpecialAnimationImageResources = this.CreateGlobalSpecialAnimationImageResources(); _ = globalImageResources
        var imageResources *GD1SpecialAnimationImageResources = this.CreateSpecialAnimationImageResources(); _ = imageResources
        var touchImageResources *GD1SpecialAnimationTouchImageResources = this.CreateSpecialAnimationTouchImageResources(); _ = touchImageResources
        var globalResources *GDGlobalsGDResources = this.CreateGlobalsSpecialAnimationGDResources(); _ = globalResources
        var resources *GD1SpecialAnimationGDResources = this.CreateSpecialAnimationGDResources(); _ = resources
        externalEventNodes = GD1SpecialAnimationExternalEventGDNodes_GetInstance()
        externalLayoutNodes = GD1SpecialAnimationExternalLayoutGDNodes_GetInstance()
        externalActionNodes = GD1SpecialAnimationExternalActionGDNodes_GetInstance()
        externalConditionNodes = GD1SpecialAnimationExternalConditionGDNodes_GetInstance()
        externalOtherEventNodes = GD1SpecialAnimationExternalOtherEventGDNodes_GetInstance()
        externalObjectEventNodes = GD1SpecialAnimationExternalObjectEventGDNodes_GetInstance()
        actionNodes = GD1SpecialAnimationActionGDNodes_GetInstance()
        conditionNodes = GD1SpecialAnimationConditionGDNodes_GetInstance()
        otherEventNodes = GD1SpecialAnimationOtherEventGDNodes_GetInstance()
        objectEventNodes = GD1SpecialAnimationObjectEventGDNodes_GetInstance()
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            GD1Game0CreateInstance_GetInstance().Init(imageResources, resources)
            GD1Game1CreateInstance_GetInstance().Init(imageResources, resources)
            GD1Game2CreateInstance_GetInstance().Init(imageResources, resources)
            GD1Game3CreateInstance_GetInstance().Init(imageResources, resources)
            GD1Game4CreateInstance_GetInstance().Init(imageResources, resources)
            return
        }(); tryControl1 == 1 {
            return this
        }
        this.Build()
        this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.CONSTRUCTOR)
    return this
}


func (this *GD1SpecialAnimationBuilder) Build() {
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.PROCESS, e)
                }
            }()
            this.LogUtil.PutF(this.CommonStrings.START, this, this.CommonStrings.PROCESS)
            var scale float32 = GD1LayoutUtil_GetInstance().Scale; _ = scale
            var scaleLayout int = 1; _ = scaleLayout
            var scaleTouchButtons float32 = GDConfig_GetInstance().GetGameScale(1.0, 1.0, 1.0); _ = scaleTouchButtons
            var tempGameLayerUtil *TempGameLayerUtil = TempGameLayerUtil_GetInstance(); _ = tempGameLayerUtil
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_22250].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_22429].Process()
            if this.Globals.AnyKeyProcessorArray[0] == nil {
                this.Globals.AnyKeyProcessorArray[0] = GameInputProcessor_GetInstance()
            }
            GameInputProcessorUtil_Init(this.Globals.InputProcessorArray)
            GameInputProcessorUtil_Init(this.Globals.UnmappedInputProcessorArray)
            this.LogUtil.PutF("DepartScene - completed newCanvas is now false", this, this.CommonStrings.PROCESS)
            this.GameGlobalsFactory.NewCanvas = false
            this.Globals.EventListenerInterfaceLastPoint.GDMotionGestureEventListener_().Initialized = true
            return
        }(); tryControl1 == 1 {
            return
        }
        this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.PROCESS)
}

// Java anonymous class body: new GDNode() { ... }
type GD1SpecialAnimationBuilder_Anonymous1 struct {
    GDNode
    Outer *GD1SpecialAnimationBuilder
    jfield_touchMotionGestureFactory *TouchMotionGestureFactory
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
}

func NewGD1SpecialAnimationBuilder_Anonymous1(outer *GD1SpecialAnimationBuilder, base *GDNode) *GD1SpecialAnimationBuilder_Anonymous1 {
javaObject := new(GD1SpecialAnimationBuilder_Anonymous1)
 return JavaInit_NewGD1SpecialAnimationBuilder_Anonymous1(javaObject, javaObject, outer, base) }
func JavaInit_NewGD1SpecialAnimationBuilder_Anonymous1(this *GD1SpecialAnimationBuilder_Anonymous1, javaSelf any, outer *GD1SpecialAnimationBuilder, base *GDNode) *GD1SpecialAnimationBuilder_Anonymous1 {
    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_touchMotionGestureFactory = TouchMotionGestureFactory_GetInstance()
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    return this
}

        // throws Exception
        func (jself *GD1SpecialAnimationBuilder_Anonymous1) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this := jself.Outer
            _ = this
            jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
            _ = jfield_touchMotionGestureFactory
            jfield_gdUtil := jself.jfield_gdUtil
            _ = jfield_gdUtil
            jfield_gameGlobals := jself.jfield_gameGlobals
            _ = jfield_gameGlobals
                return true
        }

// Java anonymous class body: new GDNode() { ... }
type GD1SpecialAnimationBuilder_Anonymous2 struct {
    GDNode
    Outer *GD1SpecialAnimationBuilder
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
}

func NewGD1SpecialAnimationBuilder_Anonymous2(outer *GD1SpecialAnimationBuilder, base *GDNode) *GD1SpecialAnimationBuilder_Anonymous2 {
javaObject := new(GD1SpecialAnimationBuilder_Anonymous2)
 return JavaInit_NewGD1SpecialAnimationBuilder_Anonymous2(javaObject, javaObject, outer, base) }
func JavaInit_NewGD1SpecialAnimationBuilder_Anonymous2(this *GD1SpecialAnimationBuilder_Anonymous2, javaSelf any, outer *GD1SpecialAnimationBuilder, base *GDNode) *GD1SpecialAnimationBuilder_Anonymous2 {
    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    return this
}

        // throws Exception
        func (jself *GD1SpecialAnimationBuilder_Anonymous2) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this := jself.Outer
            _ = this
            jfield_gdUtil := jself.jfield_gdUtil
            _ = jfield_gdUtil
            jfield_gameGlobals := jself.jfield_gameGlobals
            _ = jfield_gameGlobals
                return jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_22392].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
        }

        // throws Exception
        func (jself *GD1SpecialAnimationBuilder_Anonymous2) ProcessReleased_1() bool {
            this := jself.Outer
            _ = this
            jfield_gdUtil := jself.jfield_gdUtil
            _ = jfield_gdUtil
            jfield_gameGlobals := jself.jfield_gameGlobals
            _ = jfield_gameGlobals
                return jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_22392].ProcessReleased()
        }

// Java overloads of GD1SpecialAnimationBuilder.processReleased
func (this *GD1SpecialAnimationBuilder_Anonymous2) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

type GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener struct {
    Outer *GD1SpecialAnimationBuilder
    GDMotionGestureEventListener
    GameGlobalsFactory *GameGlobalsFactory
    Globals *GD1SpecialAnimationGlobals
}


func (this *GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener) initFields() {
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.Globals = GD1SpecialAnimationGlobals_GetInstance()
}

func NewGD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener(outer *GD1SpecialAnimationBuilder) *GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener {
javaObject := new(GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener)
 return JavaInit_NewGD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener(javaObject, javaObject, outer) }
func JavaInit_NewGD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener(this *GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener, javaSelf any, outer *GD1SpecialAnimationBuilder) *GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener {
    
    this.Outer = outer
    JavaInit_NewGDMotionGestureEventListener(&amp;this.GDMotionGestureEventListener, javaSelf)
    this.initFields()
    return this
}
    

    func (this *GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener) OnMotionGestureEvent(motionGestureEvent *MotionGestureEvent) {
            if tryControl1 := func() (tryControl1 int) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                var logUtil *LogUtil = LogUtil_GetInstance(); _ = logUtil
                var commonStrings *CommonStrings = CommonStrings_GetInstance(); _ = commonStrings
                logUtil.Put(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e)
                    }
                }()
                if !this.Initialized {
                    tryControl1 = 1; return
                }
                this.GameGlobalsFactory.Point = motionGestureEvent.GetCurrentPoint()
                this.Globals.MotionEventListOfList[this.Globals.InUseMotionEventListIndex].Add(motionGestureEvent)
                return
            }(); tryControl1 == 1 {
                return
            }
    }
    

    func (this *GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener) OnScrolledMotionGestureEvent(motionGestureEvent *MotionGestureEvent) {
            this.Globals.ScrollingMotionEventListOfList[this.Globals.InUseScrollingMotionEventListIndex].Add(motionGestureEvent)
    }

</xsl:text>
</xsl:template>
</xsl:stylesheet>
