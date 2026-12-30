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
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

//LayoutOtherEvent name=Phase1
type GD0SpecialAnimationOtherEventGDNodes struct {
    SpecialAnimation
    StringUtil *StringUtil
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    ObjectStrings *GDObjectStrings
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
    ImageResources *GD0SpecialAnimationImageResources
    Resources *GD0SpecialAnimationGDResources
}

var GD0SpecialAnimationOtherEventGDNodes_Instance any 

func (this *GD0SpecialAnimationOtherEventGDNodes) initFields() {
    this.StringUtil = StringUtil_GetInstance()
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.ObjectStrings = GDObjectStrings_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.Globals = GD0SpecialAnimationGlobals_GetInstance()
    this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
    this.ImageResources = GD0SpecialAnimationImageResources_GetInstance()
    this.Resources = GD0SpecialAnimationGDResources_GetInstance()
}


func GD0SpecialAnimationOtherEventGDNodes_GetInstance() *GD0SpecialAnimationOtherEventGDNodes {
GD0SpecialAnimationOtherEventGDNodes_EnsureInitialized()

        if (*GD0SpecialAnimationOtherEventGDNodes_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0SpecialAnimationOtherEventGDNodes_Instance_Access()) = NewGD0SpecialAnimationOtherEventGDNodes()
        }
        return func() *GD0SpecialAnimationOtherEventGDNodes { value := any((*GD0SpecialAnimationOtherEventGDNodes_Instance_Access())); if value == nil { var zero *GD0SpecialAnimationOtherEventGDNodes; return zero }; return value.(*GD0SpecialAnimationOtherEventGDNodes) }()
}


func NewGD0SpecialAnimationOtherEventGDNodes() *GD0SpecialAnimationOtherEventGDNodes {
javaObject := new(GD0SpecialAnimationOtherEventGDNodes)
 return JavaInit_NewGD0SpecialAnimationOtherEventGDNodes(javaObject, javaObject) }
func JavaInit_NewGD0SpecialAnimationOtherEventGDNodes(this *GD0SpecialAnimationOtherEventGDNodes, javaSelf any) *GD0SpecialAnimationOtherEventGDNodes {
GD0SpecialAnimationOtherEventGDNodes_EnsureInitialized()

    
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
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17091"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>] = GD0BuiltIn0GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17114"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>] = GD0BuiltIn0GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17416"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>] = GD0BuiltIn1GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17461"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>] = GD0BuiltIn0GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17506"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>] = GD0BuiltIn1GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17551"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>] = GD0BuiltIn0GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17626"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>] = GD0BuiltIn1GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_17688] != nil {
                panic(errors.New(JavaDesktopString("17688")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17688] = GD0BuiltIn1GDNodes_GetInstance().NODE_17688
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_17722] != nil {
                panic(errors.New(JavaDesktopString("17722")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17722] = GD0BuiltIn0GDNodes_GetInstance().NODE_17722
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_17773] != nil {
                panic(errors.New(JavaDesktopString("17773")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17773] = GD0BuiltIn0GDNodes_GetInstance().NODE_17773
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_17831] != nil {
                panic(errors.New(JavaDesktopString("17831")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17831] = GD0BuiltIn0GDNodes_GetInstance().NODE_17831
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_17859] != nil {
                panic(errors.New(JavaDesktopString("17859")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17859] = GD0BuiltIn1GDNodes_GetInstance().NODE_17859
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_17910] != nil {
                panic(errors.New(JavaDesktopString("17910")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17910] = GD0BuiltIn0GDNodes_GetInstance().NODE_17910
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_17956] != nil {
                panic(errors.New(JavaDesktopString("17956")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17956] = GD0BuiltIn1GDNodes_GetInstance().NODE_17956
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_17979] != nil {
                panic(errors.New(JavaDesktopString("17979")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17979] = GD0BuiltIn1GDNodes_GetInstance().NODE_17979
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18127] != nil {
                panic(errors.New(JavaDesktopString("18127")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18127] = GD0BuiltIn1GDNodes_GetInstance().NODE_18127
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18188] != nil {
                panic(errors.New(JavaDesktopString("18188")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18188] = GD0BuiltIn1GDNodes_GetInstance().NODE_18188
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18241] != nil {
                panic(errors.New(JavaDesktopString("18241")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18241] = GD0BuiltIn0GDNodes_GetInstance().NODE_18241
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18301] != nil {
                panic(errors.New(JavaDesktopString("18301")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18301] = GD0BuiltIn0GDNodes_GetInstance().NODE_18301
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18375] != nil {
                panic(errors.New(JavaDesktopString("18375")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18375] = GD0BuiltIn1GDNodes_GetInstance().NODE_18375
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18397] != nil {
                panic(errors.New(JavaDesktopString("18397")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18397] = GD0BuiltIn1GDNodes_GetInstance().NODE_18397
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18456] != nil {
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                panic(errors.New(JavaDesktopString("18456")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18456] = GD0BuiltIn1GDNodes_GetInstance().NODE_18456
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18551] != nil {
                panic(errors.New(JavaDesktopString("18551")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18551] = GD0BuiltIn0GDNodes_GetInstance().NODE_18551
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18610] != nil {
                panic(errors.New(JavaDesktopString("18610")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18610] = GD0BuiltIn0GDNodes_GetInstance().NODE_18610
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18701] != nil {
                panic(errors.New(JavaDesktopString("18701")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18701] = GD0BuiltIn0GDNodes_GetInstance().NODE_18701
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18711] != nil {
                panic(errors.New(JavaDesktopString("18711")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18711] = GD0BuiltIn0GDNodes_GetInstance().NODE_18711
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18770] != nil {
                panic(errors.New(JavaDesktopString("18770")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18770] = GD0BuiltIn0GDNodes_GetInstance().NODE_18770
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18890] != nil {
                panic(errors.New(JavaDesktopString("18890")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18890] = GD0BuiltIn0GDNodes_GetInstance().NODE_18890
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18965] != nil {
                panic(errors.New(JavaDesktopString("18965")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18965] = GD0BuiltIn1GDNodes_GetInstance().NODE_18965
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18970] != nil {
                panic(errors.New(JavaDesktopString("18970")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18970] = GD0BuiltIn0GDNodes_GetInstance().NODE_18970
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19029] != nil {
                panic(errors.New(JavaDesktopString("19029")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19029] = GD0BuiltIn1GDNodes_GetInstance().NODE_19029
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19072] != nil {
                panic(errors.New(JavaDesktopString("19072")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19072] = GD0BuiltIn0GDNodes_GetInstance().NODE_19072
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19166] != nil {
                panic(errors.New(JavaDesktopString("19166")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19166] = GD0BuiltIn1GDNodes_GetInstance().NODE_19166
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19236] != nil {
                panic(errors.New(JavaDesktopString("19236")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19236] = GD0BuiltIn1GDNodes_GetInstance().NODE_19236
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19296] != nil {
                panic(errors.New(JavaDesktopString("19296")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19296] = GD0BuiltIn1GDNodes_GetInstance().NODE_19296
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19356] != nil {
                panic(errors.New(JavaDesktopString("19356")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19356] = GD0BuiltIn1GDNodes_GetInstance().NODE_19356
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19416] != nil {
                panic(errors.New(JavaDesktopString("19416")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19416] = GD0BuiltIn1GDNodes_GetInstance().NODE_19416
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19476] != nil {
                panic(errors.New(JavaDesktopString("19476")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19476] = GD0BuiltIn1GDNodes_GetInstance().NODE_19476
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node19536"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>] = GD0BuiltIn1GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19559] != nil {
                panic(errors.New(JavaDesktopString("19559")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19559] = GD0BuiltIn1GDNodes_GetInstance().NODE_19559
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19652] != nil {
                panic(errors.New(JavaDesktopString("19652")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19652] = GD0BuiltIn0GDNodes_GetInstance().NODE_19652
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19676] != nil {
                panic(errors.New(JavaDesktopString("19676")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19676] = GD0BuiltIn1GDNodes_GetInstance().NODE_19676
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19719] != nil {
                panic(errors.New(JavaDesktopString("19719")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19719] = GD0BuiltIn1GDNodes_GetInstance().NODE_19719
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19743] != nil {
                panic(errors.New(JavaDesktopString("19743")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19743] = GD0BuiltIn0GDNodes_GetInstance().NODE_19743
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19786] != nil {
                panic(errors.New(JavaDesktopString("19786")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19786] = GD0BuiltIn1GDNodes_GetInstance().NODE_19786
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19810] != nil {
                panic(errors.New(JavaDesktopString("19810")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19810] = GD0BuiltIn0GDNodes_GetInstance().NODE_19810
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19883] != nil {
                panic(errors.New(JavaDesktopString("19883")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19883] = GD0BuiltIn0GDNodes_GetInstance().NODE_19883
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19906] != nil {
                panic(errors.New(JavaDesktopString("19906")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19906] = GD0BuiltIn1GDNodes_GetInstance().NODE_19906
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19925] != nil {
                panic(errors.New(JavaDesktopString("19925")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19925] = GD0BuiltIn1GDNodes_GetInstance().NODE_19925
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19968] != nil {
                panic(errors.New(JavaDesktopString("19968")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19968] = GD0BuiltIn1GDNodes_GetInstance().NODE_19968
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19987] != nil {
                panic(errors.New(JavaDesktopString("19987")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19987] = GD0BuiltIn1GDNodes_GetInstance().NODE_19987
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20030] != nil {
                panic(errors.New(JavaDesktopString("20030")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20030] = GD0BuiltIn0GDNodes_GetInstance().NODE_20030
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20049] != nil {
                panic(errors.New(JavaDesktopString("20049")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20049] = GD0BuiltIn1GDNodes_GetInstance().NODE_20049
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20121] != nil {
                panic(errors.New(JavaDesktopString("20121")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20121] = GD0BuiltIn0GDNodes_GetInstance().NODE_20121
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20144] != nil {
                panic(errors.New(JavaDesktopString("20144")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20144] = GD0BuiltIn0GDNodes_GetInstance().NODE_20144
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20258] != nil {
                panic(errors.New(JavaDesktopString("20258")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20258] = GD0BuiltIn1GDNodes_GetInstance().NODE_20258
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20354] != nil {
                panic(errors.New(JavaDesktopString("20354")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20354] = GD0BuiltIn0GDNodes_GetInstance().NODE_20354
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20432] != nil {
                panic(errors.New(JavaDesktopString("20432")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20432] = GD0BuiltIn0GDNodes_GetInstance().NODE_20432
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20455] != nil {
                panic(errors.New(JavaDesktopString("20455")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20455] = GD0BuiltIn1GDNodes_GetInstance().NODE_20455
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20497] != nil {
                panic(errors.New(JavaDesktopString("20497")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20497] = GD0BuiltIn1GDNodes_GetInstance().NODE_20497
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20520] != nil {
                panic(errors.New(JavaDesktopString("20520")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20520] = GD0BuiltIn0GDNodes_GetInstance().NODE_20520
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20543] != nil {
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                panic(errors.New(JavaDesktopString("20543")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20543] = GD0BuiltIn0GDNodes_GetInstance().NODE_20543
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20603] != nil {
                panic(errors.New(JavaDesktopString("20603")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20603] = GD0BuiltIn0GDNodes_GetInstance().NODE_20603
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20699] != nil {
                panic(errors.New(JavaDesktopString("20699")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20699] = GD0BuiltIn1GDNodes_GetInstance().NODE_20699
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20722] != nil {
                panic(errors.New(JavaDesktopString("20722")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20722] = GD0BuiltIn0GDNodes_GetInstance().NODE_20722
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20744] != nil {
                panic(errors.New(JavaDesktopString("20744")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20744] = GD0BuiltIn0GDNodes_GetInstance().NODE_20744
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20805] != nil {
                panic(errors.New(JavaDesktopString("20805")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20805] = GD0BuiltIn1GDNodes_GetInstance().NODE_20805
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20828] != nil {
                panic(errors.New(JavaDesktopString("20828")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20828] = GD0BuiltIn1GDNodes_GetInstance().NODE_20828
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20877] != nil {
                panic(errors.New(JavaDesktopString("20877")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20877] = GD0BuiltIn1GDNodes_GetInstance().NODE_20877
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20991] != nil {
                panic(errors.New(JavaDesktopString("20991")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20991] = GD0BuiltIn0GDNodes_GetInstance().NODE_20991
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_21014] != nil {
                panic(errors.New(JavaDesktopString("21014")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21014] = GD0BuiltIn0GDNodes_GetInstance().NODE_21014
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_21072] != nil {
                panic(errors.New(JavaDesktopString("21072")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21072] = GD0BuiltIn0GDNodes_GetInstance().NODE_21072
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_21095] != nil {
                panic(errors.New(JavaDesktopString("21095")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21095] = GD0BuiltIn1GDNodes_GetInstance().NODE_21095
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node21119"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>] = GD0BuiltIn1GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_21172] != nil {
                panic(errors.New(JavaDesktopString("21172")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21172] = GD0BuiltIn0GDNodes_GetInstance().NODE_21172
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_21241] != nil {
                panic(errors.New(JavaDesktopString("21241")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21241] = GD0BuiltIn0GDNodes_GetInstance().NODE_21241
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_21267] != nil {
                panic(errors.New(JavaDesktopString("21267")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21267] = GD0BuiltIn1GDNodes_GetInstance().NODE_21267
            this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.CONSTRUCTOR)
            return
        }(); tryControl1 == 1 {
            return this
        }
    return this
}


var GD0SpecialAnimationOtherEventGDNodes_classInit JavaClassInit
func GD0SpecialAnimationOtherEventGDNodes_EnsureInitialized() {
GD0SpecialAnimationOtherEventGDNodes_classInit.Ensure(func() {
GD0SpecialAnimationOtherEventGDNodes_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0SpecialAnimationOtherEventGDNodes_Instance_Access() *any { GD0SpecialAnimationOtherEventGDNodes_EnsureInitialized(); return &amp;GD0SpecialAnimationOtherEventGDNodes_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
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

//LayoutOtherEvent name=Title
type GD1SpecialAnimationOtherEventGDNodes struct {
    SpecialAnimation
    StringUtil *StringUtil
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    GameTickDisplayInfoSingleton *GameTickDisplayInfoSingleton
    SmallIntegerSingletonFactory *SmallIntegerSingletonFactory
    ObjectStrings *GDObjectStrings
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    Globals *GD1SpecialAnimationGlobals
    GdObjectsFactory *GD1GDObjectsFactory
    ImageResources *GD1SpecialAnimationImageResources
    Resources *GD1SpecialAnimationGDResources
}

var GD1SpecialAnimationOtherEventGDNodes_Instance any 

func (this *GD1SpecialAnimationOtherEventGDNodes) initFields() {
    this.StringUtil = StringUtil_GetInstance()
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_GetInstance()
    this.SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_GetInstance()
    this.ObjectStrings = GDObjectStrings_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.Globals = GD1SpecialAnimationGlobals_GetInstance()
    this.GdObjectsFactory = GD1GDObjectsFactory_GetInstance()
    this.ImageResources = GD1SpecialAnimationImageResources_GetInstance()
    this.Resources = GD1SpecialAnimationGDResources_GetInstance()
}


func GD1SpecialAnimationOtherEventGDNodes_GetInstance() *GD1SpecialAnimationOtherEventGDNodes {
GD1SpecialAnimationOtherEventGDNodes_EnsureInitialized()

        if (*GD1SpecialAnimationOtherEventGDNodes_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD1SpecialAnimationOtherEventGDNodes_Instance_Access()) = NewGD1SpecialAnimationOtherEventGDNodes()
        }
        return func() *GD1SpecialAnimationOtherEventGDNodes { value := any((*GD1SpecialAnimationOtherEventGDNodes_Instance_Access())); if value == nil { var zero *GD1SpecialAnimationOtherEventGDNodes; return zero }; return value.(*GD1SpecialAnimationOtherEventGDNodes) }()
}


func NewGD1SpecialAnimationOtherEventGDNodes() *GD1SpecialAnimationOtherEventGDNodes {
javaObject := new(GD1SpecialAnimationOtherEventGDNodes)
 return JavaInit_NewGD1SpecialAnimationOtherEventGDNodes(javaObject, javaObject) }
func JavaInit_NewGD1SpecialAnimationOtherEventGDNodes(this *GD1SpecialAnimationOtherEventGDNodes, javaSelf any) *GD1SpecialAnimationOtherEventGDNodes {
GD1SpecialAnimationOtherEventGDNodes_EnsureInitialized()

    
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
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_22250] != nil {
                panic(errors.New(JavaDesktopString("22250")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_22250] = GD1BuiltIn0GDNodes_GetInstance().NODE_22250
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_22387] != nil {
                panic(errors.New(JavaDesktopString("22387")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_22387] = GD1BuiltIn1GDNodes_GetInstance().NODE_22387
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_22424] != nil {
                panic(errors.New(JavaDesktopString("22424")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_22424] = GD1BuiltIn0GDNodes_GetInstance().NODE_22424
            this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.CONSTRUCTOR)
            return
        }(); tryControl1 == 1 {
            return this
        }
    return this
}


var GD1SpecialAnimationOtherEventGDNodes_classInit JavaClassInit
func GD1SpecialAnimationOtherEventGDNodes_EnsureInitialized() {
GD1SpecialAnimationOtherEventGDNodes_classInit.Ensure(func() {
GD1SpecialAnimationOtherEventGDNodes_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD1SpecialAnimationOtherEventGDNodes_Instance_Access() *any { GD1SpecialAnimationOtherEventGDNodes_EnsureInitialized(); return &amp;GD1SpecialAnimationOtherEventGDNodes_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>
