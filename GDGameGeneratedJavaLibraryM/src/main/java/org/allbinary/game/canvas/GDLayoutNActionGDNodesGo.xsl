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
<xsl:variable name="node17130" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="node17144" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="node17158" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="node17176" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="node17194" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="node17212" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="node17230" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:variable name="node17248" select="number(substring(generate-id($actions[8]),2)) - 65536"/>
<xsl:variable name="node17266" select="number(substring(generate-id($actions[9]),2)) - 65536"/>
<xsl:variable name="node17284" select="number(substring(generate-id($actions[10]),2)) - 65536"/>
<xsl:variable name="node17302" select="number(substring(generate-id($actions[11]),2)) - 65536"/>
<xsl:variable name="node17320" select="number(substring(generate-id($actions[12]),2)) - 65536"/>
<xsl:variable name="node17338" select="number(substring(generate-id($actions[13]),2)) - 65536"/>
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/><xsl:call-template name="fragment33"/><xsl:call-template name="fragment34"/><xsl:call-template name="fragment35"/><xsl:call-template name="fragment36"/><xsl:call-template name="fragment37"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment38"/><xsl:call-template name="fragment39"/><xsl:call-template name="fragment40"/><xsl:call-template name="fragment41"/><xsl:call-template name="fragment42"/><xsl:call-template name="fragment43"/><xsl:call-template name="fragment44"/><xsl:call-template name="fragment45"/><xsl:call-template name="fragment46"/><xsl:call-template name="fragment47"/><xsl:call-template name="fragment48"/><xsl:call-template name="fragment49"/><xsl:call-template name="fragment50"/><xsl:call-template name="fragment51"/><xsl:call-template name="fragment52"/><xsl:call-template name="fragment53"/><xsl:call-template name="fragment54"/><xsl:call-template name="fragment55"/><xsl:call-template name="fragment56"/><xsl:call-template name="fragment57"/><xsl:call-template name="fragment58"/><xsl:call-template name="fragment59"/><xsl:call-template name="fragment60"/><xsl:call-template name="fragment61"/><xsl:call-template name="fragment62"/><xsl:call-template name="fragment63"/><xsl:call-template name="fragment64"/><xsl:call-template name="fragment65"/><xsl:call-template name="fragment66"/><xsl:call-template name="fragment67"/><xsl:call-template name="fragment68"/><xsl:call-template name="fragment69"/><xsl:call-template name="fragment70"/><xsl:call-template name="fragment71"/><xsl:call-template name="fragment72"/><xsl:call-template name="fragment73"/><xsl:call-template name="fragment74"/><xsl:call-template name="fragment75"/><xsl:call-template name="fragment76"/><xsl:call-template name="fragment77"/><xsl:call-template name="fragment78"/><xsl:call-template name="fragment79"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment80"/><xsl:call-template name="fragment81"/><xsl:call-template name="fragment82"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment83"/><xsl:call-template name="fragment84"/><xsl:call-template name="fragment85"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutNActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

//LayoutAction name=Phase1
type GD0Action0GDNodes struct {
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    PointFactory *PointFactory
    StringUtil *StringUtil
    EMPTY_STRING string
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    AbeClientInformation AbeClientInformationInterface
    Scale float32
    HalfScale float32
    ScaleTouchButtons float32
    NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17130"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17144"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17194"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17212"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17230"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17284"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17302"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17320"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17421"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17484"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17511"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17574"/><xsl:text>GDNode
    NODE_17634 *GD17634GDNode
    NODE_17864 *GD17864GDNode
    NODE_17933 *GD17933GDNode
    NODE_18132 *GD18132GDNode
    NODE_18150 *GD18150GDNode
    NODE_18264 *GD18264GDNode
    NODE_18282 *GD18282GDNode
    NODE_18324 *GD18324GDNode
    NODE_18350 *GD18350GDNode
    NODE_18362 *GD18362GDNode
    NODE_18402 *GD18402GDNode
    NODE_18420 *GD18420GDNode
    NODE_18574 *GD18574GDNode
    NODE_18592 *GD18592GDNode
    NODE_18660 *GD18660GDNode
    NODE_18682 *GD18682GDNode
    NODE_18734 *GD18734GDNode
    NODE_18752 *GD18752GDNode
    NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node18820"/><xsl:text>GDNode
    NODE_18842 *GD18842GDNode
    NODE_18860 *GD18860GDNode
    NODE_18993 *GD18993GDNode
    NODE_19011 *GD19011GDNode
    NODE_19052 *GD19052GDNode
    NODE_19113 *GD19113GDNode
    NODE_19190 *GD19190GDNode
    NODE_19592 *GD19592GDNode
    NODE_19620 *GD19620GDNode
    NODE_19634 *GD19634GDNode
    NODE_19833 *GD19833GDNode
    NODE_20010 *GD20010GDNode
    NODE_20072 *GD20072GDNode
    NODE_20094 *GD20094GDNode
    NODE_20182 *GD20182GDNode
    NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node20214"/><xsl:text>GDNode
    NODE_20232 *GD20232GDNode
    NODE_20282 *GD20282GDNode
    NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node20310"/><xsl:text>GDNode
    NODE_20392 *GD20392GDNode
    NODE_20580 *GD20580GDNode
    NODE_20641 *GD20641GDNode
    NODE_20673 *GD20673GDNode
    NODE_20810 *GD20810GDNode
    NODE_20901 *GD20901GDNode
    NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node21053"/><xsl:text>GDNode
    NODE_21100 *GD21100GDNode
    NODE_21224 *GD21224GDNode
    NODE_21272 *GD21272GDNode
    NODE_21290 *GD21290GDNode
}

var GD0Action0GDNodes_Instance any = NullUtil_GetInstance().NULL_OBJECT

func (this *GD0Action0GDNodes) initFields() {
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.PointFactory = PointFactory_GetInstance()
    this.StringUtil = StringUtil_GetInstance()
    this.EMPTY_STRING = this.StringUtil.EMPTY_STRING
    this.BasicColorUtil = BasicColorUtil_GetInstance()
    this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
    this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
    this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
    this.GdStrings = GDStrings_GetInstance()
    this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.GlobalResources = GDGlobalsGDResources_GetInstance()
    this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
    this.Globals = GD0SpecialAnimationGlobals_GetInstance()
    this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
    this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
    this.Resources = GD0SpecialAnimationGDResources_GetInstance()
    this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
    this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
    this.HalfScale = (this.Scale) / 2.0
    this.ScaleTouchButtons = 1.0
    this.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17130"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17144"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17194"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17212"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17230"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17284"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17302"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17320"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17421"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17484"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17511"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17574"/><xsl:text>GDNode(this)
    this.NODE_17634 = NewGD17634GDNode(this)
    this.NODE_17864 = NewGD17864GDNode(this)
    this.NODE_17933 = NewGD17933GDNode(this)
    this.NODE_18132 = NewGD18132GDNode(this)
    this.NODE_18150 = NewGD18150GDNode(this)
    this.NODE_18264 = NewGD18264GDNode(this)
    this.NODE_18282 = NewGD18282GDNode(this)
    this.NODE_18324 = NewGD18324GDNode(this)
    this.NODE_18350 = NewGD18350GDNode(this)
    this.NODE_18362 = NewGD18362GDNode(this)
    this.NODE_18402 = NewGD18402GDNode(this)
    this.NODE_18420 = NewGD18420GDNode(this)
    this.NODE_18574 = NewGD18574GDNode(this)
    this.NODE_18592 = NewGD18592GDNode(this)
    this.NODE_18660 = NewGD18660GDNode(this)
    this.NODE_18682 = NewGD18682GDNode(this)
    this.NODE_18734 = NewGD18734GDNode(this)
    this.NODE_18752 = NewGD18752GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node18820"/><xsl:text>GDNode(this)
    this.NODE_18842 = NewGD18842GDNode(this)
    this.NODE_18860 = NewGD18860GDNode(this)
    this.NODE_18993 = NewGD18993GDNode(this)
    this.NODE_19011 = NewGD19011GDNode(this)
    this.NODE_19052 = NewGD19052GDNode(this)
    this.NODE_19113 = NewGD19113GDNode(this)
    this.NODE_19190 = NewGD19190GDNode(this)
    this.NODE_19592 = NewGD19592GDNode(this)
    this.NODE_19620 = NewGD19620GDNode(this)
    this.NODE_19634 = NewGD19634GDNode(this)
    this.NODE_19833 = NewGD19833GDNode(this)
    this.NODE_20010 = NewGD20010GDNode(this)
    this.NODE_20072 = NewGD20072GDNode(this)
    this.NODE_20094 = NewGD20094GDNode(this)
    this.NODE_20182 = NewGD20182GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node20214"/><xsl:text>GDNode(this)
    this.NODE_20232 = NewGD20232GDNode(this)
    this.NODE_20282 = NewGD20282GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node20310"/><xsl:text>GDNode(this)
    this.NODE_20392 = NewGD20392GDNode(this)
    this.NODE_20580 = NewGD20580GDNode(this)
    this.NODE_20641 = NewGD20641GDNode(this)
    this.NODE_20673 = NewGD20673GDNode(this)
    this.NODE_20810 = NewGD20810GDNode(this)
    this.NODE_20901 = NewGD20901GDNode(this)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    this.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node21053"/><xsl:text>GDNode(this)
    this.NODE_21100 = NewGD21100GDNode(this)
    this.NODE_21224 = NewGD21224GDNode(this)
    this.NODE_21272 = NewGD21272GDNode(this)
    this.NODE_21290 = NewGD21290GDNode(this)
}

func NewGD0Action0GDNodes() *GD0Action0GDNodes {
    this := &amp;GD0Action0GDNodes{}
    this.initFields()
    return this
}


func GD0Action0GDNodes_GetInstance() *GD0Action0GDNodes {
        if GD0Action0GDNodes_Instance == NullUtil_GetInstance().NULL_OBJECT {
            GD0Action0GDNodes_Instance = NewGD0Action0GDNodes()
        }
        return func() *GD0Action0GDNodes { value := any(GD0Action0GDNodes_Instance); if value == nil { var zero *GD0Action0GDNodes; return zero }; return value.(*GD0Action0GDNodes) }()
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
type GD</xsl:text><xsl:value-of select="$node17130"/><xsl:text>GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17130"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17130"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17130"/><xsl:text> = "B: Action nodeId=N82666 - </xsl:text><xsl:value-of select="$node17130"/><xsl:text> type=ResetTimer parameters=,InvaderTimer,"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17130"/><xsl:text>GDNode(outer *GD0Action0GDNodes) *GD</xsl:text><xsl:value-of select="$node17130"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node17130"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node17130"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17130"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            this.Globals.InvaderTimerTimeDelayHelper.SetStartTime(this.GdUtil.GlobalsGameTickTimeDelayHelper.LastStartTime)
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17130"/><xsl:text>GDNode) ProcessIndex(index int) bool {
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17130"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17130"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                tryControl1, tryResult1 = 1, this.Process(); return
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17130"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17130"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
type GD</xsl:text><xsl:value-of select="$node17144"/><xsl:text>GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17144"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17144"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17144"/><xsl:text> = "B: Action nodeId=N82680 - </xsl:text><xsl:value-of select="$node17144"/><xsl:text> type=ResetTimer parameters=,UFOTimer,"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17144"/><xsl:text>GDNode(outer *GD0Action0GDNodes) *GD</xsl:text><xsl:value-of select="$node17144"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node17144"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node17144"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17144"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            this.Globals.UFOTimerTimeDelayHelper.SetStartTime(this.GdUtil.GlobalsGameTickTimeDelayHelper.LastStartTime)
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17144"/><xsl:text>GDNode) ProcessIndex(index int) bool {
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17144"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17144"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                tryControl1, tryResult1 = 1, this.Process(); return
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17144"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17144"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
type GD</xsl:text><xsl:value-of select="$node17194"/><xsl:text>GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17194"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17194"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17194"/><xsl:text> = "B: Action nodeId=N82730 - </xsl:text><xsl:value-of select="$node17194"/><xsl:text> type=ModVarScene parameters=invader1Count,=,1,"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17194"/><xsl:text>GDNode(outer *GD0Action0GDNodes) *GD</xsl:text><xsl:value-of select="$node17194"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node17194"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node17194"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17194"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.Invader1Count = 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17194"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17194"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.Invader1Count = 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17194"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17194"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
type GD</xsl:text><xsl:value-of select="$node17212"/><xsl:text>GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17212"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17212"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17212"/><xsl:text> = "B: Action nodeId=N82748 - </xsl:text><xsl:value-of select="$node17212"/><xsl:text> type=ModVarScene parameters=invader2Count,=,1,"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17212"/><xsl:text>GDNode(outer *GD0Action0GDNodes) *GD</xsl:text><xsl:value-of select="$node17212"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node17212"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node17212"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17212"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.Invader2Count = 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17212"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17212"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.Invader2Count = 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17212"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17212"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
type GD</xsl:text><xsl:value-of select="$node17230"/><xsl:text>GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17230"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17230"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17230"/><xsl:text> = "B: Action nodeId=N82766 - </xsl:text><xsl:value-of select="$node17230"/><xsl:text> type=ModVarScene parameters=invader3Count,=,1,"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17230"/><xsl:text>GDNode(outer *GD0Action0GDNodes) *GD</xsl:text><xsl:value-of select="$node17230"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node17230"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node17230"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17230"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.Invader3Count = 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17230"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17230"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.Invader3Count = 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17230"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17230"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
type GD</xsl:text><xsl:value-of select="$node17284"/><xsl:text>GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17284"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17284"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17284"/><xsl:text> = "B: Action nodeId=N82820 - </xsl:text><xsl:value-of select="$node17284"/><xsl:text> type=ModVarScene parameters=enemyCount,=,24,"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17284"/><xsl:text>GDNode(outer *GD0Action0GDNodes) *GD</xsl:text><xsl:value-of select="$node17284"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node17284"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node17284"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17284"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.EnemyCount = 24
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17284"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17284"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.EnemyCount = 24
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17284"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17284"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
type GD</xsl:text><xsl:value-of select="$node17302"/><xsl:text>GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17302"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17302"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17302"/><xsl:text> = "B: Action nodeId=N82838 - </xsl:text><xsl:value-of select="$node17302"/><xsl:text> type=ModVarScene parameters=bombCount,=,0,"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17302"/><xsl:text>GDNode(outer *GD0Action0GDNodes) *GD</xsl:text><xsl:value-of select="$node17302"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node17302"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node17302"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17302"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.BombCount = 0
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17302"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17302"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.BombCount = 0
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17302"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17302"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
type GD</xsl:text><xsl:value-of select="$node17320"/><xsl:text>GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17320"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17320"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17320"/><xsl:text> = "B: Action nodeId=N82856 - </xsl:text><xsl:value-of select="$node17320"/><xsl:text> type=ModVarScene parameters=BOMB_MAX,=,4,"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17320"/><xsl:text>GDNode(outer *GD0Action0GDNodes) *GD</xsl:text><xsl:value-of select="$node17320"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node17320"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node17320"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17320"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.BOMB_MAX = 4
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17320"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17320"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.BOMB_MAX = 4
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17320"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17320"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=3 conditionEventPosition=2 
type GD</xsl:text><xsl:value-of select="$node17421"/><xsl:text>GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17421"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17421"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17421"/><xsl:text> = "B: Action nodeId=N82957 - </xsl:text><xsl:value-of select="$node17421"/><xsl:text> type=SetX parameters=Left,=,0,"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17421"/><xsl:text>GDNode(outer *GD0Action0GDNodes) *GD</xsl:text><xsl:value-of select="$node17421"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node17421"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node17421"/><xsl:text>)
            this.initFields()
        return this
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17421"/><xsl:text>GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var LeftGDGameLayerList IBasicArrayList = this.Globals.LeftGDGameLayerList; _ = LeftGDGameLayerList
                var size2 int = LeftGDGameLayerList.Size(); _ = size2
                var LeftGDGameLayer *GDGameLayer; _ = LeftGDGameLayer
                var Left *Left; _ = Left
                for index2 := int(0); index2 &lt; size2; index2++ {
                    LeftGDGameLayer = func() *GDGameLayer { value := any(LeftGDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Left = func() *Left { value := any(LeftGDGameLayer.GdObject); if value == nil { var zero *Left; return zero }; return value.(*Left) }()
                    Left.SetX(0)
                    LeftGDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17421"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17421"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var LeftGDGameLayer *GDGameLayer = gameLayerArray[10]; _ = LeftGDGameLayer
                var Left *Left = func() *Left { value := any(LeftGDGameLayer.GdObject); if value == nil { var zero *Left; return zero }; return value.(*Left) }(); _ = Left
                Left.SetX(0)
                LeftGDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17421"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17421"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetX(x)
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=4 conditionEventPosition=2 
type GD</xsl:text><xsl:value-of select="$node17484"/><xsl:text>GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17484"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17484"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17484"/><xsl:text> = "B: Action nodeId=N83020 - </xsl:text><xsl:value-of select="$node17484"/><xsl:text> type=SetY parameters=Right,=,this.gdUtil.SceneWindowHeight() - Right.Height(null),"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17484"/><xsl:text>GDNode(outer *GD0Action0GDNodes) *GD</xsl:text><xsl:value-of select="$node17484"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node17484"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node17484"/><xsl:text>)
            this.initFields()
        return this
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17484"/><xsl:text>GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var RightGDGameLayerList IBasicArrayList = this.Globals.RightGDGameLayerList; _ = RightGDGameLayerList
                var size2 int = RightGDGameLayerList.Size(); _ = size2
                var RightGDGameLayer *GDGameLayer; _ = RightGDGameLayer
                var Right *Right; _ = Right
                for index2 := int(0); index2 &lt; size2; index2++ {
                    RightGDGameLayer = func() *GDGameLayer { value := any(RightGDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Right = func() *Right { value := any(RightGDGameLayer.GdObject); if value == nil { var zero *Right; return zero }; return value.(*Right) }()
                    Right.SetY(this.GdUtil.SceneWindowHeight() - Right.Height(nil))
                    RightGDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17484"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17484"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var RightGDGameLayer *GDGameLayer = gameLayerArray[11]; _ = RightGDGameLayer
                var Right *Right = func() *Right { value := any(RightGDGameLayer.GdObject); if value == nil { var zero *Right; return zero }; return value.(*Right) }(); _ = Right
                Right.SetY(this.GdUtil.SceneWindowHeight() - Right.Height(nil))
                RightGDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17484"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17484"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetY(y)
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=5 conditionEventPosition=2 
type GD</xsl:text><xsl:value-of select="$node17511"/><xsl:text>GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17511"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17511"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17511"/><xsl:text> = "B: Action nodeId=N83047 - </xsl:text><xsl:value-of select="$node17511"/><xsl:text> type=SetX parameters=Fire,=,this.gdUtil.SceneWindowWidth() - Fire.Width(null),"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17511"/><xsl:text>GDNode(outer *GD0Action0GDNodes) *GD</xsl:text><xsl:value-of select="$node17511"/><xsl:text>GDNode {
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>        this := &amp;GD</xsl:text><xsl:value-of select="$node17511"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node17511"/><xsl:text>)
            this.initFields()
        return this
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17511"/><xsl:text>GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var FireGDGameLayerList IBasicArrayList = this.Globals.FireGDGameLayerList; _ = FireGDGameLayerList
                var size2 int = FireGDGameLayerList.Size(); _ = size2
                var FireGDGameLayer *GDGameLayer; _ = FireGDGameLayer
                var Fire *Fire; _ = Fire
                for index2 := int(0); index2 &lt; size2; index2++ {
                    FireGDGameLayer = func() *GDGameLayer { value := any(FireGDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Fire = func() *Fire { value := any(FireGDGameLayer.GdObject); if value == nil { var zero *Fire; return zero }; return value.(*Fire) }()
                    Fire.SetX(this.GdUtil.SceneWindowWidth() - Fire.Width(nil))
                    FireGDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17511"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17511"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var FireGDGameLayer *GDGameLayer = gameLayerArray[12]; _ = FireGDGameLayer
                var Fire *Fire = func() *Fire { value := any(FireGDGameLayer.GdObject); if value == nil { var zero *Fire; return zero }; return value.(*Fire) }(); _ = Fire
                Fire.SetX(this.GdUtil.SceneWindowWidth() - Fire.Width(nil))
                FireGDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17511"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17511"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetX(x)
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=6 conditionEventPosition=2 
type GD</xsl:text><xsl:value-of select="$node17574"/><xsl:text>GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17574"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17574"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17574"/><xsl:text> = "B: Action nodeId=N83110 - </xsl:text><xsl:value-of select="$node17574"/><xsl:text> type=SetY parameters=Ship,=,this.gdUtil.SceneWindowHeight() - Ship.Height(null) - (this.gdUtil.SceneWindowHeight() / 10),"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17574"/><xsl:text>GDNode(outer *GD0Action0GDNodes) *GD</xsl:text><xsl:value-of select="$node17574"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node17574"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node17574"/><xsl:text>)
            this.initFields()
        return this
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17574"/><xsl:text>GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var ShipGDGameLayerList IBasicArrayList = this.Globals.ShipGDGameLayerList; _ = ShipGDGameLayerList
                var size2 int = ShipGDGameLayerList.Size(); _ = size2
                var ShipGDGameLayer *GDGameLayer; _ = ShipGDGameLayer
                var Ship *Ship; _ = Ship
                for index2 := int(0); index2 &lt; size2; index2++ {
                    ShipGDGameLayer = func() *GDGameLayer { value := any(ShipGDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Ship = func() *Ship { value := any(ShipGDGameLayer.GdObject); if value == nil { var zero *Ship; return zero }; return value.(*Ship) }()
                    Ship.SetY(this.GdUtil.SceneWindowHeight() - Ship.Height(nil) - (this.GdUtil.SceneWindowHeight() / 10))
                    ShipGDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17574"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17574"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var ShipGDGameLayer *GDGameLayer = gameLayerArray[7]; _ = ShipGDGameLayer
                var Ship *Ship = func() *Ship { value := any(ShipGDGameLayer.GdObject); if value == nil { var zero *Ship; return zero }; return value.(*Ship) }(); _ = Ship
                Ship.SetY(this.GdUtil.SceneWindowHeight() - Ship.Height(nil) - (this.GdUtil.SceneWindowHeight() / 10))
                ShipGDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17574"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17574"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetY(y)
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=8 conditionEventPosition=2 
type GD17634GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_17634 string
}


func (this *GD17634GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_17634 = "B: Action nodeId=N83170 - 17634 type=BuiltinExternalLayouts::CreateObjectsFromExternalLayout parameters=,LandscapeBases,0,0,1,"
}
    

    func NewGD17634GDNode(outer *GD0Action0GDNodes) *GD17634GDNode {
        this := &amp;GD17634GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(17634)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD17634GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gdLayoutGDNodes *GD0SpecialAnimationExternalLayoutGDNodes = GD0SpecialAnimationExternalLayoutGDNodes_GetInstance(); _ = gdLayoutGDNodes
            var LAYOUT string = "LandscapeBases"; _ = LAYOUT
            var size int = gdLayoutGDNodes.LayoutNameList.Size(); _ = size
            var key string; _ = key
            var index int = 0; _ = index
            for index &lt; size {
                key = func() string { value := any(gdLayoutGDNodes.LayoutNameList.Get(index)); if value == nil { var zero string; return zero }; return value.(string) }()
                if this.TsUtil.CompareTo(key, LAYOUT) == 0 {
                    break
                }
                index++
            }
            var layoutGDNode *GDNode = func() *GDNode { value := any(gdLayoutGDNodes.LayoutGDNodeList.Get(index)); if value == nil { var zero *GDNode; return zero }; return value.(*GDNode) }(); _ = layoutGDNode
            layoutGDNode.Process()
            return true
    }
    

    // throws Exception
    func (this *GD17634GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            return this.Process()
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=12 
type GD17864GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_17864 string
}


func (this *GD17864GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_17864 = "B: Action nodeId=N83400 - 17864 type=ResizableCapability::ResizableBehavior::SetSize parameters=Background,Resizable,this.gdUtil.SceneWindowWidth() + 30,this.gdUtil.SceneWindowHeight() + 30,"
}
    

    func NewGD17864GDNode(outer *GD0Action0GDNodes) *GD17864GDNode {
        this := &amp;GD17864GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(17864)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD17864GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_17864, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BackgroundGDGameLayerList IBasicArrayList = this.Globals.BackgroundGDGameLayerList; _ = BackgroundGDGameLayerList
                var size int = BackgroundGDGameLayerList.Size(); _ = size
                var BackgroundGDGameLayer *GDGameLayer; _ = BackgroundGDGameLayer
                var Background *Background; _ = Background
                for index := int(0); index &lt; size; index++ {
                    BackgroundGDGameLayer = func() *GDGameLayer { value := any(BackgroundGDGameLayerList.Get(index)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Background = func() *Background { value := any(BackgroundGDGameLayer.GdObject); if value == nil { var zero *Background; return zero }; return value.(*Background) }()
                    Background.UpdateSize(this.GdUtil.SceneWindowWidth() + 30, int(this.GdUtil.SceneWindowHeight()) + 30)
                    BackgroundGDGameLayer.UpdateSize()
                    BackgroundGDGameLayer.SetScalable()
                    BackgroundGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD17864GDNode) ProcessIndex(index int) bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_17864, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BackgroundGDGameLayerList IBasicArrayList = this.Globals.BackgroundGDGameLayerList; _ = BackgroundGDGameLayerList
                var BackgroundGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(BackgroundGDGameLayerList.Get(index)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = BackgroundGDGameLayer
                var Background *Background = func() *Background { value := any(BackgroundGDGameLayer.GdObject); if value == nil { var zero *Background; return zero }; return value.(*Background) }(); _ = Background
                Background.UpdateSize(this.GdUtil.SceneWindowWidth() + 30, int(this.GdUtil.SceneWindowHeight()) + 30)
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>                BackgroundGDGameLayer.UpdateSize()
                BackgroundGDGameLayer.SetScalable()
                BackgroundGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD17864GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD17864GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_17864, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BackgroundGDGameLayer *GDGameLayer = gameLayerArray[8]; _ = BackgroundGDGameLayer
                var Background *Background = func() *Background { value := any(BackgroundGDGameLayer.GdObject); if value == nil { var zero *Background; return zero }; return value.(*Background) }(); _ = Background
                Background.UpdateSize(this.GdUtil.SceneWindowWidth() + 30, int(this.GdUtil.SceneWindowHeight()) + 30)
                BackgroundGDGameLayer.UpdateSize()
                BackgroundGDGameLayer.SetScalable()
                BackgroundGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD17864GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD17864GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=2 conditionEventPosition=12 
type GD17933GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_17933 string
}


func (this *GD17933GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_17933 = "B: Action nodeId=N83469 - 17933 type=SetX parameters=Base,+,75,"
}
    

    func NewGD17933GDNode(outer *GD0Action0GDNodes) *GD17933GDNode {
        this := &amp;GD17933GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(17933)
            this.initFields()
        return this
    }
    

    func (this *GD17933GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_17933, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var BaseGDGameLayerList IBasicArrayList = this.Globals.BaseGDGameLayerList; _ = BaseGDGameLayerList
                var size2 int = BaseGDGameLayerList.Size(); _ = size2
                var BaseGDGameLayer *GDGameLayer; _ = BaseGDGameLayer
                var Base *Base; _ = Base
                for index2 := int(0); index2 &lt; size2; index2++ {
                    BaseGDGameLayer = func() *GDGameLayer { value := any(BaseGDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Base = func() *Base { value := any(BaseGDGameLayer.GdObject); if value == nil { var zero *Base; return zero }; return value.(*Base) }()
                    Base.SetX(Base.XP + 75)
                    BaseGDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD17933GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD17933GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_17933, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BaseGDGameLayer *GDGameLayer = gameLayerArray[19]; _ = BaseGDGameLayer
                var Base *Base = func() *Base { value := any(BaseGDGameLayer.GdObject); if value == nil { var zero *Base; return zero }; return value.(*Base) }(); _ = Base
                Base.SetX(Base.XP + 75)
                BaseGDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD17933GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD17933GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetX(x)
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=14 conditionEventPosition=2 
type GD18132GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18132 string
    __W string
}


func (this *GD18132GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18132 = "B: Action nodeId=N83668 - 18132 type=ModVarGlobalTxt parameters=player_hold_num0_key,=,w,"
        this.__W = "w"
}
    

    func NewGD18132GDNode(outer *GD0Action0GDNodes) *GD18132GDNode {
        this := &amp;GD18132GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18132)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18132GDNode) Process() bool {
            this.GDNode.ProcessStats()
            this.GameGlobals.Player_hold_num0_key = this.__W
            return true
    }
    

    // throws Exception
    func (this *GD18132GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18132GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18132, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.GameGlobals.Player_hold_num0_key = "w"
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18132GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18132GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=14 conditionEventPosition=2 
type GD18150GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18150 string
    __D string
}


func (this *GD18150GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18150 = "B: Action nodeId=N83686 - 18150 type=ModVarGlobalTxt parameters=player_turnright_key,=,d,"
        this.__D = "d"
}
    

    func NewGD18150GDNode(outer *GD0Action0GDNodes) *GD18150GDNode {
        this := &amp;GD18150GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18150)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18150GDNode) Process() bool {
            this.GDNode.ProcessStats()
            this.GameGlobals.Player_turnright_key = this.__D
            return true
    }
    

    // throws Exception
    func (this *GD18150GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18150GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18150, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.GameGlobals.Player_turnright_key = "d"
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18150GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18150GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=5 conditionEventPosition= 
type GD18264GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18264 string
}


func (this *GD18264GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18264 = "B: Action nodeId=N83800 - 18264 type=SetNumberVariable parameters=controlsTimeoutTime,=,gameTickTimeDelayHelper.startTime,"
}
    

    func NewGD18264GDNode(outer *GD0Action0GDNodes) *GD18264GDNode {
        this := &amp;GD18264GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18264)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18264GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
            this.GameGlobals.ControlsTimeoutTime = this.GameTickTimeDelayHelper.StartTime
            return true
    }
    

    // throws Exception
    func (this *GD18264GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18264GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18264, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.GameGlobals.ControlsTimeoutTime = this.GameTickTimeDelayHelper.StartTime
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18264GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18264GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=5 conditionEventPosition= 
type GD18282GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18282 string
}


func (this *GD18282GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18282 = "B: Action nodeId=N83818 - 18282 type=SetX parameters=Fire,=,this.gdUtil.SceneWindowWidth() - Fire.Width(null),"
}
    

    func NewGD18282GDNode(outer *GD0Action0GDNodes) *GD18282GDNode {
        this := &amp;GD18282GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18282)
            this.initFields()
        return this
    }
    

    func (this *GD18282GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18282, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var FireGDGameLayerList IBasicArrayList = this.Globals.FireGDGameLayerList; _ = FireGDGameLayerList
                var size2 int = FireGDGameLayerList.Size(); _ = size2
                var FireGDGameLayer *GDGameLayer; _ = FireGDGameLayer
                var Fire *Fire; _ = Fire
                for index2 := int(0); index2 &lt; size2; index2++ {
                    FireGDGameLayer = func() *GDGameLayer { value := any(FireGDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Fire = func() *Fire { value := any(FireGDGameLayer.GdObject); if value == nil { var zero *Fire; return zero }; return value.(*Fire) }()
                    Fire.SetX(this.GdUtil.SceneWindowWidth() - Fire.Width(nil))
                    FireGDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD18282GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18282GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18282, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var FireGDGameLayerList IBasicArrayList = this.Globals.FireGDGameLayerList; _ = FireGDGameLayerList
                if FireGDGameLayerList.Size() == 0 {
                    tryControl1, tryResult1 = 1, false; return
                }
                var FireGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(FireGDGameLayerList.Get(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = FireGDGameLayer
                var Fire *Fire = func() *Fire { value := any(FireGDGameLayer.GdObject); if value == nil { var zero *Fire; return zero }; return value.(*Fire) }(); _ = Fire
                Fire.SetX(this.GdUtil.SceneWindowWidth() - Fire.Width(nil))
                FireGDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18282GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18282GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetX(x)
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=6 conditionEventPosition= 
type GD18324GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18324 string
}


func (this *GD18324GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18324 = "B: Action nodeId=N83860 - 18324 type=HideLayer parameters=,Overlay,"
}
    

    func NewGD18324GDNode(outer *GD0Action0GDNodes) *GD18324GDNode {
        this := &amp;GD18324GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18324)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18324GDNode) Process() bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD18324GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18324GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18324, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                tryControl1, tryResult1 = 1, this.Process(); return
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18324GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18324GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=6 conditionEventPosition= 
type GD18350GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18350 string
}


func (this *GD18350GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18350 = "B: Action nodeId=N83886 - 18350 type=Hide parameters=Right,"
}
    

    func NewGD18350GDNode(outer *GD0Action0GDNodes) *GD18350GDNode {
        this := &amp;GD18350GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18350)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18350GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gdGameLayerList IBasicArrayList = this.Globals.RightGDGameLayerList; _ = gdGameLayerList
            var size2 int = gdGameLayerList.Size(); _ = size2
            var gdGameLayer *GDGameLayer; _ = gdGameLayer
            for index2 := int(0); index2 &lt; size2; index2++ {
                gdGameLayer = func() *GDGameLayer { value := any(gdGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                gdGameLayer.SetVisible(false)
            }
            return true
    }
    

    // throws Exception
    func (this *GD18350GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessIndexStats(index3)
            var gdGameLayerList IBasicArrayList = this.Globals.RightGDGameLayerList; _ = gdGameLayerList
            var gdGameLayer *GDGameLayer = func() *GDGameLayer { value := any(gdGameLayerList.Get(index3)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = gdGameLayer
            gdGameLayer.SetVisible(false)
            return true
    }
    

    // throws Exception
    func (this *GD18350GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18350GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18350, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var RightGDGameLayerList IBasicArrayList = this.Globals.RightGDGameLayerList; _ = RightGDGameLayerList
                if RightGDGameLayerList.Size() == 0 {
                    tryControl1, tryResult1 = 1, false; return
                }
                var RightGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(RightGDGameLayerList.Get(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = RightGDGameLayer
                var Right *Right = func() *Right { value := any(RightGDGameLayer.GdObject); if value == nil { var zero *Right; return zero }; return value.(*Right) }(); _ = Right
                RightGDGameLayer.SetVisible(false)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18350GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18350GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=6 conditionEventPosition= 
type GD18362GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18362 string
}


func (this *GD18362GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18362 = "B: Action nodeId=N83898 - 18362 type=Hide parameters=Fire,"
}
    

    func NewGD18362GDNode(outer *GD0Action0GDNodes) *GD18362GDNode {
        this := &amp;GD18362GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18362)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18362GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gdGameLayerList IBasicArrayList = this.Globals.FireGDGameLayerList; _ = gdGameLayerList
            var size2 int = gdGameLayerList.Size(); _ = size2
            var gdGameLayer *GDGameLayer; _ = gdGameLayer
            for index2 := int(0); index2 &lt; size2; index2++ {
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>                gdGameLayer = func() *GDGameLayer { value := any(gdGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                gdGameLayer.SetVisible(false)
            }
            return true
    }
    

    // throws Exception
    func (this *GD18362GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessIndexStats(index3)
            var gdGameLayerList IBasicArrayList = this.Globals.FireGDGameLayerList; _ = gdGameLayerList
            var gdGameLayer *GDGameLayer = func() *GDGameLayer { value := any(gdGameLayerList.Get(index3)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = gdGameLayer
            gdGameLayer.SetVisible(false)
            return true
    }
    

    // throws Exception
    func (this *GD18362GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18362GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18362, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var FireGDGameLayerList IBasicArrayList = this.Globals.FireGDGameLayerList; _ = FireGDGameLayerList
                if FireGDGameLayerList.Size() == 0 {
                    tryControl1, tryResult1 = 1, false; return
                }
                var FireGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(FireGDGameLayerList.Get(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = FireGDGameLayer
                var Fire *Fire = func() *Fire { value := any(FireGDGameLayer.GdObject); if value == nil { var zero *Fire; return zero }; return value.(*Fire) }(); _ = Fire
                FireGDGameLayer.SetVisible(false)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18362GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18362GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=7 
type GD18402GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18402 string
}


func (this *GD18402GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18402 = "B: Action nodeId=N83938 - 18402 type=MettreX parameters=Invader1,+,20 * this.gdUtil.Variable(this.globals.enemyDirection),"
}
    

    func NewGD18402GDNode(outer *GD0Action0GDNodes) *GD18402GDNode {
        this := &amp;GD18402GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18402)
            this.initFields()
        return this
    }
    

    func (this *GD18402GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18402, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var Invader1GDGameLayerList IBasicArrayList = this.Globals.Invader1GDGameLayerList; _ = Invader1GDGameLayerList
                var size2 int = Invader1GDGameLayerList.Size(); _ = size2
                var Invader1GDGameLayer *GDGameLayer; _ = Invader1GDGameLayer
                var Invader1 *Invader1; _ = Invader1
                for index2 := int(0); index2 &lt; size2; index2++ {
                    Invader1GDGameLayer = func() *GDGameLayer { value := any(Invader1GDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Invader1 = func() *Invader1 { value := any(Invader1GDGameLayer.GdObject); if value == nil { var zero *Invader1; return zero }; return value.(*Invader1) }()
                    Invader1.SetX(Invader1.XP + 20 * this.GdUtil.Variable(this.Globals.EnemyDirection))
                    Invader1GDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD18402GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18402GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18402, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var Invader1GDGameLayer *GDGameLayer = gameLayerArray[4]; _ = Invader1GDGameLayer
                var Invader1 *Invader1 = func() *Invader1 { value := any(Invader1GDGameLayer.GdObject); if value == nil { var zero *Invader1; return zero }; return value.(*Invader1) }(); _ = Invader1
                Invader1.SetX(Invader1.XP + 20 * this.GdUtil.Variable(this.Globals.EnemyDirection))
                Invader1GDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18402GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18402GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetX(x)
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=7 
type GD18420GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18420 string
}


func (this *GD18420GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18420 = "B: Action nodeId=N83956 - 18420 type=MettreY parameters=Invader1,=,24 + (20 * this.gdUtil.Variable(this.globals.enemyRow)),"
}
    

    func NewGD18420GDNode(outer *GD0Action0GDNodes) *GD18420GDNode {
        this := &amp;GD18420GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18420)
            this.initFields()
        return this
    }
    

    func (this *GD18420GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18420, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var Invader1GDGameLayerList IBasicArrayList = this.Globals.Invader1GDGameLayerList; _ = Invader1GDGameLayerList
                var size2 int = Invader1GDGameLayerList.Size(); _ = size2
                var Invader1GDGameLayer *GDGameLayer; _ = Invader1GDGameLayer
                var Invader1 *Invader1; _ = Invader1
                for index2 := int(0); index2 &lt; size2; index2++ {
                    Invader1GDGameLayer = func() *GDGameLayer { value := any(Invader1GDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Invader1 = func() *Invader1 { value := any(Invader1GDGameLayer.GdObject); if value == nil { var zero *Invader1; return zero }; return value.(*Invader1) }()
                    Invader1.SetY(24 + (20 * this.GdUtil.Variable(this.Globals.EnemyRow)))
                    Invader1GDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD18420GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18420GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18420, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var Invader1GDGameLayer *GDGameLayer = gameLayerArray[4]; _ = Invader1GDGameLayer
                var Invader1 *Invader1 = func() *Invader1 { value := any(Invader1GDGameLayer.GdObject); if value == nil { var zero *Invader1; return zero }; return value.(*Invader1) }(); _ = Invader1
                Invader1.SetY(24 + (20 * this.GdUtil.Variable(this.Globals.EnemyRow)))
                Invader1GDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18420GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18420GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetY(y)
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=2 conditionEventPosition=7 
type GD18574GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18574 string
}


func (this *GD18574GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18574 = "B: Action nodeId=N84110 - 18574 type=MettreY parameters=Invader2,=,88 + (20 * this.gdUtil.Variable(this.globals.enemyRow)),"
}
    

    func NewGD18574GDNode(outer *GD0Action0GDNodes) *GD18574GDNode {
        this := &amp;GD18574GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18574)
            this.initFields()
        return this
    }
    

    func (this *GD18574GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18574, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var Invader2GDGameLayerList IBasicArrayList = this.Globals.Invader2GDGameLayerList; _ = Invader2GDGameLayerList
                var size2 int = Invader2GDGameLayerList.Size(); _ = size2
                var Invader2GDGameLayer *GDGameLayer; _ = Invader2GDGameLayer
                var Invader2 *Invader2; _ = Invader2
                for index2 := int(0); index2 &lt; size2; index2++ {
                    Invader2GDGameLayer = func() *GDGameLayer { value := any(Invader2GDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Invader2 = func() *Invader2 { value := any(Invader2GDGameLayer.GdObject); if value == nil { var zero *Invader2; return zero }; return value.(*Invader2) }()
                    Invader2.SetY(88 + (20 * this.GdUtil.Variable(this.Globals.EnemyRow)))
                    Invader2GDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD18574GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18574GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18574, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var Invader2GDGameLayer *GDGameLayer = gameLayerArray[5]; _ = Invader2GDGameLayer
                var Invader2 *Invader2 = func() *Invader2 { value := any(Invader2GDGameLayer.GdObject); if value == nil { var zero *Invader2; return zero }; return value.(*Invader2) }(); _ = Invader2
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>                Invader2.SetY(88 + (20 * this.GdUtil.Variable(this.Globals.EnemyRow)))
                Invader2GDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18574GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18574GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetY(y)
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=2 conditionEventPosition=7 
type GD18592GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18592 string
}


func (this *GD18592GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18592 = "B: Action nodeId=N84128 - 18592 type=ModVarScene parameters=randomValue,=,this.gdUtil.Random(30),"
}
    

    func NewGD18592GDNode(outer *GD0Action0GDNodes) *GD18592GDNode {
        this := &amp;GD18592GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18592)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18592GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18592, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.RandomValue = this.GdUtil.Random(30)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD18592GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18592GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18592, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var Invader2GDGameLayer *GDGameLayer = gameLayerArray[5]; _ = Invader2GDGameLayer
                var Invader2 *Invader2 = func() *Invader2 { value := any(Invader2GDGameLayer.GdObject); if value == nil { var zero *Invader2; return zero }; return value.(*Invader2) }(); _ = Invader2
                this.Globals.RandomValue = this.GdUtil.Random(30)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18592GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18592GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=2 
type GD18660GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18660 string
    CreatedGameLayer ICollidableDestroyableDamageableLayer
}


func (this *GD18660GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18660 = "B: Action nodeId=N84196 - 18660 type=Create parameters=,Bomb,Invader2.X() + (Invader2.Width(null) / 2),Invader2.Y(),,"
        this.CreatedGameLayer = CollidableDestroyableDamageableLayer_GetNullInstance()
}
    

    func NewGD18660GDNode(outer *GD0Action0GDNodes) *GD18660GDNode {
        this := &amp;GD18660GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18660)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18660GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
            var Invader2GDGameLayer *GDGameLayer = gameLayerArray[5]; _ = Invader2GDGameLayer
            var Invader2 *Invader2 = func() *Invader2 { value := any(Invader2GDGameLayer.GdObject); if value == nil { var zero *Invader2; return zero }; return value.(*Invader2) }(); _ = Invader2
            var BombGDGameLayerList IBasicArrayList = this.Globals.BombGDGameLayerList; _ = BombGDGameLayerList
            var Bomb *Bomb = func() *Bomb { value := any(this.GdObjectsFactory.BombGDObjectFactory.Get((int((this.ImageResources.BombHeight(0)))), (int((this.ImageResources.BombHeight(0)))), this.Globals.BOMB_OBJECT_NAME)); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb
            Bomb.Set(this.StringUtil.EMPTY_STRING, Invader2.X() + (Invader2.Width(nil) / 2), Invader2.Y(), 6)
            this.ProcessCreateWithGDObject(Bomb)
            this.ProcessEnd()
            return true
    }
    

    // throws Exception
    func (this *GD18660GDNode) ProcessCreate() bool {
            this.GDNode.ProcessStats()
            var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
            var Invader2GDGameLayer *GDGameLayer = gameLayerArray[5]; _ = Invader2GDGameLayer
            var Invader2 *Invader2 = func() *Invader2 { value := any(Invader2GDGameLayer.GdObject); if value == nil { var zero *Invader2; return zero }; return value.(*Invader2) }(); _ = Invader2
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>            var BombGDGameLayerList IBasicArrayList = this.Globals.BombGDGameLayerList; _ = BombGDGameLayerList
            var Bomb *Bomb = func() *Bomb { value := any(this.GdObjectsFactory.BombGDObjectFactory.Get((int((this.ImageResources.BombHeight(0)))), (int((this.ImageResources.BombHeight(0)))), this.Globals.BOMB_OBJECT_NAME)); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb
            Bomb.Set(this.StringUtil.EMPTY_STRING, Invader2.X() + (Invader2.Width(nil) / 2), Invader2.Y(), 6)
            this.ProcessCreateWithGDObject(Bomb)
            return true
    }
    

    // throws Exception
    func (this *GD18660GDNode) ProcessCreateWithGDObject(gdObject *GDObject) bool {
            this.GDNode.ProcessCreateStats(gdObject)
            var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
            var BombGDGameLayer *GDGameLayer; _ = BombGDGameLayer
            if this.Globals.BombCacheGDGameLayerList.Size() &lt; 1 {
                if int(this.GameGlobals.CreationIndex[16]) == Integer_MAX_VALUE {
                    this.GameGlobals.CreationIndex[16] = 0
                }
                BombGDGameLayer = this.Resources.BombGDGameLayerFactory.Create(0, fmt.Sprint(stringBuilder.Append(this.Globals.BOMB_OBJECT_NAME).Append(CommonSeps_GetInstance().UNDERSCORE).Appendint(int(this.GameGlobals.CreationIndex[16]))), gdObject, this.Scale, this.Scale, GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
                this.GameGlobals.CreationIndex[16] = this.GameGlobals.CreationIndex[16] + 1
            } else {
                BombGDGameLayer = func() *GDGameLayer { value := any(this.Globals.BombCacheGDGameLayerList.RemoveAt(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                BombGDGameLayer.SetGDObject(gdObject)
            }
            var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
            var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
            this.GameGlobals.TempGameLayerArray[16] = BombGDGameLayer
            BombGDGameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
            this.Globals.BombGDGameLayerList.Add(BombGDGameLayer)
            this.CreatedGameLayer = BombGDGameLayer
            return false
    }
    

    // throws Exception
    func (this *GD18660GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18660GDNode) ProcessCreateGD(gameLayerArray []*GDGameLayer) bool {
            var Invader2GDGameLayer *GDGameLayer = gameLayerArray[5]; _ = Invader2GDGameLayer
            var Invader2 *Invader2 = func() *Invader2 { value := any(Invader2GDGameLayer.GdObject); if value == nil { var zero *Invader2; return zero }; return value.(*Invader2) }(); _ = Invader2
            var BombGDGameLayerList IBasicArrayList = this.Globals.BombGDGameLayerList; _ = BombGDGameLayerList
            var Bomb *Bomb = func() *Bomb { value := any(this.GdObjectsFactory.BombGDObjectFactory.Get((int((this.ImageResources.BombHeight(0)))), (int((this.ImageResources.BombHeight(0)))), this.Globals.BOMB_OBJECT_NAME)); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb
            Bomb.Set(this.StringUtil.EMPTY_STRING, Invader2.X() + (Invader2.Width(nil) / 2), Invader2.Y(), 6)
            this.ProcessCreateWithGDObject(Bomb)
            return false
    }
    

    // throws Exception
    func (this *GD18660GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18660, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var Invader2GDGameLayer *GDGameLayer = gameLayerArray[5]; _ = Invader2GDGameLayer
                var Invader2 *Invader2 = func() *Invader2 { value := any(Invader2GDGameLayer.GdObject); if value == nil { var zero *Invader2; return zero }; return value.(*Invader2) }(); _ = Invader2
                var BombGDGameLayerList IBasicArrayList = this.Globals.BombGDGameLayerList; _ = BombGDGameLayerList
                var Bomb *Bomb = func() *Bomb { value := any(this.GdObjectsFactory.BombGDObjectFactory.Get((int((this.ImageResources.BombHeight(0)))), (int((this.ImageResources.BombHeight(0)))), this.Globals.BOMB_OBJECT_NAME)); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb
                Bomb.Set(this.StringUtil.EMPTY_STRING, Invader2.X() + (Invader2.Width(nil) / 2), Invader2.Y(), 6)
                this.ProcessCreateWithGDObject(Bomb)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18660GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18660GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }
    

    // throws Exception
    func (this *GD18660GDNode) ProcessEnd() {
            this.GDNode.ProcessEndStats()
            if this.CreatedGameLayer != CollidableDestroyableDamageableLayer_GetNullInstance() {
                var BombGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(this.CreatedGameLayer); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = BombGDGameLayer
                BombGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
                var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
                allBinaryGameLayerManager.Insert(BombGDGameLayer)
            } else {
            }
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=2 
type GD18682GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18682 string
}


func (this *GD18682GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18682 = "B: Action nodeId=N84218 - 18682 type=ModVarScene parameters=bombCount,+,1,"
}
    

    func NewGD18682GDNode(outer *GD0Action0GDNodes) *GD18682GDNode {
        this := &amp;GD18682GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18682)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18682GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18682, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.BombCount += 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD18682GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18682GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18682, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var Invader2GDGameLayer *GDGameLayer = gameLayerArray[5]; _ = Invader2GDGameLayer
                var Invader2 *Invader2 = func() *Invader2 { value := any(Invader2GDGameLayer.GdObject); if value == nil { var zero *Invader2; return zero }; return value.(*Invader2) }(); _ = Invader2
                this.Globals.BombCount += 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18682GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18682GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=3 conditionEventPosition=7 
type GD18734GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18734 string
}


func (this *GD18734GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18734 = "B: Action nodeId=N84270 - 18734 type=MettreY parameters=Invader3,=,152 + (20 * this.gdUtil.Variable(this.globals.enemyRow)),"
}
    

    func NewGD18734GDNode(outer *GD0Action0GDNodes) *GD18734GDNode {
        this := &amp;GD18734GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18734)
            this.initFields()
        return this
    }
    

    func (this *GD18734GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18734, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var Invader3GDGameLayerList IBasicArrayList = this.Globals.Invader3GDGameLayerList; _ = Invader3GDGameLayerList
                var size2 int = Invader3GDGameLayerList.Size(); _ = size2
                var Invader3GDGameLayer *GDGameLayer; _ = Invader3GDGameLayer
                var Invader3 *Invader3; _ = Invader3
                for index2 := int(0); index2 &lt; size2; index2++ {
                    Invader3GDGameLayer = func() *GDGameLayer { value := any(Invader3GDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Invader3 = func() *Invader3 { value := any(Invader3GDGameLayer.GdObject); if value == nil { var zero *Invader3; return zero }; return value.(*Invader3) }()
                    Invader3.SetY(152 + (20 * this.GdUtil.Variable(this.Globals.EnemyRow)))
                    Invader3GDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD18734GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18734GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18734, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var Invader3GDGameLayer *GDGameLayer = gameLayerArray[6]; _ = Invader3GDGameLayer
                var Invader3 *Invader3 = func() *Invader3 { value := any(Invader3GDGameLayer.GdObject); if value == nil { var zero *Invader3; return zero }; return value.(*Invader3) }(); _ = Invader3
                Invader3.SetY(152 + (20 * this.GdUtil.Variable(this.Globals.EnemyRow)))
                Invader3GDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18734GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18734GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetY(y)
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=3 conditionEventPosition=7 
type GD18752GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18752 string
}


func (this *GD18752GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18752 = "B: Action nodeId=N84288 - 18752 type=ModVarScene parameters=randomValue,=,this.gdUtil.Random(30),"
}
    

    func NewGD18752GDNode(outer *GD0Action0GDNodes) *GD18752GDNode {
        this := &amp;GD18752GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18752)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18752GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18752, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.RandomValue = this.GdUtil.Random(30)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD18752GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18752GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18752, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var Invader3GDGameLayer *GDGameLayer = gameLayerArray[6]; _ = Invader3GDGameLayer
                var Invader3 *Invader3 = func() *Invader3 { value := any(Invader3GDGameLayer.GdObject); if value == nil { var zero *Invader3; return zero }; return value.(*Invader3) }(); _ = Invader3
                this.Globals.RandomValue = this.GdUtil.Random(30)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18752GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18752GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=3 
type GD</xsl:text><xsl:value-of select="$node18820"/><xsl:text>GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> string
    CreatedGameLayer ICollidableDestroyableDamageableLayer
}


func (this *GD</xsl:text><xsl:value-of select="$node18820"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node18820"/><xsl:text> = "B: Action nodeId=N84356 - </xsl:text><xsl:value-of select="$node18820"/><xsl:text> type=Create parameters=,Bomb,Invader3.X() + (Invader3.Width(null) / 2),Invader3.Y(),,"
        this.CreatedGameLayer = CollidableDestroyableDamageableLayer_GetNullInstance()
}
    

    func NewGD</xsl:text><xsl:value-of select="$node18820"/><xsl:text>GDNode(outer *GD0Action0GDNodes) *GD</xsl:text><xsl:value-of select="$node18820"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node18820"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node18820"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node18820"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
            var Invader3GDGameLayer *GDGameLayer = gameLayerArray[6]; _ = Invader3GDGameLayer
            var Invader3 *Invader3 = func() *Invader3 { value := any(Invader3GDGameLayer.GdObject); if value == nil { var zero *Invader3; return zero }; return value.(*Invader3) }(); _ = Invader3
            var BombGDGameLayerList IBasicArrayList = this.Globals.BombGDGameLayerList; _ = BombGDGameLayerList
            var Bomb *Bomb = func() *Bomb { value := any(this.GdObjectsFactory.BombGDObjectFactory.Get((int((this.ImageResources.BombHeight(0)))), (int((this.ImageResources.BombHeight(0)))), this.Globals.BOMB_OBJECT_NAME)); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb
            Bomb.Set(this.StringUtil.EMPTY_STRING, Invader3.X() + (Invader3.Width(nil) / 2), Invader3.Y(), 6)
            this.ProcessCreateWithGDObject(Bomb)
            this.ProcessEnd()
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node18820"/><xsl:text>GDNode) ProcessCreate() bool {
            this.GDNode.ProcessStats()
            var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
            var Invader3GDGameLayer *GDGameLayer = gameLayerArray[6]; _ = Invader3GDGameLayer
            var Invader3 *Invader3 = func() *Invader3 { value := any(Invader3GDGameLayer.GdObject); if value == nil { var zero *Invader3; return zero }; return value.(*Invader3) }(); _ = Invader3
            var BombGDGameLayerList IBasicArrayList = this.Globals.BombGDGameLayerList; _ = BombGDGameLayerList
            var Bomb *Bomb = func() *Bomb { value := any(this.GdObjectsFactory.BombGDObjectFactory.Get((int((this.ImageResources.BombHeight(0)))), (int((this.ImageResources.BombHeight(0)))), this.Globals.BOMB_OBJECT_NAME)); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb
            Bomb.Set(this.StringUtil.EMPTY_STRING, Invader3.X() + (Invader3.Width(nil) / 2), Invader3.Y(), 6)
            this.ProcessCreateWithGDObject(Bomb)
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node18820"/><xsl:text>GDNode) ProcessCreateWithGDObject(gdObject *GDObject) bool {
            this.GDNode.ProcessCreateStats(gdObject)
            var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
            var BombGDGameLayer *GDGameLayer; _ = BombGDGameLayer
            if this.Globals.BombCacheGDGameLayerList.Size() &lt; 1 {
                if int(this.GameGlobals.CreationIndex[16]) == Integer_MAX_VALUE {
                    this.GameGlobals.CreationIndex[16] = 0
                }
                BombGDGameLayer = this.Resources.BombGDGameLayerFactory.Create(0, fmt.Sprint(stringBuilder.Append(this.Globals.BOMB_OBJECT_NAME).Append(CommonSeps_GetInstance().UNDERSCORE).Appendint(int(this.GameGlobals.CreationIndex[16]))), gdObject, this.Scale, this.Scale, GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
                this.GameGlobals.CreationIndex[16] = this.GameGlobals.CreationIndex[16] + 1
            } else {
                BombGDGameLayer = func() *GDGameLayer { value := any(this.Globals.BombCacheGDGameLayerList.RemoveAt(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                BombGDGameLayer.SetGDObject(gdObject)
            }
            var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
            var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
            this.GameGlobals.TempGameLayerArray[16] = BombGDGameLayer
            BombGDGameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
            this.Globals.BombGDGameLayerList.Add(BombGDGameLayer)
            this.CreatedGameLayer = BombGDGameLayer
            return false
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node18820"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node18820"/><xsl:text>GDNode) ProcessCreateGD(gameLayerArray []*GDGameLayer) bool {
            var Invader3GDGameLayer *GDGameLayer = gameLayerArray[6]; _ = Invader3GDGameLayer
            var Invader3 *Invader3 = func() *Invader3 { value := any(Invader3GDGameLayer.GdObject); if value == nil { var zero *Invader3; return zero }; return value.(*Invader3) }(); _ = Invader3
            var BombGDGameLayerList IBasicArrayList = this.Globals.BombGDGameLayerList; _ = BombGDGameLayerList
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>            var Bomb *Bomb = func() *Bomb { value := any(this.GdObjectsFactory.BombGDObjectFactory.Get((int((this.ImageResources.BombHeight(0)))), (int((this.ImageResources.BombHeight(0)))), this.Globals.BOMB_OBJECT_NAME)); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb
            Bomb.Set(this.StringUtil.EMPTY_STRING, Invader3.X() + (Invader3.Width(nil) / 2), Invader3.Y(), 6)
            this.ProcessCreateWithGDObject(Bomb)
            return false
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node18820"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var Invader3GDGameLayer *GDGameLayer = gameLayerArray[6]; _ = Invader3GDGameLayer
                var Invader3 *Invader3 = func() *Invader3 { value := any(Invader3GDGameLayer.GdObject); if value == nil { var zero *Invader3; return zero }; return value.(*Invader3) }(); _ = Invader3
                var BombGDGameLayerList IBasicArrayList = this.Globals.BombGDGameLayerList; _ = BombGDGameLayerList
                var Bomb *Bomb = func() *Bomb { value := any(this.GdObjectsFactory.BombGDObjectFactory.Get((int((this.ImageResources.BombHeight(0)))), (int((this.ImageResources.BombHeight(0)))), this.Globals.BOMB_OBJECT_NAME)); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb
                Bomb.Set(this.StringUtil.EMPTY_STRING, Invader3.X() + (Invader3.Width(nil) / 2), Invader3.Y(), 6)
                this.ProcessCreateWithGDObject(Bomb)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node18820"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node18820"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node18820"/><xsl:text>GDNode) ProcessEnd() {
            this.GDNode.ProcessEndStats()
            if this.CreatedGameLayer != CollidableDestroyableDamageableLayer_GetNullInstance() {
                var BombGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(this.CreatedGameLayer); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = BombGDGameLayer
                BombGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
                var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
                allBinaryGameLayerManager.Insert(BombGDGameLayer)
            } else {
            }
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=3 
type GD18842GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18842 string
}


func (this *GD18842GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18842 = "B: Action nodeId=N84378 - 18842 type=ModVarScene parameters=bombCount,+,1,"
}
    

    func NewGD18842GDNode(outer *GD0Action0GDNodes) *GD18842GDNode {
        this := &amp;GD18842GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18842)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18842GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18842, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.BombCount += 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD18842GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18842GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18842, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var Invader3GDGameLayer *GDGameLayer = gameLayerArray[6]; _ = Invader3GDGameLayer
                var Invader3 *Invader3 = func() *Invader3 { value := any(Invader3GDGameLayer.GdObject); if value == nil { var zero *Invader3; return zero }; return value.(*Invader3) }(); _ = Invader3
                this.Globals.BombCount += 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18842GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18842GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=3 
type GD18860GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18860 string
}


func (this *GD18860GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18860 = "B: Action nodeId=N84396 - 18860 type=PlaySoundOnChannel parameters=,bomb_laserretro_003.ogg,3,30,100,,"
}
    

    func NewGD18860GDNode(outer *GD0Action0GDNodes) *GD18860GDNode {
        this := &amp;GD18860GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18860)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18860GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(this.ACTION_AS_STRING_18860, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var sound ISound = GDBombLaserretro003Sound_GetInstance(); _ = sound
                var player *PlayerComposite = func() *PlayerComposite { value := any(sound.GetPlayerP()); if value == nil { var zero *PlayerComposite; return zero }; return value.(*PlayerComposite) }(); _ = player
                var leftVolume int = 100; _ = leftVolume
                var rightVolume int = 100; _ = rightVolume
                var volume int = 100; _ = volume
                leftVolume = volume
                rightVolume = volume
                player.SetVolume(leftVolume, rightVolume)
                if !this.GameGlobals.ChannelSoundArray[3].Contains(sound) {
                    this.GameGlobals.ChannelSoundArray[3].Add(sound)
                }
                player.Start()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD18860GDNode) ProcessIndex(index int) bool {
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18860GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18860GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18860, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                tryControl1, tryResult1 = 1, this.Process(); return
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18860GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18860GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=6 
type GD18993GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18993 string
}


func (this *GD18993GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18993 = "B: Action nodeId=N84529 - 18993 type=ModVarScene parameters=enemyDirection,=,1,"
}
    

    func NewGD18993GDNode(outer *GD0Action0GDNodes) *GD18993GDNode {
        this := &amp;GD18993GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18993)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18993GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18993, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.EnemyDirection = 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD18993GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18993GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18993, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var EnemyGDGameLayer *GDGameLayer = gameLayerArray[0]; _ = EnemyGDGameLayer
                var Enemy *Enemy = func() *Enemy { value := any(EnemyGDGameLayer.GdObject); if value == nil { var zero *Enemy; return zero }; return value.(*Enemy) }(); _ = Enemy
                this.Globals.EnemyDirection = 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18993GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18993GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=6 
type GD19011GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_19011 string
}


func (this *GD19011GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_19011 = "B: Action nodeId=N84547 - 19011 type=ModVarScene parameters=enemyRow,+,1,"
}
    

    func NewGD19011GDNode(outer *GD0Action0GDNodes) *GD19011GDNode {
        this := &amp;GD19011GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(19011)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19011GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19011, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.EnemyRow += 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD19011GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD19011GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19011, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var EnemyGDGameLayer *GDGameLayer = gameLayerArray[0]; _ = EnemyGDGameLayer
                var Enemy *Enemy = func() *Enemy { value := any(EnemyGDGameLayer.GdObject); if value == nil { var zero *Enemy; return zero }; return value.(*Enemy) }(); _ = Enemy
                this.Globals.EnemyRow += 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD19011GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD19011GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=3 eventPosition=1 conditionEventPosition=1 
type GD19052GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_19052 string
}


func (this *GD19052GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_19052 = "B: Action nodeId=N84588 - 19052 type=ModVarScene parameters=delayNominator,-,100,"
}
    

    func NewGD19052GDNode(outer *GD0Action0GDNodes) *GD19052GDNode {
        this := &amp;GD19052GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(19052)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19052GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19052, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.DelayNominator -= 100
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD19052GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD19052GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19052, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var EnemyGDGameLayer *GDGameLayer = gameLayerArray[0]; _ = EnemyGDGameLayer
                var Enemy *Enemy = func() *Enemy { value := any(EnemyGDGameLayer.GdObject); if value == nil { var zero *Enemy; return zero }; return value.(*Enemy) }(); _ = Enemy
                this.Globals.DelayNominator -= 100
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD19052GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD19052GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=2 conditionEventPosition=6 
type GD19113GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_19113 string
}


func (this *GD19113GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_19113 = "B: Action nodeId=N84649 - 19113 type=ModVarScene parameters=enemyRow,+,1,"
}
    

    func NewGD19113GDNode(outer *GD0Action0GDNodes) *GD19113GDNode {
        this := &amp;GD19113GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(19113)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19113GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19113, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.EnemyRow += 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD19113GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD19113GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19113, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var EnemyGDGameLayer *GDGameLayer = gameLayerArray[0]; _ = EnemyGDGameLayer
                var Enemy *Enemy = func() *Enemy { value := any(EnemyGDGameLayer.GdObject); if value == nil { var zero *Enemy; return zero }; return value.(*Enemy) }(); _ = Enemy
                this.Globals.EnemyRow += 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD19113GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD19113GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=8 conditionEventPosition=7 
type GD19190GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_19190 string
}


func (this *GD19190GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_19190 = "B: Action nodeId=N84726 - 19190 type=Delete parameters=Base,,"
}
    

    func NewGD19190GDNode(outer *GD0Action0GDNodes) *GD19190GDNode {
        this := &amp;GD19190GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(19190)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19190GDNode) Process() bool {
            var gdGameLayerRemoveList IBasicArrayList = this.Globals.BaseRemoveList; _ = gdGameLayerRemoveList
            var size int = gdGameLayerRemoveList.Size(); _ = size
            var BaseGDGameLayer *GDGameLayer; _ = BaseGDGameLayer
            for index := int(0); index &lt; size; index++ {
                BaseGDGameLayer = func() *GDGameLayer { value := any(gdGameLayerRemoveList.Get(index)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                this.GameGlobals.TempGameLayerArray[19] = BaseGDGameLayer
                this.ProcessGD2(this.GameGlobals.TempGameLayerArray)
            }
            gdGameLayerRemoveList.Clear()
            return true
    }
    

    // throws Exception
    func (this *GD19190GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD19190GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19190, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var EnemyGDGameLayer *GDGameLayer = gameLayerArray[0]; _ = EnemyGDGameLayer
                var Enemy *Enemy = func() *Enemy { value := any(EnemyGDGameLayer.GdObject); if value == nil { var zero *Enemy; return zero }; return value.(*Enemy) }(); _ = Enemy
                var BaseGDGameLayer *GDGameLayer = gameLayerArray[44]; _ = BaseGDGameLayer
                var Base *Base = func() *Base { value := any(BaseGDGameLayer.GdObject); if value == nil { var zero *Base; return zero }; return value.(*Base) }(); _ = Base
                BaseGDGameLayer.SetDestroyed(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD19190GDNode) ProcessGD2(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19190, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var EnemyGDGameLayer *GDGameLayer = gameLayerArray[0]; _ = EnemyGDGameLayer
                var Enemy *Enemy = func() *Enemy { value := any(EnemyGDGameLayer.GdObject); if value == nil { var zero *Enemy; return zero }; return value.(*Enemy) }(); _ = Enemy
                var BaseGDGameLayer *GDGameLayer = gameLayerArray[44]; _ = BaseGDGameLayer
                var Base *Base = func() *Base { value := any(BaseGDGameLayer.GdObject); if value == nil { var zero *Base; return zero }; return value.(*Base) }(); _ = Base
                BaseGDGameLayer.SetDestroyed(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD19190GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>    }
    

    func (this *GD19190GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=15 conditionEventPosition= 
type GD19592GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_19592 string
}


func (this *GD19592GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_19592 = "B: Action nodeId=N85128 - 19592 type=Show parameters=Left,,"
}
    

    func NewGD19592GDNode(outer *GD0Action0GDNodes) *GD19592GDNode {
        this := &amp;GD19592GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(19592)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19592GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gdGameLayerList IBasicArrayList = this.Globals.LeftGDGameLayerList; _ = gdGameLayerList
            var size2 int = gdGameLayerList.Size(); _ = size2
            var gdGameLayer *GDGameLayer; _ = gdGameLayer
            for index2 := int(0); index2 &lt; size2; index2++ {
                gdGameLayer = func() *GDGameLayer { value := any(gdGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                gdGameLayer.SetVisible(true)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19592GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessIndexStats(index3)
            var gdGameLayerList IBasicArrayList = this.Globals.LeftGDGameLayerList; _ = gdGameLayerList
            var gdGameLayer *GDGameLayer = func() *GDGameLayer { value := any(gdGameLayerList.Get(index3)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = gdGameLayer
            gdGameLayer.SetVisible(true)
            return true
    }
    

    // throws Exception
    func (this *GD19592GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD19592GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19592, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var LeftGDGameLayerList IBasicArrayList = this.Globals.LeftGDGameLayerList; _ = LeftGDGameLayerList
                if LeftGDGameLayerList.Size() == 0 {
                    tryControl1, tryResult1 = 1, false; return
                }
                var LeftGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(LeftGDGameLayerList.Get(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = LeftGDGameLayer
                var Left *Left = func() *Left { value := any(LeftGDGameLayer.GdObject); if value == nil { var zero *Left; return zero }; return value.(*Left) }(); _ = Left
                LeftGDGameLayer.SetVisible(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD19592GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD19592GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=15 conditionEventPosition= 
type GD19620GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_19620 string
}


func (this *GD19620GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_19620 = "B: Action nodeId=N85156 - 19620 type=Show parameters=Fire,,"
}
    

    func NewGD19620GDNode(outer *GD0Action0GDNodes) *GD19620GDNode {
        this := &amp;GD19620GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(19620)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19620GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gdGameLayerList IBasicArrayList = this.Globals.FireGDGameLayerList; _ = gdGameLayerList
            var size2 int = gdGameLayerList.Size(); _ = size2
            var gdGameLayer *GDGameLayer; _ = gdGameLayer
            for index2 := int(0); index2 &lt; size2; index2++ {
                gdGameLayer = func() *GDGameLayer { value := any(gdGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                gdGameLayer.SetVisible(true)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19620GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessIndexStats(index3)
            var gdGameLayerList IBasicArrayList = this.Globals.FireGDGameLayerList; _ = gdGameLayerList
            var gdGameLayer *GDGameLayer = func() *GDGameLayer { value := any(gdGameLayerList.Get(index3)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = gdGameLayer
            gdGameLayer.SetVisible(true)
            return true
    }
    

    // throws Exception
    func (this *GD19620GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD19620GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19620, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var FireGDGameLayerList IBasicArrayList = this.Globals.FireGDGameLayerList; _ = FireGDGameLayerList
                if FireGDGameLayerList.Size() == 0 {
                    tryControl1, tryResult1 = 1, false; return
                }
                var FireGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(FireGDGameLayerList.Get(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = FireGDGameLayer
                var Fire *Fire = func() *Fire { value := any(FireGDGameLayer.GdObject); if value == nil { var zero *Fire; return zero }; return value.(*Fire) }(); _ = Fire
                FireGDGameLayer.SetVisible(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD19620GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD19620GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=15 conditionEventPosition= 
type GD19634GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_19634 string
}


func (this *GD19634GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_19634 = "B: Action nodeId=N85170 - 19634 type=SetNumberVariable parameters=controlsTimeoutTime,=,gameTickTimeDelayHelper.startTime,"
}
    

    func NewGD19634GDNode(outer *GD0Action0GDNodes) *GD19634GDNode {
        this := &amp;GD19634GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(19634)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19634GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
            this.GameGlobals.ControlsTimeoutTime = this.GameTickTimeDelayHelper.StartTime
            return true
    }
    

    // throws Exception
    func (this *GD19634GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD19634GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19634, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.GameGlobals.ControlsTimeoutTime = this.GameTickTimeDelayHelper.StartTime
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD19634GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD19634GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=3 
type GD19833GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_19833 string
    CreatedGameLayer ICollidableDestroyableDamageableLayer
}


func (this *GD19833GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_19833 = "B: Action nodeId=N85369 - 19833 type=Create parameters=,Bullet,Ship.X() + (Ship.Width(null) / 2) - 4,Ship.Y(),,"
        this.CreatedGameLayer = CollidableDestroyableDamageableLayer_GetNullInstance()
}
    

    func NewGD19833GDNode(outer *GD0Action0GDNodes) *GD19833GDNode {
        this := &amp;GD19833GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(19833)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19833GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
            var ShipGDGameLayerList IBasicArrayList = this.Globals.ShipGDGameLayerList; _ = ShipGDGameLayerList
            if ShipGDGameLayerList.Size() == 0 {
                return false
            }
            var ShipGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(ShipGDGameLayerList.Get(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = ShipGDGameLayer
            var Ship *Ship = func() *Ship { value := any(ShipGDGameLayer.GdObject); if value == nil { var zero *Ship; return zero }; return value.(*Ship) }(); _ = Ship
            var BulletGDGameLayerList IBasicArrayList = this.Globals.BulletGDGameLayerList; _ = BulletGDGameLayerList
            var Bullet *Bullet = func() *Bullet { value := any(this.GdObjectsFactory.BulletGDObjectFactory.Get((int((this.ImageResources.BulletHeight(0)))), (int((this.ImageResources.BulletHeight(0)))), this.Globals.BULLET_OBJECT_NAME)); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>            Bullet.Set(this.StringUtil.EMPTY_STRING, Ship.X() + (Ship.Width(nil) / 2) - 4, Ship.Y(), 6)
            this.ProcessCreateWithGDObject(Bullet)
            this.ProcessEnd()
            return true
    }
    

    // throws Exception
    func (this *GD19833GDNode) ProcessCreate() bool {
            this.GDNode.ProcessStats()
            var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
            var ShipGDGameLayerList IBasicArrayList = this.Globals.ShipGDGameLayerList; _ = ShipGDGameLayerList
            if ShipGDGameLayerList.Size() == 0 {
                return false
            }
            var ShipGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(ShipGDGameLayerList.Get(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = ShipGDGameLayer
            var Ship *Ship = func() *Ship { value := any(ShipGDGameLayer.GdObject); if value == nil { var zero *Ship; return zero }; return value.(*Ship) }(); _ = Ship
            var BulletGDGameLayerList IBasicArrayList = this.Globals.BulletGDGameLayerList; _ = BulletGDGameLayerList
            var Bullet *Bullet = func() *Bullet { value := any(this.GdObjectsFactory.BulletGDObjectFactory.Get((int((this.ImageResources.BulletHeight(0)))), (int((this.ImageResources.BulletHeight(0)))), this.Globals.BULLET_OBJECT_NAME)); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
            Bullet.Set(this.StringUtil.EMPTY_STRING, Ship.X() + (Ship.Width(nil) / 2) - 4, Ship.Y(), 6)
            this.ProcessCreateWithGDObject(Bullet)
            return true
    }
    

    // throws Exception
    func (this *GD19833GDNode) ProcessCreateWithGDObject(gdObject *GDObject) bool {
            this.GDNode.ProcessCreateStats(gdObject)
            var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
            var BulletGDGameLayer *GDGameLayer; _ = BulletGDGameLayer
            if this.Globals.BulletCacheGDGameLayerList.Size() &lt; 1 {
                if int(this.GameGlobals.CreationIndex[9]) == Integer_MAX_VALUE {
                    this.GameGlobals.CreationIndex[9] = 0
                }
                BulletGDGameLayer = this.Resources.BulletGDGameLayerFactory.Create(0, fmt.Sprint(stringBuilder.Append(this.Globals.BULLET_OBJECT_NAME).Append(CommonSeps_GetInstance().UNDERSCORE).Appendint(int(this.GameGlobals.CreationIndex[9]))), gdObject, this.Scale, this.Scale, GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
                this.GameGlobals.CreationIndex[9] = this.GameGlobals.CreationIndex[9] + 1
            } else {
                BulletGDGameLayer = func() *GDGameLayer { value := any(this.Globals.BulletCacheGDGameLayerList.RemoveAt(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                BulletGDGameLayer.SetGDObject(gdObject)
            }
            var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
            var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
            this.GameGlobals.TempGameLayerArray[9] = BulletGDGameLayer
            BulletGDGameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
            this.Globals.BulletGDGameLayerList.Add(BulletGDGameLayer)
            this.CreatedGameLayer = BulletGDGameLayer
            return false
    }
    

    // throws Exception
    func (this *GD19833GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD19833GDNode) ProcessCreateGD(gameLayerArray []*GDGameLayer) bool {
            var ShipGDGameLayerList IBasicArrayList = this.Globals.ShipGDGameLayerList; _ = ShipGDGameLayerList
            if ShipGDGameLayerList.Size() == 0 {
                return false
            }
            var ShipGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(ShipGDGameLayerList.Get(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = ShipGDGameLayer
            var Ship *Ship = func() *Ship { value := any(ShipGDGameLayer.GdObject); if value == nil { var zero *Ship; return zero }; return value.(*Ship) }(); _ = Ship
            var BulletGDGameLayerList IBasicArrayList = this.Globals.BulletGDGameLayerList; _ = BulletGDGameLayerList
            var Bullet *Bullet = func() *Bullet { value := any(this.GdObjectsFactory.BulletGDObjectFactory.Get((int((this.ImageResources.BulletHeight(0)))), (int((this.ImageResources.BulletHeight(0)))), this.Globals.BULLET_OBJECT_NAME)); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
            Bullet.Set(this.StringUtil.EMPTY_STRING, Ship.X() + (Ship.Width(nil) / 2) - 4, Ship.Y(), 6)
            this.ProcessCreateWithGDObject(Bullet)
            return false
    }
    

    // throws Exception
    func (this *GD19833GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19833, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var ShipGDGameLayerList IBasicArrayList = this.Globals.ShipGDGameLayerList; _ = ShipGDGameLayerList
                if ShipGDGameLayerList.Size() == 0 {
                    tryControl1, tryResult1 = 1, false; return
                }
                var ShipGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(ShipGDGameLayerList.Get(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = ShipGDGameLayer
                var Ship *Ship = func() *Ship { value := any(ShipGDGameLayer.GdObject); if value == nil { var zero *Ship; return zero }; return value.(*Ship) }(); _ = Ship
                var BulletGDGameLayerList IBasicArrayList = this.Globals.BulletGDGameLayerList; _ = BulletGDGameLayerList
                var Bullet *Bullet = func() *Bullet { value := any(this.GdObjectsFactory.BulletGDObjectFactory.Get((int((this.ImageResources.BulletHeight(0)))), (int((this.ImageResources.BulletHeight(0)))), this.Globals.BULLET_OBJECT_NAME)); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
                Bullet.Set(this.StringUtil.EMPTY_STRING, Ship.X() + (Ship.Width(nil) / 2) - 4, Ship.Y(), 6)
                this.ProcessCreateWithGDObject(Bullet)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD19833GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD19833GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }
    

    // throws Exception
    func (this *GD19833GDNode) ProcessEnd() {
            this.GDNode.ProcessEndStats()
            if this.CreatedGameLayer != CollidableDestroyableDamageableLayer_GetNullInstance() {
                var BulletGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(this.CreatedGameLayer); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = BulletGDGameLayer
                BulletGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
                var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
                allBinaryGameLayerManager.Insert(BulletGDGameLayer)
            } else {
            }
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=18 
type GD20010GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20010 string
}


func (this *GD20010GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>        this.ACTION_AS_STRING_20010 = "B: Action nodeId=N85546 - 20010 type=MettreX parameters=Ship,+,180 * this.gdUtil.TimeDelta(),"
}
    

    func NewGD20010GDNode(outer *GD0Action0GDNodes) *GD20010GDNode {
        this := &amp;GD20010GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20010)
            this.initFields()
        return this
    }
    

    func (this *GD20010GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20010, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var ShipGDGameLayerList IBasicArrayList = this.Globals.ShipGDGameLayerList; _ = ShipGDGameLayerList
                var size2 int = ShipGDGameLayerList.Size(); _ = size2
                var ShipGDGameLayer *GDGameLayer; _ = ShipGDGameLayer
                var Ship *Ship; _ = Ship
                for index2 := int(0); index2 &lt; size2; index2++ {
                    ShipGDGameLayer = func() *GDGameLayer { value := any(ShipGDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Ship = func() *Ship { value := any(ShipGDGameLayer.GdObject); if value == nil { var zero *Ship; return zero }; return value.(*Ship) }()
                    Ship.SetX(Ship.XP + 180 * this.GdUtil.TimeDelta())
                    ShipGDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD20010GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20010GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20010, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var ShipGDGameLayerList IBasicArrayList = this.Globals.ShipGDGameLayerList; _ = ShipGDGameLayerList
                if ShipGDGameLayerList.Size() == 0 {
                    tryControl1, tryResult1 = 1, false; return
                }
                var ShipGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(ShipGDGameLayerList.Get(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = ShipGDGameLayer
                var Ship *Ship = func() *Ship { value := any(ShipGDGameLayer.GdObject); if value == nil { var zero *Ship; return zero }; return value.(*Ship) }(); _ = Ship
                Ship.SetX(Ship.XP + 180 * this.GdUtil.TimeDelta())
                ShipGDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20010GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20010GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetX(x)
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=19 
type GD20072GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20072 string
    CreatedGameLayer ICollidableDestroyableDamageableLayer
}


func (this *GD20072GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20072 = "B: Action nodeId=N85608 - 20072 type=Create parameters=,Bullet,Ship.X() + (Ship.Width(null) / 2) - 4,Ship.Y(),,"
        this.CreatedGameLayer = CollidableDestroyableDamageableLayer_GetNullInstance()
}
    

    func NewGD20072GDNode(outer *GD0Action0GDNodes) *GD20072GDNode {
        this := &amp;GD20072GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20072)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20072GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
            var ShipGDGameLayerList IBasicArrayList = this.Globals.ShipGDGameLayerList; _ = ShipGDGameLayerList
            if ShipGDGameLayerList.Size() == 0 {
                return false
            }
            var ShipGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(ShipGDGameLayerList.Get(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = ShipGDGameLayer
            var Ship *Ship = func() *Ship { value := any(ShipGDGameLayer.GdObject); if value == nil { var zero *Ship; return zero }; return value.(*Ship) }(); _ = Ship
            var BulletGDGameLayerList IBasicArrayList = this.Globals.BulletGDGameLayerList; _ = BulletGDGameLayerList
            var Bullet *Bullet = func() *Bullet { value := any(this.GdObjectsFactory.BulletGDObjectFactory.Get((int((this.ImageResources.BulletHeight(0)))), (int((this.ImageResources.BulletHeight(0)))), this.Globals.BULLET_OBJECT_NAME)); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
            Bullet.Set(this.StringUtil.EMPTY_STRING, Ship.X() + (Ship.Width(nil) / 2) - 4, Ship.Y(), 6)
            this.ProcessCreateWithGDObject(Bullet)
            this.ProcessEnd()
            return true
    }
    

    // throws Exception
    func (this *GD20072GDNode) ProcessCreate() bool {
            this.GDNode.ProcessStats()
            var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
            var ShipGDGameLayerList IBasicArrayList = this.Globals.ShipGDGameLayerList; _ = ShipGDGameLayerList
            if ShipGDGameLayerList.Size() == 0 {
                return false
            }
            var ShipGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(ShipGDGameLayerList.Get(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = ShipGDGameLayer
            var Ship *Ship = func() *Ship { value := any(ShipGDGameLayer.GdObject); if value == nil { var zero *Ship; return zero }; return value.(*Ship) }(); _ = Ship
            var BulletGDGameLayerList IBasicArrayList = this.Globals.BulletGDGameLayerList; _ = BulletGDGameLayerList
            var Bullet *Bullet = func() *Bullet { value := any(this.GdObjectsFactory.BulletGDObjectFactory.Get((int((this.ImageResources.BulletHeight(0)))), (int((this.ImageResources.BulletHeight(0)))), this.Globals.BULLET_OBJECT_NAME)); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
            Bullet.Set(this.StringUtil.EMPTY_STRING, Ship.X() + (Ship.Width(nil) / 2) - 4, Ship.Y(), 6)
            this.ProcessCreateWithGDObject(Bullet)
            return true
    }
    

    // throws Exception
    func (this *GD20072GDNode) ProcessCreateWithGDObject(gdObject *GDObject) bool {
            this.GDNode.ProcessCreateStats(gdObject)
            var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
            var BulletGDGameLayer *GDGameLayer; _ = BulletGDGameLayer
            if this.Globals.BulletCacheGDGameLayerList.Size() &lt; 1 {
                if int(this.GameGlobals.CreationIndex[9]) == Integer_MAX_VALUE {
                    this.GameGlobals.CreationIndex[9] = 0
                }
                BulletGDGameLayer = this.Resources.BulletGDGameLayerFactory.Create(0, fmt.Sprint(stringBuilder.Append(this.Globals.BULLET_OBJECT_NAME).Append(CommonSeps_GetInstance().UNDERSCORE).Appendint(int(this.GameGlobals.CreationIndex[9]))), gdObject, this.Scale, this.Scale, GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>                this.GameGlobals.CreationIndex[9] = this.GameGlobals.CreationIndex[9] + 1
            } else {
                BulletGDGameLayer = func() *GDGameLayer { value := any(this.Globals.BulletCacheGDGameLayerList.RemoveAt(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                BulletGDGameLayer.SetGDObject(gdObject)
            }
            var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
            var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
            this.GameGlobals.TempGameLayerArray[9] = BulletGDGameLayer
            BulletGDGameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
            this.Globals.BulletGDGameLayerList.Add(BulletGDGameLayer)
            this.CreatedGameLayer = BulletGDGameLayer
            return false
    }
    

    // throws Exception
    func (this *GD20072GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20072GDNode) ProcessCreateGD(gameLayerArray []*GDGameLayer) bool {
            var ShipGDGameLayerList IBasicArrayList = this.Globals.ShipGDGameLayerList; _ = ShipGDGameLayerList
            if ShipGDGameLayerList.Size() == 0 {
                return false
            }
            var ShipGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(ShipGDGameLayerList.Get(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = ShipGDGameLayer
            var Ship *Ship = func() *Ship { value := any(ShipGDGameLayer.GdObject); if value == nil { var zero *Ship; return zero }; return value.(*Ship) }(); _ = Ship
            var BulletGDGameLayerList IBasicArrayList = this.Globals.BulletGDGameLayerList; _ = BulletGDGameLayerList
            var Bullet *Bullet = func() *Bullet { value := any(this.GdObjectsFactory.BulletGDObjectFactory.Get((int((this.ImageResources.BulletHeight(0)))), (int((this.ImageResources.BulletHeight(0)))), this.Globals.BULLET_OBJECT_NAME)); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
            Bullet.Set(this.StringUtil.EMPTY_STRING, Ship.X() + (Ship.Width(nil) / 2) - 4, Ship.Y(), 6)
            this.ProcessCreateWithGDObject(Bullet)
            return false
    }
    

    // throws Exception
    func (this *GD20072GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20072, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var ShipGDGameLayerList IBasicArrayList = this.Globals.ShipGDGameLayerList; _ = ShipGDGameLayerList
                if ShipGDGameLayerList.Size() == 0 {
                    tryControl1, tryResult1 = 1, false; return
                }
                var ShipGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(ShipGDGameLayerList.Get(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = ShipGDGameLayer
                var Ship *Ship = func() *Ship { value := any(ShipGDGameLayer.GdObject); if value == nil { var zero *Ship; return zero }; return value.(*Ship) }(); _ = Ship
                var BulletGDGameLayerList IBasicArrayList = this.Globals.BulletGDGameLayerList; _ = BulletGDGameLayerList
                var Bullet *Bullet = func() *Bullet { value := any(this.GdObjectsFactory.BulletGDObjectFactory.Get((int((this.ImageResources.BulletHeight(0)))), (int((this.ImageResources.BulletHeight(0)))), this.Globals.BULLET_OBJECT_NAME)); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
                Bullet.Set(this.StringUtil.EMPTY_STRING, Ship.X() + (Ship.Width(nil) / 2) - 4, Ship.Y(), 6)
                this.ProcessCreateWithGDObject(Bullet)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20072GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20072GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }
    

    // throws Exception
    func (this *GD20072GDNode) ProcessEnd() {
            this.GDNode.ProcessEndStats()
            if this.CreatedGameLayer != CollidableDestroyableDamageableLayer_GetNullInstance() {
                var BulletGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(this.CreatedGameLayer); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = BulletGDGameLayer
                BulletGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
                var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
                allBinaryGameLayerManager.Insert(BulletGDGameLayer)
            } else {
            }
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=19 
type GD20094GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20094 string
}


func (this *GD20094GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20094 = "B: Action nodeId=N85630 - 20094 type=PlaySoundOnChannel parameters=,laserretro_004.ogg,1,30,100,,"
}
    

    func NewGD20094GDNode(outer *GD0Action0GDNodes) *GD20094GDNode {
        this := &amp;GD20094GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20094)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20094GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(this.ACTION_AS_STRING_20094, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var sound ISound = GDLaserretro004Sound_GetInstance(); _ = sound
                var player *PlayerComposite = func() *PlayerComposite { value := any(sound.GetPlayerP()); if value == nil { var zero *PlayerComposite; return zero }; return value.(*PlayerComposite) }(); _ = player
                var leftVolume int = 100; _ = leftVolume
                var rightVolume int = 100; _ = rightVolume
                var volume int = 100; _ = volume
                leftVolume = volume
                rightVolume = volume
                player.SetVolume(leftVolume, rightVolume)
                if !this.GameGlobals.ChannelSoundArray[1].Contains(sound) {
                    this.GameGlobals.ChannelSoundArray[1].Add(sound)
                }
                player.Start()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD20094GDNode) ProcessIndex(index int) bool {
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20094GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20094GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20094, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                tryControl1, tryResult1 = 1, this.Process(); return
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20094GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20094GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=21 conditionEventPosition= 
type GD20182GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20182 string
}


func (this *GD20182GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20182 = "B: Action nodeId=N85718 - 20182 type=Delete parameters=Enemy,,"
}
    

    func NewGD20182GDNode(outer *GD0Action0GDNodes) *GD20182GDNode {
        this := &amp;GD20182GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20182)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20182GDNode) Process() bool {
            var size3 int = this.Globals.EnemyGDGameLayerListOfList.Size(); _ = size3
            for index3 := int(0); index3 &lt; size3; index3++ {
                var gdGameLayerRemoveList IBasicArrayList = (func() IBasicArrayList { value := any(this.Globals.EnemyGDGameLayerRemoveListOfList.Get(index3)); if value == nil { var zero IBasicArrayList; return zero }; return value.(IBasicArrayList) }()); _ = gdGameLayerRemoveList
                var size int = gdGameLayerRemoveList.Size(); _ = size
                var EnemyGDGameLayer *GDGameLayer; _ = EnemyGDGameLayer
                for index := int(0); index &lt; size; index++ {
                    EnemyGDGameLayer = func() *GDGameLayer { value := any(gdGameLayerRemoveList.Get(index)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    this.GameGlobals.TempGameLayerArray[0] = EnemyGDGameLayer
                    this.ProcessGD2(this.GameGlobals.TempGameLayerArray)
                }
                gdGameLayerRemoveList.Clear()
            }
            return true
    }
    

    // throws Exception
    func (this *GD20182GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20182GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20182, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BulletGDGameLayer *GDGameLayer = gameLayerArray[9]; _ = BulletGDGameLayer
                var Bullet *Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
                var EnemyGDGameLayer *GDGameLayer = gameLayerArray[25]; _ = EnemyGDGameLayer
                var Enemy *Enemy = func() *Enemy { value := any(EnemyGDGameLayer.GdObject); if value == nil { var zero *Enemy; return zero }; return value.(*Enemy) }(); _ = Enemy
                EnemyGDGameLayer.SetDestroyed(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD20182GDNode) ProcessGD2(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20182, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BulletGDGameLayer *GDGameLayer = gameLayerArray[9]; _ = BulletGDGameLayer
                var Bullet *Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
                var EnemyGDGameLayer *GDGameLayer = gameLayerArray[25]; _ = EnemyGDGameLayer
                var Enemy *Enemy = func() *Enemy { value := any(EnemyGDGameLayer.GdObject); if value == nil { var zero *Enemy; return zero }; return value.(*Enemy) }(); _ = Enemy
                EnemyGDGameLayer.SetDestroyed(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20182GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20182GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=21 conditionEventPosition= 
type GD</xsl:text><xsl:value-of select="$node20214"/><xsl:text>GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node20214"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node20214"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node20214"/><xsl:text> = "B: Action nodeId=N85750 - </xsl:text><xsl:value-of select="$node20214"/><xsl:text> type=ModVarGlobal parameters=scoreLong,+,10000 * this.gdUtil.Variable(this.globals.delayNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node20214"/><xsl:text>GDNode(outer *GD0Action0GDNodes) *GD</xsl:text><xsl:value-of select="$node20214"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node20214"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node20214"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node20214"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
            var BulletGDGameLayer *GDGameLayer = gameLayerArray[9]; _ = BulletGDGameLayer
            var Bullet *Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
            var EnemyGDGameLayer *GDGameLayer = gameLayerArray[25]; _ = EnemyGDGameLayer
            var Enemy *Enemy = func() *Enemy { value := any(EnemyGDGameLayer.GdObject); if value == nil { var zero *Enemy; return zero }; return value.(*Enemy) }(); _ = Enemy
            this.GameGlobals.ScoreLong += 10000 * this.GdUtil.Variable(this.Globals.DelayNominator) / this.GdUtil.GlobalVariable(this.GameGlobals.DefaultDenominator)
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node20214"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node20214"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BulletGDGameLayer *GDGameLayer = gameLayerArray[9]; _ = BulletGDGameLayer
                var Bullet *Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
                var EnemyGDGameLayer *GDGameLayer = gameLayerArray[25]; _ = EnemyGDGameLayer
                var Enemy *Enemy = func() *Enemy { value := any(EnemyGDGameLayer.GdObject); if value == nil { var zero *Enemy; return zero }; return value.(*Enemy) }(); _ = Enemy
                this.GameGlobals.ScoreLong += 10000 * this.GdUtil.Variable(this.Globals.DelayNominator) / this.GdUtil.GlobalVariable(this.GameGlobals.DefaultDenominator)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node20214"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node20214"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=21 conditionEventPosition= 
type GD20232GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20232 string
}


func (this *GD20232GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20232 = "B: Action nodeId=N85768 - 20232 type=PlaySoundOnChannel parameters=,retro_explosion_short_08.ogg,2,30,100,,"
}
    

    func NewGD20232GDNode(outer *GD0Action0GDNodes) *GD20232GDNode {
        this := &amp;GD20232GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20232)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20232GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(this.ACTION_AS_STRING_20232, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var sound ISound = GDRetroExplosionShort08Sound_GetInstance(); _ = sound
                var player *PlayerComposite = func() *PlayerComposite { value := any(sound.GetPlayerP()); if value == nil { var zero *PlayerComposite; return zero }; return value.(*PlayerComposite) }(); _ = player
                var leftVolume int = 100; _ = leftVolume
                var rightVolume int = 100; _ = rightVolume
                var volume int = 100; _ = volume
                leftVolume = volume
                rightVolume = volume
                player.SetVolume(leftVolume, rightVolume)
                if !this.GameGlobals.ChannelSoundArray[2].Contains(sound) {
                    this.GameGlobals.ChannelSoundArray[2].Add(sound)
                }
                player.Start()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD20232GDNode) ProcessIndex(index int) bool {
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20232GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20232GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20232, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                tryControl1, tryResult1 = 1, this.Process(); return
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20232GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20232GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=22 conditionEventPosition= 
type GD20282GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20282 string
}


func (this *GD20282GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20282 = "B: Action nodeId=N85818 - 20282 type=Delete parameters=Bullet,,"
}
    

    func NewGD20282GDNode(outer *GD0Action0GDNodes) *GD20282GDNode {
        this := &amp;GD20282GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20282)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20282GDNode) Process() bool {
            var gdGameLayerRemoveList IBasicArrayList = this.Globals.BulletRemoveList; _ = gdGameLayerRemoveList
            var size int = gdGameLayerRemoveList.Size(); _ = size
            var BulletGDGameLayer *GDGameLayer; _ = BulletGDGameLayer
            for index := int(0); index &lt; size; index++ {
                BulletGDGameLayer = func() *GDGameLayer { value := any(gdGameLayerRemoveList.Get(index)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                this.GameGlobals.TempGameLayerArray[9] = BulletGDGameLayer
                this.ProcessGD2(this.GameGlobals.TempGameLayerArray)
            }
            gdGameLayerRemoveList.Clear()
            return true
    }
    

    // throws Exception
    func (this *GD20282GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20282GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20282, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BulletGDGameLayer *GDGameLayer = gameLayerArray[9]; _ = BulletGDGameLayer
                var Bullet *Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
                var BombGDGameLayer *GDGameLayer = gameLayerArray[41]; _ = BombGDGameLayer
                var Bomb *Bomb = func() *Bomb { value := any(BombGDGameLayer.GdObject); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb
                BulletGDGameLayer.SetDestroyed(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD20282GDNode) ProcessGD2(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20282, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BulletGDGameLayer *GDGameLayer = gameLayerArray[9]; _ = BulletGDGameLayer
                var Bullet *Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
                var BombGDGameLayer *GDGameLayer = gameLayerArray[41]; _ = BombGDGameLayer
                var Bomb *Bomb = func() *Bomb { value := any(BombGDGameLayer.GdObject); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb
                BulletGDGameLayer.SetDestroyed(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20282GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20282GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=22 conditionEventPosition= 
type GD</xsl:text><xsl:value-of select="$node20310"/><xsl:text>GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node20310"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node20310"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node20310"/><xsl:text> = "B: Action nodeId=N85846 - </xsl:text><xsl:value-of select="$node20310"/><xsl:text> type=ModVarScene parameters=bombCount,-,1,"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node20310"/><xsl:text>GDNode(outer *GD0Action0GDNodes) *GD</xsl:text><xsl:value-of select="$node20310"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node20310"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node20310"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node20310"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.BombCount -= 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node20310"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node20310"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BulletGDGameLayer *GDGameLayer = gameLayerArray[9]; _ = BulletGDGameLayer
                var Bullet *Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
                var BombGDGameLayer *GDGameLayer = gameLayerArray[41]; _ = BombGDGameLayer
                var Bomb *Bomb = func() *Bomb { value := any(BombGDGameLayer.GdObject); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb
                this.Globals.BombCount -= 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node20310"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node20310"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=23 conditionEventPosition= 
type GD20392GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20392 string
}


func (this *GD20392GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20392 = "B: Action nodeId=N85928 - 20392 type=Delete parameters=Base,,"
}
    

    func NewGD20392GDNode(outer *GD0Action0GDNodes) *GD20392GDNode {
        this := &amp;GD20392GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20392)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20392GDNode) Process() bool {
            var gdGameLayerRemoveList IBasicArrayList = this.Globals.BaseRemoveList; _ = gdGameLayerRemoveList
            var size int = gdGameLayerRemoveList.Size(); _ = size
            var BaseGDGameLayer *GDGameLayer; _ = BaseGDGameLayer
            for index := int(0); index &lt; size; index++ {
                BaseGDGameLayer = func() *GDGameLayer { value := any(gdGameLayerRemoveList.Get(index)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                this.GameGlobals.TempGameLayerArray[19] = BaseGDGameLayer
                this.ProcessGD2(this.GameGlobals.TempGameLayerArray)
            }
            gdGameLayerRemoveList.Clear()
            return true
    }
    

    // throws Exception
    func (this *GD20392GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20392GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20392, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BulletGDGameLayer *GDGameLayer = gameLayerArray[9]; _ = BulletGDGameLayer
                var Bullet *Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
                var BaseGDGameLayer *GDGameLayer = gameLayerArray[44]; _ = BaseGDGameLayer
                var Base *Base = func() *Base { value := any(BaseGDGameLayer.GdObject); if value == nil { var zero *Base; return zero }; return value.(*Base) }(); _ = Base
                BaseGDGameLayer.SetDestroyed(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD20392GDNode) ProcessGD2(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20392, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BulletGDGameLayer *GDGameLayer = gameLayerArray[9]; _ = BulletGDGameLayer
                var Bullet *Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
                var BaseGDGameLayer *GDGameLayer = gameLayerArray[44]; _ = BaseGDGameLayer
                var Base *Base = func() *Base { value := any(BaseGDGameLayer.GdObject); if value == nil { var zero *Base; return zero }; return value.(*Base) }(); _ = Base
                BaseGDGameLayer.SetDestroyed(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20392GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20392GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=26 
type GD20580GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20580 string
}


func (this *GD20580GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20580 = "B: Action nodeId=N86116 - 20580 type=ModVarScene parameters=bombCount,-,1,"
}
    

    func NewGD20580GDNode(outer *GD0Action0GDNodes) *GD20580GDNode {
        this := &amp;GD20580GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20580)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20580GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20580, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.BombCount -= 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD20580GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20580GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20580, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BombGDGameLayer *GDGameLayer = gameLayerArray[16]; _ = BombGDGameLayer
                var Bomb *Bomb = func() *Bomb { value := any(BombGDGameLayer.GdObject); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb
                this.Globals.BombCount -= 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20580GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20580GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=27 conditionEventPosition= 
type GD20641GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20641 string
}


func (this *GD20641GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20641 = "B: Action nodeId=N86177 - 20641 type=Delete parameters=Base,,"
}
    

    func NewGD20641GDNode(outer *GD0Action0GDNodes) *GD20641GDNode {
        this := &amp;GD20641GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20641)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20641GDNode) Process() bool {
            var gdGameLayerRemoveList IBasicArrayList = this.Globals.BaseRemoveList; _ = gdGameLayerRemoveList
            var size int = gdGameLayerRemoveList.Size(); _ = size
            var BaseGDGameLayer *GDGameLayer; _ = BaseGDGameLayer
            for index := int(0); index &lt; size; index++ {
                BaseGDGameLayer = func() *GDGameLayer { value := any(gdGameLayerRemoveList.Get(index)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                this.GameGlobals.TempGameLayerArray[19] = BaseGDGameLayer
                this.ProcessGD2(this.GameGlobals.TempGameLayerArray)
            }
            gdGameLayerRemoveList.Clear()
            return true
    }
    

    // throws Exception
    func (this *GD20641GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20641GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20641, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BombGDGameLayer *GDGameLayer = gameLayerArray[16]; _ = BombGDGameLayer
                var Bomb *Bomb = func() *Bomb { value := any(BombGDGameLayer.GdObject); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb
                var BaseGDGameLayer *GDGameLayer = gameLayerArray[44]; _ = BaseGDGameLayer
                var Base *Base = func() *Base { value := any(BaseGDGameLayer.GdObject); if value == nil { var zero *Base; return zero }; return value.(*Base) }(); _ = Base
                BaseGDGameLayer.SetDestroyed(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD20641GDNode) ProcessGD2(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20641, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BombGDGameLayer *GDGameLayer = gameLayerArray[16]; _ = BombGDGameLayer
                var Bomb *Bomb = func() *Bomb { value := any(BombGDGameLayer.GdObject); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb
                var BaseGDGameLayer *GDGameLayer = gameLayerArray[44]; _ = BaseGDGameLayer
                var Base *Base = func() *Base { value := any(BaseGDGameLayer.GdObject); if value == nil { var zero *Base; return zero }; return value.(*Base) }(); _ = Base
                BaseGDGameLayer.SetDestroyed(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20641GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20641GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=27 conditionEventPosition= 
type GD20673GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
</xsl:text>
</xsl:template>

<xsl:template name="fragment33">
<xsl:text>    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20673 string
}


func (this *GD20673GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20673 = "B: Action nodeId=N86209 - 20673 type=PlaySoundOnChannel parameters=,retro_explosion_short_10.ogg,2,30,100,,"
}
    

    func NewGD20673GDNode(outer *GD0Action0GDNodes) *GD20673GDNode {
        this := &amp;GD20673GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20673)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20673GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(this.ACTION_AS_STRING_20673, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var sound ISound = GDRetroExplosionShort10Sound_GetInstance(); _ = sound
                var player *PlayerComposite = func() *PlayerComposite { value := any(sound.GetPlayerP()); if value == nil { var zero *PlayerComposite; return zero }; return value.(*PlayerComposite) }(); _ = player
                var leftVolume int = 100; _ = leftVolume
                var rightVolume int = 100; _ = rightVolume
                var volume int = 100; _ = volume
                leftVolume = volume
                rightVolume = volume
                player.SetVolume(leftVolume, rightVolume)
                if !this.GameGlobals.ChannelSoundArray[2].Contains(sound) {
                    this.GameGlobals.ChannelSoundArray[2].Add(sound)
                }
                player.Start()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD20673GDNode) ProcessIndex(index int) bool {
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20673GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20673GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20673, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                tryControl1, tryResult1 = 1, this.Process(); return
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20673GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20673GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=30 conditionEventPosition= 
type GD20810GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20810 string
}


func (this *GD20810GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20810 = "B: Action nodeId=N86346 - 20810 type=MettreX parameters=UFO,+,90 * this.gdUtil.TimeDelta() * this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator) / this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator),"
}
    

    func NewGD20810GDNode(outer *GD0Action0GDNodes) *GD20810GDNode {
        this := &amp;GD20810GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20810)
            this.initFields()
        return this
    }
    

    func (this *GD20810GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20810, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var UFOGDGameLayerList IBasicArrayList = this.Globals.UFOGDGameLayerList; _ = UFOGDGameLayerList
                var size2 int = UFOGDGameLayerList.Size(); _ = size2
                var UFOGDGameLayer *GDGameLayer; _ = UFOGDGameLayer
                var UFO *UFO; _ = UFO
                for index2 := int(0); index2 &lt; size2; index2++ {
                    UFOGDGameLayer = func() *GDGameLayer { value := any(UFOGDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    UFO = func() *UFO { value := any(UFOGDGameLayer.GdObject); if value == nil { var zero *UFO; return zero }; return value.(*UFO) }()
                    UFO.SetX(UFO.XP + 90 * this.GdUtil.TimeDelta() * this.GdUtil.GlobalVariable(this.GameGlobals.DefaultDenominator) / this.GdUtil.GlobalVariable(this.GameGlobals.DifficultyNominator))
                    UFOGDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD20810GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20810GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment34">
<xsl:text>                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20810, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var UFOGDGameLayer *GDGameLayer = gameLayerArray[15]; _ = UFOGDGameLayer
                var UFO *UFO = func() *UFO { value := any(UFOGDGameLayer.GdObject); if value == nil { var zero *UFO; return zero }; return value.(*UFO) }(); _ = UFO
                UFO.SetX(UFO.XP + 90 * this.GdUtil.TimeDelta() * this.GdUtil.GlobalVariable(this.GameGlobals.DefaultDenominator) / this.GdUtil.GlobalVariable(this.GameGlobals.DifficultyNominator))
                UFOGDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20810GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20810GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetX(x)
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=31 conditionEventPosition= 
type GD20901GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20901 string
}


func (this *GD20901GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20901 = "B: Action nodeId=N86437 - 20901 type=Delete parameters=Bullet,,"
}
    

    func NewGD20901GDNode(outer *GD0Action0GDNodes) *GD20901GDNode {
        this := &amp;GD20901GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20901)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20901GDNode) Process() bool {
            var gdGameLayerRemoveList IBasicArrayList = this.Globals.BulletRemoveList; _ = gdGameLayerRemoveList
            var size int = gdGameLayerRemoveList.Size(); _ = size
            var BulletGDGameLayer *GDGameLayer; _ = BulletGDGameLayer
            for index := int(0); index &lt; size; index++ {
                BulletGDGameLayer = func() *GDGameLayer { value := any(gdGameLayerRemoveList.Get(index)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                this.GameGlobals.TempGameLayerArray[9] = BulletGDGameLayer
                this.ProcessGD2(this.GameGlobals.TempGameLayerArray)
            }
            gdGameLayerRemoveList.Clear()
            return true
    }
    

    // throws Exception
    func (this *GD20901GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20901GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20901, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var UFOGDGameLayer *GDGameLayer = gameLayerArray[15]; _ = UFOGDGameLayer
                var UFO *UFO = func() *UFO { value := any(UFOGDGameLayer.GdObject); if value == nil { var zero *UFO; return zero }; return value.(*UFO) }(); _ = UFO
                var BulletGDGameLayer *GDGameLayer = gameLayerArray[34]; _ = BulletGDGameLayer
                var Bullet *Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
                BulletGDGameLayer.SetDestroyed(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD20901GDNode) ProcessGD2(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20901, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var UFOGDGameLayer *GDGameLayer = gameLayerArray[15]; _ = UFOGDGameLayer
                var UFO *UFO = func() *UFO { value := any(UFOGDGameLayer.GdObject); if value == nil { var zero *UFO; return zero }; return value.(*UFO) }(); _ = UFO
                var BulletGDGameLayer *GDGameLayer = gameLayerArray[34]; _ = BulletGDGameLayer
                var Bullet *Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
                BulletGDGameLayer.SetDestroyed(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20901GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20901GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=33 conditionEventPosition= 
type GD</xsl:text><xsl:value-of select="$node21053"/><xsl:text>GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node21053"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node21053"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment35">
<xsl:text>        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node21053"/><xsl:text> = "B: Action nodeId=N86589 - </xsl:text><xsl:value-of select="$node21053"/><xsl:text> type=SetNumberVariable parameters=difficultyNominator,-,50,"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node21053"/><xsl:text>GDNode(outer *GD0Action0GDNodes) *GD</xsl:text><xsl:value-of select="$node21053"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node21053"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node21053"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node21053"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
            this.GameGlobals.DifficultyNominator -= 50
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node21053"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node21053"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.GameGlobals.DifficultyNominator -= 50
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node21053"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node21053"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=35 conditionEventPosition= 
type GD21100GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_21100 string
}


func (this *GD21100GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_21100 = "B: Action nodeId=N86636 - 21100 type=TextObject::String parameters=ScoreNUM,=,this.gdUtil.LargeNumberToString(this.gdUtil.floor(this.gdUtil.GlobalVariable(this.gameGlobals.scoreLong) / 1000)),"
}
    

    func NewGD21100GDNode(outer *GD0Action0GDNodes) *GD21100GDNode {
        this := &amp;GD21100GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(21100)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD21100GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var size int = this.Globals.ScoreNUMGDGameLayerList.Size(); _ = size
            var gameLayer *GDGameLayer; _ = gameLayer
            for index := int(0); index &lt; size; index++ {
                gameLayer = func() *GDGameLayer { value := any(this.Globals.ScoreNUMGDGameLayerList.Get(index)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                gameLayer.SetText(this.GdUtil.LargeNumberToString(this.GdUtil.Floor(this.GdUtil.GlobalVariable(this.GameGlobals.ScoreLong) / 1000)))
            }
            return true
    }
    

    // throws Exception
    func (this *GD21100GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD21100GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            var ScoreNUMGDGameLayerList IBasicArrayList = this.Globals.ScoreNUMGDGameLayerList; _ = ScoreNUMGDGameLayerList
            if ScoreNUMGDGameLayerList.Size() == 0 {
                return false
            }
            var ScoreNUMGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(ScoreNUMGDGameLayerList.Get(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = ScoreNUMGDGameLayer
            var ScoreNUM *ScoreNUM = func() *ScoreNUM { value := any(ScoreNUMGDGameLayer.GdObject); if value == nil { var zero *ScoreNUM; return zero }; return value.(*ScoreNUM) }(); _ = ScoreNUM
            ScoreNUMGDGameLayer.SetText(this.GdUtil.LargeNumberToString(this.GdUtil.Floor(this.GdUtil.GlobalVariable(this.GameGlobals.ScoreLong) / 1000)))
            return true
    }
    

    func (this *GD21100GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD21100GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=38 conditionEventPosition= 
type GD21224GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_21224 string
}


func (this *GD21224GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment36">
<xsl:text>        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_21224 = "B: Action nodeId=N86760 - 21224 type=Scene parameters=,Title,,"
}
    

    func NewGD21224GDNode(outer *GD0Action0GDNodes) *GD21224GDNode {
        this := &amp;GD21224GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(21224)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD21224GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_21224, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var inputOnNewScene bool = this.GameGlobalsFactory.NewDisplaybleTime &gt; this.GameTickTimeDelayHelper.StartTime - 250; _ = inputOnNewScene
                if this.GameGlobalsFactory.NewCanvas {
                    this.LogUtil.PutF(fmt.Sprint(this.GdStrings.CANVAS_NEW) + this.ACTION_AS_STRING_21224, this, this.CommonStrings.PROCESS)
                } else if inputOnNewScene {
                    this.LogUtil.PutF(fmt.Sprint(this.GdStrings.SCENE_NEW) + this.ACTION_AS_STRING_21224, this, this.CommonStrings.PROCESS)
                } else {
                    this.LogUtil.PutF(this.ACTION_AS_STRING_21224, this, this.CommonStrings.PROCESS)
                    PathFindingThreadPool_GetInstance().Clear()
                    var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
                    var abCanvas IMyCanvas = func() IMyCanvas { value := any(abToGBUtil.AbCanvas); if value == nil { var zero IMyCanvas; return zero }; return value.(IMyCanvas) }(); _ = abCanvas
                    abCanvas.GetCustomCommandListener().CommandAction(GDGameCommandFactory_GetInstance().TITLE_GD_LAYOUT, ProgressCanvasFactory_GetInstance())
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD21224GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD21224GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_21224, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                tryControl1, tryResult1 = 1, this.Process(); return
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD21224GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD21224GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=40 conditionEventPosition= 
type GD21272GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_21272 string
}


func (this *GD21272GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_21272 = "B: Action nodeId=N86808 - 21272 type=TextObject::String parameters=Count,=,this.gdUtil.VariableString(this.globals.enemyCount),"
}
    

    func NewGD21272GDNode(outer *GD0Action0GDNodes) *GD21272GDNode {
        this := &amp;GD21272GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(21272)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD21272GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var size int = this.Globals.CountGDGameLayerList.Size(); _ = size
            var gameLayer *GDGameLayer; _ = gameLayer
            for index := int(0); index &lt; size; index++ {
                gameLayer = func() *GDGameLayer { value := any(this.Globals.CountGDGameLayerList.Get(index)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                gameLayer.SetText(this.GdUtil.VariableString(this.Globals.EnemyCount))
            }
            return true
    }
    

    // throws Exception
    func (this *GD21272GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD21272GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            var CountGDGameLayerList IBasicArrayList = this.Globals.CountGDGameLayerList; _ = CountGDGameLayerList
            if CountGDGameLayerList.Size() == 0 {
                return false
            }
            var CountGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(CountGDGameLayerList.Get(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = CountGDGameLayer
            var Count *Count = func() *Count { value := any(CountGDGameLayer.GdObject); if value == nil { var zero *Count; return zero }; return value.(*Count) }(); _ = Count
            CountGDGameLayer.SetText(this.GdUtil.VariableString(this.Globals.EnemyCount))
            return true
    }
    

    func (this *GD21272GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD21272GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=40 conditionEventPosition= 
type GD21290GDNode struct {
    Outer *GD0Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_21290 string
}


func (this *GD21290GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
</xsl:text>
</xsl:template>

<xsl:template name="fragment37">
<xsl:text>        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_21290 = "B: Action nodeId=N86826 - 21290 type=TextObject::String parameters=BombTextNUM,=,this.gdUtil.VariableString(this.globals.bombCount),"
}
    

    func NewGD21290GDNode(outer *GD0Action0GDNodes) *GD21290GDNode {
        this := &amp;GD21290GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(21290)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD21290GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var size int = this.Globals.BombTextNUMGDGameLayerList.Size(); _ = size
            var gameLayer *GDGameLayer; _ = gameLayer
            for index := int(0); index &lt; size; index++ {
                gameLayer = func() *GDGameLayer { value := any(this.Globals.BombTextNUMGDGameLayerList.Get(index)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                gameLayer.SetText(this.GdUtil.VariableString(this.Globals.BombCount))
            }
            return true
    }
    

    // throws Exception
    func (this *GD21290GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD21290GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            var BombTextNUMGDGameLayerList IBasicArrayList = this.Globals.BombTextNUMGDGameLayerList; _ = BombTextNUMGDGameLayerList
            if BombTextNUMGDGameLayerList.Size() == 0 {
                return false
            }
            var BombTextNUMGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(BombTextNUMGDGameLayerList.Get(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = BombTextNUMGDGameLayer
            var BombTextNUM *BombTextNUM = func() *BombTextNUM { value := any(BombTextNUMGDGameLayer.GdObject); if value == nil { var zero *BombTextNUM; return zero }; return value.(*BombTextNUM) }(); _ = BombTextNUM
            BombTextNUMGDGameLayer.SetText(this.GdUtil.VariableString(this.Globals.BombCount))
            return true
    }
    

    func (this *GD21290GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD21290GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

</xsl:text>
</xsl:template>

<xsl:template name="fragment38">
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

//LayoutAction name=Phase1
type GD0Action1GDNodes struct {
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    PointFactory *PointFactory
    StringUtil *StringUtil
    EMPTY_STRING string
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    AbeClientInformation AbeClientInformationInterface
    Scale float32
    HalfScale float32
    ScaleTouchButtons float32
    NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17158"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17176"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17248"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17266"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17338"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17439"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17466"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17529"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17556"/><xsl:text>GDNode
    NODE_17699 *GD17699GDNode
    NODE_17727 *GD17727GDNode
    NODE_17748 *GD17748GDNode
    NODE_17778 *GD17778GDNode
    NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17836"/><xsl:text>GDNode
    NODE_17885 *GD17885GDNode
    NODE_17915 *GD17915GDNode
    NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node18005"/><xsl:text>GDNode
    NODE_18027 *GD18027GDNode
    NODE_18045 *GD18045GDNode
    NODE_18067 *GD18067GDNode
    NODE_18085 *GD18085GDNode
    NODE_18107 *GD18107GDNode
    NODE_18168 *GD18168GDNode
    NODE_18338 *GD18338GDNode
    NODE_18438 *GD18438GDNode
    NODE_18506 *GD18506GDNode
    NODE_18528 *GD18528GDNode
    NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node18556"/><xsl:text>GDNode
    NODE_18716 *GD18716GDNode
    NODE_18895 *GD18895GDNode
    NODE_18909 *GD18909GDNode
    NODE_19095 *GD19095GDNode
    NODE_19259 *GD19259GDNode
    NODE_19277 *GD19277GDNode
    NODE_19319 *GD19319GDNode
    NODE_19337 *GD19337GDNode
    NODE_19379 *GD19379GDNode
    NODE_19397 *GD19397GDNode
    NODE_19439 *GD19439GDNode
    NODE_19457 *GD19457GDNode
    NODE_19499 *GD19499GDNode
    NODE_19517 *GD19517GDNode
    NODE_19578 *GD19578GDNode
    NODE_19606 *GD19606GDNode
    NODE_19699 *GD19699GDNode
    NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node19766"/><xsl:text>GDNode
    NODE_19855 *GD19855GDNode
    NODE_19948 *GD19948GDNode
    NODE_20168 *GD20168GDNode
    NODE_20196 *GD20196GDNode
    NODE_20296 *GD20296GDNode
    NODE_20328 *GD20328GDNode
    NODE_20378 *GD20378GDNode
    NODE_20406 *GD20406GDNode
    NODE_20437 *GD20437GDNode
    NODE_20478 *GD20478GDNode
    NODE_20525 *GD20525GDNode
    NODE_20566 *GD20566GDNode
    NODE_20627 *GD20627GDNode
    NODE_20655 *GD20655GDNode
    NODE_20767 *GD20767GDNode
    NODE_20789 *GD20789GDNode
    NODE_20847 *GD20847GDNode
    NODE_20915 *GD20915GDNode
    NODE_20929 *GD20929GDNode
    NODE_20947 *GD20947GDNode
    NODE_20965 *GD20965GDNode
    NODE_21037 *GD21037GDNode
}

var GD0Action1GDNodes_Instance any = NullUtil_GetInstance().NULL_OBJECT

func (this *GD0Action1GDNodes) initFields() {
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.PointFactory = PointFactory_GetInstance()
    this.StringUtil = StringUtil_GetInstance()
    this.EMPTY_STRING = this.StringUtil.EMPTY_STRING
    this.BasicColorUtil = BasicColorUtil_GetInstance()
    this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
    this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
    this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
    this.GdStrings = GDStrings_GetInstance()
    this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.GlobalResources = GDGlobalsGDResources_GetInstance()
    this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
    this.Globals = GD0SpecialAnimationGlobals_GetInstance()
    this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
    this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
    this.Resources = GD0SpecialAnimationGDResources_GetInstance()
    this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
    this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
    this.HalfScale = (this.Scale) / 2.0
    this.ScaleTouchButtons = 1.0
    this.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17158"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17176"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17248"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17266"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17338"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17439"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17466"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17529"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17556"/><xsl:text>GDNode(this)
    this.NODE_17699 = NewGD17699GDNode(this)
    this.NODE_17727 = NewGD17727GDNode(this)
    this.NODE_17748 = NewGD17748GDNode(this)
    this.NODE_17778 = NewGD17778GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17836"/><xsl:text>GDNode(this)
    this.NODE_17885 = NewGD17885GDNode(this)
    this.NODE_17915 = NewGD17915GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node18005"/><xsl:text>GDNode(this)
    this.NODE_18027 = NewGD18027GDNode(this)
    this.NODE_18045 = NewGD18045GDNode(this)
    this.NODE_18067 = NewGD18067GDNode(this)
    this.NODE_18085 = NewGD18085GDNode(this)
    this.NODE_18107 = NewGD18107GDNode(this)
    this.NODE_18168 = NewGD18168GDNode(this)
    this.NODE_18338 = NewGD18338GDNode(this)
    this.NODE_18438 = NewGD18438GDNode(this)
    this.NODE_18506 = NewGD18506GDNode(this)
    this.NODE_18528 = NewGD18528GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node18556"/><xsl:text>GDNode(this)
    this.NODE_18716 = NewGD18716GDNode(this)
    this.NODE_18895 = NewGD18895GDNode(this)
    this.NODE_18909 = NewGD18909GDNode(this)
    this.NODE_19095 = NewGD19095GDNode(this)
    this.NODE_19259 = NewGD19259GDNode(this)
    this.NODE_19277 = NewGD19277GDNode(this)
    this.NODE_19319 = NewGD19319GDNode(this)
    this.NODE_19337 = NewGD19337GDNode(this)
    this.NODE_19379 = NewGD19379GDNode(this)
    this.NODE_19397 = NewGD19397GDNode(this)
    this.NODE_19439 = NewGD19439GDNode(this)
    this.NODE_19457 = NewGD19457GDNode(this)
    this.NODE_19499 = NewGD19499GDNode(this)
    this.NODE_19517 = NewGD19517GDNode(this)
    this.NODE_19578 = NewGD19578GDNode(this)
    this.NODE_19606 = NewGD19606GDNode(this)
    this.NODE_19699 = NewGD19699GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node19766"/><xsl:text>GDNode(this)
    this.NODE_19855 = NewGD19855GDNode(this)
    this.NODE_19948 = NewGD19948GDNode(this)
    this.NODE_20168 = NewGD20168GDNode(this)
    this.NODE_20196 = NewGD20196GDNode(this)
    this.NODE_20296 = NewGD20296GDNode(this)
    this.NODE_20328 = NewGD20328GDNode(this)
    this.NODE_20378 = NewGD20378GDNode(this)
    this.NODE_20406 = NewGD20406GDNode(this)
    this.NODE_20437 = NewGD20437GDNode(this)
    this.NODE_20478 = NewGD20478GDNode(this)
    this.NODE_20525 = NewGD20525GDNode(this)
    this.NODE_20566 = NewGD20566GDNode(this)
    this.NODE_20627 = NewGD20627GDNode(this)
    this.NODE_20655 = NewGD20655GDNode(this)
    this.NODE_20767 = NewGD20767GDNode(this)
    this.NODE_20789 = NewGD20789GDNode(this)
    this.NODE_20847 = NewGD20847GDNode(this)
</xsl:text>
</xsl:template>

<xsl:template name="fragment39">
<xsl:text>    this.NODE_20915 = NewGD20915GDNode(this)
    this.NODE_20929 = NewGD20929GDNode(this)
    this.NODE_20947 = NewGD20947GDNode(this)
    this.NODE_20965 = NewGD20965GDNode(this)
    this.NODE_21037 = NewGD21037GDNode(this)
}

func NewGD0Action1GDNodes() *GD0Action1GDNodes {
    this := &amp;GD0Action1GDNodes{}
    this.initFields()
    return this
}


func GD0Action1GDNodes_GetInstance() *GD0Action1GDNodes {
        if GD0Action1GDNodes_Instance == NullUtil_GetInstance().NULL_OBJECT {
            GD0Action1GDNodes_Instance = NewGD0Action1GDNodes()
        }
        return func() *GD0Action1GDNodes { value := any(GD0Action1GDNodes_Instance); if value == nil { var zero *GD0Action1GDNodes; return zero }; return value.(*GD0Action1GDNodes) }()
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
type GD</xsl:text><xsl:value-of select="$node17158"/><xsl:text>GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17158"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17158"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17158"/><xsl:text> = "B: Action nodeId=N82694 - </xsl:text><xsl:value-of select="$node17158"/><xsl:text> type=ModVarScene parameters=enemyDirection,=,1,"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17158"/><xsl:text>GDNode(outer *GD0Action1GDNodes) *GD</xsl:text><xsl:value-of select="$node17158"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node17158"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node17158"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17158"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.EnemyDirection = 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17158"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17158"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.EnemyDirection = 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17158"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17158"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
type GD</xsl:text><xsl:value-of select="$node17176"/><xsl:text>GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17176"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17176"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17176"/><xsl:text> = "B: Action nodeId=N82712 - </xsl:text><xsl:value-of select="$node17176"/><xsl:text> type=ModVarScene parameters=enemyRow,=,1,"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17176"/><xsl:text>GDNode(outer *GD0Action1GDNodes) *GD</xsl:text><xsl:value-of select="$node17176"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node17176"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node17176"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17176"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.EnemyRow = 1
</xsl:text>
</xsl:template>

<xsl:template name="fragment40">
<xsl:text>                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17176"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17176"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.EnemyRow = 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17176"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17176"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
type GD</xsl:text><xsl:value-of select="$node17248"/><xsl:text>GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17248"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17248"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17248"/><xsl:text> = "B: Action nodeId=N82784 - </xsl:text><xsl:value-of select="$node17248"/><xsl:text> type=ModVarScene parameters=UFOTime,=,0,"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17248"/><xsl:text>GDNode(outer *GD0Action1GDNodes) *GD</xsl:text><xsl:value-of select="$node17248"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node17248"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node17248"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17248"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.UFOTime = 0
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17248"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17248"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.UFOTime = 0
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17248"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17248"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
type GD</xsl:text><xsl:value-of select="$node17266"/><xsl:text>GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17266"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17266"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17266"/><xsl:text> = "B: Action nodeId=N82802 - </xsl:text><xsl:value-of select="$node17266"/><xsl:text> type=ModVarScene parameters=delayNominator,=,600,"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17266"/><xsl:text>GDNode(outer *GD0Action1GDNodes) *GD</xsl:text><xsl:value-of select="$node17266"/><xsl:text>GDNode {
</xsl:text>
</xsl:template>

<xsl:template name="fragment41">
<xsl:text>        this := &amp;GD</xsl:text><xsl:value-of select="$node17266"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node17266"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17266"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.DelayNominator = 600
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17266"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17266"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.DelayNominator = 600
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17266"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17266"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=2 conditionEventPosition= 
type GD</xsl:text><xsl:value-of select="$node17338"/><xsl:text>GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17338"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17338"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17338"/><xsl:text> = "B: Action nodeId=N82874 - </xsl:text><xsl:value-of select="$node17338"/><xsl:text> type=ModVarScene parameters=bombFrequency,=,2,"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17338"/><xsl:text>GDNode(outer *GD0Action1GDNodes) *GD</xsl:text><xsl:value-of select="$node17338"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node17338"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node17338"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17338"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.BombFrequency = 2
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17338"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17338"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.BombFrequency = 2
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17338"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17338"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=3 conditionEventPosition=2 
type GD</xsl:text><xsl:value-of select="$node17439"/><xsl:text>GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17439"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17439"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
</xsl:text>
</xsl:template>

<xsl:template name="fragment42">
<xsl:text>        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17439"/><xsl:text> = "B: Action nodeId=N82975 - </xsl:text><xsl:value-of select="$node17439"/><xsl:text> type=SetY parameters=Left,=,this.gdUtil.SceneWindowHeight() - Left.Height(null),"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17439"/><xsl:text>GDNode(outer *GD0Action1GDNodes) *GD</xsl:text><xsl:value-of select="$node17439"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node17439"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node17439"/><xsl:text>)
            this.initFields()
        return this
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17439"/><xsl:text>GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var LeftGDGameLayerList IBasicArrayList = this.Globals.LeftGDGameLayerList; _ = LeftGDGameLayerList
                var size2 int = LeftGDGameLayerList.Size(); _ = size2
                var LeftGDGameLayer *GDGameLayer; _ = LeftGDGameLayer
                var Left *Left; _ = Left
                for index2 := int(0); index2 &lt; size2; index2++ {
                    LeftGDGameLayer = func() *GDGameLayer { value := any(LeftGDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Left = func() *Left { value := any(LeftGDGameLayer.GdObject); if value == nil { var zero *Left; return zero }; return value.(*Left) }()
                    Left.SetY(this.GdUtil.SceneWindowHeight() - Left.Height(nil))
                    LeftGDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17439"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17439"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var LeftGDGameLayer *GDGameLayer = gameLayerArray[10]; _ = LeftGDGameLayer
                var Left *Left = func() *Left { value := any(LeftGDGameLayer.GdObject); if value == nil { var zero *Left; return zero }; return value.(*Left) }(); _ = Left
                Left.SetY(this.GdUtil.SceneWindowHeight() - Left.Height(nil))
                LeftGDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17439"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17439"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetY(y)
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=4 conditionEventPosition=2 
type GD</xsl:text><xsl:value-of select="$node17466"/><xsl:text>GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17466"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17466"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17466"/><xsl:text> = "B: Action nodeId=N83002 - </xsl:text><xsl:value-of select="$node17466"/><xsl:text> type=SetX parameters=Right,=,Right.Width(null),"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17466"/><xsl:text>GDNode(outer *GD0Action1GDNodes) *GD</xsl:text><xsl:value-of select="$node17466"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node17466"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node17466"/><xsl:text>)
            this.initFields()
        return this
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17466"/><xsl:text>GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var RightGDGameLayerList IBasicArrayList = this.Globals.RightGDGameLayerList; _ = RightGDGameLayerList
                var size2 int = RightGDGameLayerList.Size(); _ = size2
                var RightGDGameLayer *GDGameLayer; _ = RightGDGameLayer
                var Right *Right; _ = Right
                for index2 := int(0); index2 &lt; size2; index2++ {
                    RightGDGameLayer = func() *GDGameLayer { value := any(RightGDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Right = func() *Right { value := any(RightGDGameLayer.GdObject); if value == nil { var zero *Right; return zero }; return value.(*Right) }()
                    Right.SetX(Right.Width(nil))
                    RightGDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17466"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17466"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
</xsl:text>
</xsl:template>

<xsl:template name="fragment43">
<xsl:text>                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var RightGDGameLayer *GDGameLayer = gameLayerArray[11]; _ = RightGDGameLayer
                var Right *Right = func() *Right { value := any(RightGDGameLayer.GdObject); if value == nil { var zero *Right; return zero }; return value.(*Right) }(); _ = Right
                Right.SetX(Right.Width(nil))
                RightGDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17466"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17466"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetX(x)
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=5 conditionEventPosition=2 
type GD</xsl:text><xsl:value-of select="$node17529"/><xsl:text>GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17529"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17529"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17529"/><xsl:text> = "B: Action nodeId=N83065 - </xsl:text><xsl:value-of select="$node17529"/><xsl:text> type=SetY parameters=Fire,=,this.gdUtil.SceneWindowHeight() - Fire.Height(null),"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17529"/><xsl:text>GDNode(outer *GD0Action1GDNodes) *GD</xsl:text><xsl:value-of select="$node17529"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node17529"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node17529"/><xsl:text>)
            this.initFields()
        return this
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17529"/><xsl:text>GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var FireGDGameLayerList IBasicArrayList = this.Globals.FireGDGameLayerList; _ = FireGDGameLayerList
                var size2 int = FireGDGameLayerList.Size(); _ = size2
                var FireGDGameLayer *GDGameLayer; _ = FireGDGameLayer
                var Fire *Fire; _ = Fire
                for index2 := int(0); index2 &lt; size2; index2++ {
                    FireGDGameLayer = func() *GDGameLayer { value := any(FireGDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Fire = func() *Fire { value := any(FireGDGameLayer.GdObject); if value == nil { var zero *Fire; return zero }; return value.(*Fire) }()
                    Fire.SetY(this.GdUtil.SceneWindowHeight() - Fire.Height(nil))
                    FireGDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17529"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17529"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var FireGDGameLayer *GDGameLayer = gameLayerArray[12]; _ = FireGDGameLayer
                var Fire *Fire = func() *Fire { value := any(FireGDGameLayer.GdObject); if value == nil { var zero *Fire; return zero }; return value.(*Fire) }(); _ = Fire
                Fire.SetY(this.GdUtil.SceneWindowHeight() - Fire.Height(nil))
                FireGDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17529"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17529"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetY(y)
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=6 conditionEventPosition=2 
type GD</xsl:text><xsl:value-of select="$node17556"/><xsl:text>GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17556"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17556"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment44">
<xsl:text>        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17556"/><xsl:text> = "B: Action nodeId=N83092 - </xsl:text><xsl:value-of select="$node17556"/><xsl:text> type=SetX parameters=Ship,=,(this.gdUtil.SceneWindowWidth() / 2) - (Ship.Width(null) / 2),"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17556"/><xsl:text>GDNode(outer *GD0Action1GDNodes) *GD</xsl:text><xsl:value-of select="$node17556"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node17556"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node17556"/><xsl:text>)
            this.initFields()
        return this
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17556"/><xsl:text>GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var ShipGDGameLayerList IBasicArrayList = this.Globals.ShipGDGameLayerList; _ = ShipGDGameLayerList
                var size2 int = ShipGDGameLayerList.Size(); _ = size2
                var ShipGDGameLayer *GDGameLayer; _ = ShipGDGameLayer
                var Ship *Ship; _ = Ship
                for index2 := int(0); index2 &lt; size2; index2++ {
                    ShipGDGameLayer = func() *GDGameLayer { value := any(ShipGDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Ship = func() *Ship { value := any(ShipGDGameLayer.GdObject); if value == nil { var zero *Ship; return zero }; return value.(*Ship) }()
                    Ship.SetX((this.GdUtil.SceneWindowWidth() / 2) - (Ship.Width(nil) / 2))
                    ShipGDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17556"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17556"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var ShipGDGameLayer *GDGameLayer = gameLayerArray[7]; _ = ShipGDGameLayer
                var Ship *Ship = func() *Ship { value := any(ShipGDGameLayer.GdObject); if value == nil { var zero *Ship; return zero }; return value.(*Ship) }(); _ = Ship
                Ship.SetX((this.GdUtil.SceneWindowWidth() / 2) - (Ship.Width(nil) / 2))
                ShipGDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17556"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node17556"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetX(x)
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=10 conditionEventPosition=2 
type GD17699GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_17699 string
}


func (this *GD17699GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_17699 = "B: Action nodeId=N83235 - 17699 type=BuiltinExternalLayouts::CreateObjectsFromExternalLayout parameters=,PortraitBases,0,0,1,"
}
    

    func NewGD17699GDNode(outer *GD0Action1GDNodes) *GD17699GDNode {
        this := &amp;GD17699GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(17699)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD17699GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gdLayoutGDNodes *GD0SpecialAnimationExternalLayoutGDNodes = GD0SpecialAnimationExternalLayoutGDNodes_GetInstance(); _ = gdLayoutGDNodes
            var LAYOUT string = "PortraitBases"; _ = LAYOUT
            var size int = gdLayoutGDNodes.LayoutNameList.Size(); _ = size
            var key string; _ = key
            var index int = 0; _ = index
            for index &lt; size {
                key = func() string { value := any(gdLayoutGDNodes.LayoutNameList.Get(index)); if value == nil { var zero string; return zero }; return value.(string) }()
                if this.TsUtil.CompareTo(key, LAYOUT) == 0 {
                    break
                }
                index++
            }
            var layoutGDNode *GDNode = func() *GDNode { value := any(gdLayoutGDNodes.LayoutGDNodeList.Get(index)); if value == nil { var zero *GDNode; return zero }; return value.(*GDNode) }(); _ = layoutGDNode
            layoutGDNode.Process()
            return true
    }
    

    // throws Exception
    func (this *GD17699GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            return this.Process()
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=10 
type GD17727GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_17727 string
}


func (this *GD17727GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
</xsl:text>
</xsl:template>

<xsl:template name="fragment45">
<xsl:text>        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_17727 = "B: Action nodeId=N83263 - 17727 type=ResizableCapability::ResizableBehavior::SetSize parameters=Background,Resizable,this.gdUtil.SceneWindowWidth() + 30,this.gdUtil.SceneWindowHeight() + 30,"
}
    

    func NewGD17727GDNode(outer *GD0Action1GDNodes) *GD17727GDNode {
        this := &amp;GD17727GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(17727)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD17727GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_17727, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BackgroundGDGameLayerList IBasicArrayList = this.Globals.BackgroundGDGameLayerList; _ = BackgroundGDGameLayerList
                var size int = BackgroundGDGameLayerList.Size(); _ = size
                var BackgroundGDGameLayer *GDGameLayer; _ = BackgroundGDGameLayer
                var Background *Background; _ = Background
                for index := int(0); index &lt; size; index++ {
                    BackgroundGDGameLayer = func() *GDGameLayer { value := any(BackgroundGDGameLayerList.Get(index)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Background = func() *Background { value := any(BackgroundGDGameLayer.GdObject); if value == nil { var zero *Background; return zero }; return value.(*Background) }()
                    Background.UpdateSize(this.GdUtil.SceneWindowWidth() + 30, int(this.GdUtil.SceneWindowHeight()) + 30)
                    BackgroundGDGameLayer.UpdateSize()
                    BackgroundGDGameLayer.SetScalable()
                    BackgroundGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD17727GDNode) ProcessIndex(index int) bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_17727, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BackgroundGDGameLayerList IBasicArrayList = this.Globals.BackgroundGDGameLayerList; _ = BackgroundGDGameLayerList
                var BackgroundGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(BackgroundGDGameLayerList.Get(index)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = BackgroundGDGameLayer
                var Background *Background = func() *Background { value := any(BackgroundGDGameLayer.GdObject); if value == nil { var zero *Background; return zero }; return value.(*Background) }(); _ = Background
                Background.UpdateSize(this.GdUtil.SceneWindowWidth() + 30, int(this.GdUtil.SceneWindowHeight()) + 30)
                BackgroundGDGameLayer.UpdateSize()
                BackgroundGDGameLayer.SetScalable()
                BackgroundGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD17727GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD17727GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_17727, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BackgroundGDGameLayer *GDGameLayer = gameLayerArray[8]; _ = BackgroundGDGameLayer
                var Background *Background = func() *Background { value := any(BackgroundGDGameLayer.GdObject); if value == nil { var zero *Background; return zero }; return value.(*Background) }(); _ = Background
                Background.UpdateSize(this.GdUtil.SceneWindowWidth() + 30, int(this.GdUtil.SceneWindowHeight()) + 30)
                BackgroundGDGameLayer.UpdateSize()
                BackgroundGDGameLayer.SetScalable()
                BackgroundGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD17727GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD17727GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=10 
type GD17748GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_17748 string
}


func (this *GD17748GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_17748 = "B: Action nodeId=N83284 - 17748 type=ScalableCapability::ScalableBehavior::SetValue parameters=Background,Scale,=,58 / 100,"
}
    

    func NewGD17748GDNode(outer *GD0Action1GDNodes) *GD17748GDNode {
        this := &amp;GD17748GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(17748)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD17748GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_17748, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var size int = this.Globals.BackgroundGDGameLayerList.Size(); _ = size
                var BackgroundGDGameLayer *GDGameLayer; _ = BackgroundGDGameLayer
                var Background *GDObject; _ = Background
                for index := int(0); index &lt; size; index++ {
                    BackgroundGDGameLayer = func() *GDGameLayer { value := any(this.Globals.BackgroundGDGameLayerList.Get(index)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Background = BackgroundGDGameLayer.GdObject
                    Background.ScaleY = float32((58 / 100))
                    Background.ScaleX = Background.ScaleY
</xsl:text>
</xsl:template>

<xsl:template name="fragment46">
<xsl:text>                    BackgroundGDGameLayer.SetScalable()
                    BackgroundGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD17748GDNode) ProcessIndex(index int) bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_17748, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BackgroundGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(this.Globals.BackgroundGDGameLayerList.Get(index)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = BackgroundGDGameLayer
                var Background *Background = func() *Background { value := any(BackgroundGDGameLayer.GdObject); if value == nil { var zero *Background; return zero }; return value.(*Background) }(); _ = Background
                Background.ScaleY = float32((58 / 100))
                Background.ScaleX = Background.ScaleY
                BackgroundGDGameLayer.SetScalable()
                BackgroundGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD17748GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD17748GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_17748, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BackgroundGDGameLayer *GDGameLayer = gameLayerArray[8]; _ = BackgroundGDGameLayer
                var Background *Background = func() *Background { value := any(BackgroundGDGameLayer.GdObject); if value == nil { var zero *Background; return zero }; return value.(*Background) }(); _ = Background
                Background.ScaleY = float32((58 / 100))
                Background.ScaleX = Background.ScaleY
                BackgroundGDGameLayer.SetScalable()
                BackgroundGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD17748GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD17748GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=2 conditionEventPosition=10 
type GD17778GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_17778 string
}


func (this *GD17778GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_17778 = "B: Action nodeId=N83314 - 17778 type=SetY parameters=Base,=,(Base.Y() - 362 - 156 - 444) + this.gdUtil.SceneWindowHeight(),"
}
    

    func NewGD17778GDNode(outer *GD0Action1GDNodes) *GD17778GDNode {
        this := &amp;GD17778GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(17778)
            this.initFields()
        return this
    }
    

    func (this *GD17778GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_17778, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var BaseGDGameLayerList IBasicArrayList = this.Globals.BaseGDGameLayerList; _ = BaseGDGameLayerList
                var size2 int = BaseGDGameLayerList.Size(); _ = size2
                var BaseGDGameLayer *GDGameLayer; _ = BaseGDGameLayer
                var Base *Base; _ = Base
                for index2 := int(0); index2 &lt; size2; index2++ {
                    BaseGDGameLayer = func() *GDGameLayer { value := any(BaseGDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Base = func() *Base { value := any(BaseGDGameLayer.GdObject); if value == nil { var zero *Base; return zero }; return value.(*Base) }()
                    Base.SetY((Base.Y() - 362 - 156 - 444) + this.GdUtil.SceneWindowHeight())
                    BaseGDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD17778GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD17778GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_17778, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BaseGDGameLayer *GDGameLayer = gameLayerArray[19]; _ = BaseGDGameLayer
                var Base *Base = func() *Base { value := any(BaseGDGameLayer.GdObject); if value == nil { var zero *Base; return zero }; return value.(*Base) }(); _ = Base
                Base.SetY((Base.Y() - 362 - 156 - 444) + this.GdUtil.SceneWindowHeight())
                BaseGDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD17778GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD17778GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetY(y)
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=12 conditionEventPosition=2 
type GD</xsl:text><xsl:value-of select="$node17836"/><xsl:text>GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
</xsl:text>
</xsl:template>

<xsl:template name="fragment47">
<xsl:text>    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17836"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17836"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node17836"/><xsl:text> = "B: Action nodeId=N83372 - </xsl:text><xsl:value-of select="$node17836"/><xsl:text> type=BuiltinExternalLayouts::CreateObjectsFromExternalLayout parameters=,LandscapeBases,0,0,1,"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17836"/><xsl:text>GDNode(outer *GD0Action1GDNodes) *GD</xsl:text><xsl:value-of select="$node17836"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node17836"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node17836"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17836"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gdLayoutGDNodes *GD0SpecialAnimationExternalLayoutGDNodes = GD0SpecialAnimationExternalLayoutGDNodes_GetInstance(); _ = gdLayoutGDNodes
            var LAYOUT string = "LandscapeBases"; _ = LAYOUT
            var size int = gdLayoutGDNodes.LayoutNameList.Size(); _ = size
            var key string; _ = key
            var index int = 0; _ = index
            for index &lt; size {
                key = func() string { value := any(gdLayoutGDNodes.LayoutNameList.Get(index)); if value == nil { var zero string; return zero }; return value.(string) }()
                if this.TsUtil.CompareTo(key, LAYOUT) == 0 {
                    break
                }
                index++
            }
            var layoutGDNode *GDNode = func() *GDNode { value := any(gdLayoutGDNodes.LayoutGDNodeList.Get(index)); if value == nil { var zero *GDNode; return zero }; return value.(*GDNode) }(); _ = layoutGDNode
            layoutGDNode.Process()
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17836"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            return this.Process()
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=12 
type GD17885GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_17885 string
}


func (this *GD17885GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_17885 = "B: Action nodeId=N83421 - 17885 type=ScalableCapability::ScalableBehavior::SetValue parameters=Background,Scale,=,116 / 100,"
}
    

    func NewGD17885GDNode(outer *GD0Action1GDNodes) *GD17885GDNode {
        this := &amp;GD17885GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(17885)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD17885GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_17885, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var size int = this.Globals.BackgroundGDGameLayerList.Size(); _ = size
                var BackgroundGDGameLayer *GDGameLayer; _ = BackgroundGDGameLayer
                var Background *GDObject; _ = Background
                for index := int(0); index &lt; size; index++ {
                    BackgroundGDGameLayer = func() *GDGameLayer { value := any(this.Globals.BackgroundGDGameLayerList.Get(index)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Background = BackgroundGDGameLayer.GdObject
                    Background.ScaleY = float32((116 / 100))
                    Background.ScaleX = Background.ScaleY
                    BackgroundGDGameLayer.SetScalable()
                    BackgroundGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD17885GDNode) ProcessIndex(index int) bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_17885, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BackgroundGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(this.Globals.BackgroundGDGameLayerList.Get(index)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = BackgroundGDGameLayer
                var Background *Background = func() *Background { value := any(BackgroundGDGameLayer.GdObject); if value == nil { var zero *Background; return zero }; return value.(*Background) }(); _ = Background
                Background.ScaleY = float32((116 / 100))
                Background.ScaleX = Background.ScaleY
                BackgroundGDGameLayer.SetScalable()
                BackgroundGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD17885GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD17885GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
</xsl:text>
</xsl:template>

<xsl:template name="fragment48">
<xsl:text>                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_17885, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BackgroundGDGameLayer *GDGameLayer = gameLayerArray[8]; _ = BackgroundGDGameLayer
                var Background *Background = func() *Background { value := any(BackgroundGDGameLayer.GdObject); if value == nil { var zero *Background; return zero }; return value.(*Background) }(); _ = Background
                Background.ScaleY = float32((116 / 100))
                Background.ScaleX = Background.ScaleY
                BackgroundGDGameLayer.SetScalable()
                BackgroundGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD17885GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD17885GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=2 conditionEventPosition=12 
type GD17915GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_17915 string
}


func (this *GD17915GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_17915 = "B: Action nodeId=N83451 - 17915 type=SetY parameters=Base,=,(Base.Y() - 362 - 156 - 30) + this.gdUtil.SceneWindowHeight(),"
}
    

    func NewGD17915GDNode(outer *GD0Action1GDNodes) *GD17915GDNode {
        this := &amp;GD17915GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(17915)
            this.initFields()
        return this
    }
    

    func (this *GD17915GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_17915, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var BaseGDGameLayerList IBasicArrayList = this.Globals.BaseGDGameLayerList; _ = BaseGDGameLayerList
                var size2 int = BaseGDGameLayerList.Size(); _ = size2
                var BaseGDGameLayer *GDGameLayer; _ = BaseGDGameLayer
                var Base *Base; _ = Base
                for index2 := int(0); index2 &lt; size2; index2++ {
                    BaseGDGameLayer = func() *GDGameLayer { value := any(BaseGDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Base = func() *Base { value := any(BaseGDGameLayer.GdObject); if value == nil { var zero *Base; return zero }; return value.(*Base) }()
                    Base.SetY((Base.Y() - 362 - 156 - 30) + this.GdUtil.SceneWindowHeight())
                    BaseGDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD17915GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD17915GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_17915, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BaseGDGameLayer *GDGameLayer = gameLayerArray[19]; _ = BaseGDGameLayer
                var Base *Base = func() *Base { value := any(BaseGDGameLayer.GdObject); if value == nil { var zero *Base; return zero }; return value.(*Base) }(); _ = Base
                Base.SetY((Base.Y() - 362 - 156 - 30) + this.GdUtil.SceneWindowHeight())
                BaseGDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD17915GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD17915GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetY(y)
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=13 
type GD</xsl:text><xsl:value-of select="$node18005"/><xsl:text>GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> string
    CreatedGameLayer ICollidableDestroyableDamageableLayer
}


func (this *GD</xsl:text><xsl:value-of select="$node18005"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node18005"/><xsl:text> = "B: Action nodeId=N83541 - </xsl:text><xsl:value-of select="$node18005"/><xsl:text> type=Create parameters=,Invader1,this.gdUtil.Variable(this.globals.invader1Count) * 64,24,,"
        this.CreatedGameLayer = CollidableDestroyableDamageableLayer_GetNullInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment49">
<xsl:text>}
    

    func NewGD</xsl:text><xsl:value-of select="$node18005"/><xsl:text>GDNode(outer *GD0Action1GDNodes) *GD</xsl:text><xsl:value-of select="$node18005"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node18005"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node18005"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node18005"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
            var Invader1GDGameLayerList IBasicArrayList = this.Globals.Invader1GDGameLayerList; _ = Invader1GDGameLayerList
            var Invader1 *Invader1 = func() *Invader1 { value := any(this.GdObjectsFactory.Invader1GDObjectFactory.Get((int((this.ImageResources.Invader1Height(0)))), (int((this.ImageResources.Invader1Height(0)))), this.Globals.INVADER1_OBJECT_NAME)); if value == nil { var zero *Invader1; return zero }; return value.(*Invader1) }(); _ = Invader1
            Invader1.Set(this.StringUtil.EMPTY_STRING, this.GdUtil.Variable(this.Globals.Invader1Count) * 64, 24, 6)
            this.ProcessCreateWithGDObject(Invader1)
            this.ProcessEnd()
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node18005"/><xsl:text>GDNode) ProcessCreate() bool {
            this.GDNode.ProcessStats()
            var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
            var Invader1GDGameLayerList IBasicArrayList = this.Globals.Invader1GDGameLayerList; _ = Invader1GDGameLayerList
            var Invader1 *Invader1 = func() *Invader1 { value := any(this.GdObjectsFactory.Invader1GDObjectFactory.Get((int((this.ImageResources.Invader1Height(0)))), (int((this.ImageResources.Invader1Height(0)))), this.Globals.INVADER1_OBJECT_NAME)); if value == nil { var zero *Invader1; return zero }; return value.(*Invader1) }(); _ = Invader1
            Invader1.Set(this.StringUtil.EMPTY_STRING, this.GdUtil.Variable(this.Globals.Invader1Count) * 64, 24, 6)
            this.ProcessCreateWithGDObject(Invader1)
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node18005"/><xsl:text>GDNode) ProcessCreateWithGDObject(gdObject *GDObject) bool {
            this.GDNode.ProcessCreateStats(gdObject)
            var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
            var Invader1GDGameLayer *GDGameLayer; _ = Invader1GDGameLayer
            if this.Globals.Invader1CacheGDGameLayerList.Size() &lt; 1 {
                if int(this.GameGlobals.CreationIndex[4]) == Integer_MAX_VALUE {
                    this.GameGlobals.CreationIndex[4] = 0
                }
                Invader1GDGameLayer = this.Resources.Invader1GDGameLayerFactory.Create(0, fmt.Sprint(stringBuilder.Append(this.Globals.INVADER1_OBJECT_NAME).Append(CommonSeps_GetInstance().UNDERSCORE).Appendint(int(this.GameGlobals.CreationIndex[4]))), gdObject, this.Scale, this.Scale, GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
                this.GameGlobals.CreationIndex[4] = this.GameGlobals.CreationIndex[4] + 1
            } else {
                Invader1GDGameLayer = func() *GDGameLayer { value := any(this.Globals.Invader1CacheGDGameLayerList.RemoveAt(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                Invader1GDGameLayer.SetGDObject(gdObject)
            }
            var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
            var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
            this.GameGlobals.TempGameLayerArray[4] = Invader1GDGameLayer
            Invader1GDGameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
            this.Globals.Invader1GDGameLayerList.Add(Invader1GDGameLayer)
            this.CreatedGameLayer = Invader1GDGameLayer
            return false
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node18005"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node18005"/><xsl:text>GDNode) ProcessCreateGD(gameLayerArray []*GDGameLayer) bool {
            var Invader1GDGameLayerList IBasicArrayList = this.Globals.Invader1GDGameLayerList; _ = Invader1GDGameLayerList
            var Invader1 *Invader1 = func() *Invader1 { value := any(this.GdObjectsFactory.Invader1GDObjectFactory.Get((int((this.ImageResources.Invader1Height(0)))), (int((this.ImageResources.Invader1Height(0)))), this.Globals.INVADER1_OBJECT_NAME)); if value == nil { var zero *Invader1; return zero }; return value.(*Invader1) }(); _ = Invader1
            Invader1.Set(this.StringUtil.EMPTY_STRING, this.GdUtil.Variable(this.Globals.Invader1Count) * 64, 24, 6)
            this.ProcessCreateWithGDObject(Invader1)
            return false
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node18005"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var Invader1GDGameLayerList IBasicArrayList = this.Globals.Invader1GDGameLayerList; _ = Invader1GDGameLayerList
                var Invader1 *Invader1 = func() *Invader1 { value := any(this.GdObjectsFactory.Invader1GDObjectFactory.Get((int((this.ImageResources.Invader1Height(0)))), (int((this.ImageResources.Invader1Height(0)))), this.Globals.INVADER1_OBJECT_NAME)); if value == nil { var zero *Invader1; return zero }; return value.(*Invader1) }(); _ = Invader1
                Invader1.Set(this.StringUtil.EMPTY_STRING, this.GdUtil.Variable(this.Globals.Invader1Count) * 64, 24, 6)
                this.ProcessCreateWithGDObject(Invader1)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node18005"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node18005"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node18005"/><xsl:text>GDNode) ProcessEnd() {
            this.GDNode.ProcessEndStats()
            if this.CreatedGameLayer != CollidableDestroyableDamageableLayer_GetNullInstance() {
                var Invader1GDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(this.CreatedGameLayer); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = Invader1GDGameLayer
                Invader1GDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
                var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
                allBinaryGameLayerManager.Insert(Invader1GDGameLayer)
            } else {
            }
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=13 
type GD18027GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18027 string
}


func (this *GD18027GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
</xsl:text>
</xsl:template>

<xsl:template name="fragment50">
<xsl:text>        this.ACTION_AS_STRING_18027 = "B: Action nodeId=N83563 - 18027 type=ModVarScene parameters=invader1Count,+,1,"
}
    

    func NewGD18027GDNode(outer *GD0Action1GDNodes) *GD18027GDNode {
        this := &amp;GD18027GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18027)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18027GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18027, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.Invader1Count += 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD18027GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18027GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18027, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.Invader1Count += 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18027GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18027GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=13 
type GD18045GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18045 string
    CreatedGameLayer ICollidableDestroyableDamageableLayer
}


func (this *GD18045GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18045 = "B: Action nodeId=N83581 - 18045 type=Create parameters=,Invader2,this.gdUtil.Variable(this.globals.invader2Count) * 64,88,,"
        this.CreatedGameLayer = CollidableDestroyableDamageableLayer_GetNullInstance()
}
    

    func NewGD18045GDNode(outer *GD0Action1GDNodes) *GD18045GDNode {
        this := &amp;GD18045GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18045)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18045GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
            var Invader1GDGameLayer *GDGameLayer = gameLayerArray[4]; _ = Invader1GDGameLayer
            var Invader1 *Invader1 = func() *Invader1 { value := any(Invader1GDGameLayer.GdObject); if value == nil { var zero *Invader1; return zero }; return value.(*Invader1) }(); _ = Invader1
            var Invader2GDGameLayerList IBasicArrayList = this.Globals.Invader2GDGameLayerList; _ = Invader2GDGameLayerList
            var Invader2 *Invader2 = func() *Invader2 { value := any(this.GdObjectsFactory.Invader2GDObjectFactory.Get((int((this.ImageResources.Invader2Height(0)))), (int((this.ImageResources.Invader2Height(0)))), this.Globals.INVADER2_OBJECT_NAME)); if value == nil { var zero *Invader2; return zero }; return value.(*Invader2) }(); _ = Invader2
            Invader2.Set(this.StringUtil.EMPTY_STRING, this.GdUtil.Variable(this.Globals.Invader2Count) * 64, 88, 6)
            this.ProcessCreateWithGDObject(Invader2)
            this.ProcessEnd()
            return true
    }
    

    // throws Exception
    func (this *GD18045GDNode) ProcessCreate() bool {
            this.GDNode.ProcessStats()
            var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
            var Invader1GDGameLayer *GDGameLayer = gameLayerArray[4]; _ = Invader1GDGameLayer
            var Invader1 *Invader1 = func() *Invader1 { value := any(Invader1GDGameLayer.GdObject); if value == nil { var zero *Invader1; return zero }; return value.(*Invader1) }(); _ = Invader1
            var Invader2GDGameLayerList IBasicArrayList = this.Globals.Invader2GDGameLayerList; _ = Invader2GDGameLayerList
            var Invader2 *Invader2 = func() *Invader2 { value := any(this.GdObjectsFactory.Invader2GDObjectFactory.Get((int((this.ImageResources.Invader2Height(0)))), (int((this.ImageResources.Invader2Height(0)))), this.Globals.INVADER2_OBJECT_NAME)); if value == nil { var zero *Invader2; return zero }; return value.(*Invader2) }(); _ = Invader2
            Invader2.Set(this.StringUtil.EMPTY_STRING, this.GdUtil.Variable(this.Globals.Invader2Count) * 64, 88, 6)
            this.ProcessCreateWithGDObject(Invader2)
            return true
    }
    

    // throws Exception
    func (this *GD18045GDNode) ProcessCreateWithGDObject(gdObject *GDObject) bool {
            this.GDNode.ProcessCreateStats(gdObject)
            var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
            var Invader2GDGameLayer *GDGameLayer; _ = Invader2GDGameLayer
            if this.Globals.Invader2CacheGDGameLayerList.Size() &lt; 1 {
                if int(this.GameGlobals.CreationIndex[5]) == Integer_MAX_VALUE {
                    this.GameGlobals.CreationIndex[5] = 0
                }
                Invader2GDGameLayer = this.Resources.Invader2GDGameLayerFactory.Create(0, fmt.Sprint(stringBuilder.Append(this.Globals.INVADER2_OBJECT_NAME).Append(CommonSeps_GetInstance().UNDERSCORE).Appendint(int(this.GameGlobals.CreationIndex[5]))), gdObject, this.Scale, this.Scale, GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
                this.GameGlobals.CreationIndex[5] = this.GameGlobals.CreationIndex[5] + 1
            } else {
                Invader2GDGameLayer = func() *GDGameLayer { value := any(this.Globals.Invader2CacheGDGameLayerList.RemoveAt(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                Invader2GDGameLayer.SetGDObject(gdObject)
            }
            var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
            var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
            this.GameGlobals.TempGameLayerArray[5] = Invader2GDGameLayer
            Invader2GDGameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
            this.Globals.Invader2GDGameLayerList.Add(Invader2GDGameLayer)
            this.CreatedGameLayer = Invader2GDGameLayer
            return false
    }
    

    // throws Exception
    func (this *GD18045GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18045GDNode) ProcessCreateGD(gameLayerArray []*GDGameLayer) bool {
            var Invader1GDGameLayer *GDGameLayer = gameLayerArray[4]; _ = Invader1GDGameLayer
            var Invader1 *Invader1 = func() *Invader1 { value := any(Invader1GDGameLayer.GdObject); if value == nil { var zero *Invader1; return zero }; return value.(*Invader1) }(); _ = Invader1
            var Invader2GDGameLayerList IBasicArrayList = this.Globals.Invader2GDGameLayerList; _ = Invader2GDGameLayerList
            var Invader2 *Invader2 = func() *Invader2 { value := any(this.GdObjectsFactory.Invader2GDObjectFactory.Get((int((this.ImageResources.Invader2Height(0)))), (int((this.ImageResources.Invader2Height(0)))), this.Globals.INVADER2_OBJECT_NAME)); if value == nil { var zero *Invader2; return zero }; return value.(*Invader2) }(); _ = Invader2
</xsl:text>
</xsl:template>

<xsl:template name="fragment51">
<xsl:text>            Invader2.Set(this.StringUtil.EMPTY_STRING, this.GdUtil.Variable(this.Globals.Invader2Count) * 64, 88, 6)
            this.ProcessCreateWithGDObject(Invader2)
            return false
    }
    

    // throws Exception
    func (this *GD18045GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18045, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var Invader1GDGameLayer *GDGameLayer = gameLayerArray[4]; _ = Invader1GDGameLayer
                var Invader1 *Invader1 = func() *Invader1 { value := any(Invader1GDGameLayer.GdObject); if value == nil { var zero *Invader1; return zero }; return value.(*Invader1) }(); _ = Invader1
                var Invader2GDGameLayerList IBasicArrayList = this.Globals.Invader2GDGameLayerList; _ = Invader2GDGameLayerList
                var Invader2 *Invader2 = func() *Invader2 { value := any(this.GdObjectsFactory.Invader2GDObjectFactory.Get((int((this.ImageResources.Invader2Height(0)))), (int((this.ImageResources.Invader2Height(0)))), this.Globals.INVADER2_OBJECT_NAME)); if value == nil { var zero *Invader2; return zero }; return value.(*Invader2) }(); _ = Invader2
                Invader2.Set(this.StringUtil.EMPTY_STRING, this.GdUtil.Variable(this.Globals.Invader2Count) * 64, 88, 6)
                this.ProcessCreateWithGDObject(Invader2)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18045GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18045GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }
    

    // throws Exception
    func (this *GD18045GDNode) ProcessEnd() {
            this.GDNode.ProcessEndStats()
            if this.CreatedGameLayer != CollidableDestroyableDamageableLayer_GetNullInstance() {
                var Invader2GDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(this.CreatedGameLayer); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = Invader2GDGameLayer
                Invader2GDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
                var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
                allBinaryGameLayerManager.Insert(Invader2GDGameLayer)
            } else {
            }
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=13 
type GD18067GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18067 string
}


func (this *GD18067GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18067 = "B: Action nodeId=N83603 - 18067 type=ModVarScene parameters=invader2Count,+,1,"
}
    

    func NewGD18067GDNode(outer *GD0Action1GDNodes) *GD18067GDNode {
        this := &amp;GD18067GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18067)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18067GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18067, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.Invader2Count += 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD18067GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18067GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18067, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.Invader2Count += 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18067GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18067GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=13 
type GD18085GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18085 string
    CreatedGameLayer ICollidableDestroyableDamageableLayer
}


func (this *GD18085GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment52">
<xsl:text>        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18085 = "B: Action nodeId=N83621 - 18085 type=Create parameters=,Invader3,this.gdUtil.Variable(this.globals.invader3Count) * 64,152,,"
        this.CreatedGameLayer = CollidableDestroyableDamageableLayer_GetNullInstance()
}
    

    func NewGD18085GDNode(outer *GD0Action1GDNodes) *GD18085GDNode {
        this := &amp;GD18085GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18085)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18085GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
            var Invader1GDGameLayer *GDGameLayer = gameLayerArray[4]; _ = Invader1GDGameLayer
            var Invader1 *Invader1 = func() *Invader1 { value := any(Invader1GDGameLayer.GdObject); if value == nil { var zero *Invader1; return zero }; return value.(*Invader1) }(); _ = Invader1
            var Invader2GDGameLayer *GDGameLayer = gameLayerArray[5]; _ = Invader2GDGameLayer
            var Invader2 *Invader2 = func() *Invader2 { value := any(Invader2GDGameLayer.GdObject); if value == nil { var zero *Invader2; return zero }; return value.(*Invader2) }(); _ = Invader2
            var Invader3GDGameLayerList IBasicArrayList = this.Globals.Invader3GDGameLayerList; _ = Invader3GDGameLayerList
            var Invader3 *Invader3 = func() *Invader3 { value := any(this.GdObjectsFactory.Invader3GDObjectFactory.Get((int((this.ImageResources.Invader3Height(0)))), (int((this.ImageResources.Invader3Height(0)))), this.Globals.INVADER3_OBJECT_NAME)); if value == nil { var zero *Invader3; return zero }; return value.(*Invader3) }(); _ = Invader3
            Invader3.Set(this.StringUtil.EMPTY_STRING, this.GdUtil.Variable(this.Globals.Invader3Count) * 64, 152, 6)
            this.ProcessCreateWithGDObject(Invader3)
            this.ProcessEnd()
            return true
    }
    

    // throws Exception
    func (this *GD18085GDNode) ProcessCreate() bool {
            this.GDNode.ProcessStats()
            var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
            var Invader1GDGameLayer *GDGameLayer = gameLayerArray[4]; _ = Invader1GDGameLayer
            var Invader1 *Invader1 = func() *Invader1 { value := any(Invader1GDGameLayer.GdObject); if value == nil { var zero *Invader1; return zero }; return value.(*Invader1) }(); _ = Invader1
            var Invader2GDGameLayer *GDGameLayer = gameLayerArray[5]; _ = Invader2GDGameLayer
            var Invader2 *Invader2 = func() *Invader2 { value := any(Invader2GDGameLayer.GdObject); if value == nil { var zero *Invader2; return zero }; return value.(*Invader2) }(); _ = Invader2
            var Invader3GDGameLayerList IBasicArrayList = this.Globals.Invader3GDGameLayerList; _ = Invader3GDGameLayerList
            var Invader3 *Invader3 = func() *Invader3 { value := any(this.GdObjectsFactory.Invader3GDObjectFactory.Get((int((this.ImageResources.Invader3Height(0)))), (int((this.ImageResources.Invader3Height(0)))), this.Globals.INVADER3_OBJECT_NAME)); if value == nil { var zero *Invader3; return zero }; return value.(*Invader3) }(); _ = Invader3
            Invader3.Set(this.StringUtil.EMPTY_STRING, this.GdUtil.Variable(this.Globals.Invader3Count) * 64, 152, 6)
            this.ProcessCreateWithGDObject(Invader3)
            return true
    }
    

    // throws Exception
    func (this *GD18085GDNode) ProcessCreateWithGDObject(gdObject *GDObject) bool {
            this.GDNode.ProcessCreateStats(gdObject)
            var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
            var Invader3GDGameLayer *GDGameLayer; _ = Invader3GDGameLayer
            if this.Globals.Invader3CacheGDGameLayerList.Size() &lt; 1 {
                if int(this.GameGlobals.CreationIndex[6]) == Integer_MAX_VALUE {
                    this.GameGlobals.CreationIndex[6] = 0
                }
                Invader3GDGameLayer = this.Resources.Invader3GDGameLayerFactory.Create(0, fmt.Sprint(stringBuilder.Append(this.Globals.INVADER3_OBJECT_NAME).Append(CommonSeps_GetInstance().UNDERSCORE).Appendint(int(this.GameGlobals.CreationIndex[6]))), gdObject, this.Scale, this.Scale, GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
                this.GameGlobals.CreationIndex[6] = this.GameGlobals.CreationIndex[6] + 1
            } else {
                Invader3GDGameLayer = func() *GDGameLayer { value := any(this.Globals.Invader3CacheGDGameLayerList.RemoveAt(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                Invader3GDGameLayer.SetGDObject(gdObject)
            }
            var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
            var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
            this.GameGlobals.TempGameLayerArray[6] = Invader3GDGameLayer
            Invader3GDGameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
            this.Globals.Invader3GDGameLayerList.Add(Invader3GDGameLayer)
            this.CreatedGameLayer = Invader3GDGameLayer
            return false
    }
    

    // throws Exception
    func (this *GD18085GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18085GDNode) ProcessCreateGD(gameLayerArray []*GDGameLayer) bool {
            var Invader1GDGameLayer *GDGameLayer = gameLayerArray[4]; _ = Invader1GDGameLayer
            var Invader1 *Invader1 = func() *Invader1 { value := any(Invader1GDGameLayer.GdObject); if value == nil { var zero *Invader1; return zero }; return value.(*Invader1) }(); _ = Invader1
            var Invader2GDGameLayer *GDGameLayer = gameLayerArray[5]; _ = Invader2GDGameLayer
            var Invader2 *Invader2 = func() *Invader2 { value := any(Invader2GDGameLayer.GdObject); if value == nil { var zero *Invader2; return zero }; return value.(*Invader2) }(); _ = Invader2
            var Invader3GDGameLayerList IBasicArrayList = this.Globals.Invader3GDGameLayerList; _ = Invader3GDGameLayerList
            var Invader3 *Invader3 = func() *Invader3 { value := any(this.GdObjectsFactory.Invader3GDObjectFactory.Get((int((this.ImageResources.Invader3Height(0)))), (int((this.ImageResources.Invader3Height(0)))), this.Globals.INVADER3_OBJECT_NAME)); if value == nil { var zero *Invader3; return zero }; return value.(*Invader3) }(); _ = Invader3
            Invader3.Set(this.StringUtil.EMPTY_STRING, this.GdUtil.Variable(this.Globals.Invader3Count) * 64, 152, 6)
            this.ProcessCreateWithGDObject(Invader3)
            return false
    }
    

    // throws Exception
    func (this *GD18085GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18085, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var Invader1GDGameLayer *GDGameLayer = gameLayerArray[4]; _ = Invader1GDGameLayer
                var Invader1 *Invader1 = func() *Invader1 { value := any(Invader1GDGameLayer.GdObject); if value == nil { var zero *Invader1; return zero }; return value.(*Invader1) }(); _ = Invader1
                var Invader2GDGameLayer *GDGameLayer = gameLayerArray[5]; _ = Invader2GDGameLayer
                var Invader2 *Invader2 = func() *Invader2 { value := any(Invader2GDGameLayer.GdObject); if value == nil { var zero *Invader2; return zero }; return value.(*Invader2) }(); _ = Invader2
                var Invader3GDGameLayerList IBasicArrayList = this.Globals.Invader3GDGameLayerList; _ = Invader3GDGameLayerList
                var Invader3 *Invader3 = func() *Invader3 { value := any(this.GdObjectsFactory.Invader3GDObjectFactory.Get((int((this.ImageResources.Invader3Height(0)))), (int((this.ImageResources.Invader3Height(0)))), this.Globals.INVADER3_OBJECT_NAME)); if value == nil { var zero *Invader3; return zero }; return value.(*Invader3) }(); _ = Invader3
                Invader3.Set(this.StringUtil.EMPTY_STRING, this.GdUtil.Variable(this.Globals.Invader3Count) * 64, 152, 6)
                this.ProcessCreateWithGDObject(Invader3)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18085GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18085GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }
    

    // throws Exception
    func (this *GD18085GDNode) ProcessEnd() {
            this.GDNode.ProcessEndStats()
            if this.CreatedGameLayer != CollidableDestroyableDamageableLayer_GetNullInstance() {
                var Invader3GDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(this.CreatedGameLayer); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = Invader3GDGameLayer
                Invader3GDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
                var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
                allBinaryGameLayerManager.Insert(Invader3GDGameLayer)
            } else {
            }
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=13 
type GD18107GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
</xsl:text>
</xsl:template>

<xsl:template name="fragment53">
<xsl:text>    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18107 string
}


func (this *GD18107GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18107 = "B: Action nodeId=N83643 - 18107 type=ModVarScene parameters=invader3Count,+,1,"
}
    

    func NewGD18107GDNode(outer *GD0Action1GDNodes) *GD18107GDNode {
        this := &amp;GD18107GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18107)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18107GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18107, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.Invader3Count += 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD18107GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18107GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18107, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.Invader3Count += 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18107GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18107GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=14 conditionEventPosition=2 
type GD18168GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18168 string
    __A string
}


func (this *GD18168GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18168 = "B: Action nodeId=N83704 - 18168 type=ModVarGlobalTxt parameters=player_turnleft_key,=,a,"
        this.__A = "a"
}
    

    func NewGD18168GDNode(outer *GD0Action1GDNodes) *GD18168GDNode {
        this := &amp;GD18168GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18168)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18168GDNode) Process() bool {
            this.GDNode.ProcessStats()
            this.GameGlobals.Player_turnleft_key = this.__A
            return true
    }
    

    // throws Exception
    func (this *GD18168GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18168GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18168, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.GameGlobals.Player_turnleft_key = "a"
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18168GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18168GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=6 conditionEventPosition= 
type GD18338GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18338 string
}


func (this *GD18338GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment54">
<xsl:text>        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18338 = "B: Action nodeId=N83874 - 18338 type=Hide parameters=Left,"
}
    

    func NewGD18338GDNode(outer *GD0Action1GDNodes) *GD18338GDNode {
        this := &amp;GD18338GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18338)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18338GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gdGameLayerList IBasicArrayList = this.Globals.LeftGDGameLayerList; _ = gdGameLayerList
            var size2 int = gdGameLayerList.Size(); _ = size2
            var gdGameLayer *GDGameLayer; _ = gdGameLayer
            for index2 := int(0); index2 &lt; size2; index2++ {
                gdGameLayer = func() *GDGameLayer { value := any(gdGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                gdGameLayer.SetVisible(false)
            }
            return true
    }
    

    // throws Exception
    func (this *GD18338GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessIndexStats(index3)
            var gdGameLayerList IBasicArrayList = this.Globals.LeftGDGameLayerList; _ = gdGameLayerList
            var gdGameLayer *GDGameLayer = func() *GDGameLayer { value := any(gdGameLayerList.Get(index3)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = gdGameLayer
            gdGameLayer.SetVisible(false)
            return true
    }
    

    // throws Exception
    func (this *GD18338GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18338GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18338, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var LeftGDGameLayerList IBasicArrayList = this.Globals.LeftGDGameLayerList; _ = LeftGDGameLayerList
                if LeftGDGameLayerList.Size() == 0 {
                    tryControl1, tryResult1 = 1, false; return
                }
                var LeftGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(LeftGDGameLayerList.Get(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = LeftGDGameLayer
                var Left *Left = func() *Left { value := any(LeftGDGameLayer.GdObject); if value == nil { var zero *Left; return zero }; return value.(*Left) }(); _ = Left
                LeftGDGameLayer.SetVisible(false)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18338GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18338GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=7 
type GD18438GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18438 string
}


func (this *GD18438GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18438 = "B: Action nodeId=N83974 - 18438 type=ModVarScene parameters=randomValue,=,this.gdUtil.Random(30),"
}
    

    func NewGD18438GDNode(outer *GD0Action1GDNodes) *GD18438GDNode {
        this := &amp;GD18438GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18438)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18438GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18438, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.RandomValue = this.GdUtil.Random(30)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD18438GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18438GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18438, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var Invader1GDGameLayer *GDGameLayer = gameLayerArray[4]; _ = Invader1GDGameLayer
                var Invader1 *Invader1 = func() *Invader1 { value := any(Invader1GDGameLayer.GdObject); if value == nil { var zero *Invader1; return zero }; return value.(*Invader1) }(); _ = Invader1
                this.Globals.RandomValue = this.GdUtil.Random(30)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18438GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18438GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=1 
type GD18506GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
</xsl:text>
</xsl:template>

<xsl:template name="fragment55">
<xsl:text>    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18506 string
    CreatedGameLayer ICollidableDestroyableDamageableLayer
}


func (this *GD18506GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18506 = "B: Action nodeId=N84042 - 18506 type=Create parameters=,Bomb,Invader1.X() + (Invader1.Width(null) / 2),Invader1.Y(),,"
        this.CreatedGameLayer = CollidableDestroyableDamageableLayer_GetNullInstance()
}
    

    func NewGD18506GDNode(outer *GD0Action1GDNodes) *GD18506GDNode {
        this := &amp;GD18506GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18506)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18506GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
            var Invader1GDGameLayer *GDGameLayer = gameLayerArray[4]; _ = Invader1GDGameLayer
            var Invader1 *Invader1 = func() *Invader1 { value := any(Invader1GDGameLayer.GdObject); if value == nil { var zero *Invader1; return zero }; return value.(*Invader1) }(); _ = Invader1
            var BombGDGameLayerList IBasicArrayList = this.Globals.BombGDGameLayerList; _ = BombGDGameLayerList
            var Bomb *Bomb = func() *Bomb { value := any(this.GdObjectsFactory.BombGDObjectFactory.Get((int((this.ImageResources.BombHeight(0)))), (int((this.ImageResources.BombHeight(0)))), this.Globals.BOMB_OBJECT_NAME)); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb
            Bomb.Set(this.StringUtil.EMPTY_STRING, Invader1.X() + (Invader1.Width(nil) / 2), Invader1.Y(), 6)
            this.ProcessCreateWithGDObject(Bomb)
            this.ProcessEnd()
            return true
    }
    

    // throws Exception
    func (this *GD18506GDNode) ProcessCreate() bool {
            this.GDNode.ProcessStats()
            var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
            var Invader1GDGameLayer *GDGameLayer = gameLayerArray[4]; _ = Invader1GDGameLayer
            var Invader1 *Invader1 = func() *Invader1 { value := any(Invader1GDGameLayer.GdObject); if value == nil { var zero *Invader1; return zero }; return value.(*Invader1) }(); _ = Invader1
            var BombGDGameLayerList IBasicArrayList = this.Globals.BombGDGameLayerList; _ = BombGDGameLayerList
            var Bomb *Bomb = func() *Bomb { value := any(this.GdObjectsFactory.BombGDObjectFactory.Get((int((this.ImageResources.BombHeight(0)))), (int((this.ImageResources.BombHeight(0)))), this.Globals.BOMB_OBJECT_NAME)); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb
            Bomb.Set(this.StringUtil.EMPTY_STRING, Invader1.X() + (Invader1.Width(nil) / 2), Invader1.Y(), 6)
            this.ProcessCreateWithGDObject(Bomb)
            return true
    }
    

    // throws Exception
    func (this *GD18506GDNode) ProcessCreateWithGDObject(gdObject *GDObject) bool {
            this.GDNode.ProcessCreateStats(gdObject)
            var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
            var BombGDGameLayer *GDGameLayer; _ = BombGDGameLayer
            if this.Globals.BombCacheGDGameLayerList.Size() &lt; 1 {
                if int(this.GameGlobals.CreationIndex[16]) == Integer_MAX_VALUE {
                    this.GameGlobals.CreationIndex[16] = 0
                }
                BombGDGameLayer = this.Resources.BombGDGameLayerFactory.Create(0, fmt.Sprint(stringBuilder.Append(this.Globals.BOMB_OBJECT_NAME).Append(CommonSeps_GetInstance().UNDERSCORE).Appendint(int(this.GameGlobals.CreationIndex[16]))), gdObject, this.Scale, this.Scale, GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
                this.GameGlobals.CreationIndex[16] = this.GameGlobals.CreationIndex[16] + 1
            } else {
                BombGDGameLayer = func() *GDGameLayer { value := any(this.Globals.BombCacheGDGameLayerList.RemoveAt(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                BombGDGameLayer.SetGDObject(gdObject)
            }
            var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
            var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
            this.GameGlobals.TempGameLayerArray[16] = BombGDGameLayer
            BombGDGameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
            this.Globals.BombGDGameLayerList.Add(BombGDGameLayer)
            this.CreatedGameLayer = BombGDGameLayer
            return false
    }
    

    // throws Exception
    func (this *GD18506GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18506GDNode) ProcessCreateGD(gameLayerArray []*GDGameLayer) bool {
            var Invader1GDGameLayer *GDGameLayer = gameLayerArray[4]; _ = Invader1GDGameLayer
            var Invader1 *Invader1 = func() *Invader1 { value := any(Invader1GDGameLayer.GdObject); if value == nil { var zero *Invader1; return zero }; return value.(*Invader1) }(); _ = Invader1
            var BombGDGameLayerList IBasicArrayList = this.Globals.BombGDGameLayerList; _ = BombGDGameLayerList
            var Bomb *Bomb = func() *Bomb { value := any(this.GdObjectsFactory.BombGDObjectFactory.Get((int((this.ImageResources.BombHeight(0)))), (int((this.ImageResources.BombHeight(0)))), this.Globals.BOMB_OBJECT_NAME)); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb
            Bomb.Set(this.StringUtil.EMPTY_STRING, Invader1.X() + (Invader1.Width(nil) / 2), Invader1.Y(), 6)
            this.ProcessCreateWithGDObject(Bomb)
            return false
    }
    

    // throws Exception
    func (this *GD18506GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18506, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var Invader1GDGameLayer *GDGameLayer = gameLayerArray[4]; _ = Invader1GDGameLayer
                var Invader1 *Invader1 = func() *Invader1 { value := any(Invader1GDGameLayer.GdObject); if value == nil { var zero *Invader1; return zero }; return value.(*Invader1) }(); _ = Invader1
                var BombGDGameLayerList IBasicArrayList = this.Globals.BombGDGameLayerList; _ = BombGDGameLayerList
                var Bomb *Bomb = func() *Bomb { value := any(this.GdObjectsFactory.BombGDObjectFactory.Get((int((this.ImageResources.BombHeight(0)))), (int((this.ImageResources.BombHeight(0)))), this.Globals.BOMB_OBJECT_NAME)); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb
                Bomb.Set(this.StringUtil.EMPTY_STRING, Invader1.X() + (Invader1.Width(nil) / 2), Invader1.Y(), 6)
                this.ProcessCreateWithGDObject(Bomb)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18506GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18506GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }
    

    // throws Exception
    func (this *GD18506GDNode) ProcessEnd() {
            this.GDNode.ProcessEndStats()
            if this.CreatedGameLayer != CollidableDestroyableDamageableLayer_GetNullInstance() {
                var BombGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(this.CreatedGameLayer); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = BombGDGameLayer
                BombGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
                var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
                allBinaryGameLayerManager.Insert(BombGDGameLayer)
            } else {
            }
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=1 
type GD18528GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
</xsl:text>
</xsl:template>

<xsl:template name="fragment56">
<xsl:text>    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18528 string
}


func (this *GD18528GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18528 = "B: Action nodeId=N84064 - 18528 type=ModVarScene parameters=bombCount,+,1,"
}
    

    func NewGD18528GDNode(outer *GD0Action1GDNodes) *GD18528GDNode {
        this := &amp;GD18528GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18528)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18528GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18528, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.BombCount += 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD18528GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18528GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18528, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var Invader1GDGameLayer *GDGameLayer = gameLayerArray[4]; _ = Invader1GDGameLayer
                var Invader1 *Invader1 = func() *Invader1 { value := any(Invader1GDGameLayer.GdObject); if value == nil { var zero *Invader1; return zero }; return value.(*Invader1) }(); _ = Invader1
                this.Globals.BombCount += 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18528GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18528GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=2 conditionEventPosition=7 
type GD</xsl:text><xsl:value-of select="$node18556"/><xsl:text>GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node18556"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node18556"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node18556"/><xsl:text> = "B: Action nodeId=N84092 - </xsl:text><xsl:value-of select="$node18556"/><xsl:text> type=MettreX parameters=Invader2,+,20 * this.gdUtil.Variable(this.globals.enemyDirection),"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node18556"/><xsl:text>GDNode(outer *GD0Action1GDNodes) *GD</xsl:text><xsl:value-of select="$node18556"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node18556"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node18556"/><xsl:text>)
            this.initFields()
        return this
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node18556"/><xsl:text>GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var Invader2GDGameLayerList IBasicArrayList = this.Globals.Invader2GDGameLayerList; _ = Invader2GDGameLayerList
                var size2 int = Invader2GDGameLayerList.Size(); _ = size2
                var Invader2GDGameLayer *GDGameLayer; _ = Invader2GDGameLayer
                var Invader2 *Invader2; _ = Invader2
                for index2 := int(0); index2 &lt; size2; index2++ {
                    Invader2GDGameLayer = func() *GDGameLayer { value := any(Invader2GDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Invader2 = func() *Invader2 { value := any(Invader2GDGameLayer.GdObject); if value == nil { var zero *Invader2; return zero }; return value.(*Invader2) }()
                    Invader2.SetX(Invader2.XP + 20 * this.GdUtil.Variable(this.Globals.EnemyDirection))
                    Invader2GDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node18556"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node18556"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment57">
<xsl:text>                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var Invader2GDGameLayer *GDGameLayer = gameLayerArray[5]; _ = Invader2GDGameLayer
                var Invader2 *Invader2 = func() *Invader2 { value := any(Invader2GDGameLayer.GdObject); if value == nil { var zero *Invader2; return zero }; return value.(*Invader2) }(); _ = Invader2
                Invader2.SetX(Invader2.XP + 20 * this.GdUtil.Variable(this.Globals.EnemyDirection))
                Invader2GDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node18556"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node18556"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetX(x)
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=3 conditionEventPosition=7 
type GD18716GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18716 string
}


func (this *GD18716GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18716 = "B: Action nodeId=N84252 - 18716 type=MettreX parameters=Invader3,+,20 * this.gdUtil.Variable(this.globals.enemyDirection),"
}
    

    func NewGD18716GDNode(outer *GD0Action1GDNodes) *GD18716GDNode {
        this := &amp;GD18716GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18716)
            this.initFields()
        return this
    }
    

    func (this *GD18716GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18716, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var Invader3GDGameLayerList IBasicArrayList = this.Globals.Invader3GDGameLayerList; _ = Invader3GDGameLayerList
                var size2 int = Invader3GDGameLayerList.Size(); _ = size2
                var Invader3GDGameLayer *GDGameLayer; _ = Invader3GDGameLayer
                var Invader3 *Invader3; _ = Invader3
                for index2 := int(0); index2 &lt; size2; index2++ {
                    Invader3GDGameLayer = func() *GDGameLayer { value := any(Invader3GDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Invader3 = func() *Invader3 { value := any(Invader3GDGameLayer.GdObject); if value == nil { var zero *Invader3; return zero }; return value.(*Invader3) }()
                    Invader3.SetX(Invader3.XP + 20 * this.GdUtil.Variable(this.Globals.EnemyDirection))
                    Invader3GDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD18716GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18716GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18716, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var Invader3GDGameLayer *GDGameLayer = gameLayerArray[6]; _ = Invader3GDGameLayer
                var Invader3 *Invader3 = func() *Invader3 { value := any(Invader3GDGameLayer.GdObject); if value == nil { var zero *Invader3; return zero }; return value.(*Invader3) }(); _ = Invader3
                Invader3.SetX(Invader3.XP + 20 * this.GdUtil.Variable(this.Globals.EnemyDirection))
                Invader3GDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18716GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18716GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetX(x)
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=4 conditionEventPosition=7 
type GD18895GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18895 string
}


func (this *GD18895GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18895 = "B: Action nodeId=N84431 - 18895 type=ResetTimer parameters=,InvaderTimer,"
}
    

    func NewGD18895GDNode(outer *GD0Action1GDNodes) *GD18895GDNode {
        this := &amp;GD18895GDNode{}
        this.Outer = outer
</xsl:text>
</xsl:template>

<xsl:template name="fragment58">
<xsl:text>            this.GDNode = *NewGDNode(18895)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18895GDNode) Process() bool {
            this.GDNode.ProcessStats()
            this.Globals.InvaderTimerTimeDelayHelper.SetStartTime(this.GdUtil.GlobalsGameTickTimeDelayHelper.LastStartTime)
            return true
    }
    

    // throws Exception
    func (this *GD18895GDNode) ProcessIndex(index int) bool {
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18895GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18895GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18895, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                tryControl1, tryResult1 = 1, this.Process(); return
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18895GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18895GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=4 conditionEventPosition=7 
type GD18909GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_18909 string
}


func (this *GD18909GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_18909 = "B: Action nodeId=N84445 - 18909 type=PlaySoundOnChannel parameters=,lowrandom.ogg,0,30,100,,"
}
    

    func NewGD18909GDNode(outer *GD0Action1GDNodes) *GD18909GDNode {
        this := &amp;GD18909GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(18909)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18909GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(this.ACTION_AS_STRING_18909, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var sound ISound = GDLowrandomSound_GetInstance(); _ = sound
                var player *PlayerComposite = func() *PlayerComposite { value := any(sound.GetPlayerP()); if value == nil { var zero *PlayerComposite; return zero }; return value.(*PlayerComposite) }(); _ = player
                var leftVolume int = 100; _ = leftVolume
                var rightVolume int = 100; _ = rightVolume
                var volume int = 100; _ = volume
                leftVolume = volume
                rightVolume = volume
                player.SetVolume(leftVolume, rightVolume)
                if !this.GameGlobals.ChannelSoundArray[0].Contains(sound) {
                    this.GameGlobals.ChannelSoundArray[0].Add(sound)
                }
                player.Start()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD18909GDNode) ProcessIndex(index int) bool {
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18909GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18909GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_18909, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                tryControl1, tryResult1 = 1, this.Process(); return
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD18909GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD18909GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=2 conditionEventPosition=6 
type GD19095GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_19095 string
}


func (this *GD19095GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_19095 = "B: Action nodeId=N84631 - 19095 type=ModVarScene parameters=enemyDirection,=,-1,"
}
    

    func NewGD19095GDNode(outer *GD0Action1GDNodes) *GD19095GDNode {
        this := &amp;GD19095GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(19095)
</xsl:text>
</xsl:template>

<xsl:template name="fragment59">
<xsl:text>            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19095GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19095, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.EnemyDirection = -1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD19095GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD19095GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19095, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var EnemyGDGameLayer *GDGameLayer = gameLayerArray[0]; _ = EnemyGDGameLayer
                var Enemy *Enemy = func() *Enemy { value := any(EnemyGDGameLayer.GdObject); if value == nil { var zero *Enemy; return zero }; return value.(*Enemy) }(); _ = Enemy
                this.Globals.EnemyDirection = -1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD19095GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD19095GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=9 conditionEventPosition= 
type GD19259GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_19259 string
}


func (this *GD19259GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_19259 = "B: Action nodeId=N84795 - 19259 type=ModVarScene parameters=delayNominator,=,125 * this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),"
}
    

    func NewGD19259GDNode(outer *GD0Action1GDNodes) *GD19259GDNode {
        this := &amp;GD19259GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(19259)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19259GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19259, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.DelayNominator = 125 * this.GdUtil.GlobalVariable(this.GameGlobals.DifficultyNominator) / this.GdUtil.GlobalVariable(this.GameGlobals.DefaultDenominator)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD19259GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD19259GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19259, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.DelayNominator = 125 * this.GdUtil.GlobalVariable(this.GameGlobals.DifficultyNominator) / this.GdUtil.GlobalVariable(this.GameGlobals.DefaultDenominator)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD19259GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD19259GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=9 conditionEventPosition= 
type GD19277GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_19277 string
}


func (this *GD19277GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_19277 = "B: Action nodeId=N84813 - 19277 type=ModVarScene parameters=BOMB_MAX,=,9,"
}
    

    func NewGD19277GDNode(outer *GD0Action1GDNodes) *GD19277GDNode {
</xsl:text>
</xsl:template>

<xsl:template name="fragment60">
<xsl:text>        this := &amp;GD19277GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(19277)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19277GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19277, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.BOMB_MAX = 9
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD19277GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD19277GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19277, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.BOMB_MAX = 9
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD19277GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD19277GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=10 conditionEventPosition= 
type GD19319GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_19319 string
}


func (this *GD19319GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_19319 = "B: Action nodeId=N84855 - 19319 type=ModVarScene parameters=delayNominator,=,200 * this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),"
}
    

    func NewGD19319GDNode(outer *GD0Action1GDNodes) *GD19319GDNode {
        this := &amp;GD19319GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(19319)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19319GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19319, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.DelayNominator = 200 * this.GdUtil.GlobalVariable(this.GameGlobals.DifficultyNominator) / this.GdUtil.GlobalVariable(this.GameGlobals.DefaultDenominator)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD19319GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD19319GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19319, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.DelayNominator = 200 * this.GdUtil.GlobalVariable(this.GameGlobals.DifficultyNominator) / this.GdUtil.GlobalVariable(this.GameGlobals.DefaultDenominator)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD19319GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD19319GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=10 conditionEventPosition= 
type GD19337GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_19337 string
}


func (this *GD19337GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_19337 = "B: Action nodeId=N84873 - 19337 type=ModVarScene parameters=BOMB_MAX,=,8,"
}
    

    func NewGD19337GDNode(outer *GD0Action1GDNodes) *GD19337GDNode {
        this := &amp;GD19337GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(19337)
            this.initFields()
</xsl:text>
</xsl:template>

<xsl:template name="fragment61">
<xsl:text>        return this
    }
    

    // throws Exception
    func (this *GD19337GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19337, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.BOMB_MAX = 8
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD19337GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD19337GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19337, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.BOMB_MAX = 8
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD19337GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD19337GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=11 conditionEventPosition= 
type GD19379GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_19379 string
}


func (this *GD19379GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_19379 = "B: Action nodeId=N84915 - 19379 type=ModVarScene parameters=delayNominator,=,300 * this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),"
}
    

    func NewGD19379GDNode(outer *GD0Action1GDNodes) *GD19379GDNode {
        this := &amp;GD19379GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(19379)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19379GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19379, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.DelayNominator = 300 * this.GdUtil.GlobalVariable(this.GameGlobals.DifficultyNominator) / this.GdUtil.GlobalVariable(this.GameGlobals.DefaultDenominator)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD19379GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD19379GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19379, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.DelayNominator = 300 * this.GdUtil.GlobalVariable(this.GameGlobals.DifficultyNominator) / this.GdUtil.GlobalVariable(this.GameGlobals.DefaultDenominator)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD19379GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD19379GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=11 conditionEventPosition= 
type GD19397GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_19397 string
}


func (this *GD19397GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_19397 = "B: Action nodeId=N84933 - 19397 type=ModVarScene parameters=BOMB_MAX,=,7,"
}
    

    func NewGD19397GDNode(outer *GD0Action1GDNodes) *GD19397GDNode {
        this := &amp;GD19397GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(19397)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19397GDNode) Process() bool {
            this.GDNode.ProcessStats()
</xsl:text>
</xsl:template>

<xsl:template name="fragment62">
<xsl:text>            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19397, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.BOMB_MAX = 7
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD19397GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD19397GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19397, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.BOMB_MAX = 7
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD19397GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD19397GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=12 conditionEventPosition= 
type GD19439GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_19439 string
}


func (this *GD19439GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_19439 = "B: Action nodeId=N84975 - 19439 type=ModVarScene parameters=delayNominator,=,400 * this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),"
}
    

    func NewGD19439GDNode(outer *GD0Action1GDNodes) *GD19439GDNode {
        this := &amp;GD19439GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(19439)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19439GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19439, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.DelayNominator = 400 * this.GdUtil.GlobalVariable(this.GameGlobals.DifficultyNominator) / this.GdUtil.GlobalVariable(this.GameGlobals.DefaultDenominator)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD19439GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD19439GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19439, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.DelayNominator = 400 * this.GdUtil.GlobalVariable(this.GameGlobals.DifficultyNominator) / this.GdUtil.GlobalVariable(this.GameGlobals.DefaultDenominator)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD19439GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD19439GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=12 conditionEventPosition= 
type GD19457GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_19457 string
}


func (this *GD19457GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_19457 = "B: Action nodeId=N84993 - 19457 type=ModVarScene parameters=BOMB_MAX,=,6,"
}
    

    func NewGD19457GDNode(outer *GD0Action1GDNodes) *GD19457GDNode {
        this := &amp;GD19457GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(19457)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19457GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
</xsl:text>
</xsl:template>

<xsl:template name="fragment63">
<xsl:text>                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19457, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.BOMB_MAX = 6
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD19457GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD19457GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19457, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.BOMB_MAX = 6
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD19457GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD19457GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=13 conditionEventPosition= 
type GD19499GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_19499 string
}


func (this *GD19499GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_19499 = "B: Action nodeId=N85035 - 19499 type=ModVarScene parameters=delayNominator,=,500 * this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),"
}
    

    func NewGD19499GDNode(outer *GD0Action1GDNodes) *GD19499GDNode {
        this := &amp;GD19499GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(19499)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19499GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19499, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.DelayNominator = 500 * this.GdUtil.GlobalVariable(this.GameGlobals.DifficultyNominator) / this.GdUtil.GlobalVariable(this.GameGlobals.DefaultDenominator)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD19499GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD19499GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19499, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.DelayNominator = 500 * this.GdUtil.GlobalVariable(this.GameGlobals.DifficultyNominator) / this.GdUtil.GlobalVariable(this.GameGlobals.DefaultDenominator)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD19499GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD19499GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=13 conditionEventPosition= 
type GD19517GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_19517 string
}


func (this *GD19517GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_19517 = "B: Action nodeId=N85053 - 19517 type=ModVarScene parameters=BOMB_MAX,=,6,"
}
    

    func NewGD19517GDNode(outer *GD0Action1GDNodes) *GD19517GDNode {
        this := &amp;GD19517GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(19517)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19517GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19517, this, this.CommonStrings.PROCESS, e)
</xsl:text>
</xsl:template>

<xsl:template name="fragment64">
<xsl:text>                    }
                }()
                this.Globals.BOMB_MAX = 6
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD19517GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD19517GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19517, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.BOMB_MAX = 6
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD19517GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD19517GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=15 conditionEventPosition= 
type GD19578GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_19578 string
}


func (this *GD19578GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_19578 = "B: Action nodeId=N85114 - 19578 type=ShowLayer parameters=,Overlay,"
}
    

    func NewGD19578GDNode(outer *GD0Action1GDNodes) *GD19578GDNode {
        this := &amp;GD19578GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(19578)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19578GDNode) Process() bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD19578GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD19578GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19578, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                tryControl1, tryResult1 = 1, this.Process(); return
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD19578GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD19578GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=15 conditionEventPosition= 
type GD19606GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_19606 string
}


func (this *GD19606GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_19606 = "B: Action nodeId=N85142 - 19606 type=Show parameters=Right,,"
}
    

    func NewGD19606GDNode(outer *GD0Action1GDNodes) *GD19606GDNode {
        this := &amp;GD19606GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(19606)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19606GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gdGameLayerList IBasicArrayList = this.Globals.RightGDGameLayerList; _ = gdGameLayerList
            var size2 int = gdGameLayerList.Size(); _ = size2
            var gdGameLayer *GDGameLayer; _ = gdGameLayer
            for index2 := int(0); index2 &lt; size2; index2++ {
                gdGameLayer = func() *GDGameLayer { value := any(gdGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                gdGameLayer.SetVisible(true)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19606GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessIndexStats(index3)
            var gdGameLayerList IBasicArrayList = this.Globals.RightGDGameLayerList; _ = gdGameLayerList
            var gdGameLayer *GDGameLayer = func() *GDGameLayer { value := any(gdGameLayerList.Get(index3)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = gdGameLayer
            gdGameLayer.SetVisible(true)
            return true
    }
    

    // throws Exception
    func (this *GD19606GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD19606GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment65">
<xsl:text>                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19606, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var RightGDGameLayerList IBasicArrayList = this.Globals.RightGDGameLayerList; _ = RightGDGameLayerList
                if RightGDGameLayerList.Size() == 0 {
                    tryControl1, tryResult1 = 1, false; return
                }
                var RightGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(RightGDGameLayerList.Get(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = RightGDGameLayer
                var Right *Right = func() *Right { value := any(RightGDGameLayer.GdObject); if value == nil { var zero *Right; return zero }; return value.(*Right) }(); _ = Right
                RightGDGameLayer.SetVisible(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD19606GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD19606GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=1 
type GD19699GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_19699 string
}


func (this *GD19699GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_19699 = "B: Action nodeId=N85235 - 19699 type=MettreX parameters=Ship,-,180 * this.gdUtil.TimeDelta(),"
}
    

    func NewGD19699GDNode(outer *GD0Action1GDNodes) *GD19699GDNode {
        this := &amp;GD19699GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(19699)
            this.initFields()
        return this
    }
    

    func (this *GD19699GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19699, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var ShipGDGameLayerList IBasicArrayList = this.Globals.ShipGDGameLayerList; _ = ShipGDGameLayerList
                var size2 int = ShipGDGameLayerList.Size(); _ = size2
                var ShipGDGameLayer *GDGameLayer; _ = ShipGDGameLayer
                var Ship *Ship; _ = Ship
                for index2 := int(0); index2 &lt; size2; index2++ {
                    ShipGDGameLayer = func() *GDGameLayer { value := any(ShipGDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Ship = func() *Ship { value := any(ShipGDGameLayer.GdObject); if value == nil { var zero *Ship; return zero }; return value.(*Ship) }()
                    Ship.SetX(Ship.XP - 180 * this.GdUtil.TimeDelta())
                    ShipGDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD19699GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD19699GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19699, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var ShipGDGameLayerList IBasicArrayList = this.Globals.ShipGDGameLayerList; _ = ShipGDGameLayerList
                if ShipGDGameLayerList.Size() == 0 {
                    tryControl1, tryResult1 = 1, false; return
                }
                var ShipGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(ShipGDGameLayerList.Get(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = ShipGDGameLayer
                var Ship *Ship = func() *Ship { value := any(ShipGDGameLayer.GdObject); if value == nil { var zero *Ship; return zero }; return value.(*Ship) }(); _ = Ship
                Ship.SetX(Ship.XP - 180 * this.GdUtil.TimeDelta())
                ShipGDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD19699GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD19699GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetX(x)
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=2 
type GD</xsl:text><xsl:value-of select="$node19766"/><xsl:text>GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node19766"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node19766"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment66">
<xsl:text>        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node19766"/><xsl:text> = "B: Action nodeId=N85302 - </xsl:text><xsl:value-of select="$node19766"/><xsl:text> type=MettreX parameters=Ship,+,180 * this.gdUtil.TimeDelta(),"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node19766"/><xsl:text>GDNode(outer *GD0Action1GDNodes) *GD</xsl:text><xsl:value-of select="$node19766"/><xsl:text>GDNode {
        this := &amp;GD</xsl:text><xsl:value-of select="$node19766"/><xsl:text>GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(</xsl:text><xsl:value-of select="$node19766"/><xsl:text>)
            this.initFields()
        return this
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node19766"/><xsl:text>GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var ShipGDGameLayerList IBasicArrayList = this.Globals.ShipGDGameLayerList; _ = ShipGDGameLayerList
                var size2 int = ShipGDGameLayerList.Size(); _ = size2
                var ShipGDGameLayer *GDGameLayer; _ = ShipGDGameLayer
                var Ship *Ship; _ = Ship
                for index2 := int(0); index2 &lt; size2; index2++ {
                    ShipGDGameLayer = func() *GDGameLayer { value := any(ShipGDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Ship = func() *Ship { value := any(ShipGDGameLayer.GdObject); if value == nil { var zero *Ship; return zero }; return value.(*Ship) }()
                    Ship.SetX(Ship.XP + 180 * this.GdUtil.TimeDelta())
                    ShipGDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node19766"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node19766"/><xsl:text>GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var ShipGDGameLayerList IBasicArrayList = this.Globals.ShipGDGameLayerList; _ = ShipGDGameLayerList
                if ShipGDGameLayerList.Size() == 0 {
                    tryControl1, tryResult1 = 1, false; return
                }
                var ShipGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(ShipGDGameLayerList.Get(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = ShipGDGameLayer
                var Ship *Ship = func() *Ship { value := any(ShipGDGameLayer.GdObject); if value == nil { var zero *Ship; return zero }; return value.(*Ship) }(); _ = Ship
                Ship.SetX(Ship.XP + 180 * this.GdUtil.TimeDelta())
                ShipGDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node19766"/><xsl:text>GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD</xsl:text><xsl:value-of select="$node19766"/><xsl:text>GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetX(x)
    }

//Action - GDNode - for Condition totalRecursions=2 eventPosition=1 conditionEventPosition=3 
type GD19855GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_19855 string
}


func (this *GD19855GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_19855 = "B: Action nodeId=N85391 - 19855 type=PlaySoundOnChannel parameters=,laserretro_004.ogg,1,30,100,,"
}
    

    func NewGD19855GDNode(outer *GD0Action1GDNodes) *GD19855GDNode {
        this := &amp;GD19855GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(19855)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19855GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(this.ACTION_AS_STRING_19855, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var sound ISound = GDLaserretro004Sound_GetInstance(); _ = sound
                var player *PlayerComposite = func() *PlayerComposite { value := any(sound.GetPlayerP()); if value == nil { var zero *PlayerComposite; return zero }; return value.(*PlayerComposite) }(); _ = player
                var leftVolume int = 100; _ = leftVolume
                var rightVolume int = 100; _ = rightVolume
                var volume int = 100; _ = volume
                leftVolume = volume
                rightVolume = volume
                player.SetVolume(leftVolume, rightVolume)
                if !this.GameGlobals.ChannelSoundArray[1].Contains(sound) {
                    this.GameGlobals.ChannelSoundArray[1].Add(sound)
                }
                player.Start()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD19855GDNode) ProcessIndex(index int) bool {
            return this.Process()
    }
    

    // throws Exception
    func (this *GD19855GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD19855GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19855, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                tryControl1, tryResult1 = 1, this.Process(); return
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD19855GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD19855GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment67">
<xsl:text>            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=17 
type GD19948GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_19948 string
}


func (this *GD19948GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_19948 = "B: Action nodeId=N85484 - 19948 type=MettreX parameters=Ship,-,180 * this.gdUtil.TimeDelta(),"
}
    

    func NewGD19948GDNode(outer *GD0Action1GDNodes) *GD19948GDNode {
        this := &amp;GD19948GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(19948)
            this.initFields()
        return this
    }
    

    func (this *GD19948GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19948, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var ShipGDGameLayerList IBasicArrayList = this.Globals.ShipGDGameLayerList; _ = ShipGDGameLayerList
                var size2 int = ShipGDGameLayerList.Size(); _ = size2
                var ShipGDGameLayer *GDGameLayer; _ = ShipGDGameLayer
                var Ship *Ship; _ = Ship
                for index2 := int(0); index2 &lt; size2; index2++ {
                    ShipGDGameLayer = func() *GDGameLayer { value := any(ShipGDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Ship = func() *Ship { value := any(ShipGDGameLayer.GdObject); if value == nil { var zero *Ship; return zero }; return value.(*Ship) }()
                    Ship.SetX(Ship.XP - 180 * this.GdUtil.TimeDelta())
                    ShipGDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD19948GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD19948GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_19948, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var ShipGDGameLayerList IBasicArrayList = this.Globals.ShipGDGameLayerList; _ = ShipGDGameLayerList
                if ShipGDGameLayerList.Size() == 0 {
                    tryControl1, tryResult1 = 1, false; return
                }
                var ShipGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(ShipGDGameLayerList.Get(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = ShipGDGameLayer
                var Ship *Ship = func() *Ship { value := any(ShipGDGameLayer.GdObject); if value == nil { var zero *Ship; return zero }; return value.(*Ship) }(); _ = Ship
                Ship.SetX(Ship.XP - 180 * this.GdUtil.TimeDelta())
                ShipGDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD19948GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD19948GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetX(x)
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=21 conditionEventPosition= 
type GD20168GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20168 string
}


func (this *GD20168GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20168 = "B: Action nodeId=N85704 - 20168 type=Delete parameters=Bullet,,"
}
    

    func NewGD20168GDNode(outer *GD0Action1GDNodes) *GD20168GDNode {
        this := &amp;GD20168GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20168)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20168GDNode) Process() bool {
            var gdGameLayerRemoveList IBasicArrayList = this.Globals.BulletRemoveList; _ = gdGameLayerRemoveList
            var size int = gdGameLayerRemoveList.Size(); _ = size
            var BulletGDGameLayer *GDGameLayer; _ = BulletGDGameLayer
            for index := int(0); index &lt; size; index++ {
                BulletGDGameLayer = func() *GDGameLayer { value := any(gdGameLayerRemoveList.Get(index)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                this.GameGlobals.TempGameLayerArray[9] = BulletGDGameLayer
                this.ProcessGD2(this.GameGlobals.TempGameLayerArray)
            }
            gdGameLayerRemoveList.Clear()
            return true
    }
    

    // throws Exception
    func (this *GD20168GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20168GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment68">
<xsl:text>            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20168, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BulletGDGameLayer *GDGameLayer = gameLayerArray[9]; _ = BulletGDGameLayer
                var Bullet *Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
                var EnemyGDGameLayer *GDGameLayer = gameLayerArray[25]; _ = EnemyGDGameLayer
                var Enemy *Enemy = func() *Enemy { value := any(EnemyGDGameLayer.GdObject); if value == nil { var zero *Enemy; return zero }; return value.(*Enemy) }(); _ = Enemy
                BulletGDGameLayer.SetDestroyed(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD20168GDNode) ProcessGD2(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20168, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BulletGDGameLayer *GDGameLayer = gameLayerArray[9]; _ = BulletGDGameLayer
                var Bullet *Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
                var EnemyGDGameLayer *GDGameLayer = gameLayerArray[25]; _ = EnemyGDGameLayer
                var Enemy *Enemy = func() *Enemy { value := any(EnemyGDGameLayer.GdObject); if value == nil { var zero *Enemy; return zero }; return value.(*Enemy) }(); _ = Enemy
                BulletGDGameLayer.SetDestroyed(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20168GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20168GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=21 conditionEventPosition= 
type GD20196GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20196 string
}


func (this *GD20196GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20196 = "B: Action nodeId=N85732 - 20196 type=ModVarScene parameters=enemyCount,-,1,"
}
    

    func NewGD20196GDNode(outer *GD0Action1GDNodes) *GD20196GDNode {
        this := &amp;GD20196GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20196)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20196GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20196, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.EnemyCount -= 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD20196GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20196GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20196, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BulletGDGameLayer *GDGameLayer = gameLayerArray[9]; _ = BulletGDGameLayer
                var Bullet *Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
                var EnemyGDGameLayer *GDGameLayer = gameLayerArray[25]; _ = EnemyGDGameLayer
                var Enemy *Enemy = func() *Enemy { value := any(EnemyGDGameLayer.GdObject); if value == nil { var zero *Enemy; return zero }; return value.(*Enemy) }(); _ = Enemy
                this.Globals.EnemyCount -= 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20196GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20196GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=22 conditionEventPosition= 
type GD20296GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20296 string
}


func (this *GD20296GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment69">
<xsl:text>        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20296 = "B: Action nodeId=N85832 - 20296 type=Delete parameters=Bomb,,"
}
    

    func NewGD20296GDNode(outer *GD0Action1GDNodes) *GD20296GDNode {
        this := &amp;GD20296GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20296)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20296GDNode) Process() bool {
            var gdGameLayerRemoveList IBasicArrayList = this.Globals.BombRemoveList; _ = gdGameLayerRemoveList
            var size int = gdGameLayerRemoveList.Size(); _ = size
            var BombGDGameLayer *GDGameLayer; _ = BombGDGameLayer
            for index := int(0); index &lt; size; index++ {
                BombGDGameLayer = func() *GDGameLayer { value := any(gdGameLayerRemoveList.Get(index)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                this.GameGlobals.TempGameLayerArray[16] = BombGDGameLayer
                this.ProcessGD2(this.GameGlobals.TempGameLayerArray)
            }
            gdGameLayerRemoveList.Clear()
            return true
    }
    

    // throws Exception
    func (this *GD20296GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20296GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20296, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BulletGDGameLayer *GDGameLayer = gameLayerArray[9]; _ = BulletGDGameLayer
                var Bullet *Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
                var BombGDGameLayer *GDGameLayer = gameLayerArray[41]; _ = BombGDGameLayer
                var Bomb *Bomb = func() *Bomb { value := any(BombGDGameLayer.GdObject); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb
                BombGDGameLayer.SetDestroyed(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD20296GDNode) ProcessGD2(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20296, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BulletGDGameLayer *GDGameLayer = gameLayerArray[9]; _ = BulletGDGameLayer
                var Bullet *Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
                var BombGDGameLayer *GDGameLayer = gameLayerArray[41]; _ = BombGDGameLayer
                var Bomb *Bomb = func() *Bomb { value := any(BombGDGameLayer.GdObject); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb
                BombGDGameLayer.SetDestroyed(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20296GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20296GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=22 conditionEventPosition= 
type GD20328GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20328 string
}


func (this *GD20328GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20328 = "B: Action nodeId=N85864 - 20328 type=PlaySoundOnChannel parameters=,retro_explosion_short_07.ogg,2,30,100,,"
}
    

    func NewGD20328GDNode(outer *GD0Action1GDNodes) *GD20328GDNode {
        this := &amp;GD20328GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20328)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20328GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(this.ACTION_AS_STRING_20328, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var sound ISound = GDRetroExplosionShort07Sound_GetInstance(); _ = sound
                var player *PlayerComposite = func() *PlayerComposite { value := any(sound.GetPlayerP()); if value == nil { var zero *PlayerComposite; return zero }; return value.(*PlayerComposite) }(); _ = player
                var leftVolume int = 100; _ = leftVolume
                var rightVolume int = 100; _ = rightVolume
                var volume int = 100; _ = volume
                leftVolume = volume
                rightVolume = volume
                player.SetVolume(leftVolume, rightVolume)
                if !this.GameGlobals.ChannelSoundArray[2].Contains(sound) {
                    this.GameGlobals.ChannelSoundArray[2].Add(sound)
                }
                player.Start()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD20328GDNode) ProcessIndex(index int) bool {
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20328GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20328GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20328, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                tryControl1, tryResult1 = 1, this.Process(); return
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20328GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20328GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=23 conditionEventPosition= 
type GD20378GDNode struct {
</xsl:text>
</xsl:template>

<xsl:template name="fragment70">
<xsl:text>    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20378 string
}


func (this *GD20378GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20378 = "B: Action nodeId=N85914 - 20378 type=Delete parameters=Bullet,,"
}
    

    func NewGD20378GDNode(outer *GD0Action1GDNodes) *GD20378GDNode {
        this := &amp;GD20378GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20378)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20378GDNode) Process() bool {
            var gdGameLayerRemoveList IBasicArrayList = this.Globals.BulletRemoveList; _ = gdGameLayerRemoveList
            var size int = gdGameLayerRemoveList.Size(); _ = size
            var BulletGDGameLayer *GDGameLayer; _ = BulletGDGameLayer
            for index := int(0); index &lt; size; index++ {
                BulletGDGameLayer = func() *GDGameLayer { value := any(gdGameLayerRemoveList.Get(index)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                this.GameGlobals.TempGameLayerArray[9] = BulletGDGameLayer
                this.ProcessGD2(this.GameGlobals.TempGameLayerArray)
            }
            gdGameLayerRemoveList.Clear()
            return true
    }
    

    // throws Exception
    func (this *GD20378GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20378GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20378, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BulletGDGameLayer *GDGameLayer = gameLayerArray[9]; _ = BulletGDGameLayer
                var Bullet *Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
                var BaseGDGameLayer *GDGameLayer = gameLayerArray[44]; _ = BaseGDGameLayer
                var Base *Base = func() *Base { value := any(BaseGDGameLayer.GdObject); if value == nil { var zero *Base; return zero }; return value.(*Base) }(); _ = Base
                BulletGDGameLayer.SetDestroyed(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD20378GDNode) ProcessGD2(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20378, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BulletGDGameLayer *GDGameLayer = gameLayerArray[9]; _ = BulletGDGameLayer
                var Bullet *Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
                var BaseGDGameLayer *GDGameLayer = gameLayerArray[44]; _ = BaseGDGameLayer
                var Base *Base = func() *Base { value := any(BaseGDGameLayer.GdObject); if value == nil { var zero *Base; return zero }; return value.(*Base) }(); _ = Base
                BulletGDGameLayer.SetDestroyed(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20378GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20378GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=23 conditionEventPosition= 
type GD20406GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20406 string
}


func (this *GD20406GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20406 = "B: Action nodeId=N85942 - 20406 type=PlaySoundOnChannel parameters=,retro_explosion_short_10.ogg,2,30,100,,"
}
    

    func NewGD20406GDNode(outer *GD0Action1GDNodes) *GD20406GDNode {
        this := &amp;GD20406GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20406)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20406GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(this.ACTION_AS_STRING_20406, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var sound ISound = GDRetroExplosionShort10Sound_GetInstance(); _ = sound
                var player *PlayerComposite = func() *PlayerComposite { value := any(sound.GetPlayerP()); if value == nil { var zero *PlayerComposite; return zero }; return value.(*PlayerComposite) }(); _ = player
                var leftVolume int = 100; _ = leftVolume
                var rightVolume int = 100; _ = rightVolume
</xsl:text>
</xsl:template>

<xsl:template name="fragment71">
<xsl:text>                var volume int = 100; _ = volume
                leftVolume = volume
                rightVolume = volume
                player.SetVolume(leftVolume, rightVolume)
                if !this.GameGlobals.ChannelSoundArray[2].Contains(sound) {
                    this.GameGlobals.ChannelSoundArray[2].Add(sound)
                }
                player.Start()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD20406GDNode) ProcessIndex(index int) bool {
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20406GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20406GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20406, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                tryControl1, tryResult1 = 1, this.Process(); return
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20406GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20406GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=24 conditionEventPosition= 
type GD20437GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20437 string
}


func (this *GD20437GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20437 = "B: Action nodeId=N85973 - 20437 type=MettreY parameters=Bullet,-,(340 * this.gdUtil.TimeDelta()) * this.gdUtil.GlobalVariable(this.gameGlobals.difficultyNominator) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator),"
}
    

    func NewGD20437GDNode(outer *GD0Action1GDNodes) *GD20437GDNode {
        this := &amp;GD20437GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20437)
            this.initFields()
        return this
    }
    

    func (this *GD20437GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20437, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var BulletGDGameLayerList IBasicArrayList = this.Globals.BulletGDGameLayerList; _ = BulletGDGameLayerList
                var size2 int = BulletGDGameLayerList.Size(); _ = size2
                var BulletGDGameLayer *GDGameLayer; _ = BulletGDGameLayer
                var Bullet *Bullet; _ = Bullet
                for index2 := int(0); index2 &lt; size2; index2++ {
                    BulletGDGameLayer = func() *GDGameLayer { value := any(BulletGDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }()
                    Bullet.SetY(Bullet.YP - (340 * this.GdUtil.TimeDelta()) * this.GdUtil.GlobalVariable(this.GameGlobals.DifficultyNominator) / this.GdUtil.GlobalVariable(this.GameGlobals.DefaultDenominator))
                    BulletGDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD20437GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20437GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20437, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BulletGDGameLayer *GDGameLayer = gameLayerArray[9]; _ = BulletGDGameLayer
                var Bullet *Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
                Bullet.SetY(Bullet.YP - (340 * this.GdUtil.TimeDelta()) * this.GdUtil.GlobalVariable(this.GameGlobals.DifficultyNominator) / this.GdUtil.GlobalVariable(this.GameGlobals.DefaultDenominator))
                BulletGDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20437GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20437GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetY(y)
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=24 
type GD20478GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20478 string
}


func (this *GD20478GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
</xsl:text>
</xsl:template>

<xsl:template name="fragment72">
<xsl:text>        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20478 = "B: Action nodeId=N86014 - 20478 type=Delete parameters=Bullet,,"
}
    

    func NewGD20478GDNode(outer *GD0Action1GDNodes) *GD20478GDNode {
        this := &amp;GD20478GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20478)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20478GDNode) Process() bool {
            var gdGameLayerRemoveList IBasicArrayList = this.Globals.BulletRemoveList; _ = gdGameLayerRemoveList
            var size int = gdGameLayerRemoveList.Size(); _ = size
            var BulletGDGameLayer *GDGameLayer; _ = BulletGDGameLayer
            for index := int(0); index &lt; size; index++ {
                BulletGDGameLayer = func() *GDGameLayer { value := any(gdGameLayerRemoveList.Get(index)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                this.GameGlobals.TempGameLayerArray[9] = BulletGDGameLayer
                this.ProcessGD2(this.GameGlobals.TempGameLayerArray)
            }
            gdGameLayerRemoveList.Clear()
            return true
    }
    

    // throws Exception
    func (this *GD20478GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20478GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20478, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BulletGDGameLayer *GDGameLayer = gameLayerArray[9]; _ = BulletGDGameLayer
                var Bullet *Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
                BulletGDGameLayer.SetDestroyed(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD20478GDNode) ProcessGD2(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20478, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BulletGDGameLayer *GDGameLayer = gameLayerArray[9]; _ = BulletGDGameLayer
                var Bullet *Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
                BulletGDGameLayer.SetDestroyed(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20478GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20478GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=26 conditionEventPosition= 
type GD20525GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20525 string
}


func (this *GD20525GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20525 = "B: Action nodeId=N86061 - 20525 type=MettreY parameters=Bomb,+,180 * this.gdUtil.TimeDelta(),"
}
    

    func NewGD20525GDNode(outer *GD0Action1GDNodes) *GD20525GDNode {
        this := &amp;GD20525GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20525)
            this.initFields()
        return this
    }
    

    func (this *GD20525GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20525, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var BombGDGameLayerList IBasicArrayList = this.Globals.BombGDGameLayerList; _ = BombGDGameLayerList
                var size2 int = BombGDGameLayerList.Size(); _ = size2
                var BombGDGameLayer *GDGameLayer; _ = BombGDGameLayer
                var Bomb *Bomb; _ = Bomb
                for index2 := int(0); index2 &lt; size2; index2++ {
                    BombGDGameLayer = func() *GDGameLayer { value := any(BombGDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Bomb = func() *Bomb { value := any(BombGDGameLayer.GdObject); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }()
                    Bomb.SetY(Bomb.YP + 180 * this.GdUtil.TimeDelta())
                    BombGDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD20525GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20525GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20525, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BombGDGameLayer *GDGameLayer = gameLayerArray[16]; _ = BombGDGameLayer
                var Bomb *Bomb = func() *Bomb { value := any(BombGDGameLayer.GdObject); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb
                Bomb.SetY(Bomb.YP + 180 * this.GdUtil.TimeDelta())
                BombGDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20525GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20525GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetY(y)
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=26 
</xsl:text>
</xsl:template>

<xsl:template name="fragment73">
<xsl:text>type GD20566GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20566 string
}


func (this *GD20566GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20566 = "B: Action nodeId=N86102 - 20566 type=Delete parameters=Bomb,,"
}
    

    func NewGD20566GDNode(outer *GD0Action1GDNodes) *GD20566GDNode {
        this := &amp;GD20566GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20566)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20566GDNode) Process() bool {
            var gdGameLayerRemoveList IBasicArrayList = this.Globals.BombRemoveList; _ = gdGameLayerRemoveList
            var size int = gdGameLayerRemoveList.Size(); _ = size
            var BombGDGameLayer *GDGameLayer; _ = BombGDGameLayer
            for index := int(0); index &lt; size; index++ {
                BombGDGameLayer = func() *GDGameLayer { value := any(gdGameLayerRemoveList.Get(index)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                this.GameGlobals.TempGameLayerArray[16] = BombGDGameLayer
                this.ProcessGD2(this.GameGlobals.TempGameLayerArray)
            }
            gdGameLayerRemoveList.Clear()
            return true
    }
    

    // throws Exception
    func (this *GD20566GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20566GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20566, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BombGDGameLayer *GDGameLayer = gameLayerArray[16]; _ = BombGDGameLayer
                var Bomb *Bomb = func() *Bomb { value := any(BombGDGameLayer.GdObject); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb
                BombGDGameLayer.SetDestroyed(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD20566GDNode) ProcessGD2(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20566, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BombGDGameLayer *GDGameLayer = gameLayerArray[16]; _ = BombGDGameLayer
                var Bomb *Bomb = func() *Bomb { value := any(BombGDGameLayer.GdObject); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb
                BombGDGameLayer.SetDestroyed(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20566GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20566GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=27 conditionEventPosition= 
type GD20627GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20627 string
}


func (this *GD20627GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20627 = "B: Action nodeId=N86163 - 20627 type=Delete parameters=Bomb,,"
}
    

    func NewGD20627GDNode(outer *GD0Action1GDNodes) *GD20627GDNode {
        this := &amp;GD20627GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20627)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20627GDNode) Process() bool {
            var gdGameLayerRemoveList IBasicArrayList = this.Globals.BombRemoveList; _ = gdGameLayerRemoveList
            var size int = gdGameLayerRemoveList.Size(); _ = size
            var BombGDGameLayer *GDGameLayer; _ = BombGDGameLayer
            for index := int(0); index &lt; size; index++ {
                BombGDGameLayer = func() *GDGameLayer { value := any(gdGameLayerRemoveList.Get(index)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                this.GameGlobals.TempGameLayerArray[16] = BombGDGameLayer
                this.ProcessGD2(this.GameGlobals.TempGameLayerArray)
            }
            gdGameLayerRemoveList.Clear()
            return true
    }
    

    // throws Exception
    func (this *GD20627GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20627GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20627, this, this.CommonStrings.PROCESS, e)
</xsl:text>
</xsl:template>

<xsl:template name="fragment74">
<xsl:text>                    }
                }()
                var BombGDGameLayer *GDGameLayer = gameLayerArray[16]; _ = BombGDGameLayer
                var Bomb *Bomb = func() *Bomb { value := any(BombGDGameLayer.GdObject); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb
                var BaseGDGameLayer *GDGameLayer = gameLayerArray[44]; _ = BaseGDGameLayer
                var Base *Base = func() *Base { value := any(BaseGDGameLayer.GdObject); if value == nil { var zero *Base; return zero }; return value.(*Base) }(); _ = Base
                BombGDGameLayer.SetDestroyed(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD20627GDNode) ProcessGD2(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20627, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BombGDGameLayer *GDGameLayer = gameLayerArray[16]; _ = BombGDGameLayer
                var Bomb *Bomb = func() *Bomb { value := any(BombGDGameLayer.GdObject); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb
                var BaseGDGameLayer *GDGameLayer = gameLayerArray[44]; _ = BaseGDGameLayer
                var Base *Base = func() *Base { value := any(BaseGDGameLayer.GdObject); if value == nil { var zero *Base; return zero }; return value.(*Base) }(); _ = Base
                BombGDGameLayer.SetDestroyed(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20627GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20627GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=27 conditionEventPosition= 
type GD20655GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20655 string
}


func (this *GD20655GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20655 = "B: Action nodeId=N86191 - 20655 type=ModVarScene parameters=bombCount,-,1,"
}
    

    func NewGD20655GDNode(outer *GD0Action1GDNodes) *GD20655GDNode {
        this := &amp;GD20655GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20655)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20655GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20655, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.BombCount -= 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD20655GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20655GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20655, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var BombGDGameLayer *GDGameLayer = gameLayerArray[16]; _ = BombGDGameLayer
                var Bomb *Bomb = func() *Bomb { value := any(BombGDGameLayer.GdObject); if value == nil { var zero *Bomb; return zero }; return value.(*Bomb) }(); _ = Bomb
                var BaseGDGameLayer *GDGameLayer = gameLayerArray[44]; _ = BaseGDGameLayer
                var Base *Base = func() *Base { value := any(BaseGDGameLayer.GdObject); if value == nil { var zero *Base; return zero }; return value.(*Base) }(); _ = Base
                this.Globals.BombCount -= 1
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20655GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20655GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=29 
type GD20767GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20767 string
    CreatedGameLayer ICollidableDestroyableDamageableLayer
}


func (this *GD20767GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20767 = "B: Action nodeId=N86303 - 20767 type=Create parameters=,UFO,0,30,,"
        this.CreatedGameLayer = CollidableDestroyableDamageableLayer_GetNullInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment75">
<xsl:text>}
    

    func NewGD20767GDNode(outer *GD0Action1GDNodes) *GD20767GDNode {
        this := &amp;GD20767GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20767)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20767GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
            var UFOGDGameLayerList IBasicArrayList = this.Globals.UFOGDGameLayerList; _ = UFOGDGameLayerList
            var UFO *UFO = func() *UFO { value := any(this.GdObjectsFactory.UFOGDObjectFactory.Get((int((this.ImageResources.UFOHeight(0)))), (int((this.ImageResources.UFOHeight(0)))), this.Globals.UFO_OBJECT_NAME)); if value == nil { var zero *UFO; return zero }; return value.(*UFO) }(); _ = UFO
            UFO.Set(this.StringUtil.EMPTY_STRING, 0, 30, 6)
            this.ProcessCreateWithGDObject(UFO)
            this.ProcessEnd()
            return true
    }
    

    // throws Exception
    func (this *GD20767GDNode) ProcessCreate() bool {
            this.GDNode.ProcessStats()
            var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
            var UFOGDGameLayerList IBasicArrayList = this.Globals.UFOGDGameLayerList; _ = UFOGDGameLayerList
            var UFO *UFO = func() *UFO { value := any(this.GdObjectsFactory.UFOGDObjectFactory.Get((int((this.ImageResources.UFOHeight(0)))), (int((this.ImageResources.UFOHeight(0)))), this.Globals.UFO_OBJECT_NAME)); if value == nil { var zero *UFO; return zero }; return value.(*UFO) }(); _ = UFO
            UFO.Set(this.StringUtil.EMPTY_STRING, 0, 30, 6)
            this.ProcessCreateWithGDObject(UFO)
            return true
    }
    

    // throws Exception
    func (this *GD20767GDNode) ProcessCreateWithGDObject(gdObject *GDObject) bool {
            this.GDNode.ProcessCreateStats(gdObject)
            var stringBuilder *StringMaker = NewStringMaker(); _ = stringBuilder
            var UFOGDGameLayer *GDGameLayer; _ = UFOGDGameLayer
            if this.Globals.UFOCacheGDGameLayerList.Size() &lt; 1 {
                if int(this.GameGlobals.CreationIndex[15]) == Integer_MAX_VALUE {
                    this.GameGlobals.CreationIndex[15] = 0
                }
                UFOGDGameLayer = this.Resources.UFOGDGameLayerFactory.Create(0, fmt.Sprint(stringBuilder.Append(this.Globals.UFO_OBJECT_NAME).Append(CommonSeps_GetInstance().UNDERSCORE).Appendint(int(this.GameGlobals.CreationIndex[15]))), gdObject, this.Scale, this.Scale, GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
                this.GameGlobals.CreationIndex[15] = this.GameGlobals.CreationIndex[15] + 1
            } else {
                UFOGDGameLayer = func() *GDGameLayer { value := any(this.Globals.UFOCacheGDGameLayerList.RemoveAt(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                UFOGDGameLayer.SetGDObject(gdObject)
            }
            var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
            var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
            this.GameGlobals.TempGameLayerArray[15] = UFOGDGameLayer
            UFOGDGameLayer.SetAllBinaryGameLayerManager(allBinaryGameLayerManager)
            this.Globals.UFOGDGameLayerList.Add(UFOGDGameLayer)
            this.CreatedGameLayer = UFOGDGameLayer
            return false
    }
    

    // throws Exception
    func (this *GD20767GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20767GDNode) ProcessCreateGD(gameLayerArray []*GDGameLayer) bool {
            var UFOGDGameLayerList IBasicArrayList = this.Globals.UFOGDGameLayerList; _ = UFOGDGameLayerList
            var UFO *UFO = func() *UFO { value := any(this.GdObjectsFactory.UFOGDObjectFactory.Get((int((this.ImageResources.UFOHeight(0)))), (int((this.ImageResources.UFOHeight(0)))), this.Globals.UFO_OBJECT_NAME)); if value == nil { var zero *UFO; return zero }; return value.(*UFO) }(); _ = UFO
            UFO.Set(this.StringUtil.EMPTY_STRING, 0, 30, 6)
            this.ProcessCreateWithGDObject(UFO)
            return false
    }
    

    // throws Exception
    func (this *GD20767GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20767, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var UFOGDGameLayerList IBasicArrayList = this.Globals.UFOGDGameLayerList; _ = UFOGDGameLayerList
                var UFO *UFO = func() *UFO { value := any(this.GdObjectsFactory.UFOGDObjectFactory.Get((int((this.ImageResources.UFOHeight(0)))), (int((this.ImageResources.UFOHeight(0)))), this.Globals.UFO_OBJECT_NAME)); if value == nil { var zero *UFO; return zero }; return value.(*UFO) }(); _ = UFO
                UFO.Set(this.StringUtil.EMPTY_STRING, 0, 30, 6)
                this.ProcessCreateWithGDObject(UFO)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20767GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20767GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }
    

    // throws Exception
    func (this *GD20767GDNode) ProcessEnd() {
            this.GDNode.ProcessEndStats()
            if this.CreatedGameLayer != CollidableDestroyableDamageableLayer_GetNullInstance() {
                var UFOGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(this.CreatedGameLayer); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = UFOGDGameLayer
                UFOGDGameLayer.UpdateGDObject(this.GdUtil.GlobalsGameTickTimeDelayHelper.TimeDelta)
                var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
                var allBinaryGameLayerManager IAllBinaryGameLayerManager = abToGBUtil.AllBinaryGameLayerManager; _ = allBinaryGameLayerManager
                allBinaryGameLayerManager.Insert(UFOGDGameLayer)
            } else {
            }
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=29 
type GD20789GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20789 string
}


func (this *GD20789GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20789 = "B: Action nodeId=N86325 - 20789 type=ResetTimer parameters=,UFOTimer,"
}
    

    func NewGD20789GDNode(outer *GD0Action1GDNodes) *GD20789GDNode {
        this := &amp;GD20789GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20789)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20789GDNode) Process() bool {
            this.GDNode.ProcessStats()
            this.Globals.UFOTimerTimeDelayHelper.SetStartTime(this.GdUtil.GlobalsGameTickTimeDelayHelper.LastStartTime)
            return true
    }
    

    // throws Exception
    func (this *GD20789GDNode) ProcessIndex(index int) bool {
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20789GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20789GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
</xsl:text>
</xsl:template>

<xsl:template name="fragment76">
<xsl:text>                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20789, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                tryControl1, tryResult1 = 1, this.Process(); return
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20789GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20789GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=1 eventPosition=1 conditionEventPosition=30 
type GD20847GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20847 string
}


func (this *GD20847GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20847 = "B: Action nodeId=N86383 - 20847 type=PlaySoundOnChannel parameters=,twotone2.ogg,5,5,100,,"
}
    

    func NewGD20847GDNode(outer *GD0Action1GDNodes) *GD20847GDNode {
        this := &amp;GD20847GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20847)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20847GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(this.ACTION_AS_STRING_20847, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var sound ISound = GDTwotone2Sound_GetInstance(); _ = sound
                var player *PlayerComposite = func() *PlayerComposite { value := any(sound.GetPlayerP()); if value == nil { var zero *PlayerComposite; return zero }; return value.(*PlayerComposite) }(); _ = player
                var leftVolume int = 100; _ = leftVolume
                var rightVolume int = 100; _ = rightVolume
                var volume int = 100; _ = volume
                leftVolume = volume
                rightVolume = volume
                player.SetVolume(leftVolume, rightVolume)
                if !this.GameGlobals.ChannelSoundArray[5].Contains(sound) {
                    this.GameGlobals.ChannelSoundArray[5].Add(sound)
                }
                player.Start()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD20847GDNode) ProcessIndex(index int) bool {
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20847GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20847GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20847, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                tryControl1, tryResult1 = 1, this.Process(); return
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20847GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20847GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=31 conditionEventPosition= 
type GD20915GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20915 string
}


func (this *GD20915GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20915 = "B: Action nodeId=N86451 - 20915 type=Delete parameters=UFO,,"
}
    

    func NewGD20915GDNode(outer *GD0Action1GDNodes) *GD20915GDNode {
        this := &amp;GD20915GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20915)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20915GDNode) Process() bool {
            var gdGameLayerRemoveList IBasicArrayList = this.Globals.UFORemoveList; _ = gdGameLayerRemoveList
            var size int = gdGameLayerRemoveList.Size(); _ = size
            var UFOGDGameLayer *GDGameLayer; _ = UFOGDGameLayer
            for index := int(0); index &lt; size; index++ {
                UFOGDGameLayer = func() *GDGameLayer { value := any(gdGameLayerRemoveList.Get(index)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                this.GameGlobals.TempGameLayerArray[15] = UFOGDGameLayer
                this.ProcessGD2(this.GameGlobals.TempGameLayerArray)
            }
            gdGameLayerRemoveList.Clear()
            return true
    }
    

    // throws Exception
    func (this *GD20915GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
</xsl:text>
</xsl:template>

<xsl:template name="fragment77">
<xsl:text>            return this.Process()
    }
    

    // throws Exception
    func (this *GD20915GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20915, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var UFOGDGameLayer *GDGameLayer = gameLayerArray[15]; _ = UFOGDGameLayer
                var UFO *UFO = func() *UFO { value := any(UFOGDGameLayer.GdObject); if value == nil { var zero *UFO; return zero }; return value.(*UFO) }(); _ = UFO
                var BulletGDGameLayer *GDGameLayer = gameLayerArray[34]; _ = BulletGDGameLayer
                var Bullet *Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
                UFOGDGameLayer.SetDestroyed(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD20915GDNode) ProcessGD2(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20915, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var UFOGDGameLayer *GDGameLayer = gameLayerArray[15]; _ = UFOGDGameLayer
                var UFO *UFO = func() *UFO { value := any(UFOGDGameLayer.GdObject); if value == nil { var zero *UFO; return zero }; return value.(*UFO) }(); _ = UFO
                var BulletGDGameLayer *GDGameLayer = gameLayerArray[34]; _ = BulletGDGameLayer
                var Bullet *Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
                UFOGDGameLayer.SetDestroyed(true)
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20915GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20915GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=31 conditionEventPosition= 
type GD20929GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20929 string
}


func (this *GD20929GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20929 = "B: Action nodeId=N86465 - 20929 type=ModVarGlobal parameters=scoreLong,+,200000,"
}
    

    func NewGD20929GDNode(outer *GD0Action1GDNodes) *GD20929GDNode {
        this := &amp;GD20929GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20929)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20929GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
            var UFOGDGameLayer *GDGameLayer = gameLayerArray[15]; _ = UFOGDGameLayer
            var UFO *UFO = func() *UFO { value := any(UFOGDGameLayer.GdObject); if value == nil { var zero *UFO; return zero }; return value.(*UFO) }(); _ = UFO
            var BulletGDGameLayer *GDGameLayer = gameLayerArray[34]; _ = BulletGDGameLayer
            var Bullet *Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
            this.GameGlobals.ScoreLong += 200000
            return true
    }
    

    // throws Exception
    func (this *GD20929GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20929GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20929, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var UFOGDGameLayer *GDGameLayer = gameLayerArray[15]; _ = UFOGDGameLayer
                var UFO *UFO = func() *UFO { value := any(UFOGDGameLayer.GdObject); if value == nil { var zero *UFO; return zero }; return value.(*UFO) }(); _ = UFO
                var BulletGDGameLayer *GDGameLayer = gameLayerArray[34]; _ = BulletGDGameLayer
                var Bullet *Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
                this.GameGlobals.ScoreLong += 200000
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20929GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20929GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=31 conditionEventPosition= 
type GD20947GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20947 string
}


func (this *GD20947GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment78">
<xsl:text>        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20947 = "B: Action nodeId=N86483 - 20947 type=ModVarScene parameters=UFOTime,=,0,"
}
    

    func NewGD20947GDNode(outer *GD0Action1GDNodes) *GD20947GDNode {
        this := &amp;GD20947GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20947)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20947GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20947, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.Globals.UFOTime = 0
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD20947GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20947GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20947, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var UFOGDGameLayer *GDGameLayer = gameLayerArray[15]; _ = UFOGDGameLayer
                var UFO *UFO = func() *UFO { value := any(UFOGDGameLayer.GdObject); if value == nil { var zero *UFO; return zero }; return value.(*UFO) }(); _ = UFO
                var BulletGDGameLayer *GDGameLayer = gameLayerArray[34]; _ = BulletGDGameLayer
                var Bullet *Bullet = func() *Bullet { value := any(BulletGDGameLayer.GdObject); if value == nil { var zero *Bullet; return zero }; return value.(*Bullet) }(); _ = Bullet
                this.Globals.UFOTime = 0
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20947GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20947GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=31 conditionEventPosition= 
type GD20965GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_20965 string
}


func (this *GD20965GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_20965 = "B: Action nodeId=N86501 - 20965 type=PlaySoundOnChannel parameters=,retro_explosion_short_08.ogg,2,30,100,,"
}
    

    func NewGD20965GDNode(outer *GD0Action1GDNodes) *GD20965GDNode {
        this := &amp;GD20965GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(20965)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20965GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(this.ACTION_AS_STRING_20965, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var sound ISound = GDRetroExplosionShort08Sound_GetInstance(); _ = sound
                var player *PlayerComposite = func() *PlayerComposite { value := any(sound.GetPlayerP()); if value == nil { var zero *PlayerComposite; return zero }; return value.(*PlayerComposite) }(); _ = player
                var leftVolume int = 100; _ = leftVolume
                var rightVolume int = 100; _ = rightVolume
                var volume int = 100; _ = volume
                leftVolume = volume
                rightVolume = volume
                player.SetVolume(leftVolume, rightVolume)
                if !this.GameGlobals.ChannelSoundArray[2].Contains(sound) {
                    this.GameGlobals.ChannelSoundArray[2].Add(sound)
                }
                player.Start()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD20965GDNode) ProcessIndex(index int) bool {
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20965GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20965GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_20965, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                tryControl1, tryResult1 = 1, this.Process(); return
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD20965GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD20965GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=33 conditionEventPosition= 
type GD21037GDNode struct {
    Outer *GD0Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_21037 string
}


func (this *GD21037GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment79">
<xsl:text>        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
        this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
        this.Resources = GD0SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD0LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_21037 = "B: Action nodeId=N86573 - 21037 type=Scene parameters=,Phase1,,"
}
    

    func NewGD21037GDNode(outer *GD0Action1GDNodes) *GD21037GDNode {
        this := &amp;GD21037GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(21037)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD21037GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_21037, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var inputOnNewScene bool = this.GameGlobalsFactory.NewDisplaybleTime &gt; this.GameTickTimeDelayHelper.StartTime - 250; _ = inputOnNewScene
                if this.GameGlobalsFactory.NewCanvas {
                    this.LogUtil.PutF(fmt.Sprint(this.GdStrings.CANVAS_NEW) + this.ACTION_AS_STRING_21037, this, this.CommonStrings.PROCESS)
                } else if inputOnNewScene {
                    this.LogUtil.PutF(fmt.Sprint(this.GdStrings.SCENE_NEW) + this.ACTION_AS_STRING_21037, this, this.CommonStrings.PROCESS)
                } else {
                    this.LogUtil.PutF(this.ACTION_AS_STRING_21037, this, this.CommonStrings.PROCESS)
                    PathFindingThreadPool_GetInstance().Clear()
                    var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
                    var abCanvas IMyCanvas = func() IMyCanvas { value := any(abToGBUtil.AbCanvas); if value == nil { var zero IMyCanvas; return zero }; return value.(IMyCanvas) }(); _ = abCanvas
                    abCanvas.GetCustomCommandListener().CommandAction(GDGameCommandFactory_GetInstance().PHASE1_GD_LAYOUT, ProgressCanvasFactory_GetInstance())
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD21037GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD21037GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_21037, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                tryControl1, tryResult1 = 1, this.Process(); return
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD21037GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD21037GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

</xsl:text>
</xsl:template>

<xsl:template name="fragment80">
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

//LayoutAction name=Title
type GD1Action0GDNodes struct {
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    PointFactory *PointFactory
    StringUtil *StringUtil
    EMPTY_STRING string
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD1SpecialAnimationGlobals
    GdObjectsFactory *GD1GDObjectsFactory
    ImageResources *GD1SpecialAnimationImageResources
    Resources *GD1SpecialAnimationGDResources
    AbeClientInformation AbeClientInformationInterface
    Scale float32
    HalfScale float32
    ScaleTouchButtons float32
    NODE_22284 *GD22284GDNode
    NODE_22302 *GD22302GDNode
    NODE_22320 *GD22320GDNode
    NODE_22440 *GD22440GDNode
}

var GD1Action0GDNodes_Instance any = NullUtil_GetInstance().NULL_OBJECT

func (this *GD1Action0GDNodes) initFields() {
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.PointFactory = PointFactory_GetInstance()
    this.StringUtil = StringUtil_GetInstance()
    this.EMPTY_STRING = this.StringUtil.EMPTY_STRING
    this.BasicColorUtil = BasicColorUtil_GetInstance()
    this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
    this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
    this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
    this.GdStrings = GDStrings_GetInstance()
    this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.GlobalResources = GDGlobalsGDResources_GetInstance()
    this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
    this.Globals = GD1SpecialAnimationGlobals_GetInstance()
    this.GdObjectsFactory = GD1GDObjectsFactory_GetInstance()
    this.ImageResources = GD1SpecialAnimationImageResources_GetInstance()
    this.Resources = GD1SpecialAnimationGDResources_GetInstance()
    this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
    this.Scale = float32(GD1LayoutUtil_GetInstance().Scale)
    this.HalfScale = (this.Scale) / 2.0
    this.ScaleTouchButtons = GDConfig_GetInstance().GetGameScale(1.0, 1.0, 1.0)
    this.NODE_22284 = NewGD22284GDNode(this)
    this.NODE_22302 = NewGD22302GDNode(this)
    this.NODE_22320 = NewGD22320GDNode(this)
    this.NODE_22440 = NewGD22440GDNode(this)
}

func NewGD1Action0GDNodes() *GD1Action0GDNodes {
    this := &amp;GD1Action0GDNodes{}
    this.initFields()
    return this
}


func GD1Action0GDNodes_GetInstance() *GD1Action0GDNodes {
        if GD1Action0GDNodes_Instance == NullUtil_GetInstance().NULL_OBJECT {
            GD1Action0GDNodes_Instance = NewGD1Action0GDNodes()
        }
        return func() *GD1Action0GDNodes { value := any(GD1Action0GDNodes_Instance); if value == nil { var zero *GD1Action0GDNodes; return zero }; return value.(*GD1Action0GDNodes) }()
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=1 conditionEventPosition= 
type GD22284GDNode struct {
    Outer *GD1Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD1SpecialAnimationGlobals
    GdObjectsFactory *GD1GDObjectsFactory
    ImageResources *GD1SpecialAnimationImageResources
    Resources *GD1SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_22284 string
}


func (this *GD22284GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD1SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD1GDObjectsFactory_GetInstance()
        this.ImageResources = GD1SpecialAnimationImageResources_GetInstance()
        this.Resources = GD1SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD1LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_22284 = "B: Action nodeId=N87820 - 22284 type=SetX parameters=Title,=,(this.gdUtil.SceneWindowWidth() / 2) - (Title.Width(null) / 2),"
}
    

    func NewGD22284GDNode(outer *GD1Action0GDNodes) *GD22284GDNode {
        this := &amp;GD22284GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(22284)
            this.initFields()
        return this
    }
    

    func (this *GD22284GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_22284, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var TitleGDGameLayerList IBasicArrayList = this.Globals.TitleGDGameLayerList; _ = TitleGDGameLayerList
                var size2 int = TitleGDGameLayerList.Size(); _ = size2
                var TitleGDGameLayer *GDGameLayer; _ = TitleGDGameLayer
                var Title *Title; _ = Title
                for index2 := int(0); index2 &lt; size2; index2++ {
                    TitleGDGameLayer = func() *GDGameLayer { value := any(TitleGDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Title = func() *Title { value := any(TitleGDGameLayer.GdObject); if value == nil { var zero *Title; return zero }; return value.(*Title) }()
                    Title.SetX((this.GdUtil.SceneWindowWidth() / 2) - (Title.Width(nil) / 2))
                    TitleGDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD22284GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD22284GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_22284, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var TitleGDGameLayerList IBasicArrayList = this.Globals.TitleGDGameLayerList; _ = TitleGDGameLayerList
                if TitleGDGameLayerList.Size() == 0 {
                    tryControl1, tryResult1 = 1, false; return
                }
                var TitleGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(TitleGDGameLayerList.Get(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = TitleGDGameLayer
                var Title *Title = func() *Title { value := any(TitleGDGameLayer.GdObject); if value == nil { var zero *Title; return zero }; return value.(*Title) }(); _ = Title
                Title.SetX((this.GdUtil.SceneWindowWidth() / 2) - (Title.Width(nil) / 2))
                TitleGDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD22284GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment81">
<xsl:text>            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD22284GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetX(x)
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=1 conditionEventPosition= 
type GD22302GDNode struct {
    Outer *GD1Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD1SpecialAnimationGlobals
    GdObjectsFactory *GD1GDObjectsFactory
    ImageResources *GD1SpecialAnimationImageResources
    Resources *GD1SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_22302 string
}


func (this *GD22302GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD1SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD1GDObjectsFactory_GetInstance()
        this.ImageResources = GD1SpecialAnimationImageResources_GetInstance()
        this.Resources = GD1SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD1LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_22302 = "B: Action nodeId=N87838 - 22302 type=SetX parameters=Instruction1,=,(this.gdUtil.SceneWindowWidth() / 2) - (Instruction1.Width(null) / 2),"
}
    

    func NewGD22302GDNode(outer *GD1Action0GDNodes) *GD22302GDNode {
        this := &amp;GD22302GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(22302)
            this.initFields()
        return this
    }
    

    func (this *GD22302GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_22302, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var Instruction1GDGameLayerList IBasicArrayList = this.Globals.Instruction1GDGameLayerList; _ = Instruction1GDGameLayerList
                var size2 int = Instruction1GDGameLayerList.Size(); _ = size2
                var Instruction1GDGameLayer *GDGameLayer; _ = Instruction1GDGameLayer
                var Instruction1 *Instruction1; _ = Instruction1
                for index2 := int(0); index2 &lt; size2; index2++ {
                    Instruction1GDGameLayer = func() *GDGameLayer { value := any(Instruction1GDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Instruction1 = func() *Instruction1 { value := any(Instruction1GDGameLayer.GdObject); if value == nil { var zero *Instruction1; return zero }; return value.(*Instruction1) }()
                    Instruction1.SetX((this.GdUtil.SceneWindowWidth() / 2) - (Instruction1.Width(nil) / 2))
                    Instruction1GDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD22302GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD22302GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_22302, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var Instruction1GDGameLayerList IBasicArrayList = this.Globals.Instruction1GDGameLayerList; _ = Instruction1GDGameLayerList
                if Instruction1GDGameLayerList.Size() == 0 {
                    tryControl1, tryResult1 = 1, false; return
                }
                var Instruction1GDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(Instruction1GDGameLayerList.Get(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = Instruction1GDGameLayer
                var Instruction1 *Instruction1 = func() *Instruction1 { value := any(Instruction1GDGameLayer.GdObject); if value == nil { var zero *Instruction1; return zero }; return value.(*Instruction1) }(); _ = Instruction1
                Instruction1.SetX((this.GdUtil.SceneWindowWidth() / 2) - (Instruction1.Width(nil) / 2))
                Instruction1GDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD22302GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD22302GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetX(x)
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=1 conditionEventPosition= 
type GD22320GDNode struct {
    Outer *GD1Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD1SpecialAnimationGlobals
    GdObjectsFactory *GD1GDObjectsFactory
    ImageResources *GD1SpecialAnimationImageResources
    Resources *GD1SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_22320 string
}


func (this *GD22320GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD1SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD1GDObjectsFactory_GetInstance()
        this.ImageResources = GD1SpecialAnimationImageResources_GetInstance()
        this.Resources = GD1SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD1LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_22320 = "B: Action nodeId=N87856 - 22320 type=SetX parameters=Instruction1b,=,(this.gdUtil.SceneWindowWidth() / 2) - (Instruction1b.Width(null) / 2),"
}
    

    func NewGD22320GDNode(outer *GD1Action0GDNodes) *GD22320GDNode {
        this := &amp;GD22320GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(22320)
            this.initFields()
        return this
    }
    

    func (this *GD22320GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_22320, this, this.CommonStrings.PROCESS, e)
</xsl:text>
</xsl:template>

<xsl:template name="fragment82">
<xsl:text>                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var Instruction1bGDGameLayerList IBasicArrayList = this.Globals.Instruction1bGDGameLayerList; _ = Instruction1bGDGameLayerList
                var size2 int = Instruction1bGDGameLayerList.Size(); _ = size2
                var Instruction1bGDGameLayer *GDGameLayer; _ = Instruction1bGDGameLayer
                var Instruction1b *Instruction1b; _ = Instruction1b
                for index2 := int(0); index2 &lt; size2; index2++ {
                    Instruction1bGDGameLayer = func() *GDGameLayer { value := any(Instruction1bGDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Instruction1b = func() *Instruction1b { value := any(Instruction1bGDGameLayer.GdObject); if value == nil { var zero *Instruction1b; return zero }; return value.(*Instruction1b) }()
                    Instruction1b.SetX((this.GdUtil.SceneWindowWidth() / 2) - (Instruction1b.Width(nil) / 2))
                    Instruction1bGDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD22320GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD22320GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_22320, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var Instruction1bGDGameLayerList IBasicArrayList = this.Globals.Instruction1bGDGameLayerList; _ = Instruction1bGDGameLayerList
                if Instruction1bGDGameLayerList.Size() == 0 {
                    tryControl1, tryResult1 = 1, false; return
                }
                var Instruction1bGDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(Instruction1bGDGameLayerList.Get(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = Instruction1bGDGameLayer
                var Instruction1b *Instruction1b = func() *Instruction1b { value := any(Instruction1bGDGameLayer.GdObject); if value == nil { var zero *Instruction1b; return zero }; return value.(*Instruction1b) }(); _ = Instruction1b
                Instruction1b.SetX((this.GdUtil.SceneWindowWidth() / 2) - (Instruction1b.Width(nil) / 2))
                Instruction1bGDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD22320GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD22320GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetX(x)
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=4 conditionEventPosition= 
type GD22440GDNode struct {
    Outer *GD1Action0GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD1SpecialAnimationGlobals
    GdObjectsFactory *GD1GDObjectsFactory
    ImageResources *GD1SpecialAnimationImageResources
    Resources *GD1SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_22440 string
}


func (this *GD22440GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD1SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD1GDObjectsFactory_GetInstance()
        this.ImageResources = GD1SpecialAnimationImageResources_GetInstance()
        this.Resources = GD1SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD1LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_22440 = "B: Action nodeId=N87976 - 22440 type=Scene parameters=,Phase1,yes,"
}
    

    func NewGD22440GDNode(outer *GD1Action0GDNodes) *GD22440GDNode {
        this := &amp;GD22440GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(22440)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD22440GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_22440, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var inputOnNewScene bool = this.GameGlobalsFactory.NewDisplaybleTime &gt; this.GameTickTimeDelayHelper.StartTime - 250; _ = inputOnNewScene
                if this.GameGlobalsFactory.NewCanvas {
                    this.LogUtil.PutF(fmt.Sprint(this.GdStrings.CANVAS_NEW) + this.ACTION_AS_STRING_22440, this, this.CommonStrings.PROCESS)
                } else if inputOnNewScene {
                    this.LogUtil.PutF(fmt.Sprint(this.GdStrings.SCENE_NEW) + this.ACTION_AS_STRING_22440, this, this.CommonStrings.PROCESS)
                } else {
                    this.LogUtil.PutF(this.ACTION_AS_STRING_22440, this, this.CommonStrings.PROCESS)
                    PathFindingThreadPool_GetInstance().Clear()
                    var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
                    var abCanvas IMyCanvas = func() IMyCanvas { value := any(abToGBUtil.AbCanvas); if value == nil { var zero IMyCanvas; return zero }; return value.(IMyCanvas) }(); _ = abCanvas
                    abCanvas.GetCustomCommandListener().CommandAction(GDGameCommandFactory_GetInstance().PHASE1_GD_LAYOUT, ProgressCanvasFactory_GetInstance())
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD22440GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD22440GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_22440, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                tryControl1, tryResult1 = 1, this.Process(); return
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD22440GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD22440GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

</xsl:text>
</xsl:template>

<xsl:template name="fragment83">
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

//LayoutAction name=Title
type GD1Action1GDNodes struct {
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    PointFactory *PointFactory
    StringUtil *StringUtil
    EMPTY_STRING string
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD1SpecialAnimationGlobals
    GdObjectsFactory *GD1GDObjectsFactory
    ImageResources *GD1SpecialAnimationImageResources
    Resources *GD1SpecialAnimationGDResources
    AbeClientInformation AbeClientInformationInterface
    Scale float32
    HalfScale float32
    ScaleTouchButtons float32
    NODE_22266 *GD22266GDNode
    NODE_22338 *GD22338GDNode
    NODE_22406 *GD22406GDNode
}

var GD1Action1GDNodes_Instance any = NullUtil_GetInstance().NULL_OBJECT

func (this *GD1Action1GDNodes) initFields() {
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.PointFactory = PointFactory_GetInstance()
    this.StringUtil = StringUtil_GetInstance()
    this.EMPTY_STRING = this.StringUtil.EMPTY_STRING
    this.BasicColorUtil = BasicColorUtil_GetInstance()
    this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
    this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
    this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
    this.GdStrings = GDStrings_GetInstance()
    this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.GlobalResources = GDGlobalsGDResources_GetInstance()
    this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
    this.Globals = GD1SpecialAnimationGlobals_GetInstance()
    this.GdObjectsFactory = GD1GDObjectsFactory_GetInstance()
    this.ImageResources = GD1SpecialAnimationImageResources_GetInstance()
    this.Resources = GD1SpecialAnimationGDResources_GetInstance()
    this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
    this.Scale = float32(GD1LayoutUtil_GetInstance().Scale)
    this.HalfScale = (this.Scale) / 2.0
    this.ScaleTouchButtons = GDConfig_GetInstance().GetGameScale(1.0, 1.0, 1.0)
    this.NODE_22266 = NewGD22266GDNode(this)
    this.NODE_22338 = NewGD22338GDNode(this)
    this.NODE_22406 = NewGD22406GDNode(this)
}

func NewGD1Action1GDNodes() *GD1Action1GDNodes {
    this := &amp;GD1Action1GDNodes{}
    this.initFields()
    return this
}


func GD1Action1GDNodes_GetInstance() *GD1Action1GDNodes {
        if GD1Action1GDNodes_Instance == NullUtil_GetInstance().NULL_OBJECT {
            GD1Action1GDNodes_Instance = NewGD1Action1GDNodes()
        }
        return func() *GD1Action1GDNodes { value := any(GD1Action1GDNodes_Instance); if value == nil { var zero *GD1Action1GDNodes; return zero }; return value.(*GD1Action1GDNodes) }()
}

//Action - GDNode - for Condition totalRecursions=0 eventPosition=1 conditionEventPosition= 
type GD22266GDNode struct {
    Outer *GD1Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD1SpecialAnimationGlobals
    GdObjectsFactory *GD1GDObjectsFactory
    ImageResources *GD1SpecialAnimationImageResources
    Resources *GD1SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_22266 string
}


func (this *GD22266GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD1SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD1GDObjectsFactory_GetInstance()
        this.ImageResources = GD1SpecialAnimationImageResources_GetInstance()
        this.Resources = GD1SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD1LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_22266 = "B: Action nodeId=N87802 - 22266 type=ModVarGlobal parameters=scoreLong,=,0,"
}
    

    func NewGD22266GDNode(outer *GD1Action1GDNodes) *GD22266GDNode {
        this := &amp;GD22266GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(22266)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD22266GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
            this.GameGlobals.ScoreLong = 0
            return true
    }
    

    // throws Exception
    func (this *GD22266GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD22266GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_22266, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                this.GameGlobals.ScoreLong = 0
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD22266GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD22266GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=1 conditionEventPosition= 
type GD22338GDNode struct {
    Outer *GD1Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD1SpecialAnimationGlobals
    GdObjectsFactory *GD1GDObjectsFactory
    ImageResources *GD1SpecialAnimationImageResources
    Resources *GD1SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_22338 string
}


func (this *GD22338GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
</xsl:text>
</xsl:template>

<xsl:template name="fragment84">
<xsl:text>        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD1SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD1GDObjectsFactory_GetInstance()
        this.ImageResources = GD1SpecialAnimationImageResources_GetInstance()
        this.Resources = GD1SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD1LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_22338 = "B: Action nodeId=N87874 - 22338 type=SetX parameters=Instruction2,=,(this.gdUtil.SceneWindowWidth() / 2) - (Instruction2.Width(null) / 2),"
}
    

    func NewGD22338GDNode(outer *GD1Action1GDNodes) *GD22338GDNode {
        this := &amp;GD22338GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(22338)
            this.initFields()
        return this
    }
    

    func (this *GD22338GDNode) Process() bool {
            var result bool = true; _ = result
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_22338, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var gameLayerArray []*GDGameLayer = this.GameGlobals.TempGameLayerArray; _ = gameLayerArray
                var Instruction2GDGameLayerList IBasicArrayList = this.Globals.Instruction2GDGameLayerList; _ = Instruction2GDGameLayerList
                var size2 int = Instruction2GDGameLayerList.Size(); _ = size2
                var Instruction2GDGameLayer *GDGameLayer; _ = Instruction2GDGameLayer
                var Instruction2 *Instruction2; _ = Instruction2
                for index2 := int(0); index2 &lt; size2; index2++ {
                    Instruction2GDGameLayer = func() *GDGameLayer { value := any(Instruction2GDGameLayerList.Get(index2)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }()
                    Instruction2 = func() *Instruction2 { value := any(Instruction2GDGameLayer.GdObject); if value == nil { var zero *Instruction2; return zero }; return value.(*Instruction2) }()
                    Instruction2.SetX((this.GdUtil.SceneWindowWidth() / 2) - (Instruction2.Width(nil) / 2))
                    Instruction2GDGameLayer.UpdatePosition()
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return result
    }
    

    // throws Exception
    func (this *GD22338GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD22338GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_22338, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var Instruction2GDGameLayerList IBasicArrayList = this.Globals.Instruction2GDGameLayerList; _ = Instruction2GDGameLayerList
                if Instruction2GDGameLayerList.Size() == 0 {
                    tryControl1, tryResult1 = 1, false; return
                }
                var Instruction2GDGameLayer *GDGameLayer = func() *GDGameLayer { value := any(Instruction2GDGameLayerList.Get(0)); if value == nil { var zero *GDGameLayer; return zero }; return value.(*GDGameLayer) }(); _ = Instruction2GDGameLayer
                var Instruction2 *Instruction2 = func() *Instruction2 { value := any(Instruction2GDGameLayer.GdObject); if value == nil { var zero *Instruction2; return zero }; return value.(*Instruction2) }(); _ = Instruction2
                Instruction2.SetX((this.GdUtil.SceneWindowWidth() / 2) - (Instruction2.Width(nil) / 2))
                Instruction2GDGameLayer.UpdatePosition()
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD22338GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD22338GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            gdObject.SetX(x)
    }

//Action - GDNode - for Condition totalRecursions=0 eventPosition=3 conditionEventPosition= 
type GD22406GDNode struct {
    Outer *GD1Action1GDNodes
    GDNode
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    StringUtil *StringUtil
    TsUtil *TsUtil
    BasicColorUtil *BasicColorUtil
    VirtualKeyboardEventHandler *VirtualKeyboardEventHandler
    SmallBasicColorCacheFactory *SmallBasicColorCacheFactory
    GameTickTimeDelayHelper *GameTickTimeDelayHelper
    GameGlobalsFactory *GameGlobalsFactory
    GdStrings *GDStrings
    GdBehaviorUtil *GDBehaviorUtil
    AbeClientInformation AbeClientInformationInterface
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GlobalResources *GDGlobalsGDResources
    GdGlobalsObjectsFactory *GDGlobalsGDObjectsFactory
    Globals *GD1SpecialAnimationGlobals
    GdObjectsFactory *GD1GDObjectsFactory
    ImageResources *GD1SpecialAnimationImageResources
    Resources *GD1SpecialAnimationGDResources
    Scale float32
    ACTION_AS_STRING_22406 string
}


func (this *GD22406GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.ArrayUtil = ArrayUtil_GetInstance()
        this.StringUtil = StringUtil_GetInstance()
        this.TsUtil = TsUtil_GetInstance()
        this.BasicColorUtil = BasicColorUtil_GetInstance()
        this.VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_GetInstance()
        this.SmallBasicColorCacheFactory = SmallBasicColorCacheFactory_GetInstance()
        this.GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_GetInstance()
        this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.GdBehaviorUtil = GDBehaviorUtil_GetInstance()
        this.AbeClientInformation = func() AbeClientInformationInterface { value := any(GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.GlobalResources = GDGlobalsGDResources_GetInstance()
        this.GdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory_GetInstance()
        this.Globals = GD1SpecialAnimationGlobals_GetInstance()
        this.GdObjectsFactory = GD1GDObjectsFactory_GetInstance()
        this.ImageResources = GD1SpecialAnimationImageResources_GetInstance()
        this.Resources = GD1SpecialAnimationGDResources_GetInstance()
        this.Scale = float32(GD1LayoutUtil_GetInstance().Scale)
        this.ACTION_AS_STRING_22406 = "B: Action nodeId=N87942 - 22406 type=Scene parameters=,Phase1,yes,"
}
    

    func NewGD22406GDNode(outer *GD1Action1GDNodes) *GD22406GDNode {
        this := &amp;GD22406GDNode{}
        this.Outer = outer
            this.GDNode = *NewGDNode(22406)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD22406GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_22406, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                var inputOnNewScene bool = this.GameGlobalsFactory.NewDisplaybleTime &gt; this.GameTickTimeDelayHelper.StartTime - 250; _ = inputOnNewScene
                if this.GameGlobalsFactory.NewCanvas {
                    this.LogUtil.PutF(fmt.Sprint(this.GdStrings.CANVAS_NEW) + this.ACTION_AS_STRING_22406, this, this.CommonStrings.PROCESS)
                } else if inputOnNewScene {
                    this.LogUtil.PutF(fmt.Sprint(this.GdStrings.SCENE_NEW) + this.ACTION_AS_STRING_22406, this, this.CommonStrings.PROCESS)
                } else {
                    this.LogUtil.PutF(this.ACTION_AS_STRING_22406, this, this.CommonStrings.PROCESS)
                    PathFindingThreadPool_GetInstance().Clear()
                    var abToGBUtil *ABToGBUtil = ABToGBUtil_GetInstance(); _ = abToGBUtil
                    var abCanvas IMyCanvas = func() IMyCanvas { value := any(abToGBUtil.AbCanvas); if value == nil { var zero IMyCanvas; return zero }; return value.(IMyCanvas) }(); _ = abCanvas
                    abCanvas.GetCustomCommandListener().CommandAction(GDGameCommandFactory_GetInstance().PHASE1_GD_LAYOUT, ProgressCanvasFactory_GetInstance())
                }
                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    // throws Exception
    func (this *GD22406GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD22406GDNode) ProcessGD(gameLayerArray []*GDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
                defer func() {
                    if recovered := recover(); recovered != nil {
                        e := Java_ToError(recovered)
                        _ = e
                this.LogUtil.Put(fmt.Sprint(this.CommonStrings.EXCEPTION_LABEL) + this.ACTION_AS_STRING_22406, this, this.CommonStrings.PROCESS, e)
                    }
                }()
                tryControl1, tryResult1 = 1, this.Process(); return
</xsl:text>
</xsl:template>

<xsl:template name="fragment85">
<xsl:text>                return
            }(); tryControl1 == 1 {
                return tryResult1
            }
            return true
    }
    

    func (this *GD22406GDNode) ProcessGDGameLayer(gameLayer *GDGameLayer, x int, y int) {
            var gdObject *GDObject = gameLayer.GdObject; _ = gdObject
            this.ProcessGDObject(gdObject, x, y)
    }
    

    func (this *GD22406GDNode) ProcessGDObject(gdObject *GDObject, x int, y int) {
            panic(errors.New(fmt.Sprint()))
    }

</xsl:text>
</xsl:template>
</xsl:stylesheet>
