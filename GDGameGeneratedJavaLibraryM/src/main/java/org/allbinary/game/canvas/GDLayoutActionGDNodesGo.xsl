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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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
type GD0SpecialAnimationActionGDNodes struct {
    SpecialAnimation
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    AbeClientInformation AbeClientInformationInterface
}

var GD0SpecialAnimationActionGDNodes_Instance any 

func (this *GD0SpecialAnimationActionGDNodes) initFields() {
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.AbeClientInformation = func() AbeClientInformationInterface { value := any((*GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION_Access())); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
}


func GD0SpecialAnimationActionGDNodes_GetInstance() *GD0SpecialAnimationActionGDNodes {
GD0SpecialAnimationActionGDNodes_EnsureInitialized()

        if (*GD0SpecialAnimationActionGDNodes_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0SpecialAnimationActionGDNodes_Instance_Access()) = NewGD0SpecialAnimationActionGDNodes()
        }
        return func() *GD0SpecialAnimationActionGDNodes { value := any((*GD0SpecialAnimationActionGDNodes_Instance_Access())); if value == nil { var zero *GD0SpecialAnimationActionGDNodes; return zero }; return value.(*GD0SpecialAnimationActionGDNodes) }()
}


func NewGD0SpecialAnimationActionGDNodes() *GD0SpecialAnimationActionGDNodes {
javaObject := new(GD0SpecialAnimationActionGDNodes)
 return JavaInit_NewGD0SpecialAnimationActionGDNodes(javaObject, javaObject) }
func JavaInit_NewGD0SpecialAnimationActionGDNodes(this *GD0SpecialAnimationActionGDNodes, javaSelf any) *GD0SpecialAnimationActionGDNodes {
GD0SpecialAnimationActionGDNodes_EnsureInitialized()

    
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
            var globalImageResources *GDGlobalSpecialAnimationImageResources = GDGlobalSpecialAnimationImageResources_GetInstanceOrCreate(); _ = globalImageResources
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17130"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>] = GD0Action0GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17144"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>] = GD0Action0GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17158"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>] = GD0Action1GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17176"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>] = GD0Action1GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17194"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>] = GD0Action0GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17212"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>] = GD0Action0GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17230"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>] = GD0Action0GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17248"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>] = GD0Action1GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17266"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>] = GD0Action1GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17284"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>] = GD0Action0GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17302"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>] = GD0Action0GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17320"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>] = GD0Action0GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17338"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>] = GD0Action1GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17421"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>] = GD0Action0GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17439"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>] = GD0Action1GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17466"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>] = GD0Action1GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17484"/><xsl:text>")))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>] = GD0Action0GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17511"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>] = GD0Action0GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17529"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>] = GD0Action1GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17556"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>] = GD0Action1GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17574"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>] = GD0Action0GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_17634] != nil {
                panic(errors.New(JavaDesktopString("17634")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17634] = GD0Action0GDNodes_GetInstance().NODE_17634
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_17699] != nil {
                panic(errors.New(JavaDesktopString("17699")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17699] = GD0Action1GDNodes_GetInstance().NODE_17699
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_17727] != nil {
                panic(errors.New(JavaDesktopString("17727")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17727] = GD0Action1GDNodes_GetInstance().NODE_17727
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_17748] != nil {
                panic(errors.New(JavaDesktopString("17748")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17748] = GD0Action1GDNodes_GetInstance().NODE_17748
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_17778] != nil {
                panic(errors.New(JavaDesktopString("17778")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17778] = GD0Action1GDNodes_GetInstance().NODE_17778
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node17836"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>] = GD0Action1GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_17864] != nil {
                panic(errors.New(JavaDesktopString("17864")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17864] = GD0Action0GDNodes_GetInstance().NODE_17864
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_17885] != nil {
                panic(errors.New(JavaDesktopString("17885")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17885] = GD0Action1GDNodes_GetInstance().NODE_17885
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_17915] != nil {
                panic(errors.New(JavaDesktopString("17915")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17915] = GD0Action1GDNodes_GetInstance().NODE_17915
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_17933] != nil {
                panic(errors.New(JavaDesktopString("17933")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_17933] = GD0Action0GDNodes_GetInstance().NODE_17933
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>] = GD0Action1GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18027] != nil {
                panic(errors.New(JavaDesktopString("18027")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18027] = GD0Action1GDNodes_GetInstance().NODE_18027
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18045] != nil {
                panic(errors.New(JavaDesktopString("18045")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18045] = GD0Action1GDNodes_GetInstance().NODE_18045
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18067] != nil {
                panic(errors.New(JavaDesktopString("18067")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18067] = GD0Action1GDNodes_GetInstance().NODE_18067
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18085] != nil {
                panic(errors.New(JavaDesktopString("18085")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18085] = GD0Action1GDNodes_GetInstance().NODE_18085
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18107] != nil {
                panic(errors.New(JavaDesktopString("18107")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18107] = GD0Action1GDNodes_GetInstance().NODE_18107
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18132] != nil {
                panic(errors.New(JavaDesktopString("18132")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18132] = GD0Action0GDNodes_GetInstance().NODE_18132
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18150] != nil {
                panic(errors.New(JavaDesktopString("18150")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18150] = GD0Action0GDNodes_GetInstance().NODE_18150
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18168] != nil {
                panic(errors.New(JavaDesktopString("18168")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18168] = GD0Action1GDNodes_GetInstance().NODE_18168
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18264] != nil {
                panic(errors.New(JavaDesktopString("18264")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18264] = GD0Action0GDNodes_GetInstance().NODE_18264
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18282] != nil {
                panic(errors.New(JavaDesktopString("18282")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18282] = GD0Action0GDNodes_GetInstance().NODE_18282
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18324] != nil {
                panic(errors.New(JavaDesktopString("18324")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18324] = GD0Action0GDNodes_GetInstance().NODE_18324
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18338] != nil {
                panic(errors.New(JavaDesktopString("18338")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18338] = GD0Action1GDNodes_GetInstance().NODE_18338
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18350] != nil {
                panic(errors.New(JavaDesktopString("18350")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18350] = GD0Action0GDNodes_GetInstance().NODE_18350
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18362] != nil {
                panic(errors.New(JavaDesktopString("18362")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18362] = GD0Action0GDNodes_GetInstance().NODE_18362
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18402] != nil {
                panic(errors.New(JavaDesktopString("18402")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18402] = GD0Action0GDNodes_GetInstance().NODE_18402
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18420] != nil {
                panic(errors.New(JavaDesktopString("18420")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18420] = GD0Action0GDNodes_GetInstance().NODE_18420
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18438] != nil {
                panic(errors.New(JavaDesktopString("18438")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18438] = GD0Action1GDNodes_GetInstance().NODE_18438
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18506] != nil {
                panic(errors.New(JavaDesktopString("18506")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18506] = GD0Action1GDNodes_GetInstance().NODE_18506
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18528] != nil {
                panic(errors.New(JavaDesktopString("18528")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18528] = GD0Action1GDNodes_GetInstance().NODE_18528
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node18556"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>] = GD0Action1GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18574] != nil {
                panic(errors.New(JavaDesktopString("18574")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18574] = GD0Action0GDNodes_GetInstance().NODE_18574
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18592] != nil {
                panic(errors.New(JavaDesktopString("18592")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18592] = GD0Action0GDNodes_GetInstance().NODE_18592
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18660] != nil {
                panic(errors.New(JavaDesktopString("18660")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18660] = GD0Action0GDNodes_GetInstance().NODE_18660
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18682] != nil {
                panic(errors.New(JavaDesktopString("18682")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18682] = GD0Action0GDNodes_GetInstance().NODE_18682
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18716] != nil {
                panic(errors.New(JavaDesktopString("18716")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18716] = GD0Action1GDNodes_GetInstance().NODE_18716
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18734] != nil {
                panic(errors.New(JavaDesktopString("18734")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18734] = GD0Action0GDNodes_GetInstance().NODE_18734
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18752] != nil {
                panic(errors.New(JavaDesktopString("18752")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18752] = GD0Action0GDNodes_GetInstance().NODE_18752
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node18820"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>] = GD0Action0GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18842] != nil {
                panic(errors.New(JavaDesktopString("18842")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18842] = GD0Action0GDNodes_GetInstance().NODE_18842
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18860] != nil {
                panic(errors.New(JavaDesktopString("18860")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18860] = GD0Action0GDNodes_GetInstance().NODE_18860
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18895] != nil {
                panic(errors.New(JavaDesktopString("18895")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18895] = GD0Action1GDNodes_GetInstance().NODE_18895
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18909] != nil {
                panic(errors.New(JavaDesktopString("18909")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18909] = GD0Action1GDNodes_GetInstance().NODE_18909
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_18993] != nil {
                panic(errors.New(JavaDesktopString("18993")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_18993] = GD0Action0GDNodes_GetInstance().NODE_18993
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19011] != nil {
                panic(errors.New(JavaDesktopString("19011")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19011] = GD0Action0GDNodes_GetInstance().NODE_19011
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19052] != nil {
                panic(errors.New(JavaDesktopString("19052")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19052] = GD0Action0GDNodes_GetInstance().NODE_19052
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19095] != nil {
                panic(errors.New(JavaDesktopString("19095")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19095] = GD0Action1GDNodes_GetInstance().NODE_19095
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19113] != nil {
                panic(errors.New(JavaDesktopString("19113")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19113] = GD0Action0GDNodes_GetInstance().NODE_19113
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19190] != nil {
                panic(errors.New(JavaDesktopString("19190")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19190] = GD0Action0GDNodes_GetInstance().NODE_19190
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19259] != nil {
                panic(errors.New(JavaDesktopString("19259")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19259] = GD0Action1GDNodes_GetInstance().NODE_19259
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19277] != nil {
                panic(errors.New(JavaDesktopString("19277")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19277] = GD0Action1GDNodes_GetInstance().NODE_19277
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19319] != nil {
                panic(errors.New(JavaDesktopString("19319")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19319] = GD0Action1GDNodes_GetInstance().NODE_19319
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19337] != nil {
                panic(errors.New(JavaDesktopString("19337")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19337] = GD0Action1GDNodes_GetInstance().NODE_19337
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19379] != nil {
                panic(errors.New(JavaDesktopString("19379")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19379] = GD0Action1GDNodes_GetInstance().NODE_19379
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19397] != nil {
                panic(errors.New(JavaDesktopString("19397")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19397] = GD0Action1GDNodes_GetInstance().NODE_19397
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19439] != nil {
                panic(errors.New(JavaDesktopString("19439")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19439] = GD0Action1GDNodes_GetInstance().NODE_19439
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19457] != nil {
                panic(errors.New(JavaDesktopString("19457")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19457] = GD0Action1GDNodes_GetInstance().NODE_19457
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19499] != nil {
                panic(errors.New(JavaDesktopString("19499")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19499] = GD0Action1GDNodes_GetInstance().NODE_19499
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19517] != nil {
                panic(errors.New(JavaDesktopString("19517")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19517] = GD0Action1GDNodes_GetInstance().NODE_19517
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19578] != nil {
                panic(errors.New(JavaDesktopString("19578")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19578] = GD0Action1GDNodes_GetInstance().NODE_19578
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19592] != nil {
                panic(errors.New(JavaDesktopString("19592")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19592] = GD0Action0GDNodes_GetInstance().NODE_19592
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19606] != nil {
                panic(errors.New(JavaDesktopString("19606")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19606] = GD0Action1GDNodes_GetInstance().NODE_19606
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19620] != nil {
                panic(errors.New(JavaDesktopString("19620")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19620] = GD0Action0GDNodes_GetInstance().NODE_19620
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19634] != nil {
                panic(errors.New(JavaDesktopString("19634")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19634] = GD0Action0GDNodes_GetInstance().NODE_19634
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19699] != nil {
                panic(errors.New(JavaDesktopString("19699")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19699] = GD0Action1GDNodes_GetInstance().NODE_19699
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node19766"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>] = GD0Action1GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19833] != nil {
                panic(errors.New(JavaDesktopString("19833")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19833] = GD0Action0GDNodes_GetInstance().NODE_19833
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19855] != nil {
                panic(errors.New(JavaDesktopString("19855")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19855] = GD0Action1GDNodes_GetInstance().NODE_19855
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_19948] != nil {
                panic(errors.New(JavaDesktopString("19948")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_19948] = GD0Action1GDNodes_GetInstance().NODE_19948
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20010] != nil {
                panic(errors.New(JavaDesktopString("20010")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20010] = GD0Action0GDNodes_GetInstance().NODE_20010
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20072] != nil {
                panic(errors.New(JavaDesktopString("20072")))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20072] = GD0Action0GDNodes_GetInstance().NODE_20072
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20094] != nil {
                panic(errors.New(JavaDesktopString("20094")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20094] = GD0Action0GDNodes_GetInstance().NODE_20094
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20168] != nil {
                panic(errors.New(JavaDesktopString("20168")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20168] = GD0Action1GDNodes_GetInstance().NODE_20168
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20182] != nil {
                panic(errors.New(JavaDesktopString("20182")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20182] = GD0Action0GDNodes_GetInstance().NODE_20182
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20196] != nil {
                panic(errors.New(JavaDesktopString("20196")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20196] = GD0Action1GDNodes_GetInstance().NODE_20196
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node20214"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>] = GD0Action0GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20232] != nil {
                panic(errors.New(JavaDesktopString("20232")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20232] = GD0Action0GDNodes_GetInstance().NODE_20232
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20282] != nil {
                panic(errors.New(JavaDesktopString("20282")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20282] = GD0Action0GDNodes_GetInstance().NODE_20282
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20296] != nil {
                panic(errors.New(JavaDesktopString("20296")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20296] = GD0Action1GDNodes_GetInstance().NODE_20296
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node20310"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>] = GD0Action0GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20328] != nil {
                panic(errors.New(JavaDesktopString("20328")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20328] = GD0Action1GDNodes_GetInstance().NODE_20328
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20378] != nil {
                panic(errors.New(JavaDesktopString("20378")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20378] = GD0Action1GDNodes_GetInstance().NODE_20378
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20392] != nil {
                panic(errors.New(JavaDesktopString("20392")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20392] = GD0Action0GDNodes_GetInstance().NODE_20392
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20406] != nil {
                panic(errors.New(JavaDesktopString("20406")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20406] = GD0Action1GDNodes_GetInstance().NODE_20406
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20437] != nil {
                panic(errors.New(JavaDesktopString("20437")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20437] = GD0Action1GDNodes_GetInstance().NODE_20437
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20478] != nil {
                panic(errors.New(JavaDesktopString("20478")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20478] = GD0Action1GDNodes_GetInstance().NODE_20478
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20525] != nil {
                panic(errors.New(JavaDesktopString("20525")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20525] = GD0Action1GDNodes_GetInstance().NODE_20525
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20566] != nil {
                panic(errors.New(JavaDesktopString("20566")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20566] = GD0Action1GDNodes_GetInstance().NODE_20566
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20580] != nil {
                panic(errors.New(JavaDesktopString("20580")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20580] = GD0Action0GDNodes_GetInstance().NODE_20580
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20627] != nil {
                panic(errors.New(JavaDesktopString("20627")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20627] = GD0Action1GDNodes_GetInstance().NODE_20627
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20641] != nil {
                panic(errors.New(JavaDesktopString("20641")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20641] = GD0Action0GDNodes_GetInstance().NODE_20641
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20655] != nil {
                panic(errors.New(JavaDesktopString("20655")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20655] = GD0Action1GDNodes_GetInstance().NODE_20655
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20673] != nil {
                panic(errors.New(JavaDesktopString("20673")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20673] = GD0Action0GDNodes_GetInstance().NODE_20673
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20767] != nil {
                panic(errors.New(JavaDesktopString("20767")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20767] = GD0Action1GDNodes_GetInstance().NODE_20767
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20789] != nil {
                panic(errors.New(JavaDesktopString("20789")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20789] = GD0Action1GDNodes_GetInstance().NODE_20789
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20810] != nil {
                panic(errors.New(JavaDesktopString("20810")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20810] = GD0Action0GDNodes_GetInstance().NODE_20810
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20847] != nil {
                panic(errors.New(JavaDesktopString("20847")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20847] = GD0Action1GDNodes_GetInstance().NODE_20847
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20901] != nil {
                panic(errors.New(JavaDesktopString("20901")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20901] = GD0Action0GDNodes_GetInstance().NODE_20901
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20915] != nil {
                panic(errors.New(JavaDesktopString("20915")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20915] = GD0Action1GDNodes_GetInstance().NODE_20915
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20929] != nil {
                panic(errors.New(JavaDesktopString("20929")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20929] = GD0Action1GDNodes_GetInstance().NODE_20929
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20947] != nil {
                panic(errors.New(JavaDesktopString("20947")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20947] = GD0Action1GDNodes_GetInstance().NODE_20947
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_20965] != nil {
                panic(errors.New(JavaDesktopString("20965")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_20965] = GD0Action1GDNodes_GetInstance().NODE_20965
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_21037] != nil {
                panic(errors.New(JavaDesktopString("21037")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21037] = GD0Action1GDNodes_GetInstance().NODE_21037
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>] != nil {
                panic(errors.New(JavaDesktopString("</xsl:text><xsl:value-of select="$node21053"/><xsl:text>")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>] = GD0Action0GDNodes_GetInstance().NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_21100] != nil {
                panic(errors.New(JavaDesktopString("21100")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21100] = GD0Action0GDNodes_GetInstance().NODE_21100
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_21224] != nil {
                panic(errors.New(JavaDesktopString("21224")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21224] = GD0Action0GDNodes_GetInstance().NODE_21224
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_21272] != nil {
                panic(errors.New(JavaDesktopString("21272")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21272] = GD0Action0GDNodes_GetInstance().NODE_21272
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_21290] != nil {
                panic(errors.New(JavaDesktopString("21290")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_21290] = GD0Action0GDNodes_GetInstance().NODE_21290
            this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.CONSTRUCTOR)
            return
        }(); tryControl1 == 1 {
            return this
        }
    return this
}


var GD0SpecialAnimationActionGDNodes_classInit JavaClassInit
func GD0SpecialAnimationActionGDNodes_EnsureInitialized() {
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>GD0SpecialAnimationActionGDNodes_classInit.Ensure(func() {
GD0SpecialAnimationActionGDNodes_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0SpecialAnimationActionGDNodes_Instance_Access() *any { GD0SpecialAnimationActionGDNodes_EnsureInitialized(); return &amp;GD0SpecialAnimationActionGDNodes_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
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
type GD1SpecialAnimationActionGDNodes struct {
    SpecialAnimation
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    GdExtensionGDNodes *GDExtensionGDNodes
    AbeClientInformation AbeClientInformationInterface
}

var GD1SpecialAnimationActionGDNodes_Instance any 

func (this *GD1SpecialAnimationActionGDNodes) initFields() {
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.GdExtensionGDNodes = GDExtensionGDNodes_GetInstance()
    this.AbeClientInformation = func() AbeClientInformationInterface { value := any((*GDGameSoftwareInfo_TEMP_HACK_CLIENT_INFORMATION_Access())); if value == nil { var zero AbeClientInformationInterface; return zero }; return value.(AbeClientInformationInterface) }()
}


func GD1SpecialAnimationActionGDNodes_GetInstance() *GD1SpecialAnimationActionGDNodes {
GD1SpecialAnimationActionGDNodes_EnsureInitialized()

        if (*GD1SpecialAnimationActionGDNodes_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD1SpecialAnimationActionGDNodes_Instance_Access()) = NewGD1SpecialAnimationActionGDNodes()
        }
        return func() *GD1SpecialAnimationActionGDNodes { value := any((*GD1SpecialAnimationActionGDNodes_Instance_Access())); if value == nil { var zero *GD1SpecialAnimationActionGDNodes; return zero }; return value.(*GD1SpecialAnimationActionGDNodes) }()
}


func NewGD1SpecialAnimationActionGDNodes() *GD1SpecialAnimationActionGDNodes {
javaObject := new(GD1SpecialAnimationActionGDNodes)
 return JavaInit_NewGD1SpecialAnimationActionGDNodes(javaObject, javaObject) }
func JavaInit_NewGD1SpecialAnimationActionGDNodes(this *GD1SpecialAnimationActionGDNodes, javaSelf any) *GD1SpecialAnimationActionGDNodes {
GD1SpecialAnimationActionGDNodes_EnsureInitialized()

    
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
            var globalImageResources *GDGlobalSpecialAnimationImageResources = GDGlobalSpecialAnimationImageResources_GetInstanceOrCreate(); _ = globalImageResources
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_22266] != nil {
                panic(errors.New(JavaDesktopString("22266")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_22266] = GD1Action1GDNodes_GetInstance().NODE_22266
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_22284] != nil {
                panic(errors.New(JavaDesktopString("22284")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_22284] = GD1Action0GDNodes_GetInstance().NODE_22284
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_22302] != nil {
                panic(errors.New(JavaDesktopString("22302")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_22302] = GD1Action0GDNodes_GetInstance().NODE_22302
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_22320] != nil {
                panic(errors.New(JavaDesktopString("22320")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_22320] = GD1Action0GDNodes_GetInstance().NODE_22320
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_22338] != nil {
                panic(errors.New(JavaDesktopString("22338")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_22338] = GD1Action1GDNodes_GetInstance().NODE_22338
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_22406] != nil {
                panic(errors.New(JavaDesktopString("22406")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_22406] = GD1Action1GDNodes_GetInstance().NODE_22406
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_22440] != nil {
                panic(errors.New(JavaDesktopString("22440")))
            }
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_22440] = GD1Action0GDNodes_GetInstance().NODE_22440
            this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.CONSTRUCTOR)
            return
        }(); tryControl1 == 1 {
            return this
        }
    return this
}


var GD1SpecialAnimationActionGDNodes_classInit JavaClassInit
func GD1SpecialAnimationActionGDNodes_EnsureInitialized() {
GD1SpecialAnimationActionGDNodes_classInit.Ensure(func() {
GD1SpecialAnimationActionGDNodes_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD1SpecialAnimationActionGDNodes_Instance_Access() *any { GD1SpecialAnimationActionGDNodes_EnsureInitialized(); return &amp;GD1SpecialAnimationActionGDNodes_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>
