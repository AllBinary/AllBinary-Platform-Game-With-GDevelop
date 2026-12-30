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
<xsl:variable name="node17119" select="number(substring(generate-id($conditions[1]),2)) - 65536"/>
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
<xsl:variable name="node17356" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="node17386" select="number(substring(generate-id($events[4]),2)) - 65536"/>
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17596" select="number(substring(generate-id($events[9]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment33"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify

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

//selectedNodeIdSet=1
type GD0BuiltIn0GDNodes struct {
    LogUtil *LogUtil
    CommonStrings *CommonStrings
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    GameGlobalsFactory *GameGlobalsFactory
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GdObjectsFactory *GD0GDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    ImageResources *GD0SpecialAnimationImageResources
    NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode
    NODE_17722 *GD17722GDNode
    NODE_17773 *GD17773GDNode
    NODE_17801 *GD17801GDNode
    NODE_17831 *GD17831GDNode
    NODE_17910 *GD17910GDNode
    NODE_18211 *GD18211GDNode
    NODE_18241 *GD18241GDNode
    NODE_18301 *GD18301GDNode
    NODE_18551 *GD18551GDNode
    NODE_18610 *GD18610GDNode
    NODE_18701 *GD18701GDNode
    NODE_18711 *GD18711GDNode
    NODE_18770 *GD18770GDNode
    NODE_18890 *GD18890GDNode
    NODE_18970 *GD18970GDNode
    NODE_19072 *GD19072GDNode
    NODE_19652 *GD19652GDNode
    NODE_19743 *GD19743GDNode
    NODE_19810 *GD19810GDNode
    NODE_19883 *GD19883GDNode
    NODE_20030 *GD20030GDNode
    NODE_20121 *GD20121GDNode
    NODE_20144 *GD20144GDNode
    NODE_20354 *GD20354GDNode
    NODE_20432 *GD20432GDNode
    NODE_20520 *GD20520GDNode
    NODE_20543 *GD20543GDNode
    NODE_20603 *GD20603GDNode
    NODE_20722 *GD20722GDNode
    NODE_20744 *GD20744GDNode
    NODE_20991 *GD20991GDNode
    NODE_21014 *GD21014GDNode
    NODE_21072 *GD21072GDNode
    NODE_21142 *GD21142GDNode
    NODE_21172 *GD21172GDNode
    NODE_21241 *GD21241GDNode
}

var GD0BuiltIn0GDNodes_Instance any 

func (this *GD0BuiltIn0GDNodes) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
    this.Globals = GD0SpecialAnimationGlobals_GetInstance()
    this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
    this.NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode(this)
    this.NODE_17722 = NewGD17722GDNode(this)
    this.NODE_17773 = NewGD17773GDNode(this)
    this.NODE_17801 = NewGD17801GDNode(this)
    this.NODE_17831 = NewGD17831GDNode(this)
    this.NODE_17910 = NewGD17910GDNode(this)
    this.NODE_18211 = NewGD18211GDNode(this)
    this.NODE_18241 = NewGD18241GDNode(this)
    this.NODE_18301 = NewGD18301GDNode(this)
    this.NODE_18551 = NewGD18551GDNode(this)
    this.NODE_18610 = NewGD18610GDNode(this)
    this.NODE_18701 = NewGD18701GDNode(this)
    this.NODE_18711 = NewGD18711GDNode(this)
    this.NODE_18770 = NewGD18770GDNode(this)
    this.NODE_18890 = NewGD18890GDNode(this)
    this.NODE_18970 = NewGD18970GDNode(this)
    this.NODE_19072 = NewGD19072GDNode(this)
    this.NODE_19652 = NewGD19652GDNode(this)
    this.NODE_19743 = NewGD19743GDNode(this)
    this.NODE_19810 = NewGD19810GDNode(this)
    this.NODE_19883 = NewGD19883GDNode(this)
    this.NODE_20030 = NewGD20030GDNode(this)
    this.NODE_20121 = NewGD20121GDNode(this)
    this.NODE_20144 = NewGD20144GDNode(this)
    this.NODE_20354 = NewGD20354GDNode(this)
    this.NODE_20432 = NewGD20432GDNode(this)
    this.NODE_20520 = NewGD20520GDNode(this)
    this.NODE_20543 = NewGD20543GDNode(this)
    this.NODE_20603 = NewGD20603GDNode(this)
    this.NODE_20722 = NewGD20722GDNode(this)
    this.NODE_20744 = NewGD20744GDNode(this)
    this.NODE_20991 = NewGD20991GDNode(this)
    this.NODE_21014 = NewGD21014GDNode(this)
    this.NODE_21072 = NewGD21072GDNode(this)
    this.NODE_21142 = NewGD21142GDNode(this)
    this.NODE_21172 = NewGD21172GDNode(this)
    this.NODE_21241 = NewGD21241GDNode(this)
}


func GD0BuiltIn0GDNodes_GetInstance() *GD0BuiltIn0GDNodes {
GD0BuiltIn0GDNodes_EnsureInitialized()

        if (*GD0BuiltIn0GDNodes_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0BuiltIn0GDNodes_Instance_Access()) = NewGD0BuiltIn0GDNodes()
        }
        return func() *GD0BuiltIn0GDNodes { value := any((*GD0BuiltIn0GDNodes_Instance_Access())); if value == nil { var zero *GD0BuiltIn0GDNodes; return zero }; return value.(*GD0BuiltIn0GDNodes) }()
}


func NewGD0BuiltIn0GDNodes() *GD0BuiltIn0GDNodes {
javaObject := new(GD0BuiltIn0GDNodes)
 return JavaInit_NewGD0BuiltIn0GDNodes(javaObject, javaObject) }
func JavaInit_NewGD0BuiltIn0GDNodes(this *GD0BuiltIn0GDNodes, javaSelf any) *GD0BuiltIn0GDNodes {
GD0BuiltIn0GDNodes_EnsureInitialized()

    
    this.initFields()
    return this
}

//BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node17091"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17091"/><xsl:text> = "Event - nodeId=N82627 - </xsl:text><xsl:value-of select="$node17091"/><xsl:text> position=1 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode(outer *GD0BuiltIn0GDNodes) *GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode {
javaObject := new(GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode)
 return JavaInit_NewGD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode(this *GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, </xsl:text><xsl:value-of select="$node17091"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            return true
    }

// Java overloads of GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode.processReleased
func (this *GD</xsl:text><xsl:value-of select="$node17091"/><xsl:text>GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17114"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17114"/><xsl:text> = "Event - nodeId=N82650 - </xsl:text><xsl:value-of select="$node17114"/><xsl:text> position=2 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>}
    

    func NewGD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode(outer *GD0BuiltIn0GDNodes) *GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode {
javaObject := new(GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode)
 return JavaInit_NewGD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode(this *GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, </xsl:text><xsl:value-of select="$node17114"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17688].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17831].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17956].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18127].Process()
            }
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17688].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17831].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17956].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18127].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17688].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17831].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17956].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18127].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17688].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17831].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17956].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18127].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17119"/><xsl:text>].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17688].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17831].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17956].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18127].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode.processReleased
func (this *GD</xsl:text><xsl:value-of select="$node17114"/><xsl:text>GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17461"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17461"/><xsl:text> = "Event - nodeId=N82997 - </xsl:text><xsl:value-of select="$node17461"/><xsl:text> position=4 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode(outer *GD0BuiltIn0GDNodes) *GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode {
javaObject := new(GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode)
 return JavaInit_NewGD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode(this *GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, </xsl:text><xsl:value-of select="$node17461"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gdGameLayerList IBasicArrayList = this.Globals.RightGDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            var gdGameLayerList IBasicArrayList = this.Globals.RightGDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17461"/><xsl:text>GDNode) ProcessList(gdGameLayerList IBasicArrayList) {
gdGameLayerList = JavaDesktopDynamic(gdGameLayerList)

            var RightGDGameLayer IGDGameLayer; _ = RightGDGameLayer
            var index int = 0; _ = index
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            for index &lt; gdGameLayerList.Size() {
                var initialSize int = gdGameLayerList.Size(); _ = initialSize
                RightGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
                this.GameGlobals.TempGameLayerArray[11] = RightGDGameLayer
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>].ProcessGD(this.GameGlobals.TempGameLayerArray)
                if initialSize &gt; gdGameLayerList.Size() {
                    index--
                }
                index++
            }
    }

//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17551"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17551"/><xsl:text> = "Event - nodeId=N83087 - </xsl:text><xsl:value-of select="$node17551"/><xsl:text> position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode(outer *GD0BuiltIn0GDNodes) *GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode {
javaObject := new(GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode)
 return JavaInit_NewGD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode(this *GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, </xsl:text><xsl:value-of select="$node17551"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gdGameLayerList IBasicArrayList = this.Globals.ShipGDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            var gdGameLayerList IBasicArrayList = this.Globals.ShipGDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17551"/><xsl:text>GDNode) ProcessList(gdGameLayerList IBasicArrayList) {
gdGameLayerList = JavaDesktopDynamic(gdGameLayerList)

            var ShipGDGameLayer IGDGameLayer; _ = ShipGDGameLayer
            var index int = 0; _ = index
            for index &lt; gdGameLayerList.Size() {
                var initialSize int = gdGameLayerList.Size(); _ = initialSize
                ShipGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
                this.GameGlobals.TempGameLayerArray[7] = ShipGDGameLayer
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>].ProcessGD(this.GameGlobals.TempGameLayerArray)
                if initialSize &gt; gdGameLayerList.Size() {
                    index--
                }
                index++
            }
    }

//BuiltinCommonInstructions::ForEach - //nodeId=17722 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD17722GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_17722 string
}


func (this *GD17722GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_17722 = "Event - nodeId=N83258 - 17722 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable="
}
    

    func NewGD17722GDNode(outer *GD0BuiltIn0GDNodes) *GD17722GDNode {
javaObject := new(GD17722GDNode)
 return JavaInit_NewGD17722GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD17722GDNode(this *GD17722GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD17722GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 17722)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD17722GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gdGameLayerList IBasicArrayList = this.Globals.BackgroundGDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD17722GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD17722GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            var gdGameLayerList IBasicArrayList = this.Globals.BackgroundGDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD17722GDNode) ProcessList(gdGameLayerList IBasicArrayList) {
gdGameLayerList = JavaDesktopDynamic(gdGameLayerList)

            var BackgroundGDGameLayer IGDGameLayer; _ = BackgroundGDGameLayer
            var index int = 0; _ = index
            for index &lt; gdGameLayerList.Size() {
                var initialSize int = gdGameLayerList.Size(); _ = initialSize
                BackgroundGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
                this.GameGlobals.TempGameLayerArray[8] = BackgroundGDGameLayer
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17727].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17748].ProcessGD(this.GameGlobals.TempGameLayerArray)
                if initialSize &gt; gdGameLayerList.Size() {
                    index--
                }
                index++
            }
    }

//BuiltinCommonInstructions::ForEach - //nodeId=17773 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD17773GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_17773 string
}


func (this *GD17773GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_17773 = "Event - nodeId=N83309 - 17773 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable="
}
    

    func NewGD17773GDNode(outer *GD0BuiltIn0GDNodes) *GD17773GDNode {
javaObject := new(GD17773GDNode)
 return JavaInit_NewGD17773GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD17773GDNode(this *GD17773GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD17773GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 17773)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD17773GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gdGameLayerList IBasicArrayList = this.Globals.BaseGDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD17773GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD17773GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            var gdGameLayerList IBasicArrayList = this.Globals.BaseGDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD17773GDNode) ProcessList(gdGameLayerList IBasicArrayList) {
gdGameLayerList = JavaDesktopDynamic(gdGameLayerList)

            var BaseGDGameLayer IGDGameLayer; _ = BaseGDGameLayer
            var index int = 0; _ = index
            for index &lt; gdGameLayerList.Size() {
                var initialSize int = gdGameLayerList.Size(); _ = initialSize
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                BaseGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
                this.GameGlobals.TempGameLayerArray[19] = BaseGDGameLayer
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17778].ProcessGD(this.GameGlobals.TempGameLayerArray)
                if initialSize &gt; gdGameLayerList.Size() {
                    index--
                }
                index++
            }
    }

//BuiltinCommonInstructions::Comment - //nodeId=17801 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD17801GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
}


func (this *GD17801GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
}
    

    func NewGD17801GDNode(outer *GD0BuiltIn0GDNodes) *GD17801GDNode {
javaObject := new(GD17801GDNode)
 return JavaInit_NewGD17801GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD17801GDNode(this *GD17801GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD17801GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 17801)
            this.initFields()
        return this
    }

//BuiltinCommonInstructions::Standard - //nodeId=17831 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD17831GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_17831 string
}


func (this *GD17831GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_17831 = "Event - nodeId=N83367 - 17831 position=12 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD17831GDNode(outer *GD0BuiltIn0GDNodes) *GD17831GDNode {
javaObject := new(GD17831GDNode)
 return JavaInit_NewGD17831GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD17831GDNode(this *GD17831GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD17831GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 17831)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD17831GDNode) Process() bool {
            this.GDNode.ProcessStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17859].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17910].Process()
            return true
    }
    

    // throws Exception
    func (this *GD17831GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>].ProcessIndex(index3)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17859].ProcessIndex(index3)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17910].ProcessIndex(index3)
            return true
    }
    

    // throws Exception
    func (this *GD17831GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17859].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17910].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            return true
    }
    

    // throws Exception
    func (this *GD17831GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>].ProcessGD(gameLayerArray)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17859].ProcessGD(gameLayerArray)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17910].ProcessGD(gameLayerArray)
            return true
    }
    

    // throws Exception
    func (this *GD17831GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>].ProcessReleased()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17859].ProcessReleased()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17910].ProcessReleased()
            return false
    }

// Java overloads of GD17831GDNode.processReleased
func (this *GD17831GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::ForEach - //nodeId=17910 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD17910GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_17910 string
}


func (this *GD17910GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_17910 = "Event - nodeId=N83446 - 17910 position=2 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable="
}
    

    func NewGD17910GDNode(outer *GD0BuiltIn0GDNodes) *GD17910GDNode {
javaObject := new(GD17910GDNode)
 return JavaInit_NewGD17910GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD17910GDNode(this *GD17910GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD17910GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 17910)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD17910GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gdGameLayerList IBasicArrayList = this.Globals.BaseGDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD17910GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD17910GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            var gdGameLayerList IBasicArrayList = this.Globals.BaseGDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD17910GDNode) ProcessList(gdGameLayerList IBasicArrayList) {
gdGameLayerList = JavaDesktopDynamic(gdGameLayerList)

            var BaseGDGameLayer IGDGameLayer; _ = BaseGDGameLayer
            var index int = 0; _ = index
            for index &lt; gdGameLayerList.Size() {
                var initialSize int = gdGameLayerList.Size(); _ = initialSize
                BaseGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
                this.GameGlobals.TempGameLayerArray[19] = BaseGDGameLayer
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17915].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17933].ProcessGD(this.GameGlobals.TempGameLayerArray)
                if initialSize &gt; gdGameLayerList.Size() {
                    index--
                }
                index++
            }
    }

//BuiltinCommonInstructions::Comment - //nodeId=18211 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD18211GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
}


func (this *GD18211GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
}
    

    func NewGD18211GDNode(outer *GD0BuiltIn0GDNodes) *GD18211GDNode {
javaObject := new(GD18211GDNode)
 return JavaInit_NewGD18211GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD18211GDNode(this *GD18211GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD18211GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 18211)
            this.initFields()
        return this
    }

//BuiltinCommonInstructions::Standard - //nodeId=18241 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD18241GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_18241 string
}


func (this *GD18241GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_18241 = "Event - nodeId=N83777 - 18241 position=5 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>}
    

    func NewGD18241GDNode(outer *GD0BuiltIn0GDNodes) *GD18241GDNode {
javaObject := new(GD18241GDNode)
 return JavaInit_NewGD18241GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD18241GDNode(this *GD18241GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD18241GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 18241)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18241GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18246].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18264].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18282].Process()
            }
            return true
    }
    

    // throws Exception
    func (this *GD18241GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18246].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18264].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18282].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD18241GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18246].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18264].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18282].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD18241GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18246].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18264].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18282].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD18241GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18246].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18264].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18282].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD18241GDNode.processReleased
func (this *GD18241GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=18301 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD18301GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_18301 string
}


func (this *GD18301GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_18301 = "Event - nodeId=N83837 - 18301 position=6 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD18301GDNode(outer *GD0BuiltIn0GDNodes) *GD18301GDNode {
javaObject := new(GD18301GDNode)
 return JavaInit_NewGD18301GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD18301GDNode(this *GD18301GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD18301GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 18301)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18301GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18306].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18324].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18338].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18350].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18362].Process()
            }
            return true
    }
    

    // throws Exception
    func (this *GD18301GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18306].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18324].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18338].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18350].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18362].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD18301GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18306].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18324].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18338].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18350].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18362].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD18301GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18306].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18324].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18338].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18350].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18362].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD18301GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18306].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18324].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18338].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18350].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18362].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD18301GDNode.processReleased
func (this *GD18301GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::ForEach - //nodeId=18551 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD18551GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_18551 string
}


func (this *GD18551GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_18551 = "Event - nodeId=N84087 - 18551 position=2 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="
}
    

    func NewGD18551GDNode(outer *GD0BuiltIn0GDNodes) *GD18551GDNode {
javaObject := new(GD18551GDNode)
 return JavaInit_NewGD18551GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD18551GDNode(this *GD18551GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD18551GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 18551)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18551GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gdGameLayerList IBasicArrayList = this.Globals.Invader2GDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD18551GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18551GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            var gdGameLayerList IBasicArrayList = this.Globals.Invader2GDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD18551GDNode) ProcessList(gdGameLayerList IBasicArrayList) {
gdGameLayerList = JavaDesktopDynamic(gdGameLayerList)

            var Invader2GDGameLayer IGDGameLayer; _ = Invader2GDGameLayer
            var index int = 0; _ = index
            for index &lt; gdGameLayerList.Size() {
                var initialSize int = gdGameLayerList.Size(); _ = initialSize
                Invader2GDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>                this.GameGlobals.TempGameLayerArray[5] = Invader2GDGameLayer
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18574].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18592].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18610].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18701].ProcessGD(this.GameGlobals.TempGameLayerArray)
                if initialSize &gt; gdGameLayerList.Size() {
                    index--
                }
                index++
            }
    }

//BuiltinCommonInstructions::Standard - //nodeId=18610 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD18610GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_18610 string
}


func (this *GD18610GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_18610 = "Event - nodeId=N84146 - 18610 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD18610GDNode(outer *GD0BuiltIn0GDNodes) *GD18610GDNode {
javaObject := new(GD18610GDNode)
 return JavaInit_NewGD18610GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD18610GDNode(this *GD18610GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD18610GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 18610)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18610GDNode) Process() bool {
            this.GDNode.ProcessStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18615].Process()
            return true
    }
    

    // throws Exception
    func (this *GD18610GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18615].ProcessIndex(index3)
            return true
    }
    

    // throws Exception
    func (this *GD18610GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18615].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            return true
    }
    

    // throws Exception
    func (this *GD18610GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18615].ProcessGD(gameLayerArray)
            return true
    }
    

    // throws Exception
    func (this *GD18610GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18615].ProcessReleased()
            return false
    }

// Java overloads of GD18610GDNode.processReleased
func (this *GD18610GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=18701 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD18701GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_18701 string
}


func (this *GD18701GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_18701 = "Event - nodeId=N84237 - 18701 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD18701GDNode(outer *GD0BuiltIn0GDNodes) *GD18701GDNode {
javaObject := new(GD18701GDNode)
 return JavaInit_NewGD18701GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD18701GDNode(this *GD18701GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD18701GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 18701)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18701GDNode) Process() bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD18701GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD18701GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return true
    }
    

    // throws Exception
    func (this *GD18701GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            return true
    }
    

    // throws Exception
    func (this *GD18701GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            return false
    }

// Java overloads of GD18701GDNode.processReleased
func (this *GD18701GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::ForEach - //nodeId=18711 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD18711GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_18711 string
}


func (this *GD18711GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_18711 = "Event - nodeId=N84247 - 18711 position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="
}
    

    func NewGD18711GDNode(outer *GD0BuiltIn0GDNodes) *GD18711GDNode {
javaObject := new(GD18711GDNode)
 return JavaInit_NewGD18711GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD18711GDNode(this *GD18711GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD18711GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 18711)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18711GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gdGameLayerList IBasicArrayList = this.Globals.Invader3GDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD18711GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18711GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            var gdGameLayerList IBasicArrayList = this.Globals.Invader3GDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD18711GDNode) ProcessList(gdGameLayerList IBasicArrayList) {
gdGameLayerList = JavaDesktopDynamic(gdGameLayerList)

            var Invader3GDGameLayer IGDGameLayer; _ = Invader3GDGameLayer
            var index int = 0; _ = index
            for index &lt; gdGameLayerList.Size() {
                var initialSize int = gdGameLayerList.Size(); _ = initialSize
                Invader3GDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
                this.GameGlobals.TempGameLayerArray[6] = Invader3GDGameLayer
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18716].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18734].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18752].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18770].ProcessGD(this.GameGlobals.TempGameLayerArray)
                if initialSize &gt; gdGameLayerList.Size() {
                    index--
                }
                index++
            }
    }

//BuiltinCommonInstructions::Standard - //nodeId=18770 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD18770GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_18770 string
}


func (this *GD18770GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_18770 = "Event - nodeId=N84306 - 18770 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD18770GDNode(outer *GD0BuiltIn0GDNodes) *GD18770GDNode {
javaObject := new(GD18770GDNode)
 return JavaInit_NewGD18770GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD18770GDNode(this *GD18770GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD18770GDNode {
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 18770)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18770GDNode) Process() bool {
            this.GDNode.ProcessStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18775].Process()
            return true
    }
    

    // throws Exception
    func (this *GD18770GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18775].ProcessIndex(index3)
            return true
    }
    

    // throws Exception
    func (this *GD18770GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18775].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            return true
    }
    

    // throws Exception
    func (this *GD18770GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18775].ProcessGD(gameLayerArray)
            return true
    }
    

    // throws Exception
    func (this *GD18770GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18775].ProcessReleased()
            return false
    }

// Java overloads of GD18770GDNode.processReleased
func (this *GD18770GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=18890 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD18890GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_18890 string
}


func (this *GD18890GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_18890 = "Event - nodeId=N84426 - 18890 position=4 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD18890GDNode(outer *GD0BuiltIn0GDNodes) *GD18890GDNode {
javaObject := new(GD18890GDNode)
 return JavaInit_NewGD18890GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD18890GDNode(this *GD18890GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD18890GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 18890)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18890GDNode) Process() bool {
            this.GDNode.ProcessStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18895].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18909].Process()
            return true
    }
    

    // throws Exception
    func (this *GD18890GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18895].ProcessIndex(index3)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18909].ProcessIndex(index3)
            return true
    }
    

    // throws Exception
    func (this *GD18890GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18895].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18909].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            return true
    }
    

    // throws Exception
    func (this *GD18890GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18895].ProcessGD(gameLayerArray)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18909].ProcessGD(gameLayerArray)
            return true
    }
    

    // throws Exception
    func (this *GD18890GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18895].ProcessReleased()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18909].ProcessReleased()
            return false
    }

// Java overloads of GD18890GDNode.processReleased
func (this *GD18890GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=18970 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD18970GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_18970 string
}


func (this *GD18970GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_18970 = "Event - nodeId=N84506 - 18970 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD18970GDNode(outer *GD0BuiltIn0GDNodes) *GD18970GDNode {
javaObject := new(GD18970GDNode)
 return JavaInit_NewGD18970GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD18970GDNode(this *GD18970GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD18970GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 18970)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18970GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18975].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18993].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19011].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19029].Process()
            }
            return true
    }
    

    // throws Exception
    func (this *GD18970GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18975].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18993].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19011].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19029].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD18970GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18975].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18993].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19011].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19029].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD18970GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18975].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18993].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19011].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19029].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD18970GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18975].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18993].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19011].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19029].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD18970GDNode.processReleased
func (this *GD18970GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=19072 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD19072GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_19072 string
}


func (this *GD19072GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_19072 = "Event - nodeId=N84608 - 19072 position=2 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD19072GDNode(outer *GD0BuiltIn0GDNodes) *GD19072GDNode {
javaObject := new(GD19072GDNode)
 return JavaInit_NewGD19072GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD19072GDNode(this *GD19072GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD19072GDNode {
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 19072)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19072GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19077].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19095].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19113].Process()
            }
            return true
    }
    

    // throws Exception
    func (this *GD19072GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19077].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19095].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19113].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19072GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19077].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19095].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19113].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19072GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19077].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19095].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19113].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19072GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19077].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19095].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19113].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD19072GDNode.processReleased
func (this *GD19072GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=19652 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD19652GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_19652 string
}


func (this *GD19652GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_19652 = "Event - nodeId=N85188 - 19652 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD19652GDNode(outer *GD0BuiltIn0GDNodes) *GD19652GDNode {
javaObject := new(GD19652GDNode)
 return JavaInit_NewGD19652GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD19652GDNode(this *GD19652GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD19652GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 19652)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19652GDNode) Process() bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD19652GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD19652GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19657].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19676].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19652GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19657].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19676].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19652GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19657].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19676].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD19652GDNode.processReleased
func (this *GD19652GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=19743 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD19743GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_19743 string
}


func (this *GD19743GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_19743 = "Event - nodeId=N85279 - 19743 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD19743GDNode(outer *GD0BuiltIn0GDNodes) *GD19743GDNode {
javaObject := new(GD19743GDNode)
 return JavaInit_NewGD19743GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD19743GDNode(this *GD19743GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD19743GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 19743)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19743GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19748].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>].Process()
            }
            return true
    }
    

    // throws Exception
    func (this *GD19743GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19748].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19743GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19748].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19743GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19748].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19743GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19748].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD19743GDNode.processReleased
func (this *GD19743GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=19810 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD19810GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_19810 string
}


func (this *GD19810GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_19810 = "Event - nodeId=N85346 - 19810 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD19810GDNode(outer *GD0BuiltIn0GDNodes) *GD19810GDNode {
javaObject := new(GD19810GDNode)
 return JavaInit_NewGD19810GDNode(javaObject, javaObject, outer) }
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>func JavaInit_NewGD19810GDNode(this *GD19810GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD19810GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 19810)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19810GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19815].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19833].ProcessCreate()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19855].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19833].ProcessEnd()
            }
            return true
    }
    

    // throws Exception
    func (this *GD19810GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19815].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19833].ProcessCreate()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19855].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19833].ProcessEnd()
            }
            return true
    }
    

    // throws Exception
    func (this *GD19810GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19815].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19833].ProcessCreate()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19855].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19833].ProcessEnd()
            }
            return true
    }
    

    // throws Exception
    func (this *GD19810GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19815].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19833].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19855].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19833].ProcessEnd()
            }
            return true
    }
    

    // throws Exception
    func (this *GD19810GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19815].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19855].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19833].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD19810GDNode.processReleased
func (this *GD19810GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Group - //nodeId=19883 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD19883GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_19883 string
}


func (this *GD19883GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_19883 = "Event - nodeId=N85419 - 19883 position=16 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
}
    

    func NewGD19883GDNode(outer *GD0BuiltIn0GDNodes) *GD19883GDNode {
javaObject := new(GD19883GDNode)
 return JavaInit_NewGD19883GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD19883GDNode(this *GD19883GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD19883GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 19883)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19883GDNode) Process() bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD19883GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD19883GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return true
    }
    

    // throws Exception
    func (this *GD19883GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            return true
    }
    

    // throws Exception
    func (this *GD19883GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            return true
    }

// Java overloads of GD19883GDNode.processReleased
func (this *GD19883GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=20030 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD20030GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_20030 string
}


func (this *GD20030GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_20030 = "Event - nodeId=N85566 - 20030 position=19 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD20030GDNode(outer *GD0BuiltIn0GDNodes) *GD20030GDNode {
javaObject := new(GD20030GDNode)
 return JavaInit_NewGD20030GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD20030GDNode(this *GD20030GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD20030GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 20030)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20030GDNode) Process() bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD20030GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD20030GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20035].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20049].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20030GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20035].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20049].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20030GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20035].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20049].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD20030GDNode.processReleased
func (this *GD20030GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Group - //nodeId=20121 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD20121GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_20121 string
}


func (this *GD20121GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_20121 = "Event - nodeId=N85657 - 20121 position=20 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
}
    

    func NewGD20121GDNode(outer *GD0BuiltIn0GDNodes) *GD20121GDNode {
javaObject := new(GD20121GDNode)
 return JavaInit_NewGD20121GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD20121GDNode(this *GD20121GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD20121GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 20121)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20121GDNode) Process() bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD20121GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD20121GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return true
    }
    

    // throws Exception
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>    func (this *GD20121GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            return true
    }
    

    // throws Exception
    func (this *GD20121GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            return true
    }

// Java overloads of GD20121GDNode.processReleased
func (this *GD20121GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=20144 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD20144GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_20144 string
}


func (this *GD20144GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_20144 = "Event - nodeId=N85680 - 20144 position=21 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD20144GDNode(outer *GD0BuiltIn0GDNodes) *GD20144GDNode {
javaObject := new(GD20144GDNode)
 return JavaInit_NewGD20144GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD20144GDNode(this *GD20144GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD20144GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 20144)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20144GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20149].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20168].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20182].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20196].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20232].ProcessGD(this.GameGlobals.TempGameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20144GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20149].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20168].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20182].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20196].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20232].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20144GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20149].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20168].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20182].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20196].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20232].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20144GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20149].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20168].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20182].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20196].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20232].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20144GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20149].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20168].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20182].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20196].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20232].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD20144GDNode.processReleased
func (this *GD20144GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=20354 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD20354GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_20354 string
}


func (this *GD20354GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_20354 = "Event - nodeId=N85890 - 20354 position=23 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD20354GDNode(outer *GD0BuiltIn0GDNodes) *GD20354GDNode {
javaObject := new(GD20354GDNode)
 return JavaInit_NewGD20354GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD20354GDNode(this *GD20354GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD20354GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 20354)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20354GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20359].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20378].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20392].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20406].ProcessGD(this.GameGlobals.TempGameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20354GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20359].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20378].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20392].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20406].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20354GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20359].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20378].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20392].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20406].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20354GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20359].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20378].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20392].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20406].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20354GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20359].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20378].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20392].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20406].ProcessReleased()
                return true
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>            }
            return false
    }

// Java overloads of GD20354GDNode.processReleased
func (this *GD20354GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::ForEach - //nodeId=20432 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD20432GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_20432 string
}


func (this *GD20432GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_20432 = "Event - nodeId=N85968 - 20432 position=24 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable="
}
    

    func NewGD20432GDNode(outer *GD0BuiltIn0GDNodes) *GD20432GDNode {
javaObject := new(GD20432GDNode)
 return JavaInit_NewGD20432GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD20432GDNode(this *GD20432GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD20432GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 20432)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20432GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gdGameLayerList IBasicArrayList = this.Globals.BulletGDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD20432GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20432GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            var gdGameLayerList IBasicArrayList = this.Globals.BulletGDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD20432GDNode) ProcessList(gdGameLayerList IBasicArrayList) {
gdGameLayerList = JavaDesktopDynamic(gdGameLayerList)

            var BulletGDGameLayer IGDGameLayer; _ = BulletGDGameLayer
            var index int = 0; _ = index
            for index &lt; gdGameLayerList.Size() {
                var initialSize int = gdGameLayerList.Size(); _ = initialSize
                BulletGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
                this.GameGlobals.TempGameLayerArray[9] = BulletGDGameLayer
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20437].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20455].ProcessGD(this.GameGlobals.TempGameLayerArray)
                if initialSize &gt; gdGameLayerList.Size() {
                    index--
                }
                index++
            }
    }

//BuiltinCommonInstructions::ForEach - //nodeId=20520 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD20520GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_20520 string
}


func (this *GD20520GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_20520 = "Event - nodeId=N86056 - 20520 position=26 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable="
}
    

    func NewGD20520GDNode(outer *GD0BuiltIn0GDNodes) *GD20520GDNode {
javaObject := new(GD20520GDNode)
 return JavaInit_NewGD20520GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD20520GDNode(this *GD20520GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD20520GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 20520)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20520GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gdGameLayerList IBasicArrayList = this.Globals.BombGDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD20520GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20520GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            var gdGameLayerList IBasicArrayList = this.Globals.BombGDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD20520GDNode) ProcessList(gdGameLayerList IBasicArrayList) {
gdGameLayerList = JavaDesktopDynamic(gdGameLayerList)

            var BombGDGameLayer IGDGameLayer; _ = BombGDGameLayer
            var index int = 0; _ = index
            for index &lt; gdGameLayerList.Size() {
                var initialSize int = gdGameLayerList.Size(); _ = initialSize
                BombGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
                this.GameGlobals.TempGameLayerArray[16] = BombGDGameLayer
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20525].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20543].ProcessGD(this.GameGlobals.TempGameLayerArray)
                if initialSize &gt; gdGameLayerList.Size() {
                    index--
                }
                index++
            }
    }

//BuiltinCommonInstructions::Standard - //nodeId=20543 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD20543GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_20543 string
}


func (this *GD20543GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_20543 = "Event - nodeId=N86079 - 20543 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD20543GDNode(outer *GD0BuiltIn0GDNodes) *GD20543GDNode {
javaObject := new(GD20543GDNode)
 return JavaInit_NewGD20543GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD20543GDNode(this *GD20543GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD20543GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 20543)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20543GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20548].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20566].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20580].Process()
            }
            return true
    }
    

    // throws Exception
    func (this *GD20543GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20548].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20566].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20580].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20543GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20548].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20566].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20580].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20543GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20548].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20566].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20580].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20543GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20548].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20566].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20580].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD20543GDNode.processReleased
func (this *GD20543GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=20603 - //BuiltinCommonInstructions - //Event - //repeatExpression=
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>type GD20603GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_20603 string
}


func (this *GD20603GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_20603 = "Event - nodeId=N86139 - 20603 position=27 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD20603GDNode(outer *GD0BuiltIn0GDNodes) *GD20603GDNode {
javaObject := new(GD20603GDNode)
 return JavaInit_NewGD20603GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD20603GDNode(this *GD20603GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD20603GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 20603)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20603GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20608].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20627].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20641].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20655].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20673].ProcessGD(this.GameGlobals.TempGameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20603GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20608].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20627].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20641].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20655].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20673].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20603GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20608].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20627].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20641].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20655].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20673].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20603GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20608].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20627].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20641].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20655].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20673].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20603GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20608].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20627].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20641].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20655].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20673].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD20603GDNode.processReleased
func (this *GD20603GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=20722 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD20722GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_20722 string
}


func (this *GD20722GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_20722 = "Event - nodeId=N86258 - 20722 position=29 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD20722GDNode(outer *GD0BuiltIn0GDNodes) *GD20722GDNode {
javaObject := new(GD20722GDNode)
 return JavaInit_NewGD20722GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD20722GDNode(this *GD20722GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD20722GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 20722)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20722GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20727].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20744].Process()
            }
            return true
    }
    

    // throws Exception
    func (this *GD20722GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20727].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20744].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20722GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20727].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20744].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20722GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20727].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20744].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20722GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20727].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20744].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD20722GDNode.processReleased
func (this *GD20722GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=20744 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD20744GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_20744 string
}


func (this *GD20744GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_20744 = "Event - nodeId=N86280 - 20744 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD20744GDNode(outer *GD0BuiltIn0GDNodes) *GD20744GDNode {
javaObject := new(GD20744GDNode)
 return JavaInit_NewGD20744GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD20744GDNode(this *GD20744GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD20744GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 20744)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20744GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20749].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20767].ProcessCreate()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20789].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20767].ProcessEnd()
            }
            return true
    }
    

    // throws Exception
    func (this *GD20744GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20749].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20767].ProcessCreate()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20789].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20767].ProcessEnd()
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>            }
            return true
    }
    

    // throws Exception
    func (this *GD20744GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20749].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20767].ProcessCreate()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20789].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20767].ProcessEnd()
            }
            return true
    }
    

    // throws Exception
    func (this *GD20744GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20749].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20767].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20789].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20767].ProcessEnd()
            }
            return true
    }
    

    // throws Exception
    func (this *GD20744GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20749].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20789].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20767].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD20744GDNode.processReleased
func (this *GD20744GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Group - //nodeId=20991 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD20991GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_20991 string
}


func (this *GD20991GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_20991 = "Event - nodeId=N86527 - 20991 position=32 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
}
    

    func NewGD20991GDNode(outer *GD0BuiltIn0GDNodes) *GD20991GDNode {
javaObject := new(GD20991GDNode)
 return JavaInit_NewGD20991GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD20991GDNode(this *GD20991GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD20991GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 20991)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20991GDNode) Process() bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD20991GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD20991GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return true
    }
    

    // throws Exception
    func (this *GD20991GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            return true
    }
    

    // throws Exception
    func (this *GD20991GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            return true
    }

// Java overloads of GD20991GDNode.processReleased
func (this *GD20991GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=21014 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD21014GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_21014 string
}


func (this *GD21014GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_21014 = "Event - nodeId=N86550 - 21014 position=33 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD21014GDNode(outer *GD0BuiltIn0GDNodes) *GD21014GDNode {
javaObject := new(GD21014GDNode)
 return JavaInit_NewGD21014GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD21014GDNode(this *GD21014GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD21014GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 21014)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD21014GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_21019].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_21037].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>].Process()
            }
            return true
    }
    

    // throws Exception
    func (this *GD21014GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_21019].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_21037].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD21014GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_21019].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_21037].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD21014GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_21019].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_21037].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD21014GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_21019].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_21037].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD21014GDNode.processReleased
func (this *GD21014GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Group - //nodeId=21072 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD21072GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_21072 string
}


func (this *GD21072GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_21072 = "Event - nodeId=N86608 - 21072 position=34 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
}
    

    func NewGD21072GDNode(outer *GD0BuiltIn0GDNodes) *GD21072GDNode {
javaObject := new(GD21072GDNode)
 return JavaInit_NewGD21072GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD21072GDNode(this *GD21072GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD21072GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 21072)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD21072GDNode) Process() bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD21072GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD21072GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return true
    }
    

    // throws Exception
    func (this *GD21072GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>            return true
    }
    

    // throws Exception
    func (this *GD21072GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            return true
    }

// Java overloads of GD21072GDNode.processReleased
func (this *GD21072GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Comment - //nodeId=21142 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD21142GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
}


func (this *GD21142GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
}
    

    func NewGD21142GDNode(outer *GD0BuiltIn0GDNodes) *GD21142GDNode {
javaObject := new(GD21142GDNode)
 return JavaInit_NewGD21142GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD21142GDNode(this *GD21142GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD21142GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 21142)
            this.initFields()
        return this
    }

//BuiltinCommonInstructions::Standard - //nodeId=21172 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD21172GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_21172 string
}


func (this *GD21172GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_21172 = "Event - nodeId=N86708 - 21172 position=38 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD21172GDNode(outer *GD0BuiltIn0GDNodes) *GD21172GDNode {
javaObject := new(GD21172GDNode)
 return JavaInit_NewGD21172GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD21172GDNode(this *GD21172GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD21172GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 21172)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD21172GDNode) Process() bool {
            this.GDNode.ProcessStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21177].Process()
            return true
    }
    

    // throws Exception
    func (this *GD21172GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21177].ProcessIndex(index3)
            return true
    }
    

    // throws Exception
    func (this *GD21172GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21177].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            return true
    }
    

    // throws Exception
    func (this *GD21172GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21177].ProcessGD(gameLayerArray)
            return true
    }
    

    // throws Exception
    func (this *GD21172GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21177].ProcessReleased()
            return false
    }

// Java overloads of GD21172GDNode.processReleased
func (this *GD21172GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Group - //nodeId=21241 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD21241GDNode struct {
    Outer *GD0BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_21241 string
}


func (this *GD21241GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_21241 = "Event - nodeId=N86777 - 21241 position=39 totalRecursions=0 type=BuiltinCommonInstructions::Group disable=true"
}
    

    func NewGD21241GDNode(outer *GD0BuiltIn0GDNodes) *GD21241GDNode {
javaObject := new(GD21241GDNode)
 return JavaInit_NewGD21241GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD21241GDNode(this *GD21241GDNode, javaSelf any, outer *GD0BuiltIn0GDNodes) *GD21241GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 21241)
            this.initFields()
        return this
    }


var GD0BuiltIn0GDNodes_classInit JavaClassInit
func GD0BuiltIn0GDNodes_EnsureInitialized() {
GD0BuiltIn0GDNodes_classInit.Ensure(func() {
GD0BuiltIn0GDNodes_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0BuiltIn0GDNodes_Instance_Access() *any { GD0BuiltIn0GDNodes_EnsureInitialized(); return &amp;GD0BuiltIn0GDNodes_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>// Generated Code Do Not Modify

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

//selectedNodeIdSet=7
type GD0BuiltIn1GDNodes struct {
    LogUtil *LogUtil
    CommonStrings *CommonStrings
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    GameGlobalsFactory *GameGlobalsFactory
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GdObjectsFactory *GD0GDObjectsFactory
    Globals *GD0SpecialAnimationGlobals
    ImageResources *GD0SpecialAnimationImageResources
    NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode
    NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode
    NODE_17658 *GD17658GDNode
    NODE_17688 *GD17688GDNode
    NODE_17859 *GD17859GDNode
    NODE_17956 *GD17956GDNode
    NODE_17979 *GD17979GDNode
    NODE_18127 *GD18127GDNode
    NODE_18188 *GD18188GDNode
    NODE_18375 *GD18375GDNode
    NODE_18397 *GD18397GDNode
    NODE_18456 *GD18456GDNode
    NODE_18935 *GD18935GDNode
    NODE_18965 *GD18965GDNode
    NODE_19029 *GD19029GDNode
    NODE_19136 *GD19136GDNode
    NODE_19166 *GD19166GDNode
    NODE_19206 *GD19206GDNode
    NODE_19236 *GD19236GDNode
    NODE_19296 *GD19296GDNode
    NODE_19356 *GD19356GDNode
    NODE_19416 *GD19416GDNode
    NODE_19476 *GD19476GDNode
    NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode
    NODE_19559 *GD19559GDNode
    NODE_19676 *GD19676GDNode
    NODE_19719 *GD19719GDNode
    NODE_19786 *GD19786GDNode
    NODE_19906 *GD19906GDNode
    NODE_19925 *GD19925GDNode
    NODE_19968 *GD19968GDNode
    NODE_19987 *GD19987GDNode
    NODE_20049 *GD20049GDNode
    NODE_20258 *GD20258GDNode
    NODE_20455 *GD20455GDNode
    NODE_20497 *GD20497GDNode
    NODE_20699 *GD20699GDNode
    NODE_20805 *GD20805GDNode
    NODE_20828 *GD20828GDNode
    NODE_20877 *GD20877GDNode
    NODE_21095 *GD21095GDNode
    NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> *GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode
    NODE_21267 *GD21267GDNode
}

var GD0BuiltIn1GDNodes_Instance any 

func (this *GD0BuiltIn1GDNodes) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
    this.Globals = GD0SpecialAnimationGlobals_GetInstance()
    this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
    this.NODE_</xsl:text><xsl:value-of select="$node17356"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17386"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17596"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode(this)
    this.NODE_17658 = NewGD17658GDNode(this)
    this.NODE_17688 = NewGD17688GDNode(this)
    this.NODE_17859 = NewGD17859GDNode(this)
    this.NODE_17956 = NewGD17956GDNode(this)
    this.NODE_17979 = NewGD17979GDNode(this)
    this.NODE_18127 = NewGD18127GDNode(this)
    this.NODE_18188 = NewGD18188GDNode(this)
    this.NODE_18375 = NewGD18375GDNode(this)
    this.NODE_18397 = NewGD18397GDNode(this)
    this.NODE_18456 = NewGD18456GDNode(this)
    this.NODE_18935 = NewGD18935GDNode(this)
    this.NODE_18965 = NewGD18965GDNode(this)
    this.NODE_19029 = NewGD19029GDNode(this)
    this.NODE_19136 = NewGD19136GDNode(this)
    this.NODE_19166 = NewGD19166GDNode(this)
    this.NODE_19206 = NewGD19206GDNode(this)
    this.NODE_19236 = NewGD19236GDNode(this)
    this.NODE_19296 = NewGD19296GDNode(this)
    this.NODE_19356 = NewGD19356GDNode(this)
    this.NODE_19416 = NewGD19416GDNode(this)
    this.NODE_19476 = NewGD19476GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode(this)
    this.NODE_19559 = NewGD19559GDNode(this)
    this.NODE_19676 = NewGD19676GDNode(this)
    this.NODE_19719 = NewGD19719GDNode(this)
    this.NODE_19786 = NewGD19786GDNode(this)
    this.NODE_19906 = NewGD19906GDNode(this)
    this.NODE_19925 = NewGD19925GDNode(this)
    this.NODE_19968 = NewGD19968GDNode(this)
    this.NODE_19987 = NewGD19987GDNode(this)
    this.NODE_20049 = NewGD20049GDNode(this)
    this.NODE_20258 = NewGD20258GDNode(this)
    this.NODE_20455 = NewGD20455GDNode(this)
    this.NODE_20497 = NewGD20497GDNode(this)
    this.NODE_20699 = NewGD20699GDNode(this)
    this.NODE_20805 = NewGD20805GDNode(this)
    this.NODE_20828 = NewGD20828GDNode(this)
    this.NODE_20877 = NewGD20877GDNode(this)
    this.NODE_21095 = NewGD21095GDNode(this)
    this.NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> = NewGD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode(this)
    this.NODE_21267 = NewGD21267GDNode(this)
}


func GD0BuiltIn1GDNodes_GetInstance() *GD0BuiltIn1GDNodes {
GD0BuiltIn1GDNodes_EnsureInitialized()

        if (*GD0BuiltIn1GDNodes_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0BuiltIn1GDNodes_Instance_Access()) = NewGD0BuiltIn1GDNodes()
        }
        return func() *GD0BuiltIn1GDNodes { value := any((*GD0BuiltIn1GDNodes_Instance_Access())); if value == nil { var zero *GD0BuiltIn1GDNodes; return zero }; return value.(*GD0BuiltIn1GDNodes) }()
}


func NewGD0BuiltIn1GDNodes() *GD0BuiltIn1GDNodes {
javaObject := new(GD0BuiltIn1GDNodes)
 return JavaInit_NewGD0BuiltIn1GDNodes(javaObject, javaObject) }
func JavaInit_NewGD0BuiltIn1GDNodes(this *GD0BuiltIn1GDNodes, javaSelf any) *GD0BuiltIn1GDNodes {
GD0BuiltIn1GDNodes_EnsureInitialized()

    
    this.initFields()
    return this
}

//BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17356"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
}


func (this *GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode(outer *GD0BuiltIn1GDNodes) *GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode {
javaObject := new(GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode)
 return JavaInit_NewGD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode(this *GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD</xsl:text><xsl:value-of select="$node17356"/><xsl:text>GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, </xsl:text><xsl:value-of select="$node17356"/><xsl:text>)
            this.initFields()
        return this
    }

//BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17386"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
}


func (this *GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode(outer *GD0BuiltIn1GDNodes) *GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode {
javaObject := new(GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode)
 return JavaInit_NewGD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode(this *GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD</xsl:text><xsl:value-of select="$node17386"/><xsl:text>GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, </xsl:text><xsl:value-of select="$node17386"/><xsl:text>)
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>            this.initFields()
        return this
    }

//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17416"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17416"/><xsl:text> = "Event - nodeId=N82952 - </xsl:text><xsl:value-of select="$node17416"/><xsl:text> position=3 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode(outer *GD0BuiltIn1GDNodes) *GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode {
javaObject := new(GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode)
 return JavaInit_NewGD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode(this *GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, </xsl:text><xsl:value-of select="$node17416"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gdGameLayerList IBasicArrayList = this.Globals.LeftGDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            var gdGameLayerList IBasicArrayList = this.Globals.LeftGDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17416"/><xsl:text>GDNode) ProcessList(gdGameLayerList IBasicArrayList) {
gdGameLayerList = JavaDesktopDynamic(gdGameLayerList)

            var LeftGDGameLayer IGDGameLayer; _ = LeftGDGameLayer
            var index int = 0; _ = index
            for index &lt; gdGameLayerList.Size() {
                var initialSize int = gdGameLayerList.Size(); _ = initialSize
                LeftGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
                this.GameGlobals.TempGameLayerArray[10] = LeftGDGameLayer
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>].ProcessGD(this.GameGlobals.TempGameLayerArray)
                if initialSize &gt; gdGameLayerList.Size() {
                    index--
                }
                index++
            }
    }

//BuiltinCommonInstructions::ForEach - //nodeId=</xsl:text><xsl:value-of select="$node17506"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17506"/><xsl:text> = "Event - nodeId=N83042 - </xsl:text><xsl:value-of select="$node17506"/><xsl:text> position=5 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode(outer *GD0BuiltIn1GDNodes) *GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode {
javaObject := new(GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode)
 return JavaInit_NewGD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode(this *GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, </xsl:text><xsl:value-of select="$node17506"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gdGameLayerList IBasicArrayList = this.Globals.FireGDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            var gdGameLayerList IBasicArrayList = this.Globals.FireGDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node17506"/><xsl:text>GDNode) ProcessList(gdGameLayerList IBasicArrayList) {
gdGameLayerList = JavaDesktopDynamic(gdGameLayerList)

            var FireGDGameLayer IGDGameLayer; _ = FireGDGameLayer
            var index int = 0; _ = index
            for index &lt; gdGameLayerList.Size() {
                var initialSize int = gdGameLayerList.Size(); _ = initialSize
                FireGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
                this.GameGlobals.TempGameLayerArray[12] = FireGDGameLayer
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>].ProcessGD(this.GameGlobals.TempGameLayerArray)
                if initialSize &gt; gdGameLayerList.Size() {
                    index--
                }
                index++
            }
    }

//BuiltinCommonInstructions::Comment - //nodeId=</xsl:text><xsl:value-of select="$node17596"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
}


func (this *GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode(outer *GD0BuiltIn1GDNodes) *GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode {
javaObject := new(GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode)
 return JavaInit_NewGD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode(this *GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD</xsl:text><xsl:value-of select="$node17596"/><xsl:text>GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, </xsl:text><xsl:value-of select="$node17596"/><xsl:text>)
            this.initFields()
        return this
    }

//BuiltinCommonInstructions::Standard - //nodeId=</xsl:text><xsl:value-of select="$node17626"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node17626"/><xsl:text> = "Event - nodeId=N83162 - </xsl:text><xsl:value-of select="$node17626"/><xsl:text> position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true"
}
    

    func NewGD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode(outer *GD0BuiltIn1GDNodes) *GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode {
javaObject := new(GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode)
 return JavaInit_NewGD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode(this *GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD</xsl:text><xsl:value-of select="$node17626"/><xsl:text>GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, </xsl:text><xsl:value-of select="$node17626"/><xsl:text>)
            this.initFields()
        return this
    }

//BuiltinCommonInstructions::Comment - //nodeId=17658 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD17658GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
}


func (this *GD17658GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
}
    

    func NewGD17658GDNode(outer *GD0BuiltIn1GDNodes) *GD17658GDNode {
javaObject := new(GD17658GDNode)
 return JavaInit_NewGD17658GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD17658GDNode(this *GD17658GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD17658GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 17658)
            this.initFields()
        return this
    }

//BuiltinCommonInstructions::Standard - //nodeId=17688 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD17688GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_17688 string
}


func (this *GD17688GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_17688 = "Event - nodeId=N83224 - 17688 position=10 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable=true"
}
    

    func NewGD17688GDNode(outer *GD0BuiltIn1GDNodes) *GD17688GDNode {
javaObject := new(GD17688GDNode)
 return JavaInit_NewGD17688GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD17688GDNode(this *GD17688GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD17688GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 17688)
            this.initFields()
        return this
    }

//BuiltinCommonInstructions::ForEach - //nodeId=17859 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD17859GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_17859 string
}


func (this *GD17859GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_17859 = "Event - nodeId=N83395 - 17859 position=1 totalRecursions=2 type=BuiltinCommonInstructions::ForEach disable="
}
    

    func NewGD17859GDNode(outer *GD0BuiltIn1GDNodes) *GD17859GDNode {
javaObject := new(GD17859GDNode)
 return JavaInit_NewGD17859GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD17859GDNode(this *GD17859GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD17859GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 17859)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD17859GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gdGameLayerList IBasicArrayList = this.Globals.BackgroundGDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD17859GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD17859GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            var gdGameLayerList IBasicArrayList = this.Globals.BackgroundGDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD17859GDNode) ProcessList(gdGameLayerList IBasicArrayList) {
gdGameLayerList = JavaDesktopDynamic(gdGameLayerList)

            var BackgroundGDGameLayer IGDGameLayer; _ = BackgroundGDGameLayer
            var index int = 0; _ = index
            for index &lt; gdGameLayerList.Size() {
                var initialSize int = gdGameLayerList.Size(); _ = initialSize
                BackgroundGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
                this.GameGlobals.TempGameLayerArray[8] = BackgroundGDGameLayer
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17864].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17885].ProcessGD(this.GameGlobals.TempGameLayerArray)
                if initialSize &gt; gdGameLayerList.Size() {
                    index--
                }
                index++
            }
    }

//BuiltinCommonInstructions::Standard - //nodeId=17956 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD17956GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_17956 string
}


func (this *GD17956GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_17956 = "Event - nodeId=N83492 - 17956 position=13 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD17956GDNode(outer *GD0BuiltIn1GDNodes) *GD17956GDNode {
javaObject := new(GD17956GDNode)
 return JavaInit_NewGD17956GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD17956GDNode(this *GD17956GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD17956GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 17956)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD17956GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_17961].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17979].Process()
            }
            return true
    }
    

    // throws Exception
    func (this *GD17956GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_17961].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17979].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD17956GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_17961].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17979].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD17956GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_17961].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17979].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD17956GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_17961].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_17979].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD17956GDNode.processReleased
func (this *GD17956GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::While - //nodeId=17979 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD17979GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    GdStrings *GDStrings
    EVENT_AS_STRING_17979 string
    IterationTotal int64
}


func (this *GD17979GDNode) initFields() {
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.GdStrings = GDStrings_GetInstance()
        this.EVENT_AS_STRING_17979 = "Event - nodeId=N83515 - 17979 position=1 totalRecursions=2 type=BuiltinCommonInstructions::While disable="
        
}
    

    func NewGD17979GDNode(outer *GD0BuiltIn1GDNodes) *GD17979GDNode {
javaObject := new(GD17979GDNode)
 return JavaInit_NewGD17979GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD17979GDNode(this *GD17979GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD17979GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 17979)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD17979GDNode) Process() bool {
            this.GDNode.ProcessStats()
            this.IterationTotal = 0
            for this.GameGlobals.NodeArray[this.GameGlobals.NODE_17981].Process() {
                this.IterationTotal++
                if this.IterationTotal % 10000 == 0 {
                    this.LogUtil.PutF(this.EVENT_AS_STRING_17979 + this.GdStrings.LONG_RUNNING_WHILE_LOOP + JavaDesktopString(this.IterationTotal), this, this.CommonStrings.PROCESS)
                }
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].ProcessCreate()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18027].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18045].ProcessCreate()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18067].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18085].ProcessCreate()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18107].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].ProcessEnd()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18045].ProcessEnd()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18085].ProcessEnd()
            }
            return true
    }
    

    // throws Exception
    func (this *GD17979GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            this.IterationTotal = 0
            for this.GameGlobals.NodeArray[this.GameGlobals.NODE_17981].ProcessIndex(index3) {
                this.IterationTotal++
                if this.IterationTotal % 10000 == 0 {
                    this.LogUtil.PutF(this.EVENT_AS_STRING_17979 + this.GdStrings.LONG_RUNNING_WHILE_LOOP + JavaDesktopString(this.IterationTotal), this, this.CommonStrings.PROCESS)
                }
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].ProcessCreate()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18027].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18045].ProcessCreate()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18067].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18085].ProcessCreate()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18107].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].ProcessEnd()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18045].ProcessEnd()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18085].ProcessEnd()
            }
            return true
    }
    

    // throws Exception
    func (this *GD17979GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            this.IterationTotal = 0
            for this.GameGlobals.NodeArray[this.GameGlobals.NODE_17981].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.IterationTotal++
                if this.IterationTotal % 10000 == 0 {
                    this.LogUtil.PutF(this.EVENT_AS_STRING_17979 + this.GdStrings.LONG_RUNNING_WHILE_LOOP + JavaDesktopString(this.IterationTotal), this, this.CommonStrings.PROCESS)
                }
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].ProcessCreate()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18027].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18045].ProcessCreate()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18067].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18085].ProcessCreate()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18107].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].ProcessEnd()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18045].ProcessEnd()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18085].ProcessEnd()
            }
            return true
    }
    

    // throws Exception
    func (this *GD17979GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            this.IterationTotal = 0
            for this.GameGlobals.NodeArray[this.GameGlobals.NODE_17981].ProcessGD(gameLayerArray) {
                this.IterationTotal++
                if this.IterationTotal % 10000 == 0 {
                    this.LogUtil.PutF(this.EVENT_AS_STRING_17979 + this.GdStrings.LONG_RUNNING_WHILE_LOOP + JavaDesktopString(this.IterationTotal), this, this.CommonStrings.PROCESS)
                }
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18027].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18045].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18067].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18085].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18107].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>].ProcessEnd()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18045].ProcessEnd()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18085].ProcessEnd()
            }
            return true
    }

//BuiltinCommonInstructions::Standard - //nodeId=18127 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD18127GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_18127 string
}


func (this *GD18127GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_18127 = "Event - nodeId=N83663 - 18127 position=14 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD18127GDNode(outer *GD0BuiltIn1GDNodes) *GD18127GDNode {
javaObject := new(GD18127GDNode)
 return JavaInit_NewGD18127GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD18127GDNode(this *GD18127GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD18127GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 18127)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18127GDNode) Process() bool {
            this.GDNode.ProcessStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18132].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18150].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18168].Process()
            return true
    }
    

    // throws Exception
    func (this *GD18127GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18132].ProcessIndex(index3)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18150].ProcessIndex(index3)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18168].ProcessIndex(index3)
            return true
    }
    

    // throws Exception
    func (this *GD18127GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18132].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18150].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18168].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            return true
    }
    

    // throws Exception
    func (this *GD18127GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18132].ProcessGD(gameLayerArray)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18150].ProcessGD(gameLayerArray)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18168].ProcessGD(gameLayerArray)
            return true
    }
    

    // throws Exception
    func (this *GD18127GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18132].ProcessReleased()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18150].ProcessReleased()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18168].ProcessReleased()
            return false
    }

// Java overloads of GD18127GDNode.processReleased
func (this *GD18127GDNode) ProcessReleased(args ...any) bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Group - //nodeId=18188 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD18188GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_18188 string
}


func (this *GD18188GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_18188 = "Event - nodeId=N83724 - 18188 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
}
    

    func NewGD18188GDNode(outer *GD0BuiltIn1GDNodes) *GD18188GDNode {
javaObject := new(GD18188GDNode)
 return JavaInit_NewGD18188GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD18188GDNode(this *GD18188GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD18188GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 18188)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18188GDNode) Process() bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD18188GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD18188GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return true
    }
    

    // throws Exception
    func (this *GD18188GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            return true
    }
    

    // throws Exception
    func (this *GD18188GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            return true
    }

// Java overloads of GD18188GDNode.processReleased
func (this *GD18188GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=18375 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD18375GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_18375 string
}


func (this *GD18375GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_18375 = "Event - nodeId=N83911 - 18375 position=7 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD18375GDNode(outer *GD0BuiltIn1GDNodes) *GD18375GDNode {
javaObject := new(GD18375GDNode)
 return JavaInit_NewGD18375GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD18375GDNode(this *GD18375GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD18375GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 18375)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18375GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18380].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18397].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18551].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18711].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18890].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18965].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19166].Process()
            }
            return true
    }
    

    // throws Exception
    func (this *GD18375GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18380].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18397].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18551].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18711].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18890].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18965].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19166].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD18375GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18380].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18397].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18551].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18711].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18890].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18965].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19166].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD18375GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18380].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18397].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18551].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18711].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18890].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18965].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19166].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD18375GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18380].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18397].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18551].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18711].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18890].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18965].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19166].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD18375GDNode.processReleased
func (this *GD18375GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::ForEach - //nodeId=18397 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD18397GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_18397 string
}


func (this *GD18397GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_18397 = "Event - nodeId=N83933 - 18397 position=1 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="
}
    

    func NewGD18397GDNode(outer *GD0BuiltIn1GDNodes) *GD18397GDNode {
javaObject := new(GD18397GDNode)
 return JavaInit_NewGD18397GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD18397GDNode(this *GD18397GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD18397GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 18397)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18397GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gdGameLayerList IBasicArrayList = this.Globals.Invader1GDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD18397GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18397GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            var gdGameLayerList IBasicArrayList = this.Globals.Invader1GDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD18397GDNode) ProcessList(gdGameLayerList IBasicArrayList) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>gdGameLayerList = JavaDesktopDynamic(gdGameLayerList)

            var Invader1GDGameLayer IGDGameLayer; _ = Invader1GDGameLayer
            var index int = 0; _ = index
            for index &lt; gdGameLayerList.Size() {
                var initialSize int = gdGameLayerList.Size(); _ = initialSize
                Invader1GDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
                this.GameGlobals.TempGameLayerArray[4] = Invader1GDGameLayer
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18402].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18420].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18438].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18456].ProcessGD(this.GameGlobals.TempGameLayerArray)
                if initialSize &gt; gdGameLayerList.Size() {
                    index--
                }
                index++
            }
    }

//BuiltinCommonInstructions::Standard - //nodeId=18456 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD18456GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_18456 string
}


func (this *GD18456GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_18456 = "Event - nodeId=N83992 - 18456 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD18456GDNode(outer *GD0BuiltIn1GDNodes) *GD18456GDNode {
javaObject := new(GD18456GDNode)
 return JavaInit_NewGD18456GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD18456GDNode(this *GD18456GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD18456GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 18456)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18456GDNode) Process() bool {
            this.GDNode.ProcessStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18461].Process()
            return true
    }
    

    // throws Exception
    func (this *GD18456GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18461].ProcessIndex(index3)
            return true
    }
    

    // throws Exception
    func (this *GD18456GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18461].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            return true
    }
    

    // throws Exception
    func (this *GD18456GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18461].ProcessGD(gameLayerArray)
            return true
    }
    

    // throws Exception
    func (this *GD18456GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18461].ProcessReleased()
            return false
    }

// Java overloads of GD18456GDNode.processReleased
func (this *GD18456GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Comment - //nodeId=18935 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD18935GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
}


func (this *GD18935GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
}
    

    func NewGD18935GDNode(outer *GD0BuiltIn1GDNodes) *GD18935GDNode {
javaObject := new(GD18935GDNode)
 return JavaInit_NewGD18935GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD18935GDNode(this *GD18935GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD18935GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 18935)
            this.initFields()
        return this
    }

//BuiltinCommonInstructions::ForEach - //nodeId=18965 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD18965GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_18965 string
}


func (this *GD18965GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_18965 = "Event - nodeId=N84501 - 18965 position=6 totalRecursions=1 type=BuiltinCommonInstructions::ForEach disable="
}
    

    func NewGD18965GDNode(outer *GD0BuiltIn1GDNodes) *GD18965GDNode {
javaObject := new(GD18965GDNode)
 return JavaInit_NewGD18965GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD18965GDNode(this *GD18965GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD18965GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 18965)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD18965GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var size3 int = this.Globals.EnemyGDGameLayerListOfList.Size(); _ = size3
            for index3 := int(0); index3 &lt; size3; index3++ {
                var gdGameLayerList IBasicArrayList = func() IBasicArrayList { value := any(this.Globals.EnemyGDGameLayerListOfList.Get(index3)); if value == nil { var zero IBasicArrayList; return zero }; return value.(IBasicArrayList) }(); _ = gdGameLayerList
                this.ProcessList(gdGameLayerList)
            }
            return true
    }
    

    // throws Exception
    func (this *GD18965GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD18965GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            var size3 int = this.Globals.EnemyGDGameLayerListOfList.Size(); _ = size3
            for index3 := int(0); index3 &lt; size3; index3++ {
                var gdGameLayerList IBasicArrayList = func() IBasicArrayList { value := any(this.Globals.EnemyGDGameLayerListOfList.Get(index3)); if value == nil { var zero IBasicArrayList; return zero }; return value.(IBasicArrayList) }(); _ = gdGameLayerList
                this.ProcessList(gdGameLayerList)
            }
            return true
    }
    

    // throws Exception
    func (this *GD18965GDNode) ProcessList(gdGameLayerList IBasicArrayList) {
gdGameLayerList = JavaDesktopDynamic(gdGameLayerList)

            var EnemyGDGameLayer IGDGameLayer; _ = EnemyGDGameLayer
            var index int = 0; _ = index
            for index &lt; gdGameLayerList.Size() {
                var initialSize int = gdGameLayerList.Size(); _ = initialSize
                EnemyGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
                this.GameGlobals.TempGameLayerArray[0] = EnemyGDGameLayer
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_18970].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19072].ProcessGD(this.GameGlobals.TempGameLayerArray)
                if initialSize &gt; gdGameLayerList.Size() {
                    index--
                }
                index++
            }
    }

//BuiltinCommonInstructions::Standard - //nodeId=19029 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD19029GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_19029 string
}


func (this *GD19029GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_19029 = "Event - nodeId=N84565 - 19029 position=1 totalRecursions=3 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD19029GDNode(outer *GD0BuiltIn1GDNodes) *GD19029GDNode {
javaObject := new(GD19029GDNode)
 return JavaInit_NewGD19029GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD19029GDNode(this *GD19029GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD19029GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 19029)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19029GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19034].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19052].Process()
            }
            return true
    }
    

    // throws Exception
    func (this *GD19029GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19034].ProcessIndex(index3) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19052].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19029GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19034].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19052].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19029GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19034].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19052].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19029GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19034].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19052].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD19029GDNode.processReleased
func (this *GD19029GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Comment - //nodeId=19136 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD19136GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
}


func (this *GD19136GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
}
    

    func NewGD19136GDNode(outer *GD0BuiltIn1GDNodes) *GD19136GDNode {
javaObject := new(GD19136GDNode)
 return JavaInit_NewGD19136GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD19136GDNode(this *GD19136GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD19136GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 19136)
            this.initFields()
        return this
    }

//BuiltinCommonInstructions::Standard - //nodeId=19166 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD19166GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_19166 string
}


func (this *GD19166GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_19166 = "Event - nodeId=N84702 - 19166 position=8 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD19166GDNode(outer *GD0BuiltIn1GDNodes) *GD19166GDNode {
javaObject := new(GD19166GDNode)
 return JavaInit_NewGD19166GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD19166GDNode(this *GD19166GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD19166GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 19166)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19166GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19171].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19190].ProcessGD(this.GameGlobals.TempGameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19166GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19171].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19190].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19166GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19171].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19190].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19166GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19171].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19190].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19166GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19171].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19190].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD19166GDNode.processReleased
func (this *GD19166GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Comment - //nodeId=19206 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD19206GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
}


func (this *GD19206GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
}
    

    func NewGD19206GDNode(outer *GD0BuiltIn1GDNodes) *GD19206GDNode {
javaObject := new(GD19206GDNode)
 return JavaInit_NewGD19206GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD19206GDNode(this *GD19206GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD19206GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 19206)
            this.initFields()
        return this
    }

//BuiltinCommonInstructions::Standard - //nodeId=19236 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD19236GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_19236 string
}


func (this *GD19236GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_19236 = "Event - nodeId=N84772 - 19236 position=9 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD19236GDNode(outer *GD0BuiltIn1GDNodes) *GD19236GDNode {
javaObject := new(GD19236GDNode)
 return JavaInit_NewGD19236GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD19236GDNode(this *GD19236GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD19236GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 19236)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19236GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19241].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19259].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19277].Process()
            }
            return true
    }
    

    // throws Exception
    func (this *GD19236GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19241].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19259].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19277].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19236GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19241].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19259].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19277].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19236GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19241].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19259].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19277].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19236GDNode) ProcessReleased_1() bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19241].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19259].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19277].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD19236GDNode.processReleased
func (this *GD19236GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=19296 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD19296GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_19296 string
}


func (this *GD19296GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_19296 = "Event - nodeId=N84832 - 19296 position=10 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD19296GDNode(outer *GD0BuiltIn1GDNodes) *GD19296GDNode {
javaObject := new(GD19296GDNode)
 return JavaInit_NewGD19296GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD19296GDNode(this *GD19296GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD19296GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 19296)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19296GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19301].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19319].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19337].Process()
            }
            return true
    }
    

    // throws Exception
    func (this *GD19296GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19301].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19319].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19337].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19296GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19301].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19319].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19337].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19296GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19301].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19319].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19337].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19296GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19301].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19319].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19337].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD19296GDNode.processReleased
func (this *GD19296GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=19356 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD19356GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_19356 string
}


func (this *GD19356GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_19356 = "Event - nodeId=N84892 - 19356 position=11 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD19356GDNode(outer *GD0BuiltIn1GDNodes) *GD19356GDNode {
javaObject := new(GD19356GDNode)
 return JavaInit_NewGD19356GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD19356GDNode(this *GD19356GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD19356GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 19356)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19356GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19361].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19379].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19397].Process()
            }
            return true
    }
    

    // throws Exception
    func (this *GD19356GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19361].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19379].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19397].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19356GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19361].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19379].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19397].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19356GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19361].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19379].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19397].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19356GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19361].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19379].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19397].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD19356GDNode.processReleased
func (this *GD19356GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=19416 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD19416GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_19416 string
}


func (this *GD19416GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_19416 = "Event - nodeId=N84952 - 19416 position=12 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD19416GDNode(outer *GD0BuiltIn1GDNodes) *GD19416GDNode {
javaObject := new(GD19416GDNode)
 return JavaInit_NewGD19416GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD19416GDNode(this *GD19416GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD19416GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 19416)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19416GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19421].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19439].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19457].Process()
            }
            return true
    }
    

    // throws Exception
    func (this *GD19416GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19421].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19439].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19457].ProcessIndex(index3)
            }
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>            return true
    }
    

    // throws Exception
    func (this *GD19416GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19421].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19439].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19457].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19416GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19421].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19439].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19457].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19416GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19421].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19439].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19457].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD19416GDNode.processReleased
func (this *GD19416GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=19476 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD19476GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_19476 string
}


func (this *GD19476GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_19476 = "Event - nodeId=N85012 - 19476 position=13 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD19476GDNode(outer *GD0BuiltIn1GDNodes) *GD19476GDNode {
javaObject := new(GD19476GDNode)
 return JavaInit_NewGD19476GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD19476GDNode(this *GD19476GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD19476GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 19476)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19476GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19481].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19499].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19517].Process()
            }
            return true
    }
    

    // throws Exception
    func (this *GD19476GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19481].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19499].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19517].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19476GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19481].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19499].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19517].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19476GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19481].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19499].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19517].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19476GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19481].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19499].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19517].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD19476GDNode.processReleased
func (this *GD19476GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node19536"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node19536"/><xsl:text> = "Event - nodeId=N85072 - </xsl:text><xsl:value-of select="$node19536"/><xsl:text> position=14 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
}
    

    func NewGD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode(outer *GD0BuiltIn1GDNodes) *GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode {
javaObject := new(GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode)
 return JavaInit_NewGD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode(this *GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, </xsl:text><xsl:value-of select="$node19536"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            return true
    }

// Java overloads of GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode.processReleased
func (this *GD</xsl:text><xsl:value-of select="$node19536"/><xsl:text>GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=19559 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD19559GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_19559 string
}


func (this *GD19559GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_19559 = "Event - nodeId=N85095 - 19559 position=15 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD19559GDNode(outer *GD0BuiltIn1GDNodes) *GD19559GDNode {
javaObject := new(GD19559GDNode)
 return JavaInit_NewGD19559GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD19559GDNode(this *GD19559GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD19559GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 19559)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19559GDNode) Process() bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD19559GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD19559GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19564].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19578].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19592].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19606].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19620].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19634].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19652].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19719].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19786].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19559GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19564].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19578].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19592].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19606].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19620].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19634].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19652].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19719].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19786].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19559GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19564].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19578].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19592].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19606].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19620].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19634].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19652].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19719].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19786].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD19559GDNode.processReleased
func (this *GD19559GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=19676 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD19676GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_19676 string
}


func (this *GD19676GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_19676 = "Event - nodeId=N85212 - 19676 position=1 totalRecursions=2 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD19676GDNode(outer *GD0BuiltIn1GDNodes) *GD19676GDNode {
javaObject := new(GD19676GDNode)
 return JavaInit_NewGD19676GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD19676GDNode(this *GD19676GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD19676GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 19676)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19676GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19681].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19699].Process()
            }
            return true
    }
    

    // throws Exception
    func (this *GD19676GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19681].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19699].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19676GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19681].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19699].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19676GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19681].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19699].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19676GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19681].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19699].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD19676GDNode.processReleased
func (this *GD19676GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=19719 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD19719GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_19719 string
}


func (this *GD19719GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_19719 = "Event - nodeId=N85255 - 19719 position=2 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD19719GDNode(outer *GD0BuiltIn1GDNodes) *GD19719GDNode {
javaObject := new(GD19719GDNode)
 return JavaInit_NewGD19719GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD19719GDNode(this *GD19719GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD19719GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 19719)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19719GDNode) Process() bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD19719GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD19719GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19724].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19743].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19719GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19724].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19743].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19719GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19724].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19743].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD19719GDNode.processReleased
func (this *GD19719GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=19786 - //BuiltinCommonInstructions - //Event - //repeatExpression=
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>type GD19786GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_19786 string
}


func (this *GD19786GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_19786 = "Event - nodeId=N85322 - 19786 position=3 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD19786GDNode(outer *GD0BuiltIn1GDNodes) *GD19786GDNode {
javaObject := new(GD19786GDNode)
 return JavaInit_NewGD19786GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD19786GDNode(this *GD19786GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD19786GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 19786)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19786GDNode) Process() bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD19786GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD19786GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19791].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19810].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19786GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19791].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19810].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19786GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19791].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19810].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD19786GDNode.processReleased
func (this *GD19786GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=19906 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD19906GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_19906 string
}


func (this *GD19906GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_19906 = "Event - nodeId=N85442 - 19906 position=17 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD19906GDNode(outer *GD0BuiltIn1GDNodes) *GD19906GDNode {
javaObject := new(GD19906GDNode)
 return JavaInit_NewGD19906GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD19906GDNode(this *GD19906GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD19906GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 19906)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19906GDNode) Process() bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD19906GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD19906GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19911].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19925].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19906GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19911].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19925].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19906GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19911].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19925].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD19906GDNode.processReleased
func (this *GD19906GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=19925 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD19925GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_19925 string
}


func (this *GD19925GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_19925 = "Event - nodeId=N85461 - 19925 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD19925GDNode(outer *GD0BuiltIn1GDNodes) *GD19925GDNode {
javaObject := new(GD19925GDNode)
 return JavaInit_NewGD19925GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD19925GDNode(this *GD19925GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD19925GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 19925)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19925GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19930].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19948].Process()
            }
            return true
    }
    

    // throws Exception
    func (this *GD19925GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19930].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19948].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19925GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19930].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19948].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19925GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19930].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19948].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19925GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19930].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19948].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD19925GDNode.processReleased
func (this *GD19925GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=19968 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD19968GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_19968 string
}


func (this *GD19968GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_19968 = "Event - nodeId=N85504 - 19968 position=18 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD19968GDNode(outer *GD0BuiltIn1GDNodes) *GD19968GDNode {
javaObject := new(GD19968GDNode)
 return JavaInit_NewGD19968GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD19968GDNode(this *GD19968GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD19968GDNode {
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 19968)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19968GDNode) Process() bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD19968GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD19968GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19973].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19987].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19968GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19973].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19987].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19968GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19973].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_19987].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD19968GDNode.processReleased
func (this *GD19968GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=19987 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD19987GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_19987 string
}


func (this *GD19987GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_19987 = "Event - nodeId=N85523 - 19987 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD19987GDNode(outer *GD0BuiltIn1GDNodes) *GD19987GDNode {
javaObject := new(GD19987GDNode)
 return JavaInit_NewGD19987GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD19987GDNode(this *GD19987GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD19987GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 19987)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD19987GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19992].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20010].Process()
            }
            return true
    }
    

    // throws Exception
    func (this *GD19987GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19992].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20010].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19987GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19992].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20010].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19987GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19992].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20010].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD19987GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19992].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20010].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD19987GDNode.processReleased
func (this *GD19987GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=20049 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD20049GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_20049 string
}


func (this *GD20049GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_20049 = "Event - nodeId=N85585 - 20049 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD20049GDNode(outer *GD0BuiltIn1GDNodes) *GD20049GDNode {
javaObject := new(GD20049GDNode)
 return JavaInit_NewGD20049GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD20049GDNode(this *GD20049GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD20049GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 20049)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20049GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20054].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20072].ProcessCreate()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20094].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20072].ProcessEnd()
            }
            return true
    }
    

    // throws Exception
    func (this *GD20049GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20054].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20072].ProcessCreate()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20094].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20072].ProcessEnd()
            }
            return true
    }
    

    // throws Exception
    func (this *GD20049GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20054].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20072].ProcessCreate()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20094].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20072].ProcessEnd()
            }
            return true
    }
    

    // throws Exception
    func (this *GD20049GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20054].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20072].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20094].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20072].ProcessEnd()
            }
            return true
    }
    

    // throws Exception
    func (this *GD20049GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20054].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20094].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20072].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD20049GDNode.processReleased
func (this *GD20049GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=20258 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD20258GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_20258 string
}


func (this *GD20258GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_20258 = "Event - nodeId=N85794 - 20258 position=22 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD20258GDNode(outer *GD0BuiltIn1GDNodes) *GD20258GDNode {
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>javaObject := new(GD20258GDNode)
 return JavaInit_NewGD20258GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD20258GDNode(this *GD20258GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD20258GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 20258)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20258GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20263].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20282].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20296].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20328].ProcessGD(this.GameGlobals.TempGameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20258GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20263].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20282].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20296].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20328].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20258GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20263].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20282].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20296].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20328].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20258GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20263].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20282].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20296].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20328].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20258GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20263].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20282].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20296].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20328].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD20258GDNode.processReleased
func (this *GD20258GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=20455 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD20455GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_20455 string
}


func (this *GD20455GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_20455 = "Event - nodeId=N85991 - 20455 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD20455GDNode(outer *GD0BuiltIn1GDNodes) *GD20455GDNode {
javaObject := new(GD20455GDNode)
 return JavaInit_NewGD20455GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD20455GDNode(this *GD20455GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD20455GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 20455)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20455GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20460].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20478].Process()
            }
            return true
    }
    

    // throws Exception
    func (this *GD20455GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20460].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20478].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20455GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20460].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20478].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20455GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20460].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20478].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20455GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20460].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20478].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD20455GDNode.processReleased
func (this *GD20455GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Group - //nodeId=20497 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD20497GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_20497 string
}


func (this *GD20497GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_20497 = "Event - nodeId=N86033 - 20497 position=25 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
}
    

    func NewGD20497GDNode(outer *GD0BuiltIn1GDNodes) *GD20497GDNode {
javaObject := new(GD20497GDNode)
 return JavaInit_NewGD20497GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD20497GDNode(this *GD20497GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD20497GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 20497)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20497GDNode) Process() bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD20497GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD20497GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return true
    }
    

    // throws Exception
    func (this *GD20497GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            return true
    }
    

    // throws Exception
    func (this *GD20497GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            return true
    }

// Java overloads of GD20497GDNode.processReleased
func (this *GD20497GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Group - //nodeId=20699 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD20699GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>    EVENT_AS_STRING_20699 string
}


func (this *GD20699GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_20699 = "Event - nodeId=N86235 - 20699 position=28 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
}
    

    func NewGD20699GDNode(outer *GD0BuiltIn1GDNodes) *GD20699GDNode {
javaObject := new(GD20699GDNode)
 return JavaInit_NewGD20699GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD20699GDNode(this *GD20699GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD20699GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 20699)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20699GDNode) Process() bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD20699GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD20699GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return true
    }
    

    // throws Exception
    func (this *GD20699GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            return true
    }
    

    // throws Exception
    func (this *GD20699GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            return true
    }

// Java overloads of GD20699GDNode.processReleased
func (this *GD20699GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::ForEach - //nodeId=20805 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD20805GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_20805 string
}


func (this *GD20805GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_20805 = "Event - nodeId=N86341 - 20805 position=30 totalRecursions=0 type=BuiltinCommonInstructions::ForEach disable="
}
    

    func NewGD20805GDNode(outer *GD0BuiltIn1GDNodes) *GD20805GDNode {
javaObject := new(GD20805GDNode)
 return JavaInit_NewGD20805GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD20805GDNode(this *GD20805GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD20805GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 20805)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20805GDNode) Process() bool {
            this.GDNode.ProcessStats()
            var gdGameLayerList IBasicArrayList = this.Globals.UFOGDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD20805GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return this.Process()
    }
    

    // throws Exception
    func (this *GD20805GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            var gdGameLayerList IBasicArrayList = this.Globals.UFOGDGameLayerList; _ = gdGameLayerList
            this.ProcessList(gdGameLayerList)
            return true
    }
    

    // throws Exception
    func (this *GD20805GDNode) ProcessList(gdGameLayerList IBasicArrayList) {
gdGameLayerList = JavaDesktopDynamic(gdGameLayerList)

            var UFOGDGameLayer IGDGameLayer; _ = UFOGDGameLayer
            var index int = 0; _ = index
            for index &lt; gdGameLayerList.Size() {
                var initialSize int = gdGameLayerList.Size(); _ = initialSize
                UFOGDGameLayer = func() IGDGameLayer { value := any(gdGameLayerList.Get(index)); if value == nil { var zero IGDGameLayer; return zero }; return value.(IGDGameLayer) }()
                this.GameGlobals.TempGameLayerArray[15] = UFOGDGameLayer
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20810].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20828].ProcessGD(this.GameGlobals.TempGameLayerArray)
                if initialSize &gt; gdGameLayerList.Size() {
                    index--
                }
                index++
            }
    }

//BuiltinCommonInstructions::Standard - //nodeId=20828 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD20828GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_20828 string
}


func (this *GD20828GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_20828 = "Event - nodeId=N86364 - 20828 position=1 totalRecursions=1 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD20828GDNode(outer *GD0BuiltIn1GDNodes) *GD20828GDNode {
javaObject := new(GD20828GDNode)
 return JavaInit_NewGD20828GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD20828GDNode(this *GD20828GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD20828GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 20828)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20828GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20833].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20847].Process()
            }
            return true
    }
    

    // throws Exception
    func (this *GD20828GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20833].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20847].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20828GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20833].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20847].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20828GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20833].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20847].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20828GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20833].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20847].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD20828GDNode.processReleased
func (this *GD20828GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=20877 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD20877GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_20877 string
}


func (this *GD20877GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_20877 = "Event - nodeId=N86413 - 20877 position=31 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD20877GDNode(outer *GD0BuiltIn1GDNodes) *GD20877GDNode {
javaObject := new(GD20877GDNode)
 return JavaInit_NewGD20877GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD20877GDNode(this *GD20877GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD20877GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 20877)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD20877GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20882].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20901].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20915].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20929].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20947].ProcessGD(this.GameGlobals.TempGameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20965].ProcessGD(this.GameGlobals.TempGameLayerArray)
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>            }
            return true
    }
    

    // throws Exception
    func (this *GD20877GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20882].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20901].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20915].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20929].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20947].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20965].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20877GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20882].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20901].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20915].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20929].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20947].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20965].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20877GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20882].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20901].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20915].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20929].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20947].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20965].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD20877GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20882].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20901].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20915].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20929].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20947].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_20965].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD20877GDNode.processReleased
func (this *GD20877GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=21095 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD21095GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_21095 string
}


func (this *GD21095GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_21095 = "Event - nodeId=N86631 - 21095 position=35 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD21095GDNode(outer *GD0BuiltIn1GDNodes) *GD21095GDNode {
javaObject := new(GD21095GDNode)
 return JavaInit_NewGD21095GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD21095GDNode(this *GD21095GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD21095GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 21095)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD21095GDNode) Process() bool {
            this.GDNode.ProcessStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21100].Process()
            return true
    }
    

    // throws Exception
    func (this *GD21095GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21100].ProcessIndex(index3)
            return true
    }
    

    // throws Exception
    func (this *GD21095GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21100].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            return true
    }
    

    // throws Exception
    func (this *GD21095GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21100].ProcessGD(gameLayerArray)
            return true
    }
    

    // throws Exception
    func (this *GD21095GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21100].ProcessReleased()
            return false
    }

// Java overloads of GD21095GDNode.processReleased
func (this *GD21095GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Group - //nodeId=</xsl:text><xsl:value-of select="$node21119"/><xsl:text> - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> string
}


func (this *GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_</xsl:text><xsl:value-of select="$node21119"/><xsl:text> = "Event - nodeId=N86655 - </xsl:text><xsl:value-of select="$node21119"/><xsl:text> position=36 totalRecursions=0 type=BuiltinCommonInstructions::Group disable="
}
    

    func NewGD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode(outer *GD0BuiltIn1GDNodes) *GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode {
javaObject := new(GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode)
 return JavaInit_NewGD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode(this *GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, </xsl:text><xsl:value-of select="$node21119"/><xsl:text>)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode) Process() bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            return true
    }
    

    // throws Exception
    func (this *GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            return true
    }

// Java overloads of GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode.processReleased
func (this *GD</xsl:text><xsl:value-of select="$node21119"/><xsl:text>GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=21267 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD21267GDNode struct {
    Outer *GD0BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    EVENT_AS_STRING_21267 string
}


func (this *GD21267GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD0SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_21267 = "Event - nodeId=N86803 - 21267 position=40 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>}
    

    func NewGD21267GDNode(outer *GD0BuiltIn1GDNodes) *GD21267GDNode {
javaObject := new(GD21267GDNode)
 return JavaInit_NewGD21267GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD21267GDNode(this *GD21267GDNode, javaSelf any, outer *GD0BuiltIn1GDNodes) *GD21267GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 21267)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD21267GDNode) Process() bool {
            this.GDNode.ProcessStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21272].Process()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21290].Process()
            return true
    }
    

    // throws Exception
    func (this *GD21267GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21272].ProcessIndex(index3)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21290].ProcessIndex(index3)
            return true
    }
    

    // throws Exception
    func (this *GD21267GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21272].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21290].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            return true
    }
    

    // throws Exception
    func (this *GD21267GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21272].ProcessGD(gameLayerArray)
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21290].ProcessGD(gameLayerArray)
            return true
    }
    

    // throws Exception
    func (this *GD21267GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21272].ProcessReleased()
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21290].ProcessReleased()
            return false
    }

// Java overloads of GD21267GDNode.processReleased
func (this *GD21267GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}


var GD0BuiltIn1GDNodes_classInit JavaClassInit
func GD0BuiltIn1GDNodes_EnsureInitialized() {
GD0BuiltIn1GDNodes_classInit.Ensure(func() {
GD0BuiltIn1GDNodes_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0BuiltIn1GDNodes_Instance_Access() *any { GD0BuiltIn1GDNodes_EnsureInitialized(); return &amp;GD0BuiltIn1GDNodes_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>// Generated Code Do Not Modify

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

//selectedNodeIdSet=4
type GD1BuiltIn0GDNodes struct {
    LogUtil *LogUtil
    CommonStrings *CommonStrings
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    GameGlobalsFactory *GameGlobalsFactory
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GdObjectsFactory *GD1GDObjectsFactory
    Globals *GD1SpecialAnimationGlobals
    ImageResources *GD1SpecialAnimationImageResources
    NODE_22250 *GD22250GDNode
    NODE_22424 *GD22424GDNode
}

var GD1BuiltIn0GDNodes_Instance any 

func (this *GD1BuiltIn0GDNodes) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.GdObjectsFactory = GD1GDObjectsFactory_GetInstance()
    this.Globals = GD1SpecialAnimationGlobals_GetInstance()
    this.ImageResources = GD1SpecialAnimationImageResources_GetInstance()
    this.NODE_22250 = NewGD22250GDNode(this)
    this.NODE_22424 = NewGD22424GDNode(this)
}


func GD1BuiltIn0GDNodes_GetInstance() *GD1BuiltIn0GDNodes {
GD1BuiltIn0GDNodes_EnsureInitialized()

        if (*GD1BuiltIn0GDNodes_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD1BuiltIn0GDNodes_Instance_Access()) = NewGD1BuiltIn0GDNodes()
        }
        return func() *GD1BuiltIn0GDNodes { value := any((*GD1BuiltIn0GDNodes_Instance_Access())); if value == nil { var zero *GD1BuiltIn0GDNodes; return zero }; return value.(*GD1BuiltIn0GDNodes) }()
}


func NewGD1BuiltIn0GDNodes() *GD1BuiltIn0GDNodes {
javaObject := new(GD1BuiltIn0GDNodes)
 return JavaInit_NewGD1BuiltIn0GDNodes(javaObject, javaObject) }
func JavaInit_NewGD1BuiltIn0GDNodes(this *GD1BuiltIn0GDNodes, javaSelf any) *GD1BuiltIn0GDNodes {
GD1BuiltIn0GDNodes_EnsureInitialized()

    
    this.initFields()
    return this
}

//BuiltinCommonInstructions::Standard - //nodeId=22250 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD22250GDNode struct {
    Outer *GD1BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD1SpecialAnimationGlobals
    EVENT_AS_STRING_22250 string
}


func (this *GD22250GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD1SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_22250 = "Event - nodeId=N87786 - 22250 position=1 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD22250GDNode(outer *GD1BuiltIn0GDNodes) *GD22250GDNode {
javaObject := new(GD22250GDNode)
 return JavaInit_NewGD22250GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD22250GDNode(this *GD22250GDNode, javaSelf any, outer *GD1BuiltIn0GDNodes) *GD22250GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 22250)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD22250GDNode) Process() bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_22255].Process() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22266].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22284].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22302].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22320].Process()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22338].Process()
            }
            return true
    }
    

    // throws Exception
    func (this *GD22250GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_22255].ProcessIndex(index3) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22266].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22284].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22302].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22320].ProcessIndex(index3)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22338].ProcessIndex(index3)
            }
            return true
    }
    

    // throws Exception
    func (this *GD22250GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_22255].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22266].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22284].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22302].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22320].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22338].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD22250GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_22255].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22266].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22284].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22302].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22320].ProcessGD(gameLayerArray)
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22338].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD22250GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_22255].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22266].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22284].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22302].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22320].ProcessReleased()
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22338].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD22250GDNode.processReleased
func (this *GD22250GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}

//BuiltinCommonInstructions::Standard - //nodeId=22424 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD22424GDNode struct {
    Outer *GD1BuiltIn0GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD1SpecialAnimationGlobals
    EVENT_AS_STRING_22424 string
}


func (this *GD22424GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD1SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_22424 = "Event - nodeId=N87960 - 22424 position=4 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD22424GDNode(outer *GD1BuiltIn0GDNodes) *GD22424GDNode {
javaObject := new(GD22424GDNode)
 return JavaInit_NewGD22424GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD22424GDNode(this *GD22424GDNode, javaSelf any, outer *GD1BuiltIn0GDNodes) *GD22424GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 22424)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD22424GDNode) Process() bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD22424GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD22424GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_22429].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22440].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD22424GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_22429].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22440].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD22424GDNode) ProcessReleased_1() bool {
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_22429].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22440].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD22424GDNode.processReleased
func (this *GD22424GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}


var GD1BuiltIn0GDNodes_classInit JavaClassInit
func GD1BuiltIn0GDNodes_EnsureInitialized() {
GD1BuiltIn0GDNodes_classInit.Ensure(func() {
GD1BuiltIn0GDNodes_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD1BuiltIn0GDNodes_Instance_Access() *any { GD1BuiltIn0GDNodes_EnsureInitialized(); return &amp;GD1BuiltIn0GDNodes_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment33">
<xsl:text>// Generated Code Do Not Modify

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

//selectedNodeIdSet=7
type GD1BuiltIn1GDNodes struct {
    LogUtil *LogUtil
    CommonStrings *CommonStrings
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    GameGlobalsFactory *GameGlobalsFactory
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    GdObjectsFactory *GD1GDObjectsFactory
    Globals *GD1SpecialAnimationGlobals
    ImageResources *GD1SpecialAnimationImageResources
    NODE_22357 *GD22357GDNode
    NODE_22387 *GD22387GDNode
}

var GD1BuiltIn1GDNodes_Instance any 

func (this *GD1BuiltIn1GDNodes) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.GameGlobalsFactory = GameGlobalsFactory_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.GdObjectsFactory = GD1GDObjectsFactory_GetInstance()
    this.Globals = GD1SpecialAnimationGlobals_GetInstance()
    this.ImageResources = GD1SpecialAnimationImageResources_GetInstance()
    this.NODE_22357 = NewGD22357GDNode(this)
    this.NODE_22387 = NewGD22387GDNode(this)
}


func GD1BuiltIn1GDNodes_GetInstance() *GD1BuiltIn1GDNodes {
GD1BuiltIn1GDNodes_EnsureInitialized()

        if (*GD1BuiltIn1GDNodes_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD1BuiltIn1GDNodes_Instance_Access()) = NewGD1BuiltIn1GDNodes()
        }
        return func() *GD1BuiltIn1GDNodes { value := any((*GD1BuiltIn1GDNodes_Instance_Access())); if value == nil { var zero *GD1BuiltIn1GDNodes; return zero }; return value.(*GD1BuiltIn1GDNodes) }()
}


func NewGD1BuiltIn1GDNodes() *GD1BuiltIn1GDNodes {
javaObject := new(GD1BuiltIn1GDNodes)
 return JavaInit_NewGD1BuiltIn1GDNodes(javaObject, javaObject) }
func JavaInit_NewGD1BuiltIn1GDNodes(this *GD1BuiltIn1GDNodes, javaSelf any) *GD1BuiltIn1GDNodes {
GD1BuiltIn1GDNodes_EnsureInitialized()

    
    this.initFields()
    return this
}

//BuiltinCommonInstructions::Comment - //nodeId=22357 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD22357GDNode struct {
    Outer *GD1BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD1SpecialAnimationGlobals
}


func (this *GD22357GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD1SpecialAnimationGlobals_GetInstance()
}
    

    func NewGD22357GDNode(outer *GD1BuiltIn1GDNodes) *GD22357GDNode {
javaObject := new(GD22357GDNode)
 return JavaInit_NewGD22357GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD22357GDNode(this *GD22357GDNode, javaSelf any, outer *GD1BuiltIn1GDNodes) *GD22357GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 22357)
            this.initFields()
        return this
    }

//BuiltinCommonInstructions::Standard - //nodeId=22387 - //BuiltinCommonInstructions - //Event - //repeatExpression=
type GD22387GDNode struct {
    Outer *GD1BuiltIn1GDNodes
    GDNode
    NullUtil *NullUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD1SpecialAnimationGlobals
    EVENT_AS_STRING_22387 string
}


func (this *GD22387GDNode) initFields() {
        this.NullUtil = NullUtil_GetInstance()
        this.GdUtil = GDUtil_GetInstance()
        this.GameGlobals = GDGameGlobals_GetInstance()
        this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
        this.Globals = GD1SpecialAnimationGlobals_GetInstance()
        this.EVENT_AS_STRING_22387 = "Event - nodeId=N87923 - 22387 position=3 totalRecursions=0 type=BuiltinCommonInstructions::Standard disable="
}
    

    func NewGD22387GDNode(outer *GD1BuiltIn1GDNodes) *GD22387GDNode {
javaObject := new(GD22387GDNode)
 return JavaInit_NewGD22387GDNode(javaObject, javaObject, outer) }
func JavaInit_NewGD22387GDNode(this *GD22387GDNode, javaSelf any, outer *GD1BuiltIn1GDNodes) *GD22387GDNode {
        
        this.Outer = outer
            JavaInit_NewGDNode(&amp;this.GDNode, javaSelf, 22387)
            this.initFields()
        return this
    }
    

    // throws Exception
    func (this *GD22387GDNode) Process() bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD22387GDNode) ProcessIndex(index3 int) bool {
            this.GDNode.ProcessStats()
            return true
    }
    

    // throws Exception
    func (this *GD22387GDNode) ProcessMotion(motionGestureEvent *MotionGestureEvent, lastMotionGestureInput *MotionGestureInput) bool {
            this.GDNode.ProcessMotionStats(motionGestureEvent)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_22392].ProcessMotion(motionGestureEvent, lastMotionGestureInput) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22406].ProcessMotion(motionGestureEvent, lastMotionGestureInput)
            }
            return true
    }
    

    // throws Exception
    func (this *GD22387GDNode) ProcessGD(gameLayerArray []IGDGameLayer) bool {
            this.GDNode.ProcessGDStats(gameLayerArray)
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_22392].ProcessGD(gameLayerArray) {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22406].ProcessGD(gameLayerArray)
            }
            return true
    }
    

    // throws Exception
    func (this *GD22387GDNode) ProcessReleased_1() bool {
            this.GDNode.ProcessReleasedStats()
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_22392].ProcessReleased() {
                this.GameGlobals.NodeArray[this.GameGlobals.NODE_22406].ProcessReleased()
                return true
            }
            return false
    }

// Java overloads of GD22387GDNode.processReleased
func (this *GD22387GDNode) ProcessReleased(args ...any) bool {
    for pass := 0; pass &lt; 2; pass++ {
        if len(args) == 0 {
            return this.ProcessReleased_1()
        }
    }
    return this.GDNode.ProcessReleased(args...)
}


var GD1BuiltIn1GDNodes_classInit JavaClassInit
func GD1BuiltIn1GDNodes_EnsureInitialized() {
GD1BuiltIn1GDNodes_classInit.Ensure(func() {
GD1BuiltIn1GDNodes_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD1BuiltIn1GDNodes_Instance_Access() *any { GD1BuiltIn1GDNodes_EnsureInitialized(); return &amp;GD1BuiltIn1GDNodes_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>
