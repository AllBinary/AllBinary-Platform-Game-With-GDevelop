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
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalConditionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

//LayoutExternalCondition name=Phase1
type GD0SpecialAnimationExternalConditionGDNodes struct {
    SpecialAnimation
    StringUtil *StringUtil
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    RectangleCollisionUtil *RectangleCollisionUtil
    BasicColorUtil *BasicColorUtil
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    TouchScreenFactory *TouchScreenFactory
    TouchMotionGestureFactory *TouchMotionGestureFactory
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    GroupLayerManagerListener *GroupLayerManagerListener
    GameGlobalsFactory *GameGlobalsFactory
    GdNodes *GDNodes
    GdNodeStatsFactory IBaseGDNodeStats
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
}

var GD0SpecialAnimationExternalConditionGDNodes_Instance any 

func (this *GD0SpecialAnimationExternalConditionGDNodes) initFields() {
    this.StringUtil = StringUtil_GetInstance()
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.RectangleCollisionUtil = RectangleCollisionUtil_GetInstance()
    this.BasicColorUtil = BasicColorUtil_GetInstance()
    this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
    this.TouchScreenFactory = TouchScreenFactory_GetInstance()
    this.TouchMotionGestureFactory = TouchMotionGestureFactory_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.GroupLayerManagerListener = GroupLayerManagerListener_GetInstance()
    this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
    this.GdNodes = GDNodeUtil_GetInstance().GetOrCreateInstance(0)
    this.GdNodeStatsFactory = GDNodeStatsFactory_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.Globals = GD0SpecialAnimationGlobals_GetInstance()
    this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
    this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
}


func GD0SpecialAnimationExternalConditionGDNodes_GetInstance() *GD0SpecialAnimationExternalConditionGDNodes {
GD0SpecialAnimationExternalConditionGDNodes_EnsureInitialized()

        if (*GD0SpecialAnimationExternalConditionGDNodes_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0SpecialAnimationExternalConditionGDNodes_Instance_Access()) = NewGD0SpecialAnimationExternalConditionGDNodes()
        }
        return func() *GD0SpecialAnimationExternalConditionGDNodes { value := any((*GD0SpecialAnimationExternalConditionGDNodes_Instance_Access())); if value == nil { var zero *GD0SpecialAnimationExternalConditionGDNodes; return zero }; return value.(*GD0SpecialAnimationExternalConditionGDNodes) }()
}


func NewGD0SpecialAnimationExternalConditionGDNodes() *GD0SpecialAnimationExternalConditionGDNodes {
javaObject := new(GD0SpecialAnimationExternalConditionGDNodes)
 return JavaInit_NewGD0SpecialAnimationExternalConditionGDNodes(javaObject, javaObject) }
func JavaInit_NewGD0SpecialAnimationExternalConditionGDNodes(this *GD0SpecialAnimationExternalConditionGDNodes, javaSelf any) *GD0SpecialAnimationExternalConditionGDNodes {
GD0SpecialAnimationExternalConditionGDNodes_EnsureInitialized()

    
        JavaInit_NewSpecialAnimation(&amp;this.SpecialAnimation, javaSelf, AnimationBehavior_GetInstance())
        this.initFields()
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            this.LogUtil.PutF(this.CommonStrings.START, this, this.CommonStrings.CONSTRUCTOR)
            var scale float32 = GD0LayoutUtil_GetInstance().Scale; _ = scale
            var scaleLayout int = 1; _ = scaleLayout
            var scaleTouchButtons float32 = 1.0; _ = scaleTouchButtons
            this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.CONSTRUCTOR)
            return
        }(); tryControl1 == 1 {
            return this
        }
    return this
}


var GD0SpecialAnimationExternalConditionGDNodes_classInit JavaClassInit
func GD0SpecialAnimationExternalConditionGDNodes_EnsureInitialized() {
GD0SpecialAnimationExternalConditionGDNodes_classInit.Ensure(func() {
GD0SpecialAnimationExternalConditionGDNodes_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0SpecialAnimationExternalConditionGDNodes_Instance_Access() *any { GD0SpecialAnimationExternalConditionGDNodes_EnsureInitialized(); return &amp;GD0SpecialAnimationExternalConditionGDNodes_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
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

//LayoutExternalCondition name=Title
type GD1SpecialAnimationExternalConditionGDNodes struct {
    SpecialAnimation
    StringUtil *StringUtil
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    RectangleCollisionUtil *RectangleCollisionUtil
    BasicColorUtil *BasicColorUtil
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    TouchScreenFactory *TouchScreenFactory
    TouchMotionGestureFactory *TouchMotionGestureFactory
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    GroupLayerManagerListener *GroupLayerManagerListener
    GameGlobalsFactory *GameGlobalsFactory
    GdNodes *GDNodes
    GdNodeStatsFactory IBaseGDNodeStats
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD1SpecialAnimationGlobals
    GdObjectsFactory *GD1GDObjectsFactory
    ImageResources *GD1SpecialAnimationImageResources
}

var GD1SpecialAnimationExternalConditionGDNodes_Instance any 

func (this *GD1SpecialAnimationExternalConditionGDNodes) initFields() {
    this.StringUtil = StringUtil_GetInstance()
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.RectangleCollisionUtil = RectangleCollisionUtil_GetInstance()
    this.BasicColorUtil = BasicColorUtil_GetInstance()
    this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
    this.TouchScreenFactory = TouchScreenFactory_GetInstance()
    this.TouchMotionGestureFactory = TouchMotionGestureFactory_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.GroupLayerManagerListener = GroupLayerManagerListener_GetInstance()
    this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
    this.GdNodes = GDNodeUtil_GetInstance().GetOrCreateInstance(1)
    this.GdNodeStatsFactory = GDNodeStatsFactory_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.Globals = GD1SpecialAnimationGlobals_GetInstance()
    this.GdObjectsFactory = GD1GDObjectsFactory_GetInstance()
    this.ImageResources = GD1SpecialAnimationImageResources_GetInstance()
}


func GD1SpecialAnimationExternalConditionGDNodes_GetInstance() *GD1SpecialAnimationExternalConditionGDNodes {
GD1SpecialAnimationExternalConditionGDNodes_EnsureInitialized()

        if (*GD1SpecialAnimationExternalConditionGDNodes_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD1SpecialAnimationExternalConditionGDNodes_Instance_Access()) = NewGD1SpecialAnimationExternalConditionGDNodes()
        }
        return func() *GD1SpecialAnimationExternalConditionGDNodes { value := any((*GD1SpecialAnimationExternalConditionGDNodes_Instance_Access())); if value == nil { var zero *GD1SpecialAnimationExternalConditionGDNodes; return zero }; return value.(*GD1SpecialAnimationExternalConditionGDNodes) }()
}


func NewGD1SpecialAnimationExternalConditionGDNodes() *GD1SpecialAnimationExternalConditionGDNodes {
javaObject := new(GD1SpecialAnimationExternalConditionGDNodes)
 return JavaInit_NewGD1SpecialAnimationExternalConditionGDNodes(javaObject, javaObject) }
func JavaInit_NewGD1SpecialAnimationExternalConditionGDNodes(this *GD1SpecialAnimationExternalConditionGDNodes, javaSelf any) *GD1SpecialAnimationExternalConditionGDNodes {
GD1SpecialAnimationExternalConditionGDNodes_EnsureInitialized()

    
        JavaInit_NewSpecialAnimation(&amp;this.SpecialAnimation, javaSelf, AnimationBehavior_GetInstance())
        this.initFields()
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    e := Java_ToError(recovered)
                    _ = e
            this.LogUtil.Put(this.CommonStrings.EXCEPTION, this, this.CommonStrings.CONSTRUCTOR, e)
                }
            }()
            this.LogUtil.PutF(this.CommonStrings.START, this, this.CommonStrings.CONSTRUCTOR)
            var scale float32 = GD1LayoutUtil_GetInstance().Scale; _ = scale
            var scaleLayout int = 1; _ = scaleLayout
            var scaleTouchButtons float32 = GDConfig_GetInstance().GetGameScale(1.0, 1.0, 1.0); _ = scaleTouchButtons
            this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.CONSTRUCTOR)
            return
        }(); tryControl1 == 1 {
            return this
        }
    return this
}


var GD1SpecialAnimationExternalConditionGDNodes_classInit JavaClassInit
func GD1SpecialAnimationExternalConditionGDNodes_EnsureInitialized() {
GD1SpecialAnimationExternalConditionGDNodes_classInit.Ensure(func() {
GD1SpecialAnimationExternalConditionGDNodes_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD1SpecialAnimationExternalConditionGDNodes_Instance_Access() *any { GD1SpecialAnimationExternalConditionGDNodes_EnsureInitialized(); return &amp;GD1SpecialAnimationExternalConditionGDNodes_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>
