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
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/><xsl:call-template name="fragment33"/><xsl:call-template name="fragment34"/><xsl:call-template name="fragment35"/><xsl:call-template name="fragment36"/><xsl:call-template name="fragment37"/><xsl:call-template name="fragment38"/><xsl:call-template name="fragment39"/><xsl:call-template name="fragment40"/><xsl:call-template name="fragment41"/><xsl:call-template name="fragment42"/><xsl:call-template name="fragment43"/><xsl:call-template name="fragment44"/><xsl:call-template name="fragment45"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment46"/><xsl:call-template name="fragment47"/><xsl:call-template name="fragment48"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutConditionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

//LayoutCondition name=Phase1
type GD0SpecialAnimationConditionGDNodes struct {
    SpecialAnimation
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    EMPTY_STRING string
    TouchScreenFactory *TouchScreenFactory
    TouchMotionGestureFactory *TouchMotionGestureFactory
    RectangleCollisionUtil *RectangleCollisionUtil
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    GroupLayerManagerListener *GroupLayerManagerListener
    GameGlobalsFactory *GameGlobalsFactory
    GdNodes *GDNodes
    ObjectStrings *GDObjectStrings
    GdNodeStatsFactory IBaseGDNodeStats
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    GdBehaviorUtil *GDBehaviorUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
}

var GD0SpecialAnimationConditionGDNodes_Instance any 

func (this *GD0SpecialAnimationConditionGDNodes) initFields() {
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.StringUtil = StringUtil_GetInstance()
    this.EMPTY_STRING = this.StringUtil.EMPTY_STRING
    this.TouchScreenFactory = TouchScreenFactory_GetInstance()
    this.TouchMotionGestureFactory = TouchMotionGestureFactory_GetInstance()
    this.RectangleCollisionUtil = RectangleCollisionUtil_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.GroupLayerManagerListener = GroupLayerManagerListener_GetInstance()
    this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
    this.GdNodes = GDNodeUtil_GetInstance().GetOrCreateInstance(0)
    this.ObjectStrings = GDObjectStrings_GetInstance()
    this.GdNodeStatsFactory = GDNodeStatsFactory_GetInstance()
    this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.Globals = GD0SpecialAnimationGlobals_GetInstance()
    this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
    this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
    this.Resources = GD0SpecialAnimationGDResources_GetInstance()
}


func GD0SpecialAnimationConditionGDNodes_GetInstance() *GD0SpecialAnimationConditionGDNodes {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

        if (*GD0SpecialAnimationConditionGDNodes_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0SpecialAnimationConditionGDNodes_Instance_Access()) = NewGD0SpecialAnimationConditionGDNodes()
        }
        return func() *GD0SpecialAnimationConditionGDNodes { value := any((*GD0SpecialAnimationConditionGDNodes_Instance_Access())); if value == nil { var zero *GD0SpecialAnimationConditionGDNodes; return zero }; return value.(*GD0SpecialAnimationConditionGDNodes) }()
}


func NewGD0SpecialAnimationConditionGDNodes() *GD0SpecialAnimationConditionGDNodes {
javaObject := new(GD0SpecialAnimationConditionGDNodes)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes(javaObject, javaObject) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes(this *GD0SpecialAnimationConditionGDNodes, javaSelf any) *GD0SpecialAnimationConditionGDNodes {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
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
            var NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous1(this, NewGDNode(</xsl:text><xsl:value-of select="$node17119"/><xsl:text>)); _ = NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17119"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>] = NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>
            var NODE_17961 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous2(this, NewGDNode(17961)); _ = NODE_17961
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_17961] != nil {
                panic(errors.New(JavaDesktopString("17961")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17961] = NODE_17961
            var NODE_17981 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous3(this, NewGDNode(17981)); _ = NODE_17981
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_17981] != nil {
                panic(errors.New(JavaDesktopString("17981")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17981] = NODE_17981
            var NODE_18246 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous4(this, NewGDNode(18246)); _ = NODE_18246
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18246] != nil {
                panic(errors.New(JavaDesktopString("18246")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18246] = NODE_18246
            var NODE_18306 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous5(this, NewGDNode(18306)); _ = NODE_18306
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18306] != nil {
                panic(errors.New(JavaDesktopString("18306")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18306] = NODE_18306
            var NODE_18380 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous6(this, NewGDNode(18380)); _ = NODE_18380
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18380] != nil {
                panic(errors.New(JavaDesktopString("18380")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18380] = NODE_18380
            var NODE_18461 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous7(this, NewGDNode(18461)); _ = NODE_18461
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18461] != nil {
                panic(errors.New(JavaDesktopString("18461")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18461] = NODE_18461
            var NODE_18463 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous8(this, NewGDNode(18463)); _ = NODE_18463
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18463] != nil {
                panic(errors.New(JavaDesktopString("18463")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18463] = NODE_18463
            var NODE_18481 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous9(this, NewGDNode(18481)); _ = NODE_18481
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18481] != nil {
                panic(errors.New(JavaDesktopString("18481")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18481] = NODE_18481
            var NODE_18615 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous10(this, NewGDNode(18615)); _ = NODE_18615
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18615] != nil {
                panic(errors.New(JavaDesktopString("18615")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18615] = NODE_18615
            var NODE_18617 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous11(this, NewGDNode(18617)); _ = NODE_18617
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18617] != nil {
                panic(errors.New(JavaDesktopString("18617")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18617] = NODE_18617
            var NODE_18635 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous12(this, NewGDNode(18635)); _ = NODE_18635
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18635] != nil {
                panic(errors.New(JavaDesktopString("18635")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18635] = NODE_18635
            var NODE_18775 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous13(this, NewGDNode(18775)); _ = NODE_18775
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18775] != nil {
                panic(errors.New(JavaDesktopString("18775")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18775] = NODE_18775
            var NODE_18777 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous14(this, NewGDNode(18777)); _ = NODE_18777
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18777] != nil {
                panic(errors.New(JavaDesktopString("18777")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18777] = NODE_18777
            var NODE_18795 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous15(this, NewGDNode(18795)); _ = NODE_18795
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18795] != nil {
                panic(errors.New(JavaDesktopString("18795")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18795] = NODE_18795
            var NODE_18975 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous16(this, NewGDNode(18975)); _ = NODE_18975
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18975] != nil {
                panic(errors.New(JavaDesktopString("18975")))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18975] = NODE_18975
            var NODE_19034 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous17(this, NewGDNode(19034)); _ = NODE_19034
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19034] != nil {
                panic(errors.New(JavaDesktopString("19034")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19034] = NODE_19034
            var NODE_19077 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous18(this, NewGDNode(19077)); _ = NODE_19077
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19077] != nil {
                panic(errors.New(JavaDesktopString("19077")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19077] = NODE_19077
            var NODE_19171 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous19(this, NewGDNode(19171)); _ = NODE_19171
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19171] != nil {
                panic(errors.New(JavaDesktopString("19171")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19171] = NODE_19171
            var NODE_19241 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous20(this, NewGDNode(19241)); _ = NODE_19241
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19241] != nil {
                panic(errors.New(JavaDesktopString("19241")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19241] = NODE_19241
            var NODE_19301 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous21(this, NewGDNode(19301)); _ = NODE_19301
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19301] != nil {
                panic(errors.New(JavaDesktopString("19301")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19301] = NODE_19301
            var NODE_19361 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous22(this, NewGDNode(19361)); _ = NODE_19361
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19361] != nil {
                panic(errors.New(JavaDesktopString("19361")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19361] = NODE_19361
            var NODE_19421 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous23(this, NewGDNode(19421)); _ = NODE_19421
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19421] != nil {
                panic(errors.New(JavaDesktopString("19421")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19421] = NODE_19421
            var NODE_19481 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous24(this, NewGDNode(19481)); _ = NODE_19481
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19481] != nil {
                panic(errors.New(JavaDesktopString("19481")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19481] = NODE_19481
            var NODE_19564 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous25(this, NewGDNode(19564)); _ = NODE_19564
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19564] != nil {
                panic(errors.New(JavaDesktopString("19564")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19564] = NODE_19564
            var NODE_19657 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous26(this, NewGDNode(19657)); _ = NODE_19657
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19657] != nil {
                panic(errors.New(JavaDesktopString("19657")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19657] = NODE_19657
            this.GdNodes.RunnableList.Add(this.GameGlobals.NodeArray[this.GameGlobals.NODE_19657])
            var NODE_19681 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous28(this, NewGDNode(19681)); _ = NODE_19681
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19681] != nil {
                panic(errors.New(JavaDesktopString("19681")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19681] = NODE_19681
            var NODE_19724 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous29(this, NewGDNode(19724)); _ = NODE_19724
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19724] != nil {
                panic(errors.New(JavaDesktopString("19724")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19724] = NODE_19724
            this.GdNodes.RunnableList.Add(this.GameGlobals.NodeArray[this.GameGlobals.NODE_19724])
            var NODE_19748 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous31(this, NewGDNode(19748)); _ = NODE_19748
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19748] != nil {
                panic(errors.New(JavaDesktopString("19748")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19748] = NODE_19748
            var NODE_19791 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous32(this, NewGDNode(19791)); _ = NODE_19791
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19791] != nil {
                panic(errors.New(JavaDesktopString("19791")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19791] = NODE_19791
            this.GdNodes.RunnableList.Add(this.GameGlobals.NodeArray[this.GameGlobals.NODE_19791])
            var NODE_19815 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous34(this, NewGDNode(19815)); _ = NODE_19815
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19815] != nil {
                panic(errors.New(JavaDesktopString("19815")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19815] = NODE_19815
            var NODE_19911 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous35(this, NewGDNode(19911)); _ = NODE_19911
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19911] != nil {
                panic(errors.New(JavaDesktopString("19911")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19911] = NODE_19911
            var NODE_19930 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous38(this, NewGDNode(19930)); _ = NODE_19930
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19930] != nil {
                panic(errors.New(JavaDesktopString("19930")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19930] = NODE_19930
            var NODE_19973 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous39(this, NewGDNode(19973)); _ = NODE_19973
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19973] != nil {
                panic(errors.New(JavaDesktopString("19973")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19973] = NODE_19973
            var NODE_19992 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous42(this, NewGDNode(19992)); _ = NODE_19992
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19992] != nil {
                panic(errors.New(JavaDesktopString("19992")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19992] = NODE_19992
            var NODE_20035 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous43(this, NewGDNode(20035)); _ = NODE_20035
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20035] != nil {
                panic(errors.New(JavaDesktopString("20035")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20035] = NODE_20035
            var NODE_20054 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous46(this, NewGDNode(20054)); _ = NODE_20054
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20054] != nil {
                panic(errors.New(JavaDesktopString("20054")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20054] = NODE_20054
            var NODE_20149 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous47(this, NewGDNode(20149)); _ = NODE_20149
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20149] != nil {
                panic(errors.New(JavaDesktopString("20149")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20149] = NODE_20149
            var NODE_20263 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous48(this, NewGDNode(20263)); _ = NODE_20263
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20263] != nil {
                panic(errors.New(JavaDesktopString("20263")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20263] = NODE_20263
            var NODE_20359 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous49(this, NewGDNode(20359)); _ = NODE_20359
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20359] != nil {
                panic(errors.New(JavaDesktopString("20359")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20359] = NODE_20359
            var NODE_20460 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous50(this, NewGDNode(20460)); _ = NODE_20460
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20460] != nil {
                panic(errors.New(JavaDesktopString("20460")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20460] = NODE_20460
            var NODE_20548 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous51(this, NewGDNode(20548)); _ = NODE_20548
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20548] != nil {
                panic(errors.New(JavaDesktopString("20548")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20548] = NODE_20548
            var NODE_20608 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous52(this, NewGDNode(20608)); _ = NODE_20608
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20608] != nil {
                panic(errors.New(JavaDesktopString("20608")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20608] = NODE_20608
            var NODE_20727 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous53(this, NewGDNode(20727)); _ = NODE_20727
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20727] != nil {
                panic(errors.New(JavaDesktopString("20727")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20727] = NODE_20727
            var NODE_20749 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous54(this, NewGDNode(20749)); _ = NODE_20749
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20749] != nil {
                panic(errors.New(JavaDesktopString("20749")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20749] = NODE_20749
            var NODE_20833 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous55(this, NewGDNode(20833)); _ = NODE_20833
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20833] != nil {
                panic(errors.New(JavaDesktopString("20833")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20833] = NODE_20833
            var NODE_20882 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous56(this, NewGDNode(20882)); _ = NODE_20882
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20882] != nil {
                panic(errors.New(JavaDesktopString("20882")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20882] = NODE_20882
            var NODE_21019 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous57(this, NewGDNode(21019)); _ = NODE_21019
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_21019] != nil {
                panic(errors.New(JavaDesktopString("21019")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21019] = NODE_21019
            var NODE_21177 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous58(this, NewGDNode(21177)); _ = NODE_21177
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_21177] != nil {
                panic(errors.New(JavaDesktopString("21177")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21177] = NODE_21177
            var NODE_21179 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous59(this, NewGDNode(21179)); _ = NODE_21179
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_21179] != nil {
                panic(errors.New(JavaDesktopString("21179")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21179] = NODE_21179
            var NODE_21198 IGDNode = NewGD0SpecialAnimationConditionGDNodes_Anonymous60(this, NewGDNode(21198)); _ = NODE_21198
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_21198] != nil {
                panic(errors.New(JavaDesktopString("21198")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21198] = NODE_21198
            this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.CONSTRUCTOR)
            return
        }(); tryControl1 == 1 {
            return this
        }
    return this
}

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous1 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gameGlobalsFactory *GameGlobalsFactory
    jfield_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous1(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous1 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous1)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous1(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous1(this *GD0SpecialAnimationConditionGDNodes_Anonymous1, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous1 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gameGlobalsFactory = GameGlobalsFactory_GetInstance()
    this.jfield_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> = "Condition nodeId=N82655 - </xsl:text><xsl:value-of select="$node17119"/><xsl:text> type=DepartScene parameters=,"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous1) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gameGlobalsFactory := jself.jfield_gameGlobalsFactory
                _ = jfield_gameGlobalsFactory
                jfield_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> := jself.jfield_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>
                _ = jfield_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>
                    jself.GDNode.ProcessStats()
                    if jfield_gameGlobalsFactory.NewCanvas {
                        jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>, jself, jself.CommonStrings.PROCESS)
                        return true
                    }
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous1) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gameGlobalsFactory := jself.jfield_gameGlobalsFactory
                _ = jfield_gameGlobalsFactory
                jfield_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> := jself.jfield_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>
                _ = jfield_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous1) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gameGlobalsFactory := jself.jfield_gameGlobalsFactory
                _ = jfield_gameGlobalsFactory
                jfield_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> := jself.jfield_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>
                _ = jfield_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        tryControl1, tryResult1 = 1, jself.Process(); return
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return true
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous1) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gameGlobalsFactory := jself.jfield_gameGlobalsFactory
                _ = jfield_gameGlobalsFactory
                jfield_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> := jself.jfield_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>
                _ = jfield_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous1) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gameGlobalsFactory := jself.jfield_gameGlobalsFactory
                _ = jfield_gameGlobalsFactory
                jfield_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text> := jself.jfield_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>
                _ = jfield_CONDITION_AS_STRING_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous2 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_17961 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous2(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous2 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous2)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous2(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous2(this *GD0SpecialAnimationConditionGDNodes_Anonymous2, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous2 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_17961 = "Condition nodeId=N83497 - 17961 type=VarScene parameters=invader1Count,&lt;,9,: "
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous2) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_17961 := jself.jfield_CONDITION_AS_STRING_17961
                _ = jfield_CONDITION_AS_STRING_17961
                    jself.GDNode.ProcessStats()
                    if jfield_globals.Invader1Count &lt; 9 {
                        jself.GDNode.ProcessStatsE()
                        return true
                    }
                    jself.GDNode.ProcessStatsE()
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous2) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_17961 := jself.jfield_CONDITION_AS_STRING_17961
                _ = jfield_CONDITION_AS_STRING_17961
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous2) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_17961 := jself.jfield_CONDITION_AS_STRING_17961
                _ = jfield_CONDITION_AS_STRING_17961
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_17961, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        if jfield_globals.Invader1Count &lt; 9 {
                            tryControl1, tryResult1 = 1, true; return
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return false
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous2) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_17961 := jself.jfield_CONDITION_AS_STRING_17961
                _ = jfield_CONDITION_AS_STRING_17961
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous2) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_17961 := jself.jfield_CONDITION_AS_STRING_17961
                _ = jfield_CONDITION_AS_STRING_17961
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous3 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_17981 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous3(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous3 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous3)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous3(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous3(this *GD0SpecialAnimationConditionGDNodes_Anonymous3, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous3 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_17981 = "Condition nodeId=N83517 - 17981 type=VarScene parameters=invader1Count,&lt;,9,: "
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous3) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_17981 := jself.jfield_CONDITION_AS_STRING_17981
                _ = jfield_CONDITION_AS_STRING_17981
                    jself.GDNode.ProcessStats()
                    if jfield_globals.Invader1Count &lt; 9 {
                        jself.GDNode.ProcessStatsE()
                        return true
                    }
                    jself.GDNode.ProcessStatsE()
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous3) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_17981 := jself.jfield_CONDITION_AS_STRING_17981
                _ = jfield_CONDITION_AS_STRING_17981
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous3) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_17981 := jself.jfield_CONDITION_AS_STRING_17981
                _ = jfield_CONDITION_AS_STRING_17981
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_17981, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        if jfield_globals.Invader1Count &lt; 9 {
                            tryControl1, tryResult1 = 1, true; return
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return false
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous3) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_17981 := jself.jfield_CONDITION_AS_STRING_17981
                _ = jfield_CONDITION_AS_STRING_17981
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous3) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_17981 := jself.jfield_CONDITION_AS_STRING_17981
                _ = jfield_CONDITION_AS_STRING_17981
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous4 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gameTickTimeDelayHelper *GameTickTimeDelayHelper
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_gdExtensionGDNodes *GDExtensionGDNodes
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_18246 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous4(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous4 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous4)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous4(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous4(this *GD0SpecialAnimationConditionGDNodes_Anonymous4, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous4 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_gdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_18246 = "Condition nodeId=N83782 - 18246 type=NumberVariable parameters=controlsTimeoutTime,=,-1,"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous4) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gameTickTimeDelayHelper := jself.jfield_gameTickTimeDelayHelper
                _ = jfield_gameTickTimeDelayHelper
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18246 := jself.jfield_CONDITION_AS_STRING_18246
                _ = jfield_CONDITION_AS_STRING_18246
                    jself.GDNode.ProcessStats()
                    var result bool = false; _ = result
                    if jfield_gameGlobals.ControlsTimeoutTime == -1 {
                        result = true
                    } else {
                    }
                    jself.GDNode.ProcessStatsE()
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous4) ProcessIndex(index int) bool {
                this := jself.Outer
                _ = this
                jfield_gameTickTimeDelayHelper := jself.jfield_gameTickTimeDelayHelper
                _ = jfield_gameTickTimeDelayHelper
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18246 := jself.jfield_CONDITION_AS_STRING_18246
                _ = jfield_CONDITION_AS_STRING_18246
                    jself.GDNode.ProcessIndexStats(index)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous4) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gameTickTimeDelayHelper := jself.jfield_gameTickTimeDelayHelper
                _ = jfield_gameTickTimeDelayHelper
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18246 := jself.jfield_CONDITION_AS_STRING_18246
                _ = jfield_CONDITION_AS_STRING_18246
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous4) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gameTickTimeDelayHelper := jself.jfield_gameTickTimeDelayHelper
                _ = jfield_gameTickTimeDelayHelper
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18246 := jself.jfield_CONDITION_AS_STRING_18246
                _ = jfield_CONDITION_AS_STRING_18246
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_18246, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        tryControl1, tryResult1 = 1, jself.Process(); return
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return true
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous4) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gameTickTimeDelayHelper := jself.jfield_gameTickTimeDelayHelper
                _ = jfield_gameTickTimeDelayHelper
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18246 := jself.jfield_CONDITION_AS_STRING_18246
                _ = jfield_CONDITION_AS_STRING_18246
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous4) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gameTickTimeDelayHelper := jself.jfield_gameTickTimeDelayHelper
                _ = jfield_gameTickTimeDelayHelper
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18246 := jself.jfield_CONDITION_AS_STRING_18246
                _ = jfield_CONDITION_AS_STRING_18246
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous5 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gameTickTimeDelayHelper *GameTickTimeDelayHelper
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_gdExtensionGDNodes *GDExtensionGDNodes
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_18306 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous5(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous5 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous5)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous5(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous5(this *GD0SpecialAnimationConditionGDNodes_Anonymous5, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous5 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_gdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_18306 = "Condition nodeId=N83842 - 18306 type=NumberVariable parameters=controlsTimeoutTime,&lt;,gameTickTimeDelayHelper.startTime - 3000,"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous5) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gameTickTimeDelayHelper := jself.jfield_gameTickTimeDelayHelper
                _ = jfield_gameTickTimeDelayHelper
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18306 := jself.jfield_CONDITION_AS_STRING_18306
                _ = jfield_CONDITION_AS_STRING_18306
                    jself.GDNode.ProcessStats()
                    var result bool = false; _ = result
                    if jfield_gameGlobals.ControlsTimeoutTime &lt; jfield_gameTickTimeDelayHelper.StartTime - 3000 {
                        result = true
                    } else {
                    }
                    jself.GDNode.ProcessStatsE()
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous5) ProcessIndex(index int) bool {
                this := jself.Outer
                _ = this
                jfield_gameTickTimeDelayHelper := jself.jfield_gameTickTimeDelayHelper
                _ = jfield_gameTickTimeDelayHelper
                jfield_gdUtil := jself.jfield_gdUtil
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18306 := jself.jfield_CONDITION_AS_STRING_18306
                _ = jfield_CONDITION_AS_STRING_18306
                    jself.GDNode.ProcessIndexStats(index)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous5) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gameTickTimeDelayHelper := jself.jfield_gameTickTimeDelayHelper
                _ = jfield_gameTickTimeDelayHelper
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18306 := jself.jfield_CONDITION_AS_STRING_18306
                _ = jfield_CONDITION_AS_STRING_18306
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous5) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gameTickTimeDelayHelper := jself.jfield_gameTickTimeDelayHelper
                _ = jfield_gameTickTimeDelayHelper
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18306 := jself.jfield_CONDITION_AS_STRING_18306
                _ = jfield_CONDITION_AS_STRING_18306
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_18306, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        tryControl1, tryResult1 = 1, jself.Process(); return
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return true
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous5) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gameTickTimeDelayHelper := jself.jfield_gameTickTimeDelayHelper
                _ = jfield_gameTickTimeDelayHelper
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18306 := jself.jfield_CONDITION_AS_STRING_18306
                _ = jfield_CONDITION_AS_STRING_18306
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous5) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gameTickTimeDelayHelper := jself.jfield_gameTickTimeDelayHelper
                _ = jfield_gameTickTimeDelayHelper
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18306 := jself.jfield_CONDITION_AS_STRING_18306
                _ = jfield_CONDITION_AS_STRING_18306
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous6 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gameTickTimeDelayHelper *GameTickTimeDelayHelper
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_resources *GD0SpecialAnimationGDResources
    jfield_EVENT_AS_STRING_18375 string
    jfield_CONDITION_AS_STRING_18380 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous6(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous6 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous6)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous6(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous6(this *GD0SpecialAnimationConditionGDNodes_Anonymous6, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous6 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_resources = GD0SpecialAnimationGDResources_GetInstance()
    this.jfield_EVENT_AS_STRING_18375 = "Event - nodeId=N83911 - 18375 position=7 type=BuiltinCommonInstructions::Standard disable="
    this.jfield_CONDITION_AS_STRING_18380 = "Condition nodeId=N83916 - 18380 type=Timer parameters=,this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),InvaderTimer,"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous6) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gameTickTimeDelayHelper := jself.jfield_gameTickTimeDelayHelper
                _ = jfield_gameTickTimeDelayHelper
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_resources := jself.jfield_resources
                _ = jfield_resources
                jfield_EVENT_AS_STRING_18375 := jself.jfield_EVENT_AS_STRING_18375
                _ = jfield_EVENT_AS_STRING_18375
                jfield_CONDITION_AS_STRING_18380 := jself.jfield_CONDITION_AS_STRING_18380
                _ = jfield_CONDITION_AS_STRING_18380
                    jself.GDNode.ProcessStats()
                    jfield_globals.InvaderTimerTimeDelayHelper.TimeDelayHelper_().Delay = (1000 * jfield_gdUtil.Variable(jfield_globals.DelayNominator).(int) / jfield_gdUtil.GlobalVariable(jfield_gameGlobals.DefaultDenominator).(int))
                    if jfield_globals.InvaderTimerTimeDelayHelper.IsTime(jfield_gameTickTimeDelayHelper.StartTime) {
                        return true
                    } else {
                        return false
                    }
                panic("unreachable")
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous6) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gameTickTimeDelayHelper := jself.jfield_gameTickTimeDelayHelper
                _ = jfield_gameTickTimeDelayHelper
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_resources := jself.jfield_resources
                _ = jfield_resources
                jfield_EVENT_AS_STRING_18375 := jself.jfield_EVENT_AS_STRING_18375
                _ = jfield_EVENT_AS_STRING_18375
                jfield_CONDITION_AS_STRING_18380 := jself.jfield_CONDITION_AS_STRING_18380
                _ = jfield_CONDITION_AS_STRING_18380
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous6) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gameTickTimeDelayHelper := jself.jfield_gameTickTimeDelayHelper
                _ = jfield_gameTickTimeDelayHelper
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_resources := jself.jfield_resources
                _ = jfield_resources
                jfield_EVENT_AS_STRING_18375 := jself.jfield_EVENT_AS_STRING_18375
                _ = jfield_EVENT_AS_STRING_18375
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>                jfield_CONDITION_AS_STRING_18380 := jself.jfield_CONDITION_AS_STRING_18380
                _ = jfield_CONDITION_AS_STRING_18380
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_18380, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        tryControl1, tryResult1 = 1, jself.Process(); return
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return true
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous6) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gameTickTimeDelayHelper := jself.jfield_gameTickTimeDelayHelper
                _ = jfield_gameTickTimeDelayHelper
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_resources := jself.jfield_resources
                _ = jfield_resources
                jfield_EVENT_AS_STRING_18375 := jself.jfield_EVENT_AS_STRING_18375
                _ = jfield_EVENT_AS_STRING_18375
                jfield_CONDITION_AS_STRING_18380 := jself.jfield_CONDITION_AS_STRING_18380
                _ = jfield_CONDITION_AS_STRING_18380
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous6) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gameTickTimeDelayHelper := jself.jfield_gameTickTimeDelayHelper
                _ = jfield_gameTickTimeDelayHelper
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_resources := jself.jfield_resources
                _ = jfield_resources
                jfield_EVENT_AS_STRING_18375 := jself.jfield_EVENT_AS_STRING_18375
                _ = jfield_EVENT_AS_STRING_18375
                jfield_CONDITION_AS_STRING_18380 := jself.jfield_CONDITION_AS_STRING_18380
                _ = jfield_CONDITION_AS_STRING_18380
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous7 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_18461 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous7(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous7 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous7)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous7(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous7(this *GD0SpecialAnimationConditionGDNodes_Anonymous7, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous7 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_18461 = "Condition nodeId=N83997 - 18461 type=BuiltinCommonInstructions::And parameters="
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous7) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18461 := jself.jfield_CONDITION_AS_STRING_18461
                _ = jfield_CONDITION_AS_STRING_18461
                    jself.GDNode.ProcessStats()
                    var result bool = true; _ = result
                    if !jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18463].Process() {
                        result = false
                    }
                    if !jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18481].Process() {
                        result = false
                    }
                    if result {
                        jself.ProcessSub()
                    }
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous7) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18461 := jself.jfield_CONDITION_AS_STRING_18461
                _ = jfield_CONDITION_AS_STRING_18461
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    var result bool = true; _ = result
                    if !jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18463].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                        result = false
                    }
                    if !jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18481].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                        result = false
                    }
                    if result {
                        jself.ProcessMotionSub(motionGestureEvent, lastMotionGestureInput)
                    }
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous7) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18461 := jself.jfield_CONDITION_AS_STRING_18461
                _ = jfield_CONDITION_AS_STRING_18461
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    var result bool = true; _ = result
                    if !jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18463].ProcessGD(gameLayerArray) {
                        result = false
                    }
                    if !jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18481].ProcessGD(gameLayerArray) {
                        result = false
                    }
                    if result {
                        jself.ProcessArraySub(gameLayerArray)
                    }
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous7) ProcessSub() {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18461 := jself.jfield_CONDITION_AS_STRING_18461
                _ = jfield_CONDITION_AS_STRING_18461
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18506].ProcessCreate()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18528].Process()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18506].ProcessEnd()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous7) ProcessMotionSub(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18461 := jself.jfield_CONDITION_AS_STRING_18461
                _ = jfield_CONDITION_AS_STRING_18461
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18506].ProcessCreate()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18528].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18506].ProcessEnd()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous7) ProcessArraySub(gameLayerArray []IGDGameLayer) {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18461 := jself.jfield_CONDITION_AS_STRING_18461
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>                _ = jfield_CONDITION_AS_STRING_18461
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18506].ProcessGD(jfield_gameGlobals.TempGameLayerArray)
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18528].ProcessGD(gameLayerArray)
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18506].ProcessEnd()
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous7) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18461 := jself.jfield_CONDITION_AS_STRING_18461
                _ = jfield_CONDITION_AS_STRING_18461
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous7) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18461 := jself.jfield_CONDITION_AS_STRING_18461
                _ = jfield_CONDITION_AS_STRING_18461
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous8 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_18463 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous8(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous8 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous8)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous8(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous8(this *GD0SpecialAnimationConditionGDNodes_Anonymous8, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous8 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_18463 = "Condition nodeId=N83999 - 18463 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous8) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18463 := jself.jfield_CONDITION_AS_STRING_18463
                _ = jfield_CONDITION_AS_STRING_18463
                    jself.GDNode.ProcessStats()
                    if jfield_globals.BombCount &lt; jfield_gdUtil.Variable(jfield_globals.BOMB_MAX).(int) {
                        jself.GDNode.ProcessStatsE()
                        return true
                    }
                    jself.GDNode.ProcessStatsE()
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous8) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18463 := jself.jfield_CONDITION_AS_STRING_18463
                _ = jfield_CONDITION_AS_STRING_18463
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous8) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18463 := jself.jfield_CONDITION_AS_STRING_18463
                _ = jfield_CONDITION_AS_STRING_18463
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_18463, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        var Invader1GDGameLayer IGDGameLayer = gameLayerArray[4]; _ = Invader1GDGameLayer
                        var gdLocal_Invader1 *Invader1 = func() *Invader1 { value := any(Invader1GDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero *Invader1; return zero }; return value.(*Invader1) }(); _ = gdLocal_Invader1
                        if jfield_globals.BombCount &lt; jfield_gdUtil.Variable(jfield_globals.BOMB_MAX).(int) {
                            tryControl1, tryResult1 = 1, true; return
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return false
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous8) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18463 := jself.jfield_CONDITION_AS_STRING_18463
                _ = jfield_CONDITION_AS_STRING_18463
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous8) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18463 := jself.jfield_CONDITION_AS_STRING_18463
                _ = jfield_CONDITION_AS_STRING_18463
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous9 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_18481 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous9(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous9 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous9)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous9(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous9(this *GD0SpecialAnimationConditionGDNodes_Anonymous9, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous9 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_18481 = "Condition nodeId=N84017 - 18481 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous9) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18481 := jself.jfield_CONDITION_AS_STRING_18481
                _ = jfield_CONDITION_AS_STRING_18481
                    jself.GDNode.ProcessStats()
                    if jfield_globals.RandomValue &lt; jfield_gdUtil.Variable(jfield_globals.BombFrequency).(int) {
                        jself.GDNode.ProcessStatsE()
                        return true
                    }
                    jself.GDNode.ProcessStatsE()
                    return false
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous9) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18481 := jself.jfield_CONDITION_AS_STRING_18481
                _ = jfield_CONDITION_AS_STRING_18481
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous9) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18481 := jself.jfield_CONDITION_AS_STRING_18481
                _ = jfield_CONDITION_AS_STRING_18481
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_18481, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        var Invader1GDGameLayer IGDGameLayer = gameLayerArray[4]; _ = Invader1GDGameLayer
                        var gdLocal_Invader1 *Invader1 = func() *Invader1 { value := any(Invader1GDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero *Invader1; return zero }; return value.(*Invader1) }(); _ = gdLocal_Invader1
                        if jfield_globals.RandomValue &lt; jfield_gdUtil.Variable(jfield_globals.BombFrequency).(int) {
                            tryControl1, tryResult1 = 1, true; return
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return false
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous9) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18481 := jself.jfield_CONDITION_AS_STRING_18481
                _ = jfield_CONDITION_AS_STRING_18481
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous9) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18481 := jself.jfield_CONDITION_AS_STRING_18481
                _ = jfield_CONDITION_AS_STRING_18481
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous10 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_18615 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous10(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous10 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous10)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous10(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous10(this *GD0SpecialAnimationConditionGDNodes_Anonymous10, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous10 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_18615 = "Condition nodeId=N84151 - 18615 type=BuiltinCommonInstructions::And parameters="
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous10) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18615 := jself.jfield_CONDITION_AS_STRING_18615
                _ = jfield_CONDITION_AS_STRING_18615
                    jself.GDNode.ProcessStats()
                    var result bool = true; _ = result
                    if !jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18617].Process() {
                        result = false
                    }
                    if !jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18635].Process() {
                        result = false
                    }
                    if result {
                        jself.ProcessSub()
                    }
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous10) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18615 := jself.jfield_CONDITION_AS_STRING_18615
                _ = jfield_CONDITION_AS_STRING_18615
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    var result bool = true; _ = result
                    if !jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18617].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                        result = false
                    }
                    if !jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18635].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                        result = false
                    }
                    if result {
                        jself.ProcessMotionSub(motionGestureEvent, lastMotionGestureInput)
                    }
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous10) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18615 := jself.jfield_CONDITION_AS_STRING_18615
                _ = jfield_CONDITION_AS_STRING_18615
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    var result bool = true; _ = result
                    if !jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18617].ProcessGD(gameLayerArray) {
                        result = false
                    }
                    if !jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18635].ProcessGD(gameLayerArray) {
                        result = false
                    }
                    if result {
                        jself.ProcessArraySub(gameLayerArray)
                    }
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous10) ProcessSub() {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18615 := jself.jfield_CONDITION_AS_STRING_18615
                _ = jfield_CONDITION_AS_STRING_18615
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18660].ProcessCreate()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18682].Process()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18660].ProcessEnd()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous10) ProcessMotionSub(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18615 := jself.jfield_CONDITION_AS_STRING_18615
                _ = jfield_CONDITION_AS_STRING_18615
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18660].ProcessCreate()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18682].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18660].ProcessEnd()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous10) ProcessArraySub(gameLayerArray []IGDGameLayer) {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18615 := jself.jfield_CONDITION_AS_STRING_18615
                _ = jfield_CONDITION_AS_STRING_18615
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18660].ProcessGD(jfield_gameGlobals.TempGameLayerArray)
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18682].ProcessGD(gameLayerArray)
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18660].ProcessEnd()
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous10) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18615 := jself.jfield_CONDITION_AS_STRING_18615
                _ = jfield_CONDITION_AS_STRING_18615
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous10) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18615 := jself.jfield_CONDITION_AS_STRING_18615
                _ = jfield_CONDITION_AS_STRING_18615
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous11 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_18617 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous11(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous11 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous11)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous11(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous11(this *GD0SpecialAnimationConditionGDNodes_Anonymous11, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous11 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_18617 = "Condition nodeId=N84153 - 18617 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous11) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18617 := jself.jfield_CONDITION_AS_STRING_18617
                _ = jfield_CONDITION_AS_STRING_18617
                    jself.GDNode.ProcessStats()
                    if jfield_globals.BombCount &lt; jfield_gdUtil.Variable(jfield_globals.BOMB_MAX).(int) {
                        jself.GDNode.ProcessStatsE()
                        return true
                    }
                    jself.GDNode.ProcessStatsE()
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous11) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18617 := jself.jfield_CONDITION_AS_STRING_18617
                _ = jfield_CONDITION_AS_STRING_18617
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous11) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18617 := jself.jfield_CONDITION_AS_STRING_18617
                _ = jfield_CONDITION_AS_STRING_18617
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_18617, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        var Invader2GDGameLayer IGDGameLayer = gameLayerArray[5]; _ = Invader2GDGameLayer
                        var gdLocal_Invader2 *Invader2 = func() *Invader2 { value := any(Invader2GDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero *Invader2; return zero }; return value.(*Invader2) }(); _ = gdLocal_Invader2
                        if jfield_globals.BombCount &lt; jfield_gdUtil.Variable(jfield_globals.BOMB_MAX).(int) {
                            tryControl1, tryResult1 = 1, true; return
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return false
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous11) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18617 := jself.jfield_CONDITION_AS_STRING_18617
                _ = jfield_CONDITION_AS_STRING_18617
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous11) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18617 := jself.jfield_CONDITION_AS_STRING_18617
                _ = jfield_CONDITION_AS_STRING_18617
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous12 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_18635 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous12(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous12 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous12)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous12(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous12(this *GD0SpecialAnimationConditionGDNodes_Anonymous12, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous12 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_18635 = "Condition nodeId=N84171 - 18635 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous12) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18635 := jself.jfield_CONDITION_AS_STRING_18635
                _ = jfield_CONDITION_AS_STRING_18635
                    jself.GDNode.ProcessStats()
                    if jfield_globals.RandomValue &lt; jfield_gdUtil.Variable(jfield_globals.BombFrequency).(int) {
                        jself.GDNode.ProcessStatsE()
                        return true
                    }
                    jself.GDNode.ProcessStatsE()
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous12) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18635 := jself.jfield_CONDITION_AS_STRING_18635
                _ = jfield_CONDITION_AS_STRING_18635
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous12) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18635 := jself.jfield_CONDITION_AS_STRING_18635
                _ = jfield_CONDITION_AS_STRING_18635
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_18635, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        var Invader2GDGameLayer IGDGameLayer = gameLayerArray[5]; _ = Invader2GDGameLayer
                        var gdLocal_Invader2 *Invader2 = func() *Invader2 { value := any(Invader2GDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero *Invader2; return zero }; return value.(*Invader2) }(); _ = gdLocal_Invader2
                        if jfield_globals.RandomValue &lt; jfield_gdUtil.Variable(jfield_globals.BombFrequency).(int) {
                            tryControl1, tryResult1 = 1, true; return
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return false
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous12) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18635 := jself.jfield_CONDITION_AS_STRING_18635
                _ = jfield_CONDITION_AS_STRING_18635
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous12) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18635 := jself.jfield_CONDITION_AS_STRING_18635
                _ = jfield_CONDITION_AS_STRING_18635
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous13 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_18775 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous13(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous13 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous13)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous13(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous13(this *GD0SpecialAnimationConditionGDNodes_Anonymous13, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous13 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_18775 = "Condition nodeId=N84311 - 18775 type=BuiltinCommonInstructions::And parameters="
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous13) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18775 := jself.jfield_CONDITION_AS_STRING_18775
                _ = jfield_CONDITION_AS_STRING_18775
                    jself.GDNode.ProcessStats()
                    var result bool = true; _ = result
                    if !jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18777].Process() {
                        result = false
                    }
                    if !jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18795].Process() {
                        result = false
                    }
                    if result {
                        jself.ProcessSub()
                    }
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous13) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18775 := jself.jfield_CONDITION_AS_STRING_18775
                _ = jfield_CONDITION_AS_STRING_18775
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    var result bool = true; _ = result
                    if !jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18777].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                        result = false
                    }
                    if !jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18795].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                        result = false
                    }
                    if result {
                        jself.ProcessMotionSub(motionGestureEvent, lastMotionGestureInput)
                    }
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous13) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18775 := jself.jfield_CONDITION_AS_STRING_18775
                _ = jfield_CONDITION_AS_STRING_18775
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    var result bool = true; _ = result
                    if !jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18777].ProcessGD(gameLayerArray) {
                        result = false
                    }
                    if !jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18795].ProcessGD(gameLayerArray) {
                        result = false
                    }
                    if result {
                        jself.ProcessArraySub(gameLayerArray)
                    }
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous13) ProcessSub() {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18775 := jself.jfield_CONDITION_AS_STRING_18775
                _ = jfield_CONDITION_AS_STRING_18775
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].ProcessCreate()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18842].Process()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18860].Process()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].ProcessEnd()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous13) ProcessMotionSub(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18775 := jself.jfield_CONDITION_AS_STRING_18775
                _ = jfield_CONDITION_AS_STRING_18775
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].ProcessCreate()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18842].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18860].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].ProcessEnd()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous13) ProcessArraySub(gameLayerArray []IGDGameLayer) {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18775 := jself.jfield_CONDITION_AS_STRING_18775
                _ = jfield_CONDITION_AS_STRING_18775
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].ProcessGD(jfield_gameGlobals.TempGameLayerArray)
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18842].ProcessGD(gameLayerArray)
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_18860].ProcessGD(gameLayerArray)
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>].ProcessEnd()
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous13) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18775 := jself.jfield_CONDITION_AS_STRING_18775
                _ = jfield_CONDITION_AS_STRING_18775
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous13) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18775 := jself.jfield_CONDITION_AS_STRING_18775
                _ = jfield_CONDITION_AS_STRING_18775
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous14 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_18777 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous14(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous14 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous14)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous14(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous14(this *GD0SpecialAnimationConditionGDNodes_Anonymous14, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous14 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_18777 = "Condition nodeId=N84313 - 18777 type=VarScene parameters=bombCount,&lt;,this.gdUtil.Variable(this.globals.BOMB_MAX),: "
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous14) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18777 := jself.jfield_CONDITION_AS_STRING_18777
                _ = jfield_CONDITION_AS_STRING_18777
                    jself.GDNode.ProcessStats()
                    if jfield_globals.BombCount &lt; jfield_gdUtil.Variable(jfield_globals.BOMB_MAX).(int) {
                        jself.GDNode.ProcessStatsE()
                        return true
                    }
                    jself.GDNode.ProcessStatsE()
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous14) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18777 := jself.jfield_CONDITION_AS_STRING_18777
                _ = jfield_CONDITION_AS_STRING_18777
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous14) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18777 := jself.jfield_CONDITION_AS_STRING_18777
                _ = jfield_CONDITION_AS_STRING_18777
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_18777, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        var Invader3GDGameLayer IGDGameLayer = gameLayerArray[6]; _ = Invader3GDGameLayer
                        var gdLocal_Invader3 *Invader3 = func() *Invader3 { value := any(Invader3GDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero *Invader3; return zero }; return value.(*Invader3) }(); _ = gdLocal_Invader3
                        if jfield_globals.BombCount &lt; jfield_gdUtil.Variable(jfield_globals.BOMB_MAX).(int) {
                            tryControl1, tryResult1 = 1, true; return
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return false
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous14) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18777 := jself.jfield_CONDITION_AS_STRING_18777
                _ = jfield_CONDITION_AS_STRING_18777
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous14) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18777 := jself.jfield_CONDITION_AS_STRING_18777
                _ = jfield_CONDITION_AS_STRING_18777
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous15 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_18795 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous15(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous15 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous15)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous15(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous15(this *GD0SpecialAnimationConditionGDNodes_Anonymous15, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous15 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_18795 = "Condition nodeId=N84331 - 18795 type=VarScene parameters=randomValue,&lt;,this.gdUtil.Variable(this.globals.bombFrequency),: "
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous15) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18795 := jself.jfield_CONDITION_AS_STRING_18795
                _ = jfield_CONDITION_AS_STRING_18795
                    jself.GDNode.ProcessStats()
                    if jfield_globals.RandomValue &lt; jfield_gdUtil.Variable(jfield_globals.BombFrequency).(int) {
                        jself.GDNode.ProcessStatsE()
                        return true
                    }
                    jself.GDNode.ProcessStatsE()
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous15) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18795 := jself.jfield_CONDITION_AS_STRING_18795
                _ = jfield_CONDITION_AS_STRING_18795
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous15) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18795 := jself.jfield_CONDITION_AS_STRING_18795
                _ = jfield_CONDITION_AS_STRING_18795
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_18795, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        var Invader3GDGameLayer IGDGameLayer = gameLayerArray[6]; _ = Invader3GDGameLayer
                        var gdLocal_Invader3 *Invader3 = func() *Invader3 { value := any(Invader3GDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero *Invader3; return zero }; return value.(*Invader3) }(); _ = gdLocal_Invader3
                        if jfield_globals.RandomValue &lt; jfield_gdUtil.Variable(jfield_globals.BombFrequency).(int) {
                            tryControl1, tryResult1 = 1, true; return
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return false
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous15) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18795 := jself.jfield_CONDITION_AS_STRING_18795
                _ = jfield_CONDITION_AS_STRING_18795
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous15) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18795 := jself.jfield_CONDITION_AS_STRING_18795
                _ = jfield_CONDITION_AS_STRING_18795
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous16 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_gdExtensionGDNodes *GDExtensionGDNodes
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_18975 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous16(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous16 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous16)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous16(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous16(this *GD0SpecialAnimationConditionGDNodes_Anonymous16, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous16 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_gdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_18975 = "Condition nodeId=N84511 - 18975 type=PosX parameters=Enemy,&lt;,60,"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous16) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18975 := jself.jfield_CONDITION_AS_STRING_18975
                _ = jfield_CONDITION_AS_STRING_18975
                    jself.GDNode.ProcessStats()
                    jself.GDNode.ProcessStatsE()
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous16) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18975 := jself.jfield_CONDITION_AS_STRING_18975
                _ = jfield_CONDITION_AS_STRING_18975
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous16) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>                jfield_CONDITION_AS_STRING_18975 := jself.jfield_CONDITION_AS_STRING_18975
                _ = jfield_CONDITION_AS_STRING_18975
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_18975, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        var EnemyGDGameLayer IGDGameLayer = gameLayerArray[0]; _ = EnemyGDGameLayer
                        var gdLocal_Enemy IGD0GDObjectsFactory_Enemy = func() IGD0GDObjectsFactory_Enemy { value := any(EnemyGDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero IGD0GDObjectsFactory_Enemy; return zero }; return value.(IGD0GDObjectsFactory_Enemy) }(); _ = gdLocal_Enemy
                        if EnemyGDGameLayer.GetXP() &lt; 60 {
                            tryControl1, tryResult1 = 1, true; return
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return false
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous16) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18975 := jself.jfield_CONDITION_AS_STRING_18975
                _ = jfield_CONDITION_AS_STRING_18975
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous16) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_18975 := jself.jfield_CONDITION_AS_STRING_18975
                _ = jfield_CONDITION_AS_STRING_18975
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous17 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_19034 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous17(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous17 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous17)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous17(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous17(this *GD0SpecialAnimationConditionGDNodes_Anonymous17, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous17 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_19034 = "Condition nodeId=N84570 - 19034 type=VarScene parameters=delayNominator,&amp;gt;,0.1,: "
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous17) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19034 := jself.jfield_CONDITION_AS_STRING_19034
                _ = jfield_CONDITION_AS_STRING_19034
                    jself.GDNode.ProcessStats()
                    if float64(jfield_globals.DelayNominator) &gt; 0.1 {
                        jself.GDNode.ProcessStatsE()
                        return true
                    }
                    jself.GDNode.ProcessStatsE()
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous17) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19034 := jself.jfield_CONDITION_AS_STRING_19034
                _ = jfield_CONDITION_AS_STRING_19034
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous17) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19034 := jself.jfield_CONDITION_AS_STRING_19034
                _ = jfield_CONDITION_AS_STRING_19034
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_19034, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        var EnemyGDGameLayer IGDGameLayer = gameLayerArray[0]; _ = EnemyGDGameLayer
                        var gdLocal_Enemy IGD0GDObjectsFactory_Enemy = func() IGD0GDObjectsFactory_Enemy { value := any(EnemyGDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero IGD0GDObjectsFactory_Enemy; return zero }; return value.(IGD0GDObjectsFactory_Enemy) }(); _ = gdLocal_Enemy
                        if float64(jfield_globals.DelayNominator) &gt; 0.1 {
                            tryControl1, tryResult1 = 1, true; return
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return false
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous17) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19034 := jself.jfield_CONDITION_AS_STRING_19034
                _ = jfield_CONDITION_AS_STRING_19034
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous17) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19034 := jself.jfield_CONDITION_AS_STRING_19034
                _ = jfield_CONDITION_AS_STRING_19034
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous18 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_gdExtensionGDNodes *GDExtensionGDNodes
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_19077 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous18(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous18 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous18)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous18(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous18(this *GD0SpecialAnimationConditionGDNodes_Anonymous18, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous18 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_gdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_19077 = "Condition nodeId=N84613 - 19077 type=PosX parameters=Enemy,&amp;gt;,this.gdUtil.SceneWindowWidth(),"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous18) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19077 := jself.jfield_CONDITION_AS_STRING_19077
                _ = jfield_CONDITION_AS_STRING_19077
                    jself.GDNode.ProcessStats()
                    jself.GDNode.ProcessStatsE()
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous18) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19077 := jself.jfield_CONDITION_AS_STRING_19077
                _ = jfield_CONDITION_AS_STRING_19077
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous18) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19077 := jself.jfield_CONDITION_AS_STRING_19077
                _ = jfield_CONDITION_AS_STRING_19077
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_19077, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        var EnemyGDGameLayer IGDGameLayer = gameLayerArray[0]; _ = EnemyGDGameLayer
                        var gdLocal_Enemy IGD0GDObjectsFactory_Enemy = func() IGD0GDObjectsFactory_Enemy { value := any(EnemyGDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero IGD0GDObjectsFactory_Enemy; return zero }; return value.(IGD0GDObjectsFactory_Enemy) }(); _ = gdLocal_Enemy
                        if EnemyGDGameLayer.GetXP() &gt; jfield_gdUtil.SceneWindowWidth() {
                            tryControl1, tryResult1 = 1, true; return
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return false
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous18) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19077 := jself.jfield_CONDITION_AS_STRING_19077
                _ = jfield_CONDITION_AS_STRING_19077
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous18) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19077 := jself.jfield_CONDITION_AS_STRING_19077
                _ = jfield_CONDITION_AS_STRING_19077
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous19 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_19171 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous19(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous19 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous19)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous19(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous19(this *GD0SpecialAnimationConditionGDNodes_Anonymous19, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous19 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_19171 = "Condition nodeId=N84707 - 19171 type=CollisionNP parameters=Enemy,Base,,,"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous19) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19171 := jself.jfield_CONDITION_AS_STRING_19171
                _ = jfield_CONDITION_AS_STRING_19171
                    jself.GDNode.ProcessStats()
                    var result bool = false; _ = result
                    var EnemySize2 int = jfield_globals.EnemyGDGameLayerListOfList.Size(); _ = EnemySize2
                    for EnemyIndex2 := int(0); EnemyIndex2 &lt; EnemySize2; EnemyIndex2++ {
                        var gdGameLayerList2 IBasicArrayList = (func() IBasicArrayList { value := any(jfield_globals.EnemyGDGameLayerListOfList.Get(EnemyIndex2)); if value == nil { var zero IBasicArrayList; return zero }; return value.(IBasicArrayList) }()); _ = gdGameLayerList2
                        var gdGameLayerList IBasicArrayList = jfield_globals.BaseGDGameLayerList; _ = gdGameLayerList
                        var index2 int = 0; _ = index2
                        for index2 &lt; gdGameLayerList2.Size() {
                            var initialSize2 int = gdGameLayerList2.Size(); _ = initialSize2
                            var gameLayer2 IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList2.Get(index2)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer2
                            var index int = 0; _ = index
                            for index &lt; gdGameLayerList.Size() {
                                var initialSize int = gdGameLayerList.Size(); _ = initialSize
                                var gameLayer IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer
                                if gameLayer2.GetCollidableInferface().IsCollision(gameLayer2, gameLayer) {
                                    if gameLayer2.IsDestroyed() {
                                        jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_19171 + " Collision not allowed is already destroyed", jself, jself.CommonStrings.PROCESS)
                                        return result
                                    }
                                    jfield_gameGlobals.TempGameLayerArray[0] = gameLayer2
                                    jfield_gameGlobals.TempGameLayerArray[1] = gameLayer
                                    jfield_gameGlobals.TempGameLayerArray[0] = gameLayer2
                                    jfield_gameGlobals.TempGameLayerArray[44] = gameLayer
                                    result = true
                                }
                                if initialSize &gt; gdGameLayerList.Size() {
                                    index--
                                }
                                index++
                            }
                            if initialSize2 &gt; gdGameLayerList2.Size() {
                                index2--
                            }
                            index2++
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>                        }
                    }
                    jself.GDNode.ProcessStatsE()
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous19) ProcessIndex(index3 int) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19171 := jself.jfield_CONDITION_AS_STRING_19171
                _ = jfield_CONDITION_AS_STRING_19171
                    jself.GDNode.ProcessStats()
                    var result bool = false; _ = result
                    var EnemySize2 int = jfield_globals.EnemyGDGameLayerListOfList.Size(); _ = EnemySize2
                    for EnemyIndex2 := int(0); EnemyIndex2 &lt; EnemySize2; EnemyIndex2++ {
                        var gdGameLayerList2 IBasicArrayList = (func() IBasicArrayList { value := any(jfield_globals.EnemyGDGameLayerListOfList.Get(EnemyIndex2)); if value == nil { var zero IBasicArrayList; return zero }; return value.(IBasicArrayList) }()); _ = gdGameLayerList2
                        var gdGameLayerList IBasicArrayList = jfield_globals.BaseGDGameLayerList; _ = gdGameLayerList
                        var gameLayer2 IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList2.Get(index3)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer2
                        var index int = 0; _ = index
                        for index &lt; gdGameLayerList.Size() {
                            var initialSize int = gdGameLayerList.Size(); _ = initialSize
                            var gameLayer IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer
                            if gameLayer2.GetCollidableInferface().IsCollision(gameLayer2, gameLayer) {
                                if gameLayer2.IsDestroyed() {
                                    jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_19171 + " Collision not allowed is already destroyed", jself, jself.CommonStrings.PROCESS)
                                    return result
                                }
                                jfield_gameGlobals.TempGameLayerArray[0] = gameLayer2
                                jfield_gameGlobals.TempGameLayerArray[1] = gameLayer
                                jfield_gameGlobals.TempGameLayerArray[0] = gameLayer2
                                jfield_gameGlobals.TempGameLayerArray[44] = gameLayer
                                result = true
                            }
                            if initialSize &gt; gdGameLayerList.Size() {
                                index--
                            }
                            index++
                        }
                    }
                    jself.GDNode.ProcessStatsE()
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous19) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19171 := jself.jfield_CONDITION_AS_STRING_19171
                _ = jfield_CONDITION_AS_STRING_19171
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous19) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19171 := jself.jfield_CONDITION_AS_STRING_19171
                _ = jfield_CONDITION_AS_STRING_19171
                    var result bool = false; _ = result
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_19171, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        var BaseGDGameLayerList IBasicArrayList = jfield_globals.BaseGDGameLayerList; _ = BaseGDGameLayerList
                        if BaseGDGameLayerList.Size() == 0 {
                            tryControl1, tryResult1 = 1, false; return
                        }
                        var BaseGDGameLayer25 IGDGameLayer = func() IGDGameLayer { value := any(BaseGDGameLayerList.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = BaseGDGameLayer25
                        var Base25 *Base = func() *Base { value := any(BaseGDGameLayer25.GDGameLayer_().GdObject); if value == nil { var zero *Base; return zero }; return value.(*Base) }(); _ = Base25
                        var sizeG int = jfield_globals.EnemyGDGameLayerListOfList.Size(); _ = sizeG
                        for indexG := int(0); indexG &lt; sizeG; indexG++ {
                            var EnemyGDGameLayerList IBasicArrayList = func() IBasicArrayList { value := any(jfield_globals.EnemyGDGameLayerListOfList.Get(indexG)); if value == nil { var zero IBasicArrayList; return zero }; return value.(IBasicArrayList) }(); _ = EnemyGDGameLayerList
                            if EnemyGDGameLayerList.Size() == 0 {
                                tryControl1, tryResult1 = 1, false; return
                            }
                            var EnemyGDGameLayer IGDGameLayer = func() IGDGameLayer { value := any(EnemyGDGameLayerList.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = EnemyGDGameLayer
                            var gdLocal_Enemy IGD0GDObjectsFactory_Enemy = func() IGD0GDObjectsFactory_Enemy { value := any(EnemyGDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero IGD0GDObjectsFactory_Enemy; return zero }; return value.(IGD0GDObjectsFactory_Enemy) }(); _ = gdLocal_Enemy
                            if BaseGDGameLayer25.GetCollidableInferface().IsCollision(BaseGDGameLayer25, EnemyGDGameLayer) {
                                if BaseGDGameLayer25.IsDestroyed() {
                                    jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_19171 + " GD Collision not allowed is already destroyed", jself, jself.CommonStrings.PROCESS)
                                    tryControl1, tryResult1 = 1, result; return
                                }
                                gameLayerArray[0] = EnemyGDGameLayer
                                gameLayerArray[44] = BaseGDGameLayer25
                                result = true
                            }
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return result
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous19) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19171 := jself.jfield_CONDITION_AS_STRING_19171
                _ = jfield_CONDITION_AS_STRING_19171
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous19) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19171 := jself.jfield_CONDITION_AS_STRING_19171
                _ = jfield_CONDITION_AS_STRING_19171
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous20 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_19241 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous20(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous20 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous20)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous20(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous20(this *GD0SpecialAnimationConditionGDNodes_Anonymous20, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous20 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_19241 = "Condition nodeId=N84777 - 19241 type=VarScene parameters=enemyCount,&lt;,3,: "
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous20) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19241 := jself.jfield_CONDITION_AS_STRING_19241
                _ = jfield_CONDITION_AS_STRING_19241
                    jself.GDNode.ProcessStats()
                    if jfield_globals.EnemyCount &lt; 3 {
                        jself.GDNode.ProcessStatsE()
                        return true
                    }
                    jself.GDNode.ProcessStatsE()
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous20) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19241 := jself.jfield_CONDITION_AS_STRING_19241
                _ = jfield_CONDITION_AS_STRING_19241
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous20) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19241 := jself.jfield_CONDITION_AS_STRING_19241
                _ = jfield_CONDITION_AS_STRING_19241
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_19241, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        if jfield_globals.EnemyCount &lt; 3 {
                            tryControl1, tryResult1 = 1, true; return
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return false
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous20) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19241 := jself.jfield_CONDITION_AS_STRING_19241
                _ = jfield_CONDITION_AS_STRING_19241
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous20) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19241 := jself.jfield_CONDITION_AS_STRING_19241
                _ = jfield_CONDITION_AS_STRING_19241
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous21 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_19301 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous21(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous21 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous21)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous21(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous21(this *GD0SpecialAnimationConditionGDNodes_Anonymous21, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous21 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_19301 = "Condition nodeId=N84837 - 19301 type=VarScene parameters=enemyCount,&lt;,7,: "
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous21) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19301 := jself.jfield_CONDITION_AS_STRING_19301
                _ = jfield_CONDITION_AS_STRING_19301
                    jself.GDNode.ProcessStats()
                    if jfield_globals.EnemyCount &lt; 7 {
                        jself.GDNode.ProcessStatsE()
                        return true
                    }
                    jself.GDNode.ProcessStatsE()
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous21) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19301 := jself.jfield_CONDITION_AS_STRING_19301
                _ = jfield_CONDITION_AS_STRING_19301
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous21) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19301 := jself.jfield_CONDITION_AS_STRING_19301
                _ = jfield_CONDITION_AS_STRING_19301
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_19301, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        if jfield_globals.EnemyCount &lt; 7 {
                            tryControl1, tryResult1 = 1, true; return
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return false
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous21) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19301 := jself.jfield_CONDITION_AS_STRING_19301
                _ = jfield_CONDITION_AS_STRING_19301
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous21) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19301 := jself.jfield_CONDITION_AS_STRING_19301
                _ = jfield_CONDITION_AS_STRING_19301
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous22 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_19361 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous22(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous22 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous22)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous22(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous22(this *GD0SpecialAnimationConditionGDNodes_Anonymous22, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous22 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_19361 = "Condition nodeId=N84897 - 19361 type=VarScene parameters=enemyCount,&lt;,12,: "
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous22) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19361 := jself.jfield_CONDITION_AS_STRING_19361
                _ = jfield_CONDITION_AS_STRING_19361
                    jself.GDNode.ProcessStats()
                    if jfield_globals.EnemyCount &lt; 12 {
                        jself.GDNode.ProcessStatsE()
                        return true
                    }
                    jself.GDNode.ProcessStatsE()
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous22) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19361 := jself.jfield_CONDITION_AS_STRING_19361
                _ = jfield_CONDITION_AS_STRING_19361
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous22) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19361 := jself.jfield_CONDITION_AS_STRING_19361
                _ = jfield_CONDITION_AS_STRING_19361
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_19361, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        if jfield_globals.EnemyCount &lt; 12 {
                            tryControl1, tryResult1 = 1, true; return
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return false
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous22) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19361 := jself.jfield_CONDITION_AS_STRING_19361
                _ = jfield_CONDITION_AS_STRING_19361
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous22) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19361 := jself.jfield_CONDITION_AS_STRING_19361
                _ = jfield_CONDITION_AS_STRING_19361
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous23 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_19421 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous23(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous23 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous23)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous23(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous23(this *GD0SpecialAnimationConditionGDNodes_Anonymous23, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous23 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_19421 = "Condition nodeId=N84957 - 19421 type=VarScene parameters=enemyCount,&lt;,18,: "
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous23) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19421 := jself.jfield_CONDITION_AS_STRING_19421
                _ = jfield_CONDITION_AS_STRING_19421
                    jself.GDNode.ProcessStats()
                    if jfield_globals.EnemyCount &lt; 18 {
                        jself.GDNode.ProcessStatsE()
                        return true
                    }
                    jself.GDNode.ProcessStatsE()
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous23) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19421 := jself.jfield_CONDITION_AS_STRING_19421
                _ = jfield_CONDITION_AS_STRING_19421
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous23) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19421 := jself.jfield_CONDITION_AS_STRING_19421
                _ = jfield_CONDITION_AS_STRING_19421
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_19421, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        if jfield_globals.EnemyCount &lt; 18 {
                            tryControl1, tryResult1 = 1, true; return
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return false
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous23) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19421 := jself.jfield_CONDITION_AS_STRING_19421
                _ = jfield_CONDITION_AS_STRING_19421
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous23) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19421 := jself.jfield_CONDITION_AS_STRING_19421
                _ = jfield_CONDITION_AS_STRING_19421
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous24 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_19481 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous24(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous24 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous24)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous24(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous24(this *GD0SpecialAnimationConditionGDNodes_Anonymous24, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous24 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_19481 = "Condition nodeId=N85017 - 19481 type=VarScene parameters=enemyCount,&lt;,23,: "
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous24) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19481 := jself.jfield_CONDITION_AS_STRING_19481
                _ = jfield_CONDITION_AS_STRING_19481
                    jself.GDNode.ProcessStats()
                    if jfield_globals.EnemyCount &lt; 23 {
                        jself.GDNode.ProcessStatsE()
                        return true
                    }
                    jself.GDNode.ProcessStatsE()
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous24) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19481 := jself.jfield_CONDITION_AS_STRING_19481
                _ = jfield_CONDITION_AS_STRING_19481
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous24) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19481 := jself.jfield_CONDITION_AS_STRING_19481
                _ = jfield_CONDITION_AS_STRING_19481
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_19481, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        if jfield_globals.EnemyCount &lt; 23 {
                            tryControl1, tryResult1 = 1, true; return
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return false
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous24) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19481 := jself.jfield_CONDITION_AS_STRING_19481
                _ = jfield_CONDITION_AS_STRING_19481
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous24) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19481 := jself.jfield_CONDITION_AS_STRING_19481
                _ = jfield_CONDITION_AS_STRING_19481
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous25 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_touchMotionGestureFactory *TouchMotionGestureFactory
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_19564 string
    jfield_released bool
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous25(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous25 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous25)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous25(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous25(this *GD0SpecialAnimationConditionGDNodes_Anonymous25, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous25 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_touchMotionGestureFactory = TouchMotionGestureFactory_GetInstance()
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_19564 = "Condition nodeId=N85100 - 19564 type=SourisBouton parameters=,Left,"
    this.jfield_released = true
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous25) Process() bool {
                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19564 := jself.jfield_CONDITION_AS_STRING_19564
                _ = jfield_CONDITION_AS_STRING_19564
                jfield_released := jself.jfield_released
                _ = jfield_released
                    jself.GDNode.ProcessStats()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19578].Process()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19592].Process()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19606].Process()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19620].Process()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19634].Process()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19652].Process()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19719].Process()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19786].Process()
                    return true
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous25) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19564 := jself.jfield_CONDITION_AS_STRING_19564
                _ = jfield_CONDITION_AS_STRING_19564
                jfield_released := jself.jfield_released
                _ = jfield_released
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    if motionGestureEvent.GetMotionGesture() == jfield_touchMotionGestureFactory.RELEASED {
                        jfield_released = true
                        return false
                    }
                    if motionGestureEvent.GetMotionGesture() == jfield_touchMotionGestureFactory.PRESSED {
                        jfield_released = false
                    }
                    if jfield_released {
                        return false
                    }
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19578].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19592].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19606].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19620].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19634].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19652].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19719].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19786].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                    return true
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous25) ProcessReleased_1() bool {
                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19564 := jself.jfield_CONDITION_AS_STRING_19564
                _ = jfield_CONDITION_AS_STRING_19564
                jfield_released := jself.jfield_released
                _ = jfield_released
                    jself.ProcessReleasedStats()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19578].ProcessReleased()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19592].ProcessReleased()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19606].ProcessReleased()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19620].ProcessReleased()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19634].ProcessReleased()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19652].ProcessReleased()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19719].ProcessReleased()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19786].ProcessReleased()
                    return true
            }

// Java overloads of GD0SpecialAnimationConditionGDNodes.processReleased
func (this *GD0SpecialAnimationConditionGDNodes_Anonymous25) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous25) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19564 := jself.jfield_CONDITION_AS_STRING_19564
                _ = jfield_CONDITION_AS_STRING_19564
                jfield_released := jself.jfield_released
                _ = jfield_released
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_19564, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        tryControl1, tryResult1 = 1, jself.Process(); return
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return true
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous25) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19564 := jself.jfield_CONDITION_AS_STRING_19564
                _ = jfield_CONDITION_AS_STRING_19564
                jfield_released := jself.jfield_released
                _ = jfield_released
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous25) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19564 := jself.jfield_CONDITION_AS_STRING_19564
                _ = jfield_CONDITION_AS_STRING_19564
                jfield_released := jself.jfield_released
                _ = jfield_released
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous26 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_touchMotionGestureFactory *TouchMotionGestureFactory
    jfield_rectangleCollisionUtil *RectangleCollisionUtil
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_19657 string
    jfield_runnable Runnable
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous26(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous26 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous26)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous26(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous26(this *GD0SpecialAnimationConditionGDNodes_Anonymous26, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous26 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_touchMotionGestureFactory = TouchMotionGestureFactory_GetInstance()
    this.jfield_rectangleCollisionUtil = RectangleCollisionUtil_GetInstance()
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_19657 = "Condition nodeId=N85193 - 19657 type=SourisSurObjet parameters=Left,,yes,,"
    this.jfield_runnable = NewGD0SpecialAnimationConditionGDNodes_Anonymous27(outer, NewABRunnable())
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous26) Process() bool {
                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_rectangleCollisionUtil := jself.jfield_rectangleCollisionUtil
                _ = jfield_rectangleCollisionUtil
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19657 := jself.jfield_CONDITION_AS_STRING_19657
                _ = jfield_CONDITION_AS_STRING_19657
                jfield_runnable := jself.jfield_runnable
                _ = jfield_runnable
                    jself.GDNode.ProcessStats()
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>                    jself.CurrentRunnable = jfield_runnable
                    return true
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous26) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_rectangleCollisionUtil := jself.jfield_rectangleCollisionUtil
                _ = jfield_rectangleCollisionUtil
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19657 := jself.jfield_CONDITION_AS_STRING_19657
                _ = jfield_CONDITION_AS_STRING_19657
                jfield_runnable := jself.jfield_runnable
                _ = jfield_runnable
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    var size int = jfield_globals.LeftGDGameLayerList.Size(); _ = size
                    var gameLayer IGDGameLayer; _ = gameLayer
                    for index := int(0); index &lt; size; index++ {
                        gameLayer = func() IGDGameLayer { value := any(jfield_globals.LeftGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
                        var point IGPoint = motionGestureEvent.GetCurrentPoint(); _ = point
                        if jfield_rectangleCollisionUtil.IsInside(gameLayer.GetXP(), gameLayer.GetYP() - 2, gameLayer.GetX2(), gameLayer.GetY2() + 2, point.GetX(), point.GetY()) {
                            if lastMotionGestureInput == jfield_touchMotionGestureFactory.PRESSED {
                                return jself.Process()
                            } else if lastMotionGestureInput == jfield_touchMotionGestureFactory.RELEASED {
                                jself.ProcessReleased()
                            }
                        } else {
                            jself.ProcessReleased()
                        }
                    }
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous26) ProcessReleased_1() bool {
                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_rectangleCollisionUtil := jself.jfield_rectangleCollisionUtil
                _ = jfield_rectangleCollisionUtil
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19657 := jself.jfield_CONDITION_AS_STRING_19657
                _ = jfield_CONDITION_AS_STRING_19657
                jfield_runnable := jself.jfield_runnable
                _ = jfield_runnable
                    jself.GDNode.ProcessReleasedStats()
                    if jself.CurrentRunnable != NullRunnable_GetInstance() {
                        jself.CurrentRunnable = NullRunnable_GetInstance()
                        jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19676].ProcessReleased()
                    } else {
                    }
                    return true
            }

// Java overloads of GD0SpecialAnimationConditionGDNodes.processReleased
func (this *GD0SpecialAnimationConditionGDNodes_Anonymous26) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous26) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_rectangleCollisionUtil := jself.jfield_rectangleCollisionUtil
                _ = jfield_rectangleCollisionUtil
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19657 := jself.jfield_CONDITION_AS_STRING_19657
                _ = jfield_CONDITION_AS_STRING_19657
                jfield_runnable := jself.jfield_runnable
                _ = jfield_runnable
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_19657, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        tryControl1, tryResult1 = 1, jself.Process(); return
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return true
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous26) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_rectangleCollisionUtil := jself.jfield_rectangleCollisionUtil
                _ = jfield_rectangleCollisionUtil
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19657 := jself.jfield_CONDITION_AS_STRING_19657
                _ = jfield_CONDITION_AS_STRING_19657
                jfield_runnable := jself.jfield_runnable
                _ = jfield_runnable
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous26) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_rectangleCollisionUtil := jself.jfield_rectangleCollisionUtil
                _ = jfield_rectangleCollisionUtil
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19657 := jself.jfield_CONDITION_AS_STRING_19657
                _ = jfield_CONDITION_AS_STRING_19657
                jfield_runnable := jself.jfield_runnable
                _ = jfield_runnable
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new ABRunnable() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous27 struct {
    ABRunnable
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_logUtil *LogUtil
    jfield_commonStrings *CommonStrings
    jfield_gdNodeStatsFactory IBaseGDNodeStats
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous27(outer *GD0SpecialAnimationConditionGDNodes, base *ABRunnable) *GD0SpecialAnimationConditionGDNodes_Anonymous27 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous27)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous27(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous27(this *GD0SpecialAnimationConditionGDNodes_Anonymous27, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *ABRunnable) *GD0SpecialAnimationConditionGDNodes_Anonymous27 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.ABRunnable = *base
    this.Outer = outer
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_logUtil = LogUtil_GetInstance()
    this.jfield_commonStrings = CommonStrings_GetInstance()
    this.jfield_gdNodeStatsFactory = GDNodeStatsFactory_GetInstance()
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    return this
}

                func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous27) Run() {
                    this := jself.Outer
                    _ = this
                    jfield_globals := jself.jfield_globals
                    _ = jfield_globals
                    jfield_logUtil := jself.jfield_logUtil
                    _ = jfield_logUtil
                    jfield_commonStrings := jself.jfield_commonStrings
                    _ = jfield_commonStrings
                    jfield_gdNodeStatsFactory := jself.jfield_gdNodeStatsFactory
                    _ = jfield_gdNodeStatsFactory
                    jfield_gdUtil := jself.jfield_gdUtil
                    _ = jfield_gdUtil
                    jfield_gameGlobals := jself.jfield_gameGlobals
                    _ = jfield_gameGlobals
                        if tryControl1 := func() (tryControl1 int) {
                            defer func() {
                                if recovered := recover(); recovered != nil {
                                    e := Java_ToError(recovered)
                                    _ = e
                            jfield_logUtil.Put(jfield_commonStrings.EXCEPTION_LABEL + "Runnable", jself, jfield_commonStrings.RUN, e)
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>                                }
                            }()
                            jfield_gdNodeStatsFactory.Push(0, 19657)
                            jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19676].Process()
                            jfield_gdNodeStatsFactory.Push(1, 19657)
                            return
                        }(); tryControl1 == 1 {
                            return
                        }
                }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous28 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_gdExtensionGDNodes *GDExtensionGDNodes
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_19681 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous28(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous28 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous28)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous28(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous28(this *GD0SpecialAnimationConditionGDNodes_Anonymous28, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous28 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_gdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_19681 = "Condition nodeId=N85217 - 19681 type=PosX parameters=Ship,&amp;gt;,50,"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous28) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19681 := jself.jfield_CONDITION_AS_STRING_19681
                _ = jfield_CONDITION_AS_STRING_19681
                    jself.GDNode.ProcessStats()
                    var size int = jfield_globals.ShipGDGameLayerList.Size(); _ = size
                    var ShipGDGameLayer IGDGameLayer; _ = ShipGDGameLayer
                    var Ship IGDObject; _ = Ship
                    for index := int(0); index &lt; size; index++ {
                        ShipGDGameLayer = func() IGDGameLayer { value := any(jfield_globals.ShipGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
                        Ship = ShipGDGameLayer.GDGameLayer_().GdObject
                        if ShipGDGameLayer.GetXP() &gt; 50 {
                            return true
                        }
                    }
                    jself.GDNode.ProcessStatsE()
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous28) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19681 := jself.jfield_CONDITION_AS_STRING_19681
                _ = jfield_CONDITION_AS_STRING_19681
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous28) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19681 := jself.jfield_CONDITION_AS_STRING_19681
                _ = jfield_CONDITION_AS_STRING_19681
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_19681, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        if true {
                            panic(errors.New(fmt.Sprint()))
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return false
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous28) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19681 := jself.jfield_CONDITION_AS_STRING_19681
                _ = jfield_CONDITION_AS_STRING_19681
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous28) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19681 := jself.jfield_CONDITION_AS_STRING_19681
                _ = jfield_CONDITION_AS_STRING_19681
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous29 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_touchMotionGestureFactory *TouchMotionGestureFactory
    jfield_rectangleCollisionUtil *RectangleCollisionUtil
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_19724 string
    jfield_runnable Runnable
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous29(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous29 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous29)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous29(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous29(this *GD0SpecialAnimationConditionGDNodes_Anonymous29, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous29 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_touchMotionGestureFactory = TouchMotionGestureFactory_GetInstance()
    this.jfield_rectangleCollisionUtil = RectangleCollisionUtil_GetInstance()
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_19724 = "Condition nodeId=N85260 - 19724 type=SourisSurObjet parameters=Right,,yes,,"
    this.jfield_runnable = NewGD0SpecialAnimationConditionGDNodes_Anonymous30(outer, NewABRunnable())
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous29) Process() bool {
                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_rectangleCollisionUtil := jself.jfield_rectangleCollisionUtil
                _ = jfield_rectangleCollisionUtil
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19724 := jself.jfield_CONDITION_AS_STRING_19724
                _ = jfield_CONDITION_AS_STRING_19724
                jfield_runnable := jself.jfield_runnable
                _ = jfield_runnable
                    jself.GDNode.ProcessStats()
                    jself.CurrentRunnable = jfield_runnable
                    return true
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous29) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_rectangleCollisionUtil := jself.jfield_rectangleCollisionUtil
                _ = jfield_rectangleCollisionUtil
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19724 := jself.jfield_CONDITION_AS_STRING_19724
                _ = jfield_CONDITION_AS_STRING_19724
                jfield_runnable := jself.jfield_runnable
                _ = jfield_runnable
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    var size int = jfield_globals.RightGDGameLayerList.Size(); _ = size
                    var gameLayer IGDGameLayer; _ = gameLayer
                    for index := int(0); index &lt; size; index++ {
                        gameLayer = func() IGDGameLayer { value := any(jfield_globals.RightGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
                        var point IGPoint = motionGestureEvent.GetCurrentPoint(); _ = point
                        if jfield_rectangleCollisionUtil.IsInside(gameLayer.GetXP(), gameLayer.GetYP() - 2, gameLayer.GetX2(), gameLayer.GetY2() + 2, point.GetX(), point.GetY()) {
                            if lastMotionGestureInput == jfield_touchMotionGestureFactory.PRESSED {
                                return jself.Process()
                            } else if lastMotionGestureInput == jfield_touchMotionGestureFactory.RELEASED {
                                jself.ProcessReleased()
                            }
                        } else {
                            jself.ProcessReleased()
                        }
                    }
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous29) ProcessReleased_1() bool {
                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_rectangleCollisionUtil := jself.jfield_rectangleCollisionUtil
                _ = jfield_rectangleCollisionUtil
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19724 := jself.jfield_CONDITION_AS_STRING_19724
                _ = jfield_CONDITION_AS_STRING_19724
                jfield_runnable := jself.jfield_runnable
                _ = jfield_runnable
                    jself.GDNode.ProcessReleasedStats()
                    if jself.CurrentRunnable != NullRunnable_GetInstance() {
                        jself.CurrentRunnable = NullRunnable_GetInstance()
                        jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19743].ProcessReleased()
                    } else {
                    }
                    return true
            }

// Java overloads of GD0SpecialAnimationConditionGDNodes.processReleased
func (this *GD0SpecialAnimationConditionGDNodes_Anonymous29) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous29) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_rectangleCollisionUtil := jself.jfield_rectangleCollisionUtil
                _ = jfield_rectangleCollisionUtil
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19724 := jself.jfield_CONDITION_AS_STRING_19724
                _ = jfield_CONDITION_AS_STRING_19724
                jfield_runnable := jself.jfield_runnable
                _ = jfield_runnable
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_19724, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        tryControl1, tryResult1 = 1, jself.Process(); return
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return true
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous29) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_rectangleCollisionUtil := jself.jfield_rectangleCollisionUtil
                _ = jfield_rectangleCollisionUtil
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19724 := jself.jfield_CONDITION_AS_STRING_19724
                _ = jfield_CONDITION_AS_STRING_19724
                jfield_runnable := jself.jfield_runnable
                _ = jfield_runnable
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous29) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_rectangleCollisionUtil := jself.jfield_rectangleCollisionUtil
                _ = jfield_rectangleCollisionUtil
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19724 := jself.jfield_CONDITION_AS_STRING_19724
                _ = jfield_CONDITION_AS_STRING_19724
                jfield_runnable := jself.jfield_runnable
                _ = jfield_runnable
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new ABRunnable() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous30 struct {
    ABRunnable
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_logUtil *LogUtil
    jfield_commonStrings *CommonStrings
    jfield_gdNodeStatsFactory IBaseGDNodeStats
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous30(outer *GD0SpecialAnimationConditionGDNodes, base *ABRunnable) *GD0SpecialAnimationConditionGDNodes_Anonymous30 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous30)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous30(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous30(this *GD0SpecialAnimationConditionGDNodes_Anonymous30, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *ABRunnable) *GD0SpecialAnimationConditionGDNodes_Anonymous30 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.ABRunnable = *base
    this.Outer = outer
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_logUtil = LogUtil_GetInstance()
    this.jfield_commonStrings = CommonStrings_GetInstance()
    this.jfield_gdNodeStatsFactory = GDNodeStatsFactory_GetInstance()
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    return this
}

                func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous30) Run() {
                    this := jself.Outer
                    _ = this
                    jfield_globals := jself.jfield_globals
                    _ = jfield_globals
                    jfield_logUtil := jself.jfield_logUtil
                    _ = jfield_logUtil
                    jfield_commonStrings := jself.jfield_commonStrings
                    _ = jfield_commonStrings
                    jfield_gdNodeStatsFactory := jself.jfield_gdNodeStatsFactory
                    _ = jfield_gdNodeStatsFactory
                    jfield_gdUtil := jself.jfield_gdUtil
                    _ = jfield_gdUtil
                    jfield_gameGlobals := jself.jfield_gameGlobals
                    _ = jfield_gameGlobals
                        if tryControl1 := func() (tryControl1 int) {
                            defer func() {
                                if recovered := recover(); recovered != nil {
                                    e := Java_ToError(recovered)
                                    _ = e
                            jfield_logUtil.Put(jfield_commonStrings.EXCEPTION_LABEL + "Runnable", jself, jfield_commonStrings.RUN, e)
                                }
                            }()
                            jfield_gdNodeStatsFactory.Push(0, 19724)
                            jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19743].Process()
                            jfield_gdNodeStatsFactory.Push(1, 19724)
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>                            return
                        }(); tryControl1 == 1 {
                            return
                        }
                }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous31 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_gdExtensionGDNodes *GDExtensionGDNodes
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_19748 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous31(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous31 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous31)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous31(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous31(this *GD0SpecialAnimationConditionGDNodes_Anonymous31, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous31 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_gdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_19748 = "Condition nodeId=N85284 - 19748 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth(),"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous31) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19748 := jself.jfield_CONDITION_AS_STRING_19748
                _ = jfield_CONDITION_AS_STRING_19748
                    jself.GDNode.ProcessStats()
                    var size int = jfield_globals.ShipGDGameLayerList.Size(); _ = size
                    var ShipGDGameLayer IGDGameLayer; _ = ShipGDGameLayer
                    var Ship IGDObject; _ = Ship
                    for index := int(0); index &lt; size; index++ {
                        ShipGDGameLayer = func() IGDGameLayer { value := any(jfield_globals.ShipGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
                        Ship = ShipGDGameLayer.GDGameLayer_().GdObject
                        if ShipGDGameLayer.GetXP() &lt; jfield_gdUtil.SceneWindowWidth() {
                            return true
                        }
                    }
                    jself.GDNode.ProcessStatsE()
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous31) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19748 := jself.jfield_CONDITION_AS_STRING_19748
                _ = jfield_CONDITION_AS_STRING_19748
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous31) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19748 := jself.jfield_CONDITION_AS_STRING_19748
                _ = jfield_CONDITION_AS_STRING_19748
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_19748, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        if true {
                            panic(errors.New(fmt.Sprint()))
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return false
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous31) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19748 := jself.jfield_CONDITION_AS_STRING_19748
                _ = jfield_CONDITION_AS_STRING_19748
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous31) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19748 := jself.jfield_CONDITION_AS_STRING_19748
                _ = jfield_CONDITION_AS_STRING_19748
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous32 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_touchMotionGestureFactory *TouchMotionGestureFactory
    jfield_rectangleCollisionUtil *RectangleCollisionUtil
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_19791 string
    jfield_runnable Runnable
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous32(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous32 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous32)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous32(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous32(this *GD0SpecialAnimationConditionGDNodes_Anonymous32, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous32 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_touchMotionGestureFactory = TouchMotionGestureFactory_GetInstance()
    this.jfield_rectangleCollisionUtil = RectangleCollisionUtil_GetInstance()
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_19791 = "Condition nodeId=N85327 - 19791 type=SourisSurObjet parameters=Fire,,yes,,"
    this.jfield_runnable = NewGD0SpecialAnimationConditionGDNodes_Anonymous33(outer, NewABRunnable())
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous32) Process() bool {
                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_rectangleCollisionUtil := jself.jfield_rectangleCollisionUtil
                _ = jfield_rectangleCollisionUtil
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19791 := jself.jfield_CONDITION_AS_STRING_19791
                _ = jfield_CONDITION_AS_STRING_19791
                jfield_runnable := jself.jfield_runnable
                _ = jfield_runnable
                    jself.GDNode.ProcessStats()
                    jself.CurrentRunnable = jfield_runnable
                    return true
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous32) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>                jfield_rectangleCollisionUtil := jself.jfield_rectangleCollisionUtil
                _ = jfield_rectangleCollisionUtil
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19791 := jself.jfield_CONDITION_AS_STRING_19791
                _ = jfield_CONDITION_AS_STRING_19791
                jfield_runnable := jself.jfield_runnable
                _ = jfield_runnable
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    var size int = jfield_globals.FireGDGameLayerList.Size(); _ = size
                    var gameLayer IGDGameLayer; _ = gameLayer
                    for index := int(0); index &lt; size; index++ {
                        gameLayer = func() IGDGameLayer { value := any(jfield_globals.FireGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
                        var point IGPoint = motionGestureEvent.GetCurrentPoint(); _ = point
                        if jfield_rectangleCollisionUtil.IsInside(gameLayer.GetXP(), gameLayer.GetYP() - 2, gameLayer.GetX2(), gameLayer.GetY2() + 2, point.GetX(), point.GetY()) {
                            if lastMotionGestureInput == jfield_touchMotionGestureFactory.PRESSED {
                                return jself.Process()
                            } else if lastMotionGestureInput == jfield_touchMotionGestureFactory.RELEASED {
                                jself.ProcessReleased()
                            }
                        } else {
                            jself.ProcessReleased()
                        }
                    }
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous32) ProcessReleased_1() bool {
                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_rectangleCollisionUtil := jself.jfield_rectangleCollisionUtil
                _ = jfield_rectangleCollisionUtil
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19791 := jself.jfield_CONDITION_AS_STRING_19791
                _ = jfield_CONDITION_AS_STRING_19791
                jfield_runnable := jself.jfield_runnable
                _ = jfield_runnable
                    jself.GDNode.ProcessReleasedStats()
                    if jself.CurrentRunnable != NullRunnable_GetInstance() {
                        jself.CurrentRunnable = NullRunnable_GetInstance()
                        jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19810].ProcessReleased()
                    } else {
                    }
                    return true
            }

// Java overloads of GD0SpecialAnimationConditionGDNodes.processReleased
func (this *GD0SpecialAnimationConditionGDNodes_Anonymous32) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous32) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_rectangleCollisionUtil := jself.jfield_rectangleCollisionUtil
                _ = jfield_rectangleCollisionUtil
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19791 := jself.jfield_CONDITION_AS_STRING_19791
                _ = jfield_CONDITION_AS_STRING_19791
                jfield_runnable := jself.jfield_runnable
                _ = jfield_runnable
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_19791, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        tryControl1, tryResult1 = 1, jself.Process(); return
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return true
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous32) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_rectangleCollisionUtil := jself.jfield_rectangleCollisionUtil
                _ = jfield_rectangleCollisionUtil
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19791 := jself.jfield_CONDITION_AS_STRING_19791
                _ = jfield_CONDITION_AS_STRING_19791
                jfield_runnable := jself.jfield_runnable
                _ = jfield_runnable
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous32) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_rectangleCollisionUtil := jself.jfield_rectangleCollisionUtil
                _ = jfield_rectangleCollisionUtil
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19791 := jself.jfield_CONDITION_AS_STRING_19791
                _ = jfield_CONDITION_AS_STRING_19791
                jfield_runnable := jself.jfield_runnable
                _ = jfield_runnable
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new ABRunnable() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous33 struct {
    ABRunnable
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_logUtil *LogUtil
    jfield_commonStrings *CommonStrings
    jfield_gdNodeStatsFactory IBaseGDNodeStats
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous33(outer *GD0SpecialAnimationConditionGDNodes, base *ABRunnable) *GD0SpecialAnimationConditionGDNodes_Anonymous33 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous33)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous33(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous33(this *GD0SpecialAnimationConditionGDNodes_Anonymous33, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *ABRunnable) *GD0SpecialAnimationConditionGDNodes_Anonymous33 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.ABRunnable = *base
    this.Outer = outer
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_logUtil = LogUtil_GetInstance()
    this.jfield_commonStrings = CommonStrings_GetInstance()
    this.jfield_gdNodeStatsFactory = GDNodeStatsFactory_GetInstance()
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    return this
}

                func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous33) Run() {
                    this := jself.Outer
                    _ = this
                    jfield_globals := jself.jfield_globals
                    _ = jfield_globals
                    jfield_logUtil := jself.jfield_logUtil
                    _ = jfield_logUtil
                    jfield_commonStrings := jself.jfield_commonStrings
                    _ = jfield_commonStrings
                    jfield_gdNodeStatsFactory := jself.jfield_gdNodeStatsFactory
                    _ = jfield_gdNodeStatsFactory
                    jfield_gdUtil := jself.jfield_gdUtil
                    _ = jfield_gdUtil
                    jfield_gameGlobals := jself.jfield_gameGlobals
                    _ = jfield_gameGlobals
                        if tryControl1 := func() (tryControl1 int) {
                            defer func() {
                                if recovered := recover(); recovered != nil {
                                    e := Java_ToError(recovered)
                                    _ = e
                            jfield_logUtil.Put(jfield_commonStrings.EXCEPTION_LABEL + "Runnable", jself, jfield_commonStrings.RUN, e)
                                }
                            }()
                            jfield_gdNodeStatsFactory.Push(0, 19791)
                            jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19810].Process()
                            jfield_gdNodeStatsFactory.Push(1, 19791)
                            return
                        }(); tryControl1 == 1 {
                            return
                        }
                }
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>
// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous34 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_groupLayerManagerListener *GroupLayerManagerListener
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_19815 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous34(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous34 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous34)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous34(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous34(this *GD0SpecialAnimationConditionGDNodes_Anonymous34, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous34 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_groupLayerManagerListener = GroupLayerManagerListener_GetInstance()
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_19815 = "Condition nodeId=N85351 - 19815 type=NbObjet parameters=Bullet,&lt;,1,"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous34) Process() bool {
                this := jself.Outer
                _ = this
                jfield_groupLayerManagerListener := jself.jfield_groupLayerManagerListener
                _ = jfield_groupLayerManagerListener
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19815 := jself.jfield_CONDITION_AS_STRING_19815
                _ = jfield_CONDITION_AS_STRING_19815
                    jself.GDNode.ProcessStats()
                    var result bool = jself.ProcessC(); _ = result
                    jself.GDNode.ProcessStatsE()
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous34) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_groupLayerManagerListener := jself.jfield_groupLayerManagerListener
                _ = jfield_groupLayerManagerListener
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19815 := jself.jfield_CONDITION_AS_STRING_19815
                _ = jfield_CONDITION_AS_STRING_19815
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous34) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_groupLayerManagerListener := jself.jfield_groupLayerManagerListener
                _ = jfield_groupLayerManagerListener
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19815 := jself.jfield_CONDITION_AS_STRING_19815
                _ = jfield_CONDITION_AS_STRING_19815
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_19815, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        tryControl1, tryResult1 = 1, jself.Process(); return
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return true
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous34) ProcessC() bool {
                this := jself.Outer
                _ = this
                jfield_groupLayerManagerListener := jself.jfield_groupLayerManagerListener
                _ = jfield_groupLayerManagerListener
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19815 := jself.jfield_CONDITION_AS_STRING_19815
                _ = jfield_CONDITION_AS_STRING_19815
                    var size int = jfield_groupLayerManagerListener.GetGroupSize(jfield_globals.BulletGroupInterface); _ = size
                    if size &lt; 1 {
                        return true
                    } else {
                        return false
                    }
                panic("unreachable")
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous34) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_groupLayerManagerListener := jself.jfield_groupLayerManagerListener
                _ = jfield_groupLayerManagerListener
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19815 := jself.jfield_CONDITION_AS_STRING_19815
                _ = jfield_CONDITION_AS_STRING_19815
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous34) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_groupLayerManagerListener := jself.jfield_groupLayerManagerListener
                _ = jfield_groupLayerManagerListener
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19815 := jself.jfield_CONDITION_AS_STRING_19815
                _ = jfield_CONDITION_AS_STRING_19815
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous35 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_19911 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous35(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous35 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous35)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous35(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous35(this *GD0SpecialAnimationConditionGDNodes_Anonymous35, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous35 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_19911 = "Condition nodeId=N85447 - 19911 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnleft_key),"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous35) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19911 := jself.jfield_CONDITION_AS_STRING_19911
                _ = jfield_CONDITION_AS_STRING_19911
                    jself.GDNode.ProcessStats()
                    jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_19911, jself, jself.CommonStrings.PROCESS)
                    jfield_globals.InputProcessorArray[Canvas_LEFT] = NewGD0SpecialAnimationConditionGDNodes_Anonymous36(this, NewGDRGameInputProcessor())
                    var size int = InputFactory_GetInstance().MAX; _ = size
                    for index := int(0); index &lt; size; index++ {
                        if index != Canvas_LEFT {
                            jfield_globals.UnmappedInputProcessorArray[index] = NewGD0SpecialAnimationConditionGDNodes_Anonymous37(this, NewGameInputProcessor())
                        }
                    }
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19911] = NewGDNode(19911)
                    return true
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous35) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19911 := jself.jfield_CONDITION_AS_STRING_19911
                _ = jfield_CONDITION_AS_STRING_19911
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous35) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19911 := jself.jfield_CONDITION_AS_STRING_19911
                _ = jfield_CONDITION_AS_STRING_19911
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_19911, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        tryControl1, tryResult1 = 1, jself.Process(); return
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return true
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous35) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19911 := jself.jfield_CONDITION_AS_STRING_19911
                _ = jfield_CONDITION_AS_STRING_19911
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous35) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19911 := jself.jfield_CONDITION_AS_STRING_19911
                _ = jfield_CONDITION_AS_STRING_19911
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDRGameInputProcessor() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous36 struct {
    GDRGameInputProcessor
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_hasPressed bool
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous36(outer *GD0SpecialAnimationConditionGDNodes, base *GDRGameInputProcessor) *GD0SpecialAnimationConditionGDNodes_Anonymous36 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous36)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous36(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous36(this *GD0SpecialAnimationConditionGDNodes_Anonymous36, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDRGameInputProcessor) *GD0SpecialAnimationConditionGDNodes_Anonymous36 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDRGameInputProcessor = *base
this.GDRGameInputProcessor.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_hasPressed = false
    return this
}

                    // throws Exception
                    func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous36) ProcessEvent(allbinaryLayerManager IAllBinaryLayerManager, gameKeyEvent *GameKeyEvent) {
allbinaryLayerManager = JavaDesktopDynamic(allbinaryLayerManager)

                        this := jself.Outer
                        _ = this
                        jfield_gdUtil := jself.jfield_gdUtil
                        _ = jfield_gdUtil
                        jfield_gameGlobals := jself.jfield_gameGlobals
                        _ = jfield_gameGlobals
                        jfield_globals := jself.jfield_globals
                        _ = jfield_globals
                        jfield_hasPressed := jself.jfield_hasPressed
                        _ = jfield_hasPressed
                            jself.ReleasedGameInputProcessor.ProcessEvent(allbinaryLayerManager, gameKeyEvent)
                            jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19925].Process()
                    }

                    // throws Exception
                    func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous36) ProcessReleasedEvent(allbinaryLayerManager IAllBinaryLayerManager, gameKeyEvent *GameKeyEvent) {
allbinaryLayerManager = JavaDesktopDynamic(allbinaryLayerManager)

                        this := jself.Outer
                        _ = this
                        jfield_gdUtil := jself.jfield_gdUtil
                        _ = jfield_gdUtil
                        jfield_gameGlobals := jself.jfield_gameGlobals
                        _ = jfield_gameGlobals
                        jfield_globals := jself.jfield_globals
                        _ = jfield_globals
                        jfield_hasPressed := jself.jfield_hasPressed
                        _ = jfield_hasPressed
                            jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19925].ProcessReleased()
                            jself.ReleasedGameInputProcessor.ProcessReleasedEvent(allbinaryLayerManager, gameKeyEvent)
                    }

// Java anonymous class body: new GameInputProcessor() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous37 struct {
    GameInputProcessor
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_hasPressed bool
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous37(outer *GD0SpecialAnimationConditionGDNodes, base *GameInputProcessor) *GD0SpecialAnimationConditionGDNodes_Anonymous37 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous37)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous37(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous37(this *GD0SpecialAnimationConditionGDNodes_Anonymous37, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GameInputProcessor) *GD0SpecialAnimationConditionGDNodes_Anonymous37 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GameInputProcessor = *base
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_hasPressed = false
    return this
}

                            // throws Exception
                            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous37) ProcessEvent(allbinaryLayerManager IAllBinaryLayerManager, gameKeyEvent *GameKeyEvent) {
allbinaryLayerManager = JavaDesktopDynamic(allbinaryLayerManager)

                                this := jself.Outer
                                _ = this
                                jfield_gdUtil := jself.jfield_gdUtil
                                _ = jfield_gdUtil
                                jfield_gameGlobals := jself.jfield_gameGlobals
                                _ = jfield_gameGlobals
                                jfield_hasPressed := jself.jfield_hasPressed
                                _ = jfield_hasPressed
                            }

                            // throws Exception
                            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous37) ProcessReleasedEvent(allbinaryLayerManager IAllBinaryLayerManager, gameKeyEvent *GameKeyEvent) {
allbinaryLayerManager = JavaDesktopDynamic(allbinaryLayerManager)

                                this := jself.Outer
                                _ = this
                                jfield_gdUtil := jself.jfield_gdUtil
                                _ = jfield_gdUtil
                                jfield_gameGlobals := jself.jfield_gameGlobals
                                _ = jfield_gameGlobals
                                jfield_hasPressed := jself.jfield_hasPressed
                                _ = jfield_hasPressed
                            }

                            // throws Exception
                            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous37) Process(allbinaryLayerManager IAllBinaryLayerManager, keyAsInteger int) {
allbinaryLayerManager = JavaDesktopDynamic(allbinaryLayerManager)

                                this := jself.Outer
                                _ = this
                                jfield_gdUtil := jself.jfield_gdUtil
                                _ = jfield_gdUtil
                                jfield_gameGlobals := jself.jfield_gameGlobals
                                _ = jfield_gameGlobals
                                jfield_hasPressed := jself.jfield_hasPressed
                                _ = jfield_hasPressed
                            }

                            // throws Exception
                            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous37) ProcessReleased(allbinaryLayerManager IAllBinaryLayerManager, keyAsInteger int) {
allbinaryLayerManager = JavaDesktopDynamic(allbinaryLayerManager)

                                this := jself.Outer
                                _ = this
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>                                jfield_gdUtil := jself.jfield_gdUtil
                                _ = jfield_gdUtil
                                jfield_gameGlobals := jself.jfield_gameGlobals
                                _ = jfield_gameGlobals
                                jfield_hasPressed := jself.jfield_hasPressed
                                _ = jfield_hasPressed
                            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous38 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_gdExtensionGDNodes *GDExtensionGDNodes
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_19930 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous38(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous38 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous38)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous38(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous38(this *GD0SpecialAnimationConditionGDNodes_Anonymous38, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous38 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_gdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_19930 = "Condition nodeId=N85466 - 19930 type=PosX parameters=Ship,&amp;gt;,50,"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous38) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19930 := jself.jfield_CONDITION_AS_STRING_19930
                _ = jfield_CONDITION_AS_STRING_19930
                    jself.GDNode.ProcessStats()
                    var size int = jfield_globals.ShipGDGameLayerList.Size(); _ = size
                    var ShipGDGameLayer IGDGameLayer; _ = ShipGDGameLayer
                    var Ship IGDObject; _ = Ship
                    for index := int(0); index &lt; size; index++ {
                        ShipGDGameLayer = func() IGDGameLayer { value := any(jfield_globals.ShipGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
                        Ship = ShipGDGameLayer.GDGameLayer_().GdObject
                        if ShipGDGameLayer.GetXP() &gt; 50 {
                            return true
                        }
                    }
                    jself.GDNode.ProcessStatsE()
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous38) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19930 := jself.jfield_CONDITION_AS_STRING_19930
                _ = jfield_CONDITION_AS_STRING_19930
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous38) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19930 := jself.jfield_CONDITION_AS_STRING_19930
                _ = jfield_CONDITION_AS_STRING_19930
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_19930, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        if true {
                            panic(errors.New(fmt.Sprint()))
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return false
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous38) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19930 := jself.jfield_CONDITION_AS_STRING_19930
                _ = jfield_CONDITION_AS_STRING_19930
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous38) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19930 := jself.jfield_CONDITION_AS_STRING_19930
                _ = jfield_CONDITION_AS_STRING_19930
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous39 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_19973 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous39(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous39 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous39)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous39(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous39(this *GD0SpecialAnimationConditionGDNodes_Anonymous39, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous39 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_19973 = "Condition nodeId=N85509 - 19973 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_turnright_key),"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous39) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19973 := jself.jfield_CONDITION_AS_STRING_19973
                _ = jfield_CONDITION_AS_STRING_19973
                    jself.GDNode.ProcessStats()
                    jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_19973, jself, jself.CommonStrings.PROCESS)
                    jfield_globals.InputProcessorArray[Canvas_RIGHT] = NewGD0SpecialAnimationConditionGDNodes_Anonymous40(this, NewGDRGameInputProcessor())
                    var size int = InputFactory_GetInstance().MAX; _ = size
                    for index := int(0); index &lt; size; index++ {
                        if index != Canvas_RIGHT {
                            jfield_globals.UnmappedInputProcessorArray[index] = NewGD0SpecialAnimationConditionGDNodes_Anonymous41(this, NewGameInputProcessor())
                        }
                    }
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19973] = NewGDNode(19973)
                    return true
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous39) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19973 := jself.jfield_CONDITION_AS_STRING_19973
                _ = jfield_CONDITION_AS_STRING_19973
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous39) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19973 := jself.jfield_CONDITION_AS_STRING_19973
                _ = jfield_CONDITION_AS_STRING_19973
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_19973, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        tryControl1, tryResult1 = 1, jself.Process(); return
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return true
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous39) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19973 := jself.jfield_CONDITION_AS_STRING_19973
                _ = jfield_CONDITION_AS_STRING_19973
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous39) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19973 := jself.jfield_CONDITION_AS_STRING_19973
                _ = jfield_CONDITION_AS_STRING_19973
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDRGameInputProcessor() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous40 struct {
    GDRGameInputProcessor
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_hasPressed bool
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous40(outer *GD0SpecialAnimationConditionGDNodes, base *GDRGameInputProcessor) *GD0SpecialAnimationConditionGDNodes_Anonymous40 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous40)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous40(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous40(this *GD0SpecialAnimationConditionGDNodes_Anonymous40, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDRGameInputProcessor) *GD0SpecialAnimationConditionGDNodes_Anonymous40 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDRGameInputProcessor = *base
this.GDRGameInputProcessor.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_hasPressed = false
    return this
}

                    // throws Exception
                    func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous40) ProcessEvent(allbinaryLayerManager IAllBinaryLayerManager, gameKeyEvent *GameKeyEvent) {
allbinaryLayerManager = JavaDesktopDynamic(allbinaryLayerManager)

                        this := jself.Outer
                        _ = this
                        jfield_gdUtil := jself.jfield_gdUtil
                        _ = jfield_gdUtil
                        jfield_gameGlobals := jself.jfield_gameGlobals
                        _ = jfield_gameGlobals
                        jfield_globals := jself.jfield_globals
                        _ = jfield_globals
                        jfield_hasPressed := jself.jfield_hasPressed
                        _ = jfield_hasPressed
                            jself.ReleasedGameInputProcessor.ProcessEvent(allbinaryLayerManager, gameKeyEvent)
                            jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19987].Process()
                    }

                    // throws Exception
                    func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous40) ProcessReleasedEvent(allbinaryLayerManager IAllBinaryLayerManager, gameKeyEvent *GameKeyEvent) {
allbinaryLayerManager = JavaDesktopDynamic(allbinaryLayerManager)

                        this := jself.Outer
                        _ = this
                        jfield_gdUtil := jself.jfield_gdUtil
                        _ = jfield_gdUtil
                        jfield_gameGlobals := jself.jfield_gameGlobals
                        _ = jfield_gameGlobals
                        jfield_globals := jself.jfield_globals
                        _ = jfield_globals
                        jfield_hasPressed := jself.jfield_hasPressed
                        _ = jfield_hasPressed
                            jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_19987].ProcessReleased()
                            jself.ReleasedGameInputProcessor.ProcessReleasedEvent(allbinaryLayerManager, gameKeyEvent)
                    }

// Java anonymous class body: new GameInputProcessor() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous41 struct {
    GameInputProcessor
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_hasPressed bool
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous41(outer *GD0SpecialAnimationConditionGDNodes, base *GameInputProcessor) *GD0SpecialAnimationConditionGDNodes_Anonymous41 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous41)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous41(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous41(this *GD0SpecialAnimationConditionGDNodes_Anonymous41, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GameInputProcessor) *GD0SpecialAnimationConditionGDNodes_Anonymous41 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GameInputProcessor = *base
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_hasPressed = false
    return this
}

                            // throws Exception
                            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous41) ProcessEvent(allbinaryLayerManager IAllBinaryLayerManager, gameKeyEvent *GameKeyEvent) {
allbinaryLayerManager = JavaDesktopDynamic(allbinaryLayerManager)

                                this := jself.Outer
                                _ = this
                                jfield_gdUtil := jself.jfield_gdUtil
                                _ = jfield_gdUtil
                                jfield_gameGlobals := jself.jfield_gameGlobals
                                _ = jfield_gameGlobals
                                jfield_hasPressed := jself.jfield_hasPressed
                                _ = jfield_hasPressed
                            }

                            // throws Exception
                            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous41) ProcessReleasedEvent(allbinaryLayerManager IAllBinaryLayerManager, gameKeyEvent *GameKeyEvent) {
allbinaryLayerManager = JavaDesktopDynamic(allbinaryLayerManager)

                                this := jself.Outer
                                _ = this
                                jfield_gdUtil := jself.jfield_gdUtil
                                _ = jfield_gdUtil
                                jfield_gameGlobals := jself.jfield_gameGlobals
                                _ = jfield_gameGlobals
                                jfield_hasPressed := jself.jfield_hasPressed
                                _ = jfield_hasPressed
                            }

                            // throws Exception
                            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous41) Process(allbinaryLayerManager IAllBinaryLayerManager, keyAsInteger int) {
allbinaryLayerManager = JavaDesktopDynamic(allbinaryLayerManager)

                                this := jself.Outer
                                _ = this
                                jfield_gdUtil := jself.jfield_gdUtil
                                _ = jfield_gdUtil
                                jfield_gameGlobals := jself.jfield_gameGlobals
                                _ = jfield_gameGlobals
                                jfield_hasPressed := jself.jfield_hasPressed
                                _ = jfield_hasPressed
                            }

                            // throws Exception
                            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous41) ProcessReleased(allbinaryLayerManager IAllBinaryLayerManager, keyAsInteger int) {
allbinaryLayerManager = JavaDesktopDynamic(allbinaryLayerManager)

                                this := jself.Outer
                                _ = this
                                jfield_gdUtil := jself.jfield_gdUtil
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>                                _ = jfield_gdUtil
                                jfield_gameGlobals := jself.jfield_gameGlobals
                                _ = jfield_gameGlobals
                                jfield_hasPressed := jself.jfield_hasPressed
                                _ = jfield_hasPressed
                            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous42 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_gdExtensionGDNodes *GDExtensionGDNodes
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_19992 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous42(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous42 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous42)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous42(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous42(this *GD0SpecialAnimationConditionGDNodes_Anonymous42, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous42 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_gdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_19992 = "Condition nodeId=N85528 - 19992 type=PosX parameters=Ship,&lt;,this.gdUtil.SceneWindowWidth() - 50,"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous42) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19992 := jself.jfield_CONDITION_AS_STRING_19992
                _ = jfield_CONDITION_AS_STRING_19992
                    jself.GDNode.ProcessStats()
                    var size int = jfield_globals.ShipGDGameLayerList.Size(); _ = size
                    var ShipGDGameLayer IGDGameLayer; _ = ShipGDGameLayer
                    var Ship IGDObject; _ = Ship
                    for index := int(0); index &lt; size; index++ {
                        ShipGDGameLayer = func() IGDGameLayer { value := any(jfield_globals.ShipGDGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
                        Ship = ShipGDGameLayer.GDGameLayer_().GdObject
                        if ShipGDGameLayer.GetXP() &lt; jfield_gdUtil.SceneWindowWidth() - 50 {
                            return true
                        }
                    }
                    jself.GDNode.ProcessStatsE()
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous42) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19992 := jself.jfield_CONDITION_AS_STRING_19992
                _ = jfield_CONDITION_AS_STRING_19992
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous42) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19992 := jself.jfield_CONDITION_AS_STRING_19992
                _ = jfield_CONDITION_AS_STRING_19992
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_19992, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        if true {
                            panic(errors.New(fmt.Sprint()))
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return false
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous42) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19992 := jself.jfield_CONDITION_AS_STRING_19992
                _ = jfield_CONDITION_AS_STRING_19992
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous42) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_19992 := jself.jfield_CONDITION_AS_STRING_19992
                _ = jfield_CONDITION_AS_STRING_19992
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous43 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_20035 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous43(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous43 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous43)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous43(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous43(this *GD0SpecialAnimationConditionGDNodes_Anonymous43, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous43 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_20035 = "Condition nodeId=N85571 - 20035 type=KeyFromTextPressed parameters=,this.gdUtil.GlobalVariableString(this.gameGlobals.player_hold_num0_key),"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous43) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20035 := jself.jfield_CONDITION_AS_STRING_20035
                _ = jfield_CONDITION_AS_STRING_20035
                    jself.GDNode.ProcessStats()
                    jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_20035, jself, jself.CommonStrings.PROCESS)
                    jfield_globals.InputProcessorArray[Canvas_KEY_NUM0] = NewGD0SpecialAnimationConditionGDNodes_Anonymous44(this, NewGDRGameInputProcessor())
                    var size int = InputFactory_GetInstance().MAX; _ = size
                    for index := int(0); index &lt; size; index++ {
                        if index != Canvas_KEY_NUM0 {
                            jfield_globals.UnmappedInputProcessorArray[index] = NewGD0SpecialAnimationConditionGDNodes_Anonymous45(this, NewGameInputProcessor())
                        }
                    }
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_20035] = NewGDNode(20035)
                    return true
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous43) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20035 := jself.jfield_CONDITION_AS_STRING_20035
                _ = jfield_CONDITION_AS_STRING_20035
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous43) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20035 := jself.jfield_CONDITION_AS_STRING_20035
                _ = jfield_CONDITION_AS_STRING_20035
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_20035, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        tryControl1, tryResult1 = 1, jself.Process(); return
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return true
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous43) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20035 := jself.jfield_CONDITION_AS_STRING_20035
                _ = jfield_CONDITION_AS_STRING_20035
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous43) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20035 := jself.jfield_CONDITION_AS_STRING_20035
                _ = jfield_CONDITION_AS_STRING_20035
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDRGameInputProcessor() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous44 struct {
    GDRGameInputProcessor
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_hasPressed bool
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous44(outer *GD0SpecialAnimationConditionGDNodes, base *GDRGameInputProcessor) *GD0SpecialAnimationConditionGDNodes_Anonymous44 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous44)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous44(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous44(this *GD0SpecialAnimationConditionGDNodes_Anonymous44, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDRGameInputProcessor) *GD0SpecialAnimationConditionGDNodes_Anonymous44 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDRGameInputProcessor = *base
this.GDRGameInputProcessor.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_hasPressed = false
    return this
}

                    // throws Exception
                    func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous44) ProcessEvent(allbinaryLayerManager IAllBinaryLayerManager, gameKeyEvent *GameKeyEvent) {
allbinaryLayerManager = JavaDesktopDynamic(allbinaryLayerManager)

                        this := jself.Outer
                        _ = this
                        jfield_gdUtil := jself.jfield_gdUtil
                        _ = jfield_gdUtil
                        jfield_gameGlobals := jself.jfield_gameGlobals
                        _ = jfield_gameGlobals
                        jfield_globals := jself.jfield_globals
                        _ = jfield_globals
                        jfield_hasPressed := jself.jfield_hasPressed
                        _ = jfield_hasPressed
                            jself.ReleasedGameInputProcessor.ProcessEvent(allbinaryLayerManager, gameKeyEvent)
                            jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_20049].Process()
                    }

                    // throws Exception
                    func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous44) ProcessReleasedEvent(allbinaryLayerManager IAllBinaryLayerManager, gameKeyEvent *GameKeyEvent) {
allbinaryLayerManager = JavaDesktopDynamic(allbinaryLayerManager)

                        this := jself.Outer
                        _ = this
                        jfield_gdUtil := jself.jfield_gdUtil
                        _ = jfield_gdUtil
                        jfield_gameGlobals := jself.jfield_gameGlobals
                        _ = jfield_gameGlobals
                        jfield_globals := jself.jfield_globals
                        _ = jfield_globals
                        jfield_hasPressed := jself.jfield_hasPressed
                        _ = jfield_hasPressed
                            jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_20049].ProcessReleased()
                            jself.ReleasedGameInputProcessor.ProcessReleasedEvent(allbinaryLayerManager, gameKeyEvent)
                    }

// Java anonymous class body: new GameInputProcessor() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous45 struct {
    GameInputProcessor
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_hasPressed bool
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous45(outer *GD0SpecialAnimationConditionGDNodes, base *GameInputProcessor) *GD0SpecialAnimationConditionGDNodes_Anonymous45 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous45)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous45(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous45(this *GD0SpecialAnimationConditionGDNodes_Anonymous45, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GameInputProcessor) *GD0SpecialAnimationConditionGDNodes_Anonymous45 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GameInputProcessor = *base
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_hasPressed = false
    return this
}

                            // throws Exception
                            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous45) ProcessEvent(allbinaryLayerManager IAllBinaryLayerManager, gameKeyEvent *GameKeyEvent) {
allbinaryLayerManager = JavaDesktopDynamic(allbinaryLayerManager)

                                this := jself.Outer
                                _ = this
                                jfield_gdUtil := jself.jfield_gdUtil
                                _ = jfield_gdUtil
                                jfield_gameGlobals := jself.jfield_gameGlobals
                                _ = jfield_gameGlobals
                                jfield_hasPressed := jself.jfield_hasPressed
                                _ = jfield_hasPressed
                            }

                            // throws Exception
                            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous45) ProcessReleasedEvent(allbinaryLayerManager IAllBinaryLayerManager, gameKeyEvent *GameKeyEvent) {
allbinaryLayerManager = JavaDesktopDynamic(allbinaryLayerManager)

                                this := jself.Outer
                                _ = this
                                jfield_gdUtil := jself.jfield_gdUtil
                                _ = jfield_gdUtil
                                jfield_gameGlobals := jself.jfield_gameGlobals
                                _ = jfield_gameGlobals
                                jfield_hasPressed := jself.jfield_hasPressed
                                _ = jfield_hasPressed
                            }

                            // throws Exception
                            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous45) Process(allbinaryLayerManager IAllBinaryLayerManager, keyAsInteger int) {
allbinaryLayerManager = JavaDesktopDynamic(allbinaryLayerManager)

                                this := jself.Outer
                                _ = this
                                jfield_gdUtil := jself.jfield_gdUtil
                                _ = jfield_gdUtil
                                jfield_gameGlobals := jself.jfield_gameGlobals
                                _ = jfield_gameGlobals
                                jfield_hasPressed := jself.jfield_hasPressed
                                _ = jfield_hasPressed
                            }

                            // throws Exception
                            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous45) ProcessReleased(allbinaryLayerManager IAllBinaryLayerManager, keyAsInteger int) {
allbinaryLayerManager = JavaDesktopDynamic(allbinaryLayerManager)

                                this := jself.Outer
                                _ = this
                                jfield_gdUtil := jself.jfield_gdUtil
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>                                _ = jfield_gdUtil
                                jfield_gameGlobals := jself.jfield_gameGlobals
                                _ = jfield_gameGlobals
                                jfield_hasPressed := jself.jfield_hasPressed
                                _ = jfield_hasPressed
                            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous46 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_groupLayerManagerListener *GroupLayerManagerListener
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_20054 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous46(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous46 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous46)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous46(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous46(this *GD0SpecialAnimationConditionGDNodes_Anonymous46, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous46 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_groupLayerManagerListener = GroupLayerManagerListener_GetInstance()
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_20054 = "Condition nodeId=N85590 - 20054 type=NbObjet parameters=Bullet,&lt;,1,"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous46) Process() bool {
                this := jself.Outer
                _ = this
                jfield_groupLayerManagerListener := jself.jfield_groupLayerManagerListener
                _ = jfield_groupLayerManagerListener
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20054 := jself.jfield_CONDITION_AS_STRING_20054
                _ = jfield_CONDITION_AS_STRING_20054
                    jself.GDNode.ProcessStats()
                    var result bool = jself.ProcessC(); _ = result
                    jself.GDNode.ProcessStatsE()
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous46) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_groupLayerManagerListener := jself.jfield_groupLayerManagerListener
                _ = jfield_groupLayerManagerListener
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20054 := jself.jfield_CONDITION_AS_STRING_20054
                _ = jfield_CONDITION_AS_STRING_20054
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous46) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_groupLayerManagerListener := jself.jfield_groupLayerManagerListener
                _ = jfield_groupLayerManagerListener
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20054 := jself.jfield_CONDITION_AS_STRING_20054
                _ = jfield_CONDITION_AS_STRING_20054
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_20054, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        tryControl1, tryResult1 = 1, jself.Process(); return
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return true
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous46) ProcessC() bool {
                this := jself.Outer
                _ = this
                jfield_groupLayerManagerListener := jself.jfield_groupLayerManagerListener
                _ = jfield_groupLayerManagerListener
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20054 := jself.jfield_CONDITION_AS_STRING_20054
                _ = jfield_CONDITION_AS_STRING_20054
                    var size int = jfield_groupLayerManagerListener.GetGroupSize(jfield_globals.BulletGroupInterface); _ = size
                    if size &lt; 1 {
                        return true
                    } else {
                        return false
                    }
                panic("unreachable")
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous46) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_groupLayerManagerListener := jself.jfield_groupLayerManagerListener
                _ = jfield_groupLayerManagerListener
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20054 := jself.jfield_CONDITION_AS_STRING_20054
                _ = jfield_CONDITION_AS_STRING_20054
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous46) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_groupLayerManagerListener := jself.jfield_groupLayerManagerListener
                _ = jfield_groupLayerManagerListener
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20054 := jself.jfield_CONDITION_AS_STRING_20054
                _ = jfield_CONDITION_AS_STRING_20054
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous47 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_20149 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous47(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous47 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous47)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous47(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous47(this *GD0SpecialAnimationConditionGDNodes_Anonymous47, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous47 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_20149 = "Condition nodeId=N85685 - 20149 type=CollisionNP parameters=Bullet,Enemy,,,"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous47) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20149 := jself.jfield_CONDITION_AS_STRING_20149
                _ = jfield_CONDITION_AS_STRING_20149
                    jself.GDNode.ProcessStats()
                    var result bool = false; _ = result
                    var gdGameLayerList2 IBasicArrayList = jfield_globals.BulletGDGameLayerList; _ = gdGameLayerList2
                    var EnemySize3 int = jfield_globals.EnemyGDGameLayerListOfList.Size(); _ = EnemySize3
                    for EnemyIndex3 := int(0); EnemyIndex3 &lt; EnemySize3; EnemyIndex3++ {
                        var gdGameLayerList IBasicArrayList = (func() IBasicArrayList { value := any(jfield_globals.EnemyGDGameLayerListOfList.Get(EnemyIndex3)); if value == nil { var zero IBasicArrayList; return zero }; return value.(IBasicArrayList) }()); _ = gdGameLayerList
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>                        var index2 int = 0; _ = index2
                        for index2 &lt; gdGameLayerList2.Size() {
                            var initialSize2 int = gdGameLayerList2.Size(); _ = initialSize2
                            var gameLayer2 IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList2.Get(index2)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer2
                            var index int = 0; _ = index
                            for index &lt; gdGameLayerList.Size() {
                                var initialSize int = gdGameLayerList.Size(); _ = initialSize
                                var gameLayer IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer
                                if gameLayer2.GetCollidableInferface().IsCollision(gameLayer2, gameLayer) {
                                    if gameLayer2.IsDestroyed() {
                                        jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_20149 + " Collision not allowed is already destroyed", jself, jself.CommonStrings.PROCESS)
                                        return result
                                    }
                                    jfield_gameGlobals.TempGameLayerArray[0] = gameLayer2
                                    jfield_gameGlobals.TempGameLayerArray[1] = gameLayer
                                    jfield_gameGlobals.TempGameLayerArray[9] = gameLayer2
                                    jfield_gameGlobals.TempGameLayerArray[25] = gameLayer
                                    result = true
                                }
                                if initialSize &gt; gdGameLayerList.Size() {
                                    index--
                                }
                                index++
                            }
                            if initialSize2 &gt; gdGameLayerList2.Size() {
                                index2--
                            }
                            index2++
                        }
                    }
                    jself.GDNode.ProcessStatsE()
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous47) ProcessIndex(index3 int) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20149 := jself.jfield_CONDITION_AS_STRING_20149
                _ = jfield_CONDITION_AS_STRING_20149
                    jself.GDNode.ProcessStats()
                    var result bool = false; _ = result
                    var gdGameLayerList2 IBasicArrayList = jfield_globals.BulletGDGameLayerList; _ = gdGameLayerList2
                    var EnemySize3 int = jfield_globals.EnemyGDGameLayerListOfList.Size(); _ = EnemySize3
                    for EnemyIndex3 := int(0); EnemyIndex3 &lt; EnemySize3; EnemyIndex3++ {
                        var gdGameLayerList IBasicArrayList = (func() IBasicArrayList { value := any(jfield_globals.EnemyGDGameLayerListOfList.Get(EnemyIndex3)); if value == nil { var zero IBasicArrayList; return zero }; return value.(IBasicArrayList) }()); _ = gdGameLayerList
                        var gameLayer2 IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList2.Get(index3)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer2
                        var index int = 0; _ = index
                        for index &lt; gdGameLayerList.Size() {
                            var initialSize int = gdGameLayerList.Size(); _ = initialSize
                            var gameLayer IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer
                            if gameLayer2.GetCollidableInferface().IsCollision(gameLayer2, gameLayer) {
                                if gameLayer2.IsDestroyed() {
                                    jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_20149 + " Collision not allowed is already destroyed", jself, jself.CommonStrings.PROCESS)
                                    return result
                                }
                                jfield_gameGlobals.TempGameLayerArray[0] = gameLayer2
                                jfield_gameGlobals.TempGameLayerArray[1] = gameLayer
                                jfield_gameGlobals.TempGameLayerArray[9] = gameLayer2
                                jfield_gameGlobals.TempGameLayerArray[25] = gameLayer
                                result = true
                            }
                            if initialSize &gt; gdGameLayerList.Size() {
                                index--
                            }
                            index++
                        }
                    }
                    jself.GDNode.ProcessStatsE()
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous47) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20149 := jself.jfield_CONDITION_AS_STRING_20149
                _ = jfield_CONDITION_AS_STRING_20149
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous47) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20149 := jself.jfield_CONDITION_AS_STRING_20149
                _ = jfield_CONDITION_AS_STRING_20149
                    var result bool = false; _ = result
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_20149, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        var BulletGDGameLayerList IBasicArrayList = jfield_globals.BulletGDGameLayerList; _ = BulletGDGameLayerList
                        if BulletGDGameLayerList.Size() == 0 {
                            tryControl1, tryResult1 = 1, false; return
                        }
                        var BulletGDGameLayer IGDGameLayer = func() IGDGameLayer { value := any(BulletGDGameLayerList.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = BulletGDGameLayer
                        var gdLocal_Bullet *GD0GDObjectsFactory_Bullet = func() *GD0GDObjectsFactory_Bullet { value := any(BulletGDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero *GD0GDObjectsFactory_Bullet; return zero }; return value.(*GD0GDObjectsFactory_Bullet) }(); _ = gdLocal_Bullet
                        var sizeG25 int = jfield_globals.EnemyGDGameLayerListOfList.Size(); _ = sizeG25
                        for indexG25 := int(0); indexG25 &lt; sizeG25; indexG25++ {
                            var EnemyGDGameLayerList25 IBasicArrayList = func() IBasicArrayList { value := any(jfield_globals.EnemyGDGameLayerListOfList.Get(indexG25)); if value == nil { var zero IBasicArrayList; return zero }; return value.(IBasicArrayList) }(); _ = EnemyGDGameLayerList25
                            if EnemyGDGameLayerList25.Size() == 0 {
                                tryControl1, tryResult1 = 1, false; return
                            }
                            var EnemyGDGameLayer25 IGDGameLayer = func() IGDGameLayer { value := any(EnemyGDGameLayerList25.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = EnemyGDGameLayer25
                            var Enemy25 IGD0GDObjectsFactory_Enemy = func() IGD0GDObjectsFactory_Enemy { value := any(EnemyGDGameLayer25.GDGameLayer_().GdObject); if value == nil { var zero IGD0GDObjectsFactory_Enemy; return zero }; return value.(IGD0GDObjectsFactory_Enemy) }(); _ = Enemy25
                            if EnemyGDGameLayer25.GetCollidableInferface().IsCollision(EnemyGDGameLayer25, BulletGDGameLayer) {
                                if EnemyGDGameLayer25.IsDestroyed() {
                                    jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_20149 + " GD Collision not allowed is already destroyed", jself, jself.CommonStrings.PROCESS)
                                    tryControl1, tryResult1 = 1, result; return
                                }
                                gameLayerArray[9] = BulletGDGameLayer
                                gameLayerArray[25] = EnemyGDGameLayer25
                                result = true
                            }
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return result
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous47) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20149 := jself.jfield_CONDITION_AS_STRING_20149
</xsl:text>
</xsl:template>

<xsl:template name="fragment33">
<xsl:text>                _ = jfield_CONDITION_AS_STRING_20149
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous47) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20149 := jself.jfield_CONDITION_AS_STRING_20149
                _ = jfield_CONDITION_AS_STRING_20149
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous48 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_20263 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous48(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous48 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous48)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous48(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous48(this *GD0SpecialAnimationConditionGDNodes_Anonymous48, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous48 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_20263 = "Condition nodeId=N85799 - 20263 type=CollisionNP parameters=Bullet,Bomb,,,"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous48) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20263 := jself.jfield_CONDITION_AS_STRING_20263
                _ = jfield_CONDITION_AS_STRING_20263
                    jself.GDNode.ProcessStats()
                    var result bool = false; _ = result
                    var gdGameLayerList2 IBasicArrayList = jfield_globals.BulletGDGameLayerList; _ = gdGameLayerList2
                    var gdGameLayerList IBasicArrayList = jfield_globals.BombGDGameLayerList; _ = gdGameLayerList
                    var index2 int = 0; _ = index2
                    for index2 &lt; gdGameLayerList2.Size() {
                        var initialSize2 int = gdGameLayerList2.Size(); _ = initialSize2
                        var gameLayer2 IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList2.Get(index2)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer2
                        var index int = 0; _ = index
                        for index &lt; gdGameLayerList.Size() {
                            var initialSize int = gdGameLayerList.Size(); _ = initialSize
                            var gameLayer IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer
                            if gameLayer2.GetCollidableInferface().IsCollision(gameLayer2, gameLayer) {
                                if gameLayer2.IsDestroyed() {
                                    jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_20263 + " Collision not allowed is already destroyed", jself, jself.CommonStrings.PROCESS)
                                    return result
                                }
                                jfield_gameGlobals.TempGameLayerArray[0] = gameLayer2
                                jfield_gameGlobals.TempGameLayerArray[1] = gameLayer
                                jfield_gameGlobals.TempGameLayerArray[9] = gameLayer2
                                jfield_gameGlobals.TempGameLayerArray[41] = gameLayer
                                result = true
                            }
                            if initialSize &gt; gdGameLayerList.Size() {
                                index--
                            }
                            index++
                        }
                        if initialSize2 &gt; gdGameLayerList2.Size() {
                            index2--
                        }
                        index2++
                    }
                    jself.GDNode.ProcessStatsE()
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous48) ProcessIndex(index3 int) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20263 := jself.jfield_CONDITION_AS_STRING_20263
                _ = jfield_CONDITION_AS_STRING_20263
                    jself.GDNode.ProcessStats()
                    var result bool = false; _ = result
                    var gdGameLayerList2 IBasicArrayList = jfield_globals.BulletGDGameLayerList; _ = gdGameLayerList2
                    var gdGameLayerList IBasicArrayList = jfield_globals.BombGDGameLayerList; _ = gdGameLayerList
                    var gameLayer2 IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList2.Get(index3)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer2
                    var index int = 0; _ = index
                    for index &lt; gdGameLayerList.Size() {
                        var initialSize int = gdGameLayerList.Size(); _ = initialSize
                        var gameLayer IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer
                        if gameLayer2.GetCollidableInferface().IsCollision(gameLayer2, gameLayer) {
                            if gameLayer2.IsDestroyed() {
                                jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_20263 + " Collision not allowed is already destroyed", jself, jself.CommonStrings.PROCESS)
                                return result
                            }
                            jfield_gameGlobals.TempGameLayerArray[0] = gameLayer2
                            jfield_gameGlobals.TempGameLayerArray[1] = gameLayer
                            jfield_gameGlobals.TempGameLayerArray[9] = gameLayer2
                            jfield_gameGlobals.TempGameLayerArray[41] = gameLayer
                            result = true
                        }
                        if initialSize &gt; gdGameLayerList.Size() {
                            index--
                        }
                        index++
                    }
                    jself.GDNode.ProcessStatsE()
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous48) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20263 := jself.jfield_CONDITION_AS_STRING_20263
                _ = jfield_CONDITION_AS_STRING_20263
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous48) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20263 := jself.jfield_CONDITION_AS_STRING_20263
                _ = jfield_CONDITION_AS_STRING_20263
                    var result bool = false; _ = result
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_20263, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        var BulletGDGameLayerList IBasicArrayList = jfield_globals.BulletGDGameLayerList; _ = BulletGDGameLayerList
                        if BulletGDGameLayerList.Size() == 0 {
                            tryControl1, tryResult1 = 1, false; return
                        }
                        var BulletGDGameLayer IGDGameLayer = func() IGDGameLayer { value := any(BulletGDGameLayerList.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = BulletGDGameLayer
                        var gdLocal_Bullet *GD0GDObjectsFactory_Bullet = func() *GD0GDObjectsFactory_Bullet { value := any(BulletGDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero *GD0GDObjectsFactory_Bullet; return zero }; return value.(*GD0GDObjectsFactory_Bullet) }(); _ = gdLocal_Bullet
                        var BombGDGameLayerList IBasicArrayList = jfield_globals.BombGDGameLayerList; _ = BombGDGameLayerList
</xsl:text>
</xsl:template>

<xsl:template name="fragment34">
<xsl:text>                        if BombGDGameLayerList.Size() == 0 {
                            tryControl1, tryResult1 = 1, false; return
                        }
                        var BombGDGameLayer25 IGDGameLayer = func() IGDGameLayer { value := any(BombGDGameLayerList.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = BombGDGameLayer25
                        var Bomb25 *Bomb = func() *Bomb { value := any(BombGDGameLayer25.GDGameLayer_().GdObject); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb25
                        if BombGDGameLayer25.GetCollidableInferface().IsCollision(BombGDGameLayer25, BulletGDGameLayer) {
                            if BombGDGameLayer25.IsDestroyed() {
                                jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_20263 + " GD Collision not allowed is already destroyed", jself, jself.CommonStrings.PROCESS)
                                tryControl1, tryResult1 = 1, result; return
                            }
                            gameLayerArray[9] = BulletGDGameLayer
                            gameLayerArray[41] = BombGDGameLayer25
                            result = true
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return result
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous48) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20263 := jself.jfield_CONDITION_AS_STRING_20263
                _ = jfield_CONDITION_AS_STRING_20263
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous48) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20263 := jself.jfield_CONDITION_AS_STRING_20263
                _ = jfield_CONDITION_AS_STRING_20263
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous49 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_20359 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous49(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous49 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous49)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous49(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous49(this *GD0SpecialAnimationConditionGDNodes_Anonymous49, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous49 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_20359 = "Condition nodeId=N85895 - 20359 type=CollisionNP parameters=Bullet,Base,,,"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous49) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20359 := jself.jfield_CONDITION_AS_STRING_20359
                _ = jfield_CONDITION_AS_STRING_20359
                    jself.GDNode.ProcessStats()
                    var result bool = false; _ = result
                    var gdGameLayerList2 IBasicArrayList = jfield_globals.BulletGDGameLayerList; _ = gdGameLayerList2
                    var gdGameLayerList IBasicArrayList = jfield_globals.BaseGDGameLayerList; _ = gdGameLayerList
                    var index2 int = 0; _ = index2
                    for index2 &lt; gdGameLayerList2.Size() {
                        var initialSize2 int = gdGameLayerList2.Size(); _ = initialSize2
                        var gameLayer2 IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList2.Get(index2)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer2
                        var index int = 0; _ = index
                        for index &lt; gdGameLayerList.Size() {
                            var initialSize int = gdGameLayerList.Size(); _ = initialSize
                            var gameLayer IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer
                            if gameLayer2.GetCollidableInferface().IsCollision(gameLayer2, gameLayer) {
                                if gameLayer2.IsDestroyed() {
                                    jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_20359 + " Collision not allowed is already destroyed", jself, jself.CommonStrings.PROCESS)
                                    return result
                                }
                                jfield_gameGlobals.TempGameLayerArray[0] = gameLayer2
                                jfield_gameGlobals.TempGameLayerArray[1] = gameLayer
                                jfield_gameGlobals.TempGameLayerArray[9] = gameLayer2
                                jfield_gameGlobals.TempGameLayerArray[44] = gameLayer
                                result = true
                            }
                            if initialSize &gt; gdGameLayerList.Size() {
                                index--
                            }
                            index++
                        }
                        if initialSize2 &gt; gdGameLayerList2.Size() {
                            index2--
                        }
                        index2++
                    }
                    jself.GDNode.ProcessStatsE()
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous49) ProcessIndex(index3 int) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20359 := jself.jfield_CONDITION_AS_STRING_20359
                _ = jfield_CONDITION_AS_STRING_20359
                    jself.GDNode.ProcessStats()
                    var result bool = false; _ = result
                    var gdGameLayerList2 IBasicArrayList = jfield_globals.BulletGDGameLayerList; _ = gdGameLayerList2
                    var gdGameLayerList IBasicArrayList = jfield_globals.BaseGDGameLayerList; _ = gdGameLayerList
                    var gameLayer2 IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList2.Get(index3)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer2
                    var index int = 0; _ = index
                    for index &lt; gdGameLayerList.Size() {
                        var initialSize int = gdGameLayerList.Size(); _ = initialSize
                        var gameLayer IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer
                        if gameLayer2.GetCollidableInferface().IsCollision(gameLayer2, gameLayer) {
                            if gameLayer2.IsDestroyed() {
                                jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_20359 + " Collision not allowed is already destroyed", jself, jself.CommonStrings.PROCESS)
                                return result
                            }
                            jfield_gameGlobals.TempGameLayerArray[0] = gameLayer2
                            jfield_gameGlobals.TempGameLayerArray[1] = gameLayer
                            jfield_gameGlobals.TempGameLayerArray[9] = gameLayer2
                            jfield_gameGlobals.TempGameLayerArray[44] = gameLayer
                            result = true
                        }
                        if initialSize &gt; gdGameLayerList.Size() {
                            index--
                        }
                        index++
                    }
                    jself.GDNode.ProcessStatsE()
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous49) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20359 := jself.jfield_CONDITION_AS_STRING_20359
                _ = jfield_CONDITION_AS_STRING_20359
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
</xsl:text>
</xsl:template>

<xsl:template name="fragment35">
<xsl:text>            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous49) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20359 := jself.jfield_CONDITION_AS_STRING_20359
                _ = jfield_CONDITION_AS_STRING_20359
                    var result bool = false; _ = result
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_20359, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        var BulletGDGameLayerList IBasicArrayList = jfield_globals.BulletGDGameLayerList; _ = BulletGDGameLayerList
                        if BulletGDGameLayerList.Size() == 0 {
                            tryControl1, tryResult1 = 1, false; return
                        }
                        var BulletGDGameLayer IGDGameLayer = func() IGDGameLayer { value := any(BulletGDGameLayerList.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = BulletGDGameLayer
                        var gdLocal_Bullet *GD0GDObjectsFactory_Bullet = func() *GD0GDObjectsFactory_Bullet { value := any(BulletGDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero *GD0GDObjectsFactory_Bullet; return zero }; return value.(*GD0GDObjectsFactory_Bullet) }(); _ = gdLocal_Bullet
                        var BaseGDGameLayerList IBasicArrayList = jfield_globals.BaseGDGameLayerList; _ = BaseGDGameLayerList
                        if BaseGDGameLayerList.Size() == 0 {
                            tryControl1, tryResult1 = 1, false; return
                        }
                        var BaseGDGameLayer25 IGDGameLayer = func() IGDGameLayer { value := any(BaseGDGameLayerList.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = BaseGDGameLayer25
                        var Base25 *Base = func() *Base { value := any(BaseGDGameLayer25.GDGameLayer_().GdObject); if value == nil { var zero *Base; return zero }; return value.(*Base) }(); _ = Base25
                        if BaseGDGameLayer25.GetCollidableInferface().IsCollision(BaseGDGameLayer25, BulletGDGameLayer) {
                            if BaseGDGameLayer25.IsDestroyed() {
                                jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_20359 + " GD Collision not allowed is already destroyed", jself, jself.CommonStrings.PROCESS)
                                tryControl1, tryResult1 = 1, result; return
                            }
                            gameLayerArray[9] = BulletGDGameLayer
                            gameLayerArray[44] = BaseGDGameLayer25
                            result = true
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return result
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous49) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20359 := jself.jfield_CONDITION_AS_STRING_20359
                _ = jfield_CONDITION_AS_STRING_20359
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous49) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20359 := jself.jfield_CONDITION_AS_STRING_20359
                _ = jfield_CONDITION_AS_STRING_20359
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous50 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_gdExtensionGDNodes *GDExtensionGDNodes
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_20460 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous50(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous50 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous50)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous50(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous50(this *GD0SpecialAnimationConditionGDNodes_Anonymous50, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous50 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_gdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_20460 = "Condition nodeId=N85996 - 20460 type=PosY parameters=Bullet,&lt;,-Bullet.Height(null),"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous50) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20460 := jself.jfield_CONDITION_AS_STRING_20460
                _ = jfield_CONDITION_AS_STRING_20460
                    jself.GDNode.ProcessStats()
                    jself.GDNode.ProcessStatsE()
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous50) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20460 := jself.jfield_CONDITION_AS_STRING_20460
                _ = jfield_CONDITION_AS_STRING_20460
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous50) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20460 := jself.jfield_CONDITION_AS_STRING_20460
                _ = jfield_CONDITION_AS_STRING_20460
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_20460, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        var BulletGDGameLayer IGDGameLayer = gameLayerArray[9]; _ = BulletGDGameLayer
                        var gdLocal_Bullet *GD0GDObjectsFactory_Bullet = func() *GD0GDObjectsFactory_Bullet { value := any(BulletGDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero *GD0GDObjectsFactory_Bullet; return zero }; return value.(*GD0GDObjectsFactory_Bullet) }(); _ = gdLocal_Bullet
                        if BulletGDGameLayer.GetYP() &lt; -gdLocal_Bullet.HeightValue(nil) {
                            tryControl1, tryResult1 = 1, true; return
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return false
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous50) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
</xsl:text>
</xsl:template>

<xsl:template name="fragment36">
<xsl:text>                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20460 := jself.jfield_CONDITION_AS_STRING_20460
                _ = jfield_CONDITION_AS_STRING_20460
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous50) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20460 := jself.jfield_CONDITION_AS_STRING_20460
                _ = jfield_CONDITION_AS_STRING_20460
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous51 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_gdExtensionGDNodes *GDExtensionGDNodes
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_20548 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous51(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous51 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous51)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous51(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous51(this *GD0SpecialAnimationConditionGDNodes_Anonymous51, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous51 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_gdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_20548 = "Condition nodeId=N86084 - 20548 type=PosY parameters=Bomb,&amp;gt;,this.gdUtil.SceneWindowHeight(),"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous51) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20548 := jself.jfield_CONDITION_AS_STRING_20548
                _ = jfield_CONDITION_AS_STRING_20548
                    jself.GDNode.ProcessStats()
                    jself.GDNode.ProcessStatsE()
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous51) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20548 := jself.jfield_CONDITION_AS_STRING_20548
                _ = jfield_CONDITION_AS_STRING_20548
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous51) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20548 := jself.jfield_CONDITION_AS_STRING_20548
                _ = jfield_CONDITION_AS_STRING_20548
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_20548, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        var BombGDGameLayer IGDGameLayer = gameLayerArray[16]; _ = BombGDGameLayer
                        var gdLocal_Bomb *Bomb = func() *Bomb { value := any(BombGDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = gdLocal_Bomb
                        if BombGDGameLayer.GetYP() &gt; jfield_gdUtil.SceneWindowHeight() {
                            tryControl1, tryResult1 = 1, true; return
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return false
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous51) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20548 := jself.jfield_CONDITION_AS_STRING_20548
                _ = jfield_CONDITION_AS_STRING_20548
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous51) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_gdExtensionGDNodes := jself.jfield_gdExtensionGDNodes
                _ = jfield_gdExtensionGDNodes
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20548 := jself.jfield_CONDITION_AS_STRING_20548
                _ = jfield_CONDITION_AS_STRING_20548
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous52 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_20608 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous52(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous52 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous52)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous52(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous52(this *GD0SpecialAnimationConditionGDNodes_Anonymous52, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous52 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_20608 = "Condition nodeId=N86144 - 20608 type=CollisionNP parameters=Bomb,Base,,,"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous52) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20608 := jself.jfield_CONDITION_AS_STRING_20608
                _ = jfield_CONDITION_AS_STRING_20608
                    jself.GDNode.ProcessStats()
                    var result bool = false; _ = result
                    var gdGameLayerList2 IBasicArrayList = jfield_globals.BombGDGameLayerList; _ = gdGameLayerList2
                    var gdGameLayerList IBasicArrayList = jfield_globals.BaseGDGameLayerList; _ = gdGameLayerList
                    var index2 int = 0; _ = index2
                    for index2 &lt; gdGameLayerList2.Size() {
                        var initialSize2 int = gdGameLayerList2.Size(); _ = initialSize2
</xsl:text>
</xsl:template>

<xsl:template name="fragment37">
<xsl:text>                        var gameLayer2 IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList2.Get(index2)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer2
                        var index int = 0; _ = index
                        for index &lt; gdGameLayerList.Size() {
                            var initialSize int = gdGameLayerList.Size(); _ = initialSize
                            var gameLayer IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer
                            if gameLayer2.GetCollidableInferface().IsCollision(gameLayer2, gameLayer) {
                                if gameLayer2.IsDestroyed() {
                                    jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_20608 + " Collision not allowed is already destroyed", jself, jself.CommonStrings.PROCESS)
                                    return result
                                }
                                jfield_gameGlobals.TempGameLayerArray[0] = gameLayer2
                                jfield_gameGlobals.TempGameLayerArray[1] = gameLayer
                                jfield_gameGlobals.TempGameLayerArray[16] = gameLayer2
                                jfield_gameGlobals.TempGameLayerArray[44] = gameLayer
                                result = true
                            }
                            if initialSize &gt; gdGameLayerList.Size() {
                                index--
                            }
                            index++
                        }
                        if initialSize2 &gt; gdGameLayerList2.Size() {
                            index2--
                        }
                        index2++
                    }
                    jself.GDNode.ProcessStatsE()
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous52) ProcessIndex(index3 int) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20608 := jself.jfield_CONDITION_AS_STRING_20608
                _ = jfield_CONDITION_AS_STRING_20608
                    jself.GDNode.ProcessStats()
                    var result bool = false; _ = result
                    var gdGameLayerList2 IBasicArrayList = jfield_globals.BombGDGameLayerList; _ = gdGameLayerList2
                    var gdGameLayerList IBasicArrayList = jfield_globals.BaseGDGameLayerList; _ = gdGameLayerList
                    var gameLayer2 IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList2.Get(index3)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer2
                    var index int = 0; _ = index
                    for index &lt; gdGameLayerList.Size() {
                        var initialSize int = gdGameLayerList.Size(); _ = initialSize
                        var gameLayer IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer
                        if gameLayer2.GetCollidableInferface().IsCollision(gameLayer2, gameLayer) {
                            if gameLayer2.IsDestroyed() {
                                jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_20608 + " Collision not allowed is already destroyed", jself, jself.CommonStrings.PROCESS)
                                return result
                            }
                            jfield_gameGlobals.TempGameLayerArray[0] = gameLayer2
                            jfield_gameGlobals.TempGameLayerArray[1] = gameLayer
                            jfield_gameGlobals.TempGameLayerArray[16] = gameLayer2
                            jfield_gameGlobals.TempGameLayerArray[44] = gameLayer
                            result = true
                        }
                        if initialSize &gt; gdGameLayerList.Size() {
                            index--
                        }
                        index++
                    }
                    jself.GDNode.ProcessStatsE()
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous52) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20608 := jself.jfield_CONDITION_AS_STRING_20608
                _ = jfield_CONDITION_AS_STRING_20608
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous52) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20608 := jself.jfield_CONDITION_AS_STRING_20608
                _ = jfield_CONDITION_AS_STRING_20608
                    var result bool = false; _ = result
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_20608, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        var BombGDGameLayerList IBasicArrayList = jfield_globals.BombGDGameLayerList; _ = BombGDGameLayerList
                        if BombGDGameLayerList.Size() == 0 {
                            tryControl1, tryResult1 = 1, false; return
                        }
                        var BombGDGameLayer IGDGameLayer = func() IGDGameLayer { value := any(BombGDGameLayerList.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = BombGDGameLayer
                        var gdLocal_Bomb *Bomb = func() *Bomb { value := any(BombGDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = gdLocal_Bomb
                        var BaseGDGameLayerList IBasicArrayList = jfield_globals.BaseGDGameLayerList; _ = BaseGDGameLayerList
                        if BaseGDGameLayerList.Size() == 0 {
                            tryControl1, tryResult1 = 1, false; return
                        }
                        var BaseGDGameLayer25 IGDGameLayer = func() IGDGameLayer { value := any(BaseGDGameLayerList.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = BaseGDGameLayer25
                        var Base25 *Base = func() *Base { value := any(BaseGDGameLayer25.GDGameLayer_().GdObject); if value == nil { var zero *Base; return zero }; return value.(*Base) }(); _ = Base25
                        if BaseGDGameLayer25.GetCollidableInferface().IsCollision(BaseGDGameLayer25, BombGDGameLayer) {
                            if BaseGDGameLayer25.IsDestroyed() {
                                jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_20608 + " GD Collision not allowed is already destroyed", jself, jself.CommonStrings.PROCESS)
                                tryControl1, tryResult1 = 1, result; return
                            }
                            gameLayerArray[16] = BombGDGameLayer
                            gameLayerArray[44] = BaseGDGameLayer25
                            result = true
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return result
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous52) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20608 := jself.jfield_CONDITION_AS_STRING_20608
                _ = jfield_CONDITION_AS_STRING_20608
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous52) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20608 := jself.jfield_CONDITION_AS_STRING_20608
                _ = jfield_CONDITION_AS_STRING_20608
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous53 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gameTickTimeDelayHelper *GameTickTimeDelayHelper
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_resources *GD0SpecialAnimationGDResources
    jfield_EVENT_AS_STRING_20722 string
    jfield_CONDITION_AS_STRING_20727 string
</xsl:text>
</xsl:template>

<xsl:template name="fragment38">
<xsl:text>}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous53(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous53 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous53)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous53(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous53(this *GD0SpecialAnimationConditionGDNodes_Anonymous53, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous53 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_resources = GD0SpecialAnimationGDResources_GetInstance()
    this.jfield_EVENT_AS_STRING_20722 = "Event - nodeId=N86258 - 20722 position=29 type=BuiltinCommonInstructions::Standard disable="
    this.jfield_CONDITION_AS_STRING_20727 = "Condition nodeId=N86263 - 20727 type=Timer parameters=,15,UFOTimer,"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous53) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gameTickTimeDelayHelper := jself.jfield_gameTickTimeDelayHelper
                _ = jfield_gameTickTimeDelayHelper
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_resources := jself.jfield_resources
                _ = jfield_resources
                jfield_EVENT_AS_STRING_20722 := jself.jfield_EVENT_AS_STRING_20722
                _ = jfield_EVENT_AS_STRING_20722
                jfield_CONDITION_AS_STRING_20727 := jself.jfield_CONDITION_AS_STRING_20727
                _ = jfield_CONDITION_AS_STRING_20727
                    jself.GDNode.ProcessStats()
                    jfield_globals.UFOTimerTimeDelayHelper.TimeDelayHelper_().Delay = (1000 * 15)
                    if jfield_globals.UFOTimerTimeDelayHelper.IsTime(jfield_gameTickTimeDelayHelper.StartTime) {
                        return true
                    } else {
                        return false
                    }
                panic("unreachable")
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous53) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gameTickTimeDelayHelper := jself.jfield_gameTickTimeDelayHelper
                _ = jfield_gameTickTimeDelayHelper
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_resources := jself.jfield_resources
                _ = jfield_resources
                jfield_EVENT_AS_STRING_20722 := jself.jfield_EVENT_AS_STRING_20722
                _ = jfield_EVENT_AS_STRING_20722
                jfield_CONDITION_AS_STRING_20727 := jself.jfield_CONDITION_AS_STRING_20727
                _ = jfield_CONDITION_AS_STRING_20727
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous53) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gameTickTimeDelayHelper := jself.jfield_gameTickTimeDelayHelper
                _ = jfield_gameTickTimeDelayHelper
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_resources := jself.jfield_resources
                _ = jfield_resources
                jfield_EVENT_AS_STRING_20722 := jself.jfield_EVENT_AS_STRING_20722
                _ = jfield_EVENT_AS_STRING_20722
                jfield_CONDITION_AS_STRING_20727 := jself.jfield_CONDITION_AS_STRING_20727
                _ = jfield_CONDITION_AS_STRING_20727
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_20727, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        tryControl1, tryResult1 = 1, jself.Process(); return
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return true
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous53) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gameTickTimeDelayHelper := jself.jfield_gameTickTimeDelayHelper
                _ = jfield_gameTickTimeDelayHelper
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_resources := jself.jfield_resources
                _ = jfield_resources
                jfield_EVENT_AS_STRING_20722 := jself.jfield_EVENT_AS_STRING_20722
                _ = jfield_EVENT_AS_STRING_20722
                jfield_CONDITION_AS_STRING_20727 := jself.jfield_CONDITION_AS_STRING_20727
                _ = jfield_CONDITION_AS_STRING_20727
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous53) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gameTickTimeDelayHelper := jself.jfield_gameTickTimeDelayHelper
                _ = jfield_gameTickTimeDelayHelper
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_resources := jself.jfield_resources
                _ = jfield_resources
                jfield_EVENT_AS_STRING_20722 := jself.jfield_EVENT_AS_STRING_20722
                _ = jfield_EVENT_AS_STRING_20722
                jfield_CONDITION_AS_STRING_20727 := jself.jfield_CONDITION_AS_STRING_20727
                _ = jfield_CONDITION_AS_STRING_20727
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous54 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_groupLayerManagerListener *GroupLayerManagerListener
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_20749 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous54(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous54 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous54)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous54(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous54(this *GD0SpecialAnimationConditionGDNodes_Anonymous54, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous54 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_groupLayerManagerListener = GroupLayerManagerListener_GetInstance()
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_20749 = "Condition nodeId=N86285 - 20749 type=NbObjet parameters=UFO,&lt;,1,"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous54) Process() bool {
                this := jself.Outer
                _ = this
                jfield_groupLayerManagerListener := jself.jfield_groupLayerManagerListener
                _ = jfield_groupLayerManagerListener
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20749 := jself.jfield_CONDITION_AS_STRING_20749
                _ = jfield_CONDITION_AS_STRING_20749
                    jself.GDNode.ProcessStats()
                    var result bool = jself.ProcessC(); _ = result
                    jself.GDNode.ProcessStatsE()
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous54) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_groupLayerManagerListener := jself.jfield_groupLayerManagerListener
                _ = jfield_groupLayerManagerListener
                jfield_gdUtil := jself.jfield_gdUtil
</xsl:text>
</xsl:template>

<xsl:template name="fragment39">
<xsl:text>                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20749 := jself.jfield_CONDITION_AS_STRING_20749
                _ = jfield_CONDITION_AS_STRING_20749
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous54) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_groupLayerManagerListener := jself.jfield_groupLayerManagerListener
                _ = jfield_groupLayerManagerListener
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20749 := jself.jfield_CONDITION_AS_STRING_20749
                _ = jfield_CONDITION_AS_STRING_20749
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_20749, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        tryControl1, tryResult1 = 1, jself.Process(); return
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return true
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous54) ProcessC() bool {
                this := jself.Outer
                _ = this
                jfield_groupLayerManagerListener := jself.jfield_groupLayerManagerListener
                _ = jfield_groupLayerManagerListener
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20749 := jself.jfield_CONDITION_AS_STRING_20749
                _ = jfield_CONDITION_AS_STRING_20749
                    var size int = jfield_groupLayerManagerListener.GetGroupSize(jfield_globals.UFOGroupInterface); _ = size
                    if size &lt; 1 {
                        return true
                    } else {
                        return false
                    }
                panic("unreachable")
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous54) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_groupLayerManagerListener := jself.jfield_groupLayerManagerListener
                _ = jfield_groupLayerManagerListener
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20749 := jself.jfield_CONDITION_AS_STRING_20749
                _ = jfield_CONDITION_AS_STRING_20749
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous54) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_groupLayerManagerListener := jself.jfield_groupLayerManagerListener
                _ = jfield_groupLayerManagerListener
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20749 := jself.jfield_CONDITION_AS_STRING_20749
                _ = jfield_CONDITION_AS_STRING_20749
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous55 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_CONDITION_AS_STRING_20833 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous55(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous55 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous55)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous55(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous55(this *GD0SpecialAnimationConditionGDNodes_Anonymous55, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous55 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_CONDITION_AS_STRING_20833 = "Condition nodeId=N86369 - 20833 type=SoundStopped parameters=,5,"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous55) Process() bool {
                this := jself.Outer
                _ = this
                jfield_CONDITION_AS_STRING_20833 := jself.jfield_CONDITION_AS_STRING_20833
                _ = jfield_CONDITION_AS_STRING_20833
                    jself.GDNode.ProcessStats()
                    return true
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous55) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_CONDITION_AS_STRING_20833 := jself.jfield_CONDITION_AS_STRING_20833
                _ = jfield_CONDITION_AS_STRING_20833
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous55) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_CONDITION_AS_STRING_20833 := jself.jfield_CONDITION_AS_STRING_20833
                _ = jfield_CONDITION_AS_STRING_20833
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_20833, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        tryControl1, tryResult1 = 1, jself.Process(); return
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return true
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous55) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_CONDITION_AS_STRING_20833 := jself.jfield_CONDITION_AS_STRING_20833
                _ = jfield_CONDITION_AS_STRING_20833
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous55) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_CONDITION_AS_STRING_20833 := jself.jfield_CONDITION_AS_STRING_20833
                _ = jfield_CONDITION_AS_STRING_20833
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous56 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_20882 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous56(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous56 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous56)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous56(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous56(this *GD0SpecialAnimationConditionGDNodes_Anonymous56, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous56 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_20882 = "Condition nodeId=N86418 - 20882 type=CollisionNP parameters=UFO,Bullet,,,"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous56) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
</xsl:text>
</xsl:template>

<xsl:template name="fragment40">
<xsl:text>                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20882 := jself.jfield_CONDITION_AS_STRING_20882
                _ = jfield_CONDITION_AS_STRING_20882
                    jself.GDNode.ProcessStats()
                    var result bool = false; _ = result
                    var gdGameLayerList2 IBasicArrayList = jfield_globals.UFOGDGameLayerList; _ = gdGameLayerList2
                    var gdGameLayerList IBasicArrayList = jfield_globals.BulletGDGameLayerList; _ = gdGameLayerList
                    var index2 int = 0; _ = index2
                    for index2 &lt; gdGameLayerList2.Size() {
                        var initialSize2 int = gdGameLayerList2.Size(); _ = initialSize2
                        var gameLayer2 IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList2.Get(index2)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer2
                        var index int = 0; _ = index
                        for index &lt; gdGameLayerList.Size() {
                            var initialSize int = gdGameLayerList.Size(); _ = initialSize
                            var gameLayer IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer
                            if gameLayer2.GetCollidableInferface().IsCollision(gameLayer2, gameLayer) {
                                if gameLayer2.IsDestroyed() {
                                    jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_20882 + " Collision not allowed is already destroyed", jself, jself.CommonStrings.PROCESS)
                                    return result
                                }
                                jfield_gameGlobals.TempGameLayerArray[0] = gameLayer2
                                jfield_gameGlobals.TempGameLayerArray[1] = gameLayer
                                jfield_gameGlobals.TempGameLayerArray[15] = gameLayer2
                                jfield_gameGlobals.TempGameLayerArray[34] = gameLayer
                                result = true
                            }
                            if initialSize &gt; gdGameLayerList.Size() {
                                index--
                            }
                            index++
                        }
                        if initialSize2 &gt; gdGameLayerList2.Size() {
                            index2--
                        }
                        index2++
                    }
                    jself.GDNode.ProcessStatsE()
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous56) ProcessIndex(index3 int) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20882 := jself.jfield_CONDITION_AS_STRING_20882
                _ = jfield_CONDITION_AS_STRING_20882
                    jself.GDNode.ProcessStats()
                    var result bool = false; _ = result
                    var gdGameLayerList2 IBasicArrayList = jfield_globals.UFOGDGameLayerList; _ = gdGameLayerList2
                    var gdGameLayerList IBasicArrayList = jfield_globals.BulletGDGameLayerList; _ = gdGameLayerList
                    var gameLayer2 IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList2.Get(index3)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer2
                    var index int = 0; _ = index
                    for index &lt; gdGameLayerList.Size() {
                        var initialSize int = gdGameLayerList.Size(); _ = initialSize
                        var gameLayer IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer
                        if gameLayer2.GetCollidableInferface().IsCollision(gameLayer2, gameLayer) {
                            if gameLayer2.IsDestroyed() {
                                jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_20882 + " Collision not allowed is already destroyed", jself, jself.CommonStrings.PROCESS)
                                return result
                            }
                            jfield_gameGlobals.TempGameLayerArray[0] = gameLayer2
                            jfield_gameGlobals.TempGameLayerArray[1] = gameLayer
                            jfield_gameGlobals.TempGameLayerArray[15] = gameLayer2
                            jfield_gameGlobals.TempGameLayerArray[34] = gameLayer
                            result = true
                        }
                        if initialSize &gt; gdGameLayerList.Size() {
                            index--
                        }
                        index++
                    }
                    jself.GDNode.ProcessStatsE()
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous56) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20882 := jself.jfield_CONDITION_AS_STRING_20882
                _ = jfield_CONDITION_AS_STRING_20882
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous56) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20882 := jself.jfield_CONDITION_AS_STRING_20882
                _ = jfield_CONDITION_AS_STRING_20882
                    var result bool = false; _ = result
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_20882, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        var BulletGDGameLayerList IBasicArrayList = jfield_globals.BulletGDGameLayerList; _ = BulletGDGameLayerList
                        if BulletGDGameLayerList.Size() == 0 {
                            tryControl1, tryResult1 = 1, false; return
                        }
                        var BulletGDGameLayer25 IGDGameLayer = func() IGDGameLayer { value := any(BulletGDGameLayerList.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = BulletGDGameLayer25
                        var Bullet25 *GD0GDObjectsFactory_Bullet = func() *GD0GDObjectsFactory_Bullet { value := any(BulletGDGameLayer25.GDGameLayer_().GdObject); if value == nil { var zero *GD0GDObjectsFactory_Bullet; return zero }; return value.(*GD0GDObjectsFactory_Bullet) }(); _ = Bullet25
                        var UFOGDGameLayerList IBasicArrayList = jfield_globals.UFOGDGameLayerList; _ = UFOGDGameLayerList
                        if UFOGDGameLayerList.Size() == 0 {
                            tryControl1, tryResult1 = 1, false; return
                        }
                        var UFOGDGameLayer IGDGameLayer = func() IGDGameLayer { value := any(UFOGDGameLayerList.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = UFOGDGameLayer
                        var gdLocal_UFO *UFO = func() *UFO { value := any(UFOGDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero *UFO; return zero }; return value.(*UFO) }(); _ = gdLocal_UFO
                        if BulletGDGameLayer25.GetCollidableInferface().IsCollision(BulletGDGameLayer25, UFOGDGameLayer) {
                            if BulletGDGameLayer25.IsDestroyed() {
                                jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_20882 + " GD Collision not allowed is already destroyed", jself, jself.CommonStrings.PROCESS)
                                tryControl1, tryResult1 = 1, result; return
                            }
                            gameLayerArray[15] = UFOGDGameLayer
                            gameLayerArray[34] = BulletGDGameLayer25
                            result = true
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return result
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous56) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20882 := jself.jfield_CONDITION_AS_STRING_20882
                _ = jfield_CONDITION_AS_STRING_20882
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous56) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
</xsl:text>
</xsl:template>

<xsl:template name="fragment41">
<xsl:text>                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_20882 := jself.jfield_CONDITION_AS_STRING_20882
                _ = jfield_CONDITION_AS_STRING_20882
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous57 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_groupLayerManagerListener *GroupLayerManagerListener
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_21019 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous57(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous57 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous57)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous57(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous57(this *GD0SpecialAnimationConditionGDNodes_Anonymous57, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous57 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_groupLayerManagerListener = GroupLayerManagerListener_GetInstance()
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_21019 = "Condition nodeId=N86555 - 21019 type=NbObjet parameters=Enemy,=,0,"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous57) Process() bool {
                this := jself.Outer
                _ = this
                jfield_groupLayerManagerListener := jself.jfield_groupLayerManagerListener
                _ = jfield_groupLayerManagerListener
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_21019 := jself.jfield_CONDITION_AS_STRING_21019
                _ = jfield_CONDITION_AS_STRING_21019
                    jself.GDNode.ProcessStats()
                    var result bool = jself.ProcessC(); _ = result
                    jself.GDNode.ProcessStatsE()
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous57) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_groupLayerManagerListener := jself.jfield_groupLayerManagerListener
                _ = jfield_groupLayerManagerListener
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_21019 := jself.jfield_CONDITION_AS_STRING_21019
                _ = jfield_CONDITION_AS_STRING_21019
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous57) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_groupLayerManagerListener := jself.jfield_groupLayerManagerListener
                _ = jfield_groupLayerManagerListener
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_21019 := jself.jfield_CONDITION_AS_STRING_21019
                _ = jfield_CONDITION_AS_STRING_21019
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_21019, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        tryControl1, tryResult1 = 1, jself.Process(); return
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return true
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous57) ProcessC() bool {
                this := jself.Outer
                _ = this
                jfield_groupLayerManagerListener := jself.jfield_groupLayerManagerListener
                _ = jfield_groupLayerManagerListener
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_21019 := jself.jfield_CONDITION_AS_STRING_21019
                _ = jfield_CONDITION_AS_STRING_21019
                    var size int = jfield_groupLayerManagerListener.GetGroupSize(jfield_globals.EnemyGroupInterface); _ = size
                    if size == 0 {
                        return true
                    } else {
                        return false
                    }
                panic("unreachable")
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous57) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_groupLayerManagerListener := jself.jfield_groupLayerManagerListener
                _ = jfield_groupLayerManagerListener
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_21019 := jself.jfield_CONDITION_AS_STRING_21019
                _ = jfield_CONDITION_AS_STRING_21019
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous57) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_groupLayerManagerListener := jself.jfield_groupLayerManagerListener
                _ = jfield_groupLayerManagerListener
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_21019 := jself.jfield_CONDITION_AS_STRING_21019
                _ = jfield_CONDITION_AS_STRING_21019
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous58 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_21177 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous58(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous58 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous58)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous58(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous58(this *GD0SpecialAnimationConditionGDNodes_Anonymous58, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous58 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_21177 = "Condition nodeId=N86713 - 21177 type=BuiltinCommonInstructions::Or parameters="
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous58) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_21177 := jself.jfield_CONDITION_AS_STRING_21177
                _ = jfield_CONDITION_AS_STRING_21177
                    jself.GDNode.ProcessStats()
                    var result bool = false; _ = result
                    if jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_21179].Process() {
                        result = true
                    }
                    if result {
                        jself.ProcessSub()
                        return result
                    }
                    if jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_21198].Process() {
                        result = true
                    }
                    if result {
                        jself.ProcessSub()
</xsl:text>
</xsl:template>

<xsl:template name="fragment42">
<xsl:text>                        return result
                    }
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous58) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_21177 := jself.jfield_CONDITION_AS_STRING_21177
                _ = jfield_CONDITION_AS_STRING_21177
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    if jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_21179].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                        jself.ProcessMotionSub(motionGestureEvent, lastMotionGestureInput)
                        return true
                    }
                    if jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_21198].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                        jself.ProcessMotionSub(motionGestureEvent, lastMotionGestureInput)
                        return true
                    }
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous58) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_21177 := jself.jfield_CONDITION_AS_STRING_21177
                _ = jfield_CONDITION_AS_STRING_21177
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_21179].ProcessGD(gameLayerArray) {
                        jself.ProcessArraySub(gameLayerArray)
                        return true
                    }
                    if jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_21198].ProcessGD(gameLayerArray) {
                        jself.ProcessArraySub(gameLayerArray)
                        return true
                    }
                    return false
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous58) ProcessSub() {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_21177 := jself.jfield_CONDITION_AS_STRING_21177
                _ = jfield_CONDITION_AS_STRING_21177
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_21224].Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous58) ProcessMotionSub(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_21177 := jself.jfield_CONDITION_AS_STRING_21177
                _ = jfield_CONDITION_AS_STRING_21177
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_21224].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous58) ProcessArraySub(gameLayerArray []IGDGameLayer) {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_21177 := jself.jfield_CONDITION_AS_STRING_21177
                _ = jfield_CONDITION_AS_STRING_21177
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_21224].ProcessGD(gameLayerArray)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous58) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_21177 := jself.jfield_CONDITION_AS_STRING_21177
                _ = jfield_CONDITION_AS_STRING_21177
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous58) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_21177 := jself.jfield_CONDITION_AS_STRING_21177
                _ = jfield_CONDITION_AS_STRING_21177
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous59 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_21179 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous59(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous59 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous59)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous59(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous59(this *GD0SpecialAnimationConditionGDNodes_Anonymous59, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous59 {
GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_21179 = "Condition nodeId=N86715 - 21179 type=CollisionNP parameters=Ship,Enemy,,,"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous59) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_21179 := jself.jfield_CONDITION_AS_STRING_21179
                _ = jfield_CONDITION_AS_STRING_21179
                    jself.GDNode.ProcessStats()
                    var result bool = false; _ = result
                    var gdGameLayerList2 IBasicArrayList = jfield_globals.ShipGDGameLayerList; _ = gdGameLayerList2
                    var EnemySize3 int = jfield_globals.EnemyGDGameLayerListOfList.Size(); _ = EnemySize3
                    for EnemyIndex3 := int(0); EnemyIndex3 &lt; EnemySize3; EnemyIndex3++ {
                        var gdGameLayerList IBasicArrayList = (func() IBasicArrayList { value := any(jfield_globals.EnemyGDGameLayerListOfList.Get(EnemyIndex3)); if value == nil { var zero IBasicArrayList; return zero }; return value.(IBasicArrayList) }()); _ = gdGameLayerList
                        var index2 int = 0; _ = index2
                        for index2 &lt; gdGameLayerList2.Size() {
                            var initialSize2 int = gdGameLayerList2.Size(); _ = initialSize2
                            var gameLayer2 IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList2.Get(index2)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer2
                            var index int = 0; _ = index
                            for index &lt; gdGameLayerList.Size() {
                                var initialSize int = gdGameLayerList.Size(); _ = initialSize
                                var gameLayer IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer
                                if gameLayer2.GetCollidableInferface().IsCollision(gameLayer2, gameLayer) {
                                    if gameLayer2.IsDestroyed() {
                                        jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_21179 + " Collision not allowed is already destroyed", jself, jself.CommonStrings.PROCESS)
                                        return result
                                    }
                                    jfield_gameGlobals.TempGameLayerArray[0] = gameLayer2
                                    jfield_gameGlobals.TempGameLayerArray[1] = gameLayer
                                    jfield_gameGlobals.TempGameLayerArray[7] = gameLayer2
                                    jfield_gameGlobals.TempGameLayerArray[25] = gameLayer
                                    result = true
                                }
</xsl:text>
</xsl:template>

<xsl:template name="fragment43">
<xsl:text>                                if initialSize &gt; gdGameLayerList.Size() {
                                    index--
                                }
                                index++
                            }
                            if initialSize2 &gt; gdGameLayerList2.Size() {
                                index2--
                            }
                            index2++
                        }
                    }
                    jself.GDNode.ProcessStatsE()
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous59) ProcessIndex(index3 int) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_21179 := jself.jfield_CONDITION_AS_STRING_21179
                _ = jfield_CONDITION_AS_STRING_21179
                    jself.GDNode.ProcessStats()
                    var result bool = false; _ = result
                    var gdGameLayerList2 IBasicArrayList = jfield_globals.ShipGDGameLayerList; _ = gdGameLayerList2
                    var EnemySize3 int = jfield_globals.EnemyGDGameLayerListOfList.Size(); _ = EnemySize3
                    for EnemyIndex3 := int(0); EnemyIndex3 &lt; EnemySize3; EnemyIndex3++ {
                        var gdGameLayerList IBasicArrayList = (func() IBasicArrayList { value := any(jfield_globals.EnemyGDGameLayerListOfList.Get(EnemyIndex3)); if value == nil { var zero IBasicArrayList; return zero }; return value.(IBasicArrayList) }()); _ = gdGameLayerList
                        var gameLayer2 IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList2.Get(index3)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer2
                        var index int = 0; _ = index
                        for index &lt; gdGameLayerList.Size() {
                            var initialSize int = gdGameLayerList.Size(); _ = initialSize
                            var gameLayer IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer
                            if gameLayer2.GetCollidableInferface().IsCollision(gameLayer2, gameLayer) {
                                if gameLayer2.IsDestroyed() {
                                    jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_21179 + " Collision not allowed is already destroyed", jself, jself.CommonStrings.PROCESS)
                                    return result
                                }
                                jfield_gameGlobals.TempGameLayerArray[0] = gameLayer2
                                jfield_gameGlobals.TempGameLayerArray[1] = gameLayer
                                jfield_gameGlobals.TempGameLayerArray[7] = gameLayer2
                                jfield_gameGlobals.TempGameLayerArray[25] = gameLayer
                                result = true
                            }
                            if initialSize &gt; gdGameLayerList.Size() {
                                index--
                            }
                            index++
                        }
                    }
                    jself.GDNode.ProcessStatsE()
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous59) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_21179 := jself.jfield_CONDITION_AS_STRING_21179
                _ = jfield_CONDITION_AS_STRING_21179
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous59) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_21179 := jself.jfield_CONDITION_AS_STRING_21179
                _ = jfield_CONDITION_AS_STRING_21179
                    var result bool = false; _ = result
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_21179, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        var ShipGDGameLayerList IBasicArrayList = jfield_globals.ShipGDGameLayerList; _ = ShipGDGameLayerList
                        if ShipGDGameLayerList.Size() == 0 {
                            tryControl1, tryResult1 = 1, false; return
                        }
                        var ShipGDGameLayer IGDGameLayer = func() IGDGameLayer { value := any(ShipGDGameLayerList.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = ShipGDGameLayer
                        var gdLocal_Ship *Ship = func() *Ship { value := any(ShipGDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero *Ship; return zero }; return value.(*Ship) }(); _ = gdLocal_Ship
                        var sizeG25 int = jfield_globals.EnemyGDGameLayerListOfList.Size(); _ = sizeG25
                        for indexG25 := int(0); indexG25 &lt; sizeG25; indexG25++ {
                            var EnemyGDGameLayerList25 IBasicArrayList = func() IBasicArrayList { value := any(jfield_globals.EnemyGDGameLayerListOfList.Get(indexG25)); if value == nil { var zero IBasicArrayList; return zero }; return value.(IBasicArrayList) }(); _ = EnemyGDGameLayerList25
                            if EnemyGDGameLayerList25.Size() == 0 {
                                tryControl1, tryResult1 = 1, false; return
                            }
                            var EnemyGDGameLayer25 IGDGameLayer = func() IGDGameLayer { value := any(EnemyGDGameLayerList25.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = EnemyGDGameLayer25
                            var Enemy25 IGD0GDObjectsFactory_Enemy = func() IGD0GDObjectsFactory_Enemy { value := any(EnemyGDGameLayer25.GDGameLayer_().GdObject); if value == nil { var zero IGD0GDObjectsFactory_Enemy; return zero }; return value.(IGD0GDObjectsFactory_Enemy) }(); _ = Enemy25
                            if EnemyGDGameLayer25.GetCollidableInferface().IsCollision(EnemyGDGameLayer25, ShipGDGameLayer) {
                                if EnemyGDGameLayer25.IsDestroyed() {
                                    jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_21179 + " GD Collision not allowed is already destroyed", jself, jself.CommonStrings.PROCESS)
                                    tryControl1, tryResult1 = 1, result; return
                                }
                                gameLayerArray[7] = ShipGDGameLayer
                                gameLayerArray[25] = EnemyGDGameLayer25
                                result = true
                            }
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return result
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous59) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_21179 := jself.jfield_CONDITION_AS_STRING_21179
                _ = jfield_CONDITION_AS_STRING_21179
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous59) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_21179 := jself.jfield_CONDITION_AS_STRING_21179
                _ = jfield_CONDITION_AS_STRING_21179
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD0SpecialAnimationConditionGDNodes_Anonymous60 struct {
    GDNode
    Outer *GD0SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD0SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_21198 string
}

func NewGD0SpecialAnimationConditionGDNodes_Anonymous60(outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous60 {
javaObject := new(GD0SpecialAnimationConditionGDNodes_Anonymous60)
 return JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous60(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0SpecialAnimationConditionGDNodes_Anonymous60(this *GD0SpecialAnimationConditionGDNodes_Anonymous60, javaSelf any, outer *GD0SpecialAnimationConditionGDNodes, base *GDNode) *GD0SpecialAnimationConditionGDNodes_Anonymous60 {
</xsl:text>
</xsl:template>

<xsl:template name="fragment44">
<xsl:text>GD0SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD0SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_21198 = "Condition nodeId=N86734 - 21198 type=CollisionNP parameters=Ship,Bomb,,,"
    return this
}

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous60) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_21198 := jself.jfield_CONDITION_AS_STRING_21198
                _ = jfield_CONDITION_AS_STRING_21198
                    jself.GDNode.ProcessStats()
                    var result bool = false; _ = result
                    var gdGameLayerList2 IBasicArrayList = jfield_globals.ShipGDGameLayerList; _ = gdGameLayerList2
                    var gdGameLayerList IBasicArrayList = jfield_globals.BombGDGameLayerList; _ = gdGameLayerList
                    var index2 int = 0; _ = index2
                    for index2 &lt; gdGameLayerList2.Size() {
                        var initialSize2 int = gdGameLayerList2.Size(); _ = initialSize2
                        var gameLayer2 IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList2.Get(index2)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer2
                        var index int = 0; _ = index
                        for index &lt; gdGameLayerList.Size() {
                            var initialSize int = gdGameLayerList.Size(); _ = initialSize
                            var gameLayer IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer
                            if gameLayer2.GetCollidableInferface().IsCollision(gameLayer2, gameLayer) {
                                if gameLayer2.IsDestroyed() {
                                    jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_21198 + " Collision not allowed is already destroyed", jself, jself.CommonStrings.PROCESS)
                                    return result
                                }
                                jfield_gameGlobals.TempGameLayerArray[0] = gameLayer2
                                jfield_gameGlobals.TempGameLayerArray[1] = gameLayer
                                jfield_gameGlobals.TempGameLayerArray[7] = gameLayer2
                                jfield_gameGlobals.TempGameLayerArray[41] = gameLayer
                                result = true
                            }
                            if initialSize &gt; gdGameLayerList.Size() {
                                index--
                            }
                            index++
                        }
                        if initialSize2 &gt; gdGameLayerList2.Size() {
                            index2--
                        }
                        index2++
                    }
                    jself.GDNode.ProcessStatsE()
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous60) ProcessIndex(index3 int) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_21198 := jself.jfield_CONDITION_AS_STRING_21198
                _ = jfield_CONDITION_AS_STRING_21198
                    jself.GDNode.ProcessStats()
                    var result bool = false; _ = result
                    var gdGameLayerList2 IBasicArrayList = jfield_globals.ShipGDGameLayerList; _ = gdGameLayerList2
                    var gdGameLayerList IBasicArrayList = jfield_globals.BombGDGameLayerList; _ = gdGameLayerList
                    var gameLayer2 IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList2.Get(index3)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer2
                    var index int = 0; _ = index
                    for index &lt; gdGameLayerList.Size() {
                        var initialSize int = gdGameLayerList.Size(); _ = initialSize
                        var gameLayer IGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = gameLayer
                        if gameLayer2.GetCollidableInferface().IsCollision(gameLayer2, gameLayer) {
                            if gameLayer2.IsDestroyed() {
                                jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_21198 + " Collision not allowed is already destroyed", jself, jself.CommonStrings.PROCESS)
                                return result
                            }
                            jfield_gameGlobals.TempGameLayerArray[0] = gameLayer2
                            jfield_gameGlobals.TempGameLayerArray[1] = gameLayer
                            jfield_gameGlobals.TempGameLayerArray[7] = gameLayer2
                            jfield_gameGlobals.TempGameLayerArray[41] = gameLayer
                            result = true
                        }
                        if initialSize &gt; gdGameLayerList.Size() {
                            index--
                        }
                        index++
                    }
                    jself.GDNode.ProcessStatsE()
                    return result
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous60) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_21198 := jself.jfield_CONDITION_AS_STRING_21198
                _ = jfield_CONDITION_AS_STRING_21198
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous60) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_21198 := jself.jfield_CONDITION_AS_STRING_21198
                _ = jfield_CONDITION_AS_STRING_21198
                    var result bool = false; _ = result
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_21198, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        var ShipGDGameLayerList IBasicArrayList = jfield_globals.ShipGDGameLayerList; _ = ShipGDGameLayerList
                        if ShipGDGameLayerList.Size() == 0 {
                            tryControl1, tryResult1 = 1, false; return
                        }
                        var ShipGDGameLayer IGDGameLayer = func() IGDGameLayer { value := any(ShipGDGameLayerList.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = ShipGDGameLayer
                        var gdLocal_Ship *Ship = func() *Ship { value := any(ShipGDGameLayer.GDGameLayer_().GdObject); if value == nil { var zero *Ship; return zero }; return value.(*Ship) }(); _ = gdLocal_Ship
                        var BombGDGameLayerList IBasicArrayList = jfield_globals.BombGDGameLayerList; _ = BombGDGameLayerList
                        if BombGDGameLayerList.Size() == 0 {
                            tryControl1, tryResult1 = 1, false; return
                        }
                        var BombGDGameLayer25 IGDGameLayer = func() IGDGameLayer { value := any(BombGDGameLayerList.Get(0)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }(); _ = BombGDGameLayer25
                        var Bomb25 *Bomb = func() *Bomb { value := any(BombGDGameLayer25.GDGameLayer_().GdObject); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb25
                        if BombGDGameLayer25.GetCollidableInferface().IsCollision(BombGDGameLayer25, ShipGDGameLayer) {
                            if BombGDGameLayer25.IsDestroyed() {
                                jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_21198 + " GD Collision not allowed is already destroyed", jself, jself.CommonStrings.PROCESS)
                                tryControl1, tryResult1 = 1, result; return
                            }
                            gameLayerArray[7] = ShipGDGameLayer
                            gameLayerArray[41] = BombGDGameLayer25
                            result = true
                        }
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return result
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous60) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
</xsl:text>
</xsl:template>

<xsl:template name="fragment45">
<xsl:text>                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_21198 := jself.jfield_CONDITION_AS_STRING_21198
                _ = jfield_CONDITION_AS_STRING_21198
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD0SpecialAnimationConditionGDNodes_Anonymous60) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_21198 := jself.jfield_CONDITION_AS_STRING_21198
                _ = jfield_CONDITION_AS_STRING_21198
                    panic(errors.New(fmt.Sprint()))
            }


var GD0SpecialAnimationConditionGDNodes_classInit JavaClassInit
func GD0SpecialAnimationConditionGDNodes_EnsureInitialized() {
GD0SpecialAnimationConditionGDNodes_classInit.Ensure(func() {
GD0SpecialAnimationConditionGDNodes_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0SpecialAnimationConditionGDNodes_Instance_Access() *any { GD0SpecialAnimationConditionGDNodes_EnsureInitialized(); return &amp;GD0SpecialAnimationConditionGDNodes_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment46">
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

//LayoutCondition name=Title
type GD1SpecialAnimationConditionGDNodes struct {
    SpecialAnimation
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    EMPTY_STRING string
    TouchScreenFactory *TouchScreenFactory
    TouchMotionGestureFactory *TouchMotionGestureFactory
    RectangleCollisionUtil *RectangleCollisionUtil
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    GroupLayerManagerListener *GroupLayerManagerListener
    GameGlobalsFactory *GameGlobalsFactory
    GdNodes *GDNodes
    ObjectStrings *GDObjectStrings
    GdNodeStatsFactory IBaseGDNodeStats
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    GdBehaviorUtil *GDBehaviorUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD1SpecialAnimationGlobals
    GdObjectsFactory *GD1GDObjectsFactory
    ImageResources *GD1SpecialAnimationImageResources
    Resources *GD1SpecialAnimationGDResources
}

var GD1SpecialAnimationConditionGDNodes_Instance any 

func (this *GD1SpecialAnimationConditionGDNodes) initFields() {
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.StringUtil = StringUtil_GetInstance()
    this.EMPTY_STRING = this.StringUtil.EMPTY_STRING
    this.TouchScreenFactory = TouchScreenFactory_GetInstance()
    this.TouchMotionGestureFactory = TouchMotionGestureFactory_GetInstance()
    this.RectangleCollisionUtil = RectangleCollisionUtil_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.GroupLayerManagerListener = GroupLayerManagerListener_GetInstance()
    this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
    this.GdNodes = GDNodeUtil_GetInstance().GetOrCreateInstance(1)
    this.ObjectStrings = GDObjectStrings_GetInstance()
    this.GdNodeStatsFactory = GDNodeStatsFactory_GetInstance()
    this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.Globals = GD1SpecialAnimationGlobals_GetInstance()
    this.GdObjectsFactory = GD1GDObjectsFactory_GetInstance()
    this.ImageResources = GD1SpecialAnimationImageResources_GetInstance()
    this.Resources = GD1SpecialAnimationGDResources_GetInstance()
}


func GD1SpecialAnimationConditionGDNodes_GetInstance() *GD1SpecialAnimationConditionGDNodes {
GD1SpecialAnimationConditionGDNodes_EnsureInitialized()

        if (*GD1SpecialAnimationConditionGDNodes_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD1SpecialAnimationConditionGDNodes_Instance_Access()) = NewGD1SpecialAnimationConditionGDNodes()
        }
        return func() *GD1SpecialAnimationConditionGDNodes { value := any((*GD1SpecialAnimationConditionGDNodes_Instance_Access())); if value == nil { var zero *GD1SpecialAnimationConditionGDNodes; return zero }; return value.(*GD1SpecialAnimationConditionGDNodes) }()
}


func NewGD1SpecialAnimationConditionGDNodes() *GD1SpecialAnimationConditionGDNodes {
javaObject := new(GD1SpecialAnimationConditionGDNodes)
 return JavaInit_NewGD1SpecialAnimationConditionGDNodes(javaObject, javaObject) }
func JavaInit_NewGD1SpecialAnimationConditionGDNodes(this *GD1SpecialAnimationConditionGDNodes, javaSelf any) *GD1SpecialAnimationConditionGDNodes {
GD1SpecialAnimationConditionGDNodes_EnsureInitialized()

    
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
            var NODE_22255 IGDNode = NewGD1SpecialAnimationConditionGDNodes_Anonymous1(this, NewGDNode(22255)); _ = NODE_22255
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_22255] != nil {
                panic(errors.New(JavaDesktopString("22255")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_22255] = NODE_22255
            var NODE_22392 IGDNode = NewGD1SpecialAnimationConditionGDNodes_Anonymous2(this, NewGDNode(22392)); _ = NODE_22392
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_22392] != nil {
                panic(errors.New(JavaDesktopString("22392")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_22392] = NODE_22392
            var NODE_22429 IGDNode = NewGD1SpecialAnimationConditionGDNodes_Anonymous3(this, NewGDNode(22429)); _ = NODE_22429
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_22429] != nil {
                panic(errors.New(JavaDesktopString("22429")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_22429] = NODE_22429
            this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.CONSTRUCTOR)
            return
        }(); tryControl1 == 1 {
            return this
        }
    return this
}

// Java anonymous class body: new GDNode() { ... }
type GD1SpecialAnimationConditionGDNodes_Anonymous1 struct {
    GDNode
    Outer *GD1SpecialAnimationConditionGDNodes
    jfield_gameGlobalsFactory *GameGlobalsFactory
    jfield_CONDITION_AS_STRING_22255 string
}

func NewGD1SpecialAnimationConditionGDNodes_Anonymous1(outer *GD1SpecialAnimationConditionGDNodes, base *GDNode) *GD1SpecialAnimationConditionGDNodes_Anonymous1 {
javaObject := new(GD1SpecialAnimationConditionGDNodes_Anonymous1)
 return JavaInit_NewGD1SpecialAnimationConditionGDNodes_Anonymous1(javaObject, javaObject, outer, base) }
func JavaInit_NewGD1SpecialAnimationConditionGDNodes_Anonymous1(this *GD1SpecialAnimationConditionGDNodes_Anonymous1, javaSelf any, outer *GD1SpecialAnimationConditionGDNodes, base *GDNode) *GD1SpecialAnimationConditionGDNodes_Anonymous1 {
GD1SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gameGlobalsFactory = GameGlobalsFactory_GetInstance()
    this.jfield_CONDITION_AS_STRING_22255 = "Condition nodeId=N87791 - 22255 type=DepartScene parameters=,"
    return this
}

            // throws Exception
            func (jself *GD1SpecialAnimationConditionGDNodes_Anonymous1) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gameGlobalsFactory := jself.jfield_gameGlobalsFactory
                _ = jfield_gameGlobalsFactory
                jfield_CONDITION_AS_STRING_22255 := jself.jfield_CONDITION_AS_STRING_22255
                _ = jfield_CONDITION_AS_STRING_22255
                    jself.GDNode.ProcessStats()
                    if jfield_gameGlobalsFactory.NewCanvas {
                        jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_22255, jself, jself.CommonStrings.PROCESS)
                        return true
                    }
                    return false
            }

            // throws Exception
            func (jself *GD1SpecialAnimationConditionGDNodes_Anonymous1) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gameGlobalsFactory := jself.jfield_gameGlobalsFactory
                _ = jfield_gameGlobalsFactory
                jfield_CONDITION_AS_STRING_22255 := jself.jfield_CONDITION_AS_STRING_22255
                _ = jfield_CONDITION_AS_STRING_22255
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD1SpecialAnimationConditionGDNodes_Anonymous1) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gameGlobalsFactory := jself.jfield_gameGlobalsFactory
                _ = jfield_gameGlobalsFactory
                jfield_CONDITION_AS_STRING_22255 := jself.jfield_CONDITION_AS_STRING_22255
                _ = jfield_CONDITION_AS_STRING_22255
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_22255, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        tryControl1, tryResult1 = 1, jself.Process(); return
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return true
            }

            func (jself *GD1SpecialAnimationConditionGDNodes_Anonymous1) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gameGlobalsFactory := jself.jfield_gameGlobalsFactory
                _ = jfield_gameGlobalsFactory
                jfield_CONDITION_AS_STRING_22255 := jself.jfield_CONDITION_AS_STRING_22255
                _ = jfield_CONDITION_AS_STRING_22255
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD1SpecialAnimationConditionGDNodes_Anonymous1) ProcessGDObject(gdObject IGDObject, x int, y int) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment47">
<xsl:text>gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gameGlobalsFactory := jself.jfield_gameGlobalsFactory
                _ = jfield_gameGlobalsFactory
                jfield_CONDITION_AS_STRING_22255 := jself.jfield_CONDITION_AS_STRING_22255
                _ = jfield_CONDITION_AS_STRING_22255
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD1SpecialAnimationConditionGDNodes_Anonymous2 struct {
    GDNode
    Outer *GD1SpecialAnimationConditionGDNodes
    jfield_touchMotionGestureFactory *TouchMotionGestureFactory
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD1SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_22392 string
    jfield_released bool
}

func NewGD1SpecialAnimationConditionGDNodes_Anonymous2(outer *GD1SpecialAnimationConditionGDNodes, base *GDNode) *GD1SpecialAnimationConditionGDNodes_Anonymous2 {
javaObject := new(GD1SpecialAnimationConditionGDNodes_Anonymous2)
 return JavaInit_NewGD1SpecialAnimationConditionGDNodes_Anonymous2(javaObject, javaObject, outer, base) }
func JavaInit_NewGD1SpecialAnimationConditionGDNodes_Anonymous2(this *GD1SpecialAnimationConditionGDNodes_Anonymous2, javaSelf any, outer *GD1SpecialAnimationConditionGDNodes, base *GDNode) *GD1SpecialAnimationConditionGDNodes_Anonymous2 {
GD1SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_touchMotionGestureFactory = TouchMotionGestureFactory_GetInstance()
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD1SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_22392 = "Condition nodeId=N87928 - 22392 type=SourisBouton parameters=,Left,"
    this.jfield_released = true
    return this
}

            // throws Exception
            func (jself *GD1SpecialAnimationConditionGDNodes_Anonymous2) Process() bool {
                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_22392 := jself.jfield_CONDITION_AS_STRING_22392
                _ = jfield_CONDITION_AS_STRING_22392
                jfield_released := jself.jfield_released
                _ = jfield_released
                    jself.GDNode.ProcessStats()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_22406].Process()
                    return true
            }

            // throws Exception
            func (jself *GD1SpecialAnimationConditionGDNodes_Anonymous2) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_22392 := jself.jfield_CONDITION_AS_STRING_22392
                _ = jfield_CONDITION_AS_STRING_22392
                jfield_released := jself.jfield_released
                _ = jfield_released
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    if motionGestureEvent.GetMotionGesture() == jfield_touchMotionGestureFactory.RELEASED {
                        jfield_released = true
                        return false
                    }
                    if motionGestureEvent.GetMotionGesture() == jfield_touchMotionGestureFactory.PRESSED {
                        jfield_released = false
                    }
                    if jfield_released {
                        return false
                    }
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_22406].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                    return true
            }

            // throws Exception
            func (jself *GD1SpecialAnimationConditionGDNodes_Anonymous2) ProcessReleased_1() bool {
                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_22392 := jself.jfield_CONDITION_AS_STRING_22392
                _ = jfield_CONDITION_AS_STRING_22392
                jfield_released := jself.jfield_released
                _ = jfield_released
                    jself.ProcessReleasedStats()
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_22406].ProcessReleased()
                    return true
            }

// Java overloads of GD1SpecialAnimationConditionGDNodes.processReleased
func (this *GD1SpecialAnimationConditionGDNodes_Anonymous2) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

            // throws Exception
            func (jself *GD1SpecialAnimationConditionGDNodes_Anonymous2) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_22392 := jself.jfield_CONDITION_AS_STRING_22392
                _ = jfield_CONDITION_AS_STRING_22392
                jfield_released := jself.jfield_released
                _ = jfield_released
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_22392, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        tryControl1, tryResult1 = 1, jself.Process(); return
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return true
            }

            func (jself *GD1SpecialAnimationConditionGDNodes_Anonymous2) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_22392 := jself.jfield_CONDITION_AS_STRING_22392
                _ = jfield_CONDITION_AS_STRING_22392
                jfield_released := jself.jfield_released
                _ = jfield_released
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD1SpecialAnimationConditionGDNodes_Anonymous2) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_touchMotionGestureFactory := jself.jfield_touchMotionGestureFactory
                _ = jfield_touchMotionGestureFactory
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_22392 := jself.jfield_CONDITION_AS_STRING_22392
                _ = jfield_CONDITION_AS_STRING_22392
                jfield_released := jself.jfield_released
                _ = jfield_released
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDNode() { ... }
type GD1SpecialAnimationConditionGDNodes_Anonymous3 struct {
    GDNode
    Outer *GD1SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD1SpecialAnimationGlobals
    jfield_CONDITION_AS_STRING_22429 string
}

func NewGD1SpecialAnimationConditionGDNodes_Anonymous3(outer *GD1SpecialAnimationConditionGDNodes, base *GDNode) *GD1SpecialAnimationConditionGDNodes_Anonymous3 {
javaObject := new(GD1SpecialAnimationConditionGDNodes_Anonymous3)
 return JavaInit_NewGD1SpecialAnimationConditionGDNodes_Anonymous3(javaObject, javaObject, outer, base) }
func JavaInit_NewGD1SpecialAnimationConditionGDNodes_Anonymous3(this *GD1SpecialAnimationConditionGDNodes_Anonymous3, javaSelf any, outer *GD1SpecialAnimationConditionGDNodes, base *GDNode) *GD1SpecialAnimationConditionGDNodes_Anonymous3 {
GD1SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD1SpecialAnimationGlobals_GetInstance()
    this.jfield_CONDITION_AS_STRING_22429 = "Condition nodeId=N87965 - 22429 type=AnyKeyPressed parameters=,"
</xsl:text>
</xsl:template>

<xsl:template name="fragment48">
<xsl:text>    return this
}

            // throws Exception
            func (jself *GD1SpecialAnimationConditionGDNodes_Anonymous3) Process() bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_22429 := jself.jfield_CONDITION_AS_STRING_22429
                _ = jfield_CONDITION_AS_STRING_22429
                    jself.GDNode.ProcessStats()
                    jself.LogUtil.PutF(jfield_CONDITION_AS_STRING_22429, jself, jself.CommonStrings.PROCESS)
                    jfield_globals.AnyKeyProcessorArray[0] = NewGD1SpecialAnimationConditionGDNodes_Anonymous4(this, NewGDRGameInputProcessor())
                    jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_22429] = NewGDNode(22429)
                    return true
            }

            // throws Exception
            func (jself *GD1SpecialAnimationConditionGDNodes_Anonymous3) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_22429 := jself.jfield_CONDITION_AS_STRING_22429
                _ = jfield_CONDITION_AS_STRING_22429
                    jself.GDNode.ProcessMotionStats(motionGestureEvent)
                    return jself.Process()
            }

            // throws Exception
            func (jself *GD1SpecialAnimationConditionGDNodes_Anonymous3) ProcessGD(gameLayerArray []IGDGameLayer) bool {
                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_22429 := jself.jfield_CONDITION_AS_STRING_22429
                _ = jfield_CONDITION_AS_STRING_22429
                    jself.GDNode.ProcessGDStats(gameLayerArray)
                    if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                        defer func() {
                            if recovered := recover(); recovered != nil {
                                e := Java_ToError(recovered)
                                _ = e
                        jself.LogUtil.Put(jself.CommonStrings.EXCEPTION_LABEL + jfield_CONDITION_AS_STRING_22429, jself, jself.CommonStrings.PROCESS, e)
                            }
                        }()
                        tryControl1, tryResult1 = 1, jself.Process(); return
                        return
                    }(); tryControl1 == 1 {
                        return tryResult1
                    }
                    return true
            }

            func (jself *GD1SpecialAnimationConditionGDNodes_Anonymous3) ProcessGDGameLayer(gameLayer IGDGameLayer, x int, y int) {
gameLayer = JavaDesktopDynamic(gameLayer)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_22429 := jself.jfield_CONDITION_AS_STRING_22429
                _ = jfield_CONDITION_AS_STRING_22429
                    var gdObject IGDObject = gameLayer.GDGameLayer_().GdObject; _ = gdObject
                    jself.ProcessGDObject(gdObject, x, y)
            }

            func (jself *GD1SpecialAnimationConditionGDNodes_Anonymous3) ProcessGDObject(gdObject IGDObject, x int, y int) {
gdObject = JavaDesktopDynamic(gdObject)

                this := jself.Outer
                _ = this
                jfield_gdUtil := jself.jfield_gdUtil
                _ = jfield_gdUtil
                jfield_gameGlobals := jself.jfield_gameGlobals
                _ = jfield_gameGlobals
                jfield_globals := jself.jfield_globals
                _ = jfield_globals
                jfield_CONDITION_AS_STRING_22429 := jself.jfield_CONDITION_AS_STRING_22429
                _ = jfield_CONDITION_AS_STRING_22429
                    panic(errors.New(fmt.Sprint()))
            }

// Java anonymous class body: new GDRGameInputProcessor() { ... }
type GD1SpecialAnimationConditionGDNodes_Anonymous4 struct {
    GDRGameInputProcessor
    Outer *GD1SpecialAnimationConditionGDNodes
    jfield_gdUtil *GDUtil
    jfield_gameGlobals *GDGameGlobals
    jfield_globals *GD1SpecialAnimationGlobals
}

func NewGD1SpecialAnimationConditionGDNodes_Anonymous4(outer *GD1SpecialAnimationConditionGDNodes, base *GDRGameInputProcessor) *GD1SpecialAnimationConditionGDNodes_Anonymous4 {
javaObject := new(GD1SpecialAnimationConditionGDNodes_Anonymous4)
 return JavaInit_NewGD1SpecialAnimationConditionGDNodes_Anonymous4(javaObject, javaObject, outer, base) }
func JavaInit_NewGD1SpecialAnimationConditionGDNodes_Anonymous4(this *GD1SpecialAnimationConditionGDNodes_Anonymous4, javaSelf any, outer *GD1SpecialAnimationConditionGDNodes, base *GDRGameInputProcessor) *GD1SpecialAnimationConditionGDNodes_Anonymous4 {
GD1SpecialAnimationConditionGDNodes_EnsureInitialized()

    
    this.GDRGameInputProcessor = *base
this.GDRGameInputProcessor.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_gdUtil = GDUtil_GetInstance()
    this.jfield_gameGlobals = GDGameGlobals_GetInstance()
    this.jfield_globals = GD1SpecialAnimationGlobals_GetInstance()
    return this
}

                    // throws Exception
                    func (jself *GD1SpecialAnimationConditionGDNodes_Anonymous4) Process(allbinaryLayerManager IAllBinaryLayerManager, keyAsInteger int) {
allbinaryLayerManager = JavaDesktopDynamic(allbinaryLayerManager)

                        this := jself.Outer
                        _ = this
                        jfield_gdUtil := jself.jfield_gdUtil
                        _ = jfield_gdUtil
                        jfield_gameGlobals := jself.jfield_gameGlobals
                        _ = jfield_gameGlobals
                        jfield_globals := jself.jfield_globals
                        _ = jfield_globals
                            jself.ReleasedGameInputProcessor.Process(allbinaryLayerManager, keyAsInteger)
                            jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_22440].Process()
                    }

                    // throws Exception
                    func (jself *GD1SpecialAnimationConditionGDNodes_Anonymous4) ProcessReleased(allbinaryLayerManager IAllBinaryLayerManager, keyAsInteger int) {
allbinaryLayerManager = JavaDesktopDynamic(allbinaryLayerManager)

                        this := jself.Outer
                        _ = this
                        jfield_gdUtil := jself.jfield_gdUtil
                        _ = jfield_gdUtil
                        jfield_gameGlobals := jself.jfield_gameGlobals
                        _ = jfield_gameGlobals
                        jfield_globals := jself.jfield_globals
                        _ = jfield_globals
                            jfield_gameGlobals.NodeArray[jfield_gameGlobals.NODE_22440].ProcessReleased()
                            jself.ReleasedGameInputProcessor.ProcessReleased(allbinaryLayerManager, keyAsInteger)
                    }


var GD1SpecialAnimationConditionGDNodes_classInit JavaClassInit
func GD1SpecialAnimationConditionGDNodes_EnsureInitialized() {
GD1SpecialAnimationConditionGDNodes_classInit.Ensure(func() {
GD1SpecialAnimationConditionGDNodes_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD1SpecialAnimationConditionGDNodes_Instance_Access() *any { GD1SpecialAnimationConditionGDNodes_EnsureInitialized(); return &amp;GD1SpecialAnimationConditionGDNodes_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>
