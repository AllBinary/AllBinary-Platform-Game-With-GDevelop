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
<xsl:when test="$index=0 and $GD_EXTERNAL_LAYOUT_INDEX=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=0 and $GD_EXTERNAL_LAYOUT_INDEX=1"><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExternalLinkLayoutGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *externalLayouts - externalLayoutsGDNodes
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

//LayoutExternalEvent name=Phase1
type GD0Game0ExternalLinkLayoutGDNode struct {
    LogUtil *LogUtil
    CommonStrings *CommonStrings
    StringUtil *StringUtil
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
}

var GD0Game0ExternalLinkLayoutGDNode_Instance any 

func (this *GD0Game0ExternalLinkLayoutGDNode) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    this.StringUtil = StringUtil_GetInstance()
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.Globals = GD0SpecialAnimationGlobals_GetInstance()
    this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
}


func GD0Game0ExternalLinkLayoutGDNode_GetInstance() *GD0Game0ExternalLinkLayoutGDNode {
GD0Game0ExternalLinkLayoutGDNode_EnsureInitialized()

        if (*GD0Game0ExternalLinkLayoutGDNode_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0Game0ExternalLinkLayoutGDNode_Instance_Access()) = NewGD0Game0ExternalLinkLayoutGDNode()
        }
        return func() *GD0Game0ExternalLinkLayoutGDNode { value := any((*GD0Game0ExternalLinkLayoutGDNode_Instance_Access())); if value == nil { var zero *GD0Game0ExternalLinkLayoutGDNode; return zero }; return value.(*GD0Game0ExternalLinkLayoutGDNode) }()
}


func NewGD0Game0ExternalLinkLayoutGDNode() *GD0Game0ExternalLinkLayoutGDNode {
javaObject := new(GD0Game0ExternalLinkLayoutGDNode)
 return JavaInit_NewGD0Game0ExternalLinkLayoutGDNode(javaObject, javaObject) }
func JavaInit_NewGD0Game0ExternalLinkLayoutGDNode(this *GD0Game0ExternalLinkLayoutGDNode, javaSelf any) *GD0Game0ExternalLinkLayoutGDNode {
GD0Game0ExternalLinkLayoutGDNode_EnsureInitialized()

    
    this.initFields()
    return this
}


func (this *GD0Game0ExternalLinkLayoutGDNode) Init(imageResources *GD0SpecialAnimationImageResources, resources *GD0SpecialAnimationGDResources) {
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
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_106] != nil {
                panic(errors.New(JavaDesktopString("106")))
            }
            var NODE_106 IGDNode = NewGD0Game0ExternalLinkLayoutGDNode_Anonymous1(this, NewGDNode(106)); _ = NODE_106
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_106] = NODE_106
            this.Globals.LandscapeBasesGDNode = NODE_106
            this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.CONSTRUCTOR)
            return
        }(); tryControl1 == 1 {
            return
        }
}

// Java anonymous class body: new GDNode() { ... }
type GD0Game0ExternalLinkLayoutGDNode_Anonymous1 struct {
    GDNode
    Outer *GD0Game0ExternalLinkLayoutGDNode
    jfield_imageResources *GD0SpecialAnimationImageResources
    jfield_resources *GD0SpecialAnimationGDResources
    jfield_EVENT_AS_STRING_106 string
}

func NewGD0Game0ExternalLinkLayoutGDNode_Anonymous1(outer *GD0Game0ExternalLinkLayoutGDNode, base *GDNode) *GD0Game0ExternalLinkLayoutGDNode_Anonymous1 {
javaObject := new(GD0Game0ExternalLinkLayoutGDNode_Anonymous1)
 return JavaInit_NewGD0Game0ExternalLinkLayoutGDNode_Anonymous1(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0Game0ExternalLinkLayoutGDNode_Anonymous1(this *GD0Game0ExternalLinkLayoutGDNode_Anonymous1, javaSelf any, outer *GD0Game0ExternalLinkLayoutGDNode, base *GDNode) *GD0Game0ExternalLinkLayoutGDNode_Anonymous1 {
GD0Game0ExternalLinkLayoutGDNode_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_imageResources = GD0SpecialAnimationImageResources_GetInstance()
    this.jfield_resources = GD0SpecialAnimationGDResources_GetInstance()
    this.jfield_EVENT_AS_STRING_106 = "Event - nodeId=N65642 - 106 position=1 totalRecursions=-1 type= disable="
    return this
}

            // throws Exception
            func (jself *GD0Game0ExternalLinkLayoutGDNode_Anonymous1) Process() bool {
                this := jself.Outer
                _ = this
                jfield_imageResources := jself.jfield_imageResources
                _ = jfield_imageResources
                jfield_resources := jself.jfield_resources
                _ = jfield_resources
                jfield_EVENT_AS_STRING_106 := jself.jfield_EVENT_AS_STRING_106
                _ = jfield_EVENT_AS_STRING_106
                    this.LogUtil.PutF(jfield_EVENT_AS_STRING_106 + "LandscapeBases", this, this.CommonStrings.PROCESS)
                    GD0GameExternal0CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal1CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal2CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal3CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal4CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal5CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal6CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal7CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal8CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal9CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal10CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal11CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal12CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal13CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal14CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal15CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal16CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal17CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal18CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal19CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal20CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal21CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal22CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal23CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal24CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal25CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal26CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal27CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal28CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal29CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal30CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal31CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal32CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal33CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal34CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal35CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal36CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal37CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal38CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal39CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal40CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal41CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal42CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal43CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal44CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal45CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal46CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                    GD0GameExternal47CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal48CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal49CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal50CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal51CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal52CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal53CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal54CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal55CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal56CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal57CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal58CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal59CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal60CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal61CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal62CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal63CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal64CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal65CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal66CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal67CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal68CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal69CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal70CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal71CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal72CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal73CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal74CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal75CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal76CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal77CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal78CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal79CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal80CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal81CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal82CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal83CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal84CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal85CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal86CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal87CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal88CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal89CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal90CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal91CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal92CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal93CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal94CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal95CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal96CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal97CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal98CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal99CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal100CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal101CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal102CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal103CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal104CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal105CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal106CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal107CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal108CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal109CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal110CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal111CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal112CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal113CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal114CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal115CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal116CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal117CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal118CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal119CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal120CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal121CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal122CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal123CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal124CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal125CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal126CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal127CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal128CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal129CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal130CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal131CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal132CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal133CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal134CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal135CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal136CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal137CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal138CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal139CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal140CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal141CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal142CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal143CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal144CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                    GD0GameExternal145CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal146CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal147CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal148CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal149CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal150CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal151CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal152CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal153CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal154CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal155CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal156CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal157CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal158CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal159CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal160CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal161CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal162CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal163CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal164CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal165CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal166CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal167CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal168CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal169CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal170CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal171CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal172CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal173CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal174CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal175CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal176CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal177CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal178CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal179CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal180CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal181CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal182CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal183CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal184CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal185CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal186CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal187CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal188CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal189CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal190CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal191CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal192CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal193CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal194CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal195CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal196CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal197CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal198CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal199CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal200CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal201CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal202CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal203CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal204CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal205CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal206CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal207CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal208CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal209CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal210CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal211CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal212CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal213CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal214CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal215CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    return true
            }


var GD0Game0ExternalLinkLayoutGDNode_classInit JavaClassInit
func GD0Game0ExternalLinkLayoutGDNode_EnsureInitialized() {
GD0Game0ExternalLinkLayoutGDNode_classInit.Ensure(func() {
GD0Game0ExternalLinkLayoutGDNode_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0Game0ExternalLinkLayoutGDNode_Instance_Access() *any { GD0Game0ExternalLinkLayoutGDNode_EnsureInitialized(); return &amp;GD0Game0ExternalLinkLayoutGDNode_Instance }
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>/*
 *externalLayouts - externalLayoutsGDNodes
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

//LayoutExternalEvent name=Phase1
type GD0Game1ExternalLinkLayoutGDNode struct {
    LogUtil *LogUtil
    CommonStrings *CommonStrings
    StringUtil *StringUtil
    NullUtil *NullUtil
    ArrayUtil *ArrayUtil
    GdUtil *GDUtil
    GameGlobals *GDGameGlobals
    Globals *GD0SpecialAnimationGlobals
    GdObjectsFactory *GD0GDObjectsFactory
}

var GD0Game1ExternalLinkLayoutGDNode_Instance any 

func (this *GD0Game1ExternalLinkLayoutGDNode) initFields() {
    this.LogUtil = LogUtil_GetInstance()
    this.CommonStrings = CommonStrings_GetInstance()
    this.StringUtil = StringUtil_GetInstance()
    this.NullUtil = NullUtil_GetInstance()
    this.ArrayUtil = ArrayUtil_GetInstance()
    this.GdUtil = GDUtil_GetInstance()
    this.GameGlobals = GDGameGlobals_GetInstance()
    this.Globals = GD0SpecialAnimationGlobals_GetInstance()
    this.GdObjectsFactory = GD0GDObjectsFactory_GetInstance()
}


func GD0Game1ExternalLinkLayoutGDNode_GetInstance() *GD0Game1ExternalLinkLayoutGDNode {
GD0Game1ExternalLinkLayoutGDNode_EnsureInitialized()

        if (*GD0Game1ExternalLinkLayoutGDNode_Instance_Access()) == NullUtil_GetInstance().NULL_OBJECT {
            (*GD0Game1ExternalLinkLayoutGDNode_Instance_Access()) = NewGD0Game1ExternalLinkLayoutGDNode()
        }
        return func() *GD0Game1ExternalLinkLayoutGDNode { value := any((*GD0Game1ExternalLinkLayoutGDNode_Instance_Access())); if value == nil { var zero *GD0Game1ExternalLinkLayoutGDNode; return zero }; return value.(*GD0Game1ExternalLinkLayoutGDNode) }()
}


func NewGD0Game1ExternalLinkLayoutGDNode() *GD0Game1ExternalLinkLayoutGDNode {
javaObject := new(GD0Game1ExternalLinkLayoutGDNode)
 return JavaInit_NewGD0Game1ExternalLinkLayoutGDNode(javaObject, javaObject) }
func JavaInit_NewGD0Game1ExternalLinkLayoutGDNode(this *GD0Game1ExternalLinkLayoutGDNode, javaSelf any) *GD0Game1ExternalLinkLayoutGDNode {
GD0Game1ExternalLinkLayoutGDNode_EnsureInitialized()

    
    this.initFields()
    return this
}


func (this *GD0Game1ExternalLinkLayoutGDNode) Init(imageResources *GD0SpecialAnimationImageResources, resources *GD0SpecialAnimationGDResources) {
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
            if this.GameGlobals.NodeArray[this.GameGlobals.NODE_7074] != nil {
                panic(errors.New(JavaDesktopString("7074")))
            }
            var NODE_7074 IGDNode = NewGD0Game1ExternalLinkLayoutGDNode_Anonymous1(this, NewGDNode(7074)); _ = NODE_7074
            this.GameGlobals.NodeArray[this.GameGlobals.NODE_7074] = NODE_7074
            this.Globals.PortraitBasesGDNode = NODE_7074
            this.LogUtil.PutF(this.CommonStrings.END, this, this.CommonStrings.CONSTRUCTOR)
            return
        }(); tryControl1 == 1 {
            return
        }
}

// Java anonymous class body: new GDNode() { ... }
type GD0Game1ExternalLinkLayoutGDNode_Anonymous1 struct {
    GDNode
    Outer *GD0Game1ExternalLinkLayoutGDNode
    jfield_imageResources *GD0SpecialAnimationImageResources
    jfield_resources *GD0SpecialAnimationGDResources
    jfield_EVENT_AS_STRING_7074 string
}

func NewGD0Game1ExternalLinkLayoutGDNode_Anonymous1(outer *GD0Game1ExternalLinkLayoutGDNode, base *GDNode) *GD0Game1ExternalLinkLayoutGDNode_Anonymous1 {
javaObject := new(GD0Game1ExternalLinkLayoutGDNode_Anonymous1)
 return JavaInit_NewGD0Game1ExternalLinkLayoutGDNode_Anonymous1(javaObject, javaObject, outer, base) }
func JavaInit_NewGD0Game1ExternalLinkLayoutGDNode_Anonymous1(this *GD0Game1ExternalLinkLayoutGDNode_Anonymous1, javaSelf any, outer *GD0Game1ExternalLinkLayoutGDNode, base *GDNode) *GD0Game1ExternalLinkLayoutGDNode_Anonymous1 {
GD0Game1ExternalLinkLayoutGDNode_EnsureInitialized()

    
    this.GDNode = *base
this.GDNode.JavaDesktopSetSelf(javaSelf)
    this.Outer = outer
    this.jfield_imageResources = GD0SpecialAnimationImageResources_GetInstance()
    this.jfield_resources = GD0SpecialAnimationGDResources_GetInstance()
    this.jfield_EVENT_AS_STRING_7074 = "Event - nodeId=N72610 - 7074 position=2 totalRecursions=-1 type= disable="
    return this
}

            // throws Exception
            func (jself *GD0Game1ExternalLinkLayoutGDNode_Anonymous1) Process() bool {
                this := jself.Outer
                _ = this
                jfield_imageResources := jself.jfield_imageResources
                _ = jfield_imageResources
                jfield_resources := jself.jfield_resources
                _ = jfield_resources
                jfield_EVENT_AS_STRING_7074 := jself.jfield_EVENT_AS_STRING_7074
                _ = jfield_EVENT_AS_STRING_7074
                    this.LogUtil.PutF(jfield_EVENT_AS_STRING_7074 + "PortraitBases", this, this.CommonStrings.PROCESS)
                    GD0GameExternal0CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal1CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal2CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal3CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal4CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal5CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal6CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal7CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal8CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal9CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal10CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal11CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal12CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal13CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal14CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal15CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal16CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal17CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal18CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal19CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal20CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal21CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal22CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal23CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal24CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal25CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal26CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal27CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal28CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal29CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal30CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal31CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal32CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal33CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal34CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal35CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal36CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal37CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal38CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal39CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal40CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal41CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal42CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal43CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal44CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal45CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal46CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                    GD0GameExternal47CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal48CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal49CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal50CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal51CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal52CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal53CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal54CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal55CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal56CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal57CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal58CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal59CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal60CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal61CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal62CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal63CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal64CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal65CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal66CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal67CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal68CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal69CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal70CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal71CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal72CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal73CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal74CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal75CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal76CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal77CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal78CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal79CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal80CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal81CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal82CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal83CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal84CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal85CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal86CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal87CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal88CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal89CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal90CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal91CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal92CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal93CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal94CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal95CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal96CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal97CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal98CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal99CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal100CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal101CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal102CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal103CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal104CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal105CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal106CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal107CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal108CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal109CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal110CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal111CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal112CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal113CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal114CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal115CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal116CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal117CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal118CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal119CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal120CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal121CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal122CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal123CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal124CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal125CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal126CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal127CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal128CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal129CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal130CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal131CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal132CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal133CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal134CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal135CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal136CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal137CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal138CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal139CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal140CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal141CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal142CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal143CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal144CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                    GD0GameExternal145CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal146CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal147CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal148CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal149CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal150CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal151CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal152CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal153CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal154CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal155CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal156CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal157CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal158CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal159CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal160CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal161CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal162CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal163CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal164CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal165CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal166CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal167CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal168CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal169CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal170CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal171CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal172CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal173CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal174CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal175CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal176CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal177CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal178CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal179CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal180CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal181CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal182CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal183CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal184CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal185CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal186CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal187CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal188CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal189CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal190CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal191CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal192CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal193CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal194CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal195CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal196CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal197CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal198CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal199CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal200CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal201CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal202CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal203CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal204CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal205CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal206CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal207CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal208CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal209CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal210CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal211CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal212CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal213CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal214CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    GD0GameExternal215CreateInstance_GetInstance().Init(jfield_imageResources, jfield_resources)
                    return true
            }


var GD0Game1ExternalLinkLayoutGDNode_classInit JavaClassInit
func GD0Game1ExternalLinkLayoutGDNode_EnsureInitialized() {
GD0Game1ExternalLinkLayoutGDNode_classInit.Ensure(func() {
GD0Game1ExternalLinkLayoutGDNode_Instance = NullUtil_GetInstance().NULL_OBJECT
})
}
func GD0Game1ExternalLinkLayoutGDNode_Instance_Access() *any { GD0Game1ExternalLinkLayoutGDNode_EnsureInitialized(); return &amp;GD0Game1ExternalLinkLayoutGDNode_Instance }
</xsl:text>
</xsl:template>
</xsl:stylesheet>
